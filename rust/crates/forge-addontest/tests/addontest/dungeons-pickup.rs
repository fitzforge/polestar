//! "Pick up the quests" for a dungeon (addon/Polestar/Dungeons/Pickup.lua over Lookup's guide machinery):
//! which of a page's quests this character can take before the run, their open prerequisites first, the
//! givers on a travel route from where the player stands, the entrance last; the guide opens in a new tab,
//! comes back after /reload, and plays to the end in the real engine. Each quest's giver link points at the
//! first prerequisite still to do.
//!
//! The Codex and the page are the synthetic tests/fixtures/codex/dungeon-pickup.json: Shadowfang Keep
//! (levels 22-30) for a Horde character with
//!   1098 Deathstalkers in Shadowfang   Hadrec, Silverpine (done in most runs)
//!   1740 The Orb of Soran'ruk          Doan Karhan, The Barrens, Warlock only
//!   1013 The Book of Ur                Keeper Bel'dugur, Undercity (in the log)
//!   1014 Arugal Must Die               Dalar, Silverpine, after 1011, which needs one
//!                                      of 1009 (Alliance) or 1010 (Bethor Iceshard,
//!                                      Undercity, turned in to Renferrel, Silverpine)
//!   1016 Return to Dalar               a follow-up of 1014: taken after the run
//!   1999 Wolves at the Wall            Tauren only
//!   1806 The Test of Righteousness     Alliance Paladin

use forge_addontest::codex::{fixture, write_codex_pack, CodexOpts, CodexPack};
use forge_addontest::dsl::plain;
use forge_addontest::playtest::SIMULATE;
use forge_addontest::{emitted, lua_value, text, truthy, Addon, RunAddon};
use forge_data::codex::client::{Corpse, InstanceMap};
use forge_data::codex::journal::{build_journal, emit_journal, Codex, JournalInputs};
use forge_guide::js::V;
use serde_json::{json, Value};

const KEY: &str = "shadowfang-keep";
const GID: &str = "lookup/pickup/shadowfang-keep";
const UNDERCITY: [i32; 3] = [1458, 66, 44];
const BARRENS: [i32; 3] = [1413, 50, 57];

/// The fixture's codex and journal inputs.
fn fixture_parts() -> (Value, Value) {
	let f = fixture("dungeon-pickup.json");
	(f["codex"].clone(), f["inputs"].clone())
}

fn to_v(v: &Value) -> V {
	forge_guide::js::parse_json(&v.to_string()).unwrap()
}

/// `v[k]` as V, an empty object when absent.
fn part(v: &Value, k: &str) -> V {
	if v[k].is_null() {
		V::obj()
	} else {
		to_v(&v[k])
	}
}

/// The first of `paths` present in `v` (null when none is).
fn pick(v: &Value, paths: &[&[&str]]) -> Value {
	for p in paths {
		let mut x = v;
		for k in *p {
			x = &x[*k];
		}
		if !x.is_null() {
			return x.clone();
		}
	}
	Value::Null
}

fn instance_map(m: &Value) -> InstanceMap {
	let nums = |k: &str| m[k].as_array().map(|a| a.iter().filter_map(Value::as_f64).collect()).unwrap_or_default();
	InstanceMap {
		id: m["id"].as_f64().unwrap_or(0.0),
		name: text(&m["name"]).to_string(),
		raid: m["raid"].as_bool().unwrap_or(false),
		players: m["players"].as_f64(),
		area: m["area"].as_f64(),
		areas: nums("areas"),
		inner: nums("inner"),
		zones: nums("zones"),
		corpse: m["corpse"].is_object().then(|| Corpse { c: m["corpse"]["c"].as_f64().unwrap_or(0.0), x: m["corpse"]["x"].as_f64().unwrap_or(0.0), y: m["corpse"]["y"].as_f64().unwrap_or(0.0) }),
		finder: m["finder"].as_object().map(|f| forge_data::codex::client::Finder {
			min: f["min"].as_f64().unwrap_or(0.0),
			max: f["max"].as_f64().unwrap_or(0.0),
			players: f["players"].as_f64().unwrap_or(5.0),
			players_max: f.get("playersMax").and_then(Value::as_f64).or(f["players"].as_f64()).unwrap_or(5.0),
		}),
	}
}

/// `buildJournal(inputs, codex)`: the JS inputs object (maps, frames, forever.{quests, objects, zones},
/// journalQuests, attunementTable) mapped onto forge_data's JournalInputs.
fn journal_of(codex: &Value, inputs: &Value) -> V {
	let maps: Vec<InstanceMap> = pick(inputs, &[&["maps"], &["instanceMaps"], &["client", "instanceMaps"]]).as_array().map(|a| a.iter().map(instance_map).collect()).unwrap_or_default();
	let or_obj = |v: Value| if v.is_null() { V::obj() } else { to_v(&v) };
	let frames = or_obj(pick(inputs, &[&["frames"], &["mapFrames", "forever"], &["forever", "mapFrames", "forever"]]));
	let fv_quests = or_obj(pick(inputs, &[&["forever", "quests"]]));
	let fv_objects = or_obj(pick(inputs, &[&["forever", "objects"]]));
	let fv_zones = or_obj(pick(inputs, &[&["forever", "zones"]]));
	let fv_dungeons = or_obj(pick(inputs, &[&["forever", "dungeons"]]));
	let journal_quests: Vec<V> = pick(inputs, &[&["journalQuests"]]).as_array().map(|a| a.iter().map(to_v).collect()).unwrap_or_default();
	let attunement_table = or_obj(pick(inputs, &[&["attunementTable"]]));
	let codex_v = Codex {
		instances: part(codex, "instances"),
		quests: part(codex, "quests"),
		npcs: part(codex, "npcs"),
		items: part(codex, "items"),
		objects: part(codex, "objects"),
		factions: part(codex, "factions"),
		zones: part(codex, "zones"),
	};
	build_journal(
		&JournalInputs {
			maps: &maps,
			frames: &frames,
			fv_quests: &fv_quests,
			fv_objects: &fv_objects,
			fv_zones: &fv_zones,
			fv_dungeons: &fv_dungeons,
			journal_quests: &journal_quests,
			attunement_table: &attunement_table,
			store_xp: &Default::default(),
			recorded_dungeons: &forge_guide::js::V::obj(),
			levels_table: &forge_guide::js::V::obj(),
		},
		&codex_v,
	)
	.0
}

/// `writeCodexPack(codex, { extraFiles: emitJournal(buildJournal(inputs, codex)) })`.
fn pack_of(codex: &Value, inputs: &Value) -> CodexPack {
	write_codex_pack(codex, &CodexOpts { extra_files: vec![("Dungeons1.lua".to_string(), emit_journal(&journal_of(codex, inputs)))], ..Default::default() })
}

fn default_pack() -> CodexPack {
	let (c, i) = fixture_parts();
	pack_of(&c, &i)
}

/// A number as JS prints it.
fn js_num(v: &Value) -> String {
	match v.as_f64() {
		Some(f) if f.fract() == 0.0 && f.abs() < 1e15 => format!("{}", f as i64),
		Some(f) => format!("{f}"),
		None => v.to_string(),
	}
}

/// A value as a JS template literal prints it.
fn js(v: &Value) -> String {
	v.as_str().map_or_else(|| v.to_string(), str::to_string)
}

// The stub world draws the fixture's maps with the bounds of their Era frames.
fn maps_lua(codex: &Value) -> String {
	codex["frames"]
		.as_object()
		.unwrap()
		.iter()
		.map(|(id, f)| {
			format!(
				"w.addMap({id}, {{ name = {}, c = {}, left = {}, right = {}, top = {}, bottom = {} }})",
				serde_json::to_string(&codex["zones"][id.as_str()]["name"]).unwrap(),
				js_num(&f["c"]),
				js_num(&f["left"]),
				js_num(&f["right"]),
				js_num(&f["top"]),
				js_num(&f["bottom"])
			)
		})
		.collect::<Vec<_>>()
		.join("\n")
}

// The guide's steps as { title, goals: "verb:quest ..." }.
const DESCRIBE: &str = r#"
local function describe(g)
	local out = {}
	for i, s in ipairs(g and g.steps or {}) do
		local verbs = {}
		for j, goal in ipairs(s.goals) do verbs[j] = goal.t .. (goal.quest and (":" .. goal.quest) or "") end
		out[i] = { title = s.title, goals = table.concat(verbs, " ") }
	end
	return out
end
-- The route's travel: from where the player stands through every goal with a place, in order (Lookup.Travel).
local function routeSeconds(g)
	local at, t = Polestar.PlayerPoint(), 0
	for _, s in ipairs(g and g.steps or {}) do
		for _, goal in ipairs(s.goals) do
			if goal.map and goal.x and goal.y then
				local p = { map = goal.map, x = goal.x, y = goal.y, f = goal.f }
				if at then t = t + (Polestar.Lookup.Travel(at, p) or 0) end
				at = p
			end
		end
	end
	return math.floor(t + 0.5)
end
local function tabIds()
	local ids = {}
	for i, t in ipairs(Polestar.Engine.GetTabs()) do ids[i] = t.guideId end
	return ids
end
"#;

struct Opts {
	level: i32,
	race: &'static str,
	faction: &'static str,
	cls: &'static str,
	at: Option<[i32; 3]>,
	done: Vec<i32>,
	log: Vec<i32>,
	ready: Vec<i32>,
	saved: Option<String>,
	/// Load the quest database module (Quests/QuestDB.lua) too; the script adds its records.
	questdb: bool,
	/// Load the whole addon (the guide window too), not only Core, Lookup and Dungeons.
	whole: bool,
}

impl Default for Opts {
	fn default() -> Self {
		Opts { level: 21, race: "Scourge", faction: "Horde", cls: "WARLOCK", at: Some(UNDERCITY), done: vec![1098], log: vec![1013], ready: vec![], saved: None, questdb: false, whole: false }
	}
}

fn run(pack: &CodexPack, script: &str, o: Opts) -> Vec<Value> {
	let (codex, _) = fixture_parts();
	let race = serde_json::to_string(o.race).unwrap();
	let faction = serde_json::to_string(o.faction).unwrap();
	let cls = serde_json::to_string(o.cls).unwrap();
	let at = o.at.map(|a| format!("w.moveTo({}, {}, {})", a[0], a[1], a[2])).unwrap_or_default();
	let before = format!(
		"{stub}\nlocal w = stub.world\n{maps}\nw.level, w.race, w.raceName, w.faction = {level}, {race}, {race}, {faction}\nw.class, w.className = {cls}, {cls}\n{at}\nw.complete({done})\nfor _, q in ipairs({log}) do w.onQuest(q, {{ 1 }}) end\nfor _, q in ipairs({ready}) do w.onQuest(q, {{}}) end",
		stub = pack.stub_lua,
		maps = maps_lua(&codex),
		level = o.level,
		done = lua_value(&json!(o.done)),
		log = lua_value(&json!(o.log)),
		ready = lua_value(&json!(o.ready)),
	);
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before,
		addons: vec![if o.whole {
			Addon::name("Polestar")
		} else if o.questdb {
			Addon::files("Polestar", &["Core/Core.xml", "Lookup/Lookup.xml", "Quests/QuestDB.lua", "Dungeons/Dungeons.xml"])
		} else {
			Addon::files("Polestar", &["Core/Core.xml", "Lookup/Lookup.xml", "Dungeons/Dungeons.xml"])
		}],
		saved: o.saved.map(|s| ("Polestar".to_string(), s)).into_iter().collect(),
		login: true,
		script: format!("{DESCRIBE}\nlocal D = Polestar.Dungeons\n{script}"),
	})
}

/// The Lua with {KEY} and {GID} filled in.
fn k(s: &str) -> String {
	s.replace("{KEY}", KEY).replace("{GID}", GID)
}

// One quest at a time from the Undercity (the route before 0.4.0's carrying, and still the route where carrying
// gains nothing): Bethor's errand, on to Renferrel and Dalar in Silverpine (the chain in its order, Dalar's quest
// once it is behind), then the Barrens for the Warlock's quest, the entrance last.
fn one_at_a_time() -> Vec<Value> {
	vec![
		json!({ "title": "Orders from the Undercity", "goals": "accept:1010 turnin:1010" }),
		// Handed in to Dalar Dawnweaver, who gives the next quest: one stop, one step.
		json!({ "title": "The Dalaran Inquiry", "goals": "accept:1011 turnin:1011 accept:1014" }),
		json!({ "title": "Doan Karhan", "goals": "accept:1740" }),
		json!({ "title": "Shadowfang Keep", "goals": "goto note" }),
	]
}

// From the Undercity, carrying (0.4.0): Bethor's errand taken where the player stands and carried to the Barrens
// for the Warlock's quest, then handed in at Renferrel in Silverpine on the way to Dalar and the keep: the
// Barrens once between the two, not Silverpine, the Barrens and Silverpine again. The quest already in the log
// is named in the entrance's note (#1591), with the way to the hand-in guide after the run.
fn from_undercity() -> Vec<Value> {
	vec![
		json!({ "title": "Bethor Iceshard", "goals": "accept:1010" }),
		json!({ "title": "Doan Karhan", "goals": "accept:1740" }),
		json!({ "title": "Apothecary Renferrel", "goals": "turnin:1010" }),
		json!({ "title": "The Dalaran Inquiry", "goals": "accept:1011 turnin:1011 accept:1014" }),
		json!({ "title": "Shadowfang Keep", "goals": "goto note" }),
	]
}

fn barrens_first() -> Value {
	let f = one_at_a_time();
	json!([f[2], f[0], f[1], f[3]])
}

