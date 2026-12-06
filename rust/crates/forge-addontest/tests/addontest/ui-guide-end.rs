//! The end of a leveling guide (addon/Polestar/UI/GuideEnd.lua, and the guide window's banners in
//! UI/GuideFrame.lua) against the real Core + Theme + UI manifests and the fake Engine of tests/lua/stub_ui.lua,
//! given GUIDE_END's info.

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const FILES: [&str; 3] = ["Core/Core.xml", "Theme/Theme.xml", "UI/UI.xml"];

const HELPERS: &str = r#"
local E = Polestar.Engine
GE, GF = Polestar.UI.GuideEnd, Polestar.UI.GuideFrame
ENDED, NEXT, CHOICE = {}, "forever/alliance/02-westfall", false
E.GuideEnded = function(id) return ENDED[id] == true end
E.NextGuide = function() return NEXT end
E.StartNext = function(id) uistub.calls[#uistub.calls + 1] = { "StartNext", id }; return true end
E.GetRouteChoice = function(id)
	if not CHOICE then return nil end
	return { from = id, fromTitle = "Elwynn Forest", recommended = "a", options = {
		{ id = "a", title = "Westfall", zoneName = "Westfall", minLevel = 12, maxLevel = 17, recommended = true },
		{ id = "b", title = "Darkshore", zoneName = "Darkshore", minLevel = 12, maxLevel = 17 },
	} }
end
function lastCall(name)
	for i = #uistub.calls, 1, -1 do if uistub.calls[i][1] == name then return uistub.calls[i] end end
	return false
end
function info(t) t.guideId = uistub.elwynn; return t end
function view()
	local F = PolestarGuideEnd
	stub.advance(1)
	local point, rel, relPoint = F:GetPoint(1)
	return {
		shown = F:IsShown(), title = F.Title:GetText(),
		next = F.Art:IsShown() and F.Next:GetText() or false, text = F.Text:IsShown() and F.Text:GetText() or false,
		go = F.Go:IsShown() and F.Go.Label:GetText() or false, later = F.Later.Label:GetText(),
		strata = F:GetFrameStrata(), point = point, alpha = F:GetAlpha(),
	}
end
"#;

fn run(script: &str) -> Value {
	emitted(&RunAddon { stubs: vec!["stub_ui.lua"], addons: vec![Addon::files("Polestar", &FILES)], script: ["uistub.install()", "stub.login()", HELPERS, script].join("\n"), ..Default::default() })
		.remove(0)
}

/// Text with the colour escapes taken out.
fn plain(v: &Value) -> String {
	let s = v.as_str().unwrap_or("");
	let mut out = String::new();
	let mut rest = s;
	while let Some(i) = rest.find('|') {
		out.push_str(&rest[..i]);
		let tail = &rest[i..];
		if tail.starts_with("|c") && tail.len() >= 10 {
			rest = &tail[10..];
		} else if let Some(after) = tail.strip_prefix("|r") {
			rest = after;
		} else {
			out.push('|');
			rest = &tail[1..];
		}
	}
	out.push_str(rest);
	out
}

// The window opens for the guide in the tab the player is in. A guide that ends in another tab (worked on in the
// background while the player is in Free mode or another guide: Fitz, 2026-12-02) waits until the player switches to
// that tab, unless its end went meanwhile.
#[test]
fn an_end_in_another_tab_waits_until_the_player_switches_to_it() {
	let out = run(r#"
		uistub.openTabs({ { uistub.elwynn, 3 }, { "forever/alliance/02-westfall", 1 } }, 2)
		ENDED[uistub.elwynn] = true
		Polestar.Fire("GUIDE_END", uistub.elwynn, info({ next = NEXT }))
		local r = { away = PolestarGuideEnd and PolestarGuideEnd:IsShown() or false }
		E.SelectTab(1)
		r.back = view()
		Polestar.UI.GuideEnd.Hide()
		r.once = (E.SelectTab(2) or true) and (E.SelectTab(1) or true) and PolestarGuideEnd:IsShown()
		-- Its end gone before the switch (a reset): nothing to say.
		E.SelectTab(2)
		Polestar.Fire("GUIDE_END", uistub.elwynn, info({ next = NEXT }))
		ENDED[uistub.elwynn] = nil
		E.SelectTab(1)
		r.gone = PolestarGuideEnd:IsShown()
		emit(r)"#);
	assert_eq!(out["away"], false, "{out}");
	assert_eq!(out["back"]["shown"], true, "{out}");
	assert_eq!(plain(&out["back"]["title"]), "You've completed\nElwynn Forest (1–13)");
	assert_eq!(out["once"], false, "told once: {out}");
	assert_eq!(out["gone"], false, "{out}");
}

#[test]
fn a_guide_done_whole_says_completed_and_close_closes_it_without_starting_the_next_guide() {
	let out = run(r#"
		uistub.setGuide(uistub.elwynn, 1); uistub.complete()
		Polestar.Fire("GUIDE_END", uistub.elwynn, info({ next = NEXT }))
		local r = view()
		PolestarGuideEnd.Later:Click()
		r.start, r.after = lastCall("StartNext"), PolestarGuideEnd:IsShown()
		Polestar.Fire("GUIDE_END", uistub.elwynn, info({ next = NEXT }))
		PolestarGuideEnd.Later:Click()
		r.again = { shown = PolestarGuideEnd:IsShown(), goto = lastCall("Goto") }
		emit(r)"#);
	assert_eq!(plain(&out["title"]), "You've completed\nElwynn Forest (1–13)");
	assert_eq!(out["later"], "Close");
	assert_eq!(out["start"], false, "Close closes, the guide window still offers the next guide");
	assert_eq!(out["after"], false);
	assert_eq!(out["again"], json!({ "shown": false, "goto": false }));
}

#[test]
fn a_route_choice_or_no_next_guide_says_so_in_the_text_and_closes_with_its_one_button() {
	let out = run(r#"
		uistub.setGuide(uistub.elwynn, 1); uistub.complete()
		CHOICE = true
		Polestar.Fire("GUIDE_END", uistub.elwynn, info({ choose = true }))
		local r = { choice = view() }
		PolestarGuideEnd.Later:Click()
		r.routeChoice = PolestarRouteChoice and PolestarRouteChoice:IsShown() or false
		CHOICE = false
		Polestar.Fire("GUIDE_END", uistub.elwynn, info({}))
		r.none = view()
		emit(r)"#);
	assert_eq!(out["choice"]["go"], false);
	assert_eq!(out["choice"]["later"], "Close");
	assert_eq!(out["choice"]["text"], "Pick where you want to level next.");
	assert_eq!(out["choice"]["next"], false);
	assert_eq!(out["routeChoice"], false, "the guide window offers the choice, not this window");
	assert_eq!(out["none"]["go"], false);
	assert_eq!(out["none"]["later"], "Close");
	assert_eq!(out["none"]["text"], "Nice work. Pick your next guide to keep going.");
}

#[test]
fn continue_automatically_says_in_the_banner_that_it_moved_on_and_no_banner_offers_the_next_guide() {
	let out = run(r#"
		uistub.setGuide(uistub.elwynn, 3)
		local B = GF.parts.banner
		local r = { before = B:IsShown() }
		-- An end on record with a step open (one brought back): no "end of this guide" banner any more.
		ENDED[uistub.elwynn] = true
		GF.Layout()
		r.ended = B:IsShown()
		uistub.setGuide("forever/alliance/02-westfall", 1)
		Polestar.Fire("GUIDE_CONTINUED", uistub.elwynn, "forever/alliance/02-westfall")
		r.continued = B:IsShown() and B.Text:GetText() or false
		stub.advance(21)
		r.gone = B:IsShown()
		emit(r)"#);
	assert_eq!(out["before"], false);
	assert_eq!(out["ended"], false);
	assert_eq!(out["continued"], "Elwynn Forest complete — continuing with Westfall");
	assert_eq!(out["gone"], false);
}

// The window in front of the player at the end offers the next guide (#4836): Start <guide> as the main action, Close
// beside it; it starts the next guide in the guide's tab, shows the guide window and closes. A route choice or no next
// guide keeps Close alone (the other tests).
#[test]
fn a_finished_guide_with_a_next_guide_offers_start_beside_close_and_start_starts_it() {
	let out = run(r#"
		uistub.setGuide(uistub.elwynn, 1); uistub.complete()
		Polestar.Set("ui.shown", false)
		Polestar.Fire("GUIDE_END", uistub.elwynn, info({ next = NEXT }))
		local r = view()
		local F = PolestarGuideEnd
		r.beside = select(2, F.Later:GetPoint(1)) == F.Go
		F.Go:Click()
		r.start, r.after, r.guideWindow = lastCall("StartNext"), F:IsShown(), Polestar.Get("ui.shown")
		emit(r)"#);
	assert_eq!(out["go"], "Start Westfall");
	assert_eq!(out["later"], "Close");
	assert_eq!(out["beside"], true, "Close beside it, Start on the right");
	assert_eq!(out["start"], json!(["StartNext", "forever/alliance/human/01-elwynn-forest"]));
	assert_eq!(out["after"], false);
	assert_eq!(out["guideWindow"], true);
}

// Under "Next: Westfall (12–17)", where the character stands against it (#4836), from their level with the XP bar's
// part, floored to a tenth as the guide window writes a level: right on time from a level under its start through its
// top level, ahead past that, behind (in the warning colour) further under its start. None at level 60, and none
// without a next guide.
#[test]
fn under_the_next_guide_the_end_says_where_the_character_stands_against_its_levels() {
	let out = run(r#"
		uistub.setGuide(uistub.elwynn, 1); uistub.complete()
		local P = uistub.player
		P.xpMax = 1000
		local function at(level, xp)
			P.level, P.xp = level, xp
			Polestar.UI.GuideEnd.Hide()
			Polestar.Fire("GUIDE_END", uistub.elwynn, info({ next = NEXT }))
			local F = PolestarGuideEnd
			stub.advance(1)
			return F.Standing:IsShown() and F.Standing:GetText() or false
		end
		local r = {
			under = at(11, 880), start = at(12, 0), top = at(17, 999), aLevelUnder = at(11, 0),
			pastTop = at(18, 0), behind = at(9, 500), ahead = at(18, 500), oneAhead = at(19, 0),
		}
		r.tall = PolestarGuideEnd:GetHeight()
		r.maxed = at(60, 0)
		r.short = PolestarGuideEnd:GetHeight()
		P.level, P.xp = 11, 500
		CHOICE = true
		Polestar.Fire("GUIDE_END", uistub.elwynn, info({ choose = true }))
		stub.advance(1)
		r.choice = PolestarGuideEnd.Standing:IsShown()
		CHOICE = false
		emit(r)"#);
	assert_eq!(out["under"], "Level 11.8: right on time", "88% of level 11 is 11.8, under the start by less than a level");
	assert_eq!(out["start"], "Level 12: right on time");
	assert_eq!(out["top"], "Level 17.9: right on time", "inside its levels");
	assert_eq!(out["pastTop"], "Level 18: right on time", "just past its top level");
	assert_eq!(out["aLevelUnder"], "Level 11: right on time");
	assert_eq!(plain(&out["behind"]), "2.5 levels behind: the next guide's quests will be harder");
	assert!(out["behind"].as_str().unwrap().starts_with("|c"), "behind is a warning");
	assert_eq!(out["ahead"], "0.5 levels ahead", "past its top level");
	assert_eq!(out["oneAhead"], "1 level ahead");
	assert_eq!(out["maxed"], false, "none at level 60");
	assert!(out["tall"].as_f64().unwrap() > out["short"].as_f64().unwrap(), "the line makes the window taller");
	assert_eq!(out["choice"], false);
}

// The quests still in the log that a later guide hands in (Engine.CarriedQuests): listed under "Carried to later
// guides" with the guide that hands each in and its levels, six at most and "+N more"; none, and the list is gone.
#[test]
fn the_end_lists_the_quests_a_later_guide_hands_in_with_that_guide() {
	let out = run(r#"
		uistub.setGuide(uistub.elwynn, 1); uistub.complete()
		local list = { { quest = 1, title = "Sceptre of Light", guideId = NEXT }, { quest = 2, title = "Lost Letter", guideId = "gone/guide" } }
		for i = 3, 8 do list[i] = { quest = i, title = "Quest " .. i, guideId = NEXT } end
		E.CarriedQuests = function(id) return id == uistub.elwynn and list or {} end
		Polestar.Fire("GUIDE_END", uistub.elwynn, info({ next = NEXT }))
		stub.advance(1)
		local F = PolestarGuideEnd
		local r = { head = F.CarriedHead:IsShown() and F.CarriedHead:GetText() or false, list = F.Carried:IsShown() and F.Carried:GetText() or false, tall = F:GetHeight() }
		Polestar.UI.GuideEnd.Hide()
		list = {}
		Polestar.Fire("GUIDE_END", uistub.elwynn, info({ next = NEXT }))
		stub.advance(1)
		r.none = { head = F.CarriedHead:IsShown(), list = F.Carried:IsShown(), tall = F:GetHeight() }
		emit(r)"#);
	assert_eq!(out["head"], "Carried to later guides");
	assert_eq!(
		out["list"],
		"Sceptre of Light · Westfall (12–17)\nLost Letter\nQuest 3 · Westfall (12–17)\nQuest 4 · Westfall (12–17)\nQuest 5 · Westfall (12–17)\nQuest 6 · Westfall (12–17)\n+2 more"
	);
	assert_eq!(out["none"]["head"], false);
	assert_eq!(out["none"]["list"], false);
	assert!(out["tall"].as_f64().unwrap() > out["none"]["tall"].as_f64().unwrap(), "the list makes the window taller");
}

// Held back by a fight, the end shows once it is over, with its chime.
#[test]
fn an_end_held_back_by_a_fight_shows_after_it_with_its_chime() {
	let out = run(r#"
		uistub.setGuide(uistub.elwynn, 1); uistub.complete()
		local played = 0
		Polestar.UI.ClassCard.GameSoundOn = function() return true end
		local play = Polestar.PlaySound
		Polestar.PlaySound = function(...) played = played + 1 end
		stub.inCombat = true
		Polestar.Fire("GUIDE_END", uistub.elwynn, info({ next = NEXT }))
		local r = { inFight = PolestarGuideEnd and PolestarGuideEnd:IsShown() or false }
		stub.inCombat = false; stub.fire("PLAYER_REGEN_ENABLED"); stub.advance(1)
		r.after, r.chimes = PolestarGuideEnd:IsShown(), played
		Polestar.PlaySound = play
		emit(r)"#);
	assert_eq!(out, json!({ "inFight": false, "after": true, "chimes": 1 }));
}
