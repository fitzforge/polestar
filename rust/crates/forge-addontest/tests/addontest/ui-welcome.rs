//! Install (addon/Polestar/UI/Welcome.lua, the welcome it grew out of) against the real Core + Theme + UI
//! manifests and the fake Engine of tests/lua/stub_ui.lua: once per new character (PolestarCharDB.welcomeSeen =
//! 1), every page while the account has not had it (PolestarDB.welcomeSeen = 1), the 1-screen Welcome back card
//! alone after that; never in combat (a fight sends it aside), never during a cinematic, never over the route
//! choice; Setup (Full Polestar vs Polestar Lite), How you level (Guided Routes vs Free Mode), Helpers (four
//! reversible toggle tiles), Pick a look (skins, schemes, Standard vs Transparent live preview) and Start; the
//! stop's name over the step dots, Back, "Use the usual for the rest" on a pick page, Continue and Start; a pick
//! card writing its setting at once and turning the page; Enter, Backspace, the number keys and Escape; scaled
//! down to fit a small screen; opened by /polestar install (and /polestar welcome), About's Install tile and the
//! settings window's search.

use forge_addontest::{emitted, truthy, Addon, RunAddon};
use serde_json::{json, Value};

const FILES: [&str; 3] = ["Core/Core.xml", "Theme/Theme.xml", "UI/UI.xml"];

// Saved variables: an account that has had its Install, a character Polestar knew before Install had a flag,
// one that has seen it, one still due.
const ACCOUNT_SEEN: &str = "PolestarDB = { schema = 1, settings = {}, welcomeSeen = 1 }";
const ACCOUNT_NEW: &str = "PolestarDB = { schema = 1, settings = {} }";
const CHAR_KNOWN: &str = "PolestarCharDB = { schema = 1 }";
const CHAR_SEEN: &str = "PolestarCharDB = { schema = 1, welcomeSeen = 1 }";
const CHAR_DUE: &str = "PolestarCharDB = { schema = 1, welcomeSeen = 0 }";

const HEAD: &str = r#"local savedSeen = PolestarDB and PolestarDB.welcomeSeen
local savedChar = PolestarCharDB and PolestarCharDB.welcomeSeen
uistub.install()
Polestar.DB().welcomeSeen = savedSeen
Polestar.CharState().welcomeSeen = savedChar"#;

const TAIL: &str = r#"stub.login()
local Wel = Polestar.UI.Welcome
function shown() return PolestarWelcome ~= nil and PolestarWelcome:IsShown() end
function title() return (select(4, Wel.Page())) end
function key() return (Wel.Page()) end
-- "2 of 5": the page's place, as the footer says it.
function step() local _, at, n = Wel.Page(); return at .. " of " .. n end
-- The dots: how many show, which one is the accent capsule (the one wider than the rest, once its width has
-- grown: the width it is going to).
function dots()
	local n, on, widest, ties = 0, nil, 0, 0
	for i, d in ipairs(PolestarWelcome.Dots.list) do
		if d:IsShown() then
			n = n + 1
			local w = d.psW or d:GetWidth()
			if w > widest then on, widest, ties = i, w, 1 elseif w == widest then ties = ties + 1 end
		end
	end
	if ties > 1 then on = nil end
	return n .. ":" .. tostring(on)
