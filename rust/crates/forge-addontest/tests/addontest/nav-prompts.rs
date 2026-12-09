//! Travel prompts (addon/Polestar/Nav/Prompts.lua), transport alerts (Nav/Alerts.lua) and the flight map's route
//! highlight (QoL/Flight.lua). Prompts and alerts run the real Core/Init.lua + Theme + Nav/Nav.xml against
//! tests/lua/stub_nav.lua with the route, Nav.travel and ns.Transit replaced by fakes in the script, and secure
//! frames enforced as the client does (SetAttribute, Show, Hide, SetPoint, ClearAllPoints, SetScale, SetSize and
//! SetFrameLevel error in combat). The travel button stands just past the arrow's text, whatever the arrow shows.
//! The flight map runs the QoL harness (tests/lua/stub_qol.lua).

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

fn nav_addon() -> Addon {
	Addon::files("Polestar", &["Core/Init.lua", "Theme/Theme.xml", "Nav/Nav.xml"])
}

// Secure frames: the client refuses protected changes in combat.
const SECURE: &str = r#"
local M = stub.Methods
for _, name in ipairs({ "SetAttribute", "Show", "Hide", "SetPoint", "ClearAllPoints", "SetScale", "SetSize", "SetFrameLevel" }) do
	local original = M[name]
	M[name] = function(self, ...)
		if self.secure and stub.inCombat then error("protected call in combat: " .. tostring(self.name) .. ":" .. name, 2) end
		return original(self, ...)
	end
end
local createFrame = CreateFrame
function CreateFrame(kind, name, parent, template, id)
	local f = createFrame(kind, name, parent, template, id)
	if type(template) == "string" and template:find("Secure") then f.secure = true end
	return f
end
flashes = 0
function FlashClientIcon() flashes = flashes + 1 end
"#;

const PRELUDE: &str = r#"
local N = Polestar.Nav
local P = N.prompts
local nav = stub.nav
local route = { legs = nil, ci = 1 }
N.GetRoute = function() return route.legs, route.legs and route.ci or nil end
local skipped = 0
N.travel.Active = function() return route.legs ~= nil and #route.legs > 1 and route.ci <= #route.legs end
N.travel.SkipLeg = function()
	skipped = skipped + 1
	route.ci = route.ci + 1
	Polestar.Fire("ROUTE_ADVANCED", route.legs, route.ci)
	return true
end
local function setRoute(legs, ci)
	route.legs, route.ci = legs, ci or 1
	Polestar.Fire("ROUTE_CHANGED", legs)
end
local function combat(on)
	stub.inCombat = on
	stub.fire(on and "PLAYER_REGEN_DISABLED" or "PLAYER_REGEN_ENABLED")
end
local function btn() return _G.PolestarTravelButton end
local function state()
	local b = btn()
	if not b then return { exists = false } end
	local a = b.attributes or {}
	return { exists = true, shown = b:IsShown() and true or false, type1 = a.type1 or false, item = a.item or false, spell = a.spell or false }
end
local HEARTH = { kind = "hearth", item = 6948, label = "Hearth to Goldshire", from = { c = 0, wx = 0, wy = 0 }, to = { c = 0, wx = 900, wy = 0 } }
local WALK = { kind = "walk", label = "Walk", to = { c = 0, wx = 950, wy = 0 } }
"#;

fn run_nav(script: &str) -> Vec<Value> {
	emitted(&RunAddon { stubs: vec!["stub_nav.lua"], before: SECURE.into(), addons: vec![nav_addon()], login: true, script: format!("{PRELUDE}{script}"), ..Default::default() })
}

#[test]
fn travel_button_a_hearth_leg_gets_a_secure_item_button_under_the_arrow_out_of_combat() {
	let out = run_nav(
		r#"
		nav.items[6948] = 1
		emit(state())
		setRoute({ HEARTH, WALK })
		emit(state())
		-- under the arrow's foot
		local a = N.arrow.frame
		local _, rel, relPoint = btn():GetPoint(1)
		emit({ rel == UIParent, relPoint })
		-- the leg ends: hidden and emptied
		route.ci = 2
		Polestar.Fire("ROUTE_ADVANCED", route.legs, 2)
		emit(state())
		-- no Hearthstone in the bags: no button
		nav.items[6948] = 0
		setRoute({ HEARTH, WALK })
		emit(state())
		-- switched off
		nav.items[6948] = 1
		Polestar.Set("nav.castPrompt", false)
		setRoute({ HEARTH, WALK })
		emit(state())
	"#,
	);
	assert_eq!(out[0], json!({ "exists": false }));
	assert_eq!(out[1], json!({ "exists": true, "shown": true, "type1": "item", "item": "item:6948", "spell": false }));
	assert_eq!(out[2][0], true);
	assert!(out[2][1] == "BOTTOMLEFT" || out[2][1] == "TOP");
	assert_eq!(out[3], json!({ "exists": true, "shown": false, "type1": false, "item": false, "spell": false }));
	assert_eq!(out[4]["shown"], false);
	assert_eq!(out[5]["shown"], false);
}

// #2009 ("can't hide the Hearthstone button"): the travel button sits under the arrow and goes with it. With the arrow
// turned off (nav.arrow) it hides; turned on again it shows as before. (The step's own Hearthstone button has a switch of
// its own, QoL's hearthButton.)
#[test]
fn travel_button_turning_the_arrow_off_hides_it_and_turning_it_on_brings_it_back_2009() {
	let out = run_nav(
		r#"
		nav.items[6948] = 1
		setRoute({ HEARTH, WALK })
		emit(state())
		Polestar.Set("nav.arrow", false)
		emit(state())
		Polestar.Set("nav.arrow", true)
		emit(state())
	"#,
	);
	assert_eq!(out[0]["shown"], true, "the arrow on: the button under it");
	assert_eq!(out[1]["shown"], false, "the arrow off: the button goes with it");
	assert_eq!(out[2], json!({ "exists": true, "shown": true, "type1": "item", "item": "item:6948", "spell": false }), "back on: as before");
}

