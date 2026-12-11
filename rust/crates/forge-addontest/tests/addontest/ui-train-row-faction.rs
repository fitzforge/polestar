//! #5944: a profession guide's train step with one trainer per faction (`train ... only Alliance`, `train ... only
//! Horde`) and the level it needs. The guide window folds the step into one row in the step's words (the train
//! row); that row stood for the step's last train goal, the other faction's trainer, which does not apply: an
//! Alliance Gnome in Stormwind read "Undercity" under it, and a click on it pointed the arrow at Undercity as a
//! point of the player's own. The row is the character's own trainer. Real addon (Core, Nav, UI), stub world; the
//! step's goals as guides/forever/professions/tailoring.guide writes them.

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const MAPS: &str = r#"
local w = stub.world
w.addMap(1458, { name = "Undercity", c = 0, left = 1000, right = 0, top = 2000, bottom = 1000 })
w.addMap(1453, { name = "Stormwind City", c = 0, left = 1000, right = 0, top = 0, bottom = -1000 })
"#;

const GUIDE: &str = r#"
Polestar.RegisterGuide({ id = "test/tailoring", pack = "test", title = "Tailoring", category = "Professions", minLevel = 5, maxLevel = 60, steps = {
	{ title = "Train Expert Tailoring", goals = {
		{ t = "level", level = 20 },
		{ t = "train", npc = 1346, npcName = "Georgio Bolero", skill = "Tailoring", skillLine = 197, rank = 3, rankMax = 225, map = 1453, x = 53.15, y = 81.47, z = 91, only = { factions = { "Alliance" } } },
		{ t = "train", npc = 4576, npcName = "Josef Gregorian", skill = "Tailoring", skillLine = 197, rank = 3, rankMax = 225, map = 1458, x = 70.53, y = 30.39, z = -62.1, only = { factions = { "Horde" } } },
	} },
	{ title = "Later", goals = { { t = "level", level = 60 } } },
} })
"#;

// The window's shown rows, then a click on the first: where the arrow goes and whether it is a point of the
// player's own (Nav.IsOverride).
const SCRIPT: &str = r#"
local GF, Nav = Polestar.UI.GuideFrame, Polestar.Nav
local function plain(s) return ((s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
local rows = {}
for _, r in ipairs(GF.rows) do
	if r:IsShown() and r.psGoal then rows[#rows + 1] = r end
end
local r = rows[1]
local out = { rows = #rows, text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false, goal = r.psGoal.index }
r:GetScript("OnClick")(r, "LeftButton"); stub.advance(1.1)
local t = Nav.GetTarget()
out.arrow = t and { t.map, t.x, t.y } or false
out.own = Nav.IsOverride() or false
emit(out)
"#;

fn run(who: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{MAPS}\n{who}"),
		addons: vec![Addon::name("Polestar")],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1, guide = "test/tailoring" }"#.into())],
		script: [TEST_PACK, TEST_SOURCE, GUIDE, "stub.login()", r#"stub.fire("QUEST_LOG_UPDATE"); stub.advance(1.1)"#, SCRIPT].join("\n"),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn an_alliance_characters_train_row_is_the_stormwind_trainer_never_the_horde_ones_in_undercity_5944() {
	let out = run(r#"
		local w = stub.world
		w.race, w.raceName, w.class, w.className, w.faction, w.level = "Gnome", "Gnome", "MAGE", "Mage", "Alliance", 16
		w.moveTo(1453, 52.25, 83.57)"#);
	assert_eq!(out["rows"], 1, "the step is one row");
	assert_eq!(out["text"], "Train Expert Tailoring");
	assert_eq!(out["sub"], "Stormwind City · needs level 20");
	assert_eq!(out["goal"], 2, "the row is the Alliance trainer's goal, not the Horde one's that does not apply");
	assert_eq!(out["arrow"], json!([1453, 53.15, 81.47]), "a click leads to the trainer in Stormwind");
	assert_eq!(out["own"], false, "through the guide's own goal, not a point picked by hand");
}

#[test]
fn a_horde_characters_train_row_is_the_undercity_trainer_5944() {
	let out = run(r#"
		local w = stub.world
		w.race, w.raceName, w.class, w.className, w.faction, w.level = "Scourge", "Undead", "MAGE", "Mage", "Horde", 16
		w.moveTo(1458, 70, 31)"#);
	assert_eq!(out["rows"], 1);
	assert_eq!(out["goal"], 3);
	assert_eq!(out["sub"], "Undercity · needs level 20");
	assert_eq!(out["arrow"], json!([1458, 70.53, 30.39]));
	assert_eq!(out["own"], false);
}
