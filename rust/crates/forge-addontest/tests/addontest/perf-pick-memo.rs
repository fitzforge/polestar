//! A goal's candidates (the trainers, vendors, anvils a step may use) are ranked by the travel time from where the
//! player stands, a full travel plan for each of the first Own.PLANNED (Core/Engine.lua pickFor): a profession guide's
//! step change planned eight of them again each time, 20-30 ms of the step's frame (0.4.4 probes: 40-50 ms in the
//! game). Those estimates are now kept by the player's coarse position (Nav/Travel.lua Nav.EstimateTravelCoarse),
//! so the next step that ranks the same places plans none again. Over every profession guide on its own side's
//! capital (a Horde Orc in Orgrimmar, an Alliance Human in Stormwind):
//!
//!   - every step's picks are the ones the plain per-candidate estimates give;
//!   - ranking the same candidates again a minute later from the same spot (another step, the exact estimates long
//!     expired) plans nothing; the plain estimates plan them all again.

use forge_addontest::run::{addons_dir, dir_files, lua_string};
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::Value;

fn pack(name: &str) -> String {
	let dir = addons_dir().join(name);
	if !dir.exists() {
		return String::new();
	}
	let files = dir_files(&dir).unwrap_or_else(|e| panic!("{e}"));
	let list: Vec<String> = files.iter().map(|f| lua_string(&f.to_string_lossy())).collect();
	format!("stub.packs[{}] = {{ {} }}\n", lua_string(name), list.join(", "))
}

const SCRIPT: &str = r#"
local E, N, G = Polestar.Engine, Polestar.Nav, Polestar.Guides
stub.advance(1)
if PolestarWelcome and PolestarWelcome:IsShown() then PolestarWelcome:Hide() end
local plans = 0
local plan = N.PlanRoute
N.PlanRoute = function(...) plans = plans + 1; return plan(...) end
local coarse = N.EstimateTravelCoarse
local guides = {}
for _, h in ipairs(G.List()) do
	if h.id:find("^forever/professions/") then guides[#guides + 1] = h.id end
end
table.sort(guides)
local out = { guides = #guides, goals = 0, differ = {} }
-- Every candidate goal's pick on every step of the guide: { "step:goal" = npc or map:x:y }.
local function picks()
	local r, n = {}, 0
	local g = E.GetGuide()
	for s = 1, #g.steps do
		local v = E.GetStepView(s)
		for gi, goal in ipairs(v and v.goals or {}) do
			local src = g.steps[s].goals[gi]
			if src and src.candidates then
				n = n + 1
				r[s .. ":" .. gi] = tostring(goal.npc or goal.object) .. "@" .. tostring(goal.map) .. ":" .. tostring(goal.x) .. ":" .. tostring(goal.y)
			end
		end
	end
	return r, n
end
-- A zone change ranks every pick again (a subzone change where the last one was made does not: #5019).
local function repick() stub.fire("ZONE_CHANGED_NEW_AREA"); stub.advance(0.3) end
local sample
for _, id in ipairs(guides) do
	E.SetGuide(id)
	stub.advance(1)
	N.EstimateTravelCoarse = nil
	repick()
	local plainPicks, n = picks()
	N.EstimateTravelCoarse = coarse
	repick()
	local coarsePicks = picks()
	out.goals = out.goals + n
	for k, v in pairs(plainPicks) do
		if coarsePicks[k] ~= v then out.differ[#out.differ + 1] = id .. " " .. k .. ": " .. v .. " / " .. tostring(coarsePicks[k]) end
	end
	-- A step whose ranking plans (the plain estimates, their 5 s cache expired), for the second ranking below.
	if not sample then
		local g = E.GetGuide()
		for s = 1, #g.steps do
			local has = false
			for _, goal in ipairs(g.steps[s].goals) do
				if goal.candidates and #goal.candidates >= 2 then has = true end
			end
			if not sample and has and E.Applies(s) then
				N.EstimateTravelCoarse = nil
				stub.advance(6)
				repick()
				plans = 0
				E.GetStepView(s)
				if plans >= 2 then sample = { id = id, step = s } end
				N.EstimateTravelCoarse = coarse
			end
		end
	end
end
-- The same candidates a minute later from the same spot: nothing planned with the coarse estimates; the plain
-- estimates (their 5 s cache long expired) plan them again.
if sample then
	E.SetGuide(sample.id)
	stub.advance(1)
	E.GetStepView(sample.step)
	stub.advance(30)
	repick()
	plans = 0
	E.GetStepView(sample.step)
	out.again = plans
	N.EstimateTravelCoarse = nil
	stub.advance(30)
	repick()
	plans = 0
	E.GetStepView(sample.step)
	out.plain = plans
	N.EstimateTravelCoarse = coarse
	out.sample = sample.id .. " " .. sample.step
end
emit(out)
"#;

fn run(faction: &str, race: &str, map: &str, x: f64, y: f64) -> Value {
	let world = format!(
		"local w = stub.world\nw.faction, w.race, w.raceName = {f}, {r}, {r}\nw.level = 30\n{map}\nw.moveTo({id}, {x}, {y})\n",
		f = lua_string(faction),
		r = lua_string(race),
		map = map,
		id = if faction == "Horde" { 1454 } else { 1453 },
	);
	let part = if faction == "Horde" { "Polestar_Guides_Horde" } else { "Polestar_Guides_Alliance" };
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_packs.lua"],
		before: format!("{}{world}", pack(part)),
		addons: vec![Addon::name("Polestar"), Addon::name("Polestar_Guides")],
		login: true,
		script: SCRIPT.into(),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn candidate_picks_are_unchanged_and_the_same_places_are_not_planned_again_from_the_same_spot() {
	for (faction, race, map, x, y) in [
		("Horde", "Orc", r#"w.addMap(1454, { name = "Orgrimmar", c = 1, left = -3680.601, right = -5083.206, top = 2273.877, bottom = 1338.461 })"#, 54.5, 63.5),
		("Alliance", "Human", r#"w.addMap(1453, { name = "Stormwind City", c = 0, left = 1380.971, right = 36.701, top = -8278.851, bottom = -9175.205 })"#, 60.0, 70.0),
	] {
		let out = run(faction, race, map, x, y);
		assert!(out["guides"].as_i64().unwrap_or(0) >= 10, "{faction}: the profession guides are loaded: {out}");
		assert!(out["goals"].as_i64().unwrap_or(0) >= 50, "{faction}: candidate goals were ranked: {out}");
		// An empty Lua table comes out as {}.
		let differ = &out["differ"];
		let none = differ.as_array().is_some_and(|a| a.is_empty()) || differ.as_object().is_some_and(|o| o.is_empty());
		assert!(none, "{faction}: every pick as the plain estimates give it: {out}");
		assert_eq!(out["again"], 0, "{faction}: the same places from the same spot a minute later: nothing planned: {out}");
		assert!(out["plain"].as_i64().unwrap_or(0) >= 2, "{faction}: the plain estimates plan them again: {out}");
	}
}
