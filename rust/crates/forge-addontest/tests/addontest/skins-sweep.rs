//! #1390: every Polestar frame follows Appearance > Windows > Skin, live. The whole addon is loaded, its frames
//! are built (the flight timer, the instance tracker, the dungeon tracker, the party panel, the confirm dialog,
//! the toasts, the welcome and copy windows), and the skin is switched through every choice: each
//! skinned frame is painted in the skin in use (one hidden by a closed window above it as that window shows), the
//! floating ones on the window skin (Halo's veil, not a menu's fill), and the quest item and
//! travel buttons' hover wash follows the skin's. A dungeon guide's regions outside the dungeon (the picture, the
//! level, the pick-ups, the way in with its button) follow it too.
//! A profession guide's regions (UI/GuideFrameKindCraft.lua) are swept too: the craft row's Open button and a way's
//! button, each on its own step, in every built-in look and every look of Polestar_Skins, and a paired
//! profession guide's two skill lines (a line each: the name's skill colour, the bar's track wash).

use forge_addontest::codex::{fixture, write_codex_pack, CodexOpts};
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const SCRIPT: &str = r#"
local T, W = Polestar.Theme, Polestar.Widgets
T._testShowHidden = true
-- Build what is built on demand. The party panel shows only with someone in the party heard running Polestar.
Polestar.Party.IsLive = function() return true end
Polestar.Party.Roster = function() return { { name = "Ana", unit = "party1", level = 12 } } end
Polestar.Set("party.panel", true)
W.Modal({ title = "Reset?", text = "Sure?", action = "Reset" })
Polestar.Nav.alerts.ShowSample()
Polestar.Rares.Toast.Show({ kind = "rare", name = "Mother Fang", map = 1429, x = 50, y = 50 })
Polestar.UI.ShowCopy("Copy", "text")
Polestar.UI.ShowCommandBox()
-- The dungeon tracker on its sample run (UI/DungeonTracker.lua), floating: the guide window is not shown.
Polestar.UI.DungeonTracker.ShowSample()
-- A profession guide in the guide window (its kind's regions, UI/GuideFrameKindCraft.lua): Tailoring 87, the craft
-- step's Open Tailoring, the get step's ways with their buttons, the shopping list's Buy the whole list.
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.moveTo(1429, 48, 42)
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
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
Polestar.Set("ui.shown", true)
Polestar.Engine.SetGuide("test/craft")
stub.advance(1)
local GF = Polestar.UI.GuideFrame
Polestar.Engine.Goto(2); stub.advance(0.5)
GF.Render(); GF.Layout()
Polestar.Engine.Goto(1); stub.advance(0.5)
GF.Render(); GF.Layout()
-- Each part as it shows on its own step: the craft step's Open Tailoring, the get step's first way button shown (the
-- Auction House's Buy list: the farm here has no spot to lead to).
local function shownSkin(f) return f and f:IsVisible() and f.psSkin and f.psSkin.skin or false end
local function kindSkins()
	local k = {}
	Polestar.Engine.Goto(2); stub.advance(0.2); GF.Render(); GF.Layout()
	local stretch = GF.RegionFrame("stretch")
	k.open = shownSkin(stretch and stretch.Row.psOpen)
	Polestar.Engine.Goto(1); stub.advance(0.2); GF.Render(); GF.Layout()
	local get = GF.RegionFrame("get")
	local way = false
	for _, r in ipairs(get and get.Ways or {}) do
		if not way and r.psButton:IsVisible() then way = shownSkin(r.psButton) end
	end
	k.way = way
	return k
end
-- The swept frames by global name: a name that is gone (a renamed frame) is reported missing, not skipped.
local NAMES = {
	timer = "PolestarFlightTimer", tracker = "PolestarInstanceTracker", party = "PolestarPartyPanel",
	modal = "PolestarModal", transit = "PolestarAlert", rare = "PolestarRareToast", copy = "PolestarCopy",
	commandBox = "PolestarCommandBox", dungeon = "PolestarDungeonTracker",
}
local named, missing = {}, {}
for k, name in pairs(NAMES) do
	local f = _G[name]
	if f and k == "modal" then f = f.Box end
	if f then named[k] = f else missing[#missing + 1] = k end
end
table.sort(missing)
-- Every frame a skin painted (a look's own pieces inside one, as the house look's tick box in a goal row's check,
-- carry its state without being painted themselves).
local painted = {}
for _, f in ipairs(stub.frames) do if rawget(f, "psSkin") and f.psSkin.skin then painted[#painted + 1] = f end end
local function hover(b) local hl = b and rawget(b, "Hl"); return hl and { hl:GetVertexColor() } or false end
local out = { missing = table.concat(missing, ","), painted = #painted, skins = {} }
local BUILT_IN = { "polestar", "halo", "hearth", "forever", "blizzard", "classic" }
local OWN_SKINS = {
	"celestial", "obsidian", "folio", "tactical", "halo_craft", "rose_pine", "nord", "ember", "mocha",
	"forest", "class_warrior", "class_paladin", "class_hunter", "class_rogue", "class_priest", "class_shaman", "class_mage", "class_warlock",
	"vellum", "lumen", "beacon", "aurora", "hairline", "umbra", "waymark", "lanterns", "sheen", "atlas",
}
for _, key in ipairs(BUILT_IN) do
	Polestar.Set("ui.skin", key)
	-- Every skinned frame in the skin in use: one that shows at once, one hidden by a frame above it (a
	-- closed window's part) as that frame shows (each hidden frame above it shown, then hidden again).
	local stale = 0
	for _, f in ipairs(painted) do
		if f.psSkin.skin ~= key then
			if f:IsVisible() then
				stale = stale + 1
			else
				local up, p = {}, f:GetParent()
				while p do
					if not p:IsShown() then up[#up + 1] = p end
					p = p:GetParent()
				end
				for i = #up, 1, -1 do up[i]:Show() end
				if f.psSkin.skin ~= key then stale = stale + 1 end
				for i = 1, #up do up[i]:Hide() end
			end
		end
	end
	local s = { stale = stale, frames = {} }
	for k, f in pairs(named) do
		local d = f.psSkin
		s.frames[k] = {
			skin = d and d.skin or false,
			veil = d and d.veil ~= nil and d.veil:IsShown() or false,
			shadow = f.psShadow ~= nil and f.psShadow:IsShown() or false,
		}
	end
	s.item = hover(PolestarQuestItemButton)
	s.travel = hover(PolestarTravelButton)
	s.wash = { T.Wash("hover") }
	s.kind = kindSkins()
	out.skins[key] = s
end
-- Our skins (Polestar_Skins): the guide kinds' parts painted in each.
out.own = {}
for _, key in ipairs(OWN_SKINS) do
	Polestar.Set("ui.skin", key)
	out.own[key] = { registered = T.SkinInfo(key) ~= nil, kind = kindSkins() }
end
-- A paired profession guide (Skinning + Leatherworking) open after them: its two skill meters, a row each
-- (UI/GuideFrameKindCraft.lua): the name in the skill colour and the bar's track wash, repainted with the skin like
-- every other part, in every look.
Polestar.RegisterGuide({ id = "test/pair", pack = "test", title = "Skinning + Leatherworking 1-300", minLevel = 5, maxLevel = 60, category = "Professions",
	kind = "profession", skillLines = { 393, 165 },
	sections = { { skill = "Leatherworking", skillLine = 165, from = 20, to = 75 } },
	steps = {
		{ title = "Skin Light Leather (Skinning 50-72)", section = 1, goals = {
			{ t = "collect", item = 2318, itemName = "Light Leather", count = 34, gather = { skill = "Skinning", skillLine = 393, rank = 50 } } } },
		{ title = "Light Armor Kit to 51", section = 1, goals = { { t = "craft", spell = 2152, spellName = "Light Armor Kit", item = 2304, itemName = "Light Armor Kit",
			skillLine = 165, untilSkill = 51, yellow = 30, grey = 60, reagents = { { item = 2318, itemName = "Light Leather", count = 1 } } } } },
	} })
local rank0 = Polestar.Compat.GetSkillRank
Polestar.Compat.GetSkillRank = function(line)
	if line == 393 or line == "Skinning" then return 55, 75 end
	if line == 165 or line == "Leatherworking" then return 32, 75 end
	return rank0(line)
end
Polestar.Engine.SetGuide("test/pair")
stub.advance(1)
GF.Render(); GF.Layout()
local pairRows = GF.RegionFrame("meter").PairRows
local function rgb(r, g, b) return string.format("%.3f %.3f %.3f", r or -1, g or -1, b or -1) end
local function pairSkins()
	local p = { name = {}, track = {}, shown = GF.RegionFrame("meter"):IsShown() and pairRows[1]:IsShown() and pairRows[2]:IsShown() }
	for i, r in ipairs(pairRows) do
		p.name[i] = rgb(r.Name:GetTextColor()) == rgb(T.Color("skill"))
		p.track[i] = rgb(r.Bar.Track:GetVertexColor()) == rgb(T.Wash("progress"))
	end
	return p
end
out.pair = {}
for _, key in ipairs(BUILT_IN) do
	Polestar.Set("ui.skin", key)
	out.pair[key] = pairSkins()
end
for _, key in ipairs(OWN_SKINS) do
	Polestar.Set("ui.skin", key)
	out.pair[key] = pairSkins()
end
emit(out)
"#;

fn run() -> Value {
	emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons: vec![Addon::name("Polestar"), Addon::name("Polestar_Skins")], login: true, script: SCRIPT.into(), ..Default::default() }).remove(0)
}

#[test]
fn switching_the_skin_restyles_the_flight_timer_and_every_polestar_frame_live_1390() {
	let out = run();
	assert_eq!(out["missing"], "", "every swept frame was built");
	assert!(out["painted"].as_u64().unwrap() > 10, "the sweep saw the skinned frames: {}", out["painted"]);
	let skins = out["skins"].as_object().unwrap();
	assert_eq!(skins.len(), 6);
	for (key, s) in skins {
		assert_eq!(s["stale"], 0, "{key}: every skinned frame repainted in the skin in use");
		let frames = s["frames"].as_object().unwrap();
		assert_eq!(frames.len(), 9, "{key}: every swept frame reported");
		for (name, f) in frames {
			assert_eq!(f["skin"], json!(key), "{key}: {name} painted in it");
			// The window skin: Halo's soft veil (a panel would take the menu fill), the house drop shadow.
			assert_eq!(f["veil"], json!(key == "halo"), "{key}: {name} on the window skin");
			if key == "polestar" {
				assert_eq!(f["shadow"], true, "{name}: the house window's shadow");
			}
		}
		for b in ["item", "travel"] {
			if s[b] != json!(false) {
				assert_eq!(s[b], s["wash"], "{key}: the {b} button's hover wash is the skin's");
			}
		}
		// The guide kinds' parts (UI/GuideFrameKindCraft.lua): the craft row's Open button and a way's button, each in
		// the skin in use.
		let kind = s["kind"].as_object().unwrap();
		assert_eq!(kind.len(), 2, "{key}: every kind part reported");
		for (name, skin) in kind {
			assert_eq!(skin, &json!(key), "{key}: the profession guide's {name} painted in it");
		}
	}
	// A paired guide's two skill meters (UI/GuideFrameKindCraft.lua): both rows shown, their names in the skill colour and
	// their bars' tracks in the progress wash of the skin in use, in every look.
	let pair = out["pair"].as_object().unwrap();
	assert_eq!(pair.len(), 34, "every look swept");
	for (key, p) in pair {
		assert_eq!(p, &json!({ "shown": true, "name": [true, true], "track": [true, true] }), "{key}: the paired guide's meters painted in it");
	}
	assert_ne!(skins["polestar"]["wash"], skins["hearth"]["wash"], "the skins' hover washes differ");
	assert!(skins["polestar"]["item"] != json!(false), "the quest item button was built");
	let own = out["own"].as_object().unwrap();
	assert_eq!(own.len(), 28, "every skin of Polestar_Skins swept");
	for (key, s) in own {
		assert_eq!(s["registered"], true, "{key}: registered");
		for (name, skin) in s["kind"].as_object().unwrap() {
			// A skin drawn over another's painters names both ("atlas/polestar").
			let skin = skin.as_str().unwrap_or("");
			assert!(skin == key || skin.starts_with(&format!("{key}/")), "{key}: the profession guide's {name} painted in it: {skin}");
		}
	}
}

// Free mode's Your quests page, its line on the guide window and its tab, through every skin, live: the hand-in card
// is an action tile (`tile`), its buttons and ticks the skin's (`button`, `checkbox`; Turn off is the Main page's, below), and
// every other part of it paints from the skin's tokens (the selection wash and accent bar on the quest the arrow leads
// to, the why line, the order's line, the state glyph, the NPC line's glyph, the step's why line), so a skin or scheme
// restyles all of it without a part of its own. The Codex is tests/fixtures/codex/free-mode.json; Marshal Hale takes
// the two finished quests.
const FREE: &str = r#"
local T, F, UI = Polestar.Theme, Polestar.Free, Polestar.UI
w.accept(7001, { { text = "Ridge Gnoll slain: 0/5", required = 5 } }, "Gnoll Trouble")
w.accept(7007, { { text = "Ridge Gnoll slain: 0/3", required = 3 } }, "Gnoll Bounty")
w.accept(7002, { { text = "Boar Tusk: 0/4", required = 4, type = "item" } }, "Boar Hunt")
w.accept(7003, { { text = "Marsh Lurker slain: 0/6", required = 6 } }, "Lurkers in the Marsh")
stub.advance(1)
w.progress(7001, 1, 5)
w.progress(7007, 1, 3)
stub.advance(1)
assert(F.Start())
stub.advance(1)
F.LeaveOut(7003, true)
stub.advance(1)
UI.ShowFreeMode("quests")
stub.advance(0.3)
local P = F.Page
P.parts.OutH:Click()
stub.advance(0.1)
local GF = UI.GuideFrame
GF.Refill()
local cur
for _, r in ipairs(P.rows) do if r:IsShown() and r.Sel:IsShown() then cur = r end end
local outRow
for _, r in ipairs(P.outRows) do if r:IsShown() then outRow = r end end
local function rgb(...) local r, g, b = ...; return { r, g, b } end
local function same(a, b)
	for i = 1, 3 do if math.abs((a[i] or -1) - (b[i] or -2)) > 0.002 then return false end end
	return true
end
local out = { built = { cur = cur ~= nil, out = outRow ~= nil, group = P.groups[1] ~= nil and P.groups[1]:IsShown() }, skins = {} }
for _, key in ipairs(T.SKIN_ORDER) do
	Polestar.Set("ui.skin", key)
	stub.advance(0.1)
	local function skin(f) return f and f.psSkin and f.psSkin.skin or false end
	out.skins[key] = {
		tile = skin(P.parts.Handin), segment = skin(P.parts.Near), bringBack = skin(outRow and outRow.Back),
		check = skin(cur and cur.Check),
		sel = cur ~= nil and same(rgb(cur.Sel:GetVertexColor()), rgb(T.Wash("selected"))),
		bar = cur ~= nil and same(rgb(cur.Bar:GetVertexColor()), rgb(T.Color("accent"))),
		why = cur ~= nil and same(rgb(cur.Why:GetTextColor()), rgb(T.Color("textDim"))),
		rule = same(rgb(P.parts.Rule:GetTextColor()), rgb(T.Color("textDim"))),
		status = same(rgb(P.parts.StatusIcon:GetVertexColor()), rgb(T.Color("accent"))),
		group = P.groups[1] ~= nil and same(rgb(P.groups[1].Icon:GetVertexColor()), rgb(T.Color("success"))),
		tileIcon = same(rgb(P.parts.Handin.Icon:GetVertexColor()), rgb(T.Color("accent"))),
		stepWhy = same(rgb(GF.parts.person.Why:GetTextColor()), rgb(T.Color("textDim"))),
	}
end
emit(out)
"#;

fn free_maps() -> String {
	let codex = fixture("free-mode.json");
	let mut frames: Vec<(&String, &Value)> = codex["frames"].as_object().unwrap().iter().collect();
	frames.sort_by_key(|(id, _)| id.parse::<u64>().unwrap_or(u64::MAX));
	frames
		.into_iter()
		.map(|(id, f)| {
			format!(
				"w.addMap({id}, {{ name = {}, c = {}, left = {}, right = {}, top = {}, bottom = {} }})",
				serde_json::to_string(&codex["zones"][id.as_str()]["name"]).unwrap(),
				f["c"],
				f["left"],
				f["right"],
				f["top"],
				f["bottom"]
			)
		})
		.collect::<Vec<_>>()
		.join("\n")
}

#[test]
fn the_free_mode_page_and_its_step_line_follow_every_skin_live_through_skin_parts_and_tokens() {
	let pack = write_codex_pack(&fixture("free-mode.json"), &CodexOpts::default());
	let before = format!(
		"{}\nlocal w = stub.world\n{}\nw.level, w.race, w.raceName, w.faction = 20, \"Human\", \"Human\", \"Alliance\"\nw.class, w.className = \"WARRIOR\", \"Warrior\"\nw.moveTo(9001, 50, 50)\n",
		pack.stub_lua,
		free_maps()
	);
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], before, addons: vec![Addon::name("Polestar")], login: true, script: format!("local w = stub.world\n{FREE}"), ..Default::default() })
		.remove(0);
	assert_eq!(out["built"], json!({ "cur": true, "out": true, "group": true }), "the route, a left-out row and an NPC line were drawn");
	let skins = out["skins"].as_object().unwrap();
	assert_eq!(skins.len(), 6);
	for (key, s) in skins {
		for part in ["tile", "segment", "bringBack", "check"] {
			assert_eq!(s[part], json!(key), "{key}: {part} painted by the skin in use");
		}
		for token in ["sel", "bar", "why", "rule", "status", "group", "tileIcon", "stepWhy"] {
			assert_eq!(s[token], true, "{key}: {token} in the skin's own token");
		}
	}
}

// The Free mode page's hero (off: Polestar_FreeMode/Hero.lua), through every skin, live, in each of its
// compositions: Activate is the skin's button (`button`), and the art and text paint from the skin's tokens (the
// emblem and its glow in the accent, the quests' stars' names in the quest colour, the tagline in text, the lead in
// textDim, the line under the button in textMuted), so a skin or scheme restyles the hero without a part of its own.
const HERO: &str = r#"
local T, F, UI = Polestar.Theme, Polestar.Free, Polestar.UI
w.accept(7001, { { text = "Ridge Gnoll slain: 0/5", required = 5 } }, "Gnoll Trouble")
w.accept(7002, { { text = "Boar Tusk: 0/4", required = 4, type = "item" } }, "Boar Hunt")
w.accept(7003, { { text = "Marsh Lurker slain: 0/6", required = 6 } }, "Lurkers in the Marsh")
stub.advance(1)
UI.ShowFreeMode()
stub.advance(0.3)
local P, H = F.Page, F.Hero.parts
local function rgb(...) local r, g, b = ...; return { r, g, b } end
local function same(a, b)
	for i = 1, 3 do if math.abs((a[i] or -1) - (b[i] or -2)) > 0.002 then return false end end
	return true
end
local out = {}
for _, d in ipairs({ "sky", "polaris", "seal" }) do
	Polestar.DB().devFreeHero = d
	for _, key in ipairs(T.SKIN_ORDER) do
		Polestar.Set("ui.skin", key)
		stub.advance(0.1)
		local accent = rgb(T.Color("accent"))
		out[d .. ":" .. key] = {
			button = P.parts.Start.psSkin and P.parts.Start.psSkin.skin or false,
			emblem = same(rgb(H.Emblem:GetVertexColor()), accent),
			glow = same(rgb(H.Glow:GetVertexColor()), accent),
			title = same(rgb(H.Title:GetTextColor()), rgb(T.Color("text"))),
			lead = same(rgb(H.Lead:GetTextColor()), rgb(T.Color("textDim"))),
			note = same(rgb(H.Back:GetTextColor()), rgb(T.Color("textMuted"))),
			quest = d ~= "sky" or same(rgb(H.Labels[1].title:GetTextColor()), rgb(T.Color("quest"))),
		}
	end
end
emit(out)
"#;

#[test]
fn the_free_mode_hero_follows_every_skin_live_in_each_composition_through_the_skin_s_button_and_tokens() {
	let pack = write_codex_pack(&fixture("free-mode.json"), &CodexOpts::default());
	let before = format!(
		"{}\nlocal w = stub.world\n{}\nw.level, w.race, w.raceName, w.faction = 20, \"Human\", \"Human\", \"Alliance\"\nw.class, w.className = \"WARRIOR\", \"Warrior\"\nw.moveTo(9001, 50, 50)\n",
		pack.stub_lua,
		free_maps()
	);
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], before, addons: vec![Addon::name("Polestar")], login: true, script: format!("local w = stub.world\n{HERO}"), ..Default::default() })
		.remove(0);
	let all = out.as_object().unwrap();
	assert_eq!(all.len(), 18, "three compositions in six skins");
	for (k, s) in all {
		let skin = k.split(':').nth(1).unwrap();
		assert_eq!(s["button"], json!(skin), "{k}: Activate painted by the skin in use");
		for token in ["emblem", "glow", "title", "lead", "note", "quest"] {
			assert_eq!(s[token], true, "{k}: {token} in the skin's own token");
		}
	}
}

