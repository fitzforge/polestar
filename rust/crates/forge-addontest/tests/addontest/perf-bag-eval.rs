//! A bag change weighs the guide again only when it changes something the guide reads (Core/Compat.lua
//! Compat.ItemsChanged, Core/Engine.lua Own.bagsChanged). Every BAG_UPDATE_DELAYED used to run a whole evaluation
//! of the active tab (and queue every tab behind it) and rebuild the "While you're here" lines: looting, selling or
//! moving an item no step asks about cost a Tailoring and Enchanting player about 6 ms of the harness's time each
//! time, and the probes saw 22-30 ms evaluations in the game for every bag change at the Auction House or the bank.
//! Now every item count and worn state Polestar has read is kept as read, and a bag change that leaves all of them as
//! they were leaves the guide's answers as they were too: no evaluation.
//!
//!   - Parity: through a leveling guide, a guide with a dungeon's steps, a profession guide and a paired one (a
//!     Horde Orc, each at its level), at each live step, after an unrelated item is looted (no evaluation) and after
//!     one the live step counts is (an evaluation), the step, the live step, the progress count, the kept items, the
//!     waypoint and the step's view read exactly as a full evaluation asked for then gives them.
//!   - Budget: ten unrelated bag changes on a mid-guide Tailoring and Enchanting step run no evaluation and no
//!     progress count, and the Engine's share of them stays under BAG_MS each (before: ten evaluations, about 6 ms
//!     each here). Measured with the collector running, the milliseconds scaled as perf-guide-switch.rs scales its
//!     budgets.

use forge_addontest::run::{addons_dir, dir_files, lua_string};
use forge_addontest::{assert_timing, emitted, Addon, RunAddon};
use serde_json::Value;

const BAG_MS: f64 = 1.0;
const REF_BASELINE: f64 = 6.95;

fn pack(name: &str) -> String {
	let dir = addons_dir().join(name);
	let files = dir_files(&dir).unwrap_or_else(|e| panic!("{e}"));
	let list: Vec<String> = files.iter().map(|f| lua_string(&f.to_string_lossy())).collect();
	format!("stub.packs[{}] = {{ {} }}\n", lua_string(name), list.join(", "))
}

fn run(script: &str) -> Value {
	let world = "local w = stub.world\nw.faction, w.race, w.raceName = \"Horde\", \"Orc\", \"Orc\"\nw.level = 30\n";
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_packs.lua", "profile.lua"],
		before: format!("{}{world}", pack("Polestar_Guides_Horde")),
		addons: vec![Addon::name("Polestar"), Addon::name("Polestar_Guides")],
		login: true,
		script: format!("{SETUP}\n{script}"),
		..Default::default()
	})
	.remove(0)
}

