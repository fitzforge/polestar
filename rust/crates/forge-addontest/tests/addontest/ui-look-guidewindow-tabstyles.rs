//! The guide window's tab styles (addon/Polestar/UI/GuideFrameTabStyles.lua and addon/Polestar/UI/TabStyles,
//! guideWindow.tabStyle): each of
//! underline, switcher, edge and strip draws its own tabs and hides the others, a change of style reaches the
//! live window at once and back, extra tabs are reachable in every style, and none has a × to hide the window (nor has
//! "…" since #3073: `/polestar show` was the only way back from a window hidden from its own menu).
//! Against the real Core + Theme + UI manifests and the fake Engine (tests/lua/stub_ui.lua).

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const FILES: [&str; 3] = ["Core/Core.xml", "Theme/Theme.xml", "UI/UI.xml"];

const HELPERS: &str = r#"
local P = GF.parts
local nav = P.nav
local W = Polestar.Widgets
local STYLES = { "underline", "switcher", "edge", "strip" }
local THREE = { { uistub.elwynn, 3 }, { uistub.tailoring, 2 }, { uistub.stormwindRep, 2 } }
local function style(s)
	Polestar.Set("guideWindow.tabStyle", s)
	stub.advance(1)
end
local function shown(f) return f and f:IsShown() and true or false end
local function count(list) local n = 0 for _, b in ipairs(list or {}) do if b:IsVisible() then n = n + 1 end end return n end
local function visible(f) return f and f:IsVisible() and true or false end
-- Which style's frames show, and how many tabs each draws.
local function drawn()
	return {
		strip = shown(P.strip), switch = shown(P.tabSwitch), edge = shown(P.tabEdge), side = shown(P.tabSide),
		title = shown(nav.Title), close = shown(nav.Close), edgeClose = P.tabEdge ~= nil and rawget(P.tabEdge, "Close") ~= nil,
		edgeTabs = count(P.tabEdge and P.tabEdge.tabs), sideTabs = count(P.tabSide and P.tabSide.tabs),
		badge = P.tabSwitch and visible(P.tabSwitch.Badge) and P.tabSwitch.Badge.Text:GetText() or false,
	}
end
-- Where a frame sits on screen: its anchors resolved up to UIParent (the stub keeps only the points).
local FX = { LEFT = 0, RIGHT = 1 }
local FY = { BOTTOM = 0, TOP = 1 }
local function side(point, t) for k, v in pairs(t) do if point:find(k) then return v end end return 0.5 end
local function rect(f)
	if not f or f == UIParent or #f.points == 0 then return { 0, f and f:GetWidth() or 0, 0, f and f:GetHeight() or 0 } end
	local xs, ys = {}, {}
	for _, p in ipairs(f.points) do
		local r = rect(p.rel or f:GetParent())
		local px = r[1] + side(p.relPoint, FX) * (r[2] - r[1]) + p.x
		local py = r[3] + side(p.relPoint, FY) * (r[4] - r[3]) + p.y
		xs[side(p.point, FX)], ys[side(p.point, FY)] = px, py
	end
	local function span(t, size)
		if t[0] and t[1] then return t[0], t[1] end
		for k, v in pairs(t) do return v - k * size, v - k * size + size end
	end
	local l, r = span(xs, f:GetWidth())
	local b, t = span(ys, f:GetHeight())
	return { l, r, b, t }
end
local function overlap(a, b)
	local ra, rb = rect(a), rect(b)
	if ra[1] == nil or rb[1] == nil then return true end
	return ra[1] < rb[2] and rb[1] < ra[2] and ra[3] < rb[4] and rb[3] < ra[4]
end
-- The switcher's menu, as W.ShowMenu is handed it.
local function switcherMenu()
	local items
	local show = W.ShowMenu
	W.ShowMenu = function(_, list) items = list end
	P.tabSwitch:GetScript("OnClick")(P.tabSwitch, "LeftButton")
	W.ShowMenu = show
	return items or {}
end
"#;