// The Main page while on (the hero's state line and Turn off) and the About page (its title, the four beats' numbers,
// titles and lines, the cases' glyphs), through every skin, live: Turn off is the skin's button, and the rest paints
// from the skin's tokens (the emblem and the state glyph in the accent, the text in text, the lines in textDim).
const ON_ABOUT: &str = r#"
local T, F, UI = Polestar.Theme, Polestar.Free, Polestar.UI
w.accept(7001, { { text = "Ridge Gnoll slain: 0/5", required = 5 } }, "Gnoll Trouble")
w.accept(7002, { { text = "Boar Tusk: 0/4", required = 4, type = "item" } }, "Boar Hunt")
stub.advance(1)
assert(F.Start())
stub.advance(1)
local function rgb(...) local r, g, b = ...; return { r, g, b } end
local function same(a, b)
	for i = 1, 3 do if math.abs((a[i] or -1) - (b[i] or -2)) > 0.002 then return false end end
	return true
end
local out = {}
for _, key in ipairs(T.SKIN_ORDER) do
	Polestar.Set("ui.skin", key)
	stub.advance(0.1)
	UI.ShowFreeMode("main")
	stub.advance(0.1)
	local P, H = F.Page, F.Hero.parts
	local accent = rgb(T.Color("accent"))
	local s = {
		stop = P.parts.Stop:IsShown() and P.parts.Stop.psSkin and P.parts.Stop.psSkin.skin or false,
		emblem = same(rgb(H.Emblem:GetVertexColor()), accent),
		statusIcon = same(rgb(H.StatusIcon:GetVertexColor()), accent),
		status = same(rgb(H.Status:GetTextColor()), rgb(T.Color("text"))),
		note = same(rgb(H.Back:GetTextColor()), rgb(T.Color("textMuted"))),
	}
	UI.ShowFreeMode("about")
	stub.advance(0.1)
	local A = F.About.parts
	s.title = same(rgb(A.Title:GetTextColor()), rgb(T.Color("text")))
	s.num = same(rgb(A.Beats[1].Num:GetTextColor()), accent)
	s.beat = same(rgb(A.Beats[4].Title:GetTextColor()), rgb(T.Color("text")))
	s.line = same(rgb(A.Beats[2].Text:GetTextColor()), rgb(T.Color("textDim")))
	s.when = same(rgb(A.When[2].Icon:GetVertexColor()), rgb(T.Color("textDim")))
	s.back = same(rgb(A.BackText:GetTextColor()), rgb(T.Color("textDim")))
	s.beats = #(P.Shown().beats or {})
	out[key] = s