end
-- Every page's title, walking on via Continue >.
function titles()
	local out = {}
	repeat
		out[#out + 1] = title()
		if PolestarWelcome.Next:IsShown() then
			PolestarWelcome.Next:Click()
		else
			break
		end
	until not shown() or #out > 10
	return out
end
-- Optional module settings the Helpers tiles write when those modules are loaded.
function helpersModules()
	Polestar.RegisterDefaults("qol", {
		skipGossip = true, stepGossip = true, instantQuestText = true,
		itemButton = true, targetButton = true, oldRanks = true, levelUpSpells = true,
		trainerPanel = true, ridingReminder = true, wearOffer = true, rewardHighlight = true,
	})
	Polestar.RegisterDefaults("gear", { enabled = true })
	Polestar.RegisterDefaults("rares", { enabled = true })
	Polestar.RegisterDefaults("dungeons", { enabled = true, headsUp = true })
	Polestar.RegisterDefaults("nav", { alerts = true })
	Polestar.RegisterDefaults("lookup", { enabled = true })
	Polestar.RegisterDefaults("groupFinder", { enabled = true })
	Polestar.RegisterDefaults("maps", { zoneLevels = true, coords = true, flightTimer = true, instances = true, reveal = "tint" })
end
function plain(s) return (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
-- The names of a group's option cards shown, and the one picked.
function cards(g)
	local names, picked = {}, nil
	for _, c in ipairs(g.cards) do
		if c:IsShown() then
			names[#names + 1] = c.Name:GetText()
			if c.psSelected then picked = c.Name:GetText() end
		end
	end
	return { names = names, picked = picked or false, shown = g.Title:IsShown() }
end
function card(g, name)
	for _, c in ipairs(g.cards) do if c:IsShown() and c.Name:GetText() == name then return c end end
end"#;

// uistub.install marks Install seen for every other UI test; here the account and the character keep what
// their saved variables (and the addon loading) made of them.
fn run_with(script: &str, saved: Option<String>, before: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		addons: vec![Addon::files("Polestar", &FILES)],
		saved: saved.map(|s| ("Polestar".to_string(), s)).into_iter().collect(),
		script: format!("{HEAD}\n{before}\n{TAIL}\n{script}"),
		..Default::default()
	})
	.remove(0)
}

fn run(script: &str) -> Value {
	run_with(script, None, "")
}

#[test]
fn a_new_character_sees_install_once_shortly_after_login_opening_it_marks_the_character_closing_it_the_account() {
	let out = run(r#"
		local atLogin = shown()
		stub.advance(3)
		local after = shown()
		local first = title()
		local at = { step = step(), dots = dots(), text = PolestarWelcome.Step:GetText(), back = PolestarWelcome.Back:IsShown(),
			rest = PolestarWelcome.Rest:IsShown(), next = PolestarWelcome.Next:IsShown() }
		local open = { char = PolestarCharDB.welcomeSeen, account = PolestarDB.welcomeSeen or false }
		PolestarWelcome.Close:Click()
		emit({ atLogin = atLogin, after = after, first = first, at = at, open = open, closed = not shown(),
			char = PolestarCharDB.welcomeSeen, account = PolestarDB.welcomeSeen })"#);
	assert_eq!(
		out,
		json!({ "atLogin": false, "after": true, "first": "Hello, Testchar",
			"at": { "step": "1 of 6", "dots": "6:1", "text": "Setup", "back": false, "rest": true, "next": true },
			"open": { "char": 1, "account": false }, "closed": true, "char": 1, "account": 1 }),
		"a reload or logout with it still up does not show it again"
	);
}

#[test]
fn a_character_with_saved_data_and_no_flag_never_gets_it_unasked_even_on_an_account_that_never_saw_it() {
	let out = run_with("stub.advance(10)\nemit({ shown = shown(), char = PolestarCharDB.welcomeSeen, account = PolestarDB.welcomeSeen or false })", Some(format!("{ACCOUNT_NEW}\n{CHAR_KNOWN}")), "");
	assert_eq!(out, json!({ "shown": false, "char": 1, "account": false }));
}

#[test]
fn a_later_login_of_a_character_that_has_seen_it_does_not_show_it() {
	let out = run_with("stub.advance(10)\nemit({ shown = shown() })", Some(format!("{ACCOUNT_SEEN}\n{CHAR_SEEN}")), "");
	assert_eq!(out["shown"], false);
}

#[test]
fn a_later_character_opens_on_the_welcome_back_card_with_start_and_change_setup() {
	let out = run_with(
		r#"
		stub.advance(3)
		local F = PolestarWelcome
		local p = F.pages.finish.Body
		local pills = {}
		for _, b in ipairs(p.Pills) do if b:IsShown() then pills[#pills + 1] = b.Text:GetText() end end
		local login = {
			key = key(), step = step(), dots = dots(), head = p.Head:GetText(), back = p.Back:IsShown(),
			check = p.Glyph:IsShown(), prev = F.Back:IsShown(),
			pills = pills,
			changeSetup = F.ChangeSetup:IsShown() and F.ChangeSetup.Label:GetText() or false,
			start = F.Start:IsShown() and F.Start.Label:GetText() or false,
		}
		F.ChangeSetup:Click()
		local changed = { key = key(), step = step() }
		F.Close:Click()
		SlashCmdList.POLESTAR("install")
		emit({ login = login, changed = changed, install = step(), char = PolestarCharDB.welcomeSeen })"#,
		Some(ACCOUNT_SEEN.to_string()),
		"",
	);
	assert_eq!(
		out["login"],
		json!({
			"key": "finish", "step": "1 of 1", "dots": "0:nil", "head": "Welcome back, Testchar",
			"back": true, "check": false, "prev": false,
			"pills": ["Full Polestar", "Guided Routes", "Balanced", "Polestar"],
			"changeSetup": "Change setup", "start": "Start playing"
		}),
		"the account's settings come with it: straight to the 1-screen Welcome back card"
	);
	assert_eq!(out["changed"], json!({ "key": "welcome", "step": "1 of 6" }), "Change setup re-enters the wizard at Step 1");
	assert_eq!(out["install"], "1 of 6", "/polestar install shows every page");
	assert_eq!(out["char"], 1);
}

#[test]
fn a_due_install_that_never_opened_shows_at_the_next_login() {
	let out = run_with("stub.advance(3)\nemit({ shown = shown() })", Some(format!("{ACCOUNT_SEEN}\n{CHAR_DUE}")), "");
	assert_eq!(out["shown"], true);
}

#[test]
fn an_account_that_saw_the_old_beta_notice_still_gets_install_on_a_new_character_and_the_old_flag_goes() {
	let out =
		run_with("stub.advance(3)\nemit({ shown = shown(), old = PolestarDB.betaNoticeSeen or false })", Some("PolestarDB = { schema = 1, settings = {}, betaNoticeSeen = true }".to_string()), "");
	assert_eq!(out, json!({ "shown": true, "old": false }));
}

#[test]
fn step_one_offers_full_polestar_vs_polestar_lite_and_step_two_asks_how_they_level() {
	let out = run(r#"
		Wel.Show()
		local F = PolestarWelcome
		local named = title()
		local body = F.pages.welcome.Body
		local modeCards = { F.ModePicker.Cards[1].Title:GetText(), F.ModePicker.Cards[2].Title:GetText() }
		-- Click Polestar Lite: switches ui.mode and trims to 4 steps; Continue > moves to Pathing.
		F.ModePicker.Cards[2]:Click("LeftButton")
		local liteStep = step()
		F.Next:Click()
		local liteAfter = { key = key(), step = step() }
		-- Back to Setup, pick Full Polestar: Continue > moves to How you level (playstyle).
		F.Back:Click()
		F.ModePicker.Cards[1]:Click("LeftButton")
		F.Next:Click()
		local psKey = key()
		local pk = F.Picks.playstyle
		local parts, chosen = {}, nil
		for i, c in ipairs(pk.cards) do
			parts[i] = { c.Title:GetText(), c.Desc:GetText() ~= "", c.Key:GetText() }
			if c.psSelected then chosen = c.Title:GetText() end
		end
		-- Free Mode (Lookup/Free.lua, not loaded here) as the last page asks it.
		Polestar.Free = { IsOn = function() return false end, Toggle = function() end }
		pk.cards[2]:Click()
		local free = { key = key(), chosen = pk.cards[2].psSelected, accept = Polestar.Get("behavior.autoAccept") }
		F.Next:Click()
		free.after = key()
		Wel.Show("playstyle")
		pk.cards[1]:Click()
		local backGuided = { key = key(), accept = Polestar.Get("behavior.autoAccept") }
		F:Hide()
		uistub.player = {}
		Wel.Show()
		emit({ named = named, ask = body.Ask:GetText(), modeCards = modeCards, liteStep = liteStep, liteAfter = liteAfter,
			psKey = psKey, cards = parts, chosen = chosen, free = free, backGuided = backGuided, anonymous = title() })"#);
	assert_eq!(out["named"], "Hello, Testchar");
	assert_eq!(out["anonymous"], "Welcome to Polestar", "without a name");
	assert_eq!(out["modeCards"], json!(["Full Polestar", "Polestar Lite"]));
	assert_eq!(out["liteStep"], "1 of 4");
	assert_eq!(out["liteAfter"], json!({ "key": "route", "step": "2 of 4" }), "Polestar Lite skips Play Style and Helpers straight to Pathing");
	assert_eq!(out["psKey"], "playstyle");
	assert_eq!(out["cards"], json!([["Guided Routes", true, "1"], ["Free Mode", true, "2"]]), "a card per play style, each with its number key");
	assert_eq!(out["chosen"], "Guided Routes", "the style the settings match shows chosen");
	assert_eq!(out["free"], json!({ "key": "playstyle", "chosen": true, "accept": false, "after": "helpers" }), "written at once; Continue > turns to Helpers");
	assert_eq!(out["backGuided"], json!({ "key": "playstyle", "accept": true }));
}

#[test]
fn the_last_page_names_the_suggested_guide_on_its_painting_for_this_character_leaving_out_what_is_unknown() {
	let out = run(r#"
		local g = uistub.guides[uistub.suggest]
		local function facts() return plain(PolestarWelcome.pages.finish.Hero.For:GetText()) end
		local function again() PolestarWelcome:Hide(); Wel.Show("finish"); return facts() end
		Wel.Show("finish")
		local h = PolestarWelcome.pages.finish.Hero
		local first = { title = title(), chip = h.Chip:IsShown() and h.Chip.Text:GetText(), facts = facts(),
			start = PolestarWelcome.Start.Label:GetText() }
		g.title = "First Steps"
		local other = again()
		uistub.player = { name = "Testchar", level = 7 }
		local levelOnly = again()
		uistub.player = {}
		Polestar.Compat.GetZoneText = function() return nil end
		local nothing = again()
		uistub.suggest = nil
		local none = again()
		emit({ first = first, other = other, levelOnly = levelOnly, nothing = nothing,
			none = { title = title(), facts = none, chip = h.Chip:IsShown(), start = PolestarWelcome.Start.Label:GetText() } })"#);
	assert_eq!(
		out["first"],
		json!({ "title": "Elwynn Forest", "chip": "Levels 1\u{2013}13",
			"facts": "Your first guide, for your level 4 Human Warrior", "start": "Start playing" }),
		"a guide named for the zone already says where"
	);
	assert_eq!(out["other"], "Your first guide, for your level 4 Human Warrior in Elwynn Forest");
	assert_eq!(out["levelOnly"], "Your first guide, for your level 7 character in Elwynn Forest");
	assert_eq!(out["nothing"], "Your first guide");
	assert_eq!(
		out["none"],
		json!({ "title": "Choose your first guide", "facts": "Polestar has no guide to suggest for where you are.",
			"chip": false, "start": "Choose a guide" })
	);
}

#[test]
fn the_close_button_and_escape_close_it_and_mark_it_seen_too() {
	let out = run(r#"
		stub.advance(3)
		PolestarWelcome.Close:Click()
		local x = { closed = not shown(), seen = PolestarCharDB.welcomeSeen }
		PolestarCharDB.welcomeSeen = 0
		Wel.Show()
		local special = false
		for _, n in ipairs(UISpecialFrames) do if n == "PolestarWelcome" then special = true end end
		PolestarWelcome:Hide()
		emit({ x = x, special = special, seen = PolestarCharDB.welcomeSeen })"#);
	assert_eq!(out, json!({ "x": { "closed": true, "seen": 1 }, "special": true, "seen": 1 }));
}

#[test]
fn in_combat_it_waits_for_the_fight_to_end() {
	let out = run_with(
		r#"
		stub.advance(3)
		local during = { shown = shown(), char = PolestarCharDB.welcomeSeen }
		stub.inCombat = false
		stub.fire("PLAYER_REGEN_ENABLED")
		emit({ during = during, after = shown(), seen = PolestarDB.welcomeSeen or false })"#,
		None,
		"stub.inCombat = true",
	);
	assert_eq!(out, json!({ "during": { "shown": false, "char": 0 }, "after": true, "seen": false }));
}

#[test]
fn a_fight_that_starts_with_it_up_sends_it_aside_unmarked_and_it_comes_back_on_the_same_page_after() {
	let out = run(r#"
		stub.advance(3)
		PolestarWelcome.Next:Click()
		local before = { key = key(), step = step() }
		stub.fire("PLAYER_REGEN_DISABLED")
		stub.inCombat = true
		local during = { shown = shown(), account = PolestarDB.welcomeSeen or false }
		stub.inCombat = false
		stub.fire("PLAYER_REGEN_ENABLED")
		emit({ before = before, during = during, after = { shown = shown(), key = key(), step = step() },
			account = PolestarDB.welcomeSeen or false })"#);
	assert_eq!(
		out,
		json!({ "before": { "key": "playstyle", "step": "2 of 6" }, "during": { "shown": false, "account": false },
			"after": { "shown": true, "key": "playstyle", "step": "2 of 6" }, "account": false }),
		"never over a fight, and the fight does not use it up"
	);
}

// A new character's first login plays the intro cinematic. As it starts, the client's CinematicFrame opens as
// a full-screen panel: CloseAllWindows hides every special window (Install is one) and the UI hides until it
// ends.
const CINEMATIC: &str = r#"
function InCinematic() return stub.cinematic == true end
function cinematic(on)
	stub.cinematic = on
	if on then
		for _, name in ipairs(UISpecialFrames) do local f = _G[name]; if f and f:IsShown() then f:Hide() end end
		stub.fire("CINEMATIC_START", true, 0)
	else
		stub.fire("CINEMATIC_STOP")
	end
end"#;

#[test]
fn the_intro_cinematic_does_not_use_it_up_closed_as_the_cinematic_starts_it_comes_back_on_the_same_page_after_it() {
	let out = run_with(
		r#"
		stub.advance(3)
		PolestarWelcome.Next:Click()
		local before = { shown = shown(), step = step() }
		cinematic(true)
		stub.advance(5)
		local during = { shown = shown(), account = PolestarDB.welcomeSeen or false }
		cinematic(false)
		stub.advance(2)
		emit({ before = before, during = during, after = shown(), step = step(), key = key(),
			account = PolestarDB.welcomeSeen or false })"#,
		None,
		CINEMATIC,
	);
	assert_eq!(
		out,
		json!({
			"before": { "shown": true, "step": "2 of 6" },
			"during": { "shown": false, "account": false },
			"after": true, "step": "2 of 6", "key": "playstyle", "account": false,
		})
	);
}

#[test]
fn a_cinematic_playing_when_install_is_due_holds_it_until_the_cinematic_ends() {
	let out = run_with(
		r#"
		cinematic(true)
		stub.advance(3)
		local during = { shown = shown(), char = PolestarCharDB.welcomeSeen }
		cinematic(false)
		stub.advance(2)
		emit({ during = during, after = shown(), first = title(), char = PolestarCharDB.welcomeSeen })"#,
		None,
		CINEMATIC,
	);
	assert_eq!(out, json!({ "during": { "shown": false, "char": 0 }, "after": true, "first": "Hello, Testchar", "char": 1 }));
}

#[test]
fn it_never_opens_over_the_route_choice_it_waits_for_that_window_to_close_and_steps_aside_if_one_opens() {
	let out = run_with(
		r#"
		local E = Polestar.Engine
		E.GetRouteChoice = function(id)
			return { from = id, options = { { id = "a", title = "A", recommended = true }, { id = "b", title = "B" } } }
		end
		E.PendingRouteChoice = function() return "x" end
		local RC = Polestar.UI.RouteChoice
		Polestar.Fire("ROUTE_CHOICE", "x")
		stub.advance(3)
		local underChoice = shown()
		RC.Hide()
		local afterChoice = shown()
		Polestar.Fire("ROUTE_CHOICE", "x")
		local overWelcome = { welcome = shown(), choice = RC.IsShown(), char = PolestarCharDB.welcomeSeen }
		RC.Hide()
		emit({ underChoice = underChoice, afterChoice = afterChoice, overWelcome = overWelcome, back = shown(), key = key(),
			step = step() })"#,
		Some(ACCOUNT_SEEN.to_string()),
		"",
	);
	assert_eq!(out["underChoice"], false);
	assert_eq!(out["afterChoice"], true);
	assert_eq!(out["overWelcome"], json!({ "welcome": false, "choice": true, "char": 1 }), "stepped aside, already marked shown");
	assert_eq!(out["back"], true);
	assert_eq!(out["key"], "finish", "it comes back on the page it left");
	assert_eq!(out["step"], "1 of 1", "with the pages it started with");
}

#[test]
fn the_pages_with_the_stops_name_the_step_dots_back_the_usual_continue_and_the_start_button_on_the_last_page() {
	let out = run(r#"
		Wel.Show()
		local F = PolestarWelcome
		local keys, steps, texts, marks, buttons = {}, {}, {}, {}, {}
		for i = 1, 6 do
			keys[i], steps[i], marks[i], texts[i] = key(), step(), dots(), F.Step:GetText()
			buttons[i] = { back = F.Back:IsShown(), rest = F.Rest:IsShown(), next = F.Next:IsShown(),
				finish = F.Finish:IsShown(), start = F.Start:IsShown(), browse = F.Browse:IsVisible() }
			if i < 6 then F.Next:Click() end
		end
		local function own(k) local P = F.pages[k]; return math.ceil(P.Hero:GetHeight() + P.Body:GetHeight() + 22) + 56 + 2 end
		local height, top = F:GetHeight(), F:GetTop()
		local fits = math.abs(height - own("finish")) < 0.01
		F.Back:Click()
		local point, _, _, _, y = F:GetPoint(1)
		local back = { key = key(), fits = math.abs(F:GetHeight() - own("look")) < 0.01, top = point == "TOP" and math.abs(y - top) < 0.01 }
		for _ = 1, 6 do F.Back:Click() end
		local first = key()
		stub.advance(1)
		emit({ keys = keys, steps = steps, texts = texts, marks = marks, buttons = buttons, back = back, first = first,
			fits = fits, idle = Polestar.Anim.Active() })"#);
	assert_eq!(out["keys"], json!(["welcome", "playstyle", "helpers", "route", "look", "finish"]));
	assert_eq!(out["steps"], json!(["1 of 6", "2 of 6", "3 of 6", "4 of 6", "5 of 6", "6 of 6"]));
	assert_eq!(out["texts"], json!(["Setup", "How you level", "Helpers", "Pathing", "Look & layout", "Start"]), "the footer names the stop");
	assert_eq!(out["marks"], json!(["6:1", "6:2", "6:3", "6:4", "6:5", "6:6"]), "the current page is the accent capsule");
	assert_eq!(
		out["buttons"],
		json!([
			{ "back": false, "rest": true, "next": true, "finish": false, "start": false, "browse": false },
			{ "back": true, "rest": false, "next": true, "finish": false, "start": false, "browse": false },
			{ "back": true, "rest": false, "next": true, "finish": false, "start": false, "browse": false },
			{ "back": true, "rest": false, "next": true, "finish": false, "start": false, "browse": false },
			{ "back": true, "rest": false, "next": true, "finish": false, "start": false, "browse": false },
			{ "back": true, "rest": false, "next": false, "finish": false, "start": true, "browse": true },
		])
	);
	assert_eq!(out["back"], json!({ "key": "look", "fits": true, "top": true }), "each page its own height, the top edge kept");
	assert_eq!(out["fits"], true, "the window takes the page shown, no blank room under it");
	assert_eq!(out["first"], "welcome", "Back stops at the first page");
	assert_eq!(out["idle"], 0, "nothing runs per frame once it has settled");
}

#[test]
fn use_the_usual_for_the_rest_goes_to_the_last_page_and_writes_nothing() {
	let out = run(r#"
		helpersModules()
		stub.advance(3)
		local F = PolestarWelcome
		local get = Polestar.Get
		local function now() return { get("ui.mode"), get("behavior.autoAccept"), get("qol.targetButton"), get("ui.scheme") } end
		local before = now()
		local label = F.Rest.Label:GetText()
		F.Rest:Click()
		emit({ label = label, key = key(), step = step(), before = before, now = now(), stored = next(PolestarDB.settings) == nil })"#);
	assert_eq!(out["label"], "Use defaults");
	assert_eq!(out["key"], "finish");
	assert_eq!(out["step"], "6 of 6");
	assert_eq!(out["before"], json!(["full", true, true, "dusk"]), "the defaults on a fresh account");
	assert_eq!(out["now"], out["before"], "nothing written");
	assert_eq!(out["stored"], true);
}

// Helpers (four clean toggle tiles): Quest Automation, Alerts & Advice, While You're Here, Extra Tools; all ON
// by default, each writing its underlying settings cleanly and reversing back on with a second click.
// #2805 (#2592): opens with QoL/target settings painted cleanly without unbound-Refresh errors.
#[test]
fn the_helpers_page_switches_each_group_from_its_tile_and_reverses_cleanly() {
	let out = run(r#"
		helpersModules()
		Wel.Show("helpers")
		local F = PolestarWelcome
		local p = F.pages.helpers.Body
		local get = Polestar.Get
		local function tile(name) for _, t in ipairs(F.Tiles) do if t:IsShown() and t.Name:GetText() == name then return t end end end
		local names = {}
		for _, t in ipairs(F.Tiles) do if t:IsShown() then names[#names + 1] = t.Name:GetText() end end
		local start = { title = title(), next = F.Next.Label:GetText(),
			alerts = tile("Alerts & Advice").psOn, state = tile("Alerts & Advice").State:GetText(),
			hudAlerts = F.HudStage.psState.alerts }
		-- Flip Alerts & Advice OFF, verify every popup/advice setting turned off, then flip back ON
		tile("Alerts & Advice"):Click()
		local alertsOff = {
			on = tile("Alerts & Advice").psOn,
			hudAlerts = F.HudStage.psState.alerts,
			oldRanks = get("qol.oldRanks"),
			train = get("behavior.trainReminder"),
			riding = get("qol.ridingReminder"),
			gear = get("gear.enabled"),
			rares = get("rares.enabled"),
			navAlerts = get("nav.alerts"),
		}
		tile("Alerts & Advice"):Click()
		local alertsOn = {
			on = tile("Alerts & Advice").psOn,
			oldRanks = get("qol.oldRanks"),
			train = get("behavior.trainReminder"),
			gear = get("gear.enabled"),
			rares = get("rares.enabled"),
		}
		-- Flip Quest Automation OFF (leaves targetButton controlled by Target helper)
		tile("Quest Automation"):Click()
		local autoOff = { get("behavior.autoAccept"), get("behavior.autoTurnin"), get("qol.itemButton"), get("qol.targetButton") }
		-- Flip it back ON, then turn While You're Here OFF
		tile("Quest Automation"):Click()
		tile("While You're Here"):Click()
		local whOff = { get("behavior.whileHere"), get("behavior.whileHereVendors") }
		Wel.Show("finish")
		local rows = {}
		for _, r in ipairs(F.pages.finish.Body.Rows) do if r:IsShown() then rows[#rows + 1] = { r.Label:GetText(), r.Value:GetText() } end end
		emit({ names = names, start = start, alertsOff = alertsOff, alertsOn = alertsOn, autoOff = autoOff, whOff = whOff, rows = rows })"#);
	assert_eq!(out["names"], json!(["Quest Automation", "Alerts & Advice", "While You're Here", "Extra Tools"]));
	assert_eq!(
		out["start"],
		json!({ "title": "Helpers & targeting", "next": "Continue",
			"alerts": true, "state": "On", "hudAlerts": true })
	);
	assert_eq!(
		out["alertsOff"],
		json!({ "on": false, "hudAlerts": false, "oldRanks": false, "train": "off", "riding": false, "gear": false, "rares": false, "navAlerts": false })
	);
	assert_eq!(out["alertsOn"], json!({ "on": true, "oldRanks": true, "train": "2", "gear": true, "rares": true }));
	assert_eq!(out["autoOff"], json!([false, false, false, true]));
	assert_eq!(out["whOff"], json!([false, false]));
	assert_eq!(
		out["rows"],
		json!([["Setup", "Full Polestar"], ["How you level", "Guided Routes"], ["Helpers", "3 of 4 on \u{b7} Target List"], ["Pathing", "Balanced \u{b7} Line"], ["Look & layout", "Polestar \u{b7} Standard"]])
	);
}

#[test]
fn the_look_page_lists_the_looks_beside_a_preview_loads_them_only_once_shown_and_switches_standard_and_transparent_live() {
	let out = run(r#"
		Wel.Show()
		local before = Polestar.UI.Options ~= nil
		PolestarWelcome:Hide()
		Wel.Show("look")
		local F = PolestarWelcome
		local p = F.pages.look.Body
		local names, picked = {}, nil
		for _, r in ipairs(F.Skins) do
			if r:IsShown() then
				names[#names + 1] = r.Name:GetText()
				if r.psSelected then picked = r.Name:GetText() end
			end
		end
		local function find(name) for _, r in ipairs(F.Skins) do if r.Name:GetText() == name then return r end end end
		local loaded = { options = Polestar.UI.Options ~= nil, card = Polestar.Theme.DrawSkinCard ~= nil, art = p.Preview.Art:IsShown() }
		local fresh = { picked = picked, preview = p.PreviewName:GetText(), scheme = p.SchemeTitle:IsShown(), cards = #F.Schemes,
			style = cards(F.WindowStyle) }
		-- Flip Window style to Transparent live and back to Standard
		card(F.WindowStyle, "Transparent"):Click()
		local trans = { setting = Polestar.Get("ui.style"), picked = cards(F.WindowStyle).picked, bare = p.Preview.Art.psSkinCard.win.psBare or false }
		card(F.WindowStyle, "Transparent"):Click("RightButton")
		local std = { setting = Polestar.Get("ui.style"), picked = cards(F.WindowStyle).picked, bare = p.Preview.Art.psSkinCard.win.psBare or false }
		-- The pointer previews a look without putting it on.
		stub.RunScript(find("Blizzard"), "OnEnter")
		local hover = { preview = p.PreviewName:GetText(), line = p.PreviewLine:GetText() ~= "", skin = Polestar.Get("ui.skin") }
		stub.RunScript(find("Blizzard"), "OnLeave")
		stub.advance(0.2)
		local left = p.PreviewName:GetText()
		find("Blizzard"):Click()
		local now = { skin = Polestar.Get("ui.skin"), live = Polestar.Theme.SkinId(), picked = find("Blizzard").psSelected,
			preview = p.PreviewName:GetText(), scheme = p.SchemeTitle:IsShown(), shown = shown() }
		find("Blizzard"):Click("RightButton")
		emit({ before = before, names = names, loaded = loaded, fresh = fresh, trans = trans, std = std, hover = hover, left = left, now = now,
			reset = { Polestar.Get("ui.skin"), p.SchemeTitle:IsShown() }, title = title() })"#);
	assert_eq!(out["before"], false, "nothing of the settings' addon before the page shows");
	assert_eq!(out["title"], "Look & layout");
	let names = out["names"].as_array().unwrap();
	for look in ["Polestar", "Halo", "Hearth", "WoW Forever", "Blizzard", "Classic"] {
		assert!(names.contains(&json!(look)), "{look} listed: {names:?}");
	}
	assert_eq!(out["loaded"], json!({ "options": true, "card": true, "art": true }), "the settings' skin picker draws the preview");
	assert_eq!(out["fresh"]["picked"], "Polestar");
	assert_eq!(out["fresh"]["style"], json!({ "names": ["Standard", "Transparent"], "picked": "Standard", "shown": true }));
	assert_eq!(out["trans"], json!({ "setting": "transparent", "picked": "Transparent", "bare": true }), "Transparent updates the live preview");
	assert_eq!(out["std"], json!({ "setting": "standard", "picked": "Standard", "bare": false }), "right-click resets to Standard");
	assert_eq!(out["hover"], json!({ "preview": "Blizzard", "line": true, "skin": "polestar" }), "previewed, not put on");
	assert_eq!(out["left"], "Polestar", "back to the look in use");
	assert_eq!(
		out["now"],
		json!({ "skin": "blizzard", "live": "blizzard", "picked": true, "preview": "Blizzard", "scheme": false, "shown": true }),
		"put on at once; the house look's schemes go with it"
	);
	assert_eq!(out["reset"], json!(["polestar", true]), "right-click puts the house look back");
}

#[test]
fn the_look_page_offers_the_colour_scheme_from_its_cards_live_and_the_gamepads_button_names_while_a_gamepad_is_in_use() {
	let out = run(r#"
		Wel.Show("look")
		local get = Polestar.Get
		local F = PolestarWelcome
		local schemes, selected = {}, nil
		for _, c in ipairs(F.Schemes) do
			if c:IsShown() then
				schemes[#schemes + 1] = c.Name:GetText()
				if c.psSelected then selected = c.Name:GetText() end
			end
		end
		local before = { Polestar.Theme.Color("bg") }
		F.Schemes[3]:Click()
		local after = { Polestar.Theme.Color("bg") }
		local now
		for _, c in ipairs(F.Schemes) do if c.psSelected then now = c.Name:GetText() end end
		F.Schemes[3]:Click("RightButton")
		local mouse = cards(F.Glyphs).shown
		Polestar.Gamepad.IsActive = function() return true end
		Wel.Show("look")
		local pad = cards(F.Glyphs)
		card(F.Glyphs, "PlayStation (shapes)"):Click()
		emit({ schemes = schemes, selected = selected, scheme = F.Schemes[3].psValue, now = now, live = before[1] ~= after[1],
			reset = get("ui.scheme") or "default", mouse = mouse, pad = pad, glyphs = get("gamepad.glyphs") })"#);
	assert_eq!(out["schemes"], json!(["Dusk", "Night", "Graphite"]), "one card per scheme on offer");
	assert_eq!(out["selected"], "Dusk");
	assert_eq!(out["scheme"], "graphite");
	assert_eq!(out["now"], "Graphite", "the clicked card is marked at once");
	assert_eq!(out["live"], true, "the window re-themes in front of the player");
	assert_ne!(out["reset"], "graphite", "right-click puts the default back");
	assert_eq!(out["mouse"], false, "no gamepad, no button names");
	assert_eq!(out["pad"], json!({ "names": ["Automatic", "Xbox (A, B, X, Y)", "PlayStation (shapes)"], "picked": "Automatic", "shown": true }));
	assert_eq!(out["glyphs"], "playstation");
}

// A skin that brings its own ground colours leaves a scheme nothing to change: the look page offers no scheme
// under it; a skin that leaves the grounds to the scheme keeps the cards.
#[test]
fn the_look_page_leaves_the_colour_scheme_out_under_a_skin_that_brings_its_own_grounds() {
	let out = run(r#"
		local T = Polestar.Theme
		local function n() local k = 0 for _, c in ipairs(PolestarWelcome.Schemes) do if c:IsShown() then k = k + 1 end end return k end
		Wel.Show("look")
		local house = n()
		local own = T.SkinToken
		T.SkinToken = function(name) if name == "bg" then return 0.91, 0.86, 0.75, 1 end end
		Wel.Show("look")
		local paper = { n = n(), title = PolestarWelcome.pages.look.Body.SchemeTitle:IsShown() }
		T.SkinToken = function(name) if name == "glow" then return 1, 0.5, 0, 1 end end
		Wel.Show("look")
		local trim = n()
		T.SkinToken = own
		emit({ house = house, paper = paper, trim = trim })"#);
	assert_eq!(out["house"], 3, "the house look: its schemes");
	assert_eq!(out["paper"], json!({ "n": 0, "title": false }), "its own grounds: a scheme would change nothing");
	assert_eq!(out["trim"], 3, "the grounds left to the scheme: its cards stay");
}

#[test]
fn the_last_page_says_all_is_set_with_a_row_per_page_start_playing_takes_the_main_button_and_finish_shows_once_the_guide_is_open() {
	let out = run(r#"
		Wel.Show("finish")
		local F = PolestarWelcome
		local p = F.pages.finish.Body
		local rows = {}
		for _, r in ipairs(p.Rows) do if r:IsShown() then rows[#rows + 1] = { r.Label:GetText(), r.Value:GetText(), r.Change.Label:GetText() } end end
		local first = { start = F.Start:IsShown(), finish = F.Finish:IsShown(), head = p.Head:GetText(), check = p.Glyph:IsShown(),
			back = p.Back:IsShown() }
		p.Rows[1].Change:Click()
		local changed = key()
		uistub.setGuide(uistub.suggest)
		Wel.Show("finish")
		local open = { start = F.Start:IsShown(), finish = F.Finish:IsShown() }
		F.Finish:Click()
		emit({ rows = rows, first = first, changed = changed, open = open,
			finished = { closed = not shown(), seen = PolestarDB.welcomeSeen, char = PolestarCharDB.welcomeSeen } })"#);
	assert_eq!(
		out["rows"],
		json!([
			["Setup", "Full Polestar", "Change"],
			["How you level", "Guided Routes", "Change"],
			["Helpers", "3 of 3 on", "Change"],
			["Pathing", "Balanced \u{b7} Line", "Change"],
			["Look & layout", "Polestar \u{b7} Standard", "Change"]
		])
	);
	assert_eq!(out["first"], json!({ "start": true, "finish": false, "head": "You're all set", "check": true, "back": false }));
	assert_eq!(out["changed"], "welcome", "Change goes back to that page");
	assert_eq!(out["open"], json!({ "start": false, "finish": true }), "the guide open already: Finish instead of Start playing");
	assert_eq!(out["finished"], json!({ "closed": true, "seen": 1, "char": 1 }), "Finish closes it, a close like any other");
}

#[test]
fn the_last_page_says_where_to_change_it_all_later_over_one_row_of_links_settings_opening_the_settings() {
	let out = run(r#"
		Wel.Show("finish")
		local F = PolestarWelcome
		local p = F.pages.finish.Body
		local links = {}
		for i, l in ipairs(p.Links) do links[i] = l:IsVisible() and l.Label:GetText() end
		local _, _, _, x1, y1 = F.Settings:GetPoint(1)
		local _, _, _, x2, y2 = F.Browse:GetPoint(1)
		local later = p.Later:IsShown() and plain(p.Later:GetText())
		F.Settings:Click()
		emit({ later = later, links = links, row = y1 == y2 and x2 > x1,
			settings = { closed = not shown(), page = Polestar.UI.Options and Polestar.UI.Options.page and Polestar.UI.Options.page.key } })"#);
	assert_eq!(out["later"], "Every choice here is in Settings, and its search finds any setting by name. Install opens again from there, or with /polestar install.");
	assert_eq!(out["links"], json!(["Settings", "Join us on Discord", "Community guides"]));
	assert_eq!(out["row"], true, "the links side by side on one row");
	assert_eq!(out["settings"]["closed"], true);
	assert!(truthy(&out["settings"]["page"]), "the settings window opens: {}", out["settings"]);
}

// 0.4.2.1: players have played the routes, so the Install no longer calls them beta; the note comes back only
// while ns.routesBeta is set again.
#[test]
fn the_beta_callout_on_the_last_page_follows_ns_routesbeta() {
	let out = run(r#"
		Wel.Show("finish")
		local F = PolestarWelcome
		local n = F.pages.finish.Body.Beta
		local function note() return { chip = n.Chip:IsShown(), head = n.Head:IsShown(), text = n.Text:IsShown() and (n.Text:GetText() or "") ~= "" } end
		local proven = note()
		F:Hide()
		Polestar.routesBeta = true
		Wel.Show("finish")
		emit({ proven = proven, beta = note() })"#);
	assert_eq!(out["proven"], json!({ "chip": false, "head": false, "text": false }), "no beta note by default");
	assert_eq!(out["beta"], json!({ "chip": true, "head": true, "text": true }), "the note and its Beta chip while the routes are in beta");
}

#[test]
fn the_last_pages_discord_link_opens_the_copy_window_with_the_invite() {
	let out = run(r#"
		Wel.Show("finish")
		local link = PolestarWelcome.Discord
		local kind = link:GetObjectType()
		link:Click()
		emit({ kind = kind, copy = PolestarCopy ~= nil and PolestarCopy:IsShown() and PolestarCopy.Box:GetText(),
			shared = Polestar.DiscordURL })"#);
	assert_eq!(out["kind"], "Button");
	assert!(truthy(&out["shared"]) && out["copy"] == out["shared"], "the copy window holds the shared invite: {}", out["copy"]);
}

#[test]
fn the_last_page_start_playing_opens_the_suggested_guide_browse_guides_opens_the_picker_both_close_it() {
	let out = run(r#"
		Wel.Show("finish")
		local F = PolestarWelcome
		F.Start:Click()
		local opened
		for _, c in ipairs(uistub.calls) do if c[1] == "OpenTab" or c[1] == "SetGuide" then opened = c[2] end end
		local closed = not shown()
		Wel.Show("finish")
		F.Browse:Click()
		emit({ opened = opened, suggest = uistub.suggest, closed = closed,
			picker = PolestarPicker ~= nil and PolestarPicker:IsShown(), browseClosed = not shown(), seen = PolestarDB.welcomeSeen })"#);
	assert_eq!(out["opened"], out["suggest"]);
	assert_eq!(out["closed"], true);
	assert_eq!(out["picker"], true);
	assert_eq!(out["browseClosed"], true);
	assert_eq!(out["seen"], 1);

	let none = run(r#"
		uistub.suggest = nil
		Wel.Show("finish")
		PolestarWelcome.Start:Click()
		emit({ picker = PolestarPicker ~= nil and PolestarPicker:IsShown(), closed = not shown() })"#);
	assert_eq!(none, json!({ "picker": true, "closed": true }));
}

#[test]
fn enter_takes_the_main_button_backspace_goes_back_number_keys_pick_on_a_pick_page_every_other_key_goes_on_to_the_game() {
	let out = run(r#"
		Wel.Show()
		local F = PolestarWelcome
		local passed = {}
		F.SetPropagateKeyboardInput = function(_, on) passed[#passed + 1] = on end
		local function press(k) passed = {}; stub.RunScript(F, "OnKeyDown", k); return passed[1] end
		local enter = press("ENTER")
		local afterEnter = key()
		local nine = press("9")
		local two = press("2")
		local afterTwo = key()
		local next = press("ENTER")
		local afterNext = key()
		local back = press("BACKSPACE")
		local afterBack = key()
		local w = press("W")
		local esc = press("ESCAPE")
		local unmoved = key()
		Wel.Show(6)
		local last = key()
		press("ENTER")
		emit({ enter = enter, afterEnter = afterEnter, nine = nine, two = two, afterTwo = afterTwo,
			next = next, afterNext = afterNext, back = back, afterBack = afterBack, w = w, esc = esc, unmoved = unmoved, last = last,
			started = not shown(), seen = PolestarDB.welcomeSeen })"#);
	assert_eq!(
		out,
		json!({ "enter": false, "afterEnter": "playstyle", "nine": true, "two": false, "afterTwo": "playstyle",
			"next": false, "afterNext": "helpers", "back": false, "afterBack": "playstyle", "w": true, "esc": true, "unmoved": "playstyle",
			"last": "finish", "started": true, "seen": 1 }),
		"Enter takes Continue >; a card's number selects it; Backspace goes back; the rest (Escape too) goes on to the game"
	);
}

#[test]
fn taller_than_the_screen_it_scales_itself_down_to_fit_and_back_up_on_a_screen_with_room() {
	let out = run(r#"
		Wel.Show()
		local F = PolestarWelcome
		local roomy = F:GetScale()
		F:Hide()
		-- A large UI scale: 1080 screen pixels at 2 are 540 UI units.
		local h = UIParent.height
		UIParent.height = 540
		Wel.Show()
		local small = { scale = F:GetScale(), fits = F:GetHeight() * F:GetScale() <= 540 - 48 + 0.01 }
		F:Hide()
		UIParent.height = h
		Wel.Show()
		emit({ roomy = roomy, small = small, again = F:GetScale() })"#);
	assert_eq!(out["roomy"], 1.0);
	assert!(out["small"]["scale"].as_f64().unwrap() < 1.0, "scaled down: {}", out["small"]);
	assert_eq!(out["small"]["fits"], true, "the whole window on the screen, a margin round it");
	assert_eq!(out["again"], 1.0);
}

#[test]
fn show_takes_a_page_by_key_or_by_number_among_the_pages_shown() {
	let out = run(r#"
		Wel.Show(2)
		local two = key()
		Wel.Show("mode")
		local modeAlias = key()
		Wel.Show("look")
		local look = key()
		Wel.Show("questing")
		local gone = key()
		Wel.Show("beta")
		emit({ two = two, modeAlias = modeAlias, look = look, gone = gone, unknown = key() })"#);
	assert_eq!(out, json!({ "two": "playstyle", "modeAlias": "welcome", "look": "look", "gone": "welcome", "unknown": "welcome" }));
}

#[test]
fn polestar_install_its_welcome_alias_and_abouts_install_tile_reopen_it_on_its_first_page_with_every_page() {
	let out = run(r#"
		stub.advance(3)
		PolestarWelcome.Close:Click()
		Polestar.UI.ShowOptions("about")
		local tile = Polestar.UI.Options.view.Install
		local about = { label = tile.Title:GetText() }
		tile:Click()
		about.shown, about.title, about.step = shown(), title(), step()
		PolestarWelcome:Hide()
		SlashCmdList.POLESTAR("install")
		local install = { shown = shown(), title = title(), step = step() }
		PolestarWelcome:Hide()
		SlashCmdList.POLESTAR("welcome")
		emit({ about = about, install = install, welcome = { shown = shown(), title = title(), step = step() } })"#);
	let first = json!({ "shown": true, "title": "Hello, Testchar", "step": "1 of 6" });
	assert_eq!(out["about"], json!({ "label": "Install", "shown": true, "title": "Hello, Testchar", "step": "1 of 6" }));
	assert_eq!(out["install"], first);
	assert_eq!(out["welcome"], first, "its old name still opens it");
}

#[test]
// The settings window's header has no Install button (it read as installing the addon): About's tile and the
// search have it.
fn the_settings_windows_header_has_no_install_button_and_its_search_finds_install_by_install_setup_wizard_and_first_run() {
	let out = run(r#"
		Polestar.UI.ShowOptions("guide")
		local win = PolestarOptions
		local inHeader = false
		for _, f in ipairs({ win.Header:GetChildren() }) do
			if rawget(f, "Label") and f.Label.GetText and f.Label:GetText() == "Install" and f:IsShown() then inHeader = true end
		end
		local header = { button = rawget(win, "Install") ~= nil, inHeader = inHeader }
		local O = Polestar.UI.Options
		local found = {}
		for _, q in ipairs({ "install", "setup", "wizard", "first run" }) do
			local groups = O.Search(q)
			local hit
			for _, g in ipairs(groups) do
				for _, c in ipairs(g.controls) do if c.button == "Install" then hit = hit or { title = g.title, label = c.label } end end
			end
			found[q] = hit or false
		end
		for _, g in ipairs(O.Search("wizard")) do
			for _, c in ipairs(g.controls) do if c.button == "Install" then c.onClick() end end
		end
		emit({ header = header, found = found, opened = shown() and step() })"#);
	assert_eq!(out["header"], json!({ "button": false, "inHeader": false }), "no Install in the header");
	// Install sits on Setup > Profiles' Install & updates card, where a first install and troubleshooting look.
	let hit = json!({ "title": "Profiles  \u{b7}  Profiles  \u{b7}  Install & updates", "label": "Set Polestar up again" });
	assert_eq!(out["found"], json!({ "install": hit.clone(), "setup": hit.clone(), "wizard": hit.clone(), "first run": hit }));
	assert_eq!(out["opened"], "1 of 6", "the result opens it, every page");
}
