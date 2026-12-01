//! The arrival chime at a trainer (addon/Polestar/Nav/Nav.lua, playArrival and `chimed`): one chime for arriving at
//! a point, however many of the guide's goals are done there, until the player leaves it. Jaesais' report (#4689):
//! at the Darnassus leatherworking trainer, the Expert step's "Learn" goals all at the one NPC, the chime played
//! again for every recipe learned, standing right on the NPC. Real addon (Core, Nav), stub world.
//!
//! The map here is about 3477 yd across: a map percent is about 35 yd on x.

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 1415, left = 1535.4166, right = -1941.6666, top = 1300.0, bottom = -1060.4166 })
w.moveTo(1429, 50.1, 50)
"#;

// One step, as 0.4.3.1's leatherworking guide wrote the Expert visit: its recipes learned from one trainer, each a
// goal at the trainer's point and height; then a later step at the same trainer.
const ONE_STEP: &str = r#"
Polestar.RegisterGuide({
	id = "test/trainer", pack = "test", title = "Trainer", category = "Professions", minLevel = 1, maxLevel = 60,
	steps = {
		{ title = "Recipes", goals = {
			{ t = "learn", spell = 9001, spellName = "Recipe A", npc = 501, npcName = "Trainer", map = 1429, x = 50, y = 50, z = 10 },
			{ t = "learn", spell = 9002, spellName = "Recipe B", npc = 501, npcName = "Trainer", map = 1429, x = 50, y = 50, z = 10 },
			{ t = "learn", spell = 9003, spellName = "Recipe C", npc = 501, npcName = "Trainer", map = 1429, x = 50, y = 50, z = 10 },
		} },
		{ title = "Recipe D", goals = {
			{ t = "learn", spell = 9004, spellName = "Recipe D", npc = 501, npcName = "Trainer", map = 1429, x = 50, y = 50, z = 10 },
		} },
		{ title = "Later", goals = { { t = "level", level = 99 } } },
	},
})
"#;

fn run(script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![Addon::name("Polestar")],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1, guide = "test/trainer" }"#.into())],
		script: format!(
			r#"{TEST_PACK}
{TEST_SOURCE}
{ONE_STEP}
E, Nav = Polestar.Engine, Polestar.Nav
SOUNDKIT.MAP_PING = 424242 -- the arrival chime, told apart from the stub's other sounds
function chimes()
	local n = 0
	for _, s in ipairs(stub.sounds) do if s == 424242 then n = n + 1 end end
	return n
end
arrivals = 0
Polestar.On("NAV_ARRIVED", function() arrivals = arrivals + 1 end)
function flush() stub.advance(1.1) end
function goal() local wp = E.GetWaypoint(); return wp and (wp.stepIndex .. ":" .. wp.goalIndex) or "none" end
stub.login(); stub.fire("QUEST_LOG_UPDATE"); flush()
{script}"#
		),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn standing_at_the_trainer_learning_each_recipe_chimes_once_and_again_only_after_walking_away_4689() {
	let out = run(r#"
		local r = { { goal(), chimes(), (Nav.Sample()) } }
		stub.world.learnSpell(9001); flush()
		r[#r + 1] = { goal(), chimes(), (Nav.Sample()) }
		stub.world.learnSpell(9002); flush()
		r[#r + 1] = { goal(), chimes(), (Nav.Sample()) }
		stub.world.learnSpell(9003); flush()       -- the next step, at the same trainer
		r[#r + 1] = { goal(), chimes(), (Nav.Sample()) }
		flush(); flush()                           -- still standing there
		r[#r + 1] = { goal(), chimes() }
		stub.world.moveTo(1429, 51.2, 50); flush() -- about 38 yd off
		stub.world.moveTo(1429, 50.1, 50); flush() -- and back
		r[#r + 1] = { goal(), chimes(), (Nav.Sample()) }
		r[#r + 1] = arrivals
		emit(r)"#);
	assert_eq!(
		out,
		json!([
			["1:1", 1, "arrived"],
			["1:2", 1, "arrived"],
			["1:3", 1, "arrived"],
			["2:1", 1, "arrived"],
			["2:1", 1],
			["2:1", 2, "arrived"],
			// The arrival itself is each target's as before (the login's second look at the first goal, each goal, the
			// return; a trip there ends on it): only the sound is once.
			6
		]),
		"one chime at the trainer whatever is learned there, a second after leaving and coming back: {out}"
	);
}

// Another way a chime could come back while standing still (not the report's: Faldron's height and the floor under
// the player there were within a yard): near a point with a height, the walking maps' floor under the player taken a
// floor apart from it (Nav.FloorHint) ends the arrival, and the next look arrives again at the same point.
#[test]
fn a_floor_reading_flickering_under_a_player_at_the_trainer_does_not_chime_again_4689() {
	let out = run(r#"
		local W = Nav.walk
		local z, floor = 10, W.Floor
		W.Floor = function(c, x, y) return z end
		flush()
		local r = { chimes() }
		for _ = 1, 3 do
			z = 30; flush()                       -- a floor above it, for a moment
			r[#r + 1] = { (Nav.Sample()), Nav.FloorHint() or false }
			z = 10; flush()
			r[#r + 1] = { (Nav.Sample()), chimes() }
		end
		W.Floor = floor
		emit(r)"#);
	assert_eq!(
		out,
		json!([1, ["travel", "down"], ["arrived", 1], ["travel", "down"], ["arrived", 1], ["travel", "down"], ["arrived", 1]]),
		"the floor reading flickering at the trainer: one chime: {out}"
	);
}