#[test]
fn travel_button_2297_cast_prompts_hide_on_takeoff_and_return_only_for_the_remaining_leg() {
	let out = run_nav(
		r#"
		nav.items[6948], nav.items[900001] = 1, 1
		Polestar.Compat.IsSpellKnown = function(id) return id == 3565 end
		nav.items[17031] = 1
		for _, leg in ipairs({ HEARTH, { kind="teleport", spell=3565 }, { kind="item", item=900001 } }) do
			leg.from, leg.to = HEARTH.from, HEARTH.to
			setRoute({ leg, WALK })
			local ground = state()
			nav.taxi = true
			stub.fire("PLAYER_CONTROL_LOST")
			local takeoff = state()
			-- Reannouncing the same leg and the ordinary refresh cannot revive it.
			setRoute(route.legs)
			N.Refresh()
			local flying = state()
			nav.taxi = false
			stub.fire("PLAYER_CONTROL_GAINED")
			emit({ground=ground,takeoff=takeoff,flying=flying,landed=state(),leg=route.ci,skipped=skipped})
		end
	"#,
	);
	let hidden = json!({ "exists": true, "shown": false, "type1": false, "item": false, "spell": false });
	assert_eq!(out.len(), 3);
	for row in out {
		assert_eq!(row["ground"]["shown"], true);
		assert_eq!(row["takeoff"], hidden, "takeoff hides and empties the secure action immediately");
		assert_eq!(row["flying"], hidden, "refreshing a frozen route cannot offer its cast during a taxi");
		assert_eq!(row["landed"], row["ground"], "landing restores the still-current action");
		assert_eq!(row["leg"], 1, "hiding the prompt does not complete or skip the leg");
		assert_eq!(row["skipped"], 0);
	}
}

#[test]
fn travel_button_2297_landing_does_not_revive_an_advanced_or_cleared_cast_leg() {
	let out = run_nav(
		r#"
		nav.items[6948] = 1
		setRoute({ HEARTH, WALK })
		nav.taxi = true
		stub.fire("PLAYER_CONTROL_LOST")
		route.ci = 2
		Polestar.Fire("ROUTE_ADVANCED", route.legs, 2)
		nav.taxi = false
		stub.fire("PLAYER_CONTROL_GAINED")
		emit(state())
		setRoute({ HEARTH, WALK })
		nav.taxi = true
		stub.fire("PLAYER_CONTROL_LOST")
		setRoute(nil)
		nav.taxi = false
		stub.fire("PLAYER_CONTROL_GAINED")
		emit(state())
	"#,
	);
	for row in out {
		assert_eq!(row, json!({ "exists": true, "shown": false, "type1": false, "item": false, "spell": false }));
	}
}

#[test]
fn travel_button_2297_taxi_changes_respect_combat_lockdown_and_the_latest_request() {
	let out = run_nav(
		r#"
		nav.items[6948] = 1
		setRoute({ HEARTH, WALK })
		combat(true)
		nav.taxi = true
		stub.fire("PLAYER_CONTROL_LOST")
		emit({state(),P.Pending()})
		combat(false)
		emit({state(),P.Pending()})
		-- Landing during lockdown queues restoration, but taking off again wins.
		combat(true)
		nav.taxi = false
		stub.fire("PLAYER_CONTROL_GAINED")
		nav.taxi = true
		stub.fire("PLAYER_CONTROL_LOST")
		combat(false)
		emit({state(),P.Pending()})
		-- The reverse ordering also follows the latest state, without protected calls.
		nav.taxi = false
		stub.fire("PLAYER_CONTROL_GAINED")
		combat(true)
		nav.taxi = true
		stub.fire("PLAYER_CONTROL_LOST")
		nav.taxi = false
		stub.fire("PLAYER_CONTROL_GAINED")
		combat(false)
		emit({state(),P.Pending()})
	"#,
	);
	let shown = json!({ "exists": true, "shown": true, "type1": "item", "item": "item:6948", "spell": false });
	let hidden = json!({ "exists": true, "shown": false, "type1": false, "item": false, "spell": false });
	assert_eq!(out, vec![json!([shown, true]), json!([hidden, false]), json!([hidden, false]), json!([shown, false])]);
}