end
emit(out)
"#;

#[test]
fn the_free_mode_main_page_on_and_its_about_page_follow_every_skin_live_through_the_skin_s_button_and_tokens() {
	let pack = write_codex_pack(&fixture("free-mode.json"), &CodexOpts::default());
	let before = format!(
		"{}\nlocal w = stub.world\n{}\nw.level, w.race, w.raceName, w.faction = 20, \"Human\", \"Human\", \"Alliance\"\nw.class, w.className = \"WARRIOR\", \"Warrior\"\nw.moveTo(9001, 50, 50)\n",
		pack.stub_lua,
		free_maps()
	);
	let out =
		emitted(&RunAddon { stubs: vec!["stub_world.lua"], before, addons: vec![Addon::name("Polestar")], login: true, script: format!("local w = stub.world\n{ON_ABOUT}"), ..Default::default() })
			.remove(0);
	let skins = out.as_object().unwrap();
	assert_eq!(skins.len(), 6);
	for (key, s) in skins {
		assert_eq!(s["stop"], json!(key), "{key}: Turn off painted by the skin in use");
		assert_eq!(s["beats"], 4, "{key}: the four beats");
		for token in ["emblem", "statusIcon", "status", "note", "title", "num", "beat", "line", "when", "back"] {
			assert_eq!(s[token], true, "{key}: {token} in the skin's own token");
		}
	}
}

