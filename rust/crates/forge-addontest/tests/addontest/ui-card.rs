//! The guide window's card one person at a time (#843): the focus's goals in full, every other person of the step
//! on one summary line that opens in place, finished goals folding into "✓ N done" (pop, hold, fold, count), the
//! height cap with its scroll, Along the way not repeating the step, and "Show the whole step". Against the real
//! Core + Theme + UI manifests and the fake Engine (tests/lua/stub_ui.lua).

use forge_addontest::{emitted, is_match, text, Addon, RunAddon};
use serde_json::{json, Value};

const FILES: [&str; 3] = ["Core/Core.xml", "Theme/Theme.xml", "UI/UI.xml"];

const HELPERS: &str = r#"
local function plain(s) return ((s or ""):gsub("|c%x%x%x%x%x%x%x%x", "")):gsub("|r", "") end
local function visibleRows()
	local out = {}
	for _, r in ipairs(GF.rows) do if r:IsShown() then out[#out + 1] = r end end
	return out
end
local function rowFor(subject)
	for _, r in ipairs(visibleRows()) do
		if r.psGoal and r.psGoal.subject == subject then return r end
	end
end
local function subjects()
	local out = {}
	for _, r in ipairs(visibleRows()) do out[#out + 1] = r.psGoal.subject end
	return out
end
-- The goals area top to bottom: a row's subject, a line's text (plain), "+" on an opened line.
local function items()
	local out = {}
	for _, f in ipairs(GF.CardItems()) do
		if f.psLine then
			local open = f.Chevron:GetTexture():match("chevron%-up") and "+" or ""
			out[#out + 1] = "[" .. plain(f.Text:GetText()) .. "]" .. open
		else
			out[#out + 1] = f.psGoal.subject
		end
	end
	return out
end
local function lineFor(needle)
	for _, l in ipairs(GF.lines) do
		if l:IsShown() and plain(l.Text:GetText()):find(needle, 1, true) then return l end
	end
end
local function sameColor(fs, name)
	local r, g, b = fs:GetTextColor()
	local tr, tg, tb = Polestar.Theme.Color(name)
	return math.abs(r - tr) < 0.002 and math.abs(g - tg) < 0.002 and math.abs(b - tb) < 0.002
end
-- A step shaped like Dun Morogh's Brewnall Village for a gnome (#843, the reporter's screenshot): three persons,
-- then the field work, 13 goals. A sample: its names and ids are Classic's where they exist.
local function brewnall()
	local function G(t, f) f.t = t; return f end
	local DM = 1426
	local steps = uistub.guides[uistub.elwynn].steps
	steps[#steps + 1] = { title = "Brewnall Village", note = "Gretta Ganter's dock is the first stop.", goals = {
		G("accept", { verb = "Accept", subject = "Gretta's errand", subjectKind = "quest", quest = 98326, npc = 1, npcName = "Gretta Ganter", map = DM, x = 30.2, y = 45.7, status = "active" }),
		G("accept", { verb = "Accept", subject = "Bitter Rivals", subjectKind = "quest", quest = 310, npc = 1374, npcName = "Marleth Barleybrew", map = DM, x = 30.2, y = 45.8, status = "active" }),
		G("turnin", { verb = "Turn in", subject = "Evershine", subjectKind = "quest", quest = 318, npc = 1373, npcName = "Rejold Barleybrew", map = DM, x = 30.2, y = 45.9, status = "active" }),
		G("accept", { verb = "Accept", subject = "The Perfect Stout", subjectKind = "quest", quest = 315, npc = 1373, npcName = "Rejold Barleybrew", map = DM, x = 30.2, y = 45.9, status = "pending" }),
		G("accept", { verb = "Accept", subject = "A Favor for Evershine", subjectKind = "quest", quest = 319, npc = 1373, npcName = "Rejold Barleybrew", map = DM, x = 30.2, y = 45.9, status = "pending" }),
		G("kill", { verb = "Kill", subject = "Ice Claw Bear", subjectKind = "npc", npc = 1196, quest = 319, optional = true, progress = { cur = 0, max = 6 }, status = "pending" }),
		G("kill", { verb = "Kill", subject = "Elder Crag Boar", subjectKind = "npc", npc = 1127, quest = 319, optional = true, progress = { cur = 0, max = 8 }, status = "pending" }),
		G("kill", { verb = "Kill", subject = "Snow Leopard", subjectKind = "npc", npc = 1201, quest = 319, optional = true, progress = { cur = 0, max = 8 }, status = "pending" }),
		G("kill", { verb = "Kill", subject = "Elder Crag Boars", subjectKind = "npc", npc = 1127, quest = 319, progress = { cur = 0, max = 8 }, status = "pending" }),
		G("kill", { verb = "Kill", subject = "Snow Leopards", subjectKind = "npc", npc = 1201, quest = 319, progress = { cur = 0, max = 8 }, status = "pending" }),
		G("collect", { verb = "Collect", subject = "Restabilization Cog", subjectKind = "item", item = 3083, quest = 412, progress = { cur = 0, max = 1 }, status = "active" }),
		G("collect", { verb = "Collect", subject = "Gyromechanic Gear", subjectKind = "item", item = 3084, quest = 412, progress = { cur = 0, max = 1 }, status = "active" }),
		G("goto", { verb = "Go to", subject = "Frostmane Hold", subjectKind = "place", map = DM, x = 25.1, y = 50.9, status = "pending" }),
	} }
	return #steps
end
-- Every 0.05 s for `seconds`, fn(t) (t from now).
local function frames(seconds, fn)
	local t = 0
	while t < seconds - 1e-9 do
		stub.advance(0.05)
		t = t + 0.05
		fn(t)
	end
end
"#;

fn run_with(script: &str, before: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_ui.lua"],
		before: before.into(),
		addons: vec![Addon::files("Polestar", &FILES)],
		script: format!("uistub.install()\nstub.login()\nlocal GF, UI = Polestar.UI.GuideFrame, Polestar.UI\nlocal F = PolestarGuideFrame\n{HELPERS}\n{script}"),
		..Default::default()
	})
}

fn run(script: &str) -> Vec<Value> {
	run_with(script, "")
}

fn f(v: &Value) -> f64 {
	v.as_f64().unwrap_or_else(|| panic!("not a number: {v}"))
}

fn strings(v: &Value) -> Vec<String> {
	v.as_array().unwrap().iter().map(|x| text(x).to_string()).collect()
}