#[test]
fn travel_button_a_mouse_click_casts_once_on_its_release_its_binding_once_and_a_right_click_casts_nothing_at_either_key_down_setting() {
	let out = run_nav(
		r#"
		nav.items[6948] = 1
		setRoute({ HEARTH, WALK })
		local b = btn()
		local out = {}
		for _, cvar in ipairs({ "1", "0" }) do
			stub.cvars.ActionButtonUseKeyDown = cvar
			local ran = {}
			stub.mouseClick(b, ran)
			local mouse, onEnter = ran, b:GetAttribute("useOnKeyDown")
			stub.RunScript(b, "OnLeave")
			ran = {}
			stub.keyClick(b, ran)
			local key = ran
			ran = {}
			stub.mouseClick(b, ran, "RightButton")
			stub.RunScript(b, "OnLeave")
			out[#out + 1] = { mouse = mouse, hovered = onEnter, key = key, right = #ran, left = b:GetAttribute("useOnKeyDown") == nil }
		end
		emit(out)
	"#,
	);
	for (i, row) in out[0].as_array().unwrap().iter().enumerate() {
		assert_eq!(row["mouse"], json!([["item", "item:6948"]]), "setting {i}: one cast per mouse click");
		assert_eq!(row["hovered"], false, "setting {i}: on its release");
		assert_eq!(row["key"], json!([["item", "item:6948"]]), "setting {i}: one cast per key press");
		assert_eq!(row["right"], 0, "setting {i}: a right click casts nothing");
		assert_eq!(row["left"], true, "setting {i}");
	}
}

#[test]
fn travel_button_issues_6_never_changed_in_combat_the_last_request_lands_when_combat_ends() {
	let out = run_nav(
		r#"
		nav.items[6948] = 1
		-- a hearth leg that begins in combat creates nothing until it ends
		combat(true)
		setRoute({ HEARTH, WALK })
		emit({ state(), P.Pending() })
		combat(false)
		emit(state())
		-- the leg ends mid-fight: the button keeps its action until the fight ends
		combat(true)
		route.ci = 2
		Polestar.Fire("ROUTE_ADVANCED", route.legs, 2)
		emit({ state(), P.Pending() })
		-- back to the hearth, still in combat: the last request wins
		route.ci = 1
		Polestar.Fire("ROUTE_ADVANCED", route.legs, 1)
		combat(false)
		emit({ state(), P.Pending() })
	"#,
	);
	assert_eq!(out[0], json!([{ "exists": false }, true]));
	assert_eq!(out[1]["shown"], true);
	assert_eq!(out[2], json!([{ "exists": true, "shown": true, "type1": "item", "item": "item:6948", "spell": false }, true]));
	assert_eq!(out[3], json!([{ "exists": true, "shown": true, "type1": "item", "item": "item:6948", "spell": false }, false]));
}

#[test]
fn travel_button_issues_c1_a_route_cleared_or_replaced_while_a_change_waits_on_combat_revives_nothing() {
	let out = run_nav(
		r#"
		nav.items[6948] = 1
		combat(true)
		setRoute({ HEARTH, WALK })
		setRoute(nil)
		combat(false)
		emit({ state(), P.Pending() })
		-- shown, then replaced mid-fight by a route with no cast leg
		setRoute({ HEARTH, WALK })
		combat(true)
		setRoute({ WALK, { kind = "walk", to = {} } })
		route.legs = nil
		Polestar.Fire("ROUTE_CHANGED", nil)
		combat(false)
		emit(state())
		-- ticks after the cancel stay quiet
		N.Refresh()
		emit(state())
	"#,
	);
	assert_eq!(out[0], json!([{ "exists": false }, false]));
	assert_eq!(out[1], json!({ "exists": true, "shown": false, "type1": false, "item": false, "spell": false }));
	assert_eq!(out[2], out[1]);
}

// A small layout of the client's for the travel button's spot: frames held by one point of a 1920 x 1080
// UIParent, resolved in UIParent's units. The arrow's measured rectangle (GetCenter, GetBottom) comes from the
// same layout once the client has laid it out (`arrow.laidOut`); before that it is nil, as right after a reload.
// `pastText()` is the button's near edge's centre against the arrow's text's far edge (the dial, 64 units, at the
// arrow's top edge with the text under it, or at its bottom one with the text over it; Arrow.TextExtent past it; the
// frame's foot while the arrow is hidden), in UIParent's units: { 0, 8 } is 8 units past the text, centred.
const LAYOUT: &str = r#"
UIParent:SetSize(1920, 1080)
local function frac(p)
	return p:find("LEFT") and 0 or p:find("RIGHT") and 1 or 0.5, p:find("TOP") and 1 or p:find("BOTTOM") and 0 or 0.5
end
local function own(f) return f:GetEffectiveScale() / UIParent:GetEffectiveScale() end
local function spot(f, which)
	local point, rel, relPoint, x, y = f:GetPoint(1)
	assert(f:GetNumPoints() == 1 and rel == UIParent, "held by one point of UIParent")
	local k = own(f)
	local rx, ry = frac(relPoint)
	local px, py = frac(point)
	local wx, wy = frac(which)
	return rx * UIParent:GetWidth() + x * k + (wx - px) * f:GetWidth() * k,
		ry * UIParent:GetHeight() + y * k + (wy - py) * f:GetHeight() * k
end
local arrow = N.arrow.frame
arrow.laidOut = true
function arrow:GetCenter()
	if not self.laidOut then return nil end
	local x, y = spot(self, "CENTER")
	return x / own(self), y / own(self)
end
function arrow:GetBottom()
	if not self.laidOut then return nil end
	local _, y = spot(self, "BOTTOM")
	return y / own(self)
end
local function r(v) return math.floor(v * 1000 + 0.5) / 1000 end
local function pastText()
	local k = own(arrow)
	local shown = arrow:IsVisible()
	local above = shown and Polestar.Get("nav.arrowTextPos") == "above"
	local _, edge
	if not shown then
		_, edge = spot(arrow, "BOTTOM")
	elseif above then
		_, edge = spot(arrow, "BOTTOM")
		edge = edge + (64 + N.arrow.TextExtent()) * k
	else
		_, edge = spot(arrow, "TOP")
		edge = edge - (64 + N.arrow.TextExtent()) * k
	end
	local ax = spot(arrow, "CENTER")
	local bx, by = spot(btn(), above and "BOTTOM" or "TOP")
	return { r(bx - ax), r(above and by - edge or edge - by) }
end
arrow:ClearAllPoints()
arrow:SetPoint("TOP", UIParent, "TOP", 0, -140)
nav.items[6948] = 1
"#;

#[test]
fn travel_button_issues_1821_after_a_reload_the_arrow_taking_its_saved_scale_and_spot_or_a_new_size_takes_the_button_with_it() {
	let out = run_nav(&format!(
		"{LAYOUT}{}",
		r#"
		-- the reload: the cast leg puts the button out while the arrow is still at its default spot
		arrow:Show()
		setRoute({ HEARTH, WALK })
		emit(pastText())
		-- then the arrow takes its saved scale and spot, as its settings put them
		arrow:SetScale(1.4)
		arrow:ClearAllPoints()
		arrow:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 300, -500)
		emit(pastText())
		-- a taller arrow
		local w, h = arrow:GetSize()
		arrow:SetSize(w, h + 40)
		stub.RunScript(arrow, "OnSizeChanged", w, h + 40)
		emit(pastText())
	"#
	));
	assert_eq!(out[0], json!([0, 8]), "past the text at the arrow's default spot");
	assert_eq!(out[1], json!([0, 8]), "past it at its saved spot and scale");
	assert_eq!(out[2], json!([0, 8]), "past it in the taller arrow");
}

#[test]
fn travel_button_issues_1821_placed_while_the_arrow_is_hidden_or_not_laid_out_yet_it_is_under_the_arrow_s_own_spot_not_the_fallback() {
	let out = run_nav(&format!(
		"{LAYOUT}{}",
		r#"
		arrow:SetScale(0.8)
		arrow:ClearAllPoints()
		arrow:SetPoint("BOTTOMRIGHT", UIParent, "BOTTOMRIGHT", -400, 300)
		-- hidden when the button comes (under its foot), then shown (past its text)
		arrow:Hide()
		setRoute({ HEARTH, WALK })
		emit({ state().shown, pastText() })
		arrow:Show()
		emit(pastText())
		-- shown, but the client hasn't laid it out yet (the moment after a reload)
		setRoute(nil)
		arrow.laidOut = false
		setRoute({ HEARTH, WALK })
		emit({ state().shown, pastText() })
	"#
	));
	assert_eq!(out[0], json!([true, [0, 8]]), "just under the hidden arrow's own spot");
	assert_eq!(out[1], json!([0, 8]), "past its text once shown");
	assert_eq!(out[2], json!([true, [0, 8]]), "past it before the arrow's first layout");
}