// A dungeon guide outside its dungeon (Core/KindDungeon.lua, UI/GuideFrameKindDungeon.lua): its regions in the
// window, the same in every skin as it changes.
const DUNGEON_GUIDE: &str = r#"
local w = stub.world
w.addMap(1413, { name = "The Barrens", c = 1, left = 1000, right = -1000, top = 1000, bottom = -1000 })
w.level = 20
w.moveTo(1413, 52, 30)
local PAGE = { key = "wailing-caverns", name = "Wailing Caverns", map = 43, minLevel = 17, maxLevel = 24, floor = 17, players = 5,
	zoneName = "The Barrens", entrance = { map = 1413, x = 46, y = 36 } }
local D = Polestar.Dungeons
D.Load = function() return true end
D.Get = function(key) return key == PAGE.key and PAGE or nil end
D.BestAt = function() return 20 end
D.Entrance = function() return 1413, 46, 36 end
D.Attunements = function() return {} end
D.PickupPlan = function() return { dungeon = PAGE, take = {}, carried = { { id = 914 } }, later = 0 } end
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/wc", pack = "test", title = "Wailing Caverns", kind = "dungeon", dungeon = "wailing-caverns",
	minLevel = 17, maxLevel = 24, steps = { { title = "Wailing Caverns", goals = { { t = "goto", text = "Wailing Caverns", map = 1413, x = 46, y = 36, entrance = true } } } } })
