//! The way back from death on the real addon (Core, Nav, QoL together, stub world): as a ghost the arrow stays on
//! the corpse whatever the guide does (a step change, the next goal, a goal reached) and whatever else points it
//! (a goal clicked in the guide window, /way), until the character is alive again; then the guide's target shows
//! (#1382: "the guide step overwrote my 'Run to corpse' step").

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 1415, left = 1535.4166, right = -1941.6666, top = 1300.0, bottom = -1060.4166 })
w.moveTo(1429, 40, 60)
dead, ghost, corpseAt = false, false, nil
function UnitIsDeadOrGhost(unit) return unit == "player" and (dead or ghost) end
function UnitIsGhost(unit) return unit == "player" and ghost end
function UnitIsDead(unit) return unit == "player" and dead end
C_DeathInfo = { GetCorpseMapPosition = function(map)
	if not corpseAt or map ~= 1429 then return nil end
	return { x = corpseAt[1] / 100, y = corpseAt[2] / 100 }
end }
"#;

const GUIDE: &str = r#"
Polestar.RegisterGuide({
	id = "test/ghost", pack = "test", title = "Ghost", minLevel = 1, maxLevel = 10,
	steps = {
		{ title = "Camp", goals = {
			{ t = "goto", map = 1429, x = 45, y = 45, r = 10, label = "Camp" },
			{ t = "accept", quest = 7001, title = "Q1", npc = 1, npcName = "Giver", map = 1429, x = 50, y = 50 },
		} },
		{ title = "Next", goals = {
			{ t = "accept", quest = 7002, title = "Q2", npc = 2, npcName = "Other", map = 1429, x = 70, y = 70 },
		} },
	},
})
"#;

fn run(script: &str) -> Vec<Value> {
	run_guide(GUIDE, "test/ghost", script)
}