#[test]
fn travel_button_issues_1821_the_arrow_moved_in_combat_takes_the_button_with_it_once_combat_ends() {
	let out = run_nav(&format!(
		"{LAYOUT}{}",
		r#"
		arrow:Show()
		setRoute({ HEARTH, WALK })
		local function at() return { btn():GetPoint(1) } end
		local was = at()
		-- the arrow moves and rescales mid-fight: the secure button stays put (a change would be refused)
		combat(true)
		arrow:SetScale(1.25)
		arrow:ClearAllPoints()
		arrow:SetPoint("TOP", UIParent, "TOP", -200, -320)
		local now = at()
		emit(was[1] == now[1] and was[3] == now[3] and was[4] == now[4] and was[5] == now[5])
		combat(false)
		emit({ state().shown, pastText() })
	"#
	));
	assert_eq!(out[0], true, "not moved in combat");
	assert_eq!(out[1], json!([true, [0, 8]]), "past the arrow's text once combat ends");
}

#[test]
fn travel_button_a_teleport_leg_casts_its_spell_when_known_an_item_leg_uses_its_item() {
	let out = run_nav(
		r#"
		local known = {}
		Polestar.Compat.IsSpellKnown = function(id) return known[id] == true end
		function C_Spell_name(id) return "Teleport: Darnassus" end
		GetSpellInfo = function(id) if id == 3565 then return "Teleport: Darnassus" end end
		nav.items[17031] = 1
		local TELE = { kind = "teleport", spell = 3565, label = "Teleport to Darnassus", to = { c = 1, wx = 0, wy = 0 } }
		setRoute({ TELE, WALK })
		emit(state())
		known[3565] = true
		setRoute({ TELE, WALK })
		emit(state())
		nav.items[17690] = 1
		setRoute({ { kind = "teleport", item = 17690, label = "Use the Frostwolf insignia", to = { c = 0, wx = 0, wy = 0 } }, WALK })
		emit(state())
	"#,
	);
	assert_eq!(out[0], json!({ "exists": false }));
	assert_eq!(out[1], json!({ "exists": true, "shown": true, "type1": "spell", "item": false, "spell": "Teleport: Darnassus" }));
	assert_eq!(out[2], json!({ "exists": true, "shown": true, "type1": "item", "item": "item:17690", "spell": false }));
}

#[test]
fn skip_leg_issues_11_the_hearth_and_the_flight_offer_a_skip_class_teleports_still_prompt_the_last_leg_and_no_route_have_none() {
	let out = run_nav(
		r#"
		local function hasSkip(list)
			for _, e in ipairs(list or {}) do
				if e.text == "Skip this leg" or e.text == "Mark this leg done" then return true end
			end
			return false
		end
		nav.items[6948] = 1
		emit(not hasSkip(P.MenuItems()))
		local FLY = { kind = "fly", label = "Fly to East Hold", from = { id = 1 }, to = { id = 2 } }
		setRoute({ HEARTH, FLY, WALK })
		local items = P.MenuItems()
		emit(items[1].text)
		items[1].onClick(items[1])
		emit({ skipped, route.ci, state().shown })
		emit(P.MenuItems()[1].text)
		SlashCmdList.POLESTAR("skipleg")
		emit({ skipped, route.ci, not hasSkip(P.MenuItems()) })
		-- the final walk is the arrow's own target
		SlashCmdList.POLESTAR("skipleg")
		emit(skipped)
		-- a skipped Hearthstone leaves teleports alone
		Polestar.Compat.IsSpellKnown = function(id) return id == 3565 end
		nav.items[17031] = 1
		setRoute({ { kind = "teleport", spell = 3565, label = "Teleport", to = { c = 1, wx = 0, wy = 0 } }, WALK })
		emit(state().type1)
	"#,
	);
	assert_eq!(out[0], true);
	assert_eq!(out[1], "Skip this leg");
	assert_eq!(out[2], json!([1, 2, false]));
	assert_eq!(out[3], "Skip this leg");
	assert_eq!(out[4], json!([2, 3, true]));
	assert_eq!(out[5], 2);
	assert_eq!(out[6], "spell");
}

#[test]
fn second_review_p3_legs_that_replan_when_skipped_offer_skip_this_leg_walks_and_lifts_mark_this_leg_done() {
	let out = run_nav(
		r#"
		local function row(leg)
			setRoute({ leg, WALK })
			local items = P.MenuItems()
			return items[1].text .. " / " .. items[1].tip
		end
		local to = { c = 0, wx = 900, wy = 0 }
		emit({
			hearth = row(HEARTH),
			teleport = row({ kind = "teleport", spell = 3565, label = "Teleport", to = to }),
			fly = row({ kind = "fly", label = "Fly", from = { id = 1 }, to = { id = 2 } }),
			boat = row({ kind = "boat", transport = { id = "boat-test" }, side = "a", label = "Boat", from = to, to = to }),
			portal = row({ kind = "portal", transport = { id = "portal-test" }, label = "Portal", from = to, to = to }),
			walk = row({ kind = "walk", label = "Walk to the lift", to = to }),
			lift = row({ kind = "lift", lift = 7, side = "top", label = "Ride the elevator down", from = to, to = to }),
		})"#,
	);
	let skip = "Skip this leg / Plans the rest of this trip without it.";
	let done = "Mark this leg done / The arrow moves on to the next leg.";
	assert_eq!(out[0], json!({ "hearth": skip, "teleport": skip, "fly": skip, "boat": skip, "portal": skip, "walk": done, "lift": done }));
}