Polestar.Set("ui.shown", true)
Polestar.Engine.SetGuide("test/wc")
stub.advance(1)
local GF = Polestar.UI.GuideFrame
GF.Render()
local out = { regions = {}, skins = {} }
for _, id in ipairs({ "brief", "ready", "pickups", "entrance" }) do out.regions[id] = GF.RegionShown(id) end
for _, key in ipairs(Polestar.Theme.SKIN_ORDER) do
	Polestar.Set("ui.skin", key)
	GF.Render()
	out.skins[key] = {}
	for _, id in ipairs({ "brief", "ready", "pickups", "entrance" }) do out.skins[key][id] = GF.RegionShown(id) end
end
emit(out)
"#;

#[test]
fn a_dungeon_guides_regions_follow_the_skin() {
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons: vec![Addon::name("Polestar")], login: true, script: DUNGEON_GUIDE.into(), ..Default::default() }).remove(0);
	assert_eq!(out["regions"], json!({ "brief": true, "ready": false, "pickups": false, "entrance": false }), "no ready line at 20 over the floor of 17, no pick-ups or entrance region");
	for (key, s) in out["skins"].as_object().unwrap() {
		assert_eq!(s, &out["regions"], "{key}: the same regions in every skin");
	}
}

// Atlas puts a guide's extra cards (While you're here, a class card) above the window. A dungeon guide's regions are
// rows in the window: no card of theirs, empty or not, stands above it (an empty "Quests for the run" card did, once).
const ATLAS_TAIL: &str = r#"
Polestar.Set("ui.skin", "atlas")
Polestar.Theme.SetLayout("atlas")
local function cards()
	stub.advance(0.5)
	GF.Render() GF.Layout()
	stub.advance(0.5)
	local c = _G.PolestarGuideFrameCards
	local n = 0
	for _, ch in ipairs({ c and c:GetChildren() }) do if ch:IsShown() then n = n + 1 end end
	local way = false
	for _, r in ipairs(GF.rows) do if r:IsShown() and r.psGoal and r.psGoal.t == "goto" then way = true end end
	return { stack = c ~= nil and c:IsShown() or false, shown = n, brief = GF.RegionShown("brief"), entrance = GF.RegionShown("entrance") or GF.RegionFrame("entrance") ~= nil, way = way, pickups = GF.RegionShown("pickups"), skipped = GF.RegionShown("skipped") }