fn run(script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		addons: vec![Addon::files("Polestar", &FILES)],
		script: format!("uistub.install()\nstub.login()\nPolestar.UI.LoadOptions()\nlocal GF = Polestar.UI.GuideFrame\nlocal F = PolestarGuideFrame\n{HELPERS}\n{script}"),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn each_style_draws_its_own_tabs_and_hides_the_others() {
	let out = run(r#"
		uistub.openTabs(THREE, 1)
		stub.advance(1)
		local out = { default = Polestar.Get("guideWindow.tabStyle") }
		for _, s in ipairs(STYLES) do style(s); out[s] = drawn() end
		emit(out)"#);
	assert_eq!(out["default"], "underline", "the strip above the step bar is the default");
	let common = |strip, switch, edge, side| json!([strip, switch, edge, side]);
	for (s, want) in
		[("underline", common(true, false, false, false)), ("switcher", common(false, true, false, false)), ("edge", common(false, false, true, false)), ("strip", common(false, false, false, true))]
	{
		let d = &out[s];
		assert_eq!(json!([d["strip"], d["switch"], d["edge"], d["side"]]), want, "{s}: only its own frames show");
	}
	assert_eq!(out["switcher"]["title"], false, "the switcher stands in for the guide's title");
	assert_eq!(out["switcher"]["badge"], "3", "the switcher's badge counts the open tabs");
	assert_eq!(out["edge"]["edgeTabs"], 3, "one edge tab per open guide");
	assert_eq!(out["edge"]["edgeClose"], false, "the edge row has no × tab");
	assert_eq!(out["strip"]["sideTabs"], 3, "one side tab per open guide");
	for s in ["underline", "switcher", "edge", "strip"] {
		assert_eq!(out[s]["close"], false, "{s}: no × to hide the window");
	}
}

#[test]
fn a_style_s_frames_are_made_the_first_time_it_is_drawn() {
	let out = run(r#"
		local T = Polestar.Theme
		-- A skin's guideLayout sees the edge row from the first layout it shows in.
		local seen = {}
		T.RegisterSkin("watcher", { name = "Watcher", addon = "Test_Watcher", base = "polestar",
			hooks = { guideLayout = function(parts) if parts.tabEdge and parts.tabEdge:IsShown() == false then seen[#seen + 1] = parts.tabEdge end end } })
		uistub.openTabs(THREE, 1)
		stub.advance(1)
		local function made() return { P.tabSwitch ~= nil, P.tabEdge ~= nil, P.tabSide ~= nil } end
		local out = { login = made(), guideParts = T.GuideParts().tabEdge == nil, close = P.windowClose == nil }
		Polestar.Set("ui.skin", "watcher")
		stub.advance(1)
		style("edge")
		out.edge = made()
		out.handed = T.GuideParts().tabEdge == P.tabEdge
		out.skinSaw = seen[1] == P.tabEdge
		out.edgeShown = shown(P.tabEdge)
		local edge = P.tabEdge
		style("underline")
		out.back = { made(), shown(P.tabEdge), P.tabEdge == edge, shown(P.strip) }
		Polestar.Set("ui.skin", "polestar")
		emit(out)"#);
	assert_eq!(out["login"], json!([false, false, false]), "on underline at login, no style's frames are made");
	assert_eq!(out["guideParts"], true, "Theme.GuideParts() has no tabEdge before the style is used");
	assert_eq!(out["close"], true, "the window has no × part of its own");
	assert_eq!(out["edge"], json!([false, true, false]), "picking edge makes the edge row alone");
	assert_eq!(out["handed"], true, "Theme.GuideParts() hands it out once made");
	assert_eq!(out["skinSaw"], true, "a skin's guideLayout gets it in the layout that made it, before it shows");
	assert_eq!(out["edgeShown"], true);
	assert_eq!(out["back"], json!([[false, true, false], false, true, true]), "back on underline, the edge row is kept, hidden");
}

#[test]
fn a_change_of_style_reaches_the_live_window_and_back() {
	let out = run(r#"
		uistub.openTabs(THREE, 2)
		stub.advance(1)
		local before = { drawn(), math.floor(F:GetHeight() + 0.5), nav.Title:GetText() }
		local seen = {}
		for _, s in ipairs({ "switcher", "edge", "strip", "switcher", "edge" }) do style(s); seen[#seen + 1] = drawn() end
		style("underline")
		local after = { drawn(), math.floor(F:GetHeight() + 0.5), nav.Title:GetText() }
		-- Tabs off: no style draws, whichever is picked.
		style("edge")
		Polestar.Set("guideWindow.tabs", false)
		stub.advance(1)
		local off = drawn()
		Polestar.Set("guideWindow.tabs", true)
		stub.advance(1)
		emit({ before = before, after = after, seen = seen, off = off, on = drawn(), stripH = before[2] })"#);
	assert_eq!(out["before"], out["after"], "back on underline, the window is as it was");
	assert_eq!(out["seen"][0], out["seen"][3], "switcher twice draws the same");
	assert_eq!(out["seen"][1], out["seen"][4], "edge twice draws the same");
	let off = &out["off"];
	assert_eq!(json!([off["strip"], off["switch"], off["edge"], off["side"]]), json!([false, false, false, false]), "tabs off: no style draws");
	assert_eq!(out["on"]["edge"], true, "tabs on again: the picked style comes back");
}

#[test]
fn extra_tabs_are_reachable_in_every_style_and_selection_uses_the_real_index() {
	let out = run(r#"
		local list = {}
		for i = 1, 24 do list[i] = THREE[(i - 1) % #THREE + 1] end
		uistub.openTabs(list, 20)
		stub.advance(1)
		local out = {}
		for _, test in ipairs({ { "underline" }, { "underline", true }, { "edge" }, { "strip" }, { "switcher" } }) do
			local name, compact = test[1], test[2]
			Polestar.Set("ui.compact", compact or false)
			style(name)
			local part = name == "underline" and P.strip or name == "edge" and P.tabEdge or P.tabSide
			local tabs = name == "underline" and GF.tabs or part.tabs
			local trigger = name == "switcher" and P.tabSwitch or part.Overflow
			local items
			local show = W.ShowMenu
			W.ShowMenu = function(_, list) items = list end
			if trigger then trigger:GetScript("OnClick")(trigger, "LeftButton") end
			W.ShowMenu = show
			local choices, selected, add, close = {}, nil, false, false
			for _, it in ipairs(items or {}) do
				if it.icon == "plus" then add = not it.disabled
				elseif it.icon == "close" then close = not it.disabled
				elseif not it.heading and not it.separator then
					choices[#choices + 1] = it
					if it.checked or it.marked then
						selected = #choices
						if name == "switcher" then close = type(it.onRemove) == "function" end
					end
				end
			end
			local r = { overflow = visible(trigger), choices = #choices, selected = selected, add = add, close = close }
			if name ~= "switcher" then
				r.shown = count(tabs)
				r.add = r.add and part.Add:IsEnabled() and visible(part.Add)
				for _, b in ipairs(tabs) do
					if b:IsVisible() and b.psActive then r.active = b.psIndex end
				end
			else
				r.active = P.tabSwitch.psIndex
				r.badge = P.tabSwitch.Badge.Text:GetText()
			end
			if choices[24] then choices[24].onClick() end
			r.clicked = uistub.calls[#uistub.calls]
			out[#out + 1] = r
			uistub.openTabs(list, 20)
			stub.advance(1)
		end
		emit(out)"#);
	for r in out.as_array().unwrap() {
		assert_eq!(r["overflow"], true, "{r}");
		assert_eq!(r["choices"], 24, "{r}");
		assert_eq!(r["selected"], 20, "{r}");
		assert_eq!(r["active"], 20, "{r}");
		assert_eq!(r["add"], true, "{r}");
		assert_eq!(r["close"], true, "{r}");
		assert_eq!(r["clicked"], json!(["SelectTab", 24]), "{r}");
		if let Some(shown) = r["shown"].as_u64() {
			assert!((1..24).contains(&shown), "{r}");
		}
	}
	assert_eq!(out[4]["badge"], "24");
}

// No style has a × to hide the window, and "…" has no Hide window in any style (#3073: a window hidden from its own
// menu had no way back but `/polestar show`). "…" sits at the bar's right inset with no gap where a × was, the
// switcher stops short of it, and the switcher's own list keeps each tab's "Close tab".
#[test]
fn no_style_has_a_window_close_and_the_menu_sits_at_the_bar_s_right() {
	let out = run(r#"
		local function menuItems()
			local items
			local show = W.ShowMenu
			W.ShowMenu = function(_, list) items = list end
			nav.Menu:GetScript("OnClick")(nav.Menu, "LeftButton")
			W.ShowMenu = show
			return items or {}
		end
		local out = {}
		for _, list in ipairs({ THREE, SIX }) do
			uistub.openTabs(list, 1)
			stub.advance(1)
			for _, w in ipairs({ 300, 420 }) do
				Polestar.Set("ui.width", w)
				for _, s in ipairs(STYLES) do
					style(s)
					local hide = false
					for _, it in ipairs(menuItems()) do if it.icon == "close" and it.onClick then hide = true end end
					local m, n = rect(nav.Menu), rect(nav)
					local row = { name = s .. " " .. #list .. " tabs " .. w, close = shown(nav.Close), part = P.windowClose ~= nil,
						edgeClose = P.tabEdge ~= nil and rawget(P.tabEdge, "Close") ~= nil, hide = hide, gap = n[2] - m[2] }
					if s == "switcher" then
						local closeTab = 0
						for _, it in ipairs(switcherMenu()) do if it.onRemove and it.removeTip then closeTab = closeTab + 1 end end
						row.closeTab, row.clear = closeTab, rect(P.tabSwitch)[2] <= m[1]
					end
					out[#out + 1] = row
				end
			end
		end
		emit(out)"#);
	for row in out.as_array().unwrap() {
		let name = &row["name"];
		assert_eq!(json!([row["close"], row["part"], row["edgeClose"]]), json!([false, false, false]), "{name}: no × to hide the window: {row}");
		assert_eq!(row["hide"], false, "{name}: \"…\" has no Hide window");
		assert_eq!(row["gap"].as_f64(), Some(8.0), "{name}: \"…\" at the bar's right inset, no gap: {row}");
		if name.as_str().unwrap().starts_with("switcher") {
			assert_eq!(row["clear"], true, "{name}: the switcher stops short of \"…\": {row}");
			let tabs: u64 = if name.as_str().unwrap().contains(" 6 tabs") { 6 } else { 3 };
			assert_eq!(row["closeTab"].as_u64(), Some(tabs), "{name}: a Close tab per open guide");
		}
	}
}

// Switcher, edge and strip are part of Polestar (their own load-on-demand addon before 0.4.3, #3507): nothing
// to load, their builder is there at login, the first of them picked draws, and back on underline their frames
// hide.
#[test]
fn the_other_styles_are_there_at_login_and_draw_when_picked() {
	let out = run(r#"
		local loads = 0
		local load = C_AddOns.LoadAddOn
		function C_AddOns.LoadAddOn(name, ...)
			if name == "Polestar_TabStyles" then loads = loads + 1 end
			return load(name, ...)
		end
		uistub.openTabs(THREE, 1)
		stub.advance(1)
		local function state()
			return { build = GF.TabStyleBuild ~= nil, menu = W.MenuRows ~= nil, loads = loads }
		end
		local out = { login = state() }
		style("edge")
		out.edge = state()
		out.drawn = drawn()
		style("strip")
		out.strip = drawn()
		style("underline")
		out.back = state()
		out.underline = drawn()
		emit(out)"#);
	assert_eq!(out["login"], json!({ "build": true, "menu": true, "loads": 0 }), "the other styles are there at login");
	assert_eq!(out["edge"], json!({ "build": true, "menu": true, "loads": 0 }), "picking edge loads nothing");
	assert_eq!(out["drawn"]["edge"], true);
	assert_eq!(out["drawn"]["edgeTabs"], 3, "and draws its tabs");
	assert_eq!(out["strip"]["sideTabs"], 3);
	assert_eq!(json!([out["underline"]["strip"], out["underline"]["edge"], out["underline"]["side"]]), json!([true, false, false]));
}

// The settings preview's copy draws the other styles in frames of its own.
#[test]
fn a_copy_draws_the_other_styles() {
	let out = run(r#"
		uistub.openTabs(THREE, 1)
		stub.advance(1)
		local content = {}
		for _, k in ipairs(GF.CONTENT) do
			content[k] = function(...) local E = Polestar.Engine; if E[k] then return E[k](...) end end
		end
		local copy = GF.Copy(UIParent, content)
		local before = copy.TabStyleBuild ~= nil
		style("strip")
		copy.Draw()
		emit({ before = before, live = shown(P.tabSide),
			copy = copy.parts.tabSide ~= nil and copy.parts.tabSide ~= P.tabSide and copy.parts.tabSide:IsShown() })"#);
	assert_eq!(out["before"], true, "the styles' part is the copy's from the start");
	assert_eq!(out["live"], true);
	assert_eq!(out["copy"], true, "and the copy draws the style in frames of its own");
}

// Under the Atlas layout its cards stand above the window. The edge tabs stand on the window's top edge, so the
// card stack clears them (Theme.GuideReach), follows a change of style live, and nothing overlaps the tabs.
#[test]
fn atlas_cards_stand_above_the_edge_tabs() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		addons: vec![Addon::files("Polestar", &FILES), Addon::files("Polestar_Skins", &["Layouts/Atlas/Atlas.lua"])],
		script: format!(
			"uistub.install()\nstub.login()\nPolestar.UI.LoadOptions()\nlocal GF = Polestar.UI.GuideFrame\nlocal F = PolestarGuideFrame\n{HELPERS}\n{}",
			r#"
		local step = uistub.guides[uistub.elwynn].steps[3]
		local plain = step.goals
		local withOpt = {}
		for i, g in ipairs(plain) do withOpt[i] = g end
		withOpt[#withOpt + 1] = { t = "goto", verb = "Use", subject = "the Dark Iron Map", subjectKind = "place", optional = true, status = "active" }
		step.goals = withOpt
		Polestar.Theme.SetLayout("atlas")
		uistub.openTabs(THREE, 1)
		stub.advance(1)
		local function stack()
			for _, c in ipairs({ F:GetChildren() }) do if rawget(c, "cards") then return c end end
		end
		local function tabs()
			local e, list = P.tabEdge, {}
			for _, b in ipairs(e.tabs) do if b:IsShown() then list[#list + 1] = b end end
			list[#list + 1] = e.Add
			return list
		end
		local function top(list) local t = -math.huge for _, b in ipairs(list) do t = math.max(t, rect(b)[4]) end return t end
		local function cards(s)
			local list = {}
			for _, c in ipairs(s and s.cards or {}) do if c:IsShown() then list[#list + 1] = c end end
			return list
		end
		local function bottom(list) local b = math.huge for _, c in ipairs(list) do b = math.min(b, rect(c)[3]) end return b end
		local function hits(list, against)
			local n = 0
			-- The active edge tab covers the window's edge one pixel in, by design: deeper is a hit.
			for _, a in ipairs(list) do for _, b in ipairs(against) do
				local ra, rb = rect(a), rect(b)
				if overlap(a, b) and math.min(ra[4], rb[4]) - math.max(ra[3], rb[3]) > 1 then n = n + 1 end
			end end
			return n
		end
		local out = {}
		style("switcher")
		local s = stack()
		out.switcher = { cards = #cards(s), stackBottom = rect(s)[3], windowTop = rect(F)[4] }
		style("edge")
		s = stack()
		local list = tabs()
		out.edge = { cards = #cards(s), optional = s.opt ~= nil and s.opt:IsShown(), cardBottom = bottom(cards(s)), tabsTop = top(list),
			stackBottom = rect(s)[3], windowTop = rect(F)[4], reach = { Polestar.Theme.GuideReach(F) }, hits = hits(cards(s), list) }
		-- No card on the step: the tabs overlap nothing of the window's either.
		step.goals = plain
		uistub.openTabs(THREE, 1)
		stub.advance(1)
		local others = {}
		for _, k in ipairs({ "nav", "strip", "tabSwitch" }) do if P[k] and P[k]:IsShown() then others[#others + 1] = P[k] end end
		out.empty = { cards = #cards(stack()), hits = hits(tabs(), others), tabsBottom = bottom(tabs()), windowTop = rect(F)[4] }
		style("underline")
		out.back = { stackBottom = rect(stack())[3], windowTop = rect(F)[4], reach = { Polestar.Theme.GuideReach(F) } }
		emit(out)"#
		),
		..Default::default()
	})
	.remove(0);
	let f = |v: &Value| v.as_f64().unwrap();
	let sw = &out["switcher"];
	assert_eq!(f(&sw["stackBottom"]) - f(&sw["windowTop"]), 5.0, "switcher: the stack sits its gap above the window: {sw}");
	let e = &out["edge"];
	assert_eq!(e["optional"], true, "the Optional card shows: {e}");
	assert!(f(&e["cardBottom"]) >= f(&e["tabsTop"]), "edge: the cards' bottom is at or above the tabs' top: {e}");
	assert_eq!(e["hits"], 0, "no card overlaps a tab: {e}");
	assert_eq!(e["reach"], json!([25, 0]), "the tabs reach 25 above the window: {e}");
	assert!(f(&e["stackBottom"]) > f(&sw["stackBottom"]), "the stack moves up when edge is picked live: {e}");
	let m = &out["empty"];
	assert_eq!(m["hits"], 0, "no card: the tabs overlap nothing of the window: {m}");
	assert!(f(&m["tabsBottom"]) >= f(&m["windowTop"]) - 1.0, "the tabs stand on the window's top edge: {m}");
	let b = &out["back"];
	assert_eq!(b["reach"], json!([0, 0]), "underline reaches nothing past the top: {b}");
	assert_eq!(f(&b["stackBottom"]) - f(&b["windowTop"]), 5.0, "and the stack comes back down: {b}");
}

// The transparent style takes the tabs' ground away as it does the window's: no fill, no edges, in every style
// (the + tab too); the accent mark of the active tab stays. Back on standard the ground is the window's
// opacity again.
#[test]
fn transparent_takes_every_style_s_tab_ground_away() {
	let out = run(r#"
		uistub.openTabs(THREE, 1)
		stub.advance(1)
		local function grounds()
			local out = { under = {}, edge = {}, strip = {} }
			local function icon(list, b)
				if not b then return end
				local row = {
					ground = b.Ground:IsShown() and b.Ground:GetAlpha() or 0,
					selected = b.Selected:IsShown() and b.Selected:GetAlpha() or 0,
					bar = b.psActive and b.Bar:IsShown() or nil,
				}
				-- The edge style's tabs have edges; the strip's are drawn on the strip's.
				local ed = rawget(b, "Edges")
				if ed then row.edges = ed[1]:IsShown() end
				list[#list + 1] = row
			end
			style("underline")
			for _, b in ipairs(GF.tabs) do
				if b:IsShown() then out.under[#out.under + 1] = { selected = b.Selected:IsShown(), bar = b.psActive and b.Bar:IsShown() or nil } end
			end
			style("edge")
			local e = P.tabEdge
			for _, b in ipairs(e.tabs) do if b:IsShown() then icon(out.edge, b) end end
			icon(out.edge, e.Add)
			style("strip")
			local s = P.tabSide
			for _, b in ipairs(s.tabs) do if b:IsShown() then icon(out.strip, b) end end
			icon(out.strip, s.Add)
			-- The strip is in the window's own paint: bare and its opacity are what it was handed.
			out.side = { ground = s.psBare and 0 or (s.psBgAlpha or Polestar.Theme.GroundAlpha()), edges = not s.psBare }
			return out
		end
		Polestar.Set("ui.bgOpacity", 0.8)
		stub.advance(1)
		local standard = grounds()
		Polestar.Set("ui.style", "transparent")
		stub.advance(1)
		local clear = grounds()
		Polestar.Set("ui.style", "standard")
		stub.advance(1)
		emit({ standard = standard, clear = clear, back = grounds() })"#);
	let clear = &out["clear"];
	for row in clear["under"].as_array().unwrap() {
		assert_eq!(row["selected"], false, "underline: no lit ground on the active tab: {row}");
	}
	assert!(clear["under"].as_array().unwrap().iter().any(|r| r["bar"] == true), "underline: the accent mark stays");
	for s in ["edge", "strip"] {
		let rows = clear[s].as_array().unwrap();
		assert!(rows.len() >= 4, "{s}: three tabs and +: {rows:?}");
		for row in rows {
			let (g, sel) = (row["ground"].as_f64().unwrap(), row["selected"].as_f64().unwrap());
			assert!(g == 0.0 && sel == 0.0 && row["edges"] != true, "{s}: no ground, no edges: {row}");
		}
		assert!(rows.iter().any(|r| r["bar"] == true), "{s}: the accent mark stays on the active tab");
	}
	assert!(clear["side"]["ground"].as_f64() == Some(0.0) && clear["side"]["edges"] == false, "the side strip has no ground: {}", clear["side"]);
	for o in [&out["standard"], &out["back"]] {
		assert!(o["under"].as_array().unwrap().iter().any(|r| r["selected"] == true), "underline: the lit ground is back: {o}");
		for s in ["edge", "strip"] {
			for row in o[s].as_array().unwrap() {
				assert!(row["edges"].is_null() || row["edges"] == true, "{s}: the edges are back: {row}");
				let g = row["ground"].as_f64().unwrap().max(row["selected"].as_f64().unwrap());
				assert!(g == 0.0 || (g - 0.8).abs() < 1e-6, "{s}: the window's opacity: {row}");
			}
		}
		assert!((o["side"]["ground"].as_f64().unwrap() - 0.8).abs() < 1e-6, "the side strip at the window's opacity: {o}");
	}
}

// Transparent, the bar under the cursor: the side strip and the edge row stand outside the window's frame, and the
// cursor on one of their tabs (or the +) is on the window, so the title and the tabs stay; off them they fade. The
// edge row's empty rest past the + is not a tab (#4687). The cursor's place is each frame's IsMouseOver: the tab it
// is on and the strip or row holding it, never the window's frame.
#[test]
fn transparent_keeps_the_bar_while_the_cursor_is_on_tabs_outside_the_window() {
	let out = run(r#"
		uistub.openTabs(THREE, 1)
		stub.advance(1)
		Polestar.Set("ui.style", "transparent")
		Polestar.Set("ui.barShown", false)
		stub.advance(1)
		local no = function() return false end
		F.IsMouseOver = no
		local function at(frames)
			for _, f in ipairs(frames) do f.IsMouseOver = function() return true end end
			return function() for _, f in ipairs(frames) do f.IsMouseOver = no end end
		end
		-- Enter `b` with the cursor on `frames`, a while on it, then off everything.
		local function hover(b, frames, holder)
			local away = at(frames)
			stub.RunScript(b, "OnEnter")
			stub.advance(0.5)
			local on = { title = nav.Title:GetAlpha(), tabs = holder:GetAlpha(), hovering = GF.IsHovering() }
			away()
			stub.RunScript(b, "OnLeave")
			stub.advance(0.5)
			return { on = on, off = { title = nav.Title:GetAlpha(), tabs = holder:GetAlpha(), hovering = GF.IsHovering() } }
		end
		local out = {}
		style("strip")
		local s = P.tabSide
		out.sideTab = hover(s.tabs[2], { s.tabs[2], s }, s)
		out.sideAdd = hover(s.Add, { s.Add, s }, s)
		style("edge")
		local e = P.tabEdge
		out.edgeTab = hover(e.tabs[2], { e.tabs[2], e }, e)
		out.edgeAdd = hover(e.Add, { e.Add, e }, e)
		-- The row past the +: the bar came up on a tab, the cursor went on into the empty rest.
		local away = at({ e.tabs[3], e })
		stub.RunScript(e.tabs[3], "OnEnter")
		e.tabs[3].IsMouseOver = no
		stub.advance(0.5)
		out.edgeRest = { title = nav.Title:GetAlpha(), tabs = e:GetAlpha(), hovering = GF.IsHovering() }
		away()
		local many = {}
		for i = 1, 24 do many[i] = THREE[(i - 1) % #THREE + 1] end
		uistub.openTabs(many, 1)
		stub.advance(1)
		out.edgeOverflow = hover(e.Overflow, { e.Overflow, e }, e)
		Polestar.Set("ui.style", "standard")
		emit(out)"#);
	let on = json!({ "title": 1, "tabs": 1, "hovering": true });
	let off = json!({ "title": 0, "tabs": 0, "hovering": false });
	for k in ["sideTab", "sideAdd", "edgeTab", "edgeAdd", "edgeOverflow"] {
		assert_eq!(out[k]["on"], on, "{k}: the title and tabs stay while the cursor is on it");
		assert_eq!(out[k]["off"], off, "{k}: they fade once the cursor leaves");
	}
	assert_eq!(out["edgeRest"], off, "the edge row's empty rest is not the window");
}