#[test]
fn a_brewnall_hub_shows_the_first_person_s_goal_and_one_line_for_each_other_person_and_the_field_work() {
	let out = run(r#"
		uistub.setGuide(uistub.elwynn, brewnall())
		stub.advance(1)
		local P = GF.parts
		local calm = { person = P.person.Name:GetText(), items = items(), after = P.after:IsShown(), h = F:GetHeight() }
		Polestar.Set("ui.wholeStep", true)
		local whole = { items = items(), after = plain(P.after.Text:GetText()), persons = P.after.Count:GetText(), h = F:GetHeight() }
		Polestar.Set("ui.wholeStep", false)
		emit({ calm = calm, whole = whole, back = items() })"#)
	.remove(0);
	let calm = &out["calm"];
	assert_eq!(calm["person"], "Gretta Ganter");
	assert_eq!(
		strings(&calm["items"]),
		["Gretta's errand", "[Then: Marleth Barleybrew  ·  Accept “Bitter Rivals”]", "[Then: Rejold Barleybrew  ·  1 hand-in, 2 quests]", "[Then out here: 7 kills and items]",],
		"the person to talk to now in full; every other person and the field work on one line: one or two goals named, more counted"
	);
	assert!(calm["items"].as_array().unwrap().len() <= 5);
	assert_eq!(calm["after"], false, "the lines already say who comes next");
	// "Show the whole step": the list as before, with "Then:" and the count of persons.
	assert_eq!(out["whole"]["items"].as_array().unwrap().len(), 13);
	assert!(!strings(&out["whole"]["items"]).iter().any(|s| s.starts_with('[')), "no summary lines");
	assert_eq!(out["whole"]["after"], "Then: Marleth Barleybrew");
	assert_eq!(out["whole"]["persons"], "Person 1 of 3");
	assert!(f(&out["calm"]["h"]) < f(&out["whole"]["h"]) - 150.0, "the card is far shorter: {} vs {}", out["calm"]["h"], out["whole"]["h"]);
	assert_eq!(out["back"], out["calm"]["items"], "turned off again, the card reads one person at a time");
}

#[test]
fn a_summary_line_opens_its_person_s_goals_in_place_a_second_click_or_the_focus_moving_on_closes_it() {
	let out = run(r#"
		local s = brewnall()
		uistub.setGuide(uistub.elwynn, s)
		local line = lineFor("Rejold")
		stub.RunScript(line, "OnClick", "LeftButton")
		local opened = items()
		stub.RunScript(lineFor("Rejold"), "OnClick", "LeftButton")
		local closed = items()
		stub.RunScript(lineFor("Rejold"), "OnClick", "LeftButton")
		uistub.goal(s, 1).status = "done"
		uistub.update()
		emit({ opened = opened, closed = closed, moved = items(), person = GF.parts.person.Name:GetText() })"#)
	.remove(0);
	assert_eq!(
		strings(&out["opened"]),
		[
			"Gretta's errand",
			"[Then: Marleth Barleybrew  ·  Accept “Bitter Rivals”]",
			"[Then: Rejold Barleybrew]+",
			"Evershine",
			"The Perfect Stout",
			"A Favor for Evershine",
			"[Then out here: 7 kills and items]",
		],
		"a look ahead: Rejold's goals right under his line, which then names only him"
	);
	assert_eq!(
		strings(&out["closed"]),
		["Gretta's errand", "[Then: Marleth Barleybrew  ·  Accept “Bitter Rivals”]", "[Then: Rejold Barleybrew  ·  1 hand-in, 2 quests]", "[Then out here: 7 kills and items]"]
	);
	assert_eq!(out["person"], "Marleth Barleybrew");
	assert_eq!(
		strings(&out["moved"]),
		["[Gretta Ganter]", "Bitter Rivals", "[Then: Rejold Barleybrew  ·  1 hand-in, 2 quests]", "[Then out here: 7 kills and items]"],
		"the next person opens by itself; the one opened by hand closes; the person done is one line"
	);
}

#[test]
fn a_person_whose_goals_another_person_splits_reads_on_one_summary_line() {
	// Shaped like Darkshore's Auberdine step: Thundris Windweaver's accepts with another person's between them.
	let out = run(r#"
		local function G(t, f) f.t = t; f.subjectKind = "quest"; f.map = 1439; return f end
		local steps = uistub.guides[uistub.elwynn].steps
		steps[#steps + 1] = { title = "Auberdine", goals = {
			G("accept", { verb = "Accept", subject = "Deep Ocean, Vast Sea", quest = 982, npc = 6301, npcName = "Gorbold Steelhand", status = "active" }),
			G("accept", { verb = "Accept", subject = "Bashal'Aran", quest = 954, npc = 3649, npcName = "Thundris Windweaver", status = "active" }),
			G("accept", { verb = "Accept", subject = "Expanding Horizons", quest = 97914, npc = 3649, npcName = "Thundris Windweaver", status = "active" }),
			G("accept", { verb = "Accept", subject = "The Tower of Althalaxx", quest = 965, npc = 3657, npcName = "Sentinel Elissa Starbreeze", status = "active" }),
			G("accept", { verb = "Accept", subject = "Tools of the Highborne", quest = 958, npc = 3649, npcName = "Thundris Windweaver", status = "active" }),
		} }
		local s = #steps
		uistub.setGuide(uistub.elwynn, s)
		local ahead = items()
		for gi = 1, 3 do uistub.goal(s, gi).status = "done" end
		uistub.update()
		local between = items()
		stub.RunScript(lineFor("Thundris"), "OnClick", "LeftButton")
		emit({ ahead = ahead, between = between, opened = items(), person = GF.parts.person.Name:GetText() })"#)
	.remove(0);
	assert_eq!(
		strings(&out["ahead"]),
		["Deep Ocean, Vast Sea", "[Then: Thundris Windweaver  ·  3 quests]", "[Then: Sentinel Elissa Starbreeze  ·  Accept “The Tower of Althalaxx”]"],
		"Thundris's three accepts on his one line, before the person who splits them"
	);
	assert_eq!(out["person"], "Sentinel Elissa Starbreeze");
	assert_eq!(
		strings(&out["between"]),
		["[Gorbold Steelhand]", "The Tower of Althalaxx", "[Then: Thundris Windweaver  ·  Accept “Tools of the Highborne”]"],
		"Thundris still has a quest to give: not a done person, one line for him"
	);
	assert_eq!(
		strings(&out["opened"]),
		["[Gorbold Steelhand]", "The Tower of Althalaxx", "[Then: Thundris Windweaver]+", "Bashal'Aran", "Expanding Horizons", "Tools of the Highborne",],
		"opened, his line lists all his goals in written order"
	);
}

// The field step (Elwynn, step 3): Kobold Vermin turns done while the window shows it.
const FOLD: &str = r#"
		uistub.setGuide(uistub.elwynn, 3)
		stub.advance(1)
		local frames0 = uistub.frameCount()
		uistub.goal(3, 3).progress.cur = 10
		uistub.goal(3, 3).status = "done"
		uistub.update()
		local h0 = F:GetHeight()
		local row = rowFor("Kobold Vermin")
		local at0 = { shown = row ~= nil, popping = Polestar.Anim.IsRunning(row.Icon, "size"), icon = row.Icon:GetTexture():match("([%w-]+)$"),
			done = plain(lineFor("done").Text:GetText()) }
		local samples = {}
		frames(1.2, function(t)
			local r = rowFor("Kobold Vermin")
			local done = lineFor("done")
			samples[#samples + 1] = { t = t, row = r ~= nil and r:IsShown(), k = r and (r.psK or 1) or 0, a = r and r:GetAlpha() or 0,
				h = F:GetHeight(), done = plain(done.Text:GetText()), glow = not sameColor(done.Text, "textDim") }
		end)
		stub.advance(1)
		emit({ at0 = at0, samples = samples, h0 = h0, rows = subjects(), lines = items(), folding = GF.Folding(), tweens = Polestar.Anim.Active(),
			framesAdded = uistub.frameCount() - frames0, glowAfter = not sameColor(lineFor("done").Text, "textDim") })"#;

#[test]
fn a_goal_turning_done_pops_holds_then_folds_shut_while_the_rows_below_glide_up_and_done_counts_it_with_a_glow() {
	let out = run(FOLD).remove(0);
	assert_eq!(out["at0"], json!({ "shown": true, "popping": true, "icon": "check", "done": "1 done" }), "the moment it turns done: its check pops, the row stays");
	let samples = out["samples"].as_array().unwrap();
	let at = |s: &Value| f(&s["t"]);
	// Hold (0.75 s): the row stays whole and opaque so the player sees the check.
	for s in samples.iter().filter(|s| at(s) < 0.749) {
		assert_eq!((f(&s["k"]), f(&s["a"])), (1.0, 1.0), "held at {}", at(s));
	}
	// Fold (0.3 s, ease-out): its height share and alpha only fall; the text is gone before the row has shut.
	let folding: Vec<&Value> = samples.iter().filter(|s| at(s) > 0.76 && s["row"] == true).collect();
	assert!(folding.len() >= 4, "several frames of motion: {}", folding.len());
	for w in folding.windows(2) {
		assert!(f(&w[1]["k"]) < f(&w[0]["k"]) && f(&w[1]["a"]) <= f(&w[0]["a"]), "{} -> {}", w[0], w[1]);
	}
	assert!(folding.iter().any(|s| f(&s["a"]) == 0.0 && f(&s["k"]) > 0.0), "faded before shut");
	// The window glides: its height only falls, by less than half the row a frame (stub frames are 50 ms),
	// never a jump of the row.
	let h0 = f(&out["h0"]);
	let end = f(&samples.last().unwrap()["h"]);
	assert!(h0 - end >= 20.0, "the row's height is gone: {h0} -> {end}");
	let mut last = h0;
	for s in samples {
		let h = f(&s["h"]);
		assert!(h <= last + 0.01, "the window never grows back: {} at {}", h, at(s));
		assert!(last - h < (h0 - end) * 0.5, "no jump: {} -> {} at {}", last, h, at(s));
		last = h;
	}
	// Then the count: "2 done", its text glowing in the accent and back.
	let landed = samples.iter().find(|s| s["row"] == false).expect("the row folded away");
	assert!(at(landed) > 1.0 && at(landed) < 1.15, "lands after hold + fold: {}", at(landed));
	assert_eq!(landed["done"], "2 done");
	assert_eq!(landed["glow"], true, "the new count glows");
	assert_eq!(out["glowAfter"], false, "and settles in textDim");
	assert_eq!(out["rows"], json!(["Tough Wolf Meat"]));
	assert_eq!(out["lines"], json!(["[Eagan Peltskinner]", "[2 done]", "Tough Wolf Meat"]));
	assert_eq!(out["folding"], false, "the fold driver stops once nothing moves");
	assert_eq!(out["tweens"], 0);
	assert_eq!(out["framesAdded"], 0, "folding creates no frames");
}

#[test]
fn with_reduced_motion_a_goal_turning_done_only_fades_then_the_count_changes() {
	let out = run(&format!("Polestar.Set(\"ui.reduceMotion\", true)\n{FOLD}")).remove(0);
	let samples = out["samples"].as_array().unwrap();
	let h0 = f(&out["h0"]);
	let visible: Vec<&Value> = samples.iter().filter(|s| s["row"] == true).collect();
	for s in &visible {
		assert_eq!(f(&s["k"]), 1.0, "no height motion at {}", s["t"]);
		assert_eq!(f(&s["h"]), h0, "the window holds still while the row fades at {}", s["t"]);
	}
	assert!(visible.iter().any(|s| f(&s["a"]) < 1.0 && f(&s["a"]) > 0.0), "it fades");
	let landed = samples.iter().find(|s| s["row"] == false).expect("the row is gone");
	assert!(f(&landed["t"]) > 0.9 && f(&landed["t"]) < 1.05, "after the hold and a short fade: {}", landed["t"]);
	assert_eq!(landed["done"], "2 done");
	assert_eq!(landed["glow"], false, "no glow");
	assert_eq!(out["rows"], json!(["Tough Wolf Meat"]));
	assert_eq!(out["folding"], false);
}

#[test]
fn goals_done_together_fold_one_after_another_a_beat_apart_into_one_count() {
	let out = run(r#"
		local s = brewnall()
		local goals = uistub.guides[uistub.elwynn].steps[s].goals
		for g = 1, 5 do goals[g].status = "done" end
		for g = 6, 10 do goals[g].status = "active" end
		uistub.setGuide(uistub.elwynn, s)
		stub.advance(1)
		local before = items()
		uistub.goal(s, 9).status = "done"
		uistub.goal(s, 10).status = "done"
		uistub.goal(s, 11).status = "done"
		uistub.update()
		local mid
		frames(0.9, function(t)
			if not mid and t >= 0.85 - 1e-9 then
				mid = {}
				for _, name in ipairs({ "Elder Crag Boars", "Snow Leopards", "Restabilization Cog" }) do
					local r = rowFor(name)
					mid[#mid + 1] = r and (r.psK or 1) or 0
				end
			end
		end)
		stub.advance(1)
		emit({ before = before, mid = mid, after = items(), folding = GF.Folding() })"#)
	.remove(0);
	assert_eq!(strings(&out["before"])[0], "[Gretta Ganter, Marleth Barleybrew, Rejold Barleybrew]", "the persons done: one line");
	let mid: Vec<f64> = out["mid"].as_array().unwrap().iter().map(f).collect();
	assert!(mid[0] < mid[1] && mid[1] < mid[2] && mid[2] <= 1.0, "staggered, first folds first: {mid:?}");
	assert!(mid[0] > 0.0, "one movement, not one after the other finished: {mid:?}");
	assert_eq!(
		strings(&out["after"]),
		["[Gretta Ganter, Marleth Barleybrew, Rejold Barleybrew]", "[3 done]", "Ice Claw Bear", "Elder Crag Boar", "Snow Leopard", "Gyromechanic Gear", "Frostmane Hold"]
	);
	assert_eq!(out["folding"], false);
}

#[test]
fn the_done_line_opens_the_finished_goals_dimmed_for_review_and_closes_again() {
	let out = run(r#"
		uistub.setGuide(uistub.elwynn, 3)
		stub.RunScript(lineFor("done"), "OnClick", "LeftButton")
		local opened = items()
		local camp = rowFor("the Kobold Camp")
		local dimmed = sameColor(camp.Text, "textMuted")
		stub.RunScript(lineFor("done"), "OnClick", "LeftButton")
		emit({ opened = opened, dimmed = dimmed, closed = items() })"#)
	.remove(0);
	assert_eq!(strings(&out["opened"]), ["[Eagan Peltskinner]", "[1 done]+", "the Kobold Camp", "Kobold Vermin", "Tough Wolf Meat"]);
	assert_eq!(out["dimmed"], true);
	assert_eq!(strings(&out["closed"]), ["[Eagan Peltskinner]", "[1 done]", "Kobold Vermin", "Tough Wolf Meat"]);
}

#[test]
fn the_window_stops_at_its_height_cap_the_goals_scroll_and_the_current_goal_is_scrolled_into_view() {
	let out = run(r#"
		local s = brewnall()
		for g = 1, 5 do uistub.guides[uistub.elwynn].steps[s].goals[g].status = "done" end
		Polestar.Set("ui.maxHeight", 0.3)
		Polestar.Set("ui.wholeStep", true)
		uistub.setGuide(uistub.elwynn, s)
		stub.advance(1)
		local goals = GF.parts.goals
		local cur = rowFor("Elder Crag Boars")
		local top, view, scroll = GF.ItemTop(cur), goals.psViewH, goals:GetVerticalScroll()
		local capped = { h = F:GetHeight(), cap = GF.CapHeight(), over = goals.psOver, wheel = goals.mouseWheel, bar = goals.Bar:IsShown(),
			barAlpha = goals.Bar:GetAlpha(), scroll = scroll, inView = top >= scroll - 0.5 and top + cur:GetHeight() <= scroll + view + 0.5,
			content = goals.psContentH, view = view }
		stub.advance(3)
		local idleAlpha = goals.Bar:GetAlpha()
		stub.RunScript(goals, "OnMouseWheel", 1)
		local wheeled = { scroll = goals:GetVerticalScroll() }
		stub.advance(0.2)
		wheeled.alpha = goals.Bar:GetAlpha()
		Polestar.Set("ui.width", 260)
		local narrow = F:GetHeight()
		Polestar.Set("ui.maxHeight", 0.9)
		local roomy = { h = F:GetHeight(), over = goals.psOver, wheel = goals.mouseWheel }
		Polestar.Set("ui.wholeStep", false)
		Polestar.Set("ui.width", 340)
		Polestar.Set("ui.maxHeight", 0.3)
		emit({ capped = capped, idleAlpha = idleAlpha, wheeled = wheeled, narrow = narrow, roomy = roomy,
			calm = { h = F:GetHeight(), content = goals.psContentH } })"#)
	.remove(0);
	let c = &out["capped"];
	assert_eq!(f(&c["cap"]), 1080.0 * 0.3, "30% of the screen at scale 1");
	assert!(f(&c["h"]) <= f(&c["cap"]) + 0.5, "the window stops at the cap: {}", c["h"]);
	assert_eq!(c["over"], true);
	assert!(f(&c["content"]) > f(&c["view"]));
	assert_eq!(c["wheel"], true, "the wheel scrolls the goals");
	assert_eq!(c["bar"], true, "a thin bar shows there is more");
	assert!(f(&c["scroll"]) > 0.0, "scrolled to the current goal, low in the list");
	assert_eq!(c["inView"], true);
	assert_eq!(f(&out["idleAlpha"]), 0.0, "the bar fades out when idle");
	assert!(f(&out["wheeled"]["scroll"]) < f(&c["scroll"]), "the wheel scrolls up");
	assert!(f(&out["wheeled"]["alpha"]) > 0.0, "and wakes the bar");
	assert!(f(&out["narrow"]) <= f(&c["cap"]) + 0.5, "a narrower window still keeps to the cap");
	assert_eq!(out["roomy"]["over"], false, "with room the step shows whole");
	assert_eq!(out["roomy"]["wheel"], false, "and the wheel is the camera's again");
	assert!(f(&out["roomy"]["h"]) > f(&c["h"]));
	assert!(f(&out["calm"]["content"]) < f(&c["content"]) - 100.0, "one person at a time is far shorter than the whole step");
	assert!(f(&out["calm"]["h"]) <= f(&c["cap"]) + 0.5);
}

// Every goal kind with a long name, so each wraps at the narrow widths: the Barrens' "Kill Kreenig Snarlsnout for
// Kreenig Snarlsnout's Tusk" (an item in its colour) was cut in half where the height cap ended the goals area.
const EVERY_KIND: &str = r#"
local function everyKind()
	local function G(t, f) f.t = t; f.status = f.status or "active"; return f end
	local B = 1413
	local steps = uistub.guides[uistub.elwynn].steps
	steps[#steps + 1] = { title = "The Disruption Ends", note = "Back to the Razormane camp. Geomancers and Defenders hold its eastern half; Kreenig Snarlsnout walks among them.", goals = {
		G("kill", { verb = "Kill", subject = "Razormane Defender", subjectKind = "npc", npc = 3266, quest = 893, progress = { cur = 0, max = 8 } }),
		G("collect", { verb = "Kill Kreenig Snarlsnout for", subject = "Kreenig Snarlsnout's Tusk", subjectKind = "item", item = 5063, npc = 3438, quest = 893, progress = { cur = 0, max = 1 } }),
		G("accept", { verb = "Accept", subject = "Report to Kadrak at Mor'shan Rampart", subjectKind = "quest", quest = 6541, npc = 3429, npcName = "Thork", map = B, x = 51.4, y = 30.2 }),
		G("turnin", { verb = "Turn in", subject = "The Forgotten Pools of the Barrens", subjectKind = "quest", quest = 870, npc = 3448, npcName = "Tonga Runetotem", map = B, x = 52.3, y = 31.9 }),
		G("complete", { verb = "Complete", subject = "Plainstrider Menace in the Northern Barrens", subjectKind = "quest", quest = 844 }),
		G("goto", { verb = "Go to", subject = "the Razormane camp east of the Crossroads road", subjectKind = "place", map = B, x = 56.1, y = 23.4 }),
		G("talk", { verb = "Talk to", subject = "Apothecary Helbrim at the Crossroads inn", subjectKind = "npc", npc = 3390 }),
		G("interact", { verb = "Click", subject = "the Sealed Supply Crate behind the tents", subjectKind = "object", map = B, x = 55.2, y = 26.6, progress = { cur = 0, max = 3 } }),
		G("use", { verb = "Use", subject = "the Bottle of Disease-Ridden Water at the Forgotten Pools", subjectKind = "item", item = 5052 }),
		G("enter", { verb = "Enter", subject = "the Wailing Caverns through the Mouth of the Serpent", subjectKind = "place", map = B, x = 46.0, y = 35.7 }),
		G("sethome", { verb = "Set your hearthstone at", subject = "Innkeeper Boorand Plainswind", subjectKind = "npc", npc = 3934 }),
		G("getfp", { verb = "Learn the flight path at", subject = "the Crossroads flight master Devrak", subjectKind = "npc", npc = 3615 }),
		G("fly", { verb = "Fly to", subject = "Ratchet on the coast of the Southern Barrens", subjectKind = "place", map = B, x = 63.1, y = 37.2 }),
		G("train", { verb = "Train at", subject = "Thotar, the Crossroads hunter trainer", subjectKind = "npc", npc = 3171 }),
		G("buy", { verb = "Buy", subject = "Refreshing Spring Water from Innkeeper Boorand Plainswind", subjectKind = "item", item = 159, progress = { cur = 0, max = 20 } }),
		G("note", { verb = "", subject = "Grind on the quilboar around the camp until you are halfway into level 19 before you go on", subjectKind = "note" }),
		G("kill", { verb = "Kill", subject = "Razormane Geomancer", subjectKind = "npc", npc = 3269, quest = 893, optional = true, progress = { cur = 0, max = 8 } }),
		G("collect", { verb = "Collect", subject = "Plainstrider Beaks from the Plainstriders near the road", subjectKind = "item", item = 5087, quest = 844, progress = { cur = 3, max = 7 } }),
	} }
	return #steps
end
-- From the top of `item` to the top of `f` (anchored down a chain of TOP points to it); nil for other anchors.
local function height(f) return f.GetStringHeight and f:GetStringHeight() or f:GetHeight() end
local function depth(f, item)
	local p, rel, rp, _, y = f:GetPoint(1)
	if not p or not p:find("^TOP") then return nil end
	if rel == item or rel == nil then return rp:find("^TOP") and -y or nil end
	local base = depth(rel, item)
	if not base then return nil end
	return base + (rp:find("^BOTTOM") and height(rel) or 0) - y
end
-- Checks the goals area as laid out now (scroll 0), adding what is wrong to `bad` (`at` names the run): no item's
-- text, sub line or bar runs past the top of the next item, and past the cap the area's bottom cuts no item.
-- -> whether the cap binds, whether the floor took the window past the cap, the goal rows whose text wraps.
local function checkCard(at, bad)
	local goals = GF.parts.goals
	local items, content, view = GF.CardItems(), goals.psContentH, goals.psViewH
	local wrapped = 0
	for i, item in ipairs(items) do
		local top = GF.ItemTop(item)
		local room = (items[i + 1] and GF.ItemTop(items[i + 1]) or content) - top
		for _, part in ipairs({ item.Text, item.Sub, item.psBar }) do
			local d = part and part:IsShown() and depth(part, item)
			if d and d + height(part) > room + 0.5 then
				bad[#bad + 1] = ("%s: item %d's text ends at %.1f, the next item starts at %.1f (%s)"):format(at, i, d + height(part), room, plain(item.Text:GetText()))
			end
		end
		if item.psGoal and item.Text:GetStringHeight() > item.Text:GetLineHeight() then wrapped = wrapped + 1 end
		if content > view + 0.5 and top < view - 0.5 and top + room > view + 0.5 then
			bad[#bad + 1] = ("%s: the goals area ends at %.1f, inside item %d (%.1f to %.1f: %s)"):format(at, view, i, top, top + room, plain(item.Text:GetText()))
		end
	end
	local capped = content > view + 0.5 or F:GetHeight() > GF.CapHeight() + 0.5
	return capped, F:GetHeight() > GF.CapHeight() + 0.5, wrapped
end
"#;

// A Lua list of findings: an empty one arrives as {}.
fn findings(v: &Value) -> Vec<String> {
	v.as_array().map_or_else(Vec::new, |_| strings(v))
}

#[test]
fn under_the_height_cap_the_goals_area_ends_on_a_whole_row_and_no_row_s_text_runs_into_the_next_at_any_width_or_scale() {
	let out = run(&format!(
		r#"{EVERY_KIND}
		local s = everyKind()
		Polestar.Set("ui.wholeStep", true)
		uistub.setGuide(uistub.elwynn, s)
		local bad, runs, capped, wrapped = {{}}, 0, 0, 0
		for _, ui in ipairs({{ 0.65, 1 }}) do
			UIParent:SetScale(ui)
			for _, scale in ipairs({{ 0.65, 1, 1.25 }}) do
				Polestar.Set("ui.scale", scale)
				for _, cap in ipairs({{ 0.3, 0.5, 0.9 }}) do
					Polestar.Set("ui.maxHeight", cap)
					for _, width in ipairs({{ 260, 340, 450, 560 }}) do
						Polestar.Set("ui.width", width)
						stub.advance(0.5)
						runs = runs + 1
						local c, _, w = checkCard(("ui %.2f, scale %.2f, cap %.1f, width %d"):format(ui, scale, cap, width), bad)
						if c then capped = capped + 1 end
						wrapped = wrapped + w
					end
				end
			end
		end
		emit({{ bad = bad, runs = runs, capped = capped, wrapped = wrapped }})"#
	))
	.remove(0);
	let bad = findings(&out["bad"]);
	assert!(bad.is_empty(), "{} cut or overlapping:\n{}", bad.len(), bad.join("\n"));
	assert_eq!(f(&out["runs"]), 72.0);
	assert!(f(&out["capped"]) >= 12.0, "the cap binds in many of the runs: {}", out["capped"]);
	assert!(f(&out["wrapped"]) > 0.0, "goal lines wrap");
}

// The Barrens' field step as the window showed it (Tauren Hunter at 18): two kills and Kreenig's tusk, the tip under
// them, so little room under the cap that the goals area's floor (CARD.minView) cannot hold: the goals show whole,
// no row cut, and the whole body scrolls inside the cap instead of the window passing it (#3007).
#[test]
fn where_the_goals_area_s_floor_outranks_the_cap_it_still_ends_on_a_whole_row() {
	let out = run(&format!(
		r#"{EVERY_KIND}
		local steps = uistub.guides[uistub.elwynn].steps
		local k = steps[everyKind()]
		k.goals = {{ k.goals[1], k.goals[17], k.goals[2] }}
		k.goals[2].optional = nil
		uistub.setGuide(uistub.elwynn, #steps)
		Polestar.Set("ui.maxHeight", 0.3)
		local bad, floored, wrapped = {{}}, 0, 0
		for _, scale in ipairs({{ 1.4, 1.5, 1.6 }}) do
			Polestar.Set("ui.scale", scale)
			for _, width in ipairs({{ 260, 340, 450, 560 }}) do
				Polestar.Set("ui.width", width)
				stub.advance(0.5)
				local _, past, w = checkCard(("scale %.2f, width %d"):format(scale, width), bad)
				if past then bad[#bad + 1] = ("scale %.2f, width %d: the window passes the cap"):format(scale, width) end
				if GF.parts.view.psOver then floored = floored + 1 end
				wrapped = wrapped + w
			end
		end
		emit({{ bad = bad, floored = floored, wrapped = wrapped }})"#
	))
	.remove(0);
	let bad = findings(&out["bad"]);
	assert!(bad.is_empty(), "{} cut or overlapping:\n{}", bad.len(), bad.join("\n"));
	assert!(f(&out["floored"]) >= 1.0, "the body scrolls inside the cap in some runs");
	assert!(f(&out["wrapped"]) > 0.0, "the tusk's line wraps");
}

#[test]
fn along_the_way_leaves_out_goals_the_step_on_screen_lists_itself() {
	let out = run(r#"
		local steps = uistub.guides[uistub.elwynn].steps
		steps[#steps + 1] = { title = "On the way", goals = {
			{ t = "kill", verb = "Kill", subject = "Kobold Vermin", subjectKind = "npc", npc = 6, quest = 7, progress = { cur = 7, max = 10 }, status = "active" },
			{ t = "collect", verb = "Collect", subject = "Tough Wolf Meat", subjectKind = "item", item = 750, quest = 33, progress = { cur = 3, max = 8 }, status = "active" },
			{ t = "kill", verb = "Kill", subject = "Young Wolf", subjectKind = "npc", npc = 299, quest = 33, progress = { cur = 0, max = 4 }, status = "active" },
		} }
		uistub.along = { { #steps, { 1, 2, 3 } } }
		uistub.setGuide(uistub.elwynn, 3)
		local shown = {}
		for _, r in ipairs(GF.alongRows) do if r:IsShown() then shown[#shown + 1] = plain(r.Text:GetText()) end end
		uistub.setGuide(uistub.elwynn, 5)
		local elsewhere = 0
		for _, r in ipairs(GF.alongRows) do if r:IsShown() then elsewhere = elsewhere + 1 end end
		emit({ shown = shown, elsewhere = elsewhere })"#)
	.remove(0);
	assert_eq!(out["shown"], json!(["Kill Young Wolf  0/4"]), "the step's own kill and item are not said twice");
	assert_eq!(out["elsewhere"], 3, "on a step that does not list them, all three");
}

#[test]
fn the_options_offer_show_the_whole_step_and_a_maximum_height_in_guide_window() {
	let out = run(r#"
		UI.ShowOptions("guidewindow")
		local O = UI.Options
		O.Select("guidewindow", "Parts")
		O.Select("guidewindow", "Window")
		local widgets = { ["ui.wholeStep"] = O.Controls("guidewindow", "Parts")["ui.wholeStep"], ["ui.maxHeight"] = O.Controls("guidewindow", "Window")["ui.maxHeight"] }
		local found = {}
		for _, q in ipairs({ "whole step", "maximum height" }) do
			for _, g in ipairs(O.Search(q)) do
				for _, c in ipairs(g.controls) do
					if c.key == "ui.wholeStep" or c.key == "ui.maxHeight" then
						found[c.key] = { title = g.title, kind = c.kind, min = c.min, max = c.max, label = c.label }
					end
				end
			end
		end
		emit({ found = found, widgets = { whole = widgets["ui.wholeStep"] ~= nil, max = widgets["ui.maxHeight"] ~= nil },
			defaults = { whole = Polestar.Get("ui.wholeStep"), max = Polestar.Get("ui.maxHeight") } })"#)
	.remove(0);
	assert_eq!(out["defaults"], json!({ "whole": false, "max": 0.5 }), "one person at a time and half the screen by default");
	assert_eq!(out["widgets"], json!({ "whole": true, "max": true }));
	// Search result cards are titled page · tab · section (a section named as its tab once): both on Look > Guide
	// window, their one home; the whole step on Parts' Step text.
	assert_eq!(out["found"]["ui.wholeStep"], json!({ "title": "Guide window  \u{b7}  Parts  \u{b7}  Step text", "kind": "toggle", "label": "Show the whole step" }));
	assert_eq!(out["found"]["ui.maxHeight"], json!({ "title": "Guide window  \u{b7}  Window", "kind": "slider", "min": 0.3, "max": 1, "label": "Height" }));
	assert!(is_match(text(&out["found"]["ui.maxHeight"]["title"]), "Window$"));
}

// A town hub of eight persons (Darkshore's Auberdine has seventeen): past three lines the rest share one.
#[test]
fn past_three_persons_the_rest_of_a_hub_share_one_more_line_that_opens_and_closes_in_place() {
	let out = run(r#"
		local steps = uistub.guides[uistub.elwynn].steps
		local goals = {}
		local names = { "Ada", "Bram", "Cora", "Dain", "Edda", "Finn", "Gil", "Hale" }
		for i, who in ipairs(names) do
			goals[#goals + 1] = { t = "accept", verb = "Accept", subject = "Quest " .. i, subjectKind = "quest", quest = 900 + i, npc = 800 + i, npcName = who, status = "active" }
		end
		-- Finn has a hand-in too; Gil's quest is done already, Hale's does not apply to this character.
		table.insert(goals, 7, { t = "turnin", verb = "Turn in", subject = "Old Quest", subjectKind = "quest", quest = 899, npc = 806, npcName = "Finn", status = "active" })
		goals[8].status = "done"
		goals[9].status = "na"
		goals[#goals + 1] = { t = "talk", verb = "Talk to", subject = "Hale", subjectKind = "npc", npc = 808, npcName = "Hale", status = "active" }
		steps[#steps + 1] = { title = "Town", goals = goals }
		uistub.setGuide(uistub.elwynn, #steps)
		local closed = items()
		stub.RunScript(lineFor("more people"), "OnClick", "LeftButton")
		local opened = items()
		stub.RunScript(lineFor("Edda"), "OnClick", "LeftButton")
		local deeper = items()
		stub.RunScript(lineFor("more people"), "OnClick", "LeftButton")
		emit({ closed = closed, opened = opened, deeper = deeper, again = items() })"#)
	.remove(0);
	let closed = ["Quest 1", "[Then: Bram  ·  Accept “Quest 2”]", "[Then: Cora  ·  Accept “Quest 3”]", "[Then: Dain  ·  Accept “Quest 4”]", "[+ 4 more people  ·  2 quests, 1 hand-in, 1 task]"];
	assert_eq!(strings(&out["closed"]), closed, "only the goals that apply and are still open are counted");
	assert_eq!(
		strings(&out["opened"]),
		[
			"Quest 1",
			"[Then: Bram  ·  Accept “Quest 2”]",
			"[Then: Cora  ·  Accept “Quest 3”]",
			"[Then: Dain  ·  Accept “Quest 4”]",
			"[+ 4 more people  ·  2 quests, 1 hand-in, 1 task]+",
			"[Then: Edda  ·  Accept “Quest 5”]",
			"[Then: Finn  ·  Accept “Quest 6”, Turn in “Old Quest”]",
			"[Gil]",
			"[Then: Hale  ·  Talk to Hale]",
		]
	);
	assert!(strings(&out["deeper"]).contains(&"Quest 5".to_string()), "a line inside opens its goals too");
	assert_eq!(strings(&out["again"]), closed);
}

// One or two goals left: the line names them, the quest in the quest colour as on a row; three or more: counts.
#[test]
fn a_summary_line_names_one_or_two_goals_and_counts_three_or_more() {
	let out = run(r#"
		local s = brewnall()
		local goals = uistub.guides[uistub.elwynn].steps[s].goals
		goals[1].status = "done"
		-- Rejold: two goals left; the field work: one kill and the "Go to", which is not named beside it.
		goals[4].status = "done"
		for _, g in ipairs({ 6, 7, 8, 9, 11, 12 }) do goals[g].status = "done" end
		uistub.setGuide(uistub.elwynn, s)
		local two = items()
		local rejold = lineFor("Rejold").Text:GetText()
		goals[4].status = "pending"
		goals[10].status = "done"
		uistub.update()
		emit({ two = two, rejold = rejold, quest = Polestar.Theme.Hex("quest"), three = items() })"#)
	.remove(0);
	assert_eq!(strings(&out["two"]), ["[Gretta Ganter]", "Bitter Rivals", "[Then: Rejold Barleybrew  ·  Turn in “Evershine”, Accept “A Favor for Evershine”]", "[Then out here: Kill Snow Leopards]"]);
	assert!(text(&out["rejold"]).contains(&format!("|c{}Evershine|r", text(&out["quest"]))), "the quest in the quest colour: {}", out["rejold"]);
	assert_eq!(
		strings(&out["three"]),
		["[Gretta Ganter]", "Bitter Rivals", "[Then: Rejold Barleybrew  ·  1 hand-in, 2 quests]", "[Then out here: Go to Frostmane Hold]"],
		"three goals: counted; with only the \"Go to\" left, it is named"
	);
}

// Darkshore's "Fine Crab Chunks on the way" (#942): an along step has no card of its own; the steps after it list
// its goals under "Along the way", whose heading says until which step when every row ends at the same one.
#[test]
fn along_the_way_says_until_which_step_its_goals_are_listed() {
	let out = run(r#"
		local steps = uistub.guides[uistub.elwynn].steps
		local crab = #steps + 1
		steps[crab] = { title = "Fine Crab Chunks on the way", along = "q1138", untilStep = 5, goals = {
			{ t = "collect", verb = "Collect", subject = "Fine Crab Chunks", subjectKind = "item", item = 12237, quest = 1138, progress = { cur = 0, max = 6 }, map = 1439, x = 36.4, y = 47.0, status = "active" },
		} }
		steps[crab + 1] = { title = "Linen on the way", along = true, goals = {
			{ t = "collect", verb = "Collect", subject = "Linen Cloth", subjectKind = "item", item = 2589, progress = { cur = 0, max = 1 }, status = "active" },
		} }
		local A = GF.parts.along
		uistub.along = { { crab, { 1 } } }
		uistub.setGuide(uistub.elwynn, 3)
		local one = { shown = A:IsShown(), heading = plain(A.Label:GetText()) }
		uistub.along = { { crab, { 1 } }, { crab + 1, { 1 } } }
		uistub.setGuide(uistub.elwynn, 4)
		emit({ one = one, mixed = plain(A.Label:GetText()) })"#)
	.remove(0);
	assert_eq!(out["one"], json!({ "shown": true, "heading": "Along the way, until step 5" }));
	assert_eq!(out["mixed"], "Along the way", "rows ending at different steps (or when done): the plain heading");
}

// Elwynn's step 42, "Goldshire" (`when group 91775`, `turnin 91775 optional`, #942): looked at ahead, a step with
// nothing for this character says why instead of showing only its title.
#[test]
fn a_step_with_nothing_for_the_character_says_why_under_its_title() {
	let out = run(r#"
		local steps = uistub.guides[uistub.elwynn].steps
		steps[#steps + 1] = { title = "Goldshire", why = "Only if you do Book Return with a group", goals = {
			{ t = "turnin", verb = "Turn in", subject = "Book Return", subjectKind = "quest", quest = 91775, npc = 295, npcName = "Innkeeper Farley", optional = true, status = "na" },
		} }
		local s = #steps
		uistub.live = 1
		uistub.setGuide(uistub.elwynn, s)
		local P = GF.parts
		local skipped = { why = P.person.Why:IsShown() and plain(P.person.Why:GetText()) or false, name = P.person.Name:GetText(), items = items() }
		uistub.setGuide(uistub.elwynn, 3)
		emit({ skipped = skipped, field = P.person.Why:IsShown() })"#)
	.remove(0);
	assert_eq!(out["skipped"]["why"], "Only if you do Book Return with a group");
	assert_eq!(out["skipped"]["name"], "Goldshire");
	assert_eq!(out["field"], false);
}

// Darkshore's Auberdine (#942): WANTED: Jai'vhanel and WANTED: Murkdeep! start from one poster, which Forever names
// "WANTED: Murkdeep!". Its header is the goal's note naming the poster, not the other quest's title.
#[test]
fn an_object_named_like_one_of_its_quests_is_headed_by_the_note_naming_it_or_a_neutral_label() {
	let out = run(r#"
		local steps = uistub.guides[uistub.elwynn].steps
		local function poster(quest, subject, note)
			return { t = "accept", verb = "Accept", subject = subject, subjectKind = "quest", quest = quest, object = 175320, objectName = "WANTED: Murkdeep!", note = note, map = 1439, x = 37.2, y = 44.2, status = "active" }
		end
		local function header(goals)
			steps[#steps + 1] = { title = "Auberdine", goals = goals }
			uistub.setGuide(uistub.elwynn, #steps)
			return GF.parts.person.Name:GetText()
		end
		emit({
			both = header({ poster(98025, "WANTED: Jai'vhanel", "The WANTED poster outside the inn"), poster(4740, "WANTED: Murkdeep!", "The WANTED poster") }),
			bare = header({ poster(98025, "WANTED: Jai'vhanel"), poster(4740, "WANTED: Murkdeep!") }),
			own = header({ poster(4740, "WANTED: Murkdeep!", "The WANTED poster") }),
		})"#)
	.remove(0);
	assert_eq!(out["both"], "The WANTED poster outside the inn", "the note that names the poster");
	assert_eq!(out["bare"], "The object here", "no such note: a neutral label");
	assert_eq!(out["own"], "WANTED: Murkdeep!", "its only quest's own title is no confusion");
}

// Darkshore's Auberdine step (#942): Thundris Windweaver is the focus, then Naram's vendor goal, then Thundris again.
// His later accept reads with him, not on a second "Then: Thundris Windweaver" line under the focus.
#[test]
fn the_focus_person_s_later_goals_read_with_the_focus_not_on_a_line_of_their_own() {
	let out = run(r#"
		local function G(t, f) f.t = t; f.map = 1439; return f end
		local steps = uistub.guides[uistub.elwynn].steps
		steps[#steps + 1] = { title = "Auberdine", goals = {
			G("accept", { verb = "Accept", subject = "Bashal'Aran", subjectKind = "quest", quest = 954, npc = 3649, npcName = "Thundris Windweaver", status = "active" }),
			G("accept", { verb = "Accept", subject = "Expanding Horizons", subjectKind = "quest", quest = 97914, npc = 3649, npcName = "Thundris Windweaver", status = "active" }),
			G("vendor", { verb = "Sell junk at", subject = "Naram Longclaw", subjectKind = "npc", npc = 6034, npcName = "Naram Longclaw", status = "active" }),
			G("accept", { verb = "Accept", subject = "Tools of the Highborne", subjectKind = "quest", quest = 958, npc = 3649, npcName = "Thundris Windweaver", status = "active" }),
			G("accept", { verb = "Accept", subject = "Deep Ocean, Vast Sea", subjectKind = "quest", quest = 982, npc = 6301, npcName = "Gorbold Steelhand", status = "active" }),
		} }
		local s = #steps
		uistub.setGuide(uistub.elwynn, s)
		local focus = { person = GF.parts.person.Name:GetText(), items = items() }
		uistub.goal(s, 4).status = "done"
		uistub.setGuide(uistub.elwynn, 3)
		uistub.setGuide(uistub.elwynn, s)
		local took = items()
		uistub.goal(s, 1).status = "done"
		uistub.goal(s, 2).status = "done"
		uistub.goal(s, 4).status = "active"
		uistub.update()
		local naram = { person = GF.parts.person.Name:GetText(), items = items() }
		-- Field work between: coming back to him is another visit, a line of its own as before.
		steps[#steps + 1] = { title = "Marshal McBride", goals = {
			G("accept", { verb = "Accept", subject = "The Vineyard Walk", subjectKind = "quest", quest = 9700, npc = 197, npcName = "Marshal McBride", status = "active" }),
			G("kill", { verb = "Kill", subject = "Kobold Vermin", subjectKind = "npc", npc = 6, quest = 9700, progress = { cur = 0, max = 3 }, status = "active" }),
			G("turnin", { verb = "Turn in", subject = "The Vineyard Walk", subjectKind = "quest", quest = 9700, npc = 197, npcName = "Marshal McBride", status = "active" }),
		} }
		uistub.setGuide(uistub.elwynn, #steps)
		emit({ focus = focus, took = took, naram = naram, trip = items() })"#)
	.remove(0);
	assert_eq!(out["focus"]["person"], "Thundris Windweaver");
	assert_eq!(
		strings(&out["focus"]["items"]),
		["Bashal'Aran", "Expanding Horizons", "Tools of the Highborne", "[Then: Naram Longclaw  ·  Sell junk at Naram Longclaw]", "[Then: Gorbold Steelhand  ·  Accept “Deep Ocean, Vast Sea”]"],
		"all three of his accepts under him, the vendor after"
	);
	assert_eq!(
		strings(&out["took"]),
		["[1 done]", "Bashal'Aran", "Expanding Horizons", "[Then: Naram Longclaw  ·  Sell junk at Naram Longclaw]", "[Then: Gorbold Steelhand  ·  Accept “Deep Ocean, Vast Sea”]"],
		"one of them taken folds with the focus's done goals"
	);
	assert_eq!(out["naram"]["person"], "Naram Longclaw");
	assert_eq!(
		strings(&out["naram"]["items"]),
		["Naram Longclaw", "[Then: Thundris Windweaver  ·  Accept “Tools of the Highborne”]", "[Then: Gorbold Steelhand  ·  Accept “Deep Ocean, Vast Sea”]"],
		"once his first goals are done and the focus moves on, what he still has reads after it as before"
	);
	assert_eq!(
		strings(&out["trip"]),
		["The Vineyard Walk", "[Then out here: Kill Kobold Vermin]", "[Then: Marshal McBride  ·  Turn in “The Vineyard Walk”]"],
		"with field work between, the hand-in is a later visit"
	);
}

// Darkshore's "Plagued bears" (#942): `complete 2118` read "Complete Plagued Lands", which says nothing. A
// `complete` goal reads as its quest's objective lines (the Engine's `objectiveLines`), each with its count,
// "Use Tharnariun's Hope:" first while the item the quest hands over is in the bags (`useItem`); the guide's note
// stays the line under it. Without either it keeps "Complete <quest>".
#[test]
fn a_complete_goal_reads_as_its_objectives_with_use_item_first() {
	let out = run(r#"
		local steps = uistub.guides[uistub.elwynn].steps
		local function complete(f)
			f.t, f.verb, f.subject, f.subjectKind, f.status = "complete", "Complete", f.subject, "quest", "active"
			return f
		end
		steps[#steps + 1] = { title = "Plagued bears", goals = {
			complete({ subject = "Plagued Lands", quest = 2118, note = "the Rabid Thistle Bears nearest Tharnariun", useItem = "Tharnariun's Hope",
				objectiveLines = { { text = "Rabid Thistle Bear Captured", cur = 0, max = 1 } }, progress = { cur = 0, max = 1 } }),
			complete({ subject = "The Hunt Begins", quest = 747, objectiveLines = { { text = "Plainstrider Meat", cur = 3, max = 7 }, { text = "Plainstrider Feathers", cur = 7, max = 7 } },
				progress = { cur = 10, max = 14 } }),
			complete({ subject = "A Humble Task", quest = 752 }),
		} }
		uistub.setGuide(uistub.elwynn, #steps)
		local function row(subject)
			local r = rowFor(subject)
			return { text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false }
		end
		emit({ bears = row("Plagued Lands"), hunt = row("The Hunt Begins"), humble = row("A Humble Task") })"#)
	.remove(0);
	assert_eq!(
		out["bears"],
		json!({ "text": "Use Tharnariun's Hope: Rabid Thistle Bear Captured  0/1", "sub": "the Rabid Thistle Bears nearest Tharnariun" }),
		"the game's objective, the item to use first, the guide's note under it"
	);
	assert_eq!(out["hunt"]["text"], "Plainstrider Meat  3/7\nPlainstrider Feathers  7/7", "a line per objective, each with its count, not the sum");
	assert_eq!(out["humble"]["text"], "Complete “A Humble Task”", "no objective text: the old label");
}

// The Warlock's "The Binding" in Stormwind, as a player on Discord saw it in 0.3.3: Gakin the Darkbinder, then the
// Bloodstone Choker and the Voidwalker out at the circle, then Gakin again.
const BINDING: &str = r#"
	local function G(t, f) f.t = t; return f end
	local SW = 1453
	local steps = uistub.guides[uistub.elwynn].steps
	steps[#steps + 1] = { title = "The Binding", goals = {
		G("turnin", { verb = "Turn in", subject = "Surena Caledon", subjectKind = "quest", quest = 1688, npc = 6122, npcName = "Gakin the Darkbinder", map = SW, x = 25.4, y = 78.6, status = "active" }),
		G("use", { verb = "Use", subject = "Bloodstone Choker", subjectKind = "item", item = 6928, quest = 1689, map = SW, x = 25.0, y = 77.4, status = "pending" }),
		G("kill", { verb = "Kill", subject = "Summoned Voidwalker", subjectKind = "npc", npc = 5676, quest = 1689, progress = { cur = 0, max = 1 }, status = "pending" }),
		G("turnin", { verb = "Turn in", subject = "The Binding", subjectKind = "quest", quest = 1689, npc = 6122, npcName = "Gakin the Darkbinder", map = SW, x = 25.4, y = 78.6, status = "pending" }),
	} }
	local s = #steps
	uistub.setGuide(uistub.elwynn, s)
	-- A string's lines as drawn, whether it is cut short with "…", its row's height and where the next item starts.
	local function measure(l, nextOf)
		local fs = l.Text
		local nxt = nextOf and nextOf(l)
		return { text = plain(fs:GetText()), wrap = fs:GetWordWrap(), lines = math.floor(fs:GetStringHeight() / fs:GetLineHeight() + 0.5),
			cut = fs:IsTruncated(), h = l:GetHeight(), gap = nxt and (nxt - l:GetHeight()) or false }
	end
	local function cardNext(l) return GF.ItemTop(GF.CardItems()[l.psAt + 1]) - GF.ItemTop(l) end
"#;

// A player on Discord (0.3.3): "is there a way to have text wrap?" The look-ahead lines cut off mid-word:
// "Then out here: Use Bloodstone Choker, Kill …", "Then: Gakin the Darkbinder · Turn in The Bi…". A line too
// long for one line wraps to a second, its row growing by it and the rows under it moving down; only text
// longer than two lines ends in "…".
#[test]
fn a_look_ahead_line_too_long_for_one_line_wraps_to_two_and_only_past_two_ends_in_an_ellipsis() {
	let out = run(&format!(
		r#"{BINDING}
		local here = lineFor("out here")
		local out = {{ here = measure(here, cardNext), gakin = measure(lineFor("Gakin"), false), lineH = GF.CARD.lineH, one = here.Text:GetLineHeight() }}
		uistub.goal(s, 2).subject = "Bloodstone Choker of the Very Long Name That Goes On and On Past Any Window"
		uistub.goal(s, 3).subject = "Summoned Voidwalker of the Equally Long Name That Goes On Past Any Window"
		uistub.update()
		out.long = measure(lineFor("out here"), false)
		emit(out)"#
	))
	.remove(0);
	let here = &out["here"];
	assert_eq!(here["text"], "Then out here: Use Bloodstone Choker, Kill Summoned Voidwalker");
	assert_eq!(here["wrap"], true, "the line wraps: {here}");
	assert_eq!(here["lines"], 2, "on two lines: {here}");
	assert_eq!(here["cut"], false, "nothing cut off with \u{2026}: {here}");
	assert_eq!(f(&here["h"]), f(&out["lineH"]) + f(&out["one"]), "the row is one line taller: {here}");
	assert_eq!(f(&here["gap"]), 0.0, "the next item starts right under the taller row: {here}");
	let gakin = &out["gakin"];
	assert_eq!(gakin["text"], "Then: Gakin the Darkbinder  \u{b7}  Turn in “The Binding”");
	assert_eq!(gakin["cut"], false, "Gakin's line is whole too: {gakin}");
	let long = &out["long"];
	assert_eq!(long["lines"], 2, "never more than two lines: {long}");
	assert_eq!(long["cut"], true, "past two lines it ends in \u{2026}: {long}");
	assert_eq!(long["h"], here["h"]);
}

// A player on Discord (0.3.3): "there's some duplication with this way". Opened, a look-ahead line repeated
// the goals listed right under it ("Then out here: Use Bloodstone Choker, Kill Summoned Voidwalker" over "Use
// Bloodstone Choker" and "Kill Summoned Voidwalker"). Opened, the line is only the place or the person.
#[test]
fn an_opened_look_ahead_line_names_only_the_place_or_person_and_no_goal_reads_twice() {
	let out = run(&format!(
		r#"{BINDING}
		stub.RunScript(lineFor("out here"), "OnClick", "LeftButton")
		local here = items()
		stub.RunScript(lineFor("out here"), "OnClick", "LeftButton")
		stub.RunScript(lineFor("Gakin"), "OnClick", "LeftButton")
		emit({{ here = here, gakin = items() }})"#
	))
	.remove(0);
	assert_eq!(strings(&out["here"]), ["Surena Caledon", "[Then out here]+", "Bloodstone Choker", "Summoned Voidwalker", "[Then: Gakin the Darkbinder  \u{b7}  Turn in “The Binding”]"]);
	assert_eq!(strings(&out["gakin"]), ["Surena Caledon", "[Then out here: Use Bloodstone Choker, Kill Summoned Voidwalker]", "[Then: Gakin the Darkbinder]+", "The Binding"]);
	for case in ["here", "gakin"] {
		let items = strings(&out[case]);
		let opened = items.iter().position(|s| s.ends_with("]+")).unwrap();
		for row in items[opened + 1..].iter().take_while(|s| !s.starts_with('[')) {
			assert!(!items[opened].contains(row.as_str()), "{row} reads on the opened line too: {}", items[opened]);
		}
	}
}

// The window's other look-ahead rows (Along the way, Up next, the "Then:" line naming the next step) wrap the
// same way instead of cutting the goal or the step's name off mid-word.
#[test]
fn along_the_way_up_next_and_the_next_step_s_line_wrap_to_two_lines() {
	let out = run(r#"
		local steps = uistub.guides[uistub.elwynn].steps
		steps[7].title = "Echo Ridge Mine, the kobold tunnels past the Northshire vineyards"
		steps[#steps + 1] = { title = "On the way", goals = {
			{ t = "kill", verb = "Kill", subject = "Kobold Vermin at the Echo Ridge Mine entrance", subjectKind = "npc", npc = 6, quest = 7, progress = { cur = 7, max = 10 }, status = "active" },
			{ t = "kill", verb = "Kill", subject = "Young Wolf", subjectKind = "npc", npc = 299, quest = 33, progress = { cur = 0, max = 4 }, status = "active" },
		} }
		uistub.along = { { #steps, { 1, 2 } } }
		Polestar.Set("ui.upcoming", 3)
		Polestar.Set("ui.upcomingOpen", true)
		uistub.setGuide(uistub.elwynn, 5)
		local function measure(r, fs, nxt)
			return { text = plain(fs:GetText()), lines = math.floor(fs:GetStringHeight() / fs:GetLineHeight() + 0.5), cut = fs:IsTruncated(), h = r:GetHeight(),
				gap = (nxt and nxt:IsShown()) and select(5, r:GetPoint(1)) - select(5, nxt:GetPoint(1)) - r:GetHeight() or false }
		end
		local function row(pool, i) return measure(pool[i], pool[i].Text, pool[i + 1]) end
		local after = GF.parts.after
		emit({ along = row(GF.alongRows, 1), up = row(GF.upRows, 1), short = row(GF.alongRows, 2), upShort = row(GF.upRows, 2),
			after = measure(after, after.Text, nil), afterShown = after:IsShown() })"#)
	.remove(0);
	for (case, short) in [("along", "short"), ("up", "upShort"), ("after", "")] {
		let r = &out[case];
		assert_eq!(r["lines"], 2, "{case} wraps to two lines: {r}");
		assert_eq!(r["cut"], false, "{case} is not cut off: {r}");
		if !short.is_empty() {
			assert_eq!(out[short]["lines"], 1, "a short row stays one line: {}", out[short]);
			assert!(f(&r["h"]) > f(&out[short]["h"]), "{case}'s row grows by its second line: {r}");
		}
		if r["gap"] != false {
			assert_eq!(f(&r["gap"]), 0.0, "the next row starts right under it: {r}");
		}
	}
	assert!(text(&out["along"]["text"]).contains("Echo Ridge Mine entrance"), "{}", out["along"]);
	assert!(text(&out["up"]["text"]).contains("Northshire vineyards"), "{}", out["up"]);
	assert_eq!(out["afterShown"], true);
	assert_eq!(out["after"]["text"], "Next step: Echo Ridge Mine, the kobold tunnels past the Northshire vineyards");
	assert!(f(&out["after"]["h"]) > 28.0, "the line grows by its second line: {}", out["after"]);
}

// #1684 (Hillsbrad's farms, 0.3.6): the client breaks a wrapped line after "/", so "Kill Hillsbrad Farmhand 0/6"
// read "0/" at the end of the line and "6" under it. A count never splits: it moves whole to the next line, in the
// goal rows of every kind (a kill, a collect, a `complete` goal's objective lines), While you're here and Along the
// way, at every window width, compact or not. The check measures each count on screen the way the client lays it
// out: the string's height through the count's first character and through its last are the same.
#[test]
fn a_count_never_splits_across_two_lines_at_any_width() {
	let out = run(r#"
		local steps = uistub.guides[uistub.elwynn].steps
		steps[#steps + 1] = { title = "The farms east of Hillsbrad", goals = {
			{ t = "kill", verb = "Kill", subject = "Hillsbrad Farmer", subjectKind = "npc", npc = 2264, quest = 567, progress = { cur = 0, max = 6 }, status = "active" },
			{ t = "kill", verb = "Kill", subject = "Hillsbrad Farmhand", subjectKind = "npc", npc = 2265, quest = 567, progress = { cur = 0, max = 6 }, status = "active" },
			{ t = "collect", verb = "Collect", subject = "Mountain Lion Blood", subjectKind = "item", item = 3496, quest = 501, progress = { cur = 3, max = 10 }, status = "active" },
			{ t = "complete", verb = "Complete", subject = "Dangerous!", subjectKind = "quest", quest = 567, status = "active", progress = { cur = 3, max = 16 },
				objectiveLines = { { text = "Hillsbrad Farmer slain", cur = 0, max = 6 }, { text = "Hillsbrad Farmhand slain", cur = 3, max = 10 } } },
		} }
		local n = #steps
		uistub.along = { { n, { 1, 3 } } }
		Polestar.Engine.GetWhileHereList = function()
			return { { step = n, index = 3, t = "collect", verb = "Collect", subject = "Mountain Lion Blood", subjectKind = "item", item = 3496, quest = 501,
				progress = { cur = 3, max = 10 }, status = "active", yards = 55 } }
		end
		uistub.setGuide(uistub.elwynn, 5)
		local probe = UIParent:CreateFontString()
		local function walk(f, out)
			if not f:IsVisible() then return end
			for _, r in ipairs(f.regions or {}) do
				if r:GetObjectType() == "FontString" and r:IsShown() and r:GetWordWrap() and (r:GetText() or "") ~= "" then out[#out + 1] = r end
			end
			for _, c in ipairs(f.children or {}) do walk(c, out) end
		end
		local split, counts, moved = {}, 0, 0
		local seen = {}
		local function check(label)
			local list = {}
			walk(F, list)
			for _, fs in ipairs(list) do
				local text = fs:GetText()
				probe:SetFont(fs:GetFont())
				probe:SetWidth(fs:GetWidth())
				probe:SetMaxLines(fs:GetMaxLines())
				local from = 1
				while true do
					local s, e = text:find("%d+/%d+", from)
					if not s then break end
					counts = counts + 1
					probe:SetText(text:sub(1, s))
					local h1 = probe:GetStringHeight()
					probe:SetText(text:sub(1, e))
					if probe:GetStringHeight() ~= h1 then split[#split + 1] = label .. ": " .. plain(text) end
					from = e + 1
				end
				if fs.psCounted and text ~= fs.psCounted and not seen[fs.psCounted] then
					seen[fs.psCounted] = true
					moved = moved + 1
				end
			end
		end
		for _, compact in ipairs({ false, true }) do
			Polestar.Set("ui.compact", compact)
			for width = 260, 560, 10 do
				Polestar.Set("ui.width", width)
				uistub.setStep(n)
				check((compact and "compact " or "") .. width)
			end
		end
		emit({ split = table.concat(split, " | "), counts = counts, moved = moved, here = GF.here:IsShown() })"#)
	.remove(0);
	assert_eq!(out["here"], true, "While you're here is on screen");
	assert_eq!(out["split"], "", "no count starts on one line and ends on the next");
	assert!(f(&out["counts"]) > 300.0, "the counts on screen were all measured: {}", out["counts"]);
	assert!(f(&out["moved"]) > 0.0, "some count had to move to the next line at some width: {}", out["moved"]);
}

// #3363 (vile, 0.4.1.1): "Kill Hillsbrad Farmhand 0/" with the "6" under it, the row's Next spot button beside it.
// The same check with that button on the kill rows, at the window's text sizes (smallest, default, largest) and the
// goal size's smallest, default and largest, from the narrowest window to the widest, compact or not, in the
// standard and the transparent style.
#[test]
fn a_count_never_splits_with_the_next_spot_button_at_any_text_size_or_width() {
	let out = run(r#"
		local steps = uistub.guides[uistub.elwynn].steps
		steps[#steps + 1] = { title = "Hillsbrad Fields", goals = {
			{ t = "kill", verb = "Kill", subject = "Hillsbrad Farmer", subjectKind = "npc", npc = 2264, quest = 567, progress = { cur = 0, max = 6 }, status = "active", spots = 3 },
			{ t = "kill", verb = "Kill", subject = "Hillsbrad Farmhand", subjectKind = "npc", npc = 2265, quest = 567, progress = { cur = 0, max = 6 }, status = "active", spots = 3 },
			{ t = "kill", verb = "Kill", subject = "Farmer Ray", subjectKind = "npc", npc = 232, quest = 567, status = "active" },
			{ t = "kill", verb = "Kill", subject = "Farmer Getz", subjectKind = "npc", npc = 2403, quest = 567, status = "active" },
		} }
		local n = #steps
		Polestar.Engine.CycleSpot = function() end
		uistub.setGuide(uistub.elwynn, 5)
		local probe = UIParent:CreateFontString()
		local split, counts, alts = {}, 0, 0
		local function check(label)
			for _, r in ipairs(GF.rows) do
				if r:IsVisible() and r.Alt:IsShown() then alts = alts + 1 end
				local fs = r.Text
				local text = r:IsVisible() and fs:GetText() or ""
				probe:SetFont(fs:GetFont())
				probe:SetWidth(fs:GetWidth())
				probe:SetMaxLines(fs:GetMaxLines())
				local from = 1
				while true do
					local s, e = text:find("%d+/%d+", from)
					if not s then break end
					counts = counts + 1
					probe:SetText(text:sub(1, s))
					local h1 = probe:GetStringHeight()
					probe:SetText(text:sub(1, e))
					local h2 = probe:GetStringHeight()
					-- A count moved to a line of its own: whole there when its glyphs fit the width. The stub counts
					-- its colour code's characters as glyphs (the client draws them zero wide), which at the largest
					-- sizes alone ran past the width.
					local own = text:sub(1, s - 1):find("\n|c%x%x%x%x%x%x%x%x$") or text:sub(1, s - 1):find("\n$")
					probe:SetText(text:sub(s, e))
					local fits = probe:GetUnboundedStringWidth() <= fs:GetWidth()
					if h2 ~= h1 and not (own and fits) then split[#split + 1] = label .. ": " .. plain(text) end
					from = e + 1
				end
			end
		end
		for _, style in ipairs({ "standard", "transparent" }) do
			Polestar.Set("ui.style", style)
			for _, textSize in ipairs({ 0.8, 1, 1.4 }) do
				Polestar.Set("ui.guideTextSize", textSize)
				for _, goalSize in ipairs({ 0.7, 1, 1.8 }) do
					Polestar.Set("guideWindow.goalSize", goalSize)
					for _, compact in ipairs({ false, true }) do
						Polestar.Set("ui.compact", compact)
						for width = 260, 560, 10 do
							Polestar.Set("ui.width", width)
							uistub.setStep(n)
							check(string.format("%s text %s goals %s%s %d", style, textSize, goalSize, compact and " compact" or "", width))
						end
					end
				end
			end
		end
		emit({ split = table.concat(split, " | "), counts = counts, alts = alts })"#)
	.remove(0);
	assert_eq!(out["split"], "", "no count starts on one line and ends on the next");
	assert!(f(&out["alts"]) > 0.0, "the Next spot button was on screen: {out}");
	assert!(f(&out["counts"]) > 1000.0, "the counts on screen were all measured: {}", out["counts"]);
}

// At the height cap the goals area ends on a whole row, in every look: never half a goal's second line ("Kreenig
// Snarlsnout's Tusk" cut through). Its height is the top of a row (or the whole content), at caps 0.3 to 0.4, widths
// 260 and 560 and scales 0.64, 1 and 1.5, unless the room is under three lines (CARD.minView), its floor.
#[test]
fn at_the_height_cap_the_goals_area_ends_on_a_whole_row_in_every_look() {
	let out = run(r#"
		local s = brewnall()
		local out = {}
		for _, look in ipairs({ "polestar", "halo" }) do
			Polestar.Set("ui.skin", look)
			for _, cap in ipairs({ 0.3, 0.35, 0.4 }) do
				for _, width in ipairs({ 260, 560 }) do
					for _, scale in ipairs({ 0.64, 1, 1.5 }) do
						Polestar.Set("ui.maxHeight", cap)
						Polestar.Set("ui.wholeStep", true)
						Polestar.Set("ui.width", width)
						Polestar.Set("ui.scale", scale)
						uistub.setGuide(uistub.elwynn, s)
						stub.advance(1)
						local goals = GF.parts.goals
						local view, whole = goals.psViewH, math.abs(goals.psContentH - goals.psViewH) < 0.5
						for _, item in ipairs(GF.CardItems()) do
							if math.abs(GF.ItemTop(item) - view) < 0.5 then whole = true end
						end
						out[#out + 1] = { at = look .. " " .. cap .. " " .. width .. " x" .. scale, whole = whole, floor = view == GF.CARD.minView,
							over = goals.psOver }
					end
				end
			end
		end
		emit(out)"#)
	.remove(0);
	let cases = out.as_array().unwrap();
	assert!(cases.iter().filter(|c| c["over"] == true && c["floor"] == false).count() >= 20, "the step is cut by the cap in most cases: {out}");
	for c in cases {
		assert!(c["whole"] == true || c["floor"] == true, "{}: the area ends on a whole row", c["at"]);
	}
}