fn run_guide(guide: &str, guide_id: &str, script: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![Addon::name("Polestar")],
		saved: vec![("Polestar".into(), format!(r#"PolestarCharDB = {{ schema = 1, guide = "{guide_id}" }}"#))],
		script: format!(
			r#"{TEST_PACK}
{TEST_SOURCE}
{guide}
E, Nav = Polestar.Engine, Polestar.Nav
-- Every new target the arrow took (the Engine announces its own waypoints too, under the corpse: not counted).
shown, last = {{}}, nil
Polestar.On("WAYPOINT_CHANGED", function()
	local t = Nav.GetTarget()
	if t ~= last then last = t; shown[#shown + 1] = t and t.label or false end
end)
function flush() stub.advance(1.1) end
-- The arrow's target now, and every target it took since the last look (false: none).
function look()
	local t = Nav.GetTarget()
	local seen = shown
	shown = {{}}
	return {{ step = E.GetStepIndex(), target = t and t.label or false, shown = #seen > 0 and seen or false }}
end
stub.login(); stub.fire("QUEST_LOG_UPDATE"); flush()
{script}"#
		),
		..Default::default()
	})
}

#[test]
fn a_ghost_s_arrow_stays_on_the_corpse_through_step_changes_goals_and_picked_points_until_alive_1382() {
	let out = run(r#"
		look()
		corpseAt = { 46, 46 }
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		dead, ghost = false, true; stub.world.moveTo(1429, 30, 70); stub.fire("PLAYER_ALIVE"); flush()
		emit(look())
		-- The guide moves on (a step clicked, a quest shared or done): not even for a frame.
		E.Next(); stub.advance(0)
		emit(look())
		flush()
		-- Back on the first step, the ghost walks through its Go to.
		E.Prev(); stub.world.moveTo(1429, 45, 45); stub.fire("ZONE_CHANGED"); flush()
		emit(look())
		-- Points picked as a ghost: a goal in the guide window, /way.
		Nav.SetTarget(1429, 50, 50, "Giver")
		Polestar.RunCommand("way 20 20 Somewhere"); stub.advance(0)
		emit(look())
		flush()
		emit(look())
		-- Alive at the corpse: the last point picked on this step shows.
		ghost, corpseAt = false, nil; stub.fire("PLAYER_UNGHOST"); flush()
		emit(look())
	"#);
	assert_eq!(out[0], json!({ "step": 1, "target": "Your corpse", "shown": ["Your corpse"] }), "released: the arrow on the corpse");
	assert_eq!(out[1], json!({ "step": 2, "target": "Your corpse", "shown": false }), "a step change leaves it there");
	assert_eq!(out[2], json!({ "step": 1, "target": "Your corpse", "shown": false }), "so do the guide's goals");
	assert_eq!(out[3], json!({ "step": 1, "target": "Your corpse", "shown": false }), "and points picked as a ghost");
	assert_eq!(out[4], json!({ "step": 1, "target": "Your corpse", "shown": false }), "and the death helper's tick");
	assert_eq!(out[5]["target"], "Somewhere", "alive: the point picked on this step, {}", out[5]);
}

#[test]
fn a_ghost_s_arrow_once_alive_after_a_step_change_is_the_new_step_s_not_a_point_picked_before_dying_1382() {
	let out = run(r#"
		Nav.SetTarget(1429, 20, 20, "Picked")
		corpseAt = { 46, 46 }
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		dead, ghost = false, true; stub.fire("PLAYER_ALIVE"); flush()
		emit(look().target)
		E.Next(); flush()
		emit(look().target)
		ghost, corpseAt = false, nil; stub.fire("PLAYER_UNGHOST"); flush()
		emit(look().target)
	"#);
	assert_eq!(out, vec![json!("Your corpse"), json!("Your corpse"), json!("Accept “Q2”")]);
}

// #2106 (Agentringmuskel, the basement under Shadowvale's ruined house): the way back led over the hill above the
// basement, where the corpse lay below ground: the corpse point carried no floor. The floor the character died on
// (Walk.Floor: the client's height here, else the floor the arrow followed) goes with the corpse, so the walk ends
// on it; a corpse the client places away from where the character died gets none.
#[test]
fn the_way_back_to_a_corpse_below_ground_carries_the_floor_the_character_died_on_2106() {
	let out = run(r#"
		zNow = -42.5
		function UnitPosition(unit) if unit == "player" and zNow then return 0, 0, zNow, 1415 end end
		corpseAt = { 40, 60 } -- where the character stands
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		zNow = 31.0
		dead, ghost = false, true; stub.world.moveTo(1429, 30, 70); stub.fire("PLAYER_ALIVE"); flush()
		local t = Nav.GetTarget()
		emit({ label = t and t.label or false, z = t and t.z or false })
		ghost, corpseAt = false, nil; stub.fire("PLAYER_UNGHOST"); flush()
		zNow = -42.5
		corpseAt = { 46, 46 } -- placed far from where it died
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		dead, ghost = false, true; stub.fire("PLAYER_ALIVE"); flush()
		t = Nav.GetTarget()
		emit({ label = t and t.label or false, z = t and t.z or false })
	"#);
	assert_eq!(out[0], json!({ "label": "Your corpse", "z": -42.5 }), "the floor it died on");
	assert_eq!(out[1], json!({ "label": "Your corpse", "z": false }), "a corpse away from the death spot: no floor");
}

// A corpse where the character died is held with the height of the floor they died on (Walk.Floor when they died),
// so the walk back ends on it: a corpse in a cave, not the ground above it (the Fargodeep Mine, the troll cave in
// Coldridge). A corpse farther than 10 yd from where they died, or a floor not known then, holds no height, as before;
// once alive the next death starts afresh.
#[test]
fn the_way_back_to_a_corpse_ends_on_the_floor_the_character_died_on() {
	let out = run(r#"
		local floor = 12
		Nav.walk.Floor = function() return floor end
		local function die(at, corpse)
			stub.world.moveTo(1429, at[1], at[2])
			corpseAt = corpse
			dead = true; stub.fire("PLAYER_DEAD"); flush()
			dead, ghost = false, true; stub.world.moveTo(1429, 30, 70); stub.fire("PLAYER_ALIVE"); flush()
			local _, _, _, z = Nav.GetTargetWorld()
			local t = Nav.GetTarget()
			ghost, corpseAt = false, nil; stub.fire("PLAYER_UNGHOST"); flush()
			return { target = t and t.label or false, z = z or false }
		end
		local r = {}
		r.cave = die({ 46, 46 }, { 46, 46 })            -- died in the cave, the corpse there
		r.moved = die({ 46, 46 }, { 50, 50 })           -- the corpse ~150 yd from where they died
		floor = nil
		r.unknown = die({ 46, 46 }, { 46, 46 })         -- the floor not known when they died
		emit(r)"#);
	assert_eq!(out[0]["cave"], json!({ "target": "Your corpse", "z": 12 }), "{}", out[0]);
	assert_eq!(out[0]["moved"], json!({ "target": "Your corpse", "z": false }), "{}", out[0]);
	assert_eq!(out[0]["unknown"], json!({ "target": "Your corpse", "z": false }), "{}", out[0]);
}

// #3013 (Ashenvale): 35 yards from the corpse, behind tree roots, the arrow still routed the 212-yard walk round to
// the corpse's own spot. Within the game's resurrect range (about 40 yards) the run is over where the ghost stands.
#[test]
fn within_resurrect_range_of_the_corpse_the_arrow_rests_and_says_you_can_resurrect_here_3013() {
	let out = run(r#"
		Nav.walk.Floor = function() return 12 end
		local function die(corpse)
			stub.world.moveTo(1429, corpse[1], corpse[2])
			corpseAt = corpse
			dead = true; stub.fire("PLAYER_DEAD"); flush()
			dead, ghost = false, true; stub.world.moveTo(1429, 60, 60); stub.fire("PLAYER_ALIVE"); flush()
		end
		-- The arrow's state; the held corpse's label, radius and height; the advice's reached flag and line.
		local function arrow()
			local t = Nav.GetTarget()
			local _, _, _, z = Nav.GetTargetWorld()
			local a = Polestar.QoL.GetDeathAdvice()
			return { state = Nav.Sample(), label = t and t.label or false, r = t and t.r or false, z = z or false,
				reached = a and a.reached or false, said = a and a.note == Polestar.L["You can resurrect here."] or false }
		end
		die({ 46, 46 })
		local r = {}
		r.far = arrow()                                  -- about 590 yards off: the walk to the corpse, on its floor
		stub.world.moveTo(1429, 46.9, 46); flush()       -- 31 yards: within resurrect range
		r.inRange = arrow()
		stub.world.moveTo(1429, 47.2, 46); flush()       -- 42 yards: 5 yards past the range, still at rest
		r.edge = arrow()
		stub.world.moveTo(1429, 47.5, 46); flush()       -- 52 yards: the walk is taken up again
		r.out = arrow()
		ghost, corpseAt = false, nil; stub.fire("PLAYER_UNGHOST"); flush()
		r.alive = { held = Nav.IsHeld(), advice = Polestar.QoL.GetDeathAdvice() and true or false }
		emit(r)"#);
	assert_eq!(out[0]["far"], json!({ "state": "travel", "label": "Your corpse", "r": 8, "z": 12, "reached": false, "said": false }), "far: the walk to the corpse, {}", out[0]["far"]);
	assert_eq!(out[0]["inRange"], json!({ "state": "arrived", "label": "You can resurrect here", "r": 40, "z": false, "reached": true, "said": true }), "in range: at rest, {}", out[0]["inRange"]);
	assert_eq!(
		out[0]["edge"],
		json!({ "state": "arrived", "label": "You can resurrect here", "r": 40, "z": false, "reached": true, "said": true }),
		"5 yards past the range: still at rest, {}",
		out[0]["edge"]
	);
	assert_eq!(out[0]["out"], json!({ "state": "travel", "label": "Your corpse", "r": 8, "z": 12, "reached": false, "said": false }), "out of reach: the walk again, {}", out[0]["out"]);
	assert_eq!(out[0]["alive"], json!({ "held": false, "advice": false }), "alive: nothing held, {}", out[0]["alive"]);
}

// #4705 (Meet at the Grave, Silithus & Un'Goro): the Videre Elixir kills the character, and Gaeriyan, who takes the
// quest in, is seen only by the dead, in the hills north of the graveyard; the arrow stayed on the corpse. A step whose
// open accept or hand-in is at an NPC the Codex marks ghostOnly takes the arrow from the corpse until it is done;
// every other step still leaves it on the corpse (#1382).
const GHOST_GUIDE: &str = r#"
Polestar.RegisterGuide({
	id = "test/ghostnpc", pack = "test", title = "Ghost NPC", minLevel = 1, maxLevel = 10,
	steps = {
		{ title = "Grave", goals = {
			{ t = "use", item = 11243, itemName = "Videre Elixir", map = 1429, x = 45, y = 45, r = 10 },
			{ t = "turnin", quest = 7003, title = "Meet", npc = 9299, npcName = "Gaeriyan", map = 1429, x = 60, y = 20 },
		} },
		{ title = "Next", goals = {
			{ t = "accept", quest = 7002, title = "Q2", npc = 2, npcName = "Other", map = 1429, x = 70, y = 70 },
		} },
	},
})
"#;

#[test]
fn a_ghost_s_arrow_leads_to_the_npc_only_the_dead_see_until_the_step_is_done_then_back_to_the_corpse_4705() {
	let out = run_guide(
		GHOST_GUIDE,
		"test/ghostnpc",
		r#"
		local C = Polestar.Codex
		C.IsLoaded = function() return true end
		local real = C.Npc
		C.Npc = function(id)
			if id == 9299 then return { id = id, name = "Gaeriyan", ghostOnly = true } end
			return real(id)
		end
		stub.world.onQuest(7003, {})
		stub.world.finish(7003)
		stub.fire("QUEST_LOG_UPDATE"); flush()
		emit(look())
		corpseAt = { 46, 46 }
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		dead, ghost = false, true; stub.world.moveTo(1429, 40, 60); stub.fire("PLAYER_ALIVE"); flush()
		emit(look())
		-- Still there a few ticks later.
		stub.advance(3)
		emit(look().target)
		-- Handed in as a ghost: the corpse again.
		stub.world.turnIn(7003); stub.fire("QUEST_LOG_UPDATE"); stub.advance(3)
		emit(look())
	"#,
	);
	assert_eq!(out[0]["step"], 1, "the step with the quest is the live one: {}", out[0]);
	assert_eq!(out[1]["target"], "Turn in “Meet”", "the ghost's arrow leads to Gaeriyan: {}", out[1]);
	assert_eq!(out[2], "Turn in “Meet”", "and stays there");
	assert_eq!(out[3]["target"], "Your corpse", "handed in: back to the corpse: {}", out[3]);
}

#[test]
fn a_step_with_no_ghost_only_npc_leaves_the_arrow_on_the_corpse_4705() {
	let out = run_guide(
		GHOST_GUIDE,
		"test/ghostnpc",
		r#"
		-- Gaeriyan is an ordinary NPC here (no ghostOnly in the Codex).
		stub.world.onQuest(7003, {})
		stub.world.finish(7003)
		stub.fire("QUEST_LOG_UPDATE"); flush()
		corpseAt = { 46, 46 }
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		dead, ghost = false, true; stub.fire("PLAYER_ALIVE"); flush()
		emit(look().target)
	"#,
	);
	assert_eq!(out[0], "Your corpse");
}

#[test]
fn a_ghost_s_arrow_held_on_the_npc_only_the_dead_see_is_not_held_again_each_tick_when_the_spirit_healer_wins_4705() {
	let out = run_guide(
		GHOST_GUIDE,
		"test/ghostnpc",
		r#"
		local C = Polestar.Codex
		C.IsLoaded = function() return true end
		local real = C.Npc
		C.Npc = function(id)
			if id == 9299 then return { id = id, name = "Gaeriyan", ghostOnly = true } end
			return real(id)
		end
		-- The Spirit Healer wins: a healer next to the ghost, the corpse far off.
		local D = Polestar.QoL.Death
		D.NearestHealer = function(c, px, py) return c, px + 5, py + 5, 1429, 41, 61, 7 end
		D.Decide = function() return "healer", 600, 1, 0 end
		holds = 0
		local hold = Nav.Hold
		Nav.Hold = function(...) holds = holds + 1; return hold(...) end
		stub.world.onQuest(7003, {})
		stub.world.finish(7003)
		stub.fire("QUEST_LOG_UPDATE"); flush()
		corpseAt = { 46, 46 }
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		dead, ghost = false, true; stub.world.moveTo(1429, 40, 60); stub.fire("PLAYER_ALIVE"); flush()
		emit(look().target)
		local before = holds
		stub.advance(10)
		emit({ target = look(), holds = holds - before })
	"#,
	);
	assert_eq!(out[0], "Turn in “Meet”", "the ghost's arrow leads to Gaeriyan: {}", out[0]);
	assert_eq!(out[1]["target"]["target"], "Turn in “Meet”", "and stays there: {}", out[1]);
	assert_eq!(out[1]["target"]["shown"], false, "with no new target: {}", out[1]);
	assert_eq!(out[1]["holds"], 0, "and no new hold each tick: {}", out[1]);
}

// While the arrow is held on the ghost-only NPC, the corpse-or-Spirit-Healer choice behind it changes nothing: it is
// not held again each tick (a replan and a chime a second), and a swapped choice does not repeat the note.
#[test]
fn a_ghost_goal_is_held_once_whatever_the_spirit_healer_advice_says_4705() {
	let out = run_guide(
		GHOST_GUIDE,
		"test/ghostnpc",
		r#"
		local C = Polestar.Codex
		C.IsLoaded = function() return true end
		local real = C.Npc
		C.Npc = function(id)
			if id == 9299 then return { id = id, name = "Gaeriyan", ghostOnly = true } end
			return real(id)
		end
		local c, wx, wy = Polestar.Compat.MapToWorld(1429, 35, 70)
		Polestar.QoL.data.spiritHealers = { { c, wx, wy, 1429, 35, 70 } }
		local choice = "healer"
		Polestar.QoL.Death.Decide = function(cy) return choice, cy and cy / 7, 10, 0 end
		stub.world.onQuest(7003, {})
		stub.world.finish(7003)
		stub.fire("QUEST_LOG_UPDATE"); flush()
		corpseAt = { 46, 46 }
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		dead, ghost = false, true; stub.world.moveTo(1429, 40, 60); stub.fire("PLAYER_ALIVE"); flush()
		emit(look().target)
		local holds, notes = 0, 0
		local hold, say = Polestar.Nav.Hold, Polestar.Print
		Polestar.Nav.Hold = function(...) holds = holds + 1; return hold(...) end
		Polestar.Print = function(...) notes = notes + 1; return say(...) end
		stub.advance(10)
		choice = "corpse"; stub.advance(3)
		choice = "healer"; stub.advance(3)
		local seen = look()
		emit({ holds = holds, notes = notes, target = seen.target, shown = seen.shown })
		stub.world.turnIn(7003); stub.fire("QUEST_LOG_UPDATE"); stub.advance(3)
		emit(look().target)
	"#,
	);
	assert_eq!(out[0], "Turn in “Meet”");
	assert_eq!(out[1], json!({ "holds": 0, "notes": 0, "target": "Turn in “Meet”", "shown": false }), "held once: {}", out[1]);
	assert_eq!(out[2], "Spirit Healer", "handed in: back to what the advice says: {}", out[2]);
}

// A ghost cannot reach another continent: an open ghost-only goal over there leaves the arrow on the corpse.
#[test]
fn a_ghost_only_npc_on_another_continent_leaves_the_arrow_on_the_corpse_4705() {
	let guide = GHOST_GUIDE.replace("map = 1429, x = 60, y = 20", "map = 1411, x = 60, y = 20");
	let out = run_guide(
		&guide,
		"test/ghostnpc",
		r#"
		stub.world.addMap(1411, { name = "Durotar", c = 1414, left = -1962.5, right = -7249.9, top = 1808.3, bottom = -1716.7 })
		local C = Polestar.Codex
		C.IsLoaded = function() return true end
		local real = C.Npc
		C.Npc = function(id)
			if id == 9299 then return { id = id, name = "Gaeriyan", ghostOnly = true } end
			return real(id)
		end
		stub.world.onQuest(7003, {})
		stub.world.finish(7003)
		stub.fire("QUEST_LOG_UPDATE"); flush()
		corpseAt = { 46, 46 }
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		dead, ghost = false, true; stub.fire("PLAYER_ALIVE"); flush()
		emit(look().target)
	"#,
	);
	assert_eq!(out[0], "Your corpse");
}

// Gaeriyan takes Meet at the Grave in and gives A Grave Situation: one NPC, said once in chat, the arrow on the open goal.
#[test]
fn the_ghost_note_is_said_once_for_a_hand_in_and_accept_at_the_same_npc_4705() {
	let guide = GHOST_GUIDE.replace(
		"map = 1429, x = 60, y = 20 },",
		"map = 1429, x = 60, y = 20 },\n\t\t\t{ t = \"accept\", quest = 7004, title = \"Grave\", npc = 9299, npcName = \"Gaeriyan\", map = 1429, x = 60, y = 20 },",
	);
	let out = run_guide(
		&guide,
		"test/ghostnpc",
		r#"
		local C = Polestar.Codex
		-- Lookup on, the Codex not loaded yet: loaded for this.
		C.IsLoaded = function() return false end
		C.Load = function() return true end
		local real = C.Npc
		C.Npc = function(id)
			if id == 9299 then return { id = id, name = "Gaeriyan", ghostOnly = true } end
			return real(id)
		end
		local notes = 0
		local say = Polestar.Print
		Polestar.Print = function(m, ...) if m:find("only by the dead", 1, true) then notes = notes + 1 end; return say(m, ...) end
		stub.world.onQuest(7003, {}); stub.world.finish(7003)
		stub.fire("QUEST_LOG_UPDATE"); flush()
		corpseAt = { 46, 46 }
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		dead, ghost = false, true; stub.world.moveTo(1429, 40, 60); stub.fire("PLAYER_ALIVE"); flush()
		emit(look().target)
		stub.world.turnIn(7003); stub.fire("QUEST_LOG_UPDATE"); stub.advance(3)
		emit(look().target)
		emit(notes)
	"#,
	);
	assert_eq!(out[0], "Turn in “Meet”");
	assert_eq!(out[1], "Accept “Grave”", "the arrow's label follows the open goal");
	assert_eq!(out[2], 1, "the note once for one NPC");
}

// The next step's goal at the same NPC, on the same row, is a different goal: the arrow takes it.
#[test]
fn a_ghost_s_arrow_takes_the_new_step_s_goal_at_the_same_npc_and_row_4705() {
	let guide = r#"
Polestar.RegisterGuide({
	id = "test/ghoststeps", pack = "test", title = "Ghost steps", minLevel = 1, maxLevel = 10,
	steps = {
		{ title = "One", goals = {
			{ t = "turnin", quest = 7003, title = "Meet", npc = 9299, npcName = "Gaeriyan", map = 1429, x = 60, y = 20 },
		} },
		{ title = "Two", goals = {
			{ t = "accept", quest = 7004, title = "Grave", npc = 9299, npcName = "Gaeriyan", map = 1429, x = 62, y = 22 },
		} },
	},
})
"#;
	let out = run_guide(
		guide,
		"test/ghoststeps",
		r#"
		local C = Polestar.Codex
		C.IsLoaded = function() return true end
		local real = C.Npc
		C.Npc = function(id)
			if id == 9299 then return { id = id, name = "Gaeriyan", ghostOnly = true } end
			return real(id)
		end
		stub.world.onQuest(7003, {}); stub.world.finish(7003)
		stub.fire("QUEST_LOG_UPDATE"); flush()
		corpseAt = { 46, 46 }
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		dead, ghost = false, true; stub.world.moveTo(1429, 40, 60); stub.fire("PLAYER_ALIVE"); flush()
		emit(look().target)
		E.Next(); stub.advance(3)
		emit(look())
	"#,
	);
	assert_eq!(out[0], "Turn in “Meet”");
	assert_eq!(out[1]["step"], 2, "{}", out[1]);
	assert_eq!(out[1]["target"], "Accept “Grave”", "{}", out[1]);
}

// With Lookup off the death helper does not load the Codex (as for a dungeon's entrance, Death.EntranceOf): not
// loaded, the arrow stays on the corpse. Only the death helper's loads count: the Engine reads quest records
// from the Codex for its route (who takes a held quest in) whatever Lookup says.
#[test]
fn with_lookup_off_a_ghost_does_not_load_the_codex_4705() {
	let out = run_guide(
		GHOST_GUIDE,
		"test/ghostnpc",
		r#"
		Polestar.Set("lookup.enabled", false)
		local C = Polestar.Codex
		local loaded, loads = false, 0
		C.IsLoaded = function() return loaded end
		C.Load = function()
			if debug.traceback():find("QoL/Death.lua", 1, true) then loads = loads + 1 end
			return true
		end
		local real = C.Npc
		C.Npc = function(id)
			if id == 9299 then return { id = id, name = "Gaeriyan", ghostOnly = true } end
			return real(id)
		end
		stub.world.onQuest(7003, {}); stub.world.finish(7003)
		stub.fire("QUEST_LOG_UPDATE"); flush()
		corpseAt = { 46, 46 }
		dead = true; stub.fire("PLAYER_DEAD"); flush()
		dead, ghost = false, true; stub.world.moveTo(1429, 40, 60); stub.fire("PLAYER_ALIVE"); flush()
		emit(look().target)
		emit(loads)
		-- Loaded by something else, it is read.
		loaded = true; stub.advance(3)
		emit(look().target)
	"#,
	);
	assert_eq!(out[0], "Your corpse");
	assert_eq!(out[1], 0, "not loaded for this");
	assert_eq!(out[2], "Turn in “Meet”");
}