// Skills for the profession guides, some Silk Cloth, and what the tests read: the guide's answers as one text.
const SETUP: &str = r#"
E, w = Polestar.Engine, stub.world
w.learnSkill(197, "Tailoring", 105, 150)
w.learnSkill(333, "Enchanting", 90, 150)
w.learnSkill(186, "Mining", 80, 150)
w.learnSkill(164, "Blacksmithing", 75, 150)
w.addItem(4306, 40)
stub.advance(1)
if PolestarWelcome and PolestarWelcome:IsShown() then PolestarWelcome:Hide() end
UNRELATED = 190001 -- no guide reads it
local function ser(v, depth, seen)
	local t = type(v)
	if t == "number" then return string.format("%.17g", v) end
	if t == "string" then return string.format("%q", v) end
	if t ~= "table" then return t == "boolean" and tostring(v) or t end
	if seen[v] or depth > 4 then return "<t>" end
	seen[v] = true
	local keys = {}
	for k in pairs(v) do keys[#keys + 1] = k end
	table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
	local parts = {}
	for _, k in ipairs(keys) do
		local x = v[k]
		if type(x) ~= "function" and type(x) ~= "userdata" then parts[#parts + 1] = tostring(k) .. "=" .. ser(x, depth + 1, seen) end
	end
	seen[v] = nil
	return "{" .. table.concat(parts, ",") .. "}"
end
function answers()
	local s = E.GetStepIndex()
	local done, total = E.GetProgress()
	return table.concat({
		"step=" .. tostring(s), "live=" .. tostring(E.GetLiveStep()), "progress=" .. tostring(done) .. "/" .. tostring(total),
		"kept=" .. ser(E.KeptItems(), 1, {}), "waypoint=" .. ser(E.GetWaypoint(), 3, {}),
		"view=" .. ser(s and E.GetStepView(s) or false, 1, {}),
	}, "\n")
end
evaluations = E.KindAccess.generation
"#;

const PARITY: &str = r#"
-- An item one of the live step's goals counts, or nil.
local function counted()
	local g, s = E.GetGuide(), E.GetLiveStep()
	for _, goal in ipairs(s and g.steps[s].goals or {}) do
		if type(goal.item) == "number" then return goal.item end
	end
end
-- The answers after `change`, and after a full evaluation asked for then.
local function compare(change)
	change()
	stub.advance(0.6)
	local a = answers()
	E.RequestUpdate()
	stub.advance(0.6)
	return a, answers()
end
local out = { guides = {}, differ = {}, quiet = 0, steps = 0, counted = 0 }
for _, spec in ipairs({
	{ "forever/horde/orc/01-durotar", 1 }, { "forever/horde/02-the-barrens", 12 },
	{ "forever/professions/tailoring-enchanting", 30 }, { "forever/professions/mining-blacksmithing", 30 },
}) do
	local id = spec[1]
	w.setLevel(spec[2])
	E.SetGuide(id)
	stub.advance(2)
	local n = 0
	while E.GetLiveStep() and n < 400 do
		n = n + 1
		local live, g0 = E.GetLiveStep(), evaluations()
		local a, b = compare(function() w.addItem(UNRELATED, 1) end)
		-- The unrelated item's evaluation: none (only the one asked for after it).
		if evaluations() == g0 + 1 then out.quiet = out.quiet + 1 end
		if a ~= b then out.differ[#out.differ + 1] = id .. " step " .. live .. ", an unrelated item:\n" .. a .. "\n--- a full evaluation:\n" .. b end
		local item = counted()
		if item then
			out.counted = out.counted + 1
			a, b = compare(function() w.addItem(item, 1) end)
			if a ~= b then out.differ[#out.differ + 1] = id .. " step " .. live .. ", item " .. item .. ":\n" .. a .. "\n--- a full evaluation:\n" .. b end
		end
		out.steps = out.steps + 1
		E.Skip()
		stub.advance(0.6)
	end
	out.guides[#out.guides + 1] = id .. ": " .. n .. " steps"
end
emit(out)
"#;

#[test]
fn a_bag_change_reads_as_a_full_evaluation_gives_it() {
	let out = run(PARITY);
	let differ = &out["differ"];
	let none = differ.as_array().is_some_and(|a| a.is_empty()) || differ.as_object().is_some_and(|o| o.is_empty());
	assert!(none, "every answer as a full evaluation gives it: {}", serde_json::to_string_pretty(differ).unwrap());
	let steps = out["steps"].as_i64().unwrap_or(0);
	assert!(steps >= 300, "the guides were played through: {out}");
	assert!(out["counted"].as_i64().unwrap_or(0) >= 150, "live steps counted an item looted: {out}");
	assert_eq!(out["quiet"].as_i64(), Some(steps), "no evaluation for an item no guide reads: {out}");
}

const BUDGET: &str = r#"
local P = stub.profile
-- The reference handler (perf-guide-switch.rs's, its REF_BASELINE): a busier machine scales the budget.
local refFrame = CreateFrame("Frame")
refFrame:RegisterEvent("POLESTAR_TEST_REFERENCE")
local refText = { "Kobold Vermin slain: 3/10", "Gold Dust: 1/5", "Tough Wolf Meat: 4/8", "Plainstrider Beak: 0/7",
	"Bring the meat to Grull Hawkwind", "Speak with Thrall in Orgrimmar", "Zhevra Hooves: 2/4", "Explore the Crossroads" }
refFrame:SetScript("OnEvent", function(_, _, i)
	local rows = {}
	for k = 1, #refText do
		local text = refText[k]
		local name, have, need = text:match("^(.-): (%d+)/(%d+)$")
		rows[k] = { name = name or text, done = have ~= nil and tonumber(have) >= tonumber(need), key = (text:lower():gsub("%W", "")) }
	end
	table.sort(rows, function(a, b) return a.key < b.key end)
	local dx, dy = i % 100 - 50, i % 37 - 18
	return string.format("%s (%s) %.1f yd", rows[1].name, rows[1].done and "done" or "open", math.sqrt(dx * dx + dy * dy))
end)
E.SetGuide("forever/professions/tailoring-enchanting")
stub.advance(3)
local out = { step = E.GetStepIndex() }
out.done, out.total = E.GetProgress()
local counts = 0
local soon = E.ProgressSoon
E.ProgressSoon = function(...)
	local t = soon(...)
	if t == nil then counts = counts + 1 end
	return t
end
P.start()
collectgarbage("collect")
local t = P.total()
for i = 1, 5000 do stub.fire("POLESTAR_TEST_REFERENCE", i) end
out.reference = (P.total() - t) / 10
P.reset()
local g0 = evaluations()
for _ = 1, 10 do
	w.addItem(UNRELATED, 1)
	stub.advance(0.6)
end
out.evaluations = evaluations() - g0
out.counts = counts
local engine = 0
for _, h in ipairs(P.report(200).handlers) do
	if h.key:find("Core/Engine.lua", 1, true) then engine = engine + h.excl end
end
out.engine = engine / 10
out.done2, out.total2 = E.GetProgress()
emit(out)
"#;

#[test]
fn unrelated_bag_changes_on_a_profession_step_run_no_evaluation() {
	let out = run(BUDGET);
	let num = |v: &Value| v.as_f64().unwrap_or(f64::NAN);
	assert!(num(&out["step"]) >= 20.0, "a step past the guide's start: {out}");
	assert_eq!(out["evaluations"], 0, "ten unrelated bag changes, no evaluation: {out}");
	assert_eq!(out["counts"], 0, "no progress count started again: {out}");
	assert_eq!((&out["done"], &out["total"]), (&out["done2"], &out["total2"]), "the progress as it was: {out}");
	let scale = (num(&out["reference"]) / REF_BASELINE).max(1.0);
	assert_timing!(num(&out["engine"]) < BAG_MS * scale, "the Engine's share of a bag change over {BAG_MS} ms: {out}; scale {scale:.3}");
}