end
local standard = cards()
Polestar.Set("ui.compact", true)
emit({ standard = standard, compact = cards() })
"#;

#[test]
fn atlas_shows_no_card_above_a_dungeon_guides_window() {
	let script = DUNGEON_GUIDE.replace("emit(out)", ATLAS_TAIL);
	let addons = vec![Addon::name("Polestar"), Addon::name("Polestar_Skins")];
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons, login: true, script, ..Default::default() }).remove(0);
	for mode in ["standard", "compact"] {
		let m = &out[mode];
		assert_eq!(m["stack"], false, "{mode}: no card stack above the window: {out}");
		assert_eq!(m["shown"], 0, "{mode}: no card above the window: {out}");
		assert_eq!(m["brief"], true, "{mode}: the brief stays in the window: {out}");
		assert_eq!(m["entrance"], false, "{mode}: no entrance region or card: {out}");
		assert_eq!(m["way"], true, "{mode}: the way in is the step's own row in the window: {out}");
		assert_eq!(m["pickups"], false, "{mode}: no pick-ups region: {out}");
	}
}

// The skipped line (the plan left out a quest the player skipped) is a row of the window in Atlas too, in Standard
// and Compact: no card above it, the line the window's own.
#[test]
fn atlas_keeps_the_skipped_line_in_the_window() {
	let script = DUNGEON_GUIDE
		.replace("later = 0 } end", "later = 0, skipped = { { quest = { id = 914, title = \"Leaders of the Fang\" }, by = 914 } } } end")
		.replace("Polestar.Set(\"ui.shown\", true)", "Polestar.CharState().skippedQuests = { [914] = true }\nPolestar.Set(\"ui.shown\", true)")
		.replace("emit(out)", ATLAS_TAIL);
	let addons = vec![Addon::name("Polestar"), Addon::name("Polestar_Skins")];
	let out = emitted(&RunAddon { stubs: vec!["stub_world.lua"], addons, login: true, script, ..Default::default() }).remove(0);
	for mode in ["standard", "compact"] {
		let m = &out[mode];
		assert_eq!(m["skipped"], true, "{mode}: the line shows: {out}");
		assert_eq!(m["shown"], 0, "{mode}: and no card stands above the window: {out}");
		assert_eq!(m["stack"], false, "{mode}: {out}");
	}
}