#[test]
fn alerts_issues_c5_30_s_before_a_timed_boat_at_the_dock_20_s_before_the_next_stop_on_board_once_per_visit() {
	let out = run_nav(
		r#"
		local arrive, riding = nil, nil
		Polestar.Transit = {
			Now = function() return 1000 end,
			NextArrival = function(kind, id, now, side) if id == "boat-test" and side == "a" then return arrive, (arrive or 0) + 60, true end end,
			Riding = function() return riding end,
		}
		local A = N.alerts
		local BOAT = { kind = "boat", transport = { id = "boat-test", kind = "boat" }, side = "a",
			from = { name = "Testshire Docks", c = 0, wx = -900, wy = 0 }, to = { name = "Farland Pier", c = 1, wx = 400, wy = 0 } }
		setRoute({ { kind = "walk", to = BOAT.from }, BOAT, WALK }, 2)
		nav.place(-850, 0)
		local function check(secs) arrive = secs; return A.Check() end
		emit({ check(45), check(31), check(30), check(28), check(25) })
		emit({ #stub.sounds, stub.sounds[1], flashes, A.banner and A.banner:IsShown(), A.banner and A.banner.Title:GetText() })
		-- far from the dock: nothing
		stub.advance(200)
		nav.place(0, 0)
		emit(check(30))
		-- untimed, or docked now: nothing
		nav.place(-850, 0)
		emit(check(nil))
		emit(check(0))
		-- in combat: nothing
		stub.inCombat = true
		emit(check(30))
		stub.inCombat = false
		-- no readable position: nothing, and no error
		nav.player = nil
		emit(check(30))
		nav.place(-850, 0)
		-- riding: 20 s before the next dock
		riding = { kind = "boat", route = "boat-test", dock = "Farland Pier", arriveIn = 22 }
		emit(A.Check())
		riding.arriveIn = 20
		emit(A.Check())
		-- lifts never alert
		riding = { kind = "lift", route = "lift-1", dock = "Top", arriveIn = 20 }
		emit(A.Check())
		-- each part has its own switch
		riding = nil
		stub.advance(200)
		Polestar.Set("nav.alertSound", false)
		Polestar.Set("nav.alertFlash", false)
		local before, flashed = #stub.sounds, flashes
		emit({ check(30), #stub.sounds - before, flashes - flashed })
		stub.advance(200)
		Polestar.Set("nav.alerts", false)
		emit(check(30))
	"#,
	);
	assert_eq!(out[0], json!([false, false, true, false, false]));
	assert_eq!(out[1], json!([1, 566652, 1, true, "Boat to Farland Pier"]));
	assert_eq!(out[2], false);
	assert_eq!(out[3], false);
	assert_eq!(out[4], false);
	assert_eq!(out[5], false);
	assert_eq!(out[6], false);
	assert_eq!(out[7], false);
	assert_eq!(out[8], true);
	assert_eq!(out[9], false);
	assert_eq!(out[10], json!([true, 0, 0]));
	assert_eq!(out[11], false);
}

// Polestar's own notices (the window hiding in an instance) take the same banner: the emblem in the accent with its
// hot centre in the ring, a fixed line that wraps and grows the banner by its extra lines, no countdown; a click or
// HideNotice takes it down, a transport's countdown after it is one line again.
#[test]
fn alerts_a_notice_wraps_its_line_grows_the_banner_and_goes_on_hide_a_transport_banner_after_it_is_one_line() {
	let out = run_nav(
		r#"
		local A, T = N.alerts, Polestar.Theme
		local function same(a, b)
			for i = 1, 3 do if math.abs(a[i] - b[i]) > 0.002 then return false end end
			return a[4] == 1
		end
		local line = "Click the minimap button or press Ctrl-Shift-P to show it. It comes back when you leave."
		A.ShowNotice("Polestar is hidden here", line, 12)
		local b = PolestarAlert
		local notice = { shown = b:IsShown(), title = b.Title:GetText(), line = b.When:GetText(), wraps = b.When:GetWordWrap(),
			multi = b.When:GetNumLines() >= 2, grown = b:GetHeight() == 56 + (b.When:GetNumLines() - 1) * b.When:GetLineHeight(),
			glyph = b.Glyph:GetTexture():match("emblem$") ~= nil, accent = same({ b.Glyph:GetVertexColor() }, { T.Color("accent") }),
			hot = b.Hot:IsShown() }
		stub.advance(5)
		local still = b:IsShown() and b.When:GetText() == line
		stub.advance(8)
		local gone = not b:IsShown()
		A.ShowNotice("Polestar is hidden here", line, 12)
		A.HideNotice()
		local hidden = not b:IsShown()
		A.ShowBanner("Boat to Farland Pier", "Arrives in %s", 30)
		A.HideNotice()
		emit({ notice = notice, still = still, gone = gone, hidden = hidden, transit = { shown = b:IsShown(), height = b:GetHeight(),
			wraps = b.When:GetWordWrap(), when = b.When:GetText(), boat = b.Glyph:GetTexture():match("icon%-boat$") ~= nil, hot = b.Hot:IsShown() } })
	"#,
	);
	assert_eq!(
		out[0]["notice"],
		json!({ "shown": true, "title": "Polestar is hidden here", "line": "Click the minimap button or press Ctrl-Shift-P to show it. It comes back when you leave.",
			"wraps": true, "multi": true, "grown": true, "glyph": true, "accent": true, "hot": true }),
		"the emblem in the accent with its hot centre, not the logo tile (visual regression check)"
	);
	assert_eq!(out[0]["still"], true, "a fixed line, no countdown");
	assert_eq!(out[0]["gone"], true, "gone after its time, without the transport's linger");
	assert_eq!(out[0]["hidden"], true);
	assert_eq!(
		out[0]["transit"],
		json!({ "shown": true, "height": 56, "wraps": false, "when": "Arrives in 0:30", "boat": true, "hot": false }),
		"HideNotice leaves a countdown up, the boat without the emblem's hot centre"
	);
}

// ---------------------------------------------------------------------------
// Flight map (QoL harness)
// ---------------------------------------------------------------------------

fn qol_addon() -> Addon {
	Addon::files("Polestar", &["Core/Init.lua", "Core/Compat.lua", "Theme/Theme.xml", "QoL/QoL.xml"])
}

const TAXI: &str = r#"
local q = stub.qol
local QoL = Polestar.QoL
-- The flight master's own map: node IDs by slot, the hops to each slot, button anchors.
taxiIDs, taxiHops, types = {}, {}, {}
function GetTaxiMapID() return 1415 end
C_TaxiMap = { GetAllTaxiNodes = function()
	local out = {}
	for slot, id in ipairs(taxiIDs) do out[#out + 1] = { nodeID = id, slotIndex = slot, name = "node " .. id } end
	return out
end }
function TaxiNodeGetType(slot) return types[slot] or "REACHABLE" end
function GetNumRoutes(slot) return taxiHops[slot] and #taxiHops[slot] or 0 end
function TaxiGetNodeSlot(slot, hop, source) local h = taxiHops[slot][hop]; return source and h[1] or h[2] end
TaxiRouteMap = CreateFrame("Frame", "TaxiRouteMap", UIParent)
TAXIROUTE_LINEFACTOR = 32 / 30
drawn = {}
function DrawLine(tex, canvas, sx, sy, ex, ey) drawn[#drawn + 1] = { sx, sy, ex, ey } end
local function open(names)
	q.openTaxi(names)
end
local function anchor(slot, x, y)
	local b = _G["TaxiButton" .. slot]
	b:ClearAllPoints()
	b:SetPoint("CENTER", TaxiRouteMap, "BOTTOMLEFT", x, y)
end
"#;

fn run_qol(script: &str) -> Vec<Value> {
	emitted(&RunAddon { stubs: vec!["stub_qol.lua"], addons: vec![qol_addon()], login: true, script: format!("{TAXI}{script}"), ..Default::default() })
}

#[test]
fn flight_map_the_route_s_flight_is_found_by_node_id_its_hops_drawn_names_only_without_ids() {
	let out = run_qol(
		r#"
		local names = { "Stormwind, Elwynn", "Lakeshire, Redridge", "Sentinel Hill, Westfall" }
		taxiIDs = { 2, 5, 12 }
		-- Two same-named nodes would fool a name match; the ID cannot be fooled.
		q.nav.route = {
			{ kind = "walk", to = { name = "Stormwind" } },
			{ kind = "fly", from = { id = 2 }, to = { id = 12, name = "Somewhere Else" } },
			{ kind = "walk", to = {} },
		}
		q.nav.ci = 1
		for i = 1, 3 do if not _G["TaxiButton" .. i] then CreateFrame("Button", "TaxiButton" .. i, TaxiFrame) end end
		anchor(1, 100, 100); anchor(2, 200, 50); anchor(3, 50, 200)
		taxiHops[3] = { { 1, 2 }, { 2, 3 } }
		open(names)
		emit({ QoL.Flight.node, QoL.Flight.Drawn(), #drawn })
		emit(drawn[1])
		stub.fire("TAXIMAP_CLOSED")
		-- the flight is the current leg itself
		q.nav.ci = 2
		drawn = {}
		open(names)
		emit({ QoL.Flight.node, #drawn })
		stub.fire("TAXIMAP_CLOSED")
		-- the destination is the node you stand at, or unreachable: no mark, no name guess
		types[3] = "CURRENT"
		open(names)
		emit(QoL.Flight.node or "none")
		stub.fire("TAXIMAP_CLOSED")
		types[3] = nil
		-- a route without node IDs falls back to names
		q.nav.route = { { kind = "fly", to = { name = "Lakeshire, Redridge" } }, { kind = "walk", to = {} } }
		q.nav.ci = 1
		open(names)
		emit(QoL.Flight.node)
		emit(#q.calls)
	"#,
	);
	assert_eq!(out[0], json!([3, 3, 2]));
	assert_eq!(out[1], json!([100, 100, 200, 50]));
	assert_eq!(out[2], json!([3, 2]));
	assert_eq!(out[3], "none");
	assert_eq!(out[4], 2);
}

#[test]
fn flight_map_review_p3_12_the_chat_fallback_for_an_unmarkable_node_is_said_once_per_map_open_not_on_every_replan() {
	let out = run_qol(
		r#"
		local function said()
			local n = 0
			for _, m in ipairs(stub.messages) do if m:find("Route: fly to", 1, true) then n = n + 1 end end
			return n
		end
		-- Sentinel Hill has no button on screen, so the route can only be named in chat.
		local function openWithout(names, hidden)
			q.taxiNodes = names
			for i = 1, #names do
				local b = _G["TaxiButton" .. i] or CreateFrame("Button", "TaxiButton" .. i, TaxiFrame)
				if i == hidden then b:Hide() else b:Show() end
			end
			TaxiFrame:Show()
			stub.fire("TAXIMAP_OPENED", 1)
			stub.runTimers()
		end
		q.nav.route = { { kind = "fly", to = { name = "Sentinel Hill, Westfall" } }, { kind = "walk", to = {} } }
		q.nav.ci = 1
		openWithout({ "Stormwind, Elwynn", "Lakeshire, Redridge", "Sentinel Hill, Westfall" }, 3)
		emit({ QoL.Flight.node, said() })
		for _ = 1, 3 do Polestar.Fire("ROUTE_CHANGED", q.nav.route) end
		emit(said())
		stub.fire("TAXIMAP_CLOSED")
		TaxiFrame:Hide()
		openWithout({ "Stormwind, Elwynn", "Lakeshire, Redridge", "Sentinel Hill, Westfall" }, 3)
		emit(said())
	"#,
	);
	assert_eq!(out[0], json!([3, 1]));
	assert_eq!(out[1], 1);
	assert_eq!(out[2], 2);
}

// #4975: on a cast leg the travel button under the arrow's text casts it, for every kind of cast leg, by the rule the
// Hearthstone slot of the button set keeps too (Transit.Teleports: known, with the reagent or a talent that does
// away with it). Spell ids and reagents are TravelData.lua's teleports: Teleport: Moonglade 18960 (no reagent),
// Teleport: Stormwind 3561 (Rune of Teleportation 17031), Astral Recall 556 (no reagent).
const CASTS: &str = r#"
local known, usable = {}, {}
Polestar.Compat.IsSpellKnown = function(id) return known[id] == true end
Polestar.Compat.IsSpellUsable = function(id) return usable[id] == true end
local NAMES = { [18960] = "Teleport: Moonglade", [3561] = "Teleport: Stormwind", [556] = "Astral Recall" }
GetSpellInfo = function(id) return NAMES[id] end
local function tele(spell) return { kind = "teleport", spell = spell, label = "Cast " .. NAMES[spell], from = HEARTH.from, to = { c = 1, wx = 0, wy = 0 } } end
local function learn(id)
	known[id] = true
	stub.fire("SPELLS_CHANGED")
end
local function casts()
	local b = btn()
	if not (b and b:IsShown()) then return false end
	local ran = {}
	stub.mouseClick(b, ran)
	stub.RunScript(b, "OnLeave")
	return ran[1] or false
end
"#;

#[test]
fn travel_button_4975_a_druid_s_moonglade_a_shaman_s_astral_recall_and_the_hearthstone_cast_from_the_travel_button() {
	let out = run_nav(&format!(
		"{CASTS}{}",
		r#"
		-- Teleport: Moonglade, not known yet: no button; learnt mid-session, the same leg gets it.
		setRoute({ tele(18960), WALK })
		local before = state()
		learn(18960)
		emit({ before = before, moonglade = casts() })
		learn(556)
		setRoute({ tele(556), WALK })
		emit(casts())
		nav.items[6948] = 1
		setRoute({ HEARTH, WALK })
		emit(casts())
		nav.items[6948] = 0
		stub.fire("BAG_UPDATE_DELAYED")
		emit(state().shown)
	"#
	));
	assert_eq!(out[0]["before"], json!({ "exists": false }), "a teleport not known: no button");
	assert_eq!(out[0]["moonglade"], json!(["spell", "Teleport: Moonglade"]), "learnt mid-session: the button casts it");
	assert_eq!(out[1], json!(["spell", "Astral Recall"]));
	assert_eq!(out[2], json!(["item", "item:6948"]));
	assert_eq!(out[3], false, "the Hearthstone gone from the bags: no button");
}

#[test]
fn travel_button_4975_a_mage_s_city_teleport_casts_only_with_a_rune_or_a_talent_that_does_away_with_it() {
	let out = run_nav(&format!(
		"{CASTS}{}",
		r#"
		learn(3561)
		setRoute({ tele(3561), WALK })
		local none = state()
		nav.items[17031] = 1
		stub.fire("BAG_UPDATE_DELAYED")
		local rune = casts()
		nav.items[17031] = 0
		stub.fire("BAG_UPDATE_DELAYED")
		local spent = state().shown
		-- No rune, but the game says it can be cast (a mage's Reagent Economy, #3815).
		usable[3561] = true
		stub.fire("SPELLS_CHANGED")
		emit({ none = none, rune = rune, spent = spent, talent = casts() })
	"#
	));
	assert_eq!(out[0]["none"], json!({ "exists": false }), "a mage without runes gets no button that would fail");
	assert_eq!(out[0]["rune"], json!(["spell", "Teleport: Stormwind"]), "with a rune it casts");
	assert_eq!(out[0]["spent"], false, "the rune used up: gone");
	assert_eq!(out[0]["talent"], json!(["spell", "Teleport: Stormwind"]), "a talent in the rune's place: it casts");
}

// The bar's Hearthstone slot offering the same cast no longer takes the button away: both cast.
#[test]
fn travel_button_4975_the_button_bar_s_hearthstone_slot_holding_the_same_cast_leaves_the_travel_button_casting() {
	let out = run_nav(
		r#"
		nav.items[6948] = 1
		Polestar.QoL = Polestar.QoL or {}
		Polestar.QoL.Buttons = Polestar.QoL.Buttons or {}
		local slot = CreateFrame("Button", "PolestarHearthButton", UIParent)
		slot.itemID = 6948
		slot:Show()
		Polestar.QoL.Buttons.hearth = slot
		setRoute({ HEARTH, WALK })
		emit(state())
	"#,
	);
	assert_eq!(out[0], json!({ "exists": true, "shown": true, "type1": "item", "item": "item:6948", "spell": false }));
}

// The button stands just past the arrow's text whatever the dial shows (the arrow pointing at the leg's start too),
// and follows that text as it grows, out of combat; with the text over the dial it stands over the text.
#[test]
fn travel_button_stands_past_the_arrow_s_text_follows_it_as_it_grows_and_stands_over_it_with_the_text_above() {
	let out = run_nav(&format!(
		"{LAYOUT}{}",
		r#"
		arrow:Show()
		setRoute({ HEARTH, WALK })
		local A = N.arrow
		A.labelText:Show()
		A.labelText:SetText("Turn in the quest")
		P.Update()
		local one = { A.TextExtent(), pastText() }
		A.labelText:SetText("Turn in the quest\nand the one after it")
		A.etaText:SetText("1:35 total")
		A.etaText:Show()
		P.Update()
		local two = { A.TextExtent() > one[1], pastText() }
		Polestar.Set("nav.arrowTextPos", "above")
		A:OnSettings()
		arrow:Show()
		P:OnSettings()
		emit({ one = one[2], two = two, above = { state().shown, pastText() } })
	"#
	));
	let out = &out[0];
	assert_eq!(out["one"], json!([0, 8]), "8 units under the text");
	assert_eq!(out["two"], json!([true, [0, 8]]), "the text grew: still 8 units under it");
	assert_eq!(out["above"], json!([true, [0, 8]]), "the text over the dial: 8 units over it");
}

// What the button says: "Hearth" for the Hearthstone, a teleport's own name, "Use <item>" for another item; its key
// after the words, a gamepad's button as its chip while the gamepad is in use.
const FACE: &str = r#"
local function face()
	local b = btn()
	return { label = b.Label:GetText() or false, live = b.psLive and true or false,
		key = b.Key:IsShown() and b.Key:GetText() or false, chip = b.psChip ~= nil and b.psChip:IsShown() or false }
end
"#;

#[test]
fn travel_button_says_hearth_a_teleport_s_name_or_use_the_item_with_its_key_or_gamepad_button() {
	let out = run_nav(&format!(
		"{CASTS}{FACE}{}",
		r#"
		GetBindingKey = function(action) if action == "CLICK PolestarTravelButton:LeftButton" then return "H" end end
		local pad = false
		local chipKeys
		Polestar.Gamepad = {
			IsActive = function() return pad end,
			BindingKey = function() return pad and "PAD1" or nil end,
			IsPadKey = function(k) return k == "PAD1" end,
			Glyph = function(parent)
				local f = CreateFrame("Frame", nil, parent)
				f.SetKeys = function(self, keys) chipKeys = keys[1]; return 20 end
				return f
			end,
		}
		nav.items[6948] = 1
		setRoute({ HEARTH, WALK })
		local hearth = face()
		learn(18960)
		usable[18960] = true
		setRoute({ tele(18960), WALK })
		local moonglade = face()
		Polestar.Compat.GetItemName = function(id) if id == 17690 then return "Frostwolf Insignia Rank 1" end end
		nav.items[17690] = 1
		setRoute({ { kind = "teleport", item = 17690, label = "Use the Frostwolf insignia", to = { c = 0, wx = 0, wy = 0 } }, WALK })
		local item = face()
		pad = true
		Polestar.Fire("GAMEPAD_CHANGED", true)
		emit({ hearth = hearth, moonglade = moonglade, item = item, pad = face(), chipKeys = chipKeys or false })
	"#
	));
	let out = &out[0];
	assert_eq!(out["hearth"], json!({ "label": "Hearth", "live": true, "key": "H", "chip": false }));
	assert_eq!(out["moonglade"]["label"], "Teleport: Moonglade");
	assert_eq!(out["item"]["label"], "Use Frostwolf Insignia Rank 1");
	assert_eq!(out["pad"], json!({ "label": "Use Frostwolf Insignia Rank 1", "live": true, "key": false, "chip": true }));
	assert_eq!(out["chipKeys"], "PAD1");
}

// Halo's buttons are a faint wash over its dark windows; the travel button stands on the game world (desert ground
// too), so in Halo it gets the look's solid menu ground, and a Halo button in a window keeps its wash.
#[test]
fn travel_button_in_halo_stands_on_a_solid_ground_a_window_s_button_keeps_halo_s_wash() {
	let out = run_nav(
		r#"
		Polestar.Set("ui.skin", "halo")
		nav.items[6948] = 1
		setRoute({ HEARTH, WALK })
		local inWindow = CreateFrame("Button", nil, UIParent)
		Polestar.Theme.Skin(inWindow, "button")
		local function ground(f) local _, _, _, a = f.psSkin.bg:GetVertexColor(); return a end
		emit({ travel = ground(btn()), window = ground(inWindow) })
	"#,
	);
	assert_eq!(out[0]["travel"], 1.0, "{:?}", out[0]);
	assert!(out[0]["window"].as_f64().unwrap() < 0.2, "{:?}", out[0]);
}

// While the leg waits on its cooldown the button greys and counts down; the arrow's caption keeps the leg's words, and
// its dial wears the house's glyph (never the game's icon), greyed. Ready: "Hearth" again, in the arrow's colour.
#[test]
fn travel_button_greys_and_counts_down_on_a_cooldown_while_the_arrow_keeps_the_leg_s_words_and_our_glyph() {
	let out = run_nav(&format!(
		"{FACE}{}",
		r#"
		local T = N.travel
		local wait = 252
		T.LegWait = function(leg) return leg and leg.kind == "hearth" and wait or nil end
		T.WaitText = function(leg) if leg and leg.kind == "hearth" and wait > 0 then return "Hearthstone ready in " .. T.Clock(wait) end end
		T.CurrentLeg = function() return route.legs and route.legs[route.ci] end
		T.CurrentLabel = function() return "Hearth to Goldshire" end
		T.LegIcon = function() return 134414 end -- the game's Hearthstone icon: never on the dial
		N.Sample = function() return "instruction" end
		nav.items[6948] = 1
		N.SetTarget(1429, 50, 50, "Turn in a quest")
		setRoute({ HEARTH, WALK })
		local A = N.arrow
		A:Refresh()
		local function dialState()
			local r = A.legIcon:GetVertexColor()
			return { tex = tostring(A.legIcon:GetTexture()), caption = A.distText:GetText() or false, grey = r == (Polestar.Nav.RGB("textDim")) }
		end
		local cooling = { face(), dialState() }
		wait = 0
		Polestar.Fire("ROUTE_WAIT", false)
		A:Refresh()
		emit({ cooling = cooling, ready = { face(), dialState() } })
	"#
	));
	let out = &out[0];
	let cooling = &out["cooling"];
	assert_eq!(cooling[0]["label"], "Hearthstone ready in 4:12", "{cooling}");
	assert_eq!(cooling[0]["live"], false, "greyed while it waits: {cooling}");
	assert!(cooling[1]["tex"].as_str().unwrap().ends_with("travel-hearth"), "the house glyph, not the game's icon: {cooling}");
	assert_eq!(cooling[1]["caption"], "Hearth to Goldshire", "the caption keeps the leg's words: {cooling}");
	assert_eq!(cooling[1]["grey"], true, "the glyph greyed: {cooling}");
	let ready = &out["ready"];
	assert_eq!(ready[0]["label"], "Hearth", "{ready}");
	assert_eq!(ready[0]["live"], true, "{ready}");
	assert_eq!(ready[1]["grey"], false, "{ready}");
}

// In a fight the secure button can't be hidden, moved or given another cast: it stays, greyed while the game won't take
// its cast (the Hearthstone in a fight) and while the route asks for another one, and the change lands as the fight
// ends.
#[test]
fn travel_button_in_a_fight_stays_as_it_was_greyed_while_it_cant_act_and_changes_once_the_fight_ends() {
	let out = run_nav(&format!(
		"{CASTS}{FACE}{}",
		r#"
		local fighting = false
		IsUsableItem = function(id) return not (id == 6948 and fighting) end
		nav.items[6948] = 1
		learn(18960)
		usable[18960] = true
		setRoute({ HEARTH, WALK })
		local before = { state(), face() }
		fighting = true
		combat(true)
		local hearthInFight = { state(), face() }
		setRoute({ tele(18960), WALK })
		local changed = { state(), face() }
		fighting = false
		combat(false)
		emit({ before = before, fight = hearthInFight, changed = changed, after = { state(), face() } })
	"#
	));
	let out = &out[0];
	let hearth = json!({ "exists": true, "shown": true, "type1": "item", "item": "item:6948", "spell": false });
	assert_eq!(out["before"][0], hearth);
	assert_eq!(out["before"][1]["live"], true);
	assert_eq!(out["fight"][0], hearth, "in the fight it stays");
	assert_eq!(out["fight"][1]["live"], false, "greyed: the game won't hearth in a fight");
	assert_eq!(out["changed"][0], hearth, "the route moved on in the fight: the cast can't change yet");
	assert_eq!(out["changed"][1]["live"], false, "greyed while it holds the old cast");
	assert_eq!(out["after"][0], json!({ "exists": true, "shown": true, "type1": "spell", "item": false, "spell": "Teleport: Moonglade" }));
	assert_eq!(out["after"][1], json!({ "label": "Teleport: Moonglade", "live": true, "key": false, "chip": false }));
}

// A cast leg that comes up in combat: the dial shows its glyph at once, the button waits for the fight's end (its size,
// spot and frame level are protected too).
#[test]
fn travel_button_4975_a_cast_leg_that_comes_up_in_combat_gets_its_button_once_the_fight_ends() {
	let out = run_nav(&format!(
		"{CASTS}{}",
		r#"
		learn(18960)
		combat(true)
		setRoute({ tele(18960), WALK })
		emit({ state(), P.Pending() })
		combat(false)
		emit({ casts(), P.Pending() })
	"#
	));
	assert_eq!(out[0], json!([{ "exists": false }, true]), "nothing protected is touched in combat");
	assert_eq!(out[1], json!([["spell", "Teleport: Moonglade"], false]), "after it: the button casts");
}