#[test]
fn a_horde_warlock_the_quests_that_apply_open_prerequisites_first_in_chain_order_the_givers_on_a_route_from_the_undercity_the_entrance_last() {
	let pack = default_pack();
	let out = &run(
		&pack,
		&k(r#"
local plan = D.PickupPlan("{KEY}")
local take, carried = {}, {}
for i, t in ipairs(plan.take) do take[i] = t.quest.id end
for i, q in ipairs(plan.carried) do carried[i] = q.id end
local def = D.PickupGuide("{KEY}")
local last = def.steps[#def.steps]
emit({ take = take, carried = carried, title = def.title, steps = describe(def), note = last.note or false, seconds = routeSeconds(def),
	entrance = { last.goals[1].map, last.goals[1].x, last.goals[1].y, last.goals[1].text }, after = last.goals[2].text })"#),
		Opts::default(),
	)[0];
	assert!(out["seconds"].as_i64().unwrap() <= 7533, "no longer than one quest at a time (7533 s): {}", out["seconds"]);
	assert_eq!(out["take"], json!([1740, 1014]), "not done 1098, Tauren-only 1999, Alliance 1806, follow-up 1016, carried 1013");
	assert_eq!(out["carried"], json!([1013]));
	assert_eq!(out["title"], "Shadowfang Keep: pick up the quests");
	assert_eq!(out["steps"], json!(from_undercity()));
	assert_eq!(out["note"], "In your log already: “The Book of Ur”");
	assert_eq!(out["entrance"], json!([1421, 44.8, 67.8, "Shadowfang Keep"]), "the dungeon's name: the window reads it as Enter Shadowfang Keep");
	assert_eq!(out["after"], "After the run: Hand in the quests");
}

// The pick-up guide's last step in the real guide window (the whole addon): a dungeon guide (kind "dungeon",
// UI/GuideFrameKindDungeon.lua), so the way in is a goal row of the last step like any other ("Enter Shadowfang
// Keep", never folded into the step's heading though its text is the step's title), with "Need a group? Press I
// for the group finder." under it, gone inside the instance; the window has no entrance region, group row or range
// chip (the Dungeons hub shows both); the after-the-run line names no slash command.
#[test]
fn the_last_pick_up_step_shows_the_way_in_as_a_goal_row_with_the_group_finder_line_under_it() {
	let pack = default_pack();
	let out = run(
		&pack,
		&k(r#"
local inside = false
function GetBindingKey(action) if action == "TOGGLEGROUPFINDER" then return "I" end end
function IsInInstance() return inside end
D.PickUp("{KEY}")
local E, GF = Polestar.Engine, Polestar.UI.GuideFrame
E.Goto(E.GetStepCount())
stub.advance(0.6)
local function plain(s) return ((s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
local function rows()
	local out = {}
	for _, r in ipairs(GF.rows) do
		if r:IsShown() then
			out[#out + 1] = { t = r.psGoal.t, text = plain(r.Text:GetText()), sub = r.Sub:IsShown() and plain(r.Sub:GetText()) or false }
		end
	end
	return out
end
local view = E.GetStepView(E.GetStepIndex())
local ready, brief = GF.RegionFrame("ready"), GF.RegionFrame("brief")
local outside = rows()
inside = true
GF.Render()
emit({ step = E.GetStepIndex(), count = E.GetStepCount(), header = view.goals[2].header or false, outside = outside, inside = rows(),
	way = GF.RegionShown("entrance"), entrance = GF.RegionFrame("entrance") ~= nil,
	group = ready ~= nil and rawget(ready, "Group") ~= nil, chip = brief ~= nil and (rawget(brief, "Range") ~= nil or rawget(brief, "Facts") ~= nil), pickups = GF.RegionShown("pickups") })"#),
		Opts { whole: true, ..Default::default() },
	)
	.remove(0);
	assert_eq!(out["step"], out["count"], "the last step: {out}");
	assert_eq!(out["header"], false, "the entrance is not folded into the heading: {out}");
	let goto = |key: &str| out[key].as_array().unwrap().iter().find(|r| r["t"] == "goto").cloned();
	let way = goto("outside").unwrap_or_else(|| panic!("the way in is a row: {out}"));
	assert_eq!(way["sub"], "Need a group? Press I for the group finder.", "{out}");
	assert!(goto("inside").is_none_or(|r| r["sub"] == false), "inside the instance, no finder line: {out}");
	assert_eq!(out["way"], false, "no entrance region: {out}");
	assert_eq!(out["entrance"], false, "{out}");
	assert_eq!(out["group"], false, "no group row: {out}");
	assert_eq!(out["chip"], false, "no range chip or group facts under the name: {out}");
	assert_eq!(out["pickups"], false, "no pick-ups region: {out}");
	assert!(out["outside"].as_array().unwrap().iter().any(|r| r["text"] == "After the run: Hand in the quests"), "{out}");
}

#[test]
fn the_route_starts_where_the_player_stands_another_class_gets_no_class_quest() {
	let pack = default_pack();
	let script = k(r#"emit(describe(D.PickupGuide("{KEY}")))"#);
	let barrens = run(&pack, &script, Opts { at: Some(BARRENS), ..Default::default() }).remove(0);
	assert_eq!(barrens, barrens_first(), "Doan Karhan first from the Barrens");
	let mage = run(&pack, &script, Opts { cls: "MAGE", ..Default::default() }).remove(0);
	let f = one_at_a_time();
	assert_eq!(mage, json!([f[0], f[1], f[3]]));
}

// #1024 (Pilk, Tauren Druid, Wailing Caverns): the arrow to Apothecary Zamah led up out of the Pools of Vision,
// because the pick-up guide's goals had no height and a walk without one ends on the top surface. Every goal at
// an NPC now carries the height of that NPC's Codex spawn there: a page giver's accept (Doan Karhan), a
// prerequisite's accept (Bethor Iceshard, under the Undercity's ruins); an NPC without one stays without.
#[test]
fn the_pick_up_guide_s_goals_at_an_npc_carry_the_height_of_its_spawn_so_the_arrow_walks_to_its_floor_1024() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	c["npcs"]["1498"]["spawns"][0]["z"] = json!(-43.2);
	c["npcs"]["6247"]["spawns"][0]["z"] = json!(91.3);
	let pack = pack_of(&c, &inputs);
	let out = run(
		&pack,
		&k(r#"
local z = {}
for _, s in ipairs(D.PickupGuide("{KEY}").steps) do
	for _, g in ipairs(s.goals) do
		if g.quest then z[g.t .. ":" .. g.quest] = g.z or false end
	end
end
emit(z)"#),
		Opts::default(),
	)
	.remove(0);
	assert_eq!(out["accept:1740"], json!(91.3), "Doan Karhan, the page's giver: his height");
	assert_eq!(out["accept:1010"], json!(-43.2), "Bethor Iceshard, a prerequisite's giver: his height");
	assert_eq!(out["turnin:1010"], json!(false), "Apothecary Renferrel has no height in the Codex: none");
}

// #5460: Dire Maul's pick-up guide ended at the North portal for every quest. Its last step now goes to the door of
// the wing its quests are done in: Lethtendris's Web (Lethtendris is behind the East portal) ends at the East door, even
// for a player standing at the West one; a quest of no known wing keeps the nearest door.
#[test]
fn the_pick_up_guide_ends_at_the_door_of_the_wing_its_quests_are_in_5460() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	c["frames"]["1444"] = json!({ "c": 1, "left": 5441.667, "right": -1508.333, "top": -2366.667, "bottom": -7000 });
	c["zones"]["1444"] = json!({ "id": 1444, "name": "Feralas" });
	c["instances"]["dire-maul"] = json!({
		"key": "dire-maul", "name": "Dire Maul", "kind": "dungeon", "forever": false, "areaId": 2557, "map": 429, "levels": [54, 55, 60],
		"entrance": { "map": 1444, "x": 62.3, "y": 25.5, "f": null, "doors": [
			{ "map": 1444, "x": 64.8, "y": 30, "wing": "east" },
			{ "map": 1444, "x": 60.3, "y": 30.1, "wing": "west" },
			{ "map": 1444, "x": 62.7, "y": 24.9, "wing": "north" },
		] },
		"bosses": [{ "name": "Lethtendris", "npc": 14327, "items": [18426] }],
	});
	c["npcs"]["14327"] = json!({ "id": 14327, "name": "Lethtendris", "level": 57, "levelMax": null, "faction": null, "rare": false, "elite": true, "boss": true, "instance": "dire-maul", "wing": "east", "roles": [], "spawns": [] });
	c["npcs"]["7877"] = json!({ "id": 7877, "name": "Latronicus Moonspear", "level": 62, "levelMax": null, "faction": "A", "rare": false, "elite": false, "boss": false, "instance": null, "roles": [], "spawns": [{ "map": 1444, "x": 30.4, "y": 46.2, "f": "e" }] });
	c["items"]["18426"] = json!({ "id": 18426, "name": "Lethtendris's Web", "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [{ "type": "drop", "npc": 14327, "chance": 100, "instance": "dire-maul", "from": ["curated"] }] });
	c["quests"]["7488"] = json!({
		"id": 7488, "title": "Lethtendris's Web", "level": 57, "minLevel": 54, "faction": "A", "races": null, "classes": null,
		"start": { "npc": [7877], "object": [], "item": [] }, "end": { "npc": [7877], "object": [] },
		"objectives": [{ "type": "item", "id": 18426, "count": 1 }], "pre": [], "zone": 1444, "rewards": [], "choices": [], "preAny": [],
	});
	let wingless = {
		let mut c = c.clone();
		c["npcs"]["14327"]["wing"] = Value::Null;
		c
	};
	let script = r#"
stub.world.addMap(1444, { name = "Feralas", c = 1, left = 5441.667, right = -1508.333, top = -2366.667, bottom = -7000 })
stub.world.moveTo(1444, 60.4, 30.3)
local def = D.PickupGuide("dire-maul")
local last = def and def.steps[#def.steps]
local way
for _, g in ipairs(last and last.goals or {}) do if g.entrance then way = { g.map, g.x, g.y } end end
emit({ steps = describe(def), way = way or false })"#;
	let alliance = || Opts { level: 57, race: "NightElf", faction: "Alliance", cls: "HUNTER", at: None, done: vec![], log: vec![], ..Default::default() };
	let out = run(&pack_of(&c, &inputs), script, alliance()).remove(0);
	assert_eq!(out["steps"][0]["goals"], "accept:7488", "{out}");
	assert_eq!(out["way"], json!([1444, 64.8, 30]), "the East door, though the West one is nearer: {out}");
	let out = run(&pack_of(&wingless, &inputs), script, alliance()).remove(0);
	assert_eq!(out["way"], json!([1444, 60.3, 30.1]), "no known wing: the nearest door: {out}");
}

#[test]
fn a_quest_several_npcs_of_both_sides_give_tabetha_s_task_the_character_s_side_s_giver_nearest_the_player_never_the_other_side_s_though_the_page_names_the_first() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, faction: &str, map: i32, x: i32, y: i32| json!({ "id": id, "name": name, "level": 50, "levelMax": null, "faction": faction, "rare": false, "elite": false, "boss": false, "instance": null, "roles": [], "spawns": [{ "map": map, "x": x, "y": y, "f": "e" }] });
	c["npcs"]["9001"] = npc(9001, "Anastasia Hartwell", "H", 1458, 70, 40);
	c["npcs"]["9002"] = npc(9002, "Barrens Trainer", "A", 1413, 60, 30);
	c["npcs"]["9003"] = npc(9003, "Silverpine Trainer", "A", 1421, 60, 60);
	let quest = |id: i32, title: &str, givers: &[i32]| {
		json!({
			"id": id, "title": title, "level": 25, "minLevel": 18, "faction": null, "races": null, "classes": null,
			"start": { "npc": givers, "object": [], "item": [] }, "end": { "npc": givers, "object": [] },
			"objectives": [], "pre": [], "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	c["quests"]["90200"] = quest(90200, "Tabetha's Task", &[9001, 9002, 9003]);
	c["quests"]["90201"] = quest(90201, "Alliance Errand", &[9002]);
	i["forever"]["quests"]["90200"] = json!({ "area": 209 });
	i["forever"]["quests"]["90201"] = json!({ "area": 209 });
	let journal = plain(&journal_of(&c, &i));
	let page = journal["dungeons"][KEY]["quests"].as_array().unwrap().iter().find(|q| q["id"] == 90200).unwrap().clone();
	assert_eq!(page["start"]["name"], "Anastasia Hartwell", "the page keeps the first giver");
	let own = pack_of(&c, &i);
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local g = {}
for _, t in ipairs(plan.take) do if t.quest.id >= 90200 then g[#g + 1] = t.quest.id .. ":" .. t.giver.name end end
local p = D.GiverTarget("{KEY}", 90200)
emit({ take = g, target = p and p.name or false })"#);
	let human = || Opts { race: "Human", faction: "Alliance", cls: "MAGE", ..Default::default() };
	let barrens = run(&own, &script, Opts { at: Some(BARRENS), ..human() }).remove(0);
	assert_eq!(barrens, json!({ "take": ["90200:Barrens Trainer", "90201:Barrens Trainer"], "target": "Barrens Trainer" }));
	let silverpine = run(&own, &script, Opts { at: Some([1421, 50, 50]), ..human() }).remove(0);
	assert_eq!(silverpine["take"], json!(["90200:Silverpine Trainer", "90201:Barrens Trainer"]), "the nearest of its side");
	let horde = run(&own, &script, Opts { cls: "MAGE", at: Some(BARRENS), ..Default::default() }).remove(0);
	assert_eq!(horde, json!({ "take": ["90200:Anastasia Hartwell"], "target": "Anastasia Hartwell" }), "the Alliance trainer next door is not for the Horde, nor a quest only an Alliance NPC gives");
}

// Storm, Earth, and Fire (79358 in the 0.3.5 data) is turned in to Rau Cliffrunner (Horde) or Veyric Thunderhame
// (no side in the Codex); the page keeps the first, Rau, so 0.3.5's hand-in guide sent Alliance Shamans to the
// Horde's NPC. The character's own side picks the ender, as Dungeons.Giver picks the giver: the page's when it is
// theirs, else the Codex ender of their side; the Dungeons page's Ends line reads the same.
#[test]
fn a_quest_turned_in_to_npcs_of_both_sides_storm_earth_and_fire_the_alliance_hands_it_in_to_its_own_ender_never_the_page_s_horde_one() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, faction: Value, map: i32, x: i32, y: i32| json!({ "id": id, "name": name, "level": 37, "levelMax": null, "faction": faction, "rare": false, "elite": false, "boss": false, "instance": null, "roles": [], "spawns": [{ "map": map, "x": x, "y": y, "f": "e" }] });
	c["npcs"]["9011"] = npc(9011, "Rau Cliffrunner", json!("H"), 1413, 46, 52);
	c["npcs"]["9012"] = npc(9012, "Veyric Thunderhame", Value::Null, 1421, 60, 28);
	c["quests"]["90300"] = json!({
		"id": 90300, "title": "Storm, Earth, and Fire", "level": 25, "minLevel": 18, "faction": null, "races": null, "classes": null,
		"start": { "npc": [9012], "object": [], "item": [] }, "end": { "npc": [9011, 9012], "object": [] },
		"objectives": [], "pre": [], "zone": 1421, "rewards": [], "choices": [], "preAny": [],
	});
	i["forever"]["quests"]["90300"] = json!({ "area": 209 });
	let journal = plain(&journal_of(&c, &i));
	let page = journal["dungeons"][KEY]["quests"].as_array().unwrap().iter().find(|q| q["id"] == 90300).unwrap().clone();
	assert_eq!(page["finish"]["name"], "Rau Cliffrunner", "the page keeps the first ender");
	let own = pack_of(&c, &i);
	let script = k(r#"
local plan = D.HandinPlan("{KEY}")
local ender
for _, h in ipairs(plan.hand) do if h.quest.id == 90300 then ender = h.ender.name end end
local turnin
for _, s in ipairs(D.HandinGuide("{KEY}").steps) do
	for _, g in ipairs(s.goals) do if g.t == "turnin" and g.quest == 90300 then turnin = g.npcName end end
end
local e = D.Ender and D.Ender(D.Quest("{KEY}", 90300), Polestar.PlayerPoint())
emit({ plan = ender or false, guide = turnin or false, ender = e and e.name or false })"#);
	let shaman = run(&own, &script, Opts { race: "Dwarf", faction: "Alliance", cls: "SHAMAN", level: 40, ready: vec![90300], ..Default::default() }).remove(0);
	assert_eq!(shaman, json!({ "plan": "Veyric Thunderhame", "guide": "Veyric Thunderhame", "ender": "Veyric Thunderhame" }), "an Alliance Shaman hands it in to Veyric");
	let horde = run(&own, &script, Opts { race: "Troll", cls: "SHAMAN", level: 40, ready: vec![90300], ..Default::default() }).remove(0);
	assert_eq!(horde, json!({ "plan": "Rau Cliffrunner", "guide": "Rau Cliffrunner", "ender": "Rau Cliffrunner" }), "the Horde keeps the page's Rau");
}

// #3041 (qqname), #3019: an ender who walks about. Nikova Raskol walks a round of Old Town, which the Codex has as
// several spawns, and the hand-in guide pointed at one of them as if she stood there. Here 90350 is turned in to
// a walker the Codex has at four spawns in the Undercity, 25 yd from their middle at 62,42.5: the turn-in goal
// gets her walk as its one spot, its point in the middle, and says she walks, as the guides' own steps do.
#[test]
fn a_hand_in_to_an_npc_who_walks_about_gets_her_walk_as_its_spot_and_says_so_3041() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let walk: Vec<Value> = [(60, 40), (64, 40), (64, 45), (60, 45)].iter().map(|&(x, y)| json!({ "map": 1458, "x": x, "y": y, "f": "e" })).collect();
	c["npcs"]["9013"] =
		json!({ "id": 9013, "name": "Walking Warden", "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false, "instance": null, "roles": [], "spawns": walk });
	c["quests"]["90350"] = json!({
		"id": 90350, "title": "The Color of Rot", "level": 25, "minLevel": 18, "faction": "H", "races": null, "classes": null,
		"start": { "npc": [9013], "object": [], "item": [] }, "end": { "npc": [9013], "object": [] },
		"objectives": [], "pre": [], "zone": 1458, "rewards": [], "choices": [], "preAny": [],
	});
	i["forever"]["quests"]["90350"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let script = k(r#"
local turnin
for _, s in ipairs(D.HandinGuide("{KEY}").steps) do
	for _, g in ipairs(s.goals) do if g.t == "turnin" and g.quest == 90350 then turnin = g end end
end
local sp = turnin.spots and turnin.spots[1]
emit({ turnin.npcName, turnin.x, turnin.y, turnin.spots and #turnin.spots or 0, sp and sp.x or false, sp and sp.y or false, sp and sp.r or false, turnin.note or false })"#);
	let out = run(&own, &script, Opts { level: 25, ready: vec![90350], ..Default::default() }).remove(0);
	assert_eq!(out, json!(["Walking Warden", 62, 42.5, 1, 62, 42.5, 25, "Walking Warden walks around here: look inside the circle on the map"]), "{out}");
}

// #1326 (TrustmeXD): The Glowing Shard (6981) drops inside Wailing Caverns, and its one quest-log line is to speak
// to Sputtervalve in Ratchet, after the run, before Falla Sagewind takes it. The Codex had no line for it, so the
// hand-in guide found it unfinished and left it out ("Not finished yet"). A quest whose open lines are all talks to
// an NPC outside is now handed in: a stop at that NPC (the talk goal on its line) before the turn-in, the
// follow-up taken there after. Here 90600 is that quest on the fixture's page, 90601 one whose open line is a kill
// outside (still unfinished: a kill is real work, not a hand-in errand). #3426: the Dungeons page's objective line
// reads the quest log's sentence once, "Speak with someone in Ratchet about the Glowing Shard", not "Speak with Speak
// with …" (the data keeps that sentence as the talk objective's text), on a client that has not seen Sputtervalve.
#[test]
fn a_dungeon_quest_whose_open_line_is_to_speak_to_an_npc_outside_is_handed_in_after_that_talk_1326_the_glowing_shard_and_sputtervalve() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9030"] = sideless_npc(9030, "Sputtervalve", 1413, 62, 37);
	c["npcs"]["9031"] = sideless_npc(9031, "Falla Sagewind", 1413, 48, 32);
	let quest = |id: i32, title: &str, start: Value, pre: &[i32], objectives: Value| {
		json!({
			"id": id, "title": title, "level": 26, "minLevel": 15, "faction": null, "races": null, "classes": null,
			"start": start, "end": { "npc": [9031], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1413, "rewards": [], "choices": [], "preAny": [],
		})
	};
	let by_item = json!({ "npc": [], "object": [], "item": [90620] });
	c["quests"]["90600"] =
		quest(90600, "The Glowing Shard", by_item.clone(), &[], json!([{ "type": "talk", "id": 9030, "count": 1, "text": "Speak with someone in Ratchet about the Glowing Shard" }]));
	c["quests"]["90601"] = quest(90601, "A Kill Left", by_item, &[], json!([{ "type": "kill", "id": 90621, "count": 1, "text": "Test Mob" }]));
	c["quests"]["90602"] = quest(90602, "In Nightmares", json!({ "npc": [9031], "object": [], "item": [] }), &[90600], json!([]));
	i["forever"]["quests"]["90600"] = json!({ "area": 209 });
	i["forever"]["quests"]["90601"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let script = k(r#"
local plan = D.HandinPlan("{KEY}")
local hand, unfinished, talk = {}, {}, false
for _, h in ipairs(plan.hand) do
	if h.quest.id >= 90600 then hand[#hand + 1] = h.quest.id end
end
for _, q in ipairs(plan.unfinished) do if q.id >= 90600 then unfinished[#unfinished + 1] = q.id end end
local steps = {}
for _, s in ipairs((D.HandinGuide("{KEY}") or { steps = {} }).steps) do
	local verbs = {}
	for _, g in ipairs(s.goals) do
		if g.quest and g.quest >= 90600 then verbs[#verbs + 1] = g.t .. ":" .. g.quest end
		if g.t == "talk" then talk = { npc = g.npc, name = g.npcName, oi = g.oi, map = g.map, x = g.x, y = g.y } end
	end
	if #verbs > 0 then steps[#steps + 1] = s.title .. " " .. table.concat(verbs, " ") end
end
emit({ hand = hand, unfinished = unfinished, steps = steps, talk = talk, line = D.ObjectiveText(D.Quest("{KEY}", 90600)) or false })"#);

	let open = run(&own, &script, Opts { at: Some(BARRENS), log: vec![1013, 90600, 90601], ..Default::default() }).remove(0);
	assert_eq!(open["hand"], json!([90600]), "the shard is handed in though its talk line is open");
	assert_eq!(open["unfinished"], json!([90601]), "a kill left outside is still unfinished");
	assert_eq!(
		open["steps"],
		json!(["Sputtervalve talk:90600", "Falla Sagewind turnin:90600 accept:90602 turnin:90602"]),
		"Sputtervalve first, then Falla Sagewind for the hand-in and the follow-up, a delivery to her handed in on the spot (#1748)"
	);
	assert_eq!(open["talk"], json!({ "npc": 9030, "name": "Sputtervalve", "oi": 1, "map": 1413, "x": 62, "y": 37 }), "the talk goal is counted by the quest's first line, the arrow on Sputtervalve");
	assert_eq!(open["line"], "Speak with someone in Ratchet about the Glowing Shard", "the Dungeons page's objective line reads once (#3426)");

	// Spoken to already: the line is done and the quest ready, so the guide goes straight to Falla Sagewind.
	let ready = run(&own, &script, Opts { at: Some(BARRENS), ready: vec![90600], ..Default::default() }).remove(0);
	assert_eq!(ready["hand"], json!([90600]));
	assert_eq!(ready["steps"], json!(["Falla Sagewind turnin:90600 accept:90602 turnin:90602"]), "no talk left");
}

// #3084 (Olivia, Maraudon's hand-in guide): after the run, Rot and Regret's vial line is done and its other line,
// "Woodwyrd extinguished", is an event the Codex places out in Shen'dralas, by the Woodwyrd who takes the quest. The
// hand-in guide knew only talks before a hand-in, so it listed the quest as "Not finished yet". An open event line
// the Codex places on the continent of the quest's turn-in is now a goal at its place, read by that line, before
// the turn-in. Here 90603 is that quest; 90604's event lies on another continent (still unfinished).
#[test]
fn a_dungeon_quest_whose_open_line_is_a_placed_event_outside_is_led_there_before_the_hand_in_3084_rot_and_regret() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9031"] = sideless_npc(9031, "Woodwyrd", 1413, 48, 32);
	let quest = |id: i32, title: &str, event: Value| {
		json!({
			"id": id, "title": title, "level": 49, "minLevel": 40, "faction": null, "races": null, "classes": null,
			"start": { "npc": [9031], "object": [], "item": [] }, "end": { "npc": [9031], "object": [] },
			"objectives": [{ "type": "item", "id": 90630, "count": 1, "text": "Vial of Earth Song Water" }, event],
			"pre": [], "zone": 1413, "rewards": [], "choices": [], "preAny": [],
		})
	};
	c["quests"]["90603"] = quest(90603, "Rot and Regret", json!({ "type": "event", "id": null, "count": 1, "text": "Woodwyrd extinguished", "map": 1413, "x": 55, "y": 40 }));
	c["quests"]["90604"] = quest(90604, "Far Away", json!({ "type": "event", "id": null, "count": 1, "text": "Something far away", "map": 1458, "x": 50, "y": 50 }));
	i["forever"]["quests"]["90603"] = json!({ "area": 209 });
	i["forever"]["quests"]["90604"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let script = k(r#"
for _, q in ipairs({ 90603, 90604 }) do stub.world.onQuest(q, { { required = 1, fulfilled = 1 }, 1 }) end
local plan = D.HandinPlan("{KEY}")
local hand, unfinished, event = {}, {}, false
for _, h in ipairs(plan.hand) do if h.quest.id >= 90603 then hand[#hand + 1] = h.quest.id end end
for _, q in ipairs(plan.unfinished) do if q.id >= 90603 then unfinished[#unfinished + 1] = q.id end end
local steps = {}
for _, s in ipairs((D.HandinGuide("{KEY}") or { steps = {} }).steps) do
	local verbs = {}
	for _, g in ipairs(s.goals) do
		if g.quest and g.quest >= 90603 then verbs[#verbs + 1] = g.t .. ":" .. g.quest end
		if g.t == "kill" and g.quest == 90603 then event = { logLine = g.logLine, target = g.target, oi = g.oi, map = g.map, x = g.x, y = g.y } end
	end
	if #verbs > 0 then steps[#steps + 1] = s.title .. " " .. table.concat(verbs, " ") end
end
emit({ hand = hand, unfinished = unfinished, steps = steps, event = event })"#);

	let out = run(&own, &script, Opts { at: Some(BARRENS), log: vec![1013], ..Default::default() }).remove(0);
	assert_eq!(out["hand"], json!([90603]), "Rot and Regret is handed in though its event line is open");
	assert_eq!(out["unfinished"], json!([90604]), "an event on another continent than the turn-in stays unfinished");
	assert_eq!(out["steps"], json!(["Woodwyrd extinguished kill:90603", "Woodwyrd turnin:90603"]), "the event's place first, then the Woodwyrd");
	assert_eq!(out["event"], json!({ "logLine": true, "target": "Woodwyrd extinguished", "oi": 2, "map": 1413, "x": 55, "y": 40 }), "read by the quest's second line, the arrow on the event's place");
}

// #2118 (Fyurie, Uldaman's hand-in guide, a level 45 Warrior): after Uldaman Reagent Run the guide sent the player to
// take Badlands Reagent Run II from Ghak Healtouch, who never offered it: it is for alchemists (the quest database's
// skill line 171), and the follow-up check knew only faction, race, class and level. A quest that asks for a
// profession the character has not learned is not theirs to take (Lookup.QuestBlock "profession"): no accept in
// the hand-in guide. An alchemist still gets it.
#[test]
fn a_follow_up_that_asks_for_a_profession_the_character_has_not_learned_is_not_offered_after_the_hand_in_2118() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9040"] = sideless_npc(9040, "Ghak Healtouch", 1413, 48, 32);
	let quest = |id: i32, title: &str, pre: &[i32]| {
		json!({
			"id": id, "title": title, "level": 26, "minLevel": 15, "faction": null, "races": null, "classes": null,
			"start": { "npc": [9040], "object": [], "item": [] }, "end": { "npc": [9040], "object": [] },
			"objectives": [], "pre": pre, "zone": 1413, "rewards": [], "choices": [], "preAny": [],
		})
	};
	c["quests"]["90700"] = quest(90700, "Reagent Run", &[]);
	c["quests"]["90701"] = quest(90701, "Reagent Run II", &[90700]);
	i["forever"]["quests"]["90700"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	// Layout: title, level, minLevel, races, classes, faction, start, finish, startItem, pre, excl, objectives, zone,
	// events, skill.
	let records = format!(
		"{}\nAddRecords(\"quests\", {{ [90701] = {{ \"Reagent Run II\", 26, 15, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, 171 }} }})\nPolestar.QuestDB.SetMeta({{}})\n",
		forge_addontest::questdb::ADD_RECORDS_LUA
	);
	let script = |learn: &str| {
		format!(
			"{records}{learn}\n{}",
			k(r#"
local ups = {}
for _, f in ipairs(D.HandinFollowUps(D.HandinPlan("{KEY}"))) do ups[#ups + 1] = f.rec.id end
local accepts = {}
for _, s in ipairs((D.HandinGuide("{KEY}") or { steps = {} }).steps) do
	for _, g in ipairs(s.goals) do if g.t == "accept" then accepts[#accepts + 1] = g.quest end end
end
local why, text = Polestar.Lookup.QuestBlock(Polestar.Codex.Quest(90701), Polestar.Lookup.PlayerInfo())
emit({ ups = ups, accepts = accepts, why = why or false, text = text or false })"#)
		)
	};
	let warrior = run(&own, &script(""), Opts { at: Some(BARRENS), ready: vec![90700], questdb: true, ..Default::default() }).remove(0);
	// An empty Lua table reaches the test as an object.
	assert_eq!(warrior, json!({ "ups": {}, "accepts": {}, "why": "profession", "text": "Requires Alchemy" }), "no Alchemy: not offered");
	let alchemist = run(&own, &script(r#"stub.world.learnSkill(171, "Alchemy", 210, 225)"#), Opts { at: Some(BARRENS), ready: vec![90700], questdb: true, ..Default::default() }).remove(0);
	assert_eq!(alchemist["ups"], json!([90701]), "an alchemist is offered it: {alchemist}");
	assert_eq!(alchemist["accepts"], json!([90701]));
	assert_eq!(alchemist["why"], json!(false));
}

// The dungeons' profession quests (The Spectral Chalice in Blackrock Depths for miners, The Demon Forge and
// Snakestone of the Shadow Huntress in Blackrock Spire and Sweet Serenity and Corruption in Stratholme for
// blacksmiths): the pick-up guide took them for every character, though only one with that profession is
// offered them. A page quest that asks for a profession the character has not learned is not theirs to take
// (Lookup.QuestBlock "profession", as the follow-ups of #2118): not picked up; a blacksmith still picks it up.
#[test]
fn a_page_quest_that_asks_for_a_profession_the_character_has_not_learned_is_not_picked_up() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9045"] = sideless_npc(9045, "Lorax", 1413, 48, 32);
	c["quests"]["90710"] = page_quest(90710, "The Demon Forge", Value::Null, 9045, 9045);
	c["quests"]["90710"]["xp"] = json!(2500);
	i["forever"]["quests"]["90710"] = json!({ "area": 209, "xp": 2500 });
	let own = pack_of(&c, &i);
	// Layout: title, level, minLevel, races, classes, faction, start, finish, startItem, pre, excl, objectives, zone,
	// events, skill.
	let records = format!(
		"{}\nAddRecords(\"quests\", {{ [90710] = {{ \"The Demon Forge\", 24, 18, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, 164 }} }})\nPolestar.QuestDB.SetMeta({{}})\n",
		forge_addontest::questdb::ADD_RECORDS_LUA
	);
	let warlock = run(&own, &format!("{records}{}", k(TAKE)), Opts { questdb: true, ..Default::default() }).remove(0);
	assert!(!takes(&warlock, 90710), "no Blacksmithing: not picked up: {}", warlock["take"]);
	let smith = run(&own, &format!("{records}stub.world.learnSkill(164, \"Blacksmithing\", 210, 225)\n{}", k(TAKE)), Opts { questdb: true, ..Default::default() }).remove(0);
	assert!(takes(&smith, 90710), "a blacksmith picks it up: {}", smith["take"]);
}

// #2752 (found while triaging #2746): the profession check asked only whether the character has the profession, never
// the rank the quest needs, so a blacksmith below 250 was still sent to Kilram for Snakestone of the Shadow Huntress
// (5306), which needs Blacksmithing 250 (the quest data and the Forever world database agree). The Codex carries the
// rank (`l164,250`): below it the quest is not picked up and its line says the rank; at it, it is picked up.
#[test]
fn a_page_quest_is_not_picked_up_below_the_profession_rank_it_needs_2752_snakestone_of_the_shadow_huntress() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9046"] = sideless_npc(9046, "Kilram", 1413, 48, 32);
	c["quests"]["90711"] = page_quest(90711, "Snakestone of the Shadow Huntress", Value::Null, 9046, 9046);
	c["quests"]["90711"]["xp"] = json!(2500);
	c["quests"]["90711"]["skill"] = json!(164);
	c["quests"]["90711"]["skillLevel"] = json!(250);
	i["forever"]["quests"]["90711"] = json!({ "area": 209, "xp": 2500 });
	let own = pack_of(&c, &i);
	let at = |learn: &str| {
		let script = format!(
			"{learn}\n{}\nlocal why, text = Polestar.Lookup.QuestBlock(Polestar.Codex.Quest(90711), Polestar.Lookup.PlayerInfo())\nemit({{ why = why or false, text = text or false }})",
			k(TAKE)
		);
		run(&own, &script, Opts::default())
	};
	let smith = |rank: i32| at(&format!("stub.world.learnSkill(164, \"Blacksmithing\", {rank}, 300)"));
	let below = smith(210);
	assert!(!takes(&below[0], 90711), "Blacksmithing 210: not picked up: {}", below[0]["take"]);
	assert_eq!(below[1], json!({ "why": "profession", "text": "Requires Blacksmithing 250" }));
	let none = at("");
	assert!(!takes(&none[0], 90711), "no Blacksmithing: not picked up: {}", none[0]["take"]);
	assert_eq!(none[1], json!({ "why": "profession", "text": "Requires Blacksmithing 250" }));
	let master = smith(250);
	assert!(takes(&master[0], 90711), "Blacksmithing 250: picked up: {}", master[0]["take"]);
	assert_eq!(master[1], json!({ "why": false, "text": false }));
}

/// #2439's page: Blueleaf Tubers (90730) from Mebok in Ratchet, its crate (8100) from an object at his feet, a far
/// item (8101) and the tubers (8102, found inside).
fn blueleaf_pack() -> CodexPack {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9070"] = sideless_npc(9070, "Mebok", 1421, 60, 40);
	let object = |id: i32, name: &str, x: f64, y: f64| json!({ "id": id, "name": name, "spawns": [{ "map": 1421, "x": x, "y": y, "f": "e" }] });
	c["objects"]["6100"] = object(6100, "Crate with Holes", 60.2, 40.1);
	c["objects"]["6101"] = object(6101, "Far Crate", 70.0, 40.0);
	let item = |id: i32, name: &str, object: i32| json!({ "id": id, "name": name, "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [{ "type": "object", "object": object, "chance": 100.0 }] });
	c["items"]["8100"] = item(8100, "Crate With Holes", 6100);
	c["items"]["8101"] = item(8101, "Far Thing", 6101);
	c["items"]["8102"] = json!({ "id": 8102, "name": "Blueleaf Tuber", "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [] });
	c["quests"]["90730"] = page_quest(90730, "Blueleaf Tubers", Value::Null, 9070, 9070);
	c["quests"]["90730"]["xp"] = json!(2000);
	c["quests"]["90730"]["objectives"] = json!([
		{ "type": "item", "id": 8102, "count": 6, "text": "Blueleaf Tuber" },
		{ "type": "item", "id": 8100, "count": 1, "text": "Crate With Holes" },
		{ "type": "item", "id": 8101, "count": 1, "text": "Far Thing" },
	]);
	i["forever"]["quests"]["90730"] = json!({ "area": 209, "xp": 2000 });
	pack_of(&c, &i)
}

// #2439 (Onrevax, Razorfen Kraul's pick-up guide): Blueleaf Tubers asks for a Crate with Holes, the Snufflenose
// Owner's Manual and a Snufflenose Command Stick, each taken from an object at Mebok Mizzyrix's feet in Ratchet
// (65 people's recordings tick those lines there), and the guide only said to take the quest, so players went into
// the dungeon without them. An item objective of a page quest whose item comes from an object at the giver (within
// a few yards) is collected in the giver's step, right after the accept; one found inside the dungeon is not. One
// from an object farther off out in the world is work before the way in (#4379): a step of its own after the accept.
#[test]
fn the_items_a_page_quest_needs_from_objects_at_its_giver_are_collected_with_the_accept_2439_blueleaf_tubers() {
	let own = blueleaf_pack();
	let out = run(
		&own,
		&k(r#"
local out = {}
for _, s in ipairs((D.PickupGuide("{KEY}") or { steps = {} }).steps) do
	local verbs = {}
	for _, g in ipairs(s.goals) do
		if (g.t == "accept" and g.quest == 90730) or (g.t == "collect" and g.quest == 90730) then
			verbs[#verbs + 1] = g.t .. ":" .. (g.item or g.quest) .. (g.x and ("@" .. g.x) or "")
		end
	end
	if #verbs > 0 then out[#out + 1] = table.concat(verbs, " ") end
end
emit(out)"#),
		Opts::default(),
	)
	.remove(0);
	assert_eq!(out, json!(["accept:90730@60 collect:8100@60.2", "collect:8101@70"]), "the crate at the giver's feet with the accept, not the tubers inside; the far crate a step of its own");
}

// #4042 (Iriael, Razorfen Kraul's pick-up guide): with Blueleaf Tubers taken long before, the guide only named it as
// in the log, so the crate, manual and stick stayed in Ratchet; with every quest of the page in the log the page
// had nothing to pick up at all. A quest in the log whose items at its giver are not in the bags gets that giver's
// stop with the items and no accept, the guide is built for it alone too, and once the bags hold them (or the
// quest is ready to hand in) it goes.
#[test]
fn a_quest_in_the_log_whose_items_at_its_giver_are_not_in_the_bags_gets_that_stop_4042_blueleaf_tubers() {
	let own = blueleaf_pack();
	let script = k(r#"
local function guide()
	local def, why = D.PickupGuide("{KEY}")
	local out = {}
	for _, s in ipairs(def and def.steps or {}) do
		local verbs = {}
		for _, g in ipairs(s.goals) do
			-- The far crate out in the world is work of its own (#4379, pinned above), not this stop's.
			if g.quest == 90730 and g.item ~= 8101 then verbs[#verbs + 1] = g.t .. ":" .. (g.item or g.quest) end
		end
		if #verbs > 0 then out[#out + 1] = s.title .. " " .. table.concat(verbs, " ") end
	end
	return { why = why or false, steps = table.concat(out, " | "), fetch = #D.PickupPlan("{KEY}").fetch }
end
emit(guide())
stub.world.addItem(8100, 1)
emit(guide())"#);
	let alone = run(&own, &script, Opts { done: vec![1098, 1740, 1014, 1016], log: vec![1013, 90730], ..Default::default() });
	assert_eq!(alone[0], json!({ "why": false, "steps": "Mebok collect:8100", "fetch": 1 }), "every quest in the log: a guide to the crate");
	assert_eq!(alone[1], json!({ "why": false, "steps": "", "fetch": 0 }), "the crate in the bags: its stop goes (the far crate's own step stays)");
	let with_takes = run(&own, &script, Opts { log: vec![1013, 90730], ..Default::default() });
	assert_eq!(with_takes[0]["steps"], json!("Mebok collect:8100"), "among the quests to take: the stop, no accept");
	assert_eq!(with_takes[1]["steps"], json!(""), "the crate in the bags: no stop");
	let ready = run(&own, &script, Opts { done: vec![1098, 1740, 1014, 1016], log: vec![1013], ready: vec![90730], ..Default::default() });
	assert_eq!(ready[0], json!({ "why": "nothing", "steps": "", "fetch": 0 }), "ready to hand in: no items needed");
}

// #2092 (Fyurie, Uldaman's pick-up guide): Indurium Ore pays six silver, no experience and no item, and the guide
// reached it through the chain before it (Keeping Pace and Rizzle's Schematics at the Mirage Raceway, the step of
// #2091). A page quest whose only reward is money is never picked up, nor the quests before it; one that pays
// experience is.
#[test]
fn a_page_quest_that_pays_only_money_is_not_picked_up_nor_the_chain_before_it_2092_indurium_ore() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9050"] = sideless_npc(9050, "Pozzik", 1421, 60, 40);
	c["quests"]["90800"] = page_quest(90800, "Ore for Silver", Value::Null, 9050, 9050);
	c["quests"]["90800"]["pre"] = json!([90802]);
	c["quests"]["90802"] = page_quest(90802, "Keeping Up", Value::Null, 9050, 9050);
	c["quests"]["90802"]["xp"] = json!(1650);
	c["quests"]["90801"] = page_quest(90801, "Ore for Experience", Value::Null, 9050, 9050);
	c["quests"]["90801"]["xp"] = json!(2500);
	i["forever"]["quests"]["90800"] = json!({ "area": 209, "pre": [90802], "rewards": { "money": 600 } });
	i["forever"]["quests"]["90801"] = json!({ "area": 209, "xp": 2500, "rewards": { "money": 600 } });
	let own = pack_of(&c, &i);
	let warlock = run(&own, &k(TAKE), Opts::default()).remove(0);
	assert!(!takes(&warlock, 90800), "money only: not picked up: {}", warlock["take"]);
	let accepts = warlock["accepts"].as_array().unwrap();
	assert!(!accepts.iter().any(|q| *q == 90800 || *q == 90802), "nor the quest before it: {accepts:?}");
	assert!(takes(&warlock, 90801), "experience: picked up: {}", warlock["take"]);
}

#[test]
fn pickup_opens_the_guide_in_a_new_tab_and_it_plays_to_the_end_the_giver_link_points_at_the_first_prerequisite_still_to_do() {
	let pack = default_pack();
	let script = k(r#"
local before = #Polestar.Engine.GetTabs()
local function target(id)
	local p, label, first, turnIn = D.GiverTarget("{KEY}", id)
	return { p and p.map or false, label or false, first or false, turnIn or false }
end
local links = { arugal = target(1014), orb = target(1740) }
local id, why = D.PickUp("{KEY}")
emit({ id = id or false, why = why or false, tabs = tabIds(), before = before, active = Polestar.Engine.GetGuide() and Polestar.Engine.GetGuide().id or false })
stub.world.accept(1010, { 1 })
links.arugalAfter = target(1014)
stub.world.abandon(1010)
emit(links)
stub.advance(0.6)
{SIMULATE}"#)
	.replace("{SIMULATE}", SIMULATE.as_str());
	let r = run(&pack, &script, Opts::default());
	let (opened, links, out) = (&r[0], &r[1], &r[2]);
	assert_eq!(opened["id"], GID, "built ({})", js(&opened["why"]));
	assert_eq!(opened["active"], GID);
	assert_eq!(links["arugal"], json!([1458, "Bethor Iceshard", "Orders from the Undercity", false]), "Arugal Must Die: Bethor's errand comes first");
	assert_eq!(links["arugalAfter"], json!([1421, "Apothecary Renferrel", "Orders from the Undercity", true]), "in the log: where it is turned in");
	assert_eq!(links["orb"], json!([1413, "Doan Karhan", false, false]), "no prerequisite: the giver");
	assert!(!truthy(&out["stuck"]), "stuck: {}", out["stuck"]);
	assert_eq!(out["done"], true);
	assert_eq!(out["missing"], json!({}), "every accept and turn-in has a location");
	assert_eq!(out["visited"], from_undercity().len() as i32);
	let tabs = opened["tabs"].as_array().unwrap();
	assert_eq!(json!([tabs.len(), tabs[tabs.len() - 1]]), json!([opened["before"].as_i64().unwrap() + 1, GID]), "in a new tab of its own");
}

// #1406 (In0k: Gryan Stoutmantle did not offer The Defias Brotherhood): the accepts carry their quests'
// prerequisites, so when the step that does one is skipped, the accept after it says why and the guide moves
// on, instead of sending the player to a giver who does not offer it. Skipping Bethor's errand leaves The
// Dalaran Inquiry without its Horde prerequisite (the Alliance's Word from Dalaran is not named) and Arugal Must
// Die without The Dalaran Inquiry.
#[test]
fn an_accept_whose_prerequisite_step_was_skipped_says_what_it_requires_and_the_guide_moves_on_1406() {
	let pack = default_pack();
	let out = run(
		&pack,
		&k(r#"
D.PickUp("{KEY}")
local E = Polestar.Engine
Polestar.Set("behavior.autoAccept", false)
stub.advance(0.25)
local function marks(i)
	local out = {}
	for g, v in ipairs(E.GetStepView(i).goals) do out[g] = v.status .. ":" .. tostring(v.unavailableText) end
	return out
end
local g = E.GetGuide()
-- The steps by what they do: Bethor's accept, the Inquiry's, Arugal Must Die's, Doan Karhan's.
local at = {}
for i, s in ipairs(g.steps) do
	for gi, goal in ipairs(s.goals) do
		if goal.t == "accept" and not at[goal.quest] then at[goal.quest] = { i, gi } end
	end
end
local inquiry, arugal = g.steps[at[1011][1]].goals[at[1011][2]], g.steps[at[1014][1]].goals[at[1014][2]]
local r = {
	inquiry = { inquiry.quest, inquiry.pre or false, inquiry.preAll or false },
	arugal = { arugal.quest, arugal.pre or false, arugal.preAll or false, arugal.preTitles and arugal.preTitles[1011] or false },
	before = { E.GetStepIndex() == at[1010][1], marks(at[1014][1])[at[1014][2]] },
}
E.Skip()
stub.advance(0.25)
r.after = { E.GetStepIndex() == at[1740][1], marks(at[1011][1])[at[1011][2]], marks(at[1014][1])[at[1014][2]] }
emit(r)"#),
		Opts::default(),
	)
	.remove(0);
	assert_eq!(out["inquiry"], json!([1011, [1010], false]), "one of 1009 and 1010: the Horde's, the Alliance's left out");
	assert_eq!(out["arugal"], json!([1014, false, [1011], "The Dalaran Inquiry"]));
	assert_eq!(out["before"], json!([true, "pending:nil"]), "while the route still brings it, the accept waits its turn");
	assert_eq!(
		out["after"],
		json!([true, "skipped:Requires “Orders from the Undercity” first", "skipped:Requires “The Dalaran Inquiry” first"]),
		"Bethor's step skipped: the accepts after it say why, and the guide goes on to Doan Karhan"
	);
}

// #3370: an accept the pick-up guide takes before the character reaches its level (the page's button takes what the
// dungeon's lowest level opens: The Orb of Soran'ruk, from level 20, for a level 19 at Shadowfang Keep, 22-30) is no
// task on its step until that level (the goal carries the quest's level, so the guide never sends the player to a
// giver who does not offer it yet); the level-up brings it back.
#[test]
fn an_accept_above_the_character_s_level_waits_on_its_step_until_the_level_up_3370() {
	let pack = default_pack();
	let out = run(
		&pack,
		&k(r#"
D.PickUp("{KEY}")
local E = Polestar.Engine
Polestar.Set("behavior.autoAccept", false)
stub.advance(0.25)
local g = E.GetGuide()
local at
for i, s in ipairs(g.steps) do
	for gi, goal in ipairs(s.goals) do
		if goal.t == "accept" and goal.quest == 1740 then at = { i, gi } end
	end
end
local function mark()
	local v = E.GetStepView(at[1]).goals[at[2]]
	return v.status .. ":" .. tostring(v.unavailableText)
end
local r = { minLevel = g.steps[at[1]].goals[at[2]].minLevel, below = mark() }
stub.world.setLevel(20)
stub.advance(0.25)
r.at = mark()
emit(r)"#),
		Opts { level: 19, ..Default::default() },
	)
	.remove(0);
	assert_eq!(out["minLevel"], 20, "the accept carries the level its quest is offered from");
	assert_eq!(out["below"], "na:nil", "below its level it is no task");
	assert_eq!(out["at"], "pending:nil", "level 20: the accept is open");
}

#[test]
fn the_tab_survives_reload_rebuilt_before_the_engine_reopens_it_in_the_same_route_without_a_position() {
	let pack = default_pack();
	let first = run(
		&pack,
		&k(r#"
D.PickUp("{KEY}")
local s = Polestar.CharState()
emit({ tabs = s.tabs, order = s.dungeonPickup and s.dungeonPickup["{KEY}"] or false, steps = describe(Polestar.Guides.Get("{GID}")) })"#),
		Opts::default(),
	)
	.remove(0);
	assert!(first["order"].as_array().is_some_and(|a| !a.is_empty()), "the route is kept");
	let saved = format!(
		"PolestarCharDB = {{ schema = 1, tabs = {}, activeTab = {}, dungeonPickup = {{ [{}] = {} }} }}",
		lua_value(&first["tabs"]),
		first["tabs"].as_array().unwrap().len(),
		serde_json::to_string(KEY).unwrap(),
		lua_value(&first["order"])
	);
	let after = run(
		&pack,
		&k(r#"emit({ tabs = tabIds(), active = Polestar.Engine.GetGuide() and Polestar.Engine.GetGuide().id or false, steps = describe(Polestar.Guides.Get("{GID}")) })"#),
		Opts { at: None, saved: Some(saved), ..Default::default() },
	)
	.remove(0);
	assert_eq!(after["tabs"], first["tabs"]);
	assert_eq!(after["active"], GID);
	assert_eq!(after["steps"], first["steps"]);
	assert_eq!(after["steps"], json!(from_undercity()));
}

// #4993: on cold login the client can supply the player position only when the world opens.
#[test]
fn restored_pickup_route_uses_the_login_position_4993() {
	let pack = default_pack();
	let first = run(
		&pack,
		&k(r#"
assert(D.PickUp("{KEY}"))
emit(Polestar.CharState().dungeonPickup["{KEY}"])"#),
		Opts::default(),
	)
	.remove(0);
	let saved = format!("PolestarCharDB = {{ schema = 1, tabs = {{ {GID:?} }}, activeTab = 1, dungeonPickup = {{ [{KEY:?}] = {} }} }}", lua_value(&first));
	let [map, x, y] = BARRENS;
	let cold = format!(
		r#"{saved}
local fire = stub.fire
stub.fire = function(event, ...)
	if event == "PLAYER_ENTERING_WORLD" then stub.world.moveTo({map}, {x}, {y}) end
	return fire(event, ...)
end"#
	);
	let script = r#"local g = Polestar.Engine.GetGuide()
emit({ tabs = tabIds(), active = g and g.id or false, steps = describe(g) })"#;
	let login = run(&pack, script, Opts { at: None, saved: Some(cold), ..Default::default() }).remove(0);
	let reload = run(&pack, script, Opts { at: Some(BARRENS), saved: Some(saved), ..Default::default() }).remove(0);
	assert_eq!(reload, json!({ "tabs": [GID], "active": GID, "steps": barrens_first() }));
	assert_eq!(login, reload, "the route plans from the Barrens on both cold login and reload");
}

#[test]
fn nothing_left_to_pick_up_pickup_says_so_and_builds_no_guide() {
	let pack = default_pack();
	let out = run(
		&pack,
		&k(r#"
local before = tabIds()
local id, why = D.PickUp("{KEY}")
emit({ id = id or false, why = why or false, guide = Polestar.Guides.Get("{GID}") ~= nil, same = #tabIds() == #before, carried = #D.PickupPlan("{KEY}").carried })"#),
		Opts { done: vec![1098, 1740, 1014, 1016], log: vec![1013], ..Default::default() },
	)
	.remove(0);
	assert_eq!(out, json!({ "id": false, "why": "nothing", "guide": false, "same": true, "carried": 1 }));
}

#[test]
fn a_follow_up_of_a_dungeon_quest_is_picked_up_once_that_quest_is_done() {
	let pack = default_pack();
	let out = run(&pack, &k(r#"emit(describe(D.PickupGuide("{KEY}")))"#), Opts { done: vec![1098, 1740, 1014], log: vec![1013], ..Default::default() }).remove(0);
	assert_eq!(out, json!([{ "title": "Dalar Dawnweaver", "goals": "accept:1016" }, one_at_a_time()[3]]));
}

#[test]
fn a_breadcrumb_is_not_picked_up_once_the_quest_it_leads_to_is_turned_in_or_in_the_log_368_rawbowke_klockmort_s_essentials_after_essential_artificials() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let quest = |id: i32, title: &str, giver: i32| {
		json!({
			"id": id, "title": title, "level": 25, "minLevel": 18, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [giver], "object": [], "item": [] }, "end": { "npc": [6247], "object": [] },
			"objectives": [], "pre": [], "zone": 1458, "rewards": [], "choices": [], "preAny": [],
		})
	};
	// Two breadcrumbs to Doan Karhan's The Orb of Soran'ruk (1740): one naming it as its breadcrumbFor, one only
	// named by 1740's own `breadcrumbs`.
	c["quests"]["90300"] = quest(90300, "Doan's Summons", 2934);
	c["quests"]["90301"] = quest(90301, "Word for Doan", 1498);
	i["forever"]["quests"]["90300"] = json!({ "area": 209, "breadcrumbFor": 1740 });
	i["forever"]["quests"]["90301"] = json!({ "area": 209 });
	i["forever"]["quests"]["1740"]["breadcrumbs"] = json!([90301]);
	let own = pack_of(&c, &i);
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local take = {}
for k, t in ipairs(plan.take) do take[k] = t.quest.id end
table.sort(take)
local closedBy = {}
for _, s in ipairs((D.PickupGuide("{KEY}") or { steps = {} }).steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "accept" and g.quest >= 90300 then closedBy[tostring(g.quest)] = table.concat(g.closedBy or {}, ",") end
	end
end
emit({ take = take, closedBy = closedBy })"#);
	let open = run(&own, &script, Opts::default()).remove(0);
	// Each is handed in to Doan on the way, before his quest is taken: the game holds it back while one is in the
	// log (#2046).
	assert_eq!(open["take"], json!([1014, 1740]), "Doan's quest not taken yet: its breadcrumbs are offered, on its way");
	assert_eq!(open["closedBy"], json!({ "90300": "1740", "90301": "1740" }), "each accept knows the quest that closes it, so the Engine passes it once that is taken");
	let turned_in = run(&own, &script, Opts { done: vec![1098, 1740], ..Default::default() }).remove(0);
	assert_eq!(turned_in["take"], json!([1014]), "Doan's quest turned in: no giver offers its breadcrumbs any more");
	let carried = run(&own, &script, Opts { log: vec![1013, 1740], ..Default::default() }).remove(0);
	assert_eq!(carried["take"], json!([1014]), "Doan's quest in the log: neither");
}

// Players' recordings: the game holds a breadcrumb's target back while the breadcrumb is in the log (The Forgotten
// Pools refused to 12 people while The Barrens Oases was in their log, offered to 30 who never had it). The Gnomeregan
// guide took The Day After and then asked Ozzie Togglevolt for Gnogaine (#2046). A breadcrumb the plan takes, or one
// in the log, goes on its target's way: handed in right before the target's accept.
#[test]
fn a_breadcrumb_the_pick_up_takes_or_carries_is_handed_in_before_the_quest_it_leads_to_2046_gnogaine_after_the_day_after() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, x: i32| {
		json!({
			"id": id, "name": name, "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": x, "y": x, "f": "e" }],
		})
	};
	c["npcs"]["90910"] = npc(90910, "Gnoarn", 30);
	c["npcs"]["90911"] = npc(90911, "Ozzie Togglevolt", 40);
	let quest = |id: i32, title: &str, giver: i32, objectives: Value| {
		json!({
			"id": id, "title": title, "level": 25, "minLevel": 18, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [giver], "object": [], "item": [] }, "end": { "npc": [90911], "object": [] },
			"objectives": objectives, "pre": [], "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	c["quests"]["90900"] = quest(90900, "The Day After", 90910, json!([]));
	c["quests"]["90901"] = quest(90901, "Gnogaine", 90911, json!([{ "type": "kill", "id": 90920, "count": 1, "text": "Irradiated Pillager" }]));
	i["forever"]["quests"]["90900"] = json!({ "area": 209, "breadcrumbFor": 90901 });
	i["forever"]["quests"]["90901"] = json!({ "area": 209, "breadcrumbs": [90900] });
	let own = pack_of(&c, &i);
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local take, pre, carried = {}, {}, {}
for _, t in ipairs(plan.take) do
	take[#take + 1] = t.quest.id
	if t.quest.id == 90901 then for _, r in ipairs(t.pre) do pre[#pre + 1] = r.id end end
end
table.sort(take)
for _, pq in ipairs(plan.carried) do carried[#carried + 1] = pq.id end
local steps = {}
for _, s in ipairs((D.PickupGuide("{KEY}") or { steps = {} }).steps) do
	local verbs = {}
	for _, g in ipairs(s.goals) do
		if g.quest and g.quest >= 90900 and (g.t == "accept" or g.t == "turnin") then verbs[#verbs + 1] = g.t .. ":" .. g.quest end
	end
	if #verbs > 0 then steps[#steps + 1] = table.concat(verbs, " ") end
end
emit({ take = take, pre = pre, carried = carried, steps = steps })"#);
	let open = run(&own, &script, Opts { done: vec![1098], ..Default::default() }).remove(0);
	assert!(takes(&open, 90901) && !takes(&open, 90900), "the breadcrumb is no take of its own: {}", open["take"]);
	assert_eq!(open["pre"], json!([90900]), "it is on Gnogaine's way");
	assert_eq!(open["steps"], json!(["accept:90900 turnin:90900 accept:90901"]), "handed in to Ozzie before Gnogaine is asked for, on one step");
	// Already in the log: handed in first, not carried into the run.
	let carried = run(&own, &script, Opts { done: vec![1098], log: vec![1013, 90900], ..Default::default() }).remove(0);
	assert_eq!(carried["pre"], json!([90900]));
	assert!(!carried["carried"].as_array().unwrap().iter().any(|x| *x == 90900), "not carried: {}", carried["carried"]);
	let last = carried["steps"].as_array().unwrap().last().and_then(|s| s.as_str()).unwrap_or_default().to_string();
	assert!(last.ends_with("accept:90901"), "Gnogaine taken last: {}", carried["steps"]);
	assert!(carried["steps"].as_array().unwrap().iter().any(|s| s.as_str().unwrap().contains("turnin:90900")), "handed in first: {}", carried["steps"]);
}

/// A quest of the fixture's page (area 209: Shadowfang Keep) in the Codex shape.
fn page_quest(id: i32, title: &str, faction: Value, giver: i32, ender: i32) -> Value {
	json!({
		"id": id, "title": title, "level": 24, "minLevel": 18, "faction": faction, "races": null, "classes": null,
		"start": { "npc": [giver], "object": [], "item": [] }, "end": { "npc": [ender], "object": [] },
		"objectives": [], "pre": [], "zone": 1421, "rewards": [], "choices": [], "preAny": [],
	})
}

/// An NPC of no faction (the Argent Dawn's, friendly to both sides) at a point of the fixture's maps.
fn sideless_npc(id: i32, name: &str, map: i32, x: i32, y: i32) -> Value {
	json!({ "id": id, "name": name, "level": 30, "levelMax": null, "faction": null, "rare": false, "elite": false, "boss": false, "instance": null, "roles": [], "spawns": [{ "map": map, "x": x, "y": y, "f": "e" }] })
}

const TAKE: &str = r#"
local plan = D.PickupPlan("{KEY}")
local take = {}
for i, t in ipairs(plan.take) do take[i] = t.quest.id end
table.sort(take)
local accepts = {}
for _, s in ipairs((D.PickupGuide("{KEY}") or { steps = {} }).steps) do
	for _, g in ipairs(s.goals) do if g.t == "accept" then accepts[#accepts + 1] = g.quest end end
end
table.sort(accepts)
emit({ take = take, accepts = accepts })"#;

#[test]
fn a_quest_the_codex_gives_no_side_whose_follow_up_is_the_alliance_s_is_never_in_a_horde_pick_up_1026_in_search_of_thaelrid() {
	// The 0.3.2 Codex's Blackfathom Deeps: In Search of Thaelrid has no side and its giver, Dawnwatcher
	// Shaedlass, is the Argent Dawn's (no faction either); only its follow-up, Blackfathom Villainy, is the
	// Alliance's, and the Codex does not even list the first as the second's prerequisite (the page does).
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9101"] = sideless_npc(9101, "Dawnwatcher Shaedlass", 1421, 60, 40);
	c["npcs"]["9102"] = sideless_npc(9102, "Argent Guard Thaelrid", 1421, 44, 68);
	c["quests"]["90400"] = page_quest(90400, "In Search of Thaelrid", Value::Null, 9101, 9102);
	c["quests"]["90401"] = page_quest(90401, "Blackfathom Villainy", json!("A"), 9102, 9101);
	i["forever"]["quests"]["90400"] = json!({ "area": 209 });
	i["forever"]["quests"]["90401"] = json!({ "area": 209, "pre": [90400] });
	let own = pack_of(&c, &i);
	let horde = run(&own, &k(TAKE), Opts::default()).remove(0);
	assert_eq!(horde, json!({ "take": [1014, 1740], "accepts": [1010, 1011, 1014, 1740] }), "the Horde warlock is never sent to Shaedlass");
	let human = run(&own, &k(TAKE), Opts { race: "Human", faction: "Alliance", cls: "MAGE", log: vec![], ..Default::default() }).remove(0);
	// An Alliance character still takes it, on its follow-up's way: it is turned in to the follow-up's giver, so the
	// pick-up hands it in right before Blackfathom Villainy's accept.
	let accepts = human["accepts"].as_array().cloned().unwrap_or_default();
	assert!(accepts.contains(&json!(90400)) && accepts.contains(&json!(90401)), "an Alliance character still takes it: {human}");
}

#[test]
fn a_quest_the_codex_gives_no_side_takes_the_quest_database_s_the_horde_never_picks_up_an_alliance_quest_from_a_giver_of_no_faction_1026() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9101"] = sideless_npc(9101, "Argent Quartermaster", 1421, 60, 40);
	c["quests"]["90410"] = page_quest(90410, "Argent Errand", Value::Null, 9101, 9101);
	c["quests"]["90411"] = page_quest(90411, "Argent Call", Value::Null, 9101, 9101);
	i["forever"]["quests"]["90410"] = json!({ "area": 209 });
	i["forever"]["quests"]["90411"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	// Layout: title, level, minLevel, races, classes, faction: 90410 the Alliance's, 90411 both sides'.
	let script = format!(
		"{}\nAddRecords(\"quests\", {{ [90410] = {{ \"Argent Errand\", 24, 18, 77, nil, 1 }}, [90411] = {{ \"Argent Call\", 24, 18 }} }})\nPolestar.QuestDB.SetMeta({{}})\n{}",
		forge_addontest::questdb::ADD_RECORDS_LUA,
		k(TAKE)
	);
	let horde = run(&own, &script, Opts { questdb: true, ..Default::default() }).remove(0);
	assert_eq!(horde["take"], json!([1014, 1740, 90411]), "the quest database's Alliance quest is not the Horde's; the one of both sides is");
	let human = run(&own, &script, Opts { race: "Human", faction: "Alliance", cls: "MAGE", log: vec![], questdb: true, ..Default::default() }).remove(0);
	assert_eq!(human["take"], json!([90410, 90411]));
}

fn takes(v: &Value, id: i32) -> bool {
	v["take"].as_array().into_iter().flatten().any(|x| *x == id)
}

#[test]
fn errands_on_the_page_before_a_dungeon_quest_are_done_on_the_way_519_hamuul_runetotem_and_nara_wildmane_before_leaders_of_the_fang() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, map: i32, x: i32, y: i32| {
		json!({
			"id": id, "name": name, "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": map, "x": x, "y": y, "f": "e" }],
		})
	};
	c["npcs"]["90410"] = npc(90410, "Giver One", 1421, 40, 40);
	c["npcs"]["90411"] = npc(90411, "Giver Two", 1421, 45, 45);
	c["npcs"]["90412"] = npc(90412, "Giver Three", 1421, 50, 50);
	let quest = |id: i32, title: &str, giver: i32, ender: i32, pre: &[i32], objectives: Value| {
		json!({
			"id": id, "title": title, "level": 25, "minLevel": 18, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [giver], "object": [], "item": [] }, "end": { "npc": [ender], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	// A: off the page, with objectives, already done. B and C: errands on the page (no objectives), each turned
	// in at the next giver. D: the dungeon quest itself, with objectives, after C.
	c["quests"]["90400"] = quest(90400, "An Earlier Errand", 90410, 90410, &[], json!([{ "type": "kill", "id": 90420, "count": 1, "text": "Test Mob" }]));
	c["quests"]["90401"] = quest(90401, "Hamuul Runetotem", 90410, 90411, &[90400], json!([]));
	c["quests"]["90402"] = quest(90402, "Nara Wildmane", 90411, 90412, &[90401], json!([]));
	c["quests"]["90403"] = quest(90403, "Leaders of the Fang", 90412, 90412, &[90402], json!([{ "type": "item", "id": 90421, "count": 1, "text": "Gem of Test" }]));
	i["forever"]["quests"]["90401"] = json!({ "area": 209 });
	i["forever"]["quests"]["90402"] = json!({ "area": 209 });
	i["forever"]["quests"]["90403"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local take, carried = {}, {}
for _, t in ipairs(plan.take) do if t.quest.id >= 90400 then take[#take + 1] = t.quest.id end end
for _, q in ipairs(plan.carried) do if q.id >= 90400 then carried[#carried + 1] = q.id end end
local pre = {}
for _, t in ipairs(plan.take) do
	if t.quest.id == 90403 then for _, r in ipairs(t.pre) do pre[#pre + 1] = r.id end end
end
local def = D.PickupGuide("{KEY}")
local steps, notes = {}, {}
for _, s in ipairs(def.steps) do
	local verbs = {}
	for _, g in ipairs(s.goals) do
		if g.quest and g.quest >= 90400 then verbs[#verbs + 1] = g.t .. ":" .. g.quest end
		if g.t == "note" then notes[#notes + 1] = g.text end
	end
	if #verbs > 0 then steps[#steps + 1] = table.concat(verbs, " ") end
end
emit({ take = take, carried = carried, pre = pre, steps = steps, notes = notes, seconds = routeSeconds(def) })"#);
	let open = run(&own, &script, Opts { done: vec![1098, 90400], ..Default::default() }).remove(0);
	assert!(open["seconds"].as_i64().unwrap() <= 7630, "no longer than one quest at a time (7630 s): {}", open["seconds"]);
	assert_eq!(open["take"], json!([90403]), "the errands ahead of it are not takes of their own");
	assert_eq!(open["pre"], json!([90401, 90402]), "Leaders of the Fang's open prerequisites: Hamuul Runetotem, Nara Wildmane");
	assert_eq!(
		open["steps"],
		json!(["accept:90401", "turnin:90401", "accept:90402 turnin:90402 accept:90403"]),
		"both errands done on the way (the first carried past the stops between), then Leaders of the Fang from Nara Wildmane, on the step handed in to her, before the entrance"
	);

	let with_log = run(&own, &script, Opts { done: vec![1098, 90400], log: vec![1013, 90401], ..Default::default() }).remove(0);
	assert_eq!(with_log["take"], json!([90403]));
	assert_eq!(with_log["carried"], json!({}), "Hamuul Runetotem is done on the way, not carried");
	assert!(!with_log["notes"].as_array().into_iter().flatten().any(|n| text(n).contains("Hamuul Runetotem")), "no \"In your log already\" note for it at the entrance");

	// A variant where Nara Wildmane's turn-in has no spawn (inside): it no longer qualifies as an errand, so it
	// blocks Leaders of the Fang again.
	let mut c2 = c.clone();
	c2["npcs"]["90413"] = npc(90413, "Inside NPC", 1421, 50, 50);
	c2["npcs"]["90413"]["spawns"] = json!([]);
	c2["quests"]["90402"] = quest(90402, "Nara Wildmane", 90411, 90413, &[90401], json!([]));
	let inside = pack_of(&c2, &i);
	let blocked = run(&inside, &script, Opts { done: vec![1098, 90400], ..Default::default() }).remove(0);
	assert_eq!(blocked["take"], json!([90402]), "Nara Wildmane turns in nowhere reachable: it no longer clears the way for Leaders of the Fang, though it is still takeable on its own");
	drop(inside);

	// A variant where an item starts Nara Wildmane (as Nefarian's head starts The Lord of Blackrock), a giver
	// listed beside it: no errand either, though it asks for nothing, so it still blocks Leaders of the Fang.
	// The item drops (a start item nothing gives, beside a giver, is no item start: Warlord's Command).
	let mut c3 = c.clone();
	c3["quests"]["90402"]["start"] = json!({ "npc": [90411], "object": [], "item": [90422] });
	c3["items"]["90422"] = json!({ "id": 90422, "name": "Severed Head", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [{ "type": "drop", "npc": 90412, "chance": 100.0 }] });
	let by_item = pack_of(&c3, &i);
	let blocked = run(&by_item, &script, Opts { done: vec![1098, 90400], ..Default::default() }).remove(0);
	assert!(!takes(&blocked, 90403), "an item starts Nara Wildmane: Leaders of the Fang is left for after the run");
	drop(by_item);

	// A variant where Nara Wildmane needs Honored (as Strength of Mount Mugamba needs Zandalar standing): no
	// errand for a character below it, one for a character who has it.
	let mut c4 = c.clone();
	c4["quests"]["90402"]["repFaction"] = json!(270);
	c4["quests"]["90402"]["repStanding"] = json!(6);
	let by_rep = pack_of(&c4, &i);
	let friendly = run(&by_rep, &format!("stub.world.setRep(270, \"Zandalar Tribe\", 5, 3000, 3000, 9000)\n{script}"), Opts { done: vec![1098, 90400], ..Default::default() }).remove(0);
	assert!(!takes(&friendly, 90403), "Friendly, not Honored: Leaders of the Fang is left for after the run");
	let honored = run(&by_rep, &format!("stub.world.setRep(270, \"Zandalar Tribe\", 6, 9000, 9000, 21000)\n{script}"), Opts { done: vec![1098, 90400], ..Default::default() }).remove(0);
	assert_eq!(honored["take"], json!([90403]), "Honored: Nara Wildmane is an errand again");
}

#[test]
fn a_pick_up_takes_one_alternative_of_an_exclusive_group_ahn_qiraj_s_paths_and_the_valthalak_amulet_pieces() {
	// Ahn'Qiraj's The Path of the Protector, Conqueror and Invoker (8747/8752/8757) close one another, and
	// each is one way into later quests' `preAny`. The plan took the first open alternative per quest, so two
	// quests reached through different ones had the guide accept two quests the game never gives together.
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, x: i32| {
		json!({
			"id": id, "name": name, "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": x, "y": 40, "f": "e" }],
		})
	};
	c["npcs"]["90510"] = npc(90510, "Path Giver One", 40);
	c["npcs"]["90511"] = npc(90511, "Path Giver Two", 50);
	let kill = json!([{ "type": "kill", "id": 90520, "count": 1, "text": "Test Mob" }]);
	let quest = |id: i32, title: &str, giver: i32, pre: &[i32], pre_any: &[i32]| {
		json!({
			"id": id, "title": title, "level": 25, "minLevel": 18, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [giver], "object": [], "item": [] }, "end": { "npc": [giver], "object": [] },
			"objectives": kill.clone(), "pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": pre_any,
		})
	};
	// Two exclusive paths, off the page; three page quests: one prefers the first path, one the second (either
	// does), one needs the second.
	c["quests"]["90500"] = quest(90500, "The Path of the Protector", 90510, &[], &[]);
	c["quests"]["90501"] = quest(90501, "The Path of the Invoker", 90511, &[], &[]);
	c["quests"]["90502"] = quest(90502, "Protector's Reward", 90510, &[], &[90500, 90501]);
	c["quests"]["90503"] = quest(90503, "Either Reward", 90511, &[], &[90501, 90500]);
	c["quests"]["90504"] = quest(90504, "Invoker's Reward", 90511, &[90501], &[]);
	i["forever"]["quests"]["90500"] = json!({ "excl": [90501] });
	i["forever"]["quests"]["90501"] = json!({ "excl": [90500] });
	for id in [90502, 90503] {
		i["forever"]["quests"][id.to_string()] = json!({ "area": 209, "preAny": c["quests"][id.to_string()]["preAny"].clone() });
	}
	i["forever"]["quests"]["90504"] = json!({ "area": 209, "pre": [90501] });
	let own = pack_of(&c, &i);
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local take, pre = {}, {}
for _, t in ipairs(plan.take) do
	if t.quest.id >= 90500 then
		take[#take + 1] = t.quest.id
		local ids = {}
		for _, r in ipairs(t.pre) do ids[#ids + 1] = r.id end
		pre[tostring(t.quest.id)] = table.concat(ids, ",")
	end
end
table.sort(take)
local accepts = {}
for _, s in ipairs((D.PickupGuide("{KEY}") or { steps = {} }).steps) do
	for _, g in ipairs(s.goals) do if g.t == "accept" and g.quest >= 90500 then accepts[#accepts + 1] = g.quest end end
end
table.sort(accepts)
emit({ take = take, pre = pre, accepts = accepts })"#);
	let out = run(&own, &script, Opts::default()).remove(0);
	assert_eq!(out["take"], json!([90502, 90503]), "the Invoker's quest needs the path the plan has ruled out");
	assert_eq!(out["pre"], json!({ "90502": "90500", "90503": "90500" }), "both go through the Path of the Protector");
	assert_eq!(out["accepts"], json!([90500, 90502, 90503]), "never both paths");
	// The Invoker's path already in the log: the plan keeps to it.
	let invoker = run(&own, &script, Opts { log: vec![1013, 90501], ..Default::default() }).remove(0);
	assert_eq!(invoker["take"], json!([90502, 90503, 90504]));
	assert_eq!(invoker["pre"], json!({ "90502": "90501", "90503": "90501", "90504": "90501" }));
	assert!(!invoker["accepts"].as_array().unwrap().contains(&json!(90500)), "the Protector's path is never accepted: {}", invoker["accepts"]);
}

#[test]
fn a_quest_an_item_starts_that_drops_outside_is_collected_on_the_way_and_opens_the_quest_after_it_1380_the_damp_note() {
	// #1380: Blackfathom Deeps' Allegiance to the Old Gods (6564) starts from the Damp Note, which the
	// Blackfathom Tide Priestesses drop one time in three in the tunnels before the portal, outside the instance.
	// It is handed to Je'neu Sancrea, who then gives the second Allegiance to the Old Gods (6565), Lorgus Jett
	// inside. The pick-up guide left both out: no giver for the first, and the second followed a quest of the
	// page that was no errand. Here A (90501) starts from item 90520, which the Tide Priestess (90511, spawns
	// outside) drops at 33%, asks nothing and is turned in to Giver J (90510); B (90502) is J's, after A.
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, faction: Value, x: i32, y: i32| {
		json!({
			"id": id, "name": name, "level": 21, "levelMax": null, "faction": faction, "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": x, "y": y, "f": "e" }],
		})
	};
	c["npcs"]["90510"] = npc(90510, "Giver J", json!("H"), 40, 40);
	c["npcs"]["90511"] = npc(90511, "Tide Priestess", Value::Null, 46, 46);
	c["items"]["90520"] = json!({ "id": 90520, "name": "Damp Note", "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [{ "type": "drop", "npc": 90511, "chance": 33.0 }] });
	let quest = |id: i32, title: &str, start: Value, pre: &[i32], min_level: i32, objectives: Value| {
		json!({
			"id": id, "title": title, "level": 25, "minLevel": min_level, "faction": "H", "races": null, "classes": null,
			"start": start, "end": { "npc": [90510], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	let from_note = json!({ "npc": [], "object": [], "item": [90520] });
	let from_j = json!({ "npc": [90510], "object": [], "item": [] });
	c["quests"]["90501"] = quest(90501, "Allegiance A", from_note.clone(), &[], 18, json!([]));
	c["quests"]["90502"] = quest(90502, "Allegiance B", from_j.clone(), &[90501], 18, json!([{ "type": "kill", "id": 90521, "count": 1, "text": "Lorgus" }]));
	i["forever"]["quests"]["90501"] = json!({ "area": 209 });
	i["forever"]["quests"]["90502"] = json!({ "area": 209 });
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local take, pre = {}, {}
for _, t in ipairs(plan.take) do
	if t.quest.id >= 90500 then take[#take + 1] = t.quest.id end
	if t.quest.id == 90502 then for _, r in ipairs(t.pre) do pre[#pre + 1] = r.id end end
end
local def = D.PickupGuide("{KEY}")
local steps, from = {}, false
for _, s in ipairs(def and def.steps or {}) do
	local verbs = {}
	for _, g in ipairs(s.goals) do
		if (g.quest and g.quest >= 90500) or g.item == 90520 then
			verbs[#verbs + 1] = g.t .. ":" .. (g.quest or g.item) .. (g.npcName and ("@" .. g.npcName) or "")
			if g.t == "collect" then from = g.from or false end
		end
	end
	if #verbs > 0 then steps[#steps + 1] = table.concat(verbs, " ") end
end
local pt, label, first = D.GiverTarget("{KEY}", 90502)
local own, ownLabel = D.GiverTarget("{KEY}", 90501)
emit({ take = take, pre = pre, steps = steps, target = pt and { pt.map, pt.x, pt.y, label, first } or false,
	own = own and { own.map, own.x, own.y, ownLabel } or false, seconds = routeSeconds(def), from = from })"#);
	let opts = || Opts { done: vec![1098], ..Default::default() };

	let own = pack_of(&c, &i);
	let out = run(&own, &script, opts()).remove(0);
	assert!(out["seconds"].as_i64().unwrap() <= 7603, "no longer than one quest at a time (7603 s): {}", out["seconds"]);
	assert_eq!(out["take"], json!([90502]), "A is done on the way to B, not a take of its own");
	assert_eq!(out["pre"], json!([90501]));
	assert_eq!(
		out["steps"],
		json!(["collect:90520@Tide Priestess accept:90501", "turnin:90501@Giver J accept:90502@Giver J"]),
		"the note from the mob outside, taken, then handed in and B taken at one visit to the giver, before the entrance"
	);
	assert_eq!(out["target"], json!([1421, 46, 46, "Tide Priestess", "Allegiance A"]), "B's pin: the mob that drops the note A starts from");
	assert_eq!(out["own"], json!([1421, 46, 46, "Tide Priestess"]), "A's pin: the same mob");
	// Kayloe1 (#3718): the step names the mob to kill for the note ("Kill Tide Priestess for Damp Note").
	assert_eq!(out["from"], json!("Tide Priestess"), "the collect names its dropper");
	drop(own);

	// B not open before level 40: A is a take of its own, collected and taken at the mob.
	let mut later = c.clone();
	later["quests"]["90502"] = quest(90502, "Allegiance B", from_j.clone(), &[90501], 40, json!([{ "type": "kill", "id": 90521, "count": 1, "text": "Lorgus" }]));
	let later = pack_of(&later, &i);
	let alone = run(&later, &script, opts()).remove(0);
	assert_eq!(alone["take"], json!([90501]));
	assert_eq!(alone["steps"], json!(["collect:90520@Tide Priestess accept:90501"]));
	drop(later);

	// A note that drops one time in ten, which a mob inside the dungeon drops too, is no errand before the run:
	// both are left for after it, as before.
	let mut rare = c.clone();
	rare["npcs"]["90512"] = json!({
		"id": 90512, "name": "Inside Naga", "level": 22, "levelMax": null, "faction": null, "rare": false, "elite": false, "boss": false,
		"instance": KEY, "roles": [], "spawns": [],
	});
	rare["items"]["90520"] = json!({ "id": 90520, "name": "Damp Note", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [{ "type": "drop", "npc": 90511, "chance": 10.0 }, { "type": "drop", "npc": 90512, "chance": 10.0 }] });
	let rare = pack_of(&rare, &i);
	let none = run(&rare, &script, opts()).remove(0);
	assert_eq!(none["take"], json!({}), "{none}");
	drop(rare);

	// #1478: nothing inside drops it (the Hall of Thanes' Dark Iron Map, only from Dun Morogh's Dark Iron Spies):
	// the mob outside is the only way, rare or of no known chance, so the note is collected there.
	for chance in [json!(10.0), Value::Null] {
		let mut only = c.clone();
		only["items"]["90520"] = json!({ "id": 90520, "name": "Damp Note", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
			"sources": [{ "type": "drop", "npc": 90511, "chance": chance }] });
		let only = pack_of(&only, &i);
		let out = run(&only, &script, opts()).remove(0);
		assert_eq!(out["take"], json!([90502]), "chance {chance}: {out}");
		assert_eq!(out["steps"][0], json!("collect:90520@Tide Priestess accept:90501"), "chance {chance}");
		assert_eq!(out["steps"][1], json!("turnin:90501@Giver J accept:90502@Giver J"), "chance {chance}");
		drop(only);
	}
	// A friendly NPC named as the only source (Highlord Demitrian's Vessel of Rebirth) is not a mob to farm.
	let mut friendly = c.clone();
	friendly["npcs"]["90511"]["faction"] = json!("H");
	friendly["items"]["90520"] = json!({ "id": 90520, "name": "Damp Note", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [{ "type": "drop", "npc": 90511, "chance": null }] });
	let friendly = pack_of(&friendly, &i);
	let out = run(&friendly, &script, opts()).remove(0);
	assert_eq!(out["take"], json!({}), "{out}");
	drop(friendly);

	// A's own prerequisite still open (as Trouble in the Deeps from Stonetalon before the Damp Note): no trip
	// is added for it, and both wait.
	let mut gated = c.clone();
	gated["quests"]["90500"] = quest(90500, "A Breadcrumb", from_j.clone(), &[], 18, json!([]));
	gated["quests"]["90501"]["preAny"] = json!([90500]);
	let gated = pack_of(&gated, &i);
	let wait = run(&gated, &script, opts()).remove(0);
	assert_eq!(wait["take"], json!({}), "{wait}");
}

#[test]
fn a_prerequisite_whose_objective_is_to_speak_to_an_npc_sends_the_player_to_that_npc_before_its_turn_in_1236_hidden_enemies_and_neeru_fireblade() {
	// #1236, #1240: Hidden Enemies (5727) asks the player to speak to Neeru Fireblade in the Cleft of Shadow
	// and is handed in to Thrall; it is the prerequisite of the Ragefire Chasm quest. The Codex used to drop
	// talk objectives, so the guide's step for it was accept and hand in at Thrall, Neeru never visited. Here B
	// is that quest, off the page: given and turned in by Giver One, its one objective to speak to Giver Two
	// elsewhere; D is the dungeon quest after it.
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, x: i32, y: i32| {
		json!({
			"id": id, "name": name, "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": x, "y": y, "f": "e" }],
		})
	};
	c["npcs"]["90510"] = npc(90510, "Giver One", 40, 40);
	c["npcs"]["90511"] = npc(90511, "Giver Two", 60, 60);
	let quest = |id: i32, title: &str, pre: &[i32], objectives: Value| {
		json!({
			"id": id, "title": title, "level": 25, "minLevel": 18, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [90510], "object": [], "item": [] }, "end": { "npc": [90510], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	c["quests"]["90501"] = quest(90501, "Speak to Giver Two", &[], json!([{ "type": "talk", "id": 90511, "count": 1, "text": "Giver Two" }]));
	c["quests"]["90503"] = quest(90503, "The Dungeon Quest", &[90501], json!([{ "type": "item", "id": 90521, "count": 1, "text": "Gem of Test" }]));
	i["forever"]["quests"]["90503"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let script = k(r#"
local q = Polestar.Codex.Quest(90501)
local plan = D.PickupPlan("{KEY}")
local take, pre = {}, {}
for _, t in ipairs(plan.take) do
	if t.quest.id >= 90500 then take[#take + 1] = t.quest.id end
	if t.quest.id == 90503 then for _, r in ipairs(t.pre) do pre[#pre + 1] = r.id end end
end
local steps, talk = {}, nil
for _, s in ipairs(D.PickupGuide("{KEY}").steps) do
	local verbs = {}
	for _, g in ipairs(s.goals) do
		if g.quest and g.quest >= 90500 then verbs[#verbs + 1] = g.t .. ":" .. g.quest end
		if g.t == "talk" and g.quest == 90501 then talk = { npc = g.npc, name = g.npcName, oi = g.oi, map = g.map, x = g.x, y = g.y } end
	end
	if #verbs > 0 then steps[#steps + 1] = table.concat(verbs, " ") end
end
emit({ objective = q.objectives[1], take = take, pre = pre, steps = steps, talk = talk, seconds = routeSeconds(D.PickupGuide("{KEY}")) })"#);
	let out = run(&own, &script, Opts { done: vec![1098], ..Default::default() }).remove(0);
	assert!(out["seconds"].as_i64().unwrap() <= 7847, "no longer than one quest at a time (7847 s): {}", out["seconds"]);
	assert_eq!(out["objective"]["type"], json!("talk"), "the Codex keeps the talk objective");
	assert_eq!(out["objective"]["id"], json!(90511));
	assert_eq!(out["take"], json!([90503]));
	assert_eq!(out["pre"], json!([90501]), "the dungeon quest's open prerequisite");
	assert_eq!(
		out["steps"],
		json!(["accept:90501", "talk:90501", "turnin:90501 accept:90503"]),
		"accept, speak to Giver Two (carried while the route passes other stops), hand in and take the dungeon quest at one visit"
	);
	assert_eq!(out["talk"]["npc"], json!(90511));
	assert_eq!(out["talk"]["name"], json!("Giver Two"));
	assert_eq!(out["talk"]["oi"], json!(1), "counted by the quest's first objective line");
	assert_eq!((out["talk"]["map"].clone(), out["talk"]["x"].clone(), out["talk"]["y"].clone()), (json!(1421), json!(60), json!(60)), "the arrow points at Giver Two");

	// #1256: B already in the log, Giver Two not yet spoken to. The guide still sends the player there and
	// back before the dungeon quest, instead of to its giver for a quest it cannot offer yet.
	let logged = run(&own, &script, Opts { done: vec![1098], log: vec![1013, 90501], ..Default::default() }).remove(0);
	assert_eq!(logged["take"], json!([90503]));
	assert_eq!(
		logged["steps"],
		json!(["accept:90501 talk:90501", "turnin:90501 accept:90503"]),
		"no trip to B's giver: its accept is already done, the talk and the hand-in are left, the hand-in at the dungeon quest's giver"
	);
}

// #1226 (rockzors, Gnome Warlock 27, Excavation Site: Wetlands): Horrors in the Highland's chain starts with
// Tramping Paws at Rethiel the Greenwarden, and the page lists The Greenwarden, First Mate Fitzsimmons's
// breadcrumb from Menethil Harbor to Rethiel, before it. The Codex names no prerequisite for Tramping Paws (the
// game does not require the breadcrumb), so the guide picked up Menethil's quests and walked to Rethiel without
// it. An open breadcrumb of the chain, an errand turned in at the giver of a prerequisite still to take, now goes
// right before that prerequisite, and its accept is closed by it.
#[test]
fn an_open_breadcrumb_of_the_chain_is_done_on_the_way_before_the_quest_it_leads_to_1226_the_greenwarden_before_tramping_paws() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, x: i32| {
		json!({
			"id": id, "name": name, "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": x, "y": x, "f": "e" }],
		})
	};
	c["npcs"]["90710"] = npc(90710, "Rethiel", 40);
	c["npcs"]["90711"] = npc(90711, "Fitzsimmons", 30);
	let quest = |id: i32, title: &str, giver: i32, objectives: Value, pre: &[i32], pre_any: &[i32]| {
		json!({
			"id": id, "title": title, "level": 25, "minLevel": 18, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [giver], "object": [], "item": [] }, "end": { "npc": [90710], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": pre_any,
		})
	};
	let kill = json!([{ "type": "kill", "id": 90720, "count": 1, "text": "Mosshide Gnoll" }]);
	// 90700 Tramping Paws (Rethiel's, with objectives), 90701 The Greenwarden (Fitzsimmons's errand to Rethiel,
	// named only by 90700's breadcrumbs), 90702 the dungeon quest after 90700.
	c["quests"]["90700"] = quest(90700, "Tramping Paws", 90710, kill.clone(), &[], &[]);
	c["quests"]["90701"] = quest(90701, "The Greenwarden", 90711, json!([]), &[], &[]);
	c["quests"]["90702"] = quest(90702, "Horrors in the Highland", 90710, kill.clone(), &[90700], &[]);
	i["forever"]["quests"]["90700"] = json!({ "breadcrumbs": [90701] });
	i["forever"]["quests"]["90702"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local pre = {}
for _, t in ipairs(plan.take) do
	if t.quest.id == 90702 then for _, r in ipairs(t.pre) do pre[#pre + 1] = r.id end end
end
local steps, closedBy = {}, {}
for _, s in ipairs((D.PickupGuide("{KEY}") or { steps = {} }).steps) do
	local verbs = {}
	for _, g in ipairs(s.goals) do
		if g.quest and g.quest >= 90700 then
			verbs[#verbs + 1] = g.t .. ":" .. g.quest
			if g.t == "accept" and g.closedBy then closedBy[tostring(g.quest)] = table.concat(g.closedBy, ",") end
		end
	end
	if #verbs > 0 then steps[#steps + 1] = table.concat(verbs, " ") end
end
local chain = {}
for n, id in ipairs(D.Quest("{KEY}", 90702).chain or {}) do chain[n] = id end
emit({ pre = pre, steps = steps, closedBy = closedBy, chain = chain })"#);
	let open = run(&own, &script, Opts { done: vec![1098], ..Default::default() }).remove(0);
	assert_eq!(open["chain"], json!([90701, 90700]), "the page lists the breadcrumb before Tramping Paws");
	assert_eq!(open["pre"], json!([90701, 90700]), "The Greenwarden right before Tramping Paws");
	assert_eq!(
		open["steps"],
		json!(["accept:90701 turnin:90701", "accept:90700 kill:90700 turnin:90700 accept:90702"]),
		"the breadcrumb on the way to Rethiel, then his chain (its next quest on the step handed in to him)"
	);
	assert_eq!(open["closedBy"], json!({ "90701": "90700" }), "taking Tramping Paws first closes the breadcrumb");

	let taken = run(&own, &script, Opts { done: vec![1098], log: vec![1013, 90700], ..Default::default() }).remove(0);
	assert_eq!(taken["pre"], json!([90700]), "Tramping Paws in the log: the breadcrumb is closed");
	let crumb_done = run(&own, &script, Opts { done: vec![1098, 90701], ..Default::default() }).remove(0);
	assert_eq!(crumb_done["pre"], json!([90700]), "the breadcrumb done: nothing to add");
	drop(own);

	// #1436: a breadcrumb grey for the character is hidden in the giver's window (The Barrens Oases, level 10,
	// never shown from 16): it is left out.
	let mut grey = c.clone();
	grey["quests"]["90701"]["level"] = json!(10);
	let own = pack_of(&grey, &i);
	let low = run(&own, &script, Opts { done: vec![1098], ..Default::default() }).remove(0);
	assert_eq!(low["pre"], json!([90700]), "level 21 and a level 10 breadcrumb: left out");
	drop(own);

	// An alternative of a `preAny` the chain did not choose is no breadcrumb, though the page lists it and it
	// is an errand to the same giver: only one of them is needed.
	c["quests"]["90702"]["pre"] = json!([]);
	c["quests"]["90702"]["preAny"] = json!([90700, 90703]);
	c["quests"]["90703"] = quest(90703, "Another Way In", 90711, json!([]), &[], &[]);
	i["forever"]["quests"]["90700"] = json!({});
	let any = pack_of(&c, &i);
	let either = run(&any, &script, Opts { done: vec![1098], ..Default::default() }).remove(0);
	assert_eq!(either["chain"], json!([90700, 90703]), "the page lists both alternatives");
	assert_eq!(either["pre"], json!([90700]), "the first alternative alone");
}

// A quest whose chain is ten quests long (#918: Alba Fairmoon's chain to The State of the Mines, Testing the
// Wells ten quests before the Deadmines quest): the plan lists every open prerequisite, the first first, and no
// "Earlier quests of this chain are not listed." note. A second branch makes it fifteen: still all of them,
// each before the quest that needs it.
#[test]
fn a_ten_quest_chain_starts_at_its_first_quest_918_testing_the_wells_before_the_state_of_the_mines() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["90510"] = json!({
		"id": 90510, "name": "Chain Giver", "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
		"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": 40, "y": 40, "f": "e" }],
	});
	let quest = |id: i32, pre: &[i32], pre_any: &[i32]| {
		json!({
			"id": id, "title": format!("Link {id}"), "level": 20, "minLevel": 10, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [90510], "object": [], "item": [] }, "end": { "npc": [90510], "object": [] },
			"objectives": [{ "type": "kill", "id": 90511, "count": 1, "text": "Test Mob" }],
			"pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": pre_any,
		})
	};
	// 90500 (Testing the Wells) .. 90509 (the dungeon quest); 90501 needs one of 90500, as The State of the
	// Mines does.
	c["quests"]["90500"] = quest(90500, &[], &[]);
	c["quests"]["90501"] = quest(90501, &[], &[90500]);
	for id in 90502..=90509 {
		c["quests"][id.to_string()] = quest(id, &[id - 1], &[]);
	}
	i["forever"]["quests"]["90509"] = json!({ "area": 209 });
	let script = k(r#"
local pre = {}
for _, t in ipairs(D.PickupPlan("{KEY}").take) do
	if t.quest.id == 90509 then for _, r in ipairs(t.pre) do pre[#pre + 1] = r.id end end
end
-- Every quest the guide's steps name, in the order they first come (a step may hold the turn-in of one and the
-- accept of the next).
local first, seen, cut = {}, {}, 0
for _, s in ipairs(D.PickupGuide("{KEY}").steps) do
	for _, g in ipairs(s.goals) do
		if g.quest and g.quest >= 90500 and not seen[g.quest] then seen[g.quest] = true; first[#first + 1] = g.quest end
	end
	if s.note and s.note:find("not listed") then cut = cut + 1 end
end
emit({ pre = pre, first = first, cut = cut })"#);
	let ten = pack_of(&c, &i);
	let open = run(&ten, &script, Opts::default()).remove(0);
	assert_eq!(open["pre"], json!((90500..=90508).collect::<Vec<_>>()), "all nine prerequisites, Testing the Wells first");
	assert_eq!(open["first"], json!((90500..=90509).collect::<Vec<_>>()), "the guide starts at the first quest of the chain and names all ten in order");
	assert_eq!(open["cut"], 0, "nothing left out");
	let wells_done = run(&ten, &script, Opts { done: vec![1098, 90500], ..Default::default() }).remove(0);
	assert_eq!(wells_done["pre"], json!((90501..=90508).collect::<Vec<_>>()), "Testing the Wells done: the chain starts at the next quest");
	drop(ten);

	// The dungeon quest also needs 90524, the end of a second chain of five: fourteen open prerequisites.
	c["quests"]["90509"]["pre"] = json!([90508, 90524]);
	c["quests"]["90520"] = quest(90520, &[], &[]);
	for id in 90521..=90524 {
		c["quests"][id.to_string()] = quest(id, &[id - 1], &[]);
	}
	let fifteen = pack_of(&c, &i);
	let both = run(&fifteen, &script, Opts::default()).remove(0);
	let mut want: Vec<i32> = (90500..=90508).collect();
	want.extend(90520..=90524);
	assert_eq!(both["pre"], json!(want), "both chains whole, each in its order");
	assert_eq!(both["cut"], 0);
}

// #1076 (Jamemba, Dwarf Shaman 23, The Stockade): Fury in the Depths (378, level 22) needs one of The Dark
// Iron War (303, level 25). Lookup.QuestChain left a `preAny` the character is too low for out of the chain, so
// the plan took 378 with no prerequisite and sent the player to Motley Garmason, who refused it. The chain now
// keeps that prerequisite, and a quest with a prerequisite above the reach (the character's level, or the
// dungeon's lowest, 22 here) is put off as `later`, the way its own level would; with the level, it is taken
// after its prerequisite. A required (`pre`) prerequisite above the reach puts it off too.
#[test]
fn a_quest_whose_prerequisite_needs_a_higher_level_waits_till_then_1076_fury_in_the_depths_after_the_dark_iron_war() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["90610"] = json!({
		"id": 90610, "name": "Motley Garmason", "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
		"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": 40, "y": 40, "f": "e" }],
	});
	let quest = |id: i32, min: i32, pre: &[i32], pre_any: &[i32]| {
		json!({
			"id": id, "title": format!("Quest {id}"), "level": min + 3, "minLevel": min, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [90610], "object": [], "item": [] }, "end": { "npc": [90610], "object": [] },
			"objectives": [{ "type": "kill", "id": 90611, "count": 1, "text": "Dark Iron Dwarf" }],
			"pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": pre_any,
		})
	};
	c["quests"]["90603"] = quest(90603, 25, &[], &[]);
	c["quests"]["90678"] = quest(90678, 18, &[], &[90603]);
	i["forever"]["quests"]["90678"] = json!({ "area": 209 });
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local take, pre = {}, {}
for _, t in ipairs(plan.take) do
	take[#take + 1] = t.quest.id
	if t.quest.id == 90678 then for _, r in ipairs(t.pre) do pre[#pre + 1] = r.id end end
end
table.sort(take)
local chain = {}
for n, q in ipairs(Polestar.Lookup.QuestChain(90678, Polestar.Lookup.PlayerInfo())) do chain[n] = q.id end
emit({ take = take, pre = pre, later = plan.later, chain = chain })"#);
	let any = pack_of(&c, &i);
	let low = run(&any, &script, Opts::default()).remove(0);
	assert_eq!(low["chain"], json!([90603, 90678]), "the prerequisite it is too low for stays in the chain");
	assert!(!takes(&low, 90678), "not taken at 21 (dungeon's lowest 22) while its prerequisite needs 25: {}", low["take"]);
	assert_eq!(low["later"], json!(1), "counted for later");
	let high = run(&any, &script, Opts { level: 25, ..Default::default() }).remove(0);
	assert!(takes(&high, 90678), "taken at 25: {}", high["take"]);
	assert_eq!(high["pre"], json!([90603]), "after The Dark Iron War");
	drop(any);

	c["quests"]["90678"]["preAny"] = json!([]);
	c["quests"]["90678"]["pre"] = json!([90603]);
	let all = pack_of(&c, &i);
	let required = run(&all, &script, Opts::default()).remove(0);
	assert!(!takes(&required, 90678), "a required prerequisite above the reach puts it off too: {}", required["take"]);
	assert_eq!(required["later"], json!(1));
}

// #3081 (Darkmantle Tunic): A Supernatural Device follows one of the class versions of An Earnest Proposition, and a
// Rogue held Forever's (84152) while the item guide's chain went through the Classic one (8910), first in the list,
// waiting for an accept the player never saw. Of a `preAny`, the one in the quest log comes first.
#[test]
fn of_a_quests_one_of_prerequisites_the_chain_takes_the_one_in_the_log_3081() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	c["npcs"]["90690"] = json!({
		"id": 90690, "name": "Deliana", "level": 60, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
		"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": 40, "y": 40, "f": "e" }],
	});
	let quest = |id: i32, pre_any: &[i32]| {
		json!({
			"id": id, "title": format!("Quest {id}"), "level": 20, "minLevel": 10, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [90690], "object": [], "item": [] }, "end": { "npc": [90690], "object": [] },
			"objectives": [], "pre": [], "zone": 1421, "rewards": [], "choices": [], "preAny": pre_any,
		})
	};
	c["quests"]["90691"] = quest(90691, &[]);
	c["quests"]["90692"] = quest(90692, &[]);
	c["quests"]["90693"] = quest(90693, &[90691, 90692]);
	let pack = pack_of(&c, &inputs);
	let script = r#"
local chain = {}
for n, q in ipairs(Polestar.Lookup.QuestChain(90693, Polestar.Lookup.PlayerInfo())) do chain[n] = q.id end
emit(chain)"#;
	let fresh = run(&pack, script, Opts { log: vec![], ..Default::default() }).remove(0);
	assert_eq!(fresh, json!([90691, 90693]), "none in the log: the first it can take");
	let held = run(&pack, script, Opts { log: vec![90692], ..Default::default() }).remove(0);
	assert_eq!(held, json!([90692, 90693]), "the one in the log");
}

// Fitz, 2026-11-08 (the honest count): the plan lists the quests that wait and why (their own level, or a
// prerequisite's: "needs X first"); the button says "N now · 2 at level 25"; the guide's last step says
// "Comes back at level 25" for each, in the accent; reaching 25 with that guide open prints a chat line per
// quest and pins its giver on the map and minimap (the arrow is not moved), once.
#[test]
fn quests_that_wait_for_a_level_are_counted_named_in_the_guide_and_announced_with_a_map_pin_when_the_level_comes() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["90610"] = json!({
		"id": 90610, "name": "Motley Garmason", "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
		"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": 40, "y": 40, "f": "e" }],
	});
	let quest = |id: i32, min: i32, pre_any: &[i32]| {
		json!({
			"id": id, "title": format!("Quest {id}"), "level": min + 3, "minLevel": min, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [90610], "object": [], "item": [] }, "end": { "npc": [90610], "object": [] },
			"objectives": [{ "type": "kill", "id": 90611, "count": 1, "text": "Dark Iron Dwarf" }],
			"pre": [], "zone": 1421, "rewards": [], "choices": [], "preAny": pre_any,
		})
	};
	c["quests"]["90603"] = quest(90603, 25, &[]);
	c["quests"]["90678"] = quest(90678, 18, &[90603]);
	c["quests"]["90680"] = quest(90680, 25, &[]);
	i["forever"]["quests"]["90678"] = json!({ "area": 209 });
	i["forever"]["quests"]["90680"] = json!({ "area": 209 });
	let pack = pack_of(&c, &i);
	let out = run(
		&pack,
		&k(r#"
local plan = D.PickupPlan("{KEY}")
local waiting = {}
for _, w in ipairs(plan.waiting) do waiting[#waiting + 1] = { w.quest.id, w.level, w.needs and w.needs.id or false } end
table.sort(waiting, function(a, b) return a[1] < b[1] end)
local lines = D.WaitingLines(plan)
table.sort(lines)
D.PickUp("{KEY}")
local g = Polestar.Engine.GetGuide()
local last = g.steps[#g.steps]
local notes = {}
for _, goal in ipairs(last.goals) do
	if goal.t == "note" and goal.text:find("Comes back", 1, true) then notes[#notes + 1] = goal.text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") end
end
table.sort(notes)
local printed, layers = {}, {}
Polestar.Print = function(...) printed[#printed + 1] = table.concat({ ... }, " ") end
Polestar.Pins = {
	SetLayer = function(name, pins) local o = {} for n, p in ipairs(pins) do o[n] = { p.map, p.x, p.y, p.icon } end layers[#layers + 1] = { name, o } end,
	ClearLayer = function(name) layers[#layers + 1] = { name, "clear" } end,
}
local guide = g.id
stub.world.setLevel(24)
local at24 = #printed
stub.world.setLevel(25)
local at25 = #printed
stub.world.setLevel(26)
emit({ waiting = waiting, lines = lines, take = #plan.take, label = D.PickupLabel(plan), notes = notes, guide = guide,
	at24 = at24, at25 = at25, at26 = #printed, printed = printed, layers = layers, still = Polestar.Engine.GetGuide().id })"#),
		Opts::default(),
	)
	.remove(0);
	assert_eq!(out["waiting"], json!([[90678, 25, 90603], [90680, 25, false]]));
	assert_eq!(out["lines"], json!(["\u{201c}Quest 90678\u{201d}: level 25, needs \u{201c}Quest 90603\u{201d} first", "\u{201c}Quest 90680\u{201d}: level 25"]));
	let take = out["take"].as_i64().unwrap();
	assert!(take > 0);
	assert_eq!(out["label"], format!("Pick up the quests ({take} now \u{b7} 2 at level 25)"));
	assert_eq!(out["notes"], json!(["Comes back at level 25: \u{201c}Quest 90678\u{201d}", "Comes back at level 25: \u{201c}Quest 90680\u{201d}"]));
	assert_eq!(out["guide"], GID);
	assert_eq!(out["at24"], 0, "nothing below the level");
	assert_eq!(out["at25"], 2, "one line per quest at 25");
	assert_eq!(out["at26"], 2, "told once");
	assert!(out["printed"][0].as_str().unwrap().starts_with("Level 25: you can take \u{201c}Quest 90678\u{201d} now."), "{}", out["printed"]);
	assert_eq!(out["layers"], json!([["dungeonPickupLater", [[1421, 40, 40, "map:quest-available"], [1421, 40, 40, "map:quest-available"]]]]), "a pin at each giver (Quest 90603's for Quest 90678)");
	assert_eq!(out["still"], GID, "the guide is not changed");
}

// #1993 (Uldaman's pick-up guide): the "Comes back at level N" lines showed as "|cffff7c0aComes back at level
// 39: ...|r". They carried the accent as a colour code in their text, and guide text prints literally (every `|`
// doubled at registration, Guides.lua). With the whole addon (the look's accent known) the line is plain text,
// marked `accent` for the window to paint, and the engine's goal view says so.
#[test]
fn a_waiting_quest_s_line_is_plain_text_marked_accent_never_a_colour_code_the_window_prints_1993() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["90610"] = json!({
		"id": 90610, "name": "Motley Garmason", "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
		"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": 40, "y": 40, "f": "e" }],
	});
	c["quests"]["90680"] = json!({
		"id": 90680, "title": "Quest 90680", "level": 28, "minLevel": 25, "faction": "H", "races": null, "classes": null,
		"start": { "npc": [90610], "object": [], "item": [] }, "end": { "npc": [90610], "object": [] },
		"objectives": [{ "type": "kill", "id": 90611, "count": 1, "text": "Dark Iron Dwarf" }],
		"pre": [], "zone": 1421, "rewards": [], "choices": [], "preAny": [],
	});
	i["forever"]["quests"]["90680"] = json!({ "area": 209 });
	let pack = pack_of(&c, &i);
	let out = run(
		&pack,
		&k(r#"
D.PickUp("{KEY}")
local E = Polestar.Engine
local g = E.GetGuide()
local n = #g.steps
local raw, viewed = {}, {}
for _, goal in ipairs(g.steps[n].goals) do
	if goal.t == "note" and goal.text:find("Comes back", 1, true) then raw[#raw + 1] = { goal.text, goal.accent == true } end
end
local view = E.GetStepView(n)
for _, goal in ipairs(view and view.goals or {}) do
	if goal.t == "note" and tostring(goal.text):find("Comes back", 1, true) then viewed[#viewed + 1] = goal.accent == true end
end
emit({ raw = raw, viewed = viewed, hex = Polestar.Theme and Polestar.Theme.Hex and Polestar.Theme.Hex("accent") or false })"#),
		Opts { whole: true, ..Default::default() },
	)
	.remove(0);
	assert!(out["hex"].is_string(), "the whole addon knows the look's accent: {out}");
	assert_eq!(out["raw"], json!([["Comes back at level 25: \u{201c}Quest 90680\u{201d}", true]]), "plain text, marked accent: {out}");
	assert_eq!(out["viewed"], json!([true]), "the goal view carries the mark to the window: {out}");
}

// #5476 (大地瓜, Blackmaw Hold's pick-up guide) and #5151: Lorekeeper Nok and Gatekeeper Rageroar are Timbermaw and
// give their quests only from Neutral, but the guide sent a Hostile character to them. A page quest whose Codex
// record asks a standing (repFaction, repStanding) the character lacks is no pick-up yet: the guide does not lead
// to its giver and says what it waits for; at that standing it is taken as before.
#[test]
fn a_quest_whose_giver_asks_a_standing_waits_for_it_5476() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["90612"] = json!({
		"id": 90612, "name": "Lorekeeper Nok", "level": 55, "levelMax": null, "faction": "AH", "rare": false, "elite": false, "boss": false,
		"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": 42, "y": 42, "f": "e" }],
	});
	c["quests"]["90681"] = json!({
		"id": 90681, "title": "Quest 90681", "level": 22, "minLevel": 15, "faction": null, "races": null, "classes": null,
		"start": { "npc": [90612], "object": [], "item": [] }, "end": { "npc": [90612], "object": [] },
		"objectives": [{ "type": "kill", "id": 90611, "count": 1, "text": "Dark Iron Dwarf" }],
		"pre": [], "zone": 1421, "rewards": [], "choices": [], "preAny": [], "repFaction": 576, "repStanding": 4,
	});
	i["forever"]["quests"]["90681"] = json!({ "area": 209 });
	let pack = pack_of(&c, &i);
	let script = |standing: i32| {
		k(&format!(
			r#"
stub.world.factions[576] = {{ name = "Timbermaw Hold", standing = {standing}, barMin = 0, barMax = 3000, value = 0 }}
D.PickUp("{{KEY}}")
local g = Polestar.Engine.GetGuide()
local accepts, notes = {{}}, {{}}
for _, step in ipairs(g.steps) do
	for _, goal in ipairs(step.goals) do
		if goal.t == "accept" and goal.quest == 90681 then accepts[#accepts + 1] = goal.quest end
		if goal.t == "note" and tostring(goal.text):find("90681", 1, true) then notes[#notes + 1] = goal.text end
	end
end
emit({{ accepts = accepts, notes = notes }})"#
		))
	};
	let hostile = run(&pack, &script(2), Opts { ..Default::default() }).remove(0);
	assert_eq!(hostile["accepts"], json!({}), "no trip to a giver who won't talk: {hostile}");
	let line = hostile["notes"][0].as_str().unwrap_or_default();
	assert!(line.starts_with("Comes back at Neutral with ") && line.ends_with("\u{201c}Quest 90681\u{201d}"), "it says what it waits for: {hostile}");
	let neutral = run(&pack, &script(4), Opts { ..Default::default() }).remove(0);
	assert_eq!(neutral["accepts"], json!([90681]), "at Neutral it is a pick-up: {neutral}");
}

// The dungeon sweep (2026-11-08): the Stockade pick-up guide of an Alliance character who had not run the
// Deadmines sent them to "accept" The Unsent Letter (373), which only Edwin VanCleef's drop starts, before Bazil
// Thredd (389); Scholomance's and Stratholme's left bare "First do the quest Finkle Einhorn, At Your Service!"
// notes (a giver inside Blackrock Spire) before quests nobody offers without it. A quest with a prerequisite
// the guide cannot start out here (an item not in the bags, a giver or turn-in with no place) is not taken
// before the run, nor counted as opening at a later level; with the item in the bags it is taken after it.
#[test]
fn a_quest_whose_prerequisite_starts_from_an_item_the_character_lacks_or_has_no_placed_giver_waits_the_unsent_letter_before_bazil_thredd() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, spawns: Value| {
		json!({ "id": id, "name": name, "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": spawns })
	};
	c["npcs"]["90710"] = npc(90710, "Baros Alexston", json!([{ "map": 1421, "x": 40, "y": 40, "f": "e" }]));
	c["npcs"]["90712"] = npc(90712, "Pip Quickwit", json!([]));
	let quest = |id: i32, giver: Value, item: Value, pre_any: &[i32]| {
		json!({
			"id": id, "title": format!("Quest {id}"), "level": 22, "minLevel": 18, "faction": "H", "races": null, "classes": null,
			"start": { "npc": giver, "object": [], "item": item }, "end": { "npc": [90710], "object": [] },
			"objectives": [], "pre": [], "zone": 1421, "rewards": [], "choices": [], "preAny": pre_any,
		})
	};
	c["quests"]["90713"] = quest(90713, json!([]), json!([90711]), &[]);
	c["quests"]["90714"] = quest(90714, json!([90710]), json!([]), &[90713]);
	c["quests"]["90715"] = quest(90715, json!([90712]), json!([]), &[]);
	c["quests"]["90716"] = quest(90716, json!([90710]), json!([]), &[90715]);
	i["forever"]["quests"]["90714"] = json!({ "area": 209 });
	i["forever"]["quests"]["90716"] = json!({ "area": 209 });
	let pack = pack_of(&c, &i);
	let script = |before: &str| {
		k(&format!(
			r#"{before}
local plan = D.PickupPlan("{{KEY}}")
local take, pre, accepts = {{}}, {{}}, {{}}
for _, t in ipairs(plan.take) do
	take[#take + 1] = t.quest.id
	if t.quest.id == 90714 then for _, r in ipairs(t.pre) do pre[#pre + 1] = r.id end end
end
table.sort(take)
for _, s in ipairs(D.PickupGuide("{{KEY}}").steps) do
	for _, g in ipairs(s.goals) do if g.t == "accept" or g.t == "note" then accepts[#accepts + 1] = g.t .. ":" .. tostring(g.quest or g.text) end end
end
emit({{ take = take, pre = pre, later = plan.later, accepts = table.concat(accepts, " ") }})"#
		))
	};
	let lacks = run(&pack, &script(""), Opts::default()).remove(0);
	assert!(!takes(&lacks, 90714), "not taken without the letter: {}", lacks["take"]);
	assert!(!takes(&lacks, 90716), "not taken while its prerequisite's giver has no place: {}", lacks["take"]);
	let carries = run(&pack, &script("stub.world.addItem(90711, 1)"), Opts::default()).remove(0);
	assert_eq!(lacks["later"], carries["later"], "neither counted as opening at a later level");
	let steps = js(&lacks["accepts"]);
	assert!(!steps.contains("accept:90713") && !steps.contains("First do the quest"), "no accept from an item the character lacks, no bare note: {steps}");
	assert!(takes(&carries, 90714), "taken with the letter in the bags: {}", carries["take"]);
	assert_eq!(carries["pre"], json!([90713]), "after the quest the letter starts");
}

// The dungeon sweep (2026-11-08): Gnomeregan's Alliance pick-up guide sent a Stormwind player to Stonetalon for
// Castpipe's Task and to Darnassus for Klockmort's Essentials, breadcrumbs to Ironforge quests it took anyway;
// the Excavation Site's to Ashenvale for Seeking Caitlin. A breadcrumb (no objectives, required by no quest of
// the plan, turned in where a quest the plan takes is given) is left out when its giver is on a continent no
// other stop is on, or its detour (the cheapest insertion on the way to its target, from the player, the
// entrance or another stop) is over 300 seconds; one on the way stays, and so does one a quest requires.
// Fixture: a Mage (no Barrens class quest) in the Undercity; the target Down in the Keep (90810) and Lost Letters
// (90815) are given by Hadrec in Silverpine. Breadcrumbs to him: Word from the Barrens (90811, Barrens: another
// continent), Word from the Undercity (90812, next to the player), Word from Hillsbrad (90813, a zone further:
// 400 s from Silverpine); Hillsbrad Orders (90814, Hillsbrad) is one Lost Letters requires.
const CRUMB_TRAVEL: &str = r#"
local ZONES = { [1458] = "uc", [1421] = "sp", [1413] = "b", [1424] = "hb" }
local COST = { ["uc-sp"] = 120, ["uc-b"] = 250, ["sp-b"] = 370, ["sp-hb"] = 400, ["uc-hb"] = 450, ["b-hb"] = 700 }
Polestar.TravelCost = function(a, b)
	local za, zb = ZONES[a.map], ZONES[b.map]
	if not (za and zb) then return nil end
	if za == zb then return 20 + math.abs(a.x - b.x) + math.abs(a.y - b.y) end
	return COST[za .. "-" .. zb] or COST[zb .. "-" .. za]
end"#;

#[test]
fn a_breadcrumb_on_another_continent_or_a_long_detour_is_left_out_one_on_the_way_or_required_stays_gnomeregan_s_castpipe_s_task() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["frames"]["1424"] = json!({ "c": 0, "left": 1066.667, "right": -2133.333, "top": 400, "bottom": -1733.333 });
	c["zones"]["1424"] = json!({ "id": 1424, "name": "Hillsbrad Foothills" });
	let npc = |id: i32, name: &str, map: i32, x: i32, y: i32| {
		json!({ "id": id, "name": name, "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": map, "x": x, "y": y, "f": "e" }] })
	};
	c["npcs"]["90802"] = npc(90802, "Barrens Runner", 1413, 90, 90);
	c["npcs"]["90803"] = npc(90803, "Undercity Runner", 1458, 66, 44);
	c["npcs"]["90804"] = npc(90804, "Hillsbrad Runner", 1424, 60, 20);
	let quest = |id: i32, title: &str, giver: i32, kill: bool, pre: &[i32]| {
		json!({
			"id": id, "title": title, "level": 22, "minLevel": 18, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [giver], "object": [], "item": [] }, "end": { "npc": [1952], "object": [] },
			"objectives": if kill { json!([{ "type": "kill", "id": 90899, "count": 1, "text": "Worgen" }]) } else { json!([]) },
			"pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	c["quests"]["90810"] = quest(90810, "Down in the Keep", 1952, true, &[]);
	c["quests"]["90811"] = quest(90811, "Word from the Barrens", 90802, false, &[]);
	c["quests"]["90812"] = quest(90812, "Word from the Undercity", 90803, false, &[]);
	c["quests"]["90813"] = quest(90813, "Word from Hillsbrad", 90804, false, &[]);
	for id in ["90810", "90811", "90812", "90813"] {
		i["forever"]["quests"][id] = json!({ "area": 209 });
	}
	let pack = pack_of(&c, &i);
	let script = k(&format!(
		r#"{CRUMB_TRAVEL}
local plan = D.PickupPlan("{{KEY}}")
local take, pre, crumbs = {{}}, {{}}, {{}}
for _, t in ipairs(plan.take) do
	take[#take + 1] = t.quest.id
	if t.quest.id == 90815 then for _, r in ipairs(t.pre) do pre[#pre + 1] = r.id end end
end
table.sort(take)
for _, b in ipairs(plan.breadcrumbs or {{}}) do crumbs[tostring(b.id)] = {{ far = b.far, taken = b.taken, detour = b.detour and math.floor(b.detour) or false }} end
local accepts = {{}}
for _, s in ipairs(D.PickupGuide("{{KEY}}").steps) do
	for _, g in ipairs(s.goals) do if g.t == "accept" then accepts[#accepts + 1] = g.quest end end
end
table.sort(accepts)
emit({{ take = take, pre = pre, crumbs = crumbs, accepts = accepts }})"#
	));
	let uc = run(&pack, &script, Opts { cls: "MAGE", ..Default::default() }).remove(0);
	let show = serde_json::to_string(&uc).unwrap();
	assert!(takes(&uc, 90810), "the target is taken straight from Hadrec: {show}");
	assert_eq!(uc["crumbs"]["90811"]["far"], true, "the Barrens breadcrumb is on another continent: {show}");
	assert!(!takes(&uc, 90811), "left out: {show}");
	assert!(uc["crumbs"]["90813"]["detour"].as_i64().unwrap_or(0) > 300, "Hillsbrad is a detour over 300 s: {show}");
	assert!(!takes(&uc, 90813), "left out: {show}");
	assert!(uc["crumbs"]["90812"]["detour"].as_i64().unwrap_or(9999) <= 300, "the Undercity one is on the way: {show}");
	// A kept breadcrumb goes on its target's way (handed in before the target is asked for, #2046): no take of its
	// own, but the guide takes it.
	let accepts: Vec<i64> = uc["accepts"].as_array().unwrap().iter().filter_map(Value::as_i64).collect();
	assert!(accepts.contains(&90812) && !takes(&uc, 90812), "the breadcrumb next to the player stays, on its target's way: {show}");
	assert!(!accepts.contains(&90811) && !accepts.contains(&90813), "no accept of a left-out breadcrumb: {show}");
	// From Hillsbrad, Word from Hillsbrad is on the way out: it stays.
	let hb = run(&pack, &script, Opts { cls: "MAGE", at: Some([1424, 60, 21]), ..Default::default() }).remove(0);
	assert!(accepts_of(&hb, 90813), "taken by a player standing beside its giver: {}", serde_json::to_string(&hb).unwrap());
	// #1402 (Geekmandem at Stonetalon Peak, Castpipe's Task 200 s out of his way): a breadcrumb that crosses the
	// sea to its target is taken only from the town of its giver (150 s). From beside the Barrens Runner, Word
	// from the Barrens stays; from the zone's far corner it is 190 s out of the way, under 300 s, and left out.
	let beside = run(&pack, &script, Opts { cls: "MAGE", at: Some([1413, 90, 95]), ..Default::default() }).remove(0);
	let show = serde_json::to_string(&beside).unwrap();
	assert_eq!(beside["crumbs"]["90811"]["far"], false, "the player is on its continent: {show}");
	assert!(beside["crumbs"]["90811"]["detour"].as_i64().unwrap_or(9999) <= 150, "beside the player: {show}");
	assert!(accepts_of(&beside, 90811), "taken from beside its giver: {show}");
	let corner = run(&pack, &script, Opts { cls: "MAGE", at: Some([1413, 5, 5]), ..Default::default() }).remove(0);
	let show = serde_json::to_string(&corner).unwrap();
	let detour = corner["crumbs"]["90811"]["detour"].as_i64().unwrap_or(0);
	assert!(detour > 150 && detour <= 300, "a detour the 300 s rule would keep: {show}");
	assert!(!takes(&corner, 90811), "left out: it crosses the sea for a quest Hadrec gives anyway: {show}");
	assert!(takes(&corner, 90810), "the target still taken: {show}");
	drop(pack);
	// Lost Letters (90815, Hadrec) requires Hillsbrad Orders (90814, Hillsbrad): a required errand stays however
	// far, and Word from Hillsbrad, beside it, is then on the way too.
	c["quests"]["90814"] = quest(90814, "Hillsbrad Orders", 90804, false, &[]);
	c["quests"]["90815"] = quest(90815, "Lost Letters", 1952, true, &[90814]);
	i["forever"]["quests"]["90815"] = json!({ "area": 209 });
	let both = pack_of(&c, &i);
	let req = run(&both, &script, Opts { cls: "MAGE", ..Default::default() }).remove(0);
	let show = serde_json::to_string(&req).unwrap();
	assert!(takes(&req, 90815), "Lost Letters taken: {show}");
	assert_eq!(req["pre"], json!([90814]), "after the required Hillsbrad Orders: {show}");
	assert!(accepts_of(&req, 90813), "Word from Hillsbrad rides along with it: {show}");
}

/// Whether the guide (its `accepts` list) takes quest `id`: as a take of its own, or on another's way.
fn accepts_of(v: &Value, id: i64) -> bool {
	v["accepts"].as_array().into_iter().flatten().any(|x| x.as_i64() == Some(id))
}

// #2795 (Ashwarden, 38labadmin): a cross-sea breadcrumb without a prerequisite of its own is
// judged from where the player stands, never from another stop on the route. Here 1010/1014 put
// Eastern Kingdoms stops (including Bethor Iceshard in the Undercity) on the plan, while Doan
// Karhan's 1740 is in the Barrens. A player already in the Barrens skips Bethor's cross-sea
// breadcrumb to Doan (90820), whereas a player in the Undercity beside Bethor keeps it.
#[test]
fn a_cross_sea_breadcrumb_is_judged_from_where_the_player_stands_not_other_stops_2795() {
	let (mut c, mut i) = fixture_parts();
	c["quests"]["90820"] = json!({
		"id": 90820,
		"title": "Word from the Undercity",
		"level": 22,
		"minLevel": 18,
		"faction": "H",
		"races": null,
		"classes": null,
		"start": { "npc": [1498], "object": [], "item": [] },
		"end": { "npc": [6247], "object": [] },
		"objectives": [],
		"pre": [],
		"zone": 1413,
		"rewards": [],
		"choices": [],
		"preAny": [],
	});
	i["forever"]["quests"]["90820"] = json!({ "area": 209 });
	let pack = pack_of(&c, &i);
	let script = k(&format!(
		r#"{CRUMB_TRAVEL}
local plan = D.PickupPlan("{{KEY}}")
local take, crumbs, accepts = {{}}, {{}}, {{}}
for _, t in ipairs(plan.take) do take[#take + 1] = t.quest.id end
table.sort(take)
for _, b in ipairs(plan.breadcrumbs or {{}}) do
	crumbs[tostring(b.id)] = {{ far = b.far, sea = b.sea, taken = b.taken }}
end
for _, s in ipairs(D.PickupGuide("{{KEY}}").steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "accept" then accepts[#accepts + 1] = g.quest end
	end
end
table.sort(accepts)
emit({{ take = take, crumbs = crumbs, accepts = accepts }})"#
	));
	let barrens = run(&pack, &script, Opts { at: Some(BARRENS), ..Default::default() }).remove(0);
	let show = serde_json::to_string(&barrens).unwrap();
	assert!(takes(&barrens, 1740), "target quest taken directly in the Barrens: {show}");
	assert_eq!(barrens["crumbs"]["90820"]["sea"], true, "cross-sea breadcrumb: {show}");
	assert_eq!(barrens["crumbs"]["90820"]["far"], true, "judged from the Barrens: {show}");
	assert_eq!(barrens["crumbs"]["90820"]["taken"], false, "dropped from the Barrens: {show}");
	assert!(!accepts_of(&barrens, 90820), "no accept for dropped cross-sea breadcrumb: {show}");

	let uc = run(&pack, &script, Opts::default()).remove(0);
	let show = serde_json::to_string(&uc).unwrap();
	assert_eq!(uc["crumbs"]["90820"]["far"], false, "player is on its continent: {show}");
	assert_eq!(uc["crumbs"]["90820"]["taken"], true, "kept from the Undercity: {show}");
	assert!(accepts_of(&uc, 90820), "accepted when standing in the Undercity: {show}");
}

// Travel between the fixture's zones by the way a player goes (seconds): Undercity and Silverpine are next
// door, the Barrens a zeppelin away.
const ZONE_TRAVEL: &str = r#"
local ZONES = { [1458] = "uc", [1421] = "sp", [1413] = "b" }
local COST = { ["uc-sp"] = 120, ["uc-b"] = 250, ["sp-b"] = 370 }
Polestar.TravelCost = function(a, b)
	local za, zb = ZONES[a.map], ZONES[b.map]
	if not (za and zb) then return nil end
	if za == zb then return 20 + math.abs(a.x - b.x) + math.abs(a.y - b.y) end
	return COST[za .. "-" .. zb] or COST[zb .. "-" .. za]
end"#;

#[test]
fn the_route_plans_toward_the_entrance_from_the_undercity_the_barrens_come_first_so_the_silverpine_chain_ends_next_to_the_keep() {
	let pack = default_pack();
	let out = run(&pack, &format!("{ZONE_TRAVEL}\n{}", k(r#"emit(describe(D.PickupGuide("{KEY}")))"#)), Opts::default()).remove(0);
	// A nearest-next walk took Bethor first (next door), went on through Silverpine, then to the Barrens and
	// all the way back to the keep.
	assert_eq!(out, barrens_first());
}

// Dungeons.PlanStops on its own: cities as points, travel by city pair.
const PLAN: &str = r#"
local CITY = { tb = { tb = 30, og = 300, uc = 450 }, og = { tb = 300, og = 30, uc = 200 }, uc = { tb = 450, og = 200, uc = 30 } }
local function at(city, name) return { city = city, name = name } end
local function travel(a, b) return CITY[a.city][b.city] end
local function names(stops, order)
	local out = {}
	for i, s in ipairs(order) do out[i] = stops[s].inP.name end
	return out
end
"#;

#[test]
fn ragefire_chasm_from_thunder_bluff_the_givers_in_thunder_bluff_the_undercity_then_orgrimmar_next_to_the_entrance() {
	let pack = default_pack();
	let script = PLAN.to_string()
		+ r#"
local stops = {
	{ inP = at("tb", "Thunder Bluff giver"), outP = at("tb"), deps = {} },
	{ inP = at("og", "Orgrimmar giver"), outP = at("og"), deps = {} },
	{ inP = at("uc", "Undercity giver"), outP = at("uc"), deps = {} },
}
local order, cost = D.PlanStops(stops, at("tb"), at("og", "entrance"), travel)
emit({ route = names(stops, order), cost = cost })"#;
	let out = run(&pack, &script, Opts::default()).remove(0);
	assert_eq!(out["route"], json!(["Thunder Bluff giver", "Undercity giver", "Orgrimmar giver"]));
	assert_eq!(out["cost"], 30 + 450 + 200 + 30, "not 30 + 300 + 200 + 200 (Orgrimmar, the Undercity and back)");
}

#[test]
fn planstops_keeps_every_stop_after_the_ones_it_waits_on_and_a_giver_s_visits_fall_together_where_they_can() {
	let pack = default_pack();
	let script = PLAN.to_string()
		+ r#"
-- A chain: a prerequisite from the Undercity turned in at Orgrimmar, then a
-- second one from Orgrimmar; the Orgrimmar giver has one quest open now and
-- one that waits on the chain.
local stops = {
	{ inP = at("uc", "first link"), outP = at("og"), deps = {} },
	{ inP = at("og", "second link"), outP = at("og"), deps = { 1 } },
	{ inP = at("og", "giver, open now"), outP = at("og"), deps = {} },
	{ inP = at("og", "giver, after the chain"), outP = at("og"), deps = { 2 } },
}
local order = D.PlanStops(stops, at("og"), at("og", "entrance"), travel)
-- Above the exact size: the improved nearest-next order still honours every dependency.
local many, from = {}, at("tb")
for i = 1, 14 do
	local city = ({ "tb", "og", "uc" })[i % 3 + 1]
	many[i] = { inP = at(city, "s" .. i), outP = at(city), deps = i > 1 and i % 4 == 0 and { i - 1 } or {} }
end
local big = D.PlanStops(many, from, at("og", "entrance"), travel)
local pos, ok = {}, #big == 14
for p, i in ipairs(big) do pos[i] = p end
for i, s in ipairs(many) do for _, d in ipairs(s.deps) do ok = ok and pos[d] < pos[i] end end
emit({ route = names(stops, order), big = ok })"#;
	let out = run(&pack, &script, Opts::default()).remove(0);
	// The chain in its order; the giver's two visits fall together after it, one stop instead of two trips.
	assert_eq!(out["route"], json!(["first link", "second link", "giver, open now", "giver, after the chain"]));
	assert_eq!(out["big"], true);
}

// #3609 (BestOfLazy): the Hall of Thanes pick-up guide took Thom Filch's and Afadra Dunwall's quests at the
// entrance first, sent the player out to Dun Morogh for the Underground Map and back. On 0.4.2's data the
// dungeon's point was at 15.1,86 in Ironforge, nearer Dun Morogh's gate than its givers (the Dun Morogh part
// then the entrance cost more than going via the givers); 0.4.3's is where 54 players walked in, 28.3,47.6,
// beside them (data/codex/entrances.json). The travel seconds below are the addon's own (Lookup.Travel, the 0.4.3
// Codex, a Dwarf in Ironforge): from the city, the Dun Morogh part comes first, on the way in.
#[test]
fn the_hall_of_thanes_takes_the_dun_morogh_part_first_on_the_way_in_3609() {
	let pack = default_pack();
	let script = r#"
local T = {
	city = { thom = 25, afadra = 27, spy = 323, farsen = 300, entrance = 30 },
	thom = { afadra = 3, spy = 306, farsen = 218, entrance = 6 },
	afadra = { thom = 3, spy = 308, farsen = 216, entrance = 7 },
	spy = { thom = 306, afadra = 308, farsen = 113, entrance = 310 },
	farsen = { thom = 218, afadra = 216, spy = 113, entrance = 213 },
}
local OLD = { thom = 46, afadra = 44, farsen = 195, spy = 290, city = 40 } -- to 0.4.2's point, 15.1,86
local function at(name) return { name = name } end
local function plan(old)
	local function travel(a, b)
		if b.name == "entrance" and old then return OLD[a.name] end
		return a.name == b.name and 0 or T[a.name][b.name] or T[b.name][a.name]
	end
	local stops = {
		{ inP = at("thom"), outP = at("thom"), deps = {} },
		{ inP = at("afadra"), outP = at("afadra"), deps = {} },
		{ inP = at("spy"), outP = at("farsen"), deps = {} }, -- the Underground Map: collected, taken, handed in to Farsen
		{ inP = at("farsen"), outP = at("farsen"), deps = { 3 } },
	}
	local order = D.PlanStops(stops, at("city"), at("entrance"), travel)
	local out = {}
	for i, s in ipairs(order) do out[i] = stops[s].inP.name end
	return out
end
emit({ now = plan(false), then_ = plan(true) })"#;
	let out = run(&pack, script, Opts::default()).remove(0);
	assert_eq!(out["now"], json!(["spy", "farsen", "afadra", "thom"]), "Dun Morogh first, the givers beside the entrance last");
	assert_eq!(out["then_"], json!(["thom", "afadra", "spy", "farsen"]), "0.4.2's point: the givers first, then out and back");
}

// After the run (Dungeons/Handin.lua): Arugal Must Die is finished, The Book of Ur is not; Return to Dalar
// opens when Arugal Must Die is turned in to Dalar, who gives it.
fn after_run() -> Opts {
	Opts { done: vec![1098, 1740, 1011], log: vec![1013], ready: vec![1014], ..Default::default() }
}

#[test]
fn after_the_run_a_finished_quest_routes_to_its_turn_in_the_follow_up_it_opens_is_taken_there_an_unfinished_one_is_a_note() {
	let pack = default_pack();
	let out = run(
		&pack,
		&k(r#"
local plan = D.HandinPlan("{KEY}")
local def = D.HandinGuide("{KEY}")
local ids = function(list, f) local o = {} for i, x in ipairs(list) do o[i] = f(x) end return o end
local last = def.steps[#def.steps]
emit({ hand = ids(plan.hand, function(h) return h.quest.id end), ender = { plan.hand[1].ender.name, plan.hand[1].ender.map },
	unfinished = ids(plan.unfinished, function(q) return q.id end),
	follow = ids(D.HandinFollowUps(plan), function(f) return f.rec.id end),
	title = def.title, steps = describe(def), note = last.goals[#last.goals].text, turnin = { last.goals[1].npcName, last.goals[1].map, last.goals[1].x } })"#),
		after_run(),
	)
	.remove(0);
	assert_eq!(out["hand"], json!([1014]));
	assert_eq!(out["ender"], json!(["Dalar Dawnweaver", 1421]));
	assert_eq!(out["unfinished"], json!([1013]));
	assert_eq!(out["follow"], json!([1016]), "Return to Dalar, given by the NPC Arugal Must Die is turned in to");
	assert_eq!(out["title"], "Shadowfang Keep: hand in the quests");
	assert_eq!(out["steps"], json!([{ "title": "Dalar Dawnweaver", "goals": "turnin:1014 accept:1016 turnin:1016 note" }]), "Return to Dalar asks nothing: handed in on the spot (#1748)");
	assert_eq!(out["note"], "Not finished yet: “The Book of Ur”");
	assert_eq!(out["turnin"], json!(["Dalar Dawnweaver", 1421, 44.2]));
}

#[test]
fn after_the_run_a_follow_up_from_a_giver_next_door_is_a_stop_of_its_own_one_far_away_or_one_this_character_cannot_take_is_left_out_a_finished_delivery_is_handed_in() {
	let pack = default_pack();
	let r = run(
		&pack,
		&k(r#"
local function follow() local o = {} for i, f in ipairs(D.HandinFollowUps(D.HandinPlan("{KEY}"))) do o[i] = f.rec.id end return o end
emit(follow())
-- Held, so the Codex keeps this record while its giver is moved.
local dalar = Polestar.Codex.Quest(1016)
dalar.start.npc = { 1952 } -- High Executor Hadrec, next to Dalar
emit(describe(D.HandinGuide("{KEY}")))
dalar.start.npc = { 6247 } -- Doan Karhan, in the Barrens
emit(#follow())
dalar.start.npc = { 1938 }
stub.world.level = 17
emit(#follow())
stub.world.level = 21
stub.world.finish(1013)
emit(describe(D.HandinGuide("{KEY}")))"#),
		Opts { at: Some(BARRENS), ..after_run() },
	);
	let (barrens, near, far, low, both) = (&r[0], &r[1], &r[2], &r[3], &r[4]);
	assert_eq!(*barrens, json!([1016]), "nearness is measured from the turn-in, not from where the player stands");
	assert_eq!(
		*near,
		json!([
			{ "title": "Dalar Dawnweaver", "goals": "turnin:1014" },
			{ "title": "High Executor Hadrec", "goals": "accept:1016" },
			{ "title": "Dalar Dawnweaver", "goals": "turnin:1016 note" },
		]),
		"a delivery taken next door goes back to its ender (#1748)"
	);
	assert_eq!(*far, 0);
	assert_eq!(*low, 0, "Return to Dalar needs level 18");
	let mut goals: Vec<&str> = both.as_array().unwrap().iter().map(|s| text(&s["goals"])).collect();
	goals.sort();
	assert_eq!(goals, vec!["turnin:1013", "turnin:1014 accept:1016 turnin:1016"]);
}

// Fitz, 2026-11-15: after a run the hand-in route starts with the quest givers closest to where the player comes
// out of the dungeon, then on in travel order, never in the page's quest order. Inside an instance the client
// gives no position, so the route was planned from nowhere and kept the page's order: two hand-ins in the
// Undercity first (the page's lower-level quests), then the one in Silverpine next to Shadowfang Keep's door.
// With no position the route starts at the entrance (where the player comes out); in the Undercity's two
// hand-ins stay together. #3314 (Sley, #3760 Thomas): a client that gives a position inside the instance gives it
// on the instance's own map, from which every stop cost the same, and the City of Dalaran's Image of Archmage
// Modera, at the door, came last: inside an instance the route starts at the entrance whatever the position says
// (here the stub puts the player by the Undercity's enders).
#[test]
fn after_the_run_the_hand_in_route_starts_with_the_givers_nearest_the_way_out_then_on_in_travel_order() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9060"] = sideless_npc(9060, "Undercity Ender", 1458, 66, 44);
	c["npcs"]["9061"] = sideless_npc(9061, "Undercity Neighbour", 1458, 67, 45);
	c["npcs"]["9062"] = sideless_npc(9062, "Silverpine Ender", 1421, 45, 66);
	for (id, title, npc, level) in [(90720, "Far Errand", 9060, 20), (90721, "Next Door Errand", 9062, 24), (90722, "Far Errand Two", 9061, 21)] {
		c["quests"][id.to_string()] = page_quest(id, title, Value::Null, npc, npc);
		c["quests"][id.to_string()]["level"] = json!(level);
		i["forever"]["quests"][id.to_string()] = json!({ "area": 209, "xp": 1000 });
	}
	let own = pack_of(&c, &i);
	let script = k(r#"
local out = {}
for _, s in ipairs((D.HandinGuide("{KEY}") or { steps = {} }).steps) do
	for _, g in ipairs(s.goals) do if g.t == "turnin" then out[#out + 1] = g.quest end end
end
emit(out)"#);
	let o = |at: Option<[i32; 3]>| Opts { at, done: vec![1098], log: vec![], ready: vec![90720, 90721, 90722], ..Default::default() };
	let inside = run(&own, &script, o(None)).remove(0);
	let door = run(&own, &script, o(Some([1421, 45, 67]))).remove(0);
	let placed = run(&own, &format!("function IsInInstance() return true, \"party\" end\n{script}"), o(Some([1458, 66, 44]))).remove(0);
	for (out, at) in [(&inside, "inside the dungeon"), (&door, "at the entrance"), (&placed, "inside, with a position (#3314)")] {
		assert_eq!(out[0], 90721, "{at}: the giver by the dungeon's door first: {out}");
		let mut rest: Vec<i64> = out.as_array().unwrap()[1..].iter().map(|v| v.as_i64().unwrap()).collect();
		rest.sort();
		assert_eq!(rest, vec![90720, 90722], "{at}: then the Undercity's two together: {out}");
	}
}

#[test]
fn nothing_to_hand_in_handin_says_so_and_builds_no_guide_the_text_names_what_is_not_finished() {
	let pack = default_pack();
	let out = run(
		&pack,
		&k(r#"
local before = tabIds()
local id, why = D.HandIn("{KEY}")
emit({ id = id or false, why = why or false, guide = Polestar.Guides.Get("lookup/handin/{KEY}") ~= nil, same = #tabIds() == #before,
	text = D.HandinText(D.HandinPlan("{KEY}")) })
stub.world.abandon(1013)
emit(D.HandinText(D.HandinPlan("{KEY}")))"#),
		Opts::default(),
	)
	.remove(0);
	assert_eq!(out, json!({ "id": false, "why": "nothing", "guide": false, "same": true, "text": "Not finished yet: “The Book of Ur”." }));
}

#[test]
fn handin_takes_the_place_of_the_pick_up_guide_once_that_one_is_at_the_entrance_comes_back_after_reload_and_plays_to_the_end() {
	let pack = default_pack();
	let opts = || Opts { done: vec![1098, 1740, 1011, 1014], log: vec![], ready: vec![1013], ..Default::default() };
	let script = k(r#"
-- Return to Dalar is all that is left to pick up: its step, then the entrance.
D.PickUp("{KEY}")
Polestar.Engine.OpenTab("lookup/pickup/{KEY}")
local early = { D.HandIn("{KEY}") }
local kept = tabIds()
stub.world.accept(1016, { 1 })
stub.advance(0.6)
local id = D.HandIn("{KEY}")
local s = Polestar.CharState()
emit({ early = early[1] or false, kept = kept, id = id or false, tabs = tabIds(), active = Polestar.Engine.GetGuide().id,
	order = s.dungeonHandin and s.dungeonHandin["{KEY}"] or false, saved = s.tabs })
stub.advance(0.6)
{SIMULATE}"#)
	.replace("{SIMULATE}", SIMULATE.as_str());
	let r = run(&pack, &script, opts());
	let (first, out) = (&r[0], &r[1]);
	assert_eq!(first["early"], "lookup/handin/shadowfang-keep", "built while the pick-up guide still has a quest to take");
	assert_eq!(first["kept"], json!(["lookup/pickup/shadowfang-keep", "lookup/handin/shadowfang-keep"]), "then both stay open");
	assert_eq!(first["id"], "lookup/handin/shadowfang-keep");
	assert_eq!(first["tabs"], json!(["lookup/handin/shadowfang-keep"]), "at its last step the pick-up guide gives up its tab");
	assert_eq!(first["active"], "lookup/handin/shadowfang-keep");
	assert_eq!(first["order"], json!(["enpc2934"]));
	assert!(!truthy(&out["stuck"]), "stuck: {}", out["stuck"]);
	assert_eq!(out["done"], true);
	assert_eq!(out["missing"], json!({}));
	let saved = format!(
		"PolestarCharDB = {{ schema = 1, tabs = {}, activeTab = 1, dungeonHandin = {{ [{}] = {} }} }}",
		lua_value(&first["saved"]),
		serde_json::to_string(KEY).unwrap(),
		lua_value(&first["order"])
	);
	let after = run(&pack, &k(r#"emit({ tabs = tabIds(), steps = describe(Polestar.Guides.Get("lookup/handin/{KEY}")) })"#), Opts { at: None, saved: Some(saved), ..opts() }).remove(0);
	assert_eq!(after, json!({ "tabs": ["lookup/handin/shadowfang-keep"], "steps": [{ "title": "Keeper Bel'dugur", "goals": "turnin:1013" }] }));
}

// #2765 (a Hillsbrad player: after Shadowfang Keep the guide went back to the leveling route, and only the
// dungeon page's Hand in the quests button guided the turn-ins): a saved pick-up tab is rebuilt at /reload or
// login, and once every quest is taken there is nothing left to pick up, so the build gave nothing and the tab
// was dropped with the end card that offers the hand-ins. It comes back as the hand-in guide in its place.
#[test]
fn a_saved_pick_up_tab_with_nothing_left_to_take_comes_back_after_reload_as_the_hand_in_guide_in_its_place_2765() {
	let pack = default_pack();
	let saved = format!("PolestarCharDB = {{ schema = 1, tabs = {{ {} }}, activeTab = 1 }}", serde_json::to_string(GID).unwrap());
	let after = run(
		&pack,
		&k(r#"emit({ tabs = tabIds(), active = Polestar.Engine.GetGuide() and Polestar.Engine.GetGuide().id or false, pickup = D.PickupGuide("{KEY}") ~= nil, steps = describe(Polestar.Guides.Get("lookup/handin/{KEY}")) })"#),
		Opts { at: None, saved: Some(saved), ..after_run() },
	)
	.remove(0);
	assert_eq!(
		after,
		json!({ "tabs": ["lookup/handin/shadowfang-keep"], "active": "lookup/handin/shadowfang-keep", "pickup": false,
			"steps": [{ "title": "Dalar Dawnweaver", "goals": "turnin:1014 accept:1016 turnin:1016 note" }] })
	);
}

// A dungeon with a way in for each faction (the City of Dalaran, #706): the page, the arrow and the pick-up
// guide's last step (all from Dungeons.Get, over the Codex pack's decoder) use the character's own.
#[test]
fn a_dungeon_with_a_way_in_for_each_faction_the_page_and_the_arrow_lead_to_the_character_s_own_the_guide_ends_there() {
	let (mut codex, inputs) = fixture_parts();
	codex["instances"][KEY]["entrance"]["A"] = json!({ "map": 1421, "x": 50, "y": 60 });
	let sides = pack_of(&codex, &inputs);
	let enter = k(r#"local d, def = D.Get("{KEY}"), D.PickupGuide("{KEY}")
local at
for _, g in ipairs(def and def.steps[#def.steps].goals or {}) do if g.t == "goto" then at = { g.map, g.x, g.y } end end
emit({ page = { d.entrance.map, d.entrance.x, d.entrance.y }, arrow = { D.Entrance("{KEY}") }, guide = at })"#);
	let horde = run(&sides, &enter, Opts::default()).remove(0);
	assert_eq!(horde, json!({ "page": [1421, 44.8, 67.8], "arrow": [1421, 44.8, 67.8, "e"], "guide": [1421, 44.8, 67.8] }), "the Horde: the one way in");
	let alliance = run(&sides, &enter, Opts { race: "Human", faction: "Alliance", cls: "PALADIN", done: vec![], log: vec![], ..Default::default() }).remove(0);
	assert_eq!(json!([alliance["page"], alliance["arrow"]]), json!([[1421, 50, 60], [1421, 50, 60]]), "the Alliance: its own");
}

// #1328: with six tabs open, a Dungeons guide (Lookup.Guide) used to take the active tab's place, often the
// leveling guide, though its buttons say it opens in a new tab and every caller has a "Six tabs is the limit"
// line for this. It is refused now and no tab changes; a hand-in still takes the tab of a pick-up guide at its
// last step, whichever tab is active.
const SIX_TABS: &str = r#"
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
for i = 1, 6 do
	Polestar.RegisterGuide({ id = "test/f" .. i, pack = "test", title = "Filler " .. i, minLevel = 1, maxLevel = 60, steps = { { goals = { { t = "level", level = 60 } } } } })
end
local E = Polestar.Engine
while #E.GetTabs() > 0 do E.CloseTab(1) end
"#;

#[test]
fn with_six_tabs_open_a_dungeon_guide_never_takes_the_active_tab_a_hand_in_still_takes_the_finished_pick_up_s_tab() {
	let pack = default_pack();
	let refused = run(
		&pack,
		&(SIX_TABS.to_string()
			+ &k(r#"
for i = 1, 6 do E.OpenTab("test/f" .. i, false) end
E.SelectTab(1)
local id, why = D.PickUp("{KEY}")
emit({ id = id or false, why = why or false, tabs = tabIds(), active = E.GetGuide().id })"#)),
		Opts::default(),
	)
	.remove(0);
	assert_eq!(refused, json!({ "id": false, "why": "tabs", "tabs": ["test/f1", "test/f2", "test/f3", "test/f4", "test/f5", "test/f6"], "active": "test/f1" }));

	let opts = Opts { done: vec![1098, 1740, 1011, 1014], log: vec![], ready: vec![1013], ..Default::default() };
	let handed = run(
		&pack,
		&(SIX_TABS.to_string()
			+ &k(r#"
D.PickUp("{KEY}")
for i = 1, 5 do E.OpenTab("test/f" .. i, false) end
E.SelectTab(3)
stub.world.accept(1016, { 1 })
stub.advance(0.6)
local id, why = D.HandIn("{KEY}")
emit({ id = id or false, why = why or false, tabs = tabIds(), active = E.GetGuide().id })"#)),
		opts,
	)
	.remove(0);
	assert_eq!(
		handed,
		json!({
			"id": "lookup/handin/shadowfang-keep",
			"why": false,
			"tabs": ["lookup/handin/shadowfang-keep", "test/f1", "test/f2", "test/f3", "test/f4", "test/f5"],
			"active": "lookup/handin/shadowfang-keep",
		})
	);
}

// #1591 (Ragefire Chasm, four quests already in the log): the entrance step listed each as a row of its own,
// "In your log already: ..." four times above "Enter Ragefire Chasm". They are one line in the step's note now;
// the step's rows are the way in and the note for after the run.
#[test]
fn the_quests_already_in_the_log_are_one_line_in_the_entrance_step_s_note_not_a_row_each_1591() {
	let pack = default_pack();
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local carried = {}
for i, q in ipairs(plan.carried) do carried[i] = q.id end
local def = D.PickupGuide("{KEY}")
local last = def.steps[#def.steps]
emit({ carried = carried, last = describe(def)[#def.steps], note = last.note or false })"#);
	let out = run(&pack, &script, Opts { log: vec![1013, 1014], ..Default::default() }).remove(0);
	assert_eq!(out["carried"], json!([1013, 1014]));
	assert_eq!(out["last"], json!({ "title": "Shadowfang Keep", "goals": "goto note" }), "no row per quest in the log");
	assert_eq!(out["note"], "In your log already: \u{201c}The Book of Ur\u{201d}, \u{201c}Arugal Must Die\u{201d}");
	let none = run(&pack, &script, Opts { log: vec![], ..Default::default() }).remove(0);
	assert_eq!(none["note"], false, "nothing in the log: no note");
}

// #1589, #1590 (Fitz, Scourge Warlock 13, Ragefire Chasm's pick-up guide): Hidden Enemies' step said only
// "Collect Lieutenant's Insignia", which two Burning Blade mobs drop one time in five in Skull Rock's cave, and
// "Talk to Neeru Fireblade", who has several pages of dialogue to click through before the line ticks. A
// Lookup quest step's collect goal now names the mobs, as compiled guides do (two sources: both; more: only a
// 50% one), and a talk objective's step says to click through the dialogue. Here A (90601) asks for an item
// two mobs drop at 20%, B (90602) to speak to Neeru, and D (90603) is the dungeon quest after them.
#[test]
fn a_lookup_step_names_the_mobs_that_drop_its_quest_item_and_a_talk_objective_says_to_click_through_the_dialogue_1589_1590() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, faction: Value, x: i32, y: i32| {
		json!({
			"id": id, "name": name, "level": 11, "levelMax": null, "faction": faction, "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": x, "y": y, "f": "e" }],
		})
	};
	c["npcs"]["90610"] = npc(90610, "Thrall", json!("H"), 40, 40);
	c["npcs"]["90612"] = npc(90612, "Neeru Fireblade", json!("H"), 42, 42);
	c["npcs"]["90613"] = npc(90613, "Burning Blade Fanatic", Value::Null, 55, 10);
	c["npcs"]["90614"] = npc(90614, "Burning Blade Apprentice", Value::Null, 54, 9);
	c["items"]["90620"] = json!({ "id": 90620, "name": "Lieutenant's Insignia", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [{ "type": "drop", "npc": 90614, "chance": 20.0 }, { "type": "drop", "npc": 90613, "chance": 20.0 }] });
	let quest = |id: i32, title: &str, pre: &[i32], objectives: Value| {
		json!({
			"id": id, "title": title, "level": 14, "minLevel": 10, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [90610], "object": [], "item": [] }, "end": { "npc": [90610], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	c["quests"]["90601"] = quest(90601, "Hidden Enemies", &[], json!([{ "type": "item", "id": 90620, "count": 1, "text": "Lieutenant's Insignia" }]));
	c["quests"]["90602"] = quest(90602, "Hidden Enemies, Neeru", &[90601], json!([{ "type": "talk", "id": 90612, "count": 1, "text": "Neeru Fireblade" }]));
	c["quests"]["90603"] = quest(90603, "The Dungeon Quest", &[90602], json!([{ "type": "kill", "id": 90621, "count": 1, "text": "Boss" }]));
	i["forever"]["quests"]["90603"] = json!({ "area": 209 });
	let script = k(r#"
local E = Polestar.Engine
D.PickUp("{KEY}")
local g = E.GetGuide()
local out = {}
for s, step in ipairs(g.steps) do
	for gi, goal in ipairs(step.goals) do
		if goal.t == "collect" and goal.quest == 90601 then
			local v = E.GetStepView(s).goals[gi]
			out.collect = { from = goal.from or false, fromId = goal.fromId or false, also = goal.fromAlso or false, alsoId = goal.fromAlsoId or false, text = v.text }
		end
		if goal.t == "talk" and goal.quest == 90602 then out.talkNote = step.note or false end
		if goal.t == "accept" and goal.quest == 90602 then out.acceptNote = goal.note or false end
	end
end
emit(out)"#);
	let out = run(&pack_of(&c, &i), &script, Opts { cls: "MAGE", ..Default::default() }).remove(0);
	assert_eq!(
		out["collect"],
		json!({ "from": "Burning Blade Fanatic", "fromId": 90613, "also": "Burning Blade Apprentice", "alsoId": 90614,
			"text": "Kill Burning Blade Fanatic or Burning Blade Apprentice for Lieutenant's Insignia" }),
		"both droppers named, the lower id first at the same chance; no faction: mobs to kill"
	);
	// The step is a prerequisite of the dungeon quest too: its accept says so, the step's note how to do it.
	assert_eq!(out["acceptNote"], "Needed for “The Dungeon Quest”.");
	assert_eq!(out["talkNote"], "Neeru Fireblade: click through what they say until the quest's line is done.");

	// A third dropper, none at 50%: the item drops all around, no source is named (as compiled guides do).
	let mut wide = c.clone();
	wide["npcs"]["90615"] = npc(90615, "Burning Blade Neophyte", Value::Null, 53, 11);
	wide["items"]["90620"]["sources"].as_array_mut().unwrap().push(json!({ "type": "drop", "npc": 90615, "chance": 10.0 }));
	let out = run(&pack_of(&wide, &i), &script, Opts { cls: "MAGE", ..Default::default() }).remove(0);
	assert_eq!(json!([out["collect"]["from"], out["collect"]["text"]]), json!([false, "Collect Lieutenant's Insignia"]));
}

// #2236 (Bennistrov, Night Elf Druid 46, Uldaman's pick-up guide): Indurium's step sent him to Stonevault
// Rockchewers and Cave Hunters, elites in Uldaman's cave that the data has dropping the flakes every time, while
// players' recordings get every flake from the Stonevault Bonesnappers and Shamans in the Badlands. A Lookup step
// collects an item from the sources that need no group when any gives it 1% of the time or more, as compiled
// guides do; from elites only when nothing else drops it. Here the elites stand beside the giver and drop the item
// at 100%, two normal mobs farther off at 60%.
#[test]
fn a_lookup_step_collects_its_item_from_mobs_that_need_no_group_before_elites_that_drop_it_more_often_2236() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, faction: Value, elite: bool, x: i32, y: i32| {
		json!({
			"id": id, "name": name, "level": 11, "levelMax": null, "faction": faction, "rare": false, "elite": elite, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": x, "y": y, "f": "e" }],
		})
	};
	c["npcs"]["90610"] = npc(90610, "Thrall", json!("H"), false, 40, 40);
	c["npcs"]["90613"] = npc(90613, "Stonevault Rockchewer", Value::Null, true, 41, 41);
	c["npcs"]["90614"] = npc(90614, "Stonevault Cave Hunter", Value::Null, true, 42, 42);
	c["npcs"]["90615"] = npc(90615, "Stonevault Bonesnapper", Value::Null, false, 55, 10);
	c["npcs"]["90616"] = npc(90616, "Stonevault Shaman", Value::Null, false, 56, 11);
	let drop = |npc: i32, chance: f64| json!({ "type": "drop", "npc": npc, "chance": chance });
	c["items"]["90620"] = json!({ "id": 90620, "name": "Indurium Flake", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [drop(90613, 100.0), drop(90614, 100.0), drop(90615, 60.0), drop(90616, 60.0)] });
	let quest = |id: i32, title: &str, pre: &[i32], objectives: Value| {
		json!({
			"id": id, "title": title, "level": 14, "minLevel": 10, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [90610], "object": [], "item": [] }, "end": { "npc": [90610], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	c["quests"]["90601"] = quest(90601, "Indurium", &[], json!([{ "type": "item", "id": 90620, "count": 1, "text": "Indurium Flake" }]));
	c["quests"]["90603"] = quest(90603, "The Dungeon Quest", &[90601], json!([{ "type": "kill", "id": 90621, "count": 1, "text": "Boss" }]));
	i["forever"]["quests"]["90603"] = json!({ "area": 209 });
	let script = k(r#"
local E = Polestar.Engine
D.PickUp("{KEY}")
local g = E.GetGuide()
local out = {}
for s, step in ipairs(g.steps) do
	for gi, goal in ipairs(step.goals) do
		if goal.t == "collect" and goal.quest == 90601 then
			local v = E.GetStepView(s).goals[gi]
			out = { from = goal.from or false, also = goal.fromAlso or false, x = goal.x or false, y = goal.y or false,
				group = goal.group and goal.group.kind or false, text = v.text }
		end
	end
end
emit(out)"#);
	let out = run(&pack_of(&c, &i), &script, Opts { cls: "MAGE", ..Default::default() }).remove(0);
	assert_eq!(
		json!([out["from"], out["also"], out["group"], out["text"]]),
		json!(["Stonevault Bonesnapper", "Stonevault Shaman", false, "Kill Stonevault Bonesnapper or Stonevault Shaman for Indurium Flake"]),
		"the mobs that need no group; the elites beside the giver are left out: {out}"
	);
	assert_eq!((out["x"].as_f64(), out["y"].as_f64()), (Some(55.0), Some(10.0)), "at the Bonesnapper's spawn: {out}");

	// Only the elites drop it: the step goes to them, with the group warning, as before.
	let mut elites = c.clone();
	elites["items"]["90620"]["sources"] = json!([drop(90613, 100.0), drop(90614, 100.0)]);
	let out = run(&pack_of(&elites, &i), &script, Opts { cls: "MAGE", ..Default::default() }).remove(0);
	assert_eq!(json!([out["from"], out["also"], out["group"]]), json!(["Stonevault Rockchewer", "Stonevault Cave Hunter", "elite"]), "{out}");
	assert_eq!((out["x"].as_f64(), out["y"].as_f64()), (Some(41.0), Some(41.0)), "{out}");
}

// #5568 (Mandorina, Night Elf Rogue 52, Sunken Temple's pick-up guide): Rhapsody's Kalimdor Kocktail's step said
// "Kill Old Grizzlegut (rare) for Ironfur Liver" and led to the rare's one spot, while the Ironfur Bears around
// Feralas drop the livers too. The Codex of 0.4.4.2 lists the liver from Old Grizzlegut at 100%, Ironfur Patriarch
// at 42.15%, Grizzled Ironfur Bear at 31.58% and Ironfur Bear at 27.11%. A Lookup step leaves a rare that tops an
// item's droppers for the normal mobs when one of them drops it 5% of the time or more (the 5% of compiled guides'
// rare_leads, #3578). Here the rare stands beside the giver and the three bears farther off, at those chances.
#[test]
fn a_lookup_step_collects_its_item_from_normal_mobs_before_a_rare_that_drops_it_more_often_5568() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, faction: Value, rare: bool, x: i32, y: i32| {
		json!({
			"id": id, "name": name, "level": 11, "levelMax": null, "faction": faction, "rare": rare, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": x, "y": y, "f": "e" }],
		})
	};
	c["npcs"]["90630"] = npc(90630, "Rhapsody Shindigger", json!("H"), false, 40, 40);
	c["npcs"]["90633"] = npc(90633, "Old Grizzlegut", Value::Null, true, 41, 41);
	c["npcs"]["90634"] = npc(90634, "Ironfur Bear", Value::Null, false, 55, 10);
	c["npcs"]["90635"] = npc(90635, "Grizzled Ironfur Bear", Value::Null, false, 56, 11);
	c["npcs"]["90636"] = npc(90636, "Ironfur Patriarch", Value::Null, false, 57, 12);
	let drop = |npc: i32, chance: f64| json!({ "type": "drop", "npc": npc, "chance": chance });
	c["items"]["90640"] = json!({ "id": 90640, "name": "Ironfur Liver", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [drop(90633, 100.0), drop(90636, 42.15), drop(90635, 31.58), drop(90634, 27.11)] });
	let quest = |id: i32, title: &str, pre: &[i32], objectives: Value| {
		json!({
			"id": id, "title": title, "level": 14, "minLevel": 10, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [90630], "object": [], "item": [] }, "end": { "npc": [90630], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	c["quests"]["90631"] = quest(90631, "Kalimdor Kocktail", &[], json!([{ "type": "item", "id": 90640, "count": 3, "text": "Ironfur Liver" }]));
	c["quests"]["90632"] = quest(90632, "The Dungeon Quest", &[90631], json!([{ "type": "kill", "id": 90641, "count": 1, "text": "Boss" }]));
	i["forever"]["quests"]["90632"] = json!({ "area": 209 });
	let script = k(r#"
local E = Polestar.Engine
D.PickUp("{KEY}")
local g = E.GetGuide()
local out = {}
for s, step in ipairs(g.steps) do
	for gi, goal in ipairs(step.goals) do
		if goal.t == "collect" and goal.quest == 90631 then
			local v = E.GetStepView(s).goals[gi]
			out = { from = goal.from or false, also = goal.fromAlso or false, rank = goal.fromRank or false,
				x = goal.x or false, y = goal.y or false, text = v.text }
		end
	end
end
emit(out)"#);
	let out = run(&pack_of(&c, &i), &script, Opts { cls: "MAGE", ..Default::default() }).remove(0);
	assert_eq!(json!([out["from"], out["also"], out["rank"]]), json!([false, false, false]), "three normal mobs under 50% name none; the rare beside the giver is left out: {out}");
	assert_eq!((out["x"].as_f64(), out["y"].as_f64()), (Some(57.0), Some(12.0)), "at the spawn of the bear with the best chance: {out}");
	assert_eq!(out["text"], "Collect Ironfur Liver", "{out}");

	// Two normal mobs: both are named.
	let mut two = c.clone();
	two["items"]["90640"]["sources"] = json!([drop(90633, 100.0), drop(90634, 27.11), drop(90635, 20.0)]);
	let out = run(&pack_of(&two, &i), &script, Opts { cls: "MAGE", ..Default::default() }).remove(0);
	assert_eq!(json!([out["from"], out["also"], out["rank"]]), json!(["Ironfur Bear", "Grizzled Ironfur Bear", false]), "{out}");
	assert_eq!((out["x"].as_f64(), out["y"].as_f64()), (Some(55.0), Some(10.0)), "at the Ironfur Bear's spawn: {out}");

	// The normal mobs drop it under 5% of the time: the rare is still where it is had.
	let mut scarce = c.clone();
	scarce["items"]["90640"]["sources"] = json!([drop(90633, 100.0), drop(90636, 3.0), drop(90634, 2.0), drop(90635, 1.0)]);
	let out = run(&pack_of(&scarce, &i), &script, Opts { cls: "MAGE", ..Default::default() }).remove(0);
	assert_eq!(json!([out["from"], out["rank"]]), json!(["Old Grizzlegut", 4]), "{out}");
	assert_eq!((out["x"].as_f64(), out["y"].as_f64()), (Some(41.0), Some(41.0)), "{out}");
}

// #2241 (Bennistrov, Night Elf Druid 46, Uldaman's pick-up guide): its step "Pozzik" said to accept Indurium Ore
// (1192), which Forever hands in at one talk and never puts in the log (quests.json `direct`, a repeatable): Pozzik
// takes the four ores and pays at once, so there is nothing to pick up. Such a page quest carries `direct` from the
// Codex build; the pick-up guide leaves it out, and the hand-in guide hands it in at its giver once the bags hold
// every item it asks. Here 90701 is one on Shadowfang Keep's page, its giver Pozzik in the Undercity.
#[test]
fn a_page_quest_handed_in_at_one_talk_is_no_pick_up_and_the_hand_in_guide_hands_it_in_with_its_items_2241() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["90710"] = json!({
		"id": 90710, "name": "Pozzik", "level": 30, "levelMax": null, "faction": "AH", "rare": false, "elite": false, "boss": false,
		"instance": null, "roles": [], "spawns": [{ "map": 1458, "x": 60, "y": 40, "f": "e" }],
	});
	c["items"]["90720"] = json!({ "id": 90720, "name": "Indurium Ore", "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [] });
	c["quests"]["90701"] = json!({
		"id": 90701, "title": "Indurium Ore", "level": 25, "minLevel": 20, "faction": null, "races": null, "classes": null,
		"start": { "npc": [90710], "object": [], "item": [] }, "end": { "npc": [90710], "object": [] },
		"objectives": [{ "type": "item", "id": 90720, "count": 4, "text": "Indurium Ore" }],
		"pre": [], "zone": 1458, "rewards": [], "choices": [], "preAny": [],
	});
	i["forever"]["quests"]["90701"] = json!({ "area": 209, "direct": true });
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local take = {}
for _, t in ipairs(plan.take) do take[#take + 1] = t.quest.id end
local page = D.Quest("{KEY}", 90701)
local function goal(def)
	for _, s in ipairs(def and def.steps or {}) do
		for _, g in ipairs(s.goals) do
			if g.quest == 90701 then return { t = g.t, direct = g.direct or false, npc = g.npc or false } end
		end
	end
	return false
end
local without = goal((D.HandinGuide("{KEY}")))
stub.world.addItem(90720, 4)
local with = goal((D.HandinGuide("{KEY}")))
emit({ take = take, direct = page and page.direct or false, without = without, with = with })"#);
	let out = run(&pack_of(&c, &i), &script, Opts::default()).remove(0);
	assert_eq!(out["direct"], true, "the page carries the flag: {out}");
	let take = out["take"].as_array().cloned().unwrap_or_default();
	assert!(!take.is_empty() && !take.contains(&json!(90701)), "the pick-up guide takes the page's other quests, not this one: {out}");
	assert_eq!(out["without"], false, "no ores in the bags: nothing to hand in");
	assert_eq!(out["with"], json!({ "t": "turnin", "direct": true, "npc": 90710 }), "with the ores: handed in at Pozzik, a direct turn-in");
}

// #3914 (Olivia, Blackrock Depths' hand-in guide): Master Smith Burninate takes Gaining Acceptance's Dark Iron
// Residue only from one Friendly with the Thorium Brotherhood, and the hand-in guide sent her to him on the
// residue alone. A direct page quest whose record names a standing is handed in only once it is held.
#[test]
fn a_page_quest_handed_in_at_one_talk_waits_for_the_standing_it_names_3914() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["90710"] = json!({
		"id": 90710, "name": "Pozzik", "level": 30, "levelMax": null, "faction": "AH", "rare": false, "elite": false, "boss": false,
		"instance": null, "roles": [], "spawns": [{ "map": 1458, "x": 60, "y": 40, "f": "e" }],
	});
	c["items"]["90720"] = json!({ "id": 90720, "name": "Indurium Ore", "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [] });
	c["quests"]["90701"] = json!({
		"id": 90701, "title": "Indurium Ore", "level": 25, "minLevel": 20, "faction": null, "races": null, "classes": null,
		"start": { "npc": [90710], "object": [], "item": [] }, "end": { "npc": [90710], "object": [] },
		"objectives": [{ "type": "item", "id": 90720, "count": 4, "text": "Indurium Ore" }],
		"pre": [], "zone": 1458, "rewards": [], "choices": [], "preAny": [], "repFaction": 59, "repStanding": 5,
	});
	i["forever"]["quests"]["90701"] = json!({ "area": 209, "direct": true });
	let script = k(r#"
stub.world.addItem(90720, 4)
local def = D.HandinGuide("{KEY}")
local found = false
for _, s in ipairs(def and def.steps or {}) do
	for _, g in ipairs(s.goals) do
		if g.quest == 90701 then found = true end
	end
end
emit(found)"#);
	let pack = pack_of(&c, &i);
	let neutral = run(&pack, &format!("stub.world.setRep(59, \"Thorium Brotherhood\", 4, 0, 0, 3000)\n{script}"), Opts::default()).remove(0);
	assert_eq!(neutral, json!(false), "Neutral: not handed in");
	let friendly = run(&pack, &format!("stub.world.setRep(59, \"Thorium Brotherhood\", 5, 3000, 3000, 9000)\n{script}"), Opts::default()).remove(0);
	assert_eq!(friendly, json!(true), "Friendly: handed in");
}

// #1593 (Fitz, out of Ragefire Chasm in the Cleft of Shadow, 20 yd from Neeru Fireblade): the hand-in guide led
// to Rahauro in Thunder Bluff first, 5,063 yd, and came back for Neeru later. A stop at hand (AT_HAND, 15 s of
// travel from the player) now comes first, whatever the cheapest path from there. Here the cheapest open path
// from the Cleft goes to Thunder Bluff first (the flight from Neeru's corner of the Cleft is longer, and the way
// from Thunder Bluff on to the Undercity runs back through Orgrimmar). Travel is one way, in seconds.
const AT_HAND: &str = r#"
local COST = { cleft = { neeru = 3, thrall = 40, tb = 300, uc = 260 }, neeru = { thrall = 40, tb = 345, uc = 260 },
	thrall = { neeru = 40, tb = 300, uc = 230 }, tb = { neeru = 300, thrall = 300, uc = 700 } }
local function travel(a, b)
	if a.at == b.at then return 1 end
	return COST[a.at] and COST[a.at][b.at] or 700
end
local function at(name) return { at = name } end
local function plan(near)
	COST.cleft.neeru = near
	local stops = {
		{ inP = at("tb"), outP = at("tb"), deps = {} },
		{ inP = at("neeru"), outP = at("neeru"), deps = {} },
		{ inP = at("thrall"), outP = at("thrall"), deps = {} },
		{ inP = at("uc"), outP = at("uc"), deps = {} },
	}
	local order, cost = D.PlanStops(stops, at("cleft"), nil, travel)
	local names = {}
	for i, s in ipairs(order) do names[i] = stops[s].inP.at end
	return { route = names, cost = cost }
end
emit({ beside = plan(3), away = plan(16) })"#;

#[test]
fn a_stop_at_hand_comes_first_out_of_ragefire_chasm_neeru_fireblade_beside_the_player_before_thunder_bluff_1593() {
	let pack = default_pack();
	let out = run(&pack, AT_HAND, Opts::default()).remove(0);
	// Without the rule the cheapest path is Thunder Bluff, Neeru, Thrall, the Undercity: 300 + 300 + 40 + 230 = 870,
	// against 3 + 345 + 300 + 230 = 878 with Neeru first.
	assert_eq!(out["beside"], json!({ "route": ["neeru", "tb", "thrall", "uc"], "cost": 3 + 345 + 300 + 230 }), "Neeru, 3 s away, first");
	assert_eq!(out["away"], json!({ "route": ["tb", "neeru", "thrall", "uc"], "cost": 300 + 300 + 40 + 230 }), "16 s away is not at hand: the cheapest path");
}

// Fitz, 0.3.6 (Scourge Warlock 17): the Ruins of Lordaeron's pick-up guide opened with Rear Guard Patrol (99156),
// an elite group quest out in eastern Tirisfal, with nothing saying why it was there. It is right to be there:
// Deathguard Kristof offers The Wrath of Rath'mael (92422) only once it is handed in (#849; players' recordings:
// refused while 99156 was in the log, offered right after its hand-in). Every prerequisite step now says which of
// the page's quests it is needed for, and a kill of an elite out in the world, or an item one drops, carries the
// compiled guides' group (the step's "Elite: group advised" line, as in the leveling guides). Here Orders from
// the Undercity (1010) and The Dalaran Inquiry (1011) come before Arugal Must Die (1014); in the second pack
// Orders from the Undercity also wants a heart an elite in Silverpine drops, and a claw an ordinary wolf drops.
// Fitz, 0.3.7-rc1 (the same guide, A Recipe For Death before The New Plague): the line sat in the step's folded
// tip, so nothing in sight said why. It is now the accept's own line, under the goal, and the first goal says how
// many of the steps are prerequisites and about how long they take.
#[test]
fn a_prerequisite_step_says_which_dungeon_quest_it_is_needed_for_and_an_elite_s_drop_says_group_advised() {
	let script = k(r#"
local def = D.PickupGuide("{KEY}")
local notes, accepts, groups = {}, {}, {}
for i, s in ipairs(def.steps) do
	notes[i] = s.note or false
	accepts[i] = false
	for _, g in ipairs(s.goals) do
		if g.t == "collect" or g.t == "kill" then groups[tostring(g.item or g.npc)] = g.group or false end
		if g.t == "accept" and accepts[i] == false then accepts[i] = g.note or false end
	end
end
D.PickUp("{KEY}")
local E = Polestar.Engine
-- The view of the first step with a collect (the objectives' step).
local vi = 1
for i, s in ipairs(E.GetGuide().steps) do
	local hit = false
	for _, g in ipairs(s.goals) do hit = hit or g.t == "collect" end
	if hit then vi = i break end
end
local v = E.GetStepView(vi)
local party = false
for _, g in ipairs(v.goals) do if g.t == "collect" and g.party then party = g.party end end
emit({ steps = describe(def), notes = notes, accepts = accepts, groups = groups,
	view = { note = v.note or false, party = party, first = v.goals[1].note or false, second = E.GetStepView(4).goals[1].note or false } })"#);
	let plain = run(&default_pack(), &script, Opts::default()).remove(0);
	assert_eq!(plain["steps"], json!(from_undercity()));
	assert_eq!(
		plain["notes"],
		json!([false, false, false, false, "In your log already: “The Book of Ur”"]),
		"the steps' own notes (their folded tips) keep only what they had; the entrance its own (#1591)"
	);
	// One short why, no counts: "Prerequisite quests: 7 of 10 steps" was read as "you are at step 7" (#2709), and a
	// count inline in a line is never shown.
	let head = |v: &Value| {
		let s = v.as_str().unwrap_or_default().to_string();
		let rest = s.strip_prefix("Prerequisite quests first, about ").unwrap_or_else(|| panic!("what the way starts with: {s}"));
		let (time, tail) = rest.split_once(". ").unwrap_or_else(|| panic!("then the time: {s}"));
		assert!(time.ends_with(" min") && time.split(' ').next().unwrap().parse::<u32>().is_ok_and(|m| m >= 5 && m % 5 == 0), "about whole 5 minutes: {s}");
		tail.to_string()
	};
	assert_eq!(head(&plain["accepts"][0]), "Needed for “Arugal Must Die”.", "the guide's first goal: the count and time, then why");
	assert_eq!(
		json!([plain["accepts"][1], plain["accepts"][2], plain["accepts"][3], plain["accepts"][4]]),
		json!([false, false, "Needed for “Arugal Must Die”.", false]),
		"the second quest before Dalar's says why too (Renferrel's hand-in step has no accept); not the givers' accepts"
	);
	assert_eq!(head(&plain["view"]["first"]), "Needed for “Arugal Must Die”.", "the guide window shows it under the goal");
	assert_eq!(plain["view"]["second"], "Needed for “Arugal Must Die”.");
	assert_eq!(plain["view"]["note"], false, "not in the folded tip");

	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mob = |id: i32, name: &str, level: i32, elite: bool| {
		json!({
			"id": id, "name": name, "level": level, "levelMax": null, "faction": null, "rare": false, "elite": elite, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": 50, "y": 50, "f": "e" }],
		})
	};
	c["npcs"]["90601"] = mob(90601, "Riptear", 13, true);
	c["npcs"]["90603"] = mob(90603, "Worg", 20, false);
	let item =
		|id: i32, name: &str, npc: i32| json!({ "id": id, "name": name, "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [{ "type": "drop", "npc": npc, "chance": 100.0 }] });
	c["items"]["90600"] = item(90600, "Riptear's Heart", 90601);
	c["items"]["90602"] = item(90602, "Worg Claw", 90603);
	c["quests"]["1010"]["objectives"] = json!([{ "type": "item", "id": 90600, "count": 1, "text": "Riptear's Heart" }, { "type": "item", "id": 90602, "count": 1, "text": "Worg Claw" }]);
	let elite = run(&pack_of(&c, &inputs), &script, Opts::default()).remove(0);
	assert!(
		elite["steps"].as_array().unwrap().iter().any(|s| s["title"] == "Orders from the Undercity" && s["goals"].as_str().unwrap().starts_with("collect:1010 collect:1010")),
		"the heart and the claw in one step titled with the quest: {}",
		elite["steps"]
	);
	assert_eq!(elite["groups"]["90600"], json!({ "kind": "elite", "rank": 1, "lvl": 13 }), "the elite's drop");
	assert_eq!(elite["groups"]["90602"], false, "an ordinary wolf's claw needs no group");
	assert_eq!(elite["view"]["party"], json!({ "kind": "elite", "rank": 1, "lvl": 13 }), "the engine's view carries it: \"Elite: group advised\"");
	assert_eq!(head(&elite["accepts"][0]), "Needed for “Arugal Must Die”.");
}

// The prerequisites' time on the pick-up guide's first goal is rough: whole 5 minutes, at least 5, hours past 60,
// a whole hour alone.
#[test]
fn the_prerequisites_time_reads_in_whole_five_minutes_at_least_five() {
	let out = run(&default_pack(), "emit({ D.PrereqTime(0), D.PrereqTime(400), D.PrereqTime(1000), D.PrereqTime(4200), D.PrereqTime(nil), D.PrereqTime(3550) })", Opts::default()).remove(0);
	assert_eq!(out, json!(["5 min", "5 min", "15 min", "1 h 10 min", "5 min", "1 h"]));
}

// An objective's rough time: a kill per count; an item the kills its best drop chance takes; anything else a use.
#[test]
fn an_objective_s_time_counts_kills_by_the_best_drop_chance() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let item = |id: i32, sources: Value| json!({ "id": id, "name": "Moss", "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": sources });
	c["items"]["90630"] = item(90630, json!([{ "type": "drop", "npc": 1, "chance": 50.0 }, { "type": "drop", "npc": 2, "chance": 60.0 }]));
	c["items"]["90631"] = item(90631, json!([{ "type": "drop", "npc": 3, "chance": 0.5 }]));
	let script = r#"emit({
		D.ObjectiveSeconds({ type = "kill", id = 1, count = 8 }),
		D.ObjectiveSeconds({ type = "item", id = 90630, count = 6 }),
		D.ObjectiveSeconds({ type = "item", id = 90631, count = 1 }),
		D.ObjectiveSeconds({ type = "item", id = 90699, count = 2 }),
		D.ObjectiveSeconds({ type = "object", id = 5, count = 1 }),
	})"#;
	let out = run(&pack_of(&c, &inputs), script, Opts::default()).remove(0);
	// 8 kills; 6 at 60% (the better source): 10 kills; 0.5% counts as 2%: 50 kills; an item no NPC drops and an object: uses.
	assert_eq!(out, json!([320, 400, 2000, 60, 30]));
	// A step's time: travel through its places (none here), STEP_SECONDS for its own talks and turn-in, then the objectives.
	let step = r#"emit({ D.PrereqSeconds({ goals = { { t = "accept" }, { t = "turnin" } } }, { objectives = { { type = "kill", id = 1, count = 8 } } }, nil),
		D.PrereqSeconds({ goals = {} }, nil, nil) })"#;
	assert_eq!(run(&pack_of(&c, &inputs), step, Opts::default()).remove(0), json!([75 + 320, 75]));
}

// Fitz, 0.3.8 (after the pick-up guide's "Needed for" lines): a dungeon's quests, and the nearest three
// prerequisites before each, carry the Dungeons window's glyph after their name on the guide window's goal rows and
// While you're here rows, and the goal's tooltip says why. The Codex build decides which (Dungeons1.lua's marks,
// forge-data codex/journal.rs `marks_of`); the addon reads them. Here a chain of five quests leads to The Dungeon
// Quest (90706, in Shadowfang Keep): the three nearest (90703-90705) are marked, the first two are not.
#[test]
fn a_dungeon_quest_and_its_nearest_three_prerequisites_carry_the_dungeon_mark_on_goal_rows_while_here_and_tooltips() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["90710"] = json!({
		"id": 90710, "name": "Chain Giver", "level": 11, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
		"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": 40, "y": 40, "f": "e" }],
	});
	let quest = |id: i32, title: &str, pre: &[i32]| {
		json!({
			"id": id, "title": title, "level": 14, "minLevel": 10, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [90710], "object": [], "item": [] }, "end": { "npc": [90710], "object": [] },
			"objectives": [], "pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	for (id, pre) in [(90701, vec![]), (90702, vec![90701]), (90703, vec![90702]), (90704, vec![90703]), (90705, vec![90704])] {
		c["quests"][id.to_string()] = quest(id, &format!("Errand {}", id - 90700), &pre);
	}
	c["quests"]["90706"] = quest(90706, "The Dungeon Quest", &[90705]);
	i["forever"]["quests"]["90706"] = json!({ "area": 209 });
	let script = r#"
local D, UI = Polestar.Dungeons, Polestar.UI
D.Load()
local marks = {}
for id = 90701, 90706 do
	local m = D.QuestMark(id)
	marks[#marks + 1] = m and (m.key .. " / " .. (m.quest or "-")) or false
end
local goal = { t = "accept", quest = 90705, subject = "Errand 5", subjectKind = "quest", text = "Accept “Errand 5”", status = "active" }
local here = { here = "turnin", t = "turnin", quest = 90706, hereText = "Hand in “The Dungeon Quest” to Chain Giver", hereTitle = "“The Dungeon Quest”" }
emit({ marks = marks, row = UI.GoalLine(goal, nil, true), plain = UI.GoalLine(goal), here = UI.HereText(here),
	tip = D.MarkTooltip(90705), own = D.MarkTooltip(90706), none = D.MarkTooltip(90701) or false, after = D.MarkAfter(90701) })"#;
	let out = run(&pack_of(&c, &i), script, Opts { whole: true, ..Default::default() }).remove(0);
	let dungeon = "shadowfang-keep / 90706";
	assert_eq!(out["marks"], json!([false, false, dungeon, dungeon, dungeon, "shadowfang-keep / -"]), "the nearest three before the dungeon quest");
	let glyph = "|TInterface\\AddOns\\Polestar\\Media\\UI\\icon-dungeon:0:0:0:0:32:32:0:32:0:32:";
	let row = out["row"].as_str().unwrap();
	assert!(row.contains("Errand 5") && row.contains(glyph), "the goal row carries it after the name: {row}");
	assert!(!out["plain"].as_str().unwrap().contains("icon-dungeon"), "only where asked for (not the Then: lines or the step list)");
	let here = out["here"].as_str().unwrap();
	assert!(here.starts_with("Hand in “The Dungeon Quest” |T") && here.ends_with("|t to Chain Giver"), "the While you're here row: {here}");
	let tip = out["tip"].as_str().unwrap();
	assert!(tip.starts_with(glyph) && tip.ends_with("|t Needed for “The Dungeon Quest” in Shadowfang Keep"), "{tip}");
	assert!(out["own"].as_str().unwrap().ends_with("|t Part of the Shadowfang Keep quests"), "{}", out["own"]);
	assert_eq!(json!([out["none"], out["after"]]), json!([false, ""]));
}

// A breadcrumb before a dungeon quest (Forever's `breadcrumbs`) is no prerequisite: it only leads there, and the
// pick-up guide says "Leads to". Its mark says the same. Here The Dungeon Quest (90706) wants Errand 5 (90705), and
// Rumours (90707) is its breadcrumb.
#[test]
fn a_breadcrumb_s_dungeon_mark_says_it_leads_to_the_dungeon_quest() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["90710"] = json!({
		"id": 90710, "name": "Chain Giver", "level": 11, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
		"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": 40, "y": 40, "f": "e" }],
	});
	let quest = |id: i32, title: &str, pre: &[i32]| {
		json!({
			"id": id, "title": title, "level": 14, "minLevel": 10, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [90710], "object": [], "item": [] }, "end": { "npc": [90710], "object": [] },
			"objectives": [], "pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	c["quests"]["90705"] = quest(90705, "Errand 5", &[]);
	c["quests"]["90706"] = quest(90706, "The Dungeon Quest", &[90705]);
	c["quests"]["90707"] = quest(90707, "Rumours", &[]);
	i["forever"]["quests"]["90706"] = json!({ "area": 209, "breadcrumbs": [90707] });
	let script = r#"
local D = Polestar.Dungeons
D.Load()
local m = D.QuestMark(90707)
emit({ crumb = m and m.breadcrumb or false, needed = D.MarkTooltip(90705), leads = D.MarkTooltip(90707) })"#;
	let out = run(&pack_of(&c, &i), script, Opts { whole: true, ..Default::default() }).remove(0);
	assert_eq!(out["crumb"], true, "the build flags it");
	assert!(out["needed"].as_str().unwrap().ends_with("|t Needed for “The Dungeon Quest” in Shadowfang Keep"), "{}", out["needed"]);
	assert!(out["leads"].as_str().unwrap().ends_with("|t Leads to “The Dungeon Quest”."), "the breadcrumb: {}", out["leads"]);
}

// #1748 (fekz, Tauren Druid 34): Excavation Site: Wetlands' hand-in guide took Earthen Echo from Bashana
// Runetotem in Thunder Bluff, a delivery to Muln Earthfury in Mulgore, then said it was complete after Borstan:
// nothing handed Earthen Echo in, and a quest of the page that became ready after the guide was built was never
// added. A delivery taken on the route is now handed in at its ender when that is on the giver's continent, and
// the hand-in guide in the active tab is rebuilt in its tab when a page quest becomes ready that none of its
// turn-ins hands in. Here Return to Dalar (1016, no objectives) is the delivery; The Book of Ur (1013) is
// finished after the guide is open.
#[test]
fn a_delivery_taken_on_the_route_is_handed_in_and_a_quest_finished_later_joins_the_open_hand_in_guide_1748() {
	let pack = default_pack();
	let out = run(
		&pack,
		&k(r#"
local function guideSteps() return describe(Polestar.Engine.GetGuide()) end
local id = D.HandIn("{KEY}")
local before = guideSteps()
stub.world.finish(1013)
stub.advance(1)
local after = guideSteps()
local same = Polestar.Engine.GetGuide().id
-- Return to Dalar handed in to Doan Karhan, in the Barrens: across the sea from Dalar, taken only.
local dalar = Polestar.Codex.Quest(1016)
dalar["end"].npc = { 6247 }
emit({ id = id, before = before, after = after, same = same, tabs = tabIds(), far = describe(D.HandinGuide("{KEY}")),
	stale = D.HandinStale("{KEY}", Polestar.Engine.GetGuide()) })"#),
		after_run(),
	)
	.remove(0);
	assert_eq!(out["id"], "lookup/handin/shadowfang-keep");
	assert_eq!(out["before"], json!([{ "title": "Dalar Dawnweaver", "goals": "turnin:1014 accept:1016 turnin:1016 note" }]), "the delivery is handed in where it is taken");
	let mut after: Vec<&str> = out["after"].as_array().unwrap().iter().map(|s| text(&s["goals"])).collect();
	after.sort();
	assert_eq!(after, vec!["turnin:1013", "turnin:1014 accept:1016 turnin:1016"], "The Book of Ur, finished later, joins the open guide");
	assert_eq!(out["same"], "lookup/handin/shadowfang-keep");
	assert_eq!(out["tabs"], json!(["lookup/handin/shadowfang-keep"]), "rebuilt in its own tab");
	let far: Vec<&str> = out["far"].as_array().unwrap().iter().map(|s| text(&s["goals"])).collect();
	assert!(far.iter().any(|g| g.contains("accept:1016")) && !far.iter().any(|g| g.contains("turnin:1016")), "no trip across the sea: {far:?}");
	assert_eq!(out["stale"], false, "up to date: nothing to rebuild");
}

// #2841 (The Drowned City): Kin'weelay in Grom'gol gives A Tale Spun Around the Fire (a delivery) for Master Gadrin
// in Sen'jin Village, across the sea; the hand-in guide took it and stopped, though it already goes to Kalimdor for
// Mazu'kon's Ancient Gurubashi Idol in Mulgore. A delivery's ender across the sea is kept when a quest of the plan
// is turned in on that continent anyway, and still left out when none is (#1748). Here Return to Dalar is handed in
// to Doan Karhan in the Barrens, and The Orb of Soran'ruk (1740, ready) is turned in to him too.
#[test]
fn a_delivery_across_the_sea_is_handed_in_when_the_hand_in_guide_goes_to_that_continent_anyway_2841() {
	let pack = default_pack();
	let script = k(r#"
local dalar = Polestar.Codex.Quest(1016)
dalar["end"].npc = { 6247 }
emit({ steps = describe(D.HandinGuide("{KEY}")) })"#);
	let goals = |out: &Value| -> Vec<String> { out["steps"].as_array().unwrap().iter().map(|s| text(&s["goals"]).to_string()).collect() };
	let alone = goals(&run(&pack, &script, after_run()).remove(0));
	assert!(alone.iter().any(|g| g.contains("accept:1016")) && !alone.iter().any(|g| g.contains("turnin:1016")), "nothing else in the Barrens: taken only, {alone:?}");
	let barrens = goals(&run(&pack, &script, Opts { done: vec![1098, 1011], log: vec![1013], ready: vec![1014, 1740], ..Default::default() }).remove(0));
	let at = |what: &str| barrens.iter().position(|g| g.contains(what)).unwrap_or_else(|| panic!("{what} in {barrens:?}"));
	assert!(at("turnin:1740") < barrens.len(), "The Orb of Soran'ruk goes to the Barrens: {barrens:?}");
	assert!(at("accept:1016") < at("turnin:1016"), "Return to Dalar is taken, then handed in on that trip: {barrens:?}");
}

// #1817 (Onrevax, Excavation Site: Wetlands): the Titan Relic from the end of the dungeon starts Lost Relic Carry
// (95810), turned in to Prospector Whelgar, who then gives Prehistoric Prism (98824) for High Explorer Magellas in
// Ironforge. The hand-in guide took Prehistoric Prism at Whelgar and ended there: only a follow-up with no
// objectives was handed in on the route (#1748), and Prehistoric Prism asks for the Titan Relic. A follow-up is now
// handed in on the route when nothing is left to do once it is taken (no objectives, or only items the bags hold)
// and its ender is known: Magellas after Whelgar, whose step hands in Lost Relic Carry before it takes Prehistoric
// Prism (players' recordings: he does not offer it while Lost Relic Carry is in the log). Without the relic in the
// bags, or with an ender the Codex does not place, the follow-up is only taken.
#[test]
fn a_follow_up_asking_only_for_an_item_in_the_bags_is_handed_in_at_its_ender_after_the_stop_that_gives_it_1817_prehistoric_prism() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["frames"]["1437"] = json!({ "c": 0, "left": -389.583, "right": -4525, "top": -2147.917, "bottom": -4904.167 });
	c["zones"]["1437"] = json!({ "id": 1437, "name": "Wetlands" });
	c["frames"]["1455"] = json!({ "c": 0, "left": -713.591, "right": -1504.216, "top": -4569.241, "bottom": -5096.846 });
	c["zones"]["1455"] = json!({ "id": 1455, "name": "Ironforge" });
	let npc = |id: i32, name: &str, map: i32, x: f64, y: f64| {
		json!({ "id": id, "name": name, "level": 30, "levelMax": null, "faction": "A", "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": map, "x": x, "y": y, "f": "e" }] })
	};
	c["npcs"]["1077"] = npc(1077, "Prospector Whelgar", 1437, 38.8, 52.4);
	c["npcs"]["5387"] = npc(5387, "High Explorer Magellas", 1455, 69.9, 18.6);
	c["items"]["270865"] = json!({ "id": 270865, "name": "Titan Relic", "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [] });
	let quest = |id: i32, title: &str, start: Value, ender: i32, pre_any: &[i32]| {
		json!({
			"id": id, "title": title, "level": 31, "minLevel": 24, "faction": "A", "races": null, "classes": null,
			"start": start, "end": { "npc": [ender], "object": [] },
			"objectives": [{ "type": "item", "id": 270865, "count": 1, "text": "Titan Relic" }],
			"pre": [], "zone": 1437, "rewards": [], "choices": [], "preAny": pre_any,
		})
	};
	c["quests"]["95810"] = quest(95810, "Lost Relic Carry", json!({ "npc": [], "object": [], "item": [270865] }), 1077, &[]);
	c["quests"]["98824"] = quest(98824, "Prehistoric Prism", json!({ "npc": [1077], "object": [], "item": [] }), 5387, &[95810]);
	i["forever"]["quests"]["95810"] = json!({ "area": 209 });
	i["forever"]["quests"]["98824"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let out = run(
		&own,
		&k(r#"
-- The era frame the guides pack gives Wetlands in game (Ironforge's comes with the addon).
Polestar.RegisterMapFrames({ era = { [1437] = { c = 0, left = -389.583, right = -4525, top = -2147.917, bottom = -4904.167 } } })
local function at(def)
	for _, s in ipairs(def.steps) do
		for _, g in ipairs(s.goals) do
			if g.t == "turnin" and g.quest == 98824 then return { npc = g.npc, name = g.npcName, map = g.map, x = g.x, y = g.y } end
		end
	end
	return false
end
stub.world.addItem(270865, 1)
local def = D.HandinGuide("{KEY}")
local carried, magellas = describe(def), at(def)
stub.world.removeItem(270865)
local without = describe(D.HandinGuide("{KEY}"))
stub.world.addItem(270865, 1)
-- Held, so the Codex keeps this record while its ender is changed to an NPC it does not know.
local prism = Polestar.Codex.Quest(98824)
prism["end"].npc = { 99999 }
emit({ carried = carried, magellas = magellas, without = without, unknown = describe(D.HandinGuide("{KEY}")) })"#),
		Opts { level: 28, race: "Dwarf", faction: "Alliance", cls: "PALADIN", at: None, done: vec![], log: vec![], ready: vec![95810], ..Default::default() },
	)
	.remove(0);
	assert_eq!(
		out["carried"],
		json!([
			{ "title": "Prospector Whelgar", "goals": "turnin:95810 accept:98824" },
			{ "title": "High Explorer Magellas", "goals": "turnin:98824" },
		]),
		"Lost Relic Carry handed in before Prehistoric Prism is taken, then Magellas"
	);
	assert_eq!(out["magellas"], json!({ "npc": 5387, "name": "High Explorer Magellas", "map": 1455, "x": 69.9, "y": 18.6 }), "the arrow on Magellas in Ironforge");
	let only_taken = json!([{ "title": "Prospector Whelgar", "goals": "turnin:95810 accept:98824" }]);
	assert_eq!(out["without"], only_taken, "no relic in the bags: Prehistoric Prism still asks for it, so it is only taken");
	assert_eq!(out["unknown"], only_taken, "an ender with no known place: no stop for it");
}

// #2173 (TrustmeXD, Scourge Paladin 20): the Ruins of Lordaeron's hand-in guide handed Unending Torment (97290) in to
// Master Apothecary Faranell, took its next part (97291) and ended: the next part asks for three items to be had in
// the Undercity (Toxic Skullcap from Tawny Grisette, Essence of Agony from a poison supplier, Blisterweed picked by
// the Apothecarium), and nothing led there. A follow-up that is one of the dungeon's own page quests, done outside,
// whose objectives are all items to be had out in the world, now gets its errand: a step of its own after the stop
// that gives it, a collect goal per item where it lies, drops outside any instance or is sold by the nearest vendor
// of the character's side, then its turn-in. A quest in the log whose objectives are such items (the same part,
// taken earlier or carried over a /reload) gets the errand and the turn-in too. One with an item nobody places stays
// taken only, as before.
#[test]
fn a_page_follow_up_whose_items_are_had_in_town_is_led_there_then_handed_in_2173_unending_torment() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, x: f64, y: f64| {
		json!({ "id": id, "name": name, "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": 1458, "x": x, "y": y, "f": "e" }] })
	};
	c["npcs"]["92055"] = npc(92055, "Master Apothecary Faranell", 48.8, 69.3);
	c["npcs"]["94554"] = npc(94554, "Tawny Grisette", 65.2, 49.8);
	c["objects"]["973933"] = json!({ "id": 973933, "name": "Blisterweed", "treasure": false, "spawns": [{ "map": 1458, "x": 54.0, "y": 49.3, "f": "e" }] });
	c["items"]["981246"] = json!({ "id": 981246, "name": "Toxic Skullcap", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [{ "type": "vendor", "npc": 94554 }] });
	c["items"]["981300"] = json!({ "id": 981300, "name": "Blisterweed", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [{ "type": "object", "object": 973933 }] });
	let quest = |id: i32, pre: &[i32], objectives: Value| {
		json!({
			"id": id, "title": "Unending Torment", "level": 21, "minLevel": 16, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [92055], "object": [], "item": [] }, "end": { "npc": [92055], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1458, "rewards": [], "choices": [], "preAny": pre,
		})
	};
	c["quests"]["997290"] = quest(997290, &[], json!([]));
	c["quests"]["997291"] = quest(
		997291,
		&[997290],
		json!([
			{ "type": "item", "id": 981246, "count": 1, "text": "Toxic Skullcap" },
			{ "type": "item", "id": 981300, "count": 1, "text": "Blisterweed" },
		]),
	);
	i["forever"]["quests"]["997290"] = json!({ "area": 209 });
	i["forever"]["quests"]["997291"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let script = k(r#"
local function goals(def)
	local out = {}
	for _, s in ipairs(def and def.steps or {}) do
		for _, g in ipairs(s.goals) do
			if g.t == "collect" then out[#out + 1] = { item = g.item, from = g.from, kind = g.fromKind, faction = g.fromFaction, map = g.map, x = g.x, y = g.y } end
		end
	end
	return out
end
local def = D.HandinGuide("{KEY}")
local errand, items = describe(def), goals(def)
-- Held, so the Codex keeps this record while nobody sells its skullcap any more.
local skullcap = Polestar.Codex.Item(981246)
skullcap.sources = {}
emit({ errand = errand, items = items, unplaced = describe(D.HandinGuide("{KEY}")) })"#);
	let after =
		run(&own, &script, Opts { level: 20, race: "Scourge", faction: "Horde", cls: "PALADIN", at: Some(UNDERCITY), done: vec![], log: vec![], ready: vec![997290], ..Default::default() }).remove(0);
	assert_eq!(
		after["errand"],
		json!([
			{ "title": "Master Apothecary Faranell", "goals": "turnin:997290 accept:997291" },
			{ "title": "Unending Torment", "goals": "collect:997291 collect:997291" },
			{ "title": "Master Apothecary Faranell", "goals": "turnin:997291" },
		]),
		"the next part's errand in town, then its hand-in"
	);
	assert_eq!(
		after["items"],
		json!([
			{ "item": 981246, "from": "Tawny Grisette", "kind": "npc", "faction": "H", "map": 1458, "x": 65.2, "y": 49.8 },
			{ "item": 981300, "from": "Blisterweed", "kind": "object", "map": 1458, "x": 54, "y": 49.3 },
		]),
		"the skullcap from its vendor, the weed where it grows"
	);
	assert_eq!(after["unplaced"], json!([{ "title": "Master Apothecary Faranell", "goals": "turnin:997290 accept:997291" }]), "an item nobody places: only taken");
	// The same part in the log (taken earlier, or the guide rebuilt after a /reload): its errand and its hand-in.
	let in_log = run(
		&own,
		&k(r#"emit(describe(D.HandinGuide("{KEY}")))"#),
		Opts { level: 20, race: "Scourge", faction: "Horde", cls: "PALADIN", at: Some(UNDERCITY), done: vec![997290], log: vec![997291], ready: vec![], ..Default::default() },
	)
	.remove(0);
	assert_eq!(
		in_log,
		json!([
			{ "title": "Unending Torment", "goals": "collect:997291 collect:997291" },
			{ "title": "Master Apothecary Faranell", "goals": "turnin:997291" },
		]),
		"a part in the log: its errand, then its hand-in"
	);
}

// #3744 (Uhohhotdog, Scourge Paladin 24, 0.4.2.2): the same errand's "Collect Toxic Skullcap from Tawny Grisette"
// showed one point, but she walks a circuit round the Trade Quarter's inner ring (24 places in the data, 62,38 to
// 70,50), and the reporter met her at 66,50. A seller or a source with several places now gets them all as the
// collect's spots, as Lookup's own guides show a walking NPC (Lookup.SpawnSpots); a source with one place keeps it.
#[test]
fn a_hand_in_errand_from_a_walking_seller_shows_her_circuit_3744_tawny_grisette() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["92055"] = json!({ "id": 92055, "name": "Master Apothecary Faranell", "level": 30, "levelMax": null, "faction": "H", "rare": false,
		"elite": false, "boss": false, "instance": null, "roles": [], "spawns": [{ "map": 1458, "x": 48.8, "y": 69.3, "f": "e" }] });
	let ring: Vec<Value> = [(62.0, 38.0), (66.0, 41.0), (70.0, 45.0), (68.0, 50.0), (63.0, 49.0)].iter().map(|(x, y)| json!({ "map": 1458, "x": x, "y": y, "f": "e" })).collect();
	c["npcs"]["94554"] = json!({ "id": 94554, "name": "Tawny Grisette", "level": 30, "levelMax": null, "faction": "H", "rare": false,
		"elite": false, "boss": false, "instance": null, "roles": [], "spawns": ring });
	c["objects"]["973933"] = json!({ "id": 973933, "name": "Blisterweed", "treasure": false, "spawns": [{ "map": 1458, "x": 54.0, "y": 49.3, "f": "e" }] });
	c["items"]["981246"] = json!({ "id": 981246, "name": "Toxic Skullcap", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [{ "type": "vendor", "npc": 94554 }] });
	c["items"]["981300"] = json!({ "id": 981300, "name": "Blisterweed", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [{ "type": "object", "object": 973933 }] });
	let quest = |id: i32, pre: &[i32], objectives: Value| {
		json!({
			"id": id, "title": "Unending Torment", "level": 21, "minLevel": 16, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [92055], "object": [], "item": [] }, "end": { "npc": [92055], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1458, "rewards": [], "choices": [], "preAny": pre,
		})
	};
	c["quests"]["997290"] = quest(997290, &[], json!([]));
	c["quests"]["997291"] = quest(
		997291,
		&[997290],
		json!([
			{ "type": "item", "id": 981246, "count": 1, "text": "Toxic Skullcap" },
			{ "type": "item", "id": 981300, "count": 1, "text": "Blisterweed" },
		]),
	);
	i["forever"]["quests"]["997290"] = json!({ "area": 209 });
	i["forever"]["quests"]["997291"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let script = k(r#"
local out = {}
for _, s in ipairs(D.HandinGuide("{KEY}").steps or {}) do
	for _, g in ipairs(s.goals) do
		if g.t == "collect" then out[#out + 1] = { item = g.item, spots = #(g.spots or {}) } end
	end
end
emit(out)"#);
	let out =
		run(&own, &script, Opts { level: 20, race: "Scourge", faction: "Horde", cls: "PALADIN", at: Some(UNDERCITY), done: vec![997290], log: vec![997291], ready: vec![], ..Default::default() })
			.remove(0);
	assert_eq!(out, json!([{ "item": 981246, "spots": 5 }, { "item": 981300, "spots": 0 }]), "her whole circuit; the weed's one place");
}

// #2686 (Fyurie, Night Elf Warrior 54, 0.4.0.1: Sunken Temple's hand-in guide): after Haze of Evil, the guide had
// Muigin "give" Bloodpetal Sprouts as an accept, and nothing said it wants three Bloodpetal Sprouts picked in Un'Goro.
// Forever hands it in at one talk and never puts it in the log (players' recordings: 7 hand-ins, no accept). A
// follow-up the Codex marks `direct` is never taken: with its items in the bags it is handed in, `direct`; without
// them its errand (the page does not list it) comes first, then the hand-in.
#[test]
fn a_follow_up_handed_in_at_one_talk_is_never_taken_its_items_come_first_then_the_hand_in_2686_bloodpetal_sprouts() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["92055"] = json!({ "id": 92055, "name": "Master Apothecary Faranell", "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false,
		"boss": false, "instance": null, "roles": [], "spawns": [{ "map": 1458, "x": 48.8, "y": 69.3, "f": "e" }] });
	c["objects"]["973933"] = json!({ "id": 973933, "name": "Blisterweed", "treasure": false, "spawns": [{ "map": 1458, "x": 54.0, "y": 49.3, "f": "e" }] });
	c["items"]["981300"] = json!({ "id": 981300, "name": "Blisterweed", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [{ "type": "object", "object": 973933 }] });
	let quest = |id: i32, pre: &[i32], objectives: Value| {
		json!({
			"id": id, "title": "Weeds for Faranell", "level": 21, "minLevel": 16, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [92055], "object": [], "item": [] }, "end": { "npc": [92055], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1458, "rewards": [], "choices": [], "preAny": pre,
		})
	};
	c["quests"]["997290"] = quest(997290, &[], json!([]));
	c["quests"]["997292"] = quest(997292, &[997290], json!([{ "type": "item", "id": 981300, "count": 3, "text": "Blisterweed" }]));
	c["quests"]["997292"]["direct"] = json!(true);
	// Only the first is the dungeon's: its follow-up is no page quest.
	i["forever"]["quests"]["997290"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let script = k(r#"
local function follow(def)
	local out = {}
	for _, s in ipairs(def and def.steps or {}) do
		for _, g in ipairs(s.goals) do
			if g.quest == 997292 or g.item == 981300 then out[#out + 1] = g.t .. (g.quest and "" or ":bag") .. (g.direct and ":direct" or "") end
		end
	end
	return table.concat(out, " ")
end
local without = follow(D.HandinGuide("{KEY}"))
stub.world.items[981300] = 3
emit({ without = without, with = follow(D.HandinGuide("{KEY}")) })"#);
	let out =
		run(&own, &script, Opts { level: 20, race: "Scourge", faction: "Horde", cls: "PALADIN", at: Some(UNDERCITY), done: vec![], log: vec![], ready: vec![997290], ..Default::default() }).remove(0);
	assert_eq!(out["without"], "collect:bag turnin:direct", "no weeds in the bags: the weeds first (counted in the bags), then the hand-in, never an accept: {out}");
	assert_eq!(out["with"], "turnin:direct", "the weeds in the bags: handed in at one talk: {out}");
}

/// The fixture's pack after `edit` has changed its codex and journal inputs.
fn pack_edited(edit: impl FnOnce(&mut Value, &mut Value)) -> CodexPack {
	let (mut c, mut i) = fixture_parts();
	edit(&mut c, &mut i);
	pack_of(&c, &i)
}

// A page quest's prerequisites wait only on what they need (the dungeon sweep, 0.4.0): Ramstein's six,
// Stratholme, were done in the order the Codex lists them, so a Horde guide flew from the Plaguelands to the
// Undercity and back for The Champion of the Banshee Queen. Here Arugal Must Die needs Deathstalkers in
// Shadowfang (Hadrec, Silverpine) and The Dalaran Inquiry (after Bethor's Orders from the Undercity), in that
// order; from the Undercity the guide takes Bethor's errand and Keeper Bel'dugur's quest there first, then
// Silverpine: never Silverpine, the Undercity and Silverpine again.
#[test]
fn a_page_quest_s_independent_prerequisites_are_routed_by_place_not_in_list_order_the_undercity_once() {
	let pack = pack_edited(|c, _| c["quests"]["1014"]["pre"] = json!([1098, 1011]));
	let script = k(r#"
local maps = {}
for _, s in ipairs(D.PickupGuide("{KEY}").steps) do
	for _, g in ipairs(s.goals) do
		if g.map and maps[#maps] ~= g.map then maps[#maps + 1] = g.map end
	end
end
emit(maps)"#);
	let out = run(&pack, &script, Opts { cls: "WARRIOR", done: vec![], log: vec![], ..Default::default() }).remove(0);
	let maps: Vec<i64> = out.as_array().unwrap().iter().map(|m| m.as_i64().unwrap()).collect();
	assert_eq!(maps.iter().filter(|m| **m == UNDERCITY[0] as i64).count(), 1, "the Undercity in one visit: {maps:?}");
	assert_eq!(maps.last(), Some(&1421), "the keep in Silverpine last: {maps:?}");
}

// A prerequisite done inside an instance (another dungeon's boss) is no pick-up (the dungeon sweep, 0.4.0:
// Stratholme's Horde guide went through Scholomance for Kirtonos the Herald before Menethil's Gift). With The
// Dalaran Inquiry asking for a boss the Codex places only inside an instance, Arugal Must Die is not taken;
// with the same NPC spawned outside, it is.
#[test]
fn a_page_quest_whose_prerequisite_is_done_inside_an_instance_is_not_picked_up_one_outside_is() {
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local take = {}
for i, t in ipairs(plan.take) do take[i] = t.quest.id end
emit(take)"#);
	let edit = |spawns: Value, instance: Value| {
		move |c: &mut Value, _: &mut Value| {
			c["npcs"]["9001"] = json!({ "id": 9001, "name": "Kirtonos the Herald", "level": 60, "levelMax": null, "faction": null, "rare": false, "elite": true, "boss": true, "instance": instance, "roles": [], "spawns": spawns });
			c["quests"]["1011"]["objectives"] = json!([{ "type": "kill", "id": 9001, "count": 1, "text": "Kirtonos the Herald" }]);
		}
	};
	let inside = run(&pack_edited(edit(json!([]), json!("scholomance"))), &script, Opts::default()).remove(0);
	assert_eq!(inside, json!([1740]), "Arugal Must Die waits: its chain needs a boss inside Scholomance");
	let outside = run(&pack_edited(edit(json!([{ "map": 1421, "x": 50, "y": 50, "f": "e" }]), Value::Null)), &script, Opts::default()).remove(0);
	assert_eq!(outside, json!([1740, 1014]));
}

// A breadcrumb with a prerequisite of its own opens only once that one is turned in (the dungeon sweep, 0.4.0:
// Blackrock Spire's Tinkee Steamboil, from Felnok in Winterspring after Return to Tinkee is handed in at Flame
// Crest, looked free from Felnok's earlier visit, and the Horde guide flew back to Winterspring for it). Word
// to Dalar, Bethor's in the Undercity for Dalar once The Dalaran Inquiry is behind, is measured from Dalar,
// where the Inquiry ends: a trip back to the Undercity, left out.
#[test]
fn a_breadcrumb_that_opens_after_its_own_prerequisite_is_judged_from_that_turn_in_and_left_out_as_a_detour() {
	let pack = pack_edited(|c, i| {
		c["quests"]["2001"] = json!({ "id": 2001, "title": "Word to Dalar", "level": 20, "minLevel": 16, "faction": "H", "races": null, "classes": null,
			"start": { "npc": [1498], "object": [], "item": [] }, "end": { "npc": [1938], "object": [] }, "objectives": [], "pre": [1011], "zone": 1421,
			"rewards": [], "choices": [], "preAny": [] });
		i["forever"]["quests"]["2001"] = json!({});
		let quests = i["forever"]["dungeons"]["dungeons"][0]["quests"].as_array_mut().unwrap();
		quests.push(json!({ "id": 2001, "title": "Word to Dalar", "faction": "Horde", "level": 20, "minLevel": 16, "classes": null, "rewards": { "items": [], "choices": [] }, "chain": [] }));
	});
	let out = run(
		&pack,
		&k(r#"
local plan = D.PickupPlan("{KEY}")
local take, crumbs = {}, {}
for i, t in ipairs(plan.take) do take[i] = t.quest.id end
for _, b in ipairs(plan.breadcrumbs or {}) do crumbs[#crumbs + 1] = { b.id, b.taken, b.detour and b.detour > 300 or false } end
emit({ take = take, crumbs = crumbs })"#),
		Opts::default(),
	)
	.remove(0);
	assert_eq!(out["crumbs"], json!([[2001, false, true]]), "{out}");
	assert_eq!(out["take"], json!([1740, 1014]), "{out}");
}

// Above the exact size (the dungeon sweep, 0.4.0): a chain's links move together. Sunken Temple's Alliance guide
// went from Stormwind to the Plaguelands for a chain of four and back to Stormwind for two quests there (the second
// after the first), then to the Hinterlands; moving one stop at a time could not mend it (the first Stormwind
// quest alone gains nothing, the second cannot go before it). The player stands outside town, nothing at hand.
#[test]
fn planstops_above_the_exact_size_moves_a_run_of_stops_together_and_keeps_its_order() {
	let pack = default_pack();
	let script = r#"
local CITY = {
	start = { sw = 200, wpl = 600, hl = 600 },
	sw = { sw = 1, wpl = 500, hl = 500 },
	wpl = { sw = 500, wpl = 1, hl = 300 },
	hl = { sw = 500, wpl = 300, hl = 1 },
}
local function at(city, name) return { city = city, name = name } end
local function travel(a, b) return CITY[a.city][b.city] end
local stops = {
	{ inP = at("sw", "chain 1"), outP = at("wpl"), deps = {} },
	{ inP = at("wpl", "chain 2"), outP = at("wpl"), deps = { 1 } },
	{ inP = at("wpl", "chain 3"), outP = at("wpl"), deps = { 2 } },
	{ inP = at("wpl", "chain 4"), outP = at("wpl"), deps = { 3 } },
	{ inP = at("sw", "town 1"), outP = at("sw"), deps = {} },
	{ inP = at("sw", "town 2"), outP = at("sw"), deps = { 5 } },
}
for i = 1, 7 do stops[#stops + 1] = { inP = at("hl", "hinterlands " .. i), outP = at("hl"), deps = {} } end
local order, cost = Polestar.Dungeons.PlanStops(stops, at("start"), at("hl", "entrance"), travel)
local names = {}
for i, s in ipairs(order) do names[i] = stops[s].inP.name end
emit({ route = names, cost = cost })"#;
	let out = run(&pack, script, Opts::default()).remove(0);
	let route: Vec<&str> = out["route"].as_array().unwrap().iter().map(|v| v.as_str().unwrap()).collect();
	assert_eq!(&route[..6], ["town 1", "town 2", "chain 1", "chain 2", "chain 3", "chain 4"], "Stormwind once, then the chain: {out}");
	assert_eq!(out["cost"], 200 + 1 + 1 + 1 + 1 + 1 + 300 + 6 + 1, "not 200 + 3 + 3 + 500 + 1 + 500 + 6 + 1, the Plaguelands first: {out}");
}

/// A prerequisite quest of the fixture's Horde side: `giver` gives it and takes it back, its one objective a kill
/// of npc `mob` (placed by `mob_at`, or by the objective's own spot `obj_at` when the mob has no spawn).
fn prereq(id: i64, title: &str, giver: i64, mob: i64) -> Value {
	json!({ "id": id, "title": title, "level": 20, "minLevel": 14, "faction": "H", "races": null, "classes": null,
		"start": { "npc": [giver], "object": [], "item": [] }, "end": { "npc": [giver], "object": [] },
		"objectives": [{ "type": "kill", "id": mob, "count": 5, "text": "Mob" }], "pre": [], "zone": 1458, "rewards": [], "choices": [], "preAny": [] })
}

fn mob(id: i64, name: &str, spawns: Value) -> Value {
	json!({ "id": id, "name": name, "level": 20, "levelMax": null, "faction": null, "rare": false, "elite": false, "boss": false, "instance": null, "roles": [], "spawns": spawns })
}

// Carrying several prerequisites at once (the dungeon sweep, 0.4.0: Uldaman's Alliance guide went Loch Modan, the
// Badlands, Loch Modan and the Badlands again for two quests handed in at Thelsamar). Arugal Must Die here needs
// two quests from Bethor Iceshard in the Undercity, each a kill in Silverpine handed back to Bethor: the guide
// takes both, does both kills in Silverpine, hands both in at one visit, and the route is shorter than one quest
// at a time.
#[test]
fn two_prerequisites_from_one_giver_are_taken_together_done_in_one_trip_and_handed_in_together() {
	let pack = pack_edited(|c, _| {
		c["npcs"]["9101"] = mob(9101, "Moonrage Whitescalp", json!([{ "map": 1421, "x": 47, "y": 70, "f": "e" }]));
		c["npcs"]["9102"] = mob(9102, "Moonrage Gnaw", json!([{ "map": 1421, "x": 48, "y": 72, "f": "e" }]));
		c["quests"]["2101"] = prereq(2101, "Bethor's First Errand", 1498, 9101);
		c["quests"]["2102"] = prereq(2102, "Bethor's Second Errand", 1498, 9102);
		c["quests"]["1014"]["pre"] = json!([2101, 2102]);
	});
	let out = run(
		&pack,
		&k(r#"
local def = D.PickupGuide("{KEY}")
local verbs = {}
for _, s in ipairs(def.steps) do
	for _, g in ipairs(s.goals) do
		if g.quest == 2101 or g.quest == 2102 then verbs[#verbs + 1] = g.t .. ":" .. g.quest end
	end
end
emit({ steps = describe(def), verbs = verbs })"#),
		Opts { cls: "WARRIOR", done: vec![1098], log: vec![], ..Default::default() },
	)
	.remove(0);
	let verbs: Vec<&str> = out["verbs"].as_array().unwrap().iter().map(|v| v.as_str().unwrap()).collect();
	let first_kill = verbs.iter().position(|v| v.starts_with("kill")).unwrap();
	let last_accept = verbs.iter().rposition(|v| v.starts_with("accept")).unwrap();
	let first_turnin = verbs.iter().position(|v| v.starts_with("turnin")).unwrap();
	let last_kill = verbs.iter().rposition(|v| v.starts_with("kill")).unwrap();
	assert!(last_accept < first_kill, "both taken before Silverpine: {verbs:?}");
	assert!(last_kill < first_turnin, "both done before going back: {verbs:?}");
	let bethor: Vec<&Value> = out["steps"].as_array().unwrap().iter().filter(|s| s["title"] == "Bethor Iceshard").collect();
	assert_eq!(bethor.len(), 2, "one step at Bethor to take both, one to hand both in: {}", out["steps"]);
}

// The log's room bounds what the route carries: with room for two quests (the givers' one and one more), three
// prerequisites from one town are never all in the log at once.
#[test]
fn planstops_keeps_the_quests_it_carries_within_the_log_s_room() {
	let pack = default_pack();
	let script = r#"
local CITY = { a = { a = 1, b = 300 }, b = { a = 300, b = 1 } }
local function at(city, name) return { city = city, name = name } end
local function travel(x, y) return CITY[x.city][y.city] end
local stops = {}
for q = 1, 3 do
	local a = #stops + 1
	stops[a] = { inP = at("a", "accept " .. q), outP = at("a"), deps = {}, log = 1 }
	stops[a + 1] = { inP = at("b", "do " .. q), outP = at("b"), deps = { a }, log = 0 }
	stops[a + 2] = { inP = at("a", "hand in " .. q), outP = at("a"), deps = { a + 1 }, log = -1 }
end
local function peak(order)
	local open, top = 0, 0
	for _, i in ipairs(order) do open = open + stops[i].log; top = math.max(top, open) end
	return top
end
local free = Polestar.Dungeons.PlanStops(stops, at("a"), at("a", "entrance"), travel)
local held = Polestar.Dungeons.PlanStops(stops, at("a"), at("a", "entrance"), travel, { cap = 2 })
emit({ free = peak(free), held = peak(held), n = #held })"#;
	let out = run(&pack, script, Opts::default()).remove(0);
	assert_eq!(out["free"], 3, "with no limit all three go together: {out}");
	assert_eq!(out["held"], 2, "{out}");
	assert_eq!(out["n"], 9, "{out}");
}

// A kill whose NPC has no place (Riverglades' "[DNT] Kill Credit" targets on Krol'dok Stronghold's prerequisites)
// is led to the objective's own spot, where players' recordings show it ticking, instead of a step with no place.
#[test]
fn a_prerequisite_s_kill_credit_with_no_spawn_is_led_to_the_objective_s_recorded_spot() {
	let pack = pack_edited(|c, _| {
		let mut q = prereq(2103, "Sickening Lights", 1937, 9103);
		q["objectives"][0]["map"] = json!(1421);
		q["objectives"][0]["x"] = json!(52.5);
		q["objectives"][0]["y"] = json!(61.5);
		c["quests"]["2103"] = q;
		c["quests"]["1014"]["pre"] = json!([1011, 2103]);
	});
	let out = run(
		&pack,
		&k(r#"
local def = D.PickupGuide("{KEY}")
local kill = false
for _, s in ipairs(def.steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "kill" and g.quest == 2103 then kill = { g.map or false, g.x or false, g.y or false } end
	end
end
emit(kill)"#),
		Opts { cls: "WARRIOR", done: vec![1098], log: vec![], ..Default::default() },
	)
	.remove(0);
	assert_eq!(out, json!([1421, 52.5, 61.5]));
}

// An object to use that lies only inside an instance is no pick-up either (Upper Blackrock Spire's Rookery Eggs,
// Egg Freezing, before Scholomance's Dawn's Gambit): with The Dalaran Inquiry's objective such an object, Arugal
// Must Die waits for the run.
#[test]
fn a_page_quest_whose_prerequisite_uses_an_object_inside_an_instance_is_not_picked_up() {
	let pack = pack_edited(|c, _| {
		c["objects"]["9201"] = json!({ "id": 9201, "name": "Rookery Egg", "instance": "blackrock-spire", "spawns": [] });
		c["quests"]["1011"]["objectives"] = json!([{ "type": "object", "id": 9201, "count": 8, "text": "Rookery Egg" }]);
	});
	let out = run(
		&pack,
		&k(r#"
local plan = D.PickupPlan("{KEY}")
local take = {}
for i, t in ipairs(plan.take) do take[i] = t.quest.id end
emit(take)"#),
		Opts::default(),
	)
	.remove(0);
	assert_eq!(out, json!([1740]));
}

// #2883 (tor, Razorfen Downs' pick-up guide at 41): Agamaggan's Blood's chain went through Rot and Regret, whose Vial of
// Earth Song Water comes from an object inside Maraudon that the Codex holds no record of (players' recordings: 10
// people loot it there). The Codex now names that instance on the item's object source (the data build takes it from
// the recordings), and the vial counts as found only inside: Arugal Must Die waits. Without the instance it would not.
#[test]
fn a_page_quest_whose_prerequisite_needs_an_item_from_an_object_looted_only_inside_an_instance_is_not_picked_up_2883() {
	let script = k(r#"
local plan = D.PickupPlan("{KEY}")
local take = {}
for i, t in ipairs(plan.take) do take[i] = t.quest.id end
emit(take)"#);
	let edit = |instance: Value| {
		move |c: &mut Value, _: &mut Value| {
			c["items"]["9301"] = json!({ "id": 9301, "name": "Vial of Earth Song Water", "quality": 2, "kind": "item", "spell": null, "reqLevel": null,
				"sources": [{ "type": "object", "object": 612179, "chance": null, "instance": instance, "from": ["recordings", "questie"] }] });
			c["quests"]["1011"]["objectives"] = json!([{ "type": "item", "id": 9301, "count": 1, "text": "Vial of Earth Song Water" }]);
		}
	};
	let inside = run(&pack_edited(edit(json!("maraudon"))), &script, Opts::default()).remove(0);
	assert_eq!(inside, json!([1740]), "Arugal Must Die waits: its chain needs a vial looted inside Maraudon");
	let unknown = run(&pack_edited(edit(Value::Null)), &script, Opts::default()).remove(0);
	assert_eq!(unknown, json!([1740, 1014]), "an object the Codex knows nothing of is no proof either way");
}

// #2535, #2539, #2543 (Fyurie, Night Elf Warrior 51, Blackrock Depths' pick-up guide): The True Masters' step said
// "Kill Ragged John", a friendly NPC whose story the player hears through his dialogue. With the objective a talk in
// the Codex (the data build's talk rule: no count, friendly to every side that takes the quest), the step says
// "Talk to Ragged John", the step's note says to click through his dialogue, and the target key lists him as an NPC
// to talk to, never a mob to kill. The same NPC as a kill objective (0.4.0's Codex) still reads "Kill".
#[test]
fn a_pick_up_guide_step_for_a_story_from_a_friendly_npc_says_talk_to_not_kill_2543() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	let npc = |id: i32, name: &str, x: i32, y: i32| {
		json!({
			"id": id, "name": name, "level": 30, "levelMax": null, "faction": "AH", "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": 1421, "x": x, "y": y, "f": "e" }],
		})
	};
	c["npcs"]["90710"] = npc(90710, "Marshal Maxwell", 40, 40);
	c["npcs"]["90711"] = npc(90711, "Ragged John", 60, 60);
	let quest = |id: i32, title: &str, pre: &[i32], objectives: Value| {
		json!({
			"id": id, "title": title, "level": 25, "minLevel": 18, "faction": null, "races": null, "classes": null,
			"start": { "npc": [90710], "object": [], "item": [] }, "end": { "npc": [90710], "object": [] },
			"objectives": objectives, "pre": pre, "zone": 1421, "rewards": [], "choices": [], "preAny": [],
		})
	};
	let story = |kind: &str| json!([{ "type": kind, "id": 90711, "count": 1, "text": "Ragged John" }]);
	c["quests"]["90703"] = quest(90703, "The Dungeon Quest", &[90701], json!([{ "type": "item", "id": 90521, "count": 1, "text": "Gem of Test" }]));
	i["forever"]["quests"]["90703"] = json!({ "area": 209 });
	let script = k(r#"
local E, B = Polestar.Engine, Polestar.QoL.Buttons
Polestar.Set("qol.guideNameTarget", true) -- clicking a guide name targets it (opt in)
D.PickUp("{KEY}")
local g = E.GetGuide()
local out = {}
for s, step in ipairs(g.steps) do
	for gi, goal in ipairs(step.goals) do
		if goal.quest == 90701 and goal.npc == 90711 then
			local view = E.GetStepView(s)
			out.t, out.text, out.note = goal.t, view.goals[gi].text, step.note or false
			local raw = {}
			for j, x in ipairs(step.goals) do raw[j] = x end
			local names, verbs = B.TargetNames({ goals = { view.goals[gi] } }, { goal })
			out.targets = {}
			for j, n in ipairs(names or {}) do out.targets[#out.targets + 1] = n .. ":" .. tostring(verbs and verbs[j]) end
			local _, _, kind = B.GuideNameMacro(view.goals[gi], goal)
			out.macroKind = kind or false
		end
	end
end
local page = Polestar.Lookup.QuestStep(Polestar.Codex.Quest(90701))
for _, goal in ipairs(page and page.goals or {}) do
	if goal.npc == 90711 then out.page = goal.t end
end
emit(out)"#);
	let run_with = |kind: &str| {
		let mut c = c.clone();
		c["quests"]["90701"] = quest(90701, "The True Masters", &[], story(kind));
		run(&pack_of(&c, &i), &script, Opts { whole: true, ..Default::default() }).remove(0)
	};
	let talk = run_with("talk");
	assert_eq!(talk["t"], "talk", "{talk}");
	assert!(talk["text"].as_str().is_some_and(|t| t.starts_with("Talk to Ragged John")), "{talk}");
	assert_eq!(talk["note"], "Ragged John: click through what they say until the quest's line is done.");
	assert!(arr_strs(&talk["targets"]).iter().all(|t| !t.ends_with(":kill")), "never on the target key's mob list: {talk}");
	assert_eq!(talk["macroKind"], "npc", "a click on his name targets him as an NPC, not a mob");
	assert_eq!(talk["page"], "talk", "the quest's Lookup page says Talk to as well");
	let kill = run_with("kill");
	assert_eq!(kill["t"], "kill", "0.4.0's Codex shape: {kill}");
	assert!(kill["text"].as_str().is_some_and(|t| t.starts_with("Kill Ragged John")), "{kill}");
	assert_eq!(kill["page"], "kill");
}

fn arr_strs(v: &Value) -> Vec<String> {
	v.as_array().map(|a| a.iter().filter_map(|x| x.as_str().map(str::to_string)).collect()).unwrap_or_default()
}

// #2582 (ttik3r, 0.4.0): Songblade Search is handed in to Daewyn Songblade, who stands only inside the Excavation
// Site: Wetlands, and the off-guide list said "Where it is turned in is not known". An ender with no spawn outside
// but a dungeon of its own is that dungeon's entrance, named by the dungeon; the other side's ender is still none.
#[test]
fn an_ender_who_stands_only_inside_a_dungeon_is_its_entrance_2582() {
	let (mut codex, inputs) = fixture_parts();
	codex["npcs"]["9001"] = json!({ "id": 9001, "name": "Inside Ender", "level": 30, "levelMax": null, "faction": null, "rare": false,
		"elite": false, "boss": false, "instance": "shadowfang-keep", "roles": [], "spawns": [] });
	codex["quests"]["9101"] = json!({ "id": 9101, "title": "Handed In Inside", "level": 20, "minLevel": 14, "faction": "H", "races": null,
		"classes": null, "start": { "npc": [1937], "object": [], "item": [] }, "end": { "npc": [9001], "object": [] }, "objectives": [],
		"pre": [], "zone": 1421, "rewards": [], "choices": [], "preAny": [] });
	let pack = pack_of(&codex, &inputs);
	let out = run(
		&pack,
		r#"
		Polestar.Codex.Load()
		local e = Polestar.RoutePlan.Ender(9101)
		emit(e and { name = e.name, zone = e.zone, map = e.map, x = e.x, y = e.y, inside = e.inside or false } or false)"#,
		Opts::default(),
	);
	assert_eq!(out[0], json!({ "name": "Inside Ender", "zone": "Shadowfang Keep", "map": 1421, "x": 44.8, "y": 67.8, "inside": true }));
}

// Secret (#3774): the hand-in guide's stop for Daewyn Songblade was the Excavation Site's entrance, and only the
// step's tip, folded away with the tips, said he is inside: the player read it as a point in the open world. Each
// hand-in line to an ender inside a dungeon says so itself (on single-quest carried/<id> guides and on carried/log
// while inside that dungeon; outside, carried/log omits the routed stop and notes it instead, #5670).
#[test]
fn a_hand_in_line_to_an_ender_inside_a_dungeon_says_he_is_inside_3774() {
	let (mut codex, inputs) = fixture_parts();
	codex["npcs"]["9001"] = json!({ "id": 9001, "name": "Inside Ender", "level": 30, "levelMax": null, "faction": null, "rare": false,
		"elite": false, "boss": false, "instance": "shadowfang-keep", "roles": [], "spawns": [] });
	codex["quests"]["9101"] = json!({ "id": 9101, "title": "Handed In Inside", "level": 20, "minLevel": 14, "faction": "H", "races": null,
		"classes": null, "start": { "npc": [1937], "object": [], "item": [] }, "end": { "npc": [9001], "object": [] }, "objectives": [],
		"pre": [], "zone": 1421, "rewards": [], "choices": [], "preAny": [] });
	let pack = pack_of(&codex, &inputs);
	let out = run(
		&pack,
		r#"
		Polestar.Codex.Load(); stub.advance(1)
		local function goalNotes(def)
			local notes = {}
			for _, s in ipairs(def and def.steps or {}) do
				for _, g in ipairs(s.goals) do if g.quest == 9101 then notes[#notes + 1] = g.note or false end end
			end
			return notes
		end
		local function noteTexts(def)
			local texts = {}
			for _, s in ipairs(def and def.steps or {}) do
				for _, g in ipairs(s.goals) do if g.t == "note" then texts[#texts + 1] = g.text or false end end
			end
			return texts
		end
		-- Single-quest hand-in guide (carried/9101) outside the dungeon keeps the turn-in goal's inside note.
		local single, whySingle = Polestar.Lookup.BuildGuide("carried", 9101)
		-- Multi-quest carried/log outside the dungeon omits the routed stop and notes that it is inside (#5670).
		local logOut, whyLogOut = Polestar.Lookup.BuildGuide("carried", "log")
		-- Inside Shadowfang Keep, carried/log includes the turn-in goal with its inside note (#3774).
		local sfk = Polestar.Dungeons.Get("shadowfang-keep")
		Polestar.Compat.IsInInstance = function() return true, "party" end
		Polestar.Compat.GetInstanceMapID = function() return sfk and sfk.map or 33 end
		local logIn, whyLogIn = Polestar.Lookup.BuildGuide("carried", "log")
		emit({
			whySingle = whySingle or false,
			singleNotes = goalNotes(single),
			whyLogOut = whyLogOut or false,
			logOutGoals = goalNotes(logOut),
			logOutTexts = noteTexts(logOut),
			whyLogIn = whyLogIn or false,
			logInNotes = goalNotes(logIn),
		})"#,
		Opts { whole: true, ready: vec![9101], ..Default::default() },
	);
	assert_eq!(out[0]["singleNotes"], json!(["Inside Ender: inside Shadowfang Keep."]), "{}", out[0]);
	assert_eq!(out[0]["logOutGoals"], json!({}), "outside the dungeon, carried/log does not emit a routed turn-in: {}", out[0]);
	assert!(out[0]["logOutTexts"][0].as_str().is_some_and(|t| t.contains("Inside Ender: inside Shadowfang Keep.")), "outside the dungeon, carried/log notes who is inside: {}", out[0]);
	assert_eq!(out[0]["logInNotes"], json!(["Inside Ender: inside Shadowfang Keep."]), "{}", out[0]);
}

// #2338 (Stompsville, 0.3.7.2): the Mallet of Zul'Farrak calls Gahz'rilla, and nothing in the pick-up guide said
// how to get one. It drops nowhere: Qiaga the Keeper drops the Sacred Mallet, used at Jintha'Alor's altar. The
// page's `item` entry (the made item, `via` the one it is made from) builds its drop step from the via item, and the
// pick-up guide's way in names the item with its note while the bags lack it; once carried, the line goes.
#[test]
fn an_item_the_run_uses_that_no_quest_gives_is_named_on_the_way_in_until_it_is_carried_2338_mallet_of_zul_farrak() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9080"] = sideless_npc(9080, "Keeper of the Mallet", 1421, 60, 40);
	c["items"]["8200"] = json!({ "id": 8200, "name": "Summoning Mallet", "quality": 2, "kind": "item", "spell": null, "reqLevel": null, "sources": [] });
	c["items"]["8201"] = json!({ "id": 8201, "name": "Plain Mallet", "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [{ "type": "drop", "npc": 9080, "chance": 100.0 }] });
	i["attunementTable"] = json!({ "attunements": [{ "key": KEY, "id": "mallet", "name": "Summoning Mallet", "kind": "item", "need": "one", "item": 8200, "via": 8201,
		"note": "Use the Plain Mallet at the altar.", "sources": [{ "edition": "forever", "kind": "item", "id": 8200 }] }] });
	let own = pack_of(&c, &i);
	let script = k(r#"
local a = D.Attunements("{KEY}")[1]
local s = a and a.steps[1]
local function lines()
	local def = D.PickupGuide("{KEY}")
	local out = {}
	for _, g in ipairs(def.steps[#def.steps].goals) do if g.t == "note" then out[#out + 1] = g.text end end
	return out
end
emit({ via = s and (s.kind .. ":" .. s.item.id .. "@" .. s.npc.id) or false, lines = lines() })
stub.world.addItem(8200, 1)
emit(lines())"#);
	let out = run(&own, &script, Opts::default());
	assert_eq!(out[0]["via"], "drop:8201@9080", "the page's step: the via item's drop");
	assert_eq!(out[0]["lines"], json!(["Summoning Mallet: Use the Plain Mallet at the altar.", "After the run: Hand in the quests"]));
	assert_eq!(out[1], json!(["After the run: Hand in the quests"]), "carried: no line");
}

// #558 (Blackrock Depths' pick-up guide): Franclorn Forgewright gives Dark Iron Legacy and takes it back, and only a
// dead character sees him; compact mode folds the step's tip away, so a living player found nobody there. A giver
// or ender the Codex marks ghostOnly is optional in the pick-up and hand-in guides, its goal saying so itself.
#[test]
fn a_ghost_only_giver_is_optional_with_a_note_on_the_goal_itself_558() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9080"] = sideless_npc(9080, "Franclorn Forgewright", 1421, 60, 40);
	c["npcs"]["9080"]["ghostOnly"] = json!(true);
	c["quests"]["90800"] = page_quest(90800, "Dark Iron Legacy", Value::Null, 9080, 9080);
	c["quests"]["90800"]["xp"] = json!(2000);
	i["forever"]["quests"]["90800"] = json!({ "area": 209, "xp": 2000 });
	let own = pack_of(&c, &i);
	let out = run(
		&own,
		&k(r#"
local accept
for _, s in ipairs((D.PickupGuide("{KEY}") or { steps = {} }).steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "accept" and g.quest == 90800 then accept = g end
	end
end
local other
for _, s in ipairs((D.PickupGuide("{KEY}") or { steps = {} }).steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "accept" and g.quest == 1010 then other = g end
	end
end
-- Another accept keeps whatever note it had (a prerequisite line, #2709): only the ghost's note and optional are checked.
local function ghostly(g) return g.optional or (type(g.note) == "string" and g.note:find("while dead", 1, true) and g.note) or false end
emit({ found = accept ~= nil, optional = accept and accept.optional or false, note = accept and accept.note or false,
	ghost = Polestar.Codex.Npc(9080).ghostOnly or false, other = other == nil and "none" or ghostly(other) })"#),
		Opts::default(),
	)
	.remove(0);
	assert_eq!(out["found"], true, "{out}");
	assert_eq!(out["ghost"], true, "the Codex carries the flag");
	assert_eq!(out["optional"], true, "the player can leave it");
	assert_eq!(out["note"], "Only visible while dead: die nearby and talk to them as a ghost, or skip this quest.", "on the goal, which compact mode shows");
	assert_eq!(out["other"], false, "a living giver's accept stays as it was");
}

// #3601 (Sugawolf, Dire Maul's pick-up guide): Pix Xizzix offers one In Demand quest a week, of four, and the guide
// always sent the player for one he wasn't offering. A quest of a rotation (the Codex's `rotation`) is optional in
// the pick-up guide, its goal saying so; the others stay as they were.
#[test]
fn a_quest_of_a_weekly_rotation_is_optional_with_a_note_3601() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9090"] = sideless_npc(9090, "Pix Xizzix", 1421, 60, 40);
	for (id, title) in [(90900, "In Demand: Records"), (90901, "In Demand: Curiosities")] {
		c["quests"][id.to_string()] = page_quest(id, title, Value::Null, 9090, 9090);
		c["quests"][id.to_string()]["xp"] = json!(2000);
		c["quests"][id.to_string()]["rotation"] = json!("pix-weekly");
		i["forever"]["quests"][id.to_string()] = json!({ "area": 209, "xp": 2000 });
	}
	let own = pack_of(&c, &i);
	let out = run(
		&own,
		&k(r#"
local got, other = {}, false
for _, s in ipairs((D.PickupGuide("{KEY}") or { steps = {} }).steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "accept" and (g.quest == 90900 or g.quest == 90901) then got[#got + 1] = { g.quest, g.optional or false, g.note or false } end
		if g.t == "accept" and g.quest == 1010 then other = g.optional or false end
	end
end
table.sort(got, function(a, b) return a[1] < b[1] end)
emit({ got = got, other = other, rotation = Polestar.Codex.Quest(90900).rotation or false })"#),
		Opts::default(),
	)
	.remove(0);
	let note = "Pix Xizzix offers one of these a week: take it if it is this week's.";
	assert_eq!(out["rotation"], "pix-weekly");
	assert_eq!(out["got"], json!([[90900, true, note], [90901, true, note]]), "{out}");
	assert_eq!(out["other"], false, "a quest of no rotation stays required");
}

// #5228 (Besmer, Zul'Farrak's pick-up guide): Fahrad offers Fool Me Twice only once a letter has come, which arrives
// in a capital city's mailbox after the earlier Rogue quests, and the guide sent a level 49 rogue to Ravenholdt with
// nothing to take. A quest the Codex marks byLetter keeps its accept, required, and the goal itself says how the
// letter comes; another quest's accept stays as it was.
#[test]
fn a_quest_offered_after_a_letter_says_so_on_its_accept_5228() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["6707"] = sideless_npc(6707, "Fahrad", 1421, 60, 40);
	c["quests"]["80526"] = page_quest(80526, "Fool Me Twice", Value::Null, 6707, 6707);
	c["quests"]["80526"]["xp"] = json!(470);
	c["quests"]["80526"]["byLetter"] = json!(true);
	i["forever"]["quests"]["80526"] = json!({ "area": 209, "xp": 470 });
	let own = pack_of(&c, &i);
	let out = run(
		&own,
		&k(r#"
local accept, other
for _, s in ipairs((D.PickupGuide("{KEY}") or { steps = {} }).steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "accept" and g.quest == 80526 then accept = g end
		if g.t == "accept" and g.quest == 1010 then other = g end
	end
end
local function lettered(g) return type(g.note) == "string" and g.note:find("letter", 1, true) ~= nil end
emit({ found = accept ~= nil, optional = accept and accept.optional or false, note = accept and accept.note or false,
	flag = Polestar.Codex.Quest(80526).byLetter or false, other = other == nil and "none" or lettered(other) })"#),
		Opts::default(),
	)
	.remove(0);
	assert_eq!(out["found"], true, "{out}");
	assert_eq!(out["flag"], true, "the Codex carries the flag");
	assert_eq!(out["optional"], false, "the quest stays to do");
	assert_eq!(
		out["note"], "Offered only after a letter: once you have the level and the earlier quests, visit a capital city and the letter arrives in its mailbox.",
		"on the goal, which compact mode shows"
	);
	assert_eq!(out["other"], false, "a quest with no letter keeps its accept as it was");
}

// #4898: the fact about taking a quest (Rabine Saturna offers A Reliquary of Purity only after a visit inside Dire
// Maul) reaches the addon through the pack as the quest's `howAccept`, its own field: a quest that also has `how` and
// is `direct` (#2686) keeps all three.
#[test]
fn the_fact_about_taking_a_quest_comes_through_the_pack_beside_its_other_fields_4898() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9090"] = sideless_npc(9090, "Pix Xizzix", 1421, 60, 40);
	c["quests"]["90900"] = page_quest(90900, "A Reliquary of Purity", Value::Null, 9090, 9090);
	c["quests"]["90900"]["howAccept"] = json!("Offered only after a visit inside the dungeon.");
	c["quests"]["90900"]["how"] = json!("Use the relic at the altar.");
	c["quests"]["90900"]["direct"] = json!(true);
	i["forever"]["quests"]["90900"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let out = run(
		&own,
		&k(r#"
local q = Polestar.Codex.Quest(90900)
emit({ howAccept = q.howAccept or false, how = q.how or false, direct = q.direct or false })"#),
		Opts::default(),
	)
	.remove(0);
	assert_eq!(out, json!({ "howAccept": "Offered only after a visit inside the dungeon.", "how": "Use the relic at the altar.", "direct": true }));
}

// #3138 (Meta): Zorbin Fandazzle sells only once Zapped Giants is handed in, and the bags-full stop sent a player to
// him before that. Codex.WithRole("vendor") and ("repair") leave out an NPC whose `vendorAfter` quest isn't done, and
// take him back after the hand-in.
#[test]
fn a_vendor_whose_shop_waits_on_a_quest_is_no_vendor_until_it_is_handed_in_3138() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	c["npcs"]["9091"] = sideless_npc(9091, "Zorbin Fandazzle", 1421, 61, 41);
	c["npcs"]["9091"]["roles"] = json!(["vendor"]);
	c["npcs"]["9091"]["vendorAfter"] = json!(7003);
	c["npcs"]["9092"] = sideless_npc(9092, "A plain vendor", 1421, 62, 42);
	c["npcs"]["9092"]["roles"] = json!(["vendor"]);
	let own = pack_of(&c, &inputs);
	let out = run(
		&own,
		r#"
local X = Polestar.Codex
local function has(id) for _, v in ipairs(X.WithRole("vendor")) do if v == id then return true end end return false end
local r = { before = has(9091), plain = has(9092), after = X.Npc(9091).vendorAfter or false }
stub.world.complete({ 7003 })
stub.fire("QUEST_TURNED_IN", 7003, 0, 0)
r.done = has(9091)
emit(r)"#,
		Opts::default(),
	)
	.remove(0);
	assert_eq!(out, json!({ "before": false, "plain": true, "after": 7003, "done": true }));
}

// #3703 (Soggy, Maraudon's hand-in guide on 0.4.2.2, after #3084's fix): Rot and Regret was still left out. The
// hand-in guide read the quest-log lines by place alone, the first as the Codex's first objective (the vial), so a
// client that lists "Woodwyrd extinguished" first had its open line read as the vial's, done, and its vial line as
// the event's, so nothing was left but an item and the quest stayed "Not finished yet". Each line is now bound to its
// objective by its label first (the objective's text, or its item's or NPC's name), as the Engine's goals read
// theirs. A line no objective takes and still open still leaves the quest unfinished.
#[test]
fn a_dungeon_quest_whose_log_lists_its_open_event_line_first_is_still_led_there_before_the_hand_in_3703() {
	let (codex, inputs) = fixture_parts();
	let mut c = codex.clone();
	let mut i = inputs.clone();
	c["npcs"]["9031"] = sideless_npc(9031, "Woodwyrd", 1413, 48, 32);
	c["quests"]["90603"] = json!({
		"id": 90603, "title": "Rot and Regret", "level": 49, "minLevel": 40, "faction": null, "races": null, "classes": null,
		"start": { "npc": [9031], "object": [], "item": [] }, "end": { "npc": [9031], "object": [] },
		"objectives": [
			{ "type": "item", "id": 90630, "count": 1, "text": "Vial of Earth Song Water" },
			{ "type": "event", "id": null, "count": 1, "text": "Woodwyrd extinguished", "map": 1413, "x": 55, "y": 40 }
		],
		"pre": [], "zone": 1413, "rewards": [], "choices": [], "preAny": [],
	});
	i["forever"]["quests"]["90603"] = json!({ "area": 209 });
	let own = pack_of(&c, &i);
	let script = |lines: &str| {
		k(&format!(
			r#"
stub.world.onQuest(90603, {lines})
local plan = D.HandinPlan("{{KEY}}")
local hand, unfinished, event = {{}}, {{}}, false
for _, h in ipairs(plan.hand) do if h.quest.id == 90603 then hand[#hand + 1] = h.quest.id end end
for _, q in ipairs(plan.unfinished) do if q.id == 90603 then unfinished[#unfinished + 1] = q.id end end
local steps = {{}}
for _, s in ipairs((D.HandinGuide("{{KEY}}") or {{ steps = {{}} }}).steps) do
	local verbs = {{}}
	for _, g in ipairs(s.goals) do
		if g.quest == 90603 then verbs[#verbs + 1] = g.t .. ":" .. g.quest end
		if g.t == "kill" and g.quest == 90603 then event = {{ target = g.target, oi = g.oi }} end
	end
	if #verbs > 0 then steps[#steps + 1] = s.title .. " " .. table.concat(verbs, " ") end
end
emit({{ hand = hand, unfinished = unfinished, steps = steps, event = event }})"#
		))
	};
	let vial = r#"{ text = "Vial of Earth Song Water: 1/1", required = 1, fulfilled = 1 }"#;
	let fire = r#"{ text = "Woodwyrd extinguished: 1/2", required = 2, fulfilled = 1 }"#;

	let first = run(&own, &script(&format!("{{ {fire}, {vial} }}")), Opts { at: Some(BARRENS), ..Default::default() }).remove(0);
	assert_eq!(first["hand"], json!([90603]), "the Woodwyrd's line listed first is still the open one");
	assert_eq!(first["steps"], json!(["Woodwyrd extinguished kill:90603", "Woodwyrd turnin:90603"]), "the event's place first, then the Woodwyrd");
	assert_eq!(first["event"], json!({ "target": "Woodwyrd extinguished", "oi": 2 }), "the goal keeps the Codex objective, which the Engine binds to its line by name");

	let usual = run(&own, &script(&format!("{{ {vial}, {fire} }}")), Opts { at: Some(BARRENS), ..Default::default() }).remove(0);
	assert_eq!(usual["hand"], json!([90603]), "the Codex's order, as before (#3084)");

	let unknown = r#"{ text = "Something else: 0/1", required = 1, fulfilled = 0 }"#;
	let odd = run(&own, &script(&format!("{{ {fire}, {vial}, {unknown} }}")), Opts { at: Some(BARRENS), ..Default::default() }).remove(0);
	assert_eq!(odd["unfinished"], json!([90603]), "an open line the Codex does not know still leaves it unfinished");
}

// Discord (Horde players, 29 Nov): under-levelled Horde reach Gnomeregan by Scooty's pad in Booty Bay, which takes a
// player carrying the Goblin Transponder (Gnomer-gooooone!'s reward) to the Train Depot (#2156: the arrow takes the
// pad once the item is in the bags). The pick-up guide took Gnomer-gooooone! like any page quest, an accept handed
// in after the run, so the Transponder never came before the trip. A page quest whose reward is the item a walk-in
// portal into the entrance's zone asks for is now done whole before the way in (accept, Scooty's calibration,
// turn-in), after its errand, and both say why. Fixture: a Gnomeregan stand-in for Shadowfang Keep, Sovik in the
// Undercity giving the errand to Scooty in the Barrens, whose quest rewards item 9173; a portal from Ratchet into
// Silverpine asks for it. The travel estimate: 1500 s into Silverpine from elsewhere (the way without the pad), 400 s
// into the Barrens, 30 s and 20 s within each: the pad saves 1500 - (400 + 5 + 30) s, about 18 minutes.
const PAD: &str = r#"
Polestar.Nav = Polestar.Nav or {}
Polestar.Nav.travel = Polestar.Nav.travel or { PlaceName = function(p) return p.name end }
Polestar.Nav.GetTravelData = function()
	return { portals = { { id = "pad", kind = "portal", name = "Shadowfang Keep", item = 9173, seconds = 5,
		a = { name = "Ratchet", map = 1413, x = 62, y = 39 }, b = { name = "Shadowfang Keep", map = 1421, x = 45, y = 67 } } } }
end
Polestar.Nav.EstimateTravel = function(a, b)
	a = a or Polestar.PlayerPoint()
	if b.map == 1421 then return a.map == 1421 and 30 or 1500 end
	if b.map == 1413 then return a.map == 1413 and 20 or 400 end
	return 300
end"#;

fn transponder_pack() -> CodexPack {
	let (mut c, mut i) = fixture_parts();
	let npc = |id: i32, name: &str, map: i32, x: i32, y: i32| {
		json!({ "id": id, "name": name, "level": 30, "levelMax": null, "faction": "H", "rare": false, "elite": false, "boss": false,
			"instance": null, "roles": [], "spawns": [{ "map": map, "x": x, "y": y, "f": "e" }] })
	};
	c["npcs"]["90831"] = npc(90831, "Sovik", 1458, 60, 40);
	c["npcs"]["90832"] = npc(90832, "Scooty", 1413, 62, 38);
	c["items"]["9173"] = json!({ "id": 9173, "name": "Goblin Transponder", "quality": 1 });
	c["quests"]["90830"] = json!({
		"id": 90830, "title": "Chief Engineer Scooty", "level": 35, "minLevel": 20, "faction": "H", "races": null, "classes": null,
		"start": { "npc": [90831], "object": [], "item": [] }, "end": { "npc": [90832], "object": [] },
		"objectives": [], "pre": [], "zone": 1458, "rewards": [], "choices": [], "preAny": [],
	});
	c["quests"]["90833"] = json!({
		"id": 90833, "title": "Gnomer-gooooone!", "level": 35, "minLevel": 20, "faction": "H", "races": null, "classes": null,
		"start": { "npc": [90832], "object": [], "item": [] }, "end": { "npc": [90832], "object": [] },
		"objectives": [{ "type": "talk", "id": 90832, "count": 1, "text": "Scooty" }],
		"pre": [90830], "zone": 1413, "rewards": [9173], "choices": [], "preAny": [90830],
	});
	i["forever"]["quests"]["90833"] = json!({ "area": 209 });
	pack_of(&c, &i)
}

const PAD_SCRIPT: &str = r#"
local plan = D.PickupPlan("{KEY}")
local way = false
for _, t in ipairs(plan.take) do if t.quest.id == 90833 then way = t.way or "none" end end
local def = D.PickupGuide("{KEY}")
local rows = {}
for i, s in ipairs(def and def.steps or {}) do
	for _, g in ipairs(s.goals) do
		if g.quest == 90830 or g.quest == 90833 then rows[#rows + 1] = i .. " " .. g.t .. ":" .. g.quest .. (g.note and (" | " .. g.note) or "") end
	end
end
emit({ way = way, rows = rows, steps = def and #def.steps or 0 })"#;

#[test]
fn the_goblin_transponder_quest_is_done_whole_before_the_way_in_its_errand_first_both_saying_why() {
	let pack = transponder_pack();
	let with_pad = run(&pack, &k(&format!("{PAD}\n{PAD_SCRIPT}")), Opts::default()).remove(0);
	let show = serde_json::to_string(&with_pad).unwrap();
	assert_eq!(with_pad["way"], json!({ "to": "Shadowfang Keep", "from": "Ratchet", "item": "Goblin Transponder", "saves": 1065 }), "{show}");
	let rows: Vec<String> = strs(&with_pad["rows"]);
	let at = |what: &str| rows.iter().position(|r| r.split(' ').nth(1) == Some(what)).unwrap_or_else(|| panic!("{what}: {show}"));
	assert!(at("accept:90830") < at("turnin:90830") && at("turnin:90830") < at("accept:90833") && at("accept:90833") < at("turnin:90833"), "errand, then the quest whole: {show}");
	let last = with_pad["steps"].as_i64().unwrap();
	let step_of = |what: &str| rows[at(what)].split(' ').next().unwrap().parse::<i64>().unwrap();
	assert!(step_of("turnin:90833") < last, "turned in before the way in (the last step): {show}");
	assert!(
		rows[at("accept:90830")].ends_with("Unlocks a teleport to Shadowfang Keep from Ratchet. Saves about 18 min."),
		"the errand says why, and what it saves (after the guide's head line when it comes first): {show}"
	);
	assert!(rows[at("accept:90833")].ends_with("| Get the Goblin Transponder for the pad to Shadowfang Keep"), "the quest says why: {show}");
	assert!(!show.contains("Needed for"), "the why, not \"Needed for\": {show}");

	// No portal asks for the item: the quest is a pick-up as before, its errand marked "Needed for".
	let plain = run(&pack, &k(PAD_SCRIPT), Opts::default()).remove(0);
	let show = serde_json::to_string(&plain).unwrap();
	assert_eq!(plain["way"], "none", "{show}");
	assert!(!strs(&plain["rows"]).iter().any(|r| r.contains("turnin:90833")), "handed in after the run: {show}");

	// The Transponder's quest done (the item in the bags): no unlock steps.
	let done = run(&pack, &k(&format!("{PAD}\n{PAD_SCRIPT}")), Opts { done: vec![1098, 90830, 90833], ..Default::default() }).remove(0);
	assert!(strs(&done["rows"]).is_empty(), "no unlock steps: {}", serde_json::to_string(&done).unwrap());
}

fn strs(v: &Value) -> Vec<String> {
	v.as_array().map(|a| a.iter().map(|x| x.as_str().unwrap_or("").to_string()).collect()).unwrap_or_default()
}

// The guide window's skipped-quests region (Core/KindDungeon.lua M.skipped) lists what Dungeons.PickupPlan left out
// because the player skipped it. The plan is the costly part (its travel estimates: 30-45 ms in Fitz's 0.4.4-rc2.4
// probe), so the list is kept per dungeon until something it reads changes; it was built again every 30 s. One change
// at a time, each made without the others' events: the list after it (a kept list would be wrong), and the plans
// built for it.
#[test]
fn the_skipped_quests_list_is_kept_until_what_it_reads_changes() {
	let pack = default_pack();
	let out = &run(
		&pack,
		&k(r#"
local E, w = Polestar.Engine, stub.world
local view = { guide = { lookup = { kind = "pickup", id = "{KEY}" } } }
local builds = 0
local plan = D.PickupPlan
D.PickupPlan = function(...) builds = builds + 1; return plan(...) end
local function region()
	builds = 0
	local m = E.KindModel("skipped", view, "dungeon")
	local ids = {}
	for i, it in ipairs(m and m.items or {}) do ids[i] = it.quest end
	table.sort(ids)
	return { ids = ids, builds = builds }
end
local out = { none = region() }
E.SkipQuest(1740); stub.advance(0.1)
out.skip = region()
stub.advance(60)
out.later = region()
-- Skipping a prerequisite (The Dalaran Inquiry) leaves out the page quests after it.
E.SkipQuest(1011); stub.advance(0.1)
out.skipChain = region()
E.SkipQuest(1740, false); stub.advance(0.1)
out.unskip = region()
-- One of them taken: no longer left out, its follow-up still is (QUEST_ACCEPTED).
w.accept(1014); stub.advance(0.1)
out.accepted = region()
-- Abandoned: left out again (QUEST_REMOVED).
w.abandon(1014); stub.advance(0.1)
out.abandoned = region()
-- The prerequisite handed in (QUEST_TURNED_IN alone): the quests after it are no longer left out by it.
w.completed[1011] = true
stub.fire("QUEST_TURNED_IN", 1011, 0, 0); stub.advance(0.1)
out.turnedIn = region()
E.SkipQuest(1740); stub.advance(0.1)
region()
out.kept = region()
-- A level (the chain's one-of prerequisites are chosen by it), compared at the draw: no event needed.
w.level = 22
out.level = region()
-- A profession's rank (a quest for one); a weapon's skill-up changes nothing.
w.learnSkill(43, "Swords", 50, 135); stub.advance(0.1)
region()
w.skillUp(43, 51); stub.advance(0.1)
out.weapon = region()
w.learnSkill(197, "Tailoring", 1, 75); stub.advance(0.1)
out.profession = region()
-- The quest database or the Codex loading (sides, profession lines the Codex lacks).
Polestar.Fire("QUESTDB_LOADED"); stub.advance(0.1)
out.questdb = region()
Polestar.Fire("CODEX_LOADED"); stub.advance(0.1)
out.codex = region()
emit(out)"#),
		Opts::default(),
	)[0];
	// An empty Lua table comes out as {}.
	let at = |k: &str| {
		let ids = &out[k]["ids"];
		(if ids.as_object().is_some_and(|o| o.is_empty()) { json!([]) } else { ids.clone() }, out[k]["builds"].as_i64().unwrap_or(-1))
	};
	assert_eq!(at("none"), (json!([]), 0), "no skip: no plan built: {out}");
	assert_eq!(at("skip"), (json!([1740]), 1), "skipped: {out}");
	assert_eq!(at("later"), (json!([1740]), 0), "a minute on, nothing changed: kept: {out}");
	assert_eq!(at("skipChain"), (json!([1014, 1016, 1740]), 1), "a prerequisite skipped: the quests after it too: {out}");
	assert_eq!(at("unskip"), (json!([1014, 1016]), 1), "unskipped: {out}");
	assert_eq!(at("accepted"), (json!([1016]), 1), "one taken, its follow-up still left out: {out}");
	assert_eq!(at("abandoned"), (json!([1014, 1016]), 1), "abandoned again: {out}");
	assert_eq!(at("turnedIn"), (json!([]), 1), "the prerequisite handed in: {out}");
	assert_eq!(at("kept"), (json!([1740]), 0), "{out}");
	assert_eq!(at("level"), (json!([1740]), 1), "a level: built again: {out}");
	assert_eq!(at("weapon"), (json!([1740]), 0), "a weapon's skill-up: kept: {out}");
	assert_eq!(at("profession"), (json!([1740]), 1), "a profession learned: built again: {out}");
	assert_eq!(at("questdb"), (json!([1740]), 1), "the quest database loaded: built again: {out}");
	assert_eq!(at("codex"), (json!([1740]), 1), "the Codex loaded: built again: {out}");
}

// #4869: the pick-up guide ends at the entrance, and a player who stepped out before the run was over (to repair,
// after a wipe, waiting for the group) found it on "Guide complete" with no way back to the step. Out of the
// dungeon mid-run, the way in is live again ("Back into Shadowfang Keep", the arrow to the entrance), at the door
// too until the player is inside; the guide completes again once the run is over: the last encounter boss down,
// no quest of the dungeon left with objectives open, an hour out (the instance has reset), or another guide opened.
const BACK_IN: &str = r#"
local E, w = Polestar.Engine, stub.world
D.PickUp("{KEY}")
w.accept(1016, { 1 })
stub.advance(0.6)
local gid = E.GetGuide().id
local function now()
	local g, i = E.GetGuide(), E.GetStepIndex()
	local line
	for _, v in ipairs(i and E.GetStepView(i).goals or {}) do
		if v.entrance then line = v.verb .. " " .. v.subject end
	end
	local wp = E.GetWaypoint()
	return { guide = g and g.id == gid, step = i and (i == #g.steps and "last" or i) or false, line = line or false,
		wp = (i and wp) and { wp.map, wp.x, wp.y } or false, inside = D.Run.Key() or false }
end
function enter()
	w.inInstance = true
	GetInstanceInfo = function() return "Shadowfang Keep", "party", 1, "Normal", 5, 0, false, 33 end
	stub.fire("ZONE_CHANGED_NEW_AREA"); stub.advance(0.6)
end
function leave()
	w.inInstance = false
	GetInstanceInfo = function() return "Silverpine Forest", "none", 0, "", 5, 0, false, 0 end
	w.moveTo(1421, 50, 40)
	stub.fire("ZONE_CHANGED_NEW_AREA"); stub.advance(0.6)
end
function door() w.moveTo(1421, 44.8, 67.8); stub.advance(0.6) end
-- Shadowfang Keep's page has no bosses in the fixture: two encounters and a rare after them.
D.Bosses = function() return { { order = 1, name = "Rethilgore", encounter = 1 }, { order = 2, name = "Archmage Arugal", encounter = 2 }, { order = 3, name = "Rare", role = "rare" } } end
"#;

#[test]
fn out_of_the_dungeon_mid_run_the_pick_up_guide_leads_back_in_and_completes_once_the_last_boss_is_down_4869() {
	let pack = default_pack();
	let out = run(
		&pack,
		&k(&format!(
			"{BACK_IN}{}",
			r#"
local r = { way = now() }
door(); r.door = now()
enter(); r.inside = now()
leave(); r.out = now()
door(); r.outDoor = now()
enter(); r.again = now()
stub.fire("ENCOUNTER_END", 1, "Rethilgore", 1, 5, 1); stub.advance(0.6)
leave(); r.firstBoss = now()
enter()
stub.fire("ENCOUNTER_END", 2, "Archmage Arugal", 1, 5, 1); stub.advance(0.6)
leave(); r.over = now()
emit(r)"#
		)),
		Opts { done: vec![1098, 1740, 1011, 1014], log: vec![1013], ..Default::default() },
	)
	.remove(0);
	let entrance = json!([1421, 44.8, 67.8]);
	let complete = json!({ "guide": true, "step": false, "line": false, "wp": false, "inside": false });
	assert_eq!(out["way"], json!({ "guide": true, "step": "last", "line": "Enter Shadowfang Keep", "wp": entrance, "inside": false }), "{out}");
	assert_eq!(out["door"], complete, "at the entrance the pick-up guide is done, as before: {out}");
	assert_eq!(out["inside"]["step"], false, "{out}");
	assert_eq!(out["inside"]["inside"], "shadowfang-keep", "{out}");
	let back = json!({ "guide": true, "step": "last", "line": "Back into Shadowfang Keep", "wp": entrance, "inside": false });
	assert_eq!(out["out"], back, "out mid-run: the way back in, the arrow to the entrance: {out}");
	assert_eq!(out["outDoor"], back, "at the door it still leads in, until the player is inside: {out}");
	assert_eq!(out["again"]["step"], false, "back inside: done again: {out}");
	assert_eq!(out["firstBoss"], back, "the first boss down is no end of the run: {out}");
	assert_eq!(out["over"], complete, "the last encounter boss down: the run is over, the guide complete: {out}");
}

#[test]
fn the_way_back_in_ends_an_hour_out_with_the_dungeon_s_quests_done_or_with_another_guide_opened_4869() {
	let pack = default_pack();
	let out = run(
		&pack,
		&k(&format!(
			"{BACK_IN}{}",
			r#"
Polestar.RegisterPack({ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" })
Polestar.RegisterGuide({ id = "test/other", pack = "test", title = "Other", minLevel = 1, maxLevel = 60, steps = { { goals = { { t = "level", level = 60 } } } } })
local r = {}
door(); enter(); leave()
r.out = now()
stub.now = stub.now + D.Run.RESUME - 5; stub.advance(0.6)
r.nearlyHour = now()
stub.now = stub.now + 10; stub.advance(0.6)
r.hour = now()
-- A new run (entered more than an hour after the last was left): out of it mid-run, back in again.
enter(); leave()
r.newRun = now()
-- Another guide opened, then the pick-up tab again: the run is not the pick-up guide's any more.
E.OpenTab("test/other"); stub.advance(0.6)
r.opened = tabIds()
for i, t in ipairs(E.GetTabs()) do if t.guideId == "lookup/pickup/{KEY}" then E.SelectTab(i) end end
stub.advance(0.6)
r.otherGuide = now()
-- Another new run, out of it mid-run; then the quests of the dungeon in the log finished: nothing left in there.
stub.now = stub.now + D.Run.RESUME + 10; enter(); leave()
r.again = now()
w.finish(1013); w.finish(1016); stub.advance(0.6)
r.questsDone = now()
emit(r)"#
		)),
		Opts { done: vec![1098, 1740, 1011, 1014], log: vec![1013], ..Default::default() },
	)
	.remove(0);
	let complete = json!({ "guide": true, "step": false, "line": false, "wp": false, "inside": false });
	let back = json!({ "guide": true, "step": "last", "line": "Back into Shadowfang Keep", "wp": [1421, 44.8, 67.8], "inside": false });
	assert_eq!(out["out"], back, "{out}");
	assert_eq!(out["nearlyHour"], back, "{out}");
	assert_eq!(out["hour"], complete, "an hour out: the instance has reset, the run is over: {out}");
	assert_eq!(out["newRun"], back, "{out}");
	assert_eq!(out["opened"], json!(["lookup/pickup/shadowfang-keep", "test/other"]), "{out}");
	assert_eq!(out["otherGuide"], complete, "{out}");
	assert_eq!(out["again"], back, "{out}");
	assert_eq!(out["questsDone"], complete, "{out}");
}

/// How Return to Dalar (1016) is done in the #5357 tests.
#[derive(Clone, Copy, Debug)]
enum FollowUp5357 {
	/// As The God Hakkar: an item with no source of its own, made from one (madeFrom) that only an NPC of the keep
	/// drops, as the Filled Egg of Hakkar from the Essence of Hakkar in the Sunken Temple.
	Made,
	/// A kill of an NPC who stands only in the keep.
	Kill,
	/// As Made, the part dropped by an NPC out in Silverpine too: not one only the keep gives.
	MadeOutsideToo,
}

/// The fixture with Return to Dalar (1016) done as `how` says.
fn follow_up_5357(how: FollowUp5357) -> CodexPack {
	let (mut c, i) = fixture_parts();
	let npc = |id: i32, name: &str, instance: Value, spawns: Value| {
		json!({ "id": id, "name": name, "level": 24, "levelMax": null, "faction": null, "rare": false, "elite": true, "boss": false,
			"instance": instance, "roles": [], "spawns": spawns })
	};
	c["npcs"]["90590"] = npc(90590, "Arugal's Champion", json!("shadowfang-keep"), json!([]));
	let item = |id: i32, name: &str, sources: Value| json!({ "id": id, "name": name, "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": sources });
	match how {
		FollowUp5357::Kill => {
			c["quests"]["1016"]["objectives"] = json!([{ "type": "kill", "id": 90590, "count": 1, "text": "Arugal's Champion" }]);
		}
		FollowUp5357::Made | FollowUp5357::MadeOutsideToo => {
			let mut sources = vec![json!({ "type": "drop", "npc": 90590, "chance": 100.0, "instance": "shadowfang-keep" })];
			if matches!(how, FollowUp5357::MadeOutsideToo) {
				c["npcs"]["90593"] = npc(90593, "Silverpine Thief", Value::Null, json!([{ "map": 1421, "x": 50, "y": 50, "f": "e" }]));
				sources.push(json!({ "type": "drop", "npc": 90593, "chance": 20.0 }));
			}
			c["items"]["90592"] = item(90592, "Essence of Arugal", json!(sources));
			c["items"]["90591"] = item(90591, "Filled Vessel", json!([]));
			c["quests"]["1016"]["objectives"] = json!([{ "type": "item", "id": 90591, "count": 1, "text": "Filled Vessel", "madeFrom": [90592] }]);
		}
	}
	pack_of(&c, &i)
}

const PLAN_5357: &str = r#"
local plan = D.PickupPlan("{KEY}")
local function ids(list) local o = {} for _, t in ipairs(list or {}) do o[#o + 1] = (t.quest or t).id end return o end
local pre = {}
for _, t in ipairs(plan.take) do if t.quest.id == 1016 then pre = ids(t.pre) end end
emit({ take = ids(plan.take), pre = pre, carried = ids(plan.carried) })"#;

fn before_the_run_5357() -> Opts {
	Opts { done: vec![1098, 1740, 1010, 1011], log: vec![1013], ready: vec![1014], ..Default::default() }
}

// #5357 (pattern): The Ancient Egg ready in the log, The God Hakkar (its follow-up, done inside) still to take. The
// guide hands the first in and takes the second before the run, not after it ("Next run"). The God Hakkar's one
// objective is the Filled Egg of Hakkar, which no source gives: it is made from the Essence of Hakkar, which drops
// only in the Sunken Temple (Made); a kill inside (Kill) is the plain case.
#[test]
fn a_page_quest_ready_in_the_log_is_handed_in_before_the_run_for_its_follow_up_done_inside_5357() {
	for how in [FollowUp5357::Made, FollowUp5357::Kill] {
		let pack = follow_up_5357(how);
		let out = run(&pack, &k(PLAN_5357), before_the_run_5357()).remove(0);
		assert_eq!(out["take"], json!([1016]), "{how:?}: the follow-up is taken before the run: {out}");
		assert_eq!(out["pre"], json!([1014]), "{how:?}: after handing in the quest ready in the log: {out}");
		// The guide followed: the first handed in, the follow-up done inside and ready. The hand-in trip after the
		// run hands it in and offers no follow-up for another run.
		let script = k(r#"
local plan = D.HandinPlan("{KEY}")
local hand, ups = {}, {}
for _, h in ipairs(plan.hand) do hand[#hand + 1] = h.quest.id end
for _, f in ipairs(D.HandinFollowUps(plan)) do ups[#ups + 1] = f.rec.id end
emit({ hand = hand, ups = #ups })"#);
		let after = run(&pack, &script, Opts { done: vec![1098, 1740, 1010, 1011, 1014], log: vec![1013], ready: vec![1016], ..Default::default() }).remove(0);
		assert_eq!(after, json!({ "hand": [1016], "ups": 0 }), "{how:?}: {after}");
	}
}

// #5357, the other way: the part the follow-up's item is made from drops out in the world too, so the follow-up
// is no quest only the instance completes. It stays the hand-in guide's, as Return to Dalar does (#2765).
#[test]
fn a_follow_up_whose_item_is_made_from_a_part_that_drops_outside_too_is_not_taken_before_the_run_5357() {
	let pack = follow_up_5357(FollowUp5357::MadeOutsideToo);
	let out = run(&pack, &k(PLAN_5357), before_the_run_5357()).remove(0);
	assert_eq!(out["take"], json!({}), "{out}");
	assert_eq!(out["carried"], json!([1013, 1014]), "{out}");
}

// #5357 (pattern), the guide: Dalar takes the quest ready in the log and gives its follow-up in one stop, before
// the way in. The quest's accept and objective ride along, done already (as for any quest in the log, #1256):
// the player is left the hand-in and the accept.
#[test]
fn the_pick_up_guide_hands_in_the_quest_ready_in_the_log_and_takes_its_follow_up_before_the_entrance_5357() {
	let pack = follow_up_5357(FollowUp5357::Made);
	let script = k(r#"
-- The head in the bags: the log's line for it finished.
stub.world.onQuest(1014, { { text = "Head of Arugal: 1/1", type = "item", required = 1, fulfilled = 1 } })
local steps = describe(D.PickupGuide("{KEY}"))
D.PickUp("{KEY}")
local E = Polestar.Engine
E.Goto(1)
local open = {}
for gi, g in ipairs(E.GetStepView(1).goals) do
	if g.quest and not E.GoalDone(1, gi) then open[#open + 1] = g.t .. ":" .. g.quest end
end
emit({ steps = steps, open = table.concat(open, " ") })"#);
	let out = run(&pack, &script, Opts { whole: true, ..before_the_run_5357() }).remove(0);
	assert_eq!(out["steps"], json!([{ "title": "Dalar Dawnweaver", "goals": "accept:1014 collect:1014 turnin:1014 accept:1016" }, one_at_a_time()[3]]), "{out}");
	assert_eq!(out["open"], json!("turnin:1014 accept:1016"), "{out}");
}

// While you're here's dungeon pick-ups (Dungeons.TakeNow, behavior.whileHereDungeons) offer a planned quest only
// once every quest of its chain is handed in: one still in the log holds it back, as the game does. A level 53 with
// The Smoldering Ruins of Thaurissan (3701) in the log was offered Kharan Mighthammer (4341), which needs it handed
// in (#5409). Here The Dalaran Inquiry (1011) in the log holds Arugal Must Die (1014) back; handed in, 1014 is offered.
#[test]
fn a_dungeon_quest_whose_prerequisite_is_still_in_the_log_is_no_pick_up_on_the_way_issue_5409() {
	let pack = default_pack();
	let script = r#"
local list
for _ = 1, 20 do list = D.TakeNow(21) end
local ids = {}
for i, t in ipairs(list) do ids[i] = t.quest end
table.sort(ids)
emit(ids)"#;
	let held = run(&pack, script, Opts { done: vec![1098, 1010], log: vec![1013, 1011], ..Default::default() }).remove(0);
	assert_eq!(held, json!([1740]), "1014 waits for 1011's hand-in: {held}");
	let handed = run(&pack, script, Opts { done: vec![1098, 1010, 1011], log: vec![1013], ..Default::default() }).remove(0);
	assert_eq!(handed, json!([1014, 1740]), "{handed}");
}

// A planned quest with two prerequisites side by side: the one in the log holds the planned quest back, and the other,
// open with nothing before it, is still offered (#5409).
#[test]
fn a_prerequisite_in_the_log_does_not_hide_an_open_one_beside_it_issue_5409() {
	let pack = pack_edited(|c, _| {
		c["quests"]["2103"] = prereq(2103, "Sickening Lights", 1937, 9103);
		c["quests"]["1014"]["pre"] = json!([1011, 2103]);
	});
	let script = r#"
local list
for _ = 1, 20 do list = D.TakeNow(21) end
local ids = {}
for i, t in ipairs(list) do ids[i] = t.quest end
table.sort(ids)
emit(ids)"#;
	let out = run(&pack, script, Opts { done: vec![1098, 1010], log: vec![1013, 1011], ..Default::default() }).remove(0);
	assert_eq!(out, json!([1740, 2103]), "2103 is offered, 1014 waits for 1011: {out}");
}

// #5090: an outdoor elite prerequisite in a dungeon pick-up guide is gated `when group <prereq>`,
// every downstream quest requiring it carries the same gate, and a shared giver step splits so
// ungated accepts at the same NPC stay available when the player skips the elite quest.
#[test]
fn elite_prerequisite_gates_itself_and_dependents_and_splits_shared_giver_5090() {
	let pack = pack_edited(|c, _| {
		c["npcs"]["9555"] = json!({
			"id": 9555, "name": "Darkfang Lord", "level": 22, "levelMax": null, "faction": null,
			"rare": false, "elite": true, "boss": false, "instance": null, "roles": [],
			"spawns": [{ "map": 1421, "x": 52, "y": 54, "f": "e" }],
		});
		c["quests"]["1011"]["objectives"] = json!([{ "type": "kill", "id": 9555, "count": 1, "text": "Darkfang Lord" }]);
		c["quests"]["1098"]["start"]["npc"] = json!([1938]);
	});
	let script = k(r#"
local g = D.PickupGuide("{KEY}")
local summary = {}
for i, s in ipairs(g.steps) do
	local qs, w = {}, {}
	for _, goal in ipairs(s.goals) do if goal.quest then qs[#qs + 1] = goal.t .. ":" .. goal.quest end end
	for _, p in ipairs(s.when or {}) do w[#w + 1] = p.k .. ":" .. tostring(p.q) end
	summary[i] = { goals = table.concat(qs, " "), when = table.concat(w, ",") }
end
D.PickUp("{KEY}")
local E = Polestar.Engine
local function activeQuests()
	local out = {}
	for s = 1, E.GetStepCount() do
		local v = E.GetStepView(s)
		if v and v.status ~= "na" and v.status ~= "skipped" then
			for _, goal in ipairs(v.goals or {}) do
				if goal.quest and goal.status ~= "na" then out[#out + 1] = goal.t .. ":" .. goal.quest end
			end
		end
	end
	return table.concat(out, " ")
end
E.AnswerGroup(1011, "skip"); stub.advance(0.1)
local skipped = activeQuests()
E.AnswerGroup(1011, "do"); stub.advance(0.1)
local doneDo = activeQuests()
emit({ summary = summary, skipped = skipped, doneDo = doneDo })"#);
	let out = run(&pack, &script, Opts { whole: true, done: vec![1010], log: vec![1013], ..Default::default() }).remove(0);
	let steps = out["summary"].as_array().unwrap();
	let has_1011_gated = steps.iter().any(|s| s["goals"].as_str().unwrap_or("").contains("kill:1011") && s["when"] == "group:1011");
	let has_1014_gated = steps.iter().any(|s| s["goals"].as_str().unwrap_or("").contains("accept:1014") && s["when"] == "group:1011");
	let has_1098_ungated = steps.iter().any(|s| s["goals"].as_str().unwrap_or("").contains("accept:1098") && s["when"] == "");
	assert!(has_1011_gated, "elite prerequisite 1011 is gated when group 1011: {out}");
	assert!(has_1014_gated, "dependent quest 1014 accept is gated when group 1011: {out}");
	assert!(has_1098_ungated, "shared giver 1938 splits so ungated 1098 stays ungated: {out}");
	let skipped = out["skipped"].as_str().unwrap();
	assert!(skipped.contains("accept:1098") && !skipped.contains("1011") && !skipped.contains("accept:1014"), "skipping 1011 drops 1011 and 1014 while keeping 1098: {skipped}");
	let done_do = out["doneDo"].as_str().unwrap();
	assert!(done_do.contains("accept:1098") && done_do.contains("kill:1011") && done_do.contains("accept:1014"), "doing 1011 keeps 1011, 1014, and 1098: {done_do}");
}
