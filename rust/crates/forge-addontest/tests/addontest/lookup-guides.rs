//! Guides Lookup builds on the spot (Lookup.Guide) are played to the end in the real engine with the shared
//! guide simulator (tools/lib/playtest.js): a vendor mount, a drop, a treasure, a dungeon drop, a quest reward
//! behind a prerequisite chain, a craft, a reputation reward, and the NPC, quest and dungeon kinds. Every one
//! must finish without a stuck step and without an accept or turn-in that has no location.
//!
//! The Codex is the synthetic tests/fixtures/codex/lookup.json. With data/forever/map-frames.json present its
//! three maps are moved onto real maps with their Era frames (Elwynn Forest, Westfall, Teldrassil); without it
//! the fixture's own synthetic frames are used.

use forge_addontest::codex::{fixture, write_codex_pack, CodexOpts, CodexPack};
use forge_addontest::playtest::SIMULATE;
use forge_addontest::run::root;
use forge_addontest::{emitted, lua_value, truthy, RunAddon, TEST_PACK};
use serde_json::{json, Map, Value};

const REAL: [(i64, i64); 3] = [(9001, 1429), (9002, 1436), (9003, 1438)];

// #610: a mob spawning at three places far apart, near the giver and across the map.
const CREEPERS: [(i64, i64); 3] = [(50, 52), (20, 70), (24, 78)];

fn moved(id: i64) -> i64 {
	REAL.iter().find(|(k, _)| *k == id).map_or(id, |(_, v)| *v)
}

fn walk(v: &mut Value) {
	match v {
		Value::Array(a) => a.iter_mut().for_each(walk),
		Value::Object(o) => {
			if let Some(m) = o.get("map").and_then(Value::as_i64) {
				o.insert("map".into(), json!(moved(m)));
			}
			o.values_mut().for_each(walk);
		}
		_ => {}
	}
}

// The fixture, with its maps moved onto real ones when their frames exist.
fn load_codex() -> Value {
	let mut codex = fixture("lookup.json");
	let frames_file = root().join("data/forever/map-frames.json");
	let era = if frames_file.exists() {
		let v: Value = serde_json::from_str(&std::fs::read_to_string(&frames_file).unwrap()).unwrap();
		v["era"].clone()
	} else {
		Value::Null
	};
	if !truthy(&era) || !REAL.iter().all(|(_, id)| truthy(&era[id.to_string().as_str()])) {
		return codex;
	}
	walk(&mut codex["npcs"]);
	walk(&mut codex["objects"]);
	walk(&mut codex["instances"]);
	walk(&mut codex["quests"]);
	for q in codex["quests"].as_object_mut().unwrap().values_mut() {
		if let Some(z) = q["zone"].as_i64() {
			q["zone"] = json!(moved(z));
		}
	}
	let keys: Vec<i64> = codex["frames"].as_object().unwrap().keys().map(|k| k.parse().unwrap()).collect();
	let mut frames = Map::new();
	for id in keys {
		let m = moved(id);
		frames.insert(m.to_string(), era[m.to_string().as_str()].clone());
	}
	codex["frames"] = Value::Object(frames);
	let mut zones = Map::new();
	for z in codex["zones"].as_object().unwrap().values() {
		let m = moved(z["id"].as_i64().unwrap());
		zones.insert(m.to_string(), json!({ "id": m, "name": z["name"].clone() }));
	}
	codex["zones"] = Value::Object(zones);
	codex
}

/// A number as JS prints it.
fn num(v: &Value) -> String {
	if let Some(i) = v.as_i64() {
		return i.to_string();
	}
	match v.as_f64() {
		Some(f) if f.fract() == 0.0 && f.abs() < 1e15 => (f as i64).to_string(),
		Some(f) => f.to_string(),
		None => v.to_string(),
	}
}

/// `${v}` of a value.
fn js_str(v: &Value) -> String {
	match v {
		Value::String(s) => s.clone(),
		Value::Number(_) => num(v),
		_ => v.to_string(),
	}
}

struct Ctx {
	codex: Value,
	home: i64,
	maps: String,
	pack: CodexPack,
}

fn ctx() -> Ctx {
	ctx_with(|_| {})
}

/// ctx() with `edit` applied to the Codex before its pack is written.
fn ctx_with(edit: impl FnOnce(&mut Value)) -> Ctx {
	let mut codex = load_codex();
	let home = codex["frames"].as_object().unwrap().keys().map(|k| k.parse::<i64>().unwrap()).min().unwrap();
	let spawns: Vec<Value> = CREEPERS.iter().map(|(x, y)| json!({ "map": home, "x": x, "y": y, "f": "e" })).collect();
	codex["npcs"]["5014"] = json!({ "id": 5014, "name": "Marsh Creeper", "level": 19, "levelMax": 20, "faction": null, "rare": false, "elite": false, "boss": false, "instance": null, "roles": [],
		"spawns": spawns });
	codex["quests"]["7010"] = json!({ "id": 7010, "title": "Creepers in the Marsh", "level": 18, "minLevel": 15, "faction": "A", "races": null, "classes": null,
		"start": { "npc": [5008], "object": [], "item": [] }, "end": { "npc": [5008], "object": [] },
		"objectives": [{ "type": "kill", "id": 5014, "count": 6, "text": "Marsh Creeper" }], "pre": [], "preAny": [], "zone": home, "rewards": [], "choices": [] });
	// #2326: a friendly spirit an item calls up (Screecher Spirits' shape): use the item, then speak to it. #2578: the
	// item is used on a Vale Prowler (the Vale Screecher's part), which stands elsewhere.
	codex["npcs"]["5015"] = json!({ "id": 5015, "name": "Vale Spirit", "level": 1, "levelMax": 1, "faction": "AH", "rare": false, "elite": false, "boss": false, "instance": null, "roles": [],
		"spawns": [{ "map": home, "x": 30, "y": 60, "f": "e" }] });
	codex["npcs"]["5016"] = json!({ "id": 5016, "name": "Vale Prowler", "level": 18, "levelMax": 19, "faction": null, "rare": false, "elite": false, "boss": false, "instance": null, "roles": [],
		"spawns": [{ "map": home, "x": 70, "y": 20, "f": "e" }] });
	codex["items"]["8021"] = json!({ "id": 8021, "name": "Spirit Bramble", "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [] });
	codex["quests"]["7011"] = json!({ "id": 7011, "title": "Spirits of the Vale", "level": 18, "minLevel": 15, "faction": "A", "races": null, "classes": null,
		"start": { "npc": [5008], "object": [], "item": [] }, "end": { "npc": [5008], "object": [] },
		"objectives": [{ "type": "kill", "id": 5015, "count": 3, "text": "Vale Spirit", "summonItem": 8021, "summonOn": [5016] }], "pre": [], "preAny": [], "zone": home, "rewards": [], "choices": [] });
	// #2714: an event objective that needs gathering first (Powering the Pylons' mana), said only by the quest's
	// `how` (our public mechanics' words).
	codex["quests"]["7012"] = json!({ "id": 7012, "title": "Powering the Pylons", "level": 18, "minLevel": 15, "faction": "A", "races": null, "classes": null,
		"start": { "npc": [5008], "object": [], "item": [] }, "end": { "npc": [5008], "object": [] },
		"objectives": [{ "type": "event", "count": 1, "text": "Western pylon repaired", "map": home, "x": 40, "y": 40, "f": "e" }], "pre": [], "preAny": [], "zone": home, "rewards": [], "choices": [],
		"how": "Gather mana with the Mana Sieve first; then use Repair and Recharge Pylon at the pylon." });
	// #2833: two event objectives, each with its own place (Powering the Pylons' western and eastern pylons).
	codex["quests"]["7013"] = json!({ "id": 7013, "title": "Two Pylons", "level": 18, "minLevel": 15, "faction": "A", "races": null, "classes": null,
		"start": { "npc": [5008], "object": [], "item": [] }, "end": { "npc": [5008], "object": [] },
		"objectives": [
			{ "type": "event", "count": 1, "text": "Western pylon repaired", "map": home, "x": 40, "y": 40, "f": "e" },
			{ "type": "event", "count": 1, "text": "Eastern pylon repaired", "map": home, "x": 70, "y": 30, "f": "e" }
		], "pre": [], "preAny": [], "zone": home, "rewards": [], "choices": [] });
	// #3054: an event with no place before a named objective (Brewer's Trade: the bottles delivered to Dun Garok, then
	// the hops sack).
	codex["quests"]["7014"] = json!({ "id": 7014, "title": "Brewer's Trade", "level": 18, "minLevel": 15, "faction": "A", "races": null, "classes": null,
		"start": { "npc": [5008], "object": [], "item": [] }, "end": { "npc": [5008], "object": [] },
		"objectives": [
			{ "type": "event", "count": 1, "text": "Bottles delivered" },
			{ "type": "kill", "id": 5014, "count": 1, "text": "Marsh Creeper" }
		], "pre": [], "preAny": [], "zone": home, "rewards": [], "choices": [] });
	// #4270: Powering the Pylons with what the Codex reads from our public mechanics: each pylon is a use of the
	// Pylon Parts, which spends four Mana Crystals gathered from the Mana Rifts with the Mana Sieve (an item
	// objective) first.
	codex["npcs"]["5017"] = json!({ "id": 5017, "name": "Mana Rift", "level": 1, "levelMax": 1, "faction": null, "rare": false, "elite": false, "boss": false, "instance": null, "roles": [],
		"spawns": [{ "map": home, "x": 45, "y": 45, "f": "e" }, { "map": home, "x": 60, "y": 35, "f": "e" }] });
	codex["npcs"]["5018"] = json!({ "id": 5018, "name": "Sieve Keeper", "level": 20, "levelMax": 20, "faction": null, "rare": false, "elite": false, "boss": false, "instance": null, "roles": [],
		"spawns": [{ "map": home, "x": 50, "y": 80, "f": "e" }] });
	for (id, name) in [(8022, "Mana Sieve"), (8023, "Mana Crystal"), (8024, "Pylon Parts")] {
		codex["items"][id.to_string().as_str()] = json!({ "id": id, "name": name, "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [] });
	}
	codex["items"]["8022"]["sources"] = json!([{ "type": "drop", "npc": 5018, "chance": 100 }]);
	let reagent = json!({ "item": 8023, "count": 4, "npc": 5017 });
	codex["quests"]["7015"] = json!({ "id": 7015, "title": "Mana for the Pylons", "level": 18, "minLevel": 15, "faction": "A", "races": null, "classes": null,
		"start": { "npc": [5008], "object": [], "item": [] }, "end": { "npc": [5008], "object": [] },
		"objectives": [
			{ "type": "item", "id": 8022, "count": 1, "text": "Mana Sieve" },
			{ "type": "event", "count": 1, "text": "Western pylon repaired", "map": home, "x": 40, "y": 40, "f": "e", "useItem": 8024, "reagent": reagent },
			{ "type": "event", "count": 1, "text": "Eastern pylon repaired", "map": home, "x": 70, "y": 30, "f": "e", "useItem": 8024, "reagent": reagent }
		], "pre": [], "preAny": [], "zone": home, "rewards": [], "choices": [] });
	// #4351: Fire Plume Forged with what the Codex reads from our public mechanics: the mold forges the key (an item
	// objective, from the Sieve Keeper here) and uses up two bars on the way, which no objective names (`needs`).
	for (id, name) in [(8025, "Forge Bar"), (8026, "Unfinished Key")] {
		codex["items"][id.to_string().as_str()] = json!({ "id": id, "name": name, "quality": 1, "kind": "item", "spell": null, "reqLevel": null, "sources": [] });
	}
	codex["items"]["8026"]["sources"] = json!([{ "type": "drop", "npc": 5018, "chance": 100 }]);
	codex["quests"]["7016"] = json!({ "id": 7016, "title": "Forged at the Lake", "level": 18, "minLevel": 15, "faction": "A", "races": null, "classes": null,
		"start": { "npc": [5008], "object": [], "item": [] }, "end": { "npc": [5008], "object": [] },
		"objectives": [{ "type": "item", "id": 8026, "count": 1, "text": "Unfinished Key" }],
		"needs": [{ "item": 8025, "count": 2 }],
		"pre": [], "preAny": [], "zone": home, "rewards": [], "choices": [] });
	let mut frames: Vec<(i64, Value)> = codex["frames"].as_object().unwrap().iter().map(|(k, f)| (k.parse::<i64>().unwrap(), f.clone())).collect();
	frames.sort_by_key(|(id, _)| *id);
	let maps = frames
		.iter()
		.map(|(id, f)| {
			format!(
				"w.addMap({id}, {{ name = {}, c = {}, left = {}, right = {}, top = {}, bottom = {} }})",
				serde_json::to_string(&codex["zones"][id.to_string().as_str()]["name"]).unwrap(),
				num(&f["c"]),
				num(&f["left"]),
				num(&f["right"]),
				num(&f["top"]),
				num(&f["bottom"])
			)
		})
		.collect::<Vec<_>>()
		.join("\n");
	edit(&mut codex);
	let pack = write_codex_pack(&codex, &CodexOpts::default());
	Ctx { codex, home, maps, pack }
}

/// The `before` of a run: the codex pack, the maps, then `tail`.
fn world(c: &Ctx, tail: &str) -> String {
	format!("{}\nlocal w = stub.world\n{}\n", c.pack.stub_lua, c.maps) + tail
}

#[test]
fn quest_menu_starts_a_guide_or_opens_search_when_lookup_is_disabled() {
	let c = ctx();
	let r = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)", c.home))
			+ r#"
questMenus = {}
Menu = { ModifyMenu = function(tag, build) questMenus[tag] = build end }
"#,
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local function questButtons()
	local buttons = {}
	questMenus.MENU_QUEST_MAP_LOG_TITLE({ questID = 7009 }, {
		QueueDivider = function() end,
		CreateButton = function(_, label, action) buttons[label] = action end,
	})
	return buttons
end
local label = "Polestar: Start quest guide"
local start = questButtons()[label]
start()
local active = Polestar.Engine.GetGuide().id
Polestar.Set("lookup.enabled", false)
assert(questButtons()[label] == nil)
Polestar.Compat.GetQuestTitle = function() return "Taming the Beast" end
start()
emit({ active = active, after = Polestar.Engine.GetGuide().id,
	shown = PolestarPicker:IsShown(), query = Polestar.UI.Picker.Query() })
"#
		.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(r["active"], "lookup/quest/7009");
	assert_eq!(r["after"], r["active"]);
	assert_eq!(r["shown"], true);
	assert_eq!(r["query"], "Taming the Beast");
}

const PLAY: &str = r#"
stub.login()
local id, why = Polestar.Lookup.Guide(@KIND@, @ID@, @INDEX@)
local g = id and Polestar.Guides.Get(id)
local steps = {}
if g then
	for i, s in ipairs(g.steps) do
		local verbs = {}
		for j, goal in ipairs(s.goals) do verbs[j] = goal.t end
		steps[i] = { title = s.title, goals = table.concat(verbs, " ") }
	end
end
emit({ id = id or false, why = why or false, active = Polestar.Engine.GetGuide() and Polestar.Engine.GetGuide().id or false, steps = steps })
stub.advance(0.6)
"#;

// Builds and opens the guide, describes it, then plays it to the end. A mount is built only from a
// source picked on its Lookup page (Lookup.Guide builds none from its best source): its first, ranked.
fn play(c: &Ctx, kind: &str, id: &Value, level: i64, setup: &str) -> (Value, Value) {
	let index = if kind == "mount" { "1" } else { "nil" };
	let mut out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(c, &format!("w.level = {level}\nw.moveTo({}, 50, 50)\n{setup}", c.home)),
		addons: vec!["Polestar".into()],
		script: PLAY.replace("@KIND@", &lua_value(&json!(kind))).replace("@ID@", &lua_value(id)).replace("@INDEX@", index) + SIMULATE.as_str(),
		..Default::default()
	});
	let built = out.remove(0);
	let run = out.remove(0);
	(built, run)
}

fn assert_plays(c: &Ctx, kind: &str, id: impl Into<Value>, steps: Value, setup: &str) {
	let id: Value = id.into();
	let (built, out) = play(c, kind, &id, 20, setup);
	let gid = format!("lookup/{kind}/{}", js_str(&id));
	assert_eq!(json!({ "id": built["id"], "active": built["active"] }), json!({ "id": gid, "active": gid }), "guide built ({})", js_str(&built["why"]));
	assert_eq!(built["steps"], steps);
	assert!(!truthy(&out["stuck"]), "stuck: {}", out["stuck"]);
	assert_eq!(out["done"], true);
	assert_eq!(out["missing"], json!({}), "every accept and turn-in has a location");
	assert_eq!(out["visited"], steps.as_array().unwrap().len() as i64);
}

#[test]
fn a_vendor_mount_go_to_the_vendor_and_buy_it() {
	let c = ctx();
	assert_plays(&c, "mount", 8000, json!([{ "title": "Mira Saddler", "goals": "goto buy" }]), "");
}

#[test]
fn held_ankh_lookup_waits_for_a_purchase_at_keldric_boucher() {
	// Forever Codex records for the reported item, vendor and Stormwind frame.
	let mut codex = fixture("lookup.json");
	codex["items"]["17030"] = json!({ "id": 17030, "name": "Ankh", "kind": "item", "quality": 1,
		"sources": [{ "type": "vendor", "npc": 1257, "cost": 2000 }] });
	codex["npcs"]["1257"] = json!({ "id": 1257, "name": "Keldric Boucher", "level": 30, "faction": "A", "roles": ["vendor"],
		"spawns": [{ "map": 1453, "x": 62.8, "y": 75.03, "z": 96.2 }] });
	codex["frames"]["1453"] = json!({ "c": 0, "left": 1380.971, "right": 36.701, "top": -8278.851, "bottom": -9175.205 });
	codex["zones"]["1453"] = json!({ "id": 1453, "name": "Stormwind City" });
	let pack = write_codex_pack(&codex, &CodexOpts::default());
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: pack.stub_lua.clone()
			+ r#"
local w = stub.world
w.addMap(1453, { name = "Stormwind City", c = 0, left = 1380.971, right = 36.701, top = -8278.851, bottom = -9175.205 })
w.moveTo(1453, 62.33, 70.65)
w.items[17030] = 1
"#,
		addons: vec!["Polestar".into()],
		script: [
			TEST_PACK,
			r#"
stub.login()
local P, w = Polestar, stub.world
local E = P.Engine
local id = assert(P.Lookup.Guide("item", 17030))
local function status()
	stub.advance(0.6)
	local goals = E.GetStepView(1).goals
	return { goals[1].status, goals[2].status, E.GetStepIndex() ~= nil }
end
local r = { reported = status() }
w.moveTo(1453, 62.8, 75.03, 96.2)
r.arrived = status()
w.merchant(1257, { goods = { 17030 } })
r.open = status()
w.close()
stub.advance(2.1)
w.addItem(17030, 1)
r.afterGrace = status()
w.merchant(5001) -- a vendor from the fixture that sells no Ankh
w.addItem(17030, 1)
r.wrong = status()
w.close()
w.merchant(5001, { goods = { 17030 } }) -- another vendor that sells Ankh
w.close()
stub.advance(0.5)
w.addItem(17030, 1) -- the purchase lands after the window closed
r.bought = status()
w.close()
w.removeItem(17030)
E.SetGuide(id)
r.again = status()
assert(P.RegisterGuide({ id = "test/ankh", pack = "test", title = "Ankh", steps = {
	{ goals = { { t = "buy", item = 17030, itemName = "Ankh", count = 1 } } },
} }))
w.addItem(17030, 1)
assert(E.SetGuide("test/ankh"))
r.handwritten = E.GetStepView(1).goals[1].status
emit(r)
"#,
		]
		.join("\n"),
		..Default::default()
	})
	.remove(0);
	assert_eq!(
		out,
		json!({
			"reported": ["active", "active", true], "arrived": ["done", "active", true],
			"open": ["done", "active", true], "afterGrace": ["done", "active", true], "wrong": ["done", "active", true],
			"bought": ["done", "done", false], "again": ["done", "done", false], "handwritten": "done"
		})
	);
}

#[test]
fn a_drop_go_to_the_mob_kill_it_loot_the_item() {
	let c = ctx();
	assert_plays(&c, "item", 8004, json!([{ "title": "Bristle Boar", "goals": "goto kill collect" }]), "");
}

// Plays `script` on the drop Lookup guide for 8004 with one copy already held; `done()` reads its collect goal.
fn held_drop_run(script: &str) -> Value {
	let c = ctx();
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.moveTo({}, 50, 50)\nw.items[8004] = 1", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local w, E = stub.world, Polestar.Engine
assert(Polestar.Lookup.Guide("item", 8004))
local function done()
	stub.advance(0.6)
	return E.GetStepView(1).goals[3].status == "done"
end
"#
		.to_string()
			+ script,
		..Default::default()
	})
	.remove(0)
}

#[test]
fn held_drop_lookup_waits_for_an_increase_while_looting() {
	let out = held_drop_run(
		r#"
local r = { held = done() }
w.addItem(8004, 1)
r.outside = done()
stub.fire("LOOT_OPENED")
r.open = done()
stub.fire("LOOT_CLOSED")
stub.advance(2.1)
w.addItem(8004, 1)
r.afterGrace = done()
stub.fire("LOOT_OPENED")
w.addItem(8004, 1)
stub.fire("LOOT_CLOSED")
r.looted = done()
emit(r)
"#,
	);
	assert_eq!(out, json!({ "held": false, "outside": false, "open": false, "afterGrace": false, "looted": true }));
}

#[test]
fn held_drop_lookup_counts_loot_that_lands_after_the_window_closes() {
	let out = held_drop_run(
		r#"
stub.fire("LOOT_OPENED")
stub.fire("LOOT_CLOSED")
stub.advance(0.5)
w.addItem(8004, 1)
emit({ trailing = done() })
"#,
	);
	assert_eq!(out, json!({ "trailing": true }));
}

#[test]
fn held_drop_lookup_counts_fast_loot_taken_before_the_window_opens() {
	let out = held_drop_run(
		r#"
stub.fire("LOOT_READY", true)
w.addItem(8004, 1)
stub.fire("LOOT_OPENED")
stub.fire("LOOT_CLOSED")
emit({ fastLoot = done() })
"#,
	);
	assert_eq!(out, json!({ "fastLoot": true }));
}

#[test]
fn a_treasure_go_to_the_chest_and_loot_it() {
	let c = ctx();
	assert_plays(&c, "item", 8009, json!([{ "title": "Weathered Chest", "goals": "goto interact collect" }]), "");
}

#[test]
fn a_dungeon_drop_the_entrance_first_then_the_boss() {
	let c = ctx();
	assert_plays(
		&c,
		"item",
		8008,
		json!([
			{ "title": "Ashen Crypt", "goals": "goto" },
			{ "title": "Lord Ashcroft", "goals": "kill collect" },
		]),
		"",
	);
}

#[test]
fn a_quest_reward_every_prerequisite_one_of_the_any_of_ones_this_character_can_take_then_the_quest() {
	let c = ctx();
	assert_plays(
		&c,
		"item",
		8001,
		json!([
			{ "title": "Trouble in the Vale", "goals": "accept kill collect turnin" },
			{ "title": "Alliance Errand", "goals": "accept turnin" },
			{ "title": "The Saddler's Request", "goals": "accept interact complete turnin collect" },
		]),
		"",
	);
	// Finished prerequisites are left out.
	assert_plays(
		&c,
		"item",
		8001,
		json!([
			{ "title": "Alliance Errand", "goals": "accept turnin" },
			{ "title": "The Saddler's Request", "goals": "accept interact complete turnin collect" },
		]),
		"w.complete({ 7001 })",
	);
}

#[test]
fn a_quest_reward_waits_with_its_skipped_chain_4505() {
	let c = ctx();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)\nw.complete({{ 7004 }})", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
assert(Polestar.Lookup.Guide("item", 8001))
local E = Polestar.Engine
E.SkipQuest(7001)
stub.advance(0.5)
local function reward()
	local step = E.GetStepView(#E.GetGuide().steps)
	local goal = step.goals[#step.goals]
	return { goal.status, goal.unavailable or false, goal.skippedWith or false }
end
emit({
	reward = reward(),
	live = E.GetLiveStep() or false, waypoint = E.GetWaypoint() ~= nil,
})
stub.world.onQuest(7002, {}, "The Saddler's Request")
stub.fire("QUEST_LOG_UPDATE")
stub.advance(0.5)
emit(reward())
E.SkipQuest(7002)
emit(reward())
E.SkipQuest(7002, false)
stub.world.complete({ 7002 }) -- Turned in for a different choice, with no gloves in the bags.
stub.fire("QUEST_LOG_UPDATE")
stub.advance(0.5)
emit(reward())"#
			.into(),
		..Default::default()
	});
	assert_eq!(out[0]["reward"], json!(["skipped", "pre", "Trouble in the Vale"]), "reward availability: {}", out[0]["reward"]);
	assert_eq!(out[0]["live"], false);
	assert_eq!(out[0]["waypoint"], false);
	assert_eq!(out[1][1], false, "the reward is available with the quest in the log");
	assert_eq!(out[2], json!(["skipped", "skipped", false]), "skipping the awarding quest wins");
	assert_eq!(out[3], json!(["active", false, false]), "turning the quest in does not give the item");
}

#[test]
fn a_reward_left_out_with_its_quest_is_explained_at_the_end_4505() {
	let c = ctx();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)\nw.complete({{ 7004 }})", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local id = assert(Polestar.Lookup.Guide("item", 8001))
local E = Polestar.Engine
E.SkipQuest(7001)
stub.advance(0.5)
local last = #E.GetGuide().steps
local empty = Polestar.UI.GuideFrame.parts.empty
emit({
	step = E.GetStepView(last).status, state = E.GetGuideState(id),
	alone = E.LeftOutHere(last, true)[1] or false, here = E.LeftOutHere(last)[1] or false,
	report = table.concat(Polestar.UI.Report.Details().lines, "\n"),
	title = empty:IsShown() and empty.Title:GetText() or false,
	text = empty:IsShown() and empty.Text:GetText() or false,
})
local button = empty.Primary:IsShown() and empty.Primary
local label = button and button.Label:GetText() or false
if label == "Unskip it" then stub.RunScript(button, "OnClick", "LeftButton") end
stub.advance(0.5)
emit({ label = label, skipped = E.IsQuestSkipped(7001), live = E.GetLiveStep() or false })
stub.world.complete({ 7001, 7002 })
stub.fire("QUEST_LOG_UPDATE")
stub.advance(0.5)
local step = E.GetStepView(last)
emit({ reward = step.goals[#step.goals].status, live = E.GetLiveStep() or false, last = last })"#
			.into(),
		..Default::default()
	});
	let skipped = &out[0];
	assert_eq!(skipped["step"], "skipped", "the passed reward step was not done");
	assert_eq!(skipped["state"], "started", "the guide did not complete");
	let why = "Left out because you skipped “Trouble in the Vale”";
	for row in [&skipped["alone"], &skipped["here"]] {
		assert_eq!(row["quest"], 7002);
		assert_eq!(row["title"], "The Saddler's Request");
		assert_eq!(row["kind"], "pre");
		assert_eq!(row["text"], why);
		assert_eq!(row["fix"]["kind"], "unskip", "the skipped root must be actionable");
		assert_eq!(row["fix"]["quest"], 7001);
	}
	let report = skipped["report"].as_str().unwrap();
	assert!(report.contains(&format!("Left out here: The Saddler's Request (7002) · {why}")), "{report}");
	assert!(!report.contains("the guide is complete"), "{report}");
	assert!(!report.contains("Unskip it"), "{report}");
	assert_eq!(skipped["title"], "Left out here");
	assert_eq!(skipped["text"], format!("The Saddler's Request\n{why}"));
	assert_eq!(out[1], json!({"label": "Unskip it", "skipped": false, "live": 1}));
	assert_eq!(out[2]["reward"], "active");
	assert_eq!(out[2]["live"], out[2]["last"]);
}

#[test]
fn the_step_browser_brings_back_the_prerequisite_step_of_a_left_out_reward_4505() {
	let c = ctx();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)\nw.complete({{ 7004 }})", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local id = assert(Polestar.Lookup.Guide("item", 8001))
local E, SL = Polestar.Engine, Polestar.UI.StepList
E.SkipQuest(7010) -- An unrelated skip belongs to another quest.
local first = assert(E.Skip())
stub.advance(0.5)
local last = #E.GetGuide().steps
local row = E.LeftOutHere(last, true)[1]
SL.Toggle(true)
local card = SL.rowOf[last]
local label
for _, g in ipairs(card and card.G or {}) do
	if g.Unskip:IsShown() then
		label = g.Unskip.Label:GetText()
		stub.RunScript(g.Unskip, "OnClick", "LeftButton")
		break
	end
end
stub.advance(0.5)
emit({ fix = row and row.fix, label = label, live = E.GetLiveStep() or false, first = first,
	stillSkipped = (Polestar.CharState().skipped[id] or {})[first] == true, otherSkip = E.IsQuestSkipped(7010) })"#
			.into(),
		..Default::default()
	});
	let out = &out[0];
	assert_eq!(out["fix"]["kind"], "unskip", "the skipped prerequisite step must be actionable");
	assert_eq!(out["fix"]["quest"], 7001);
	assert_eq!(out["label"], "Unskip it");
	assert_eq!(out["live"], out["first"]);
	assert_eq!(out["stillSkipped"], false);
	assert_eq!(out["otherSkip"], true);
}

#[test]
fn an_event_objective_explore_report_is_placed_where_the_data_puts_it_not_at_the_giver_515() {
	let c = ctx();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local id = Polestar.Lookup.Guide("item", 8001)
for _, s in ipairs(Polestar.Guides.Get(id).steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "complete" and g.quest == 7002 then emit({ map = g.map or false, x = g.x or false, y = g.y or false, f = g.f or false }) end
	end
end"#
			.into(),
		..Default::default()
	});
	assert_eq!(out[0], json!({ "map": c.codex["quests"]["7002"]["objectives"][1]["map"].clone(), "x": 66, "y": 40, "f": "e" }));
}

#[test]
fn a_beast_to_tame_taming_the_beast_reads_tame_not_kill_and_still_plays_565() {
	let c = ctx();
	assert_plays(&c, "quest", 7009, json!([{ "title": "Taming the Beast", "goals": "accept kill turnin" }]), "");
	let texts = |quest: i64| {
		json!(emitted(&RunAddon {
			stubs: vec!["stub_world.lua"],
			before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)", c.home)),
			addons: vec!["Polestar".into()],
			script: r#"
stub.login()
Polestar.Lookup.Guide("quest", @QUEST@)
local view = Polestar.Engine.GetStepView(1)
for _, g in ipairs(view.goals) do
	if g.t == "kill" then emit(g.text) end
end"#
				.replace("@QUEST@", &quest.to_string()),
			..Default::default()
		}))
	};
	assert_eq!(texts(7009), json!(["Tame Bristle Boar"]));
	assert_eq!(texts(7001), json!(["Kill Kobold Digger"]), "a plain kill objective still reads \"Kill\"");
}

#[test]
fn a_craft_learn_the_profession_at_its_trainer_skill_up_learn_the_recipe_craft() {
	let c = ctx();
	assert_plays(&c, "item", 8005, json!([{ "title": "Tailoring", "goals": "train skill learn craft" }]), "");
	assert_plays(&c, "item", 8005, json!([{ "title": "Tailoring", "goals": "learn craft" }]), r#"w.learnSkill(197, "Tailoring", 120, 150)"#);
}

#[test]
fn held_craft_lookup_requires_the_matching_cast_to_succeed() {
	let c = ctx();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.moveTo({}, 50, 50)\nw.learnSkill(197, 'Tailoring', 120, 150)\nw.learnSpell(9601)\nw.items[8005] = 1", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local w, E = stub.world, Polestar.Engine
assert(Polestar.Lookup.Guide("item", 8005))
local function done()
	stub.advance(0.6)
	return E.GetStepView(1).goals[1].status == "done"
end
local r = { held = done() }
w.cast(9601)
r.noStart = done()
stub.fire("UNIT_SPELLCAST_START", "player", "first", 9601)
w.addItem(8005, 1)
r.pending = done()
stub.fire("UNIT_SPELLCAST_INTERRUPTED", "player", "first", 9601)
r.interrupted = done()
stub.fire("UNIT_SPELLCAST_START", "player", "second", 9601)
stub.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "second", 9601)
r.noItem = done()
stub.fire("UNIT_SPELLCAST_START", "player", "third", 9601)
w.addItem(8005, 1)
stub.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "different", 9601)
r.wrongCast = done()
stub.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "third", 9601)
r.crafted = done()
emit(r)
"#
		.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out, json!({ "held": false, "noStart": false, "pending": false, "interrupted": false, "noItem": false, "wrongCast": false, "crafted": true }));
}

#[test]
fn held_gift_lookup_only_counts_the_giver_and_its_close_grace() {
	let c = ctx();
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.moveTo({}, 50, 50)\nw.items[8004] = 1", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local P, w = Polestar, stub.world
assert(P.Codex.Load())
P.Codex.Item(8004).sources = {{ type = "gift", npc = 5008 }}
assert(P.Lookup.Guide("item", 8004))
local function done()
	stub.advance(0.6)
	return P.Engine.GetStepView(1).goals[3].status == "done"
end
local r = { held = done() }
w.gossip(5009)
w.addItem(8004, 1)
r.wrongNpc = done()
w.close()
w.gossip(5008)
r.open = done()
w.close()
stub.advance(2.1)
w.addItem(8004, 1)
r.expired = done()
w.gossip(5008)
w.close()
stub.advance(0.5)
w.addItem(8004, 1)
r.given = done()
emit(r)
"#
		.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out, json!({ "held": false, "wrongNpc": false, "open": false, "expired": false, "given": true }));
}

// #2326 (Stompsville, Zul'Farrak's pick-up guide): Screecher Spirits read "Kill Screecher Spirit", though the spirit
// rises only from Yeh'kinya's Bramble used on a dead Vale Screecher, and it is spoken to, never killed. A target the
// Codex says an item calls up (summonItem) is the item's use, then a talk when it is friendly; the step says so.
// #2578 (Zack): the use line's target button had only the spirit; it targets and leads to the creature the item is
// used on (summonOn: the Vale Screechers).
#[test]
fn a_target_an_item_calls_up_use_the_item_on_its_creature_then_speak_to_it_2326_2578() {
	let c = ctx();
	assert_plays(&c, "quest", 7011, json!([{ "title": "Spirits of the Vale", "goals": "accept use talk turnin" }]), "");
	let got = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)\n", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"stub.login()
			local id = Polestar.Lookup.Guide("quest", 7011)
			local step = Polestar.Guides.Get(id).steps[1]
			local use = step.goals[2]
			emit({ note = step.note or false, npc = use.npc or false, target = use.target or false, from = use.fromNpcs and use.fromNpcs[1].npcName or false, x = use.x or false, y = use.y or false })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert!(got["note"].as_str().unwrap_or("").contains("Vale Spirit: use Spirit Bramble to call it up."), "{got}");
	assert_eq!(
		(got["npc"].as_f64(), &got["target"], &got["from"], got["x"].as_f64(), got["y"].as_f64()),
		(Some(5016.0), &json!("Vale Prowler"), &json!("Vale Prowler"), Some(70.0), Some(20.0)),
		"the use line targets the Vale Prowler, at its spawn: {got}"
	);
}

// #2714 (Unholy, Razorfen Downs' pick-up guide): Powering the Pylons' pylons take mana gathered with the Mana Sieve
// first, which no objective says; the step said nothing about it. The Codex's `how` (our public mechanics) is the
// step's note.
#[test]
fn a_quest_s_how_is_its_step_s_note_2714() {
	let c = ctx();
	let got = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)\n", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"stub.login()
			local id = Polestar.Lookup.Guide("quest", 7012)
			emit({ note = Polestar.Guides.Get(id).steps[1].note or false })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(got["note"], json!("Gather mana with the Mana Sieve first; then use Repair and Recharge Pylon at the pylon."));
}

// #3054 (H1ghSyst3m, Brewer's Trade): the bottles are delivered to Dun Garok first, then the hops sack is had, but the
// page put the delivery (an event objective with no place) after the sack. The shared `complete` keeps the first
// event's order among the objectives.
#[test]
fn an_unplaced_event_keeps_its_order_among_the_objectives_3054() {
	let c = ctx();
	let got = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)\n", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"stub.login()
			local id = Polestar.Lookup.Guide("quest", 7014)
			local kinds = {}
			for _, g in ipairs(Polestar.Guides.Get(id).steps[1].goals) do kinds[#kinds + 1] = g.t end
			emit({ kinds = table.concat(kinds, " ") })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(got["kinds"], json!("accept complete kill turnin"), "the delivery before the kill");
}

// #2833 (Shizo, Powering the Pylons): the quest's two pylons are event objectives, which shared one `complete` at the
// first one's place, so the arrow stayed on the western pylon after it was repaired. With two or more placed events,
// each is a goal at its place, read by its quest-log line, and the arrow moves on as each line ticks.
#[test]
fn a_quest_with_two_placed_events_has_a_goal_at_each_and_moves_on_as_each_ticks_2833() {
	let c = ctx();
	let got = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)\n", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"stub.login()
			local E, w = Polestar.Engine, stub.world
			local id = Polestar.Lookup.Guide("quest", 7013)
			local step = Polestar.Guides.Get(id).steps[1]
			local goals = {}
			for _, g in ipairs(step.goals) do goals[#goals + 1] = { t = g.t, oi = g.oi or false, logLine = g.logLine or false, x = g.x or false, y = g.y or false } end
			w.accept(7013, { { text = "Western pylon repaired: 0/1", required = 1 }, { text = "Eastern pylon repaired: 0/1", required = 1 } }); stub.advance(0.6)
			local function states() local out = {} for i, v in ipairs(E.GetStepView(1).goals) do out[i] = v.status end return out end
			local before = states()
			w.progress(7013, 1, 1); stub.advance(0.6)
			emit({ goals = goals, before = before, after = states() })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(
		got["goals"],
		json!([
			{ "t": "accept", "oi": false, "logLine": false, "x": got["goals"][0]["x"], "y": got["goals"][0]["y"] },
			{ "t": "kill", "oi": 1, "logLine": true, "x": 40, "y": 40 },
			{ "t": "kill", "oi": 2, "logLine": true, "x": 70, "y": 30 },
			{ "t": "turnin", "oi": false, "logLine": false, "x": got["goals"][3]["x"], "y": got["goals"][3]["y"] }
		]),
		"a goal at each pylon, by its quest-log line"
	);
	assert_eq!(got["before"][1], json!("active"), "the western pylon first: {}", got["before"]);
	assert_eq!(got["after"][1], json!("done"), "{}", got["after"]);
	assert_eq!(got["after"][2], json!("active"), "then the eastern one: {}", got["after"]);
}

// #4270 (imp, Maraudon's pick-up guide): Powering the Pylons never said to gather the four Coalesced Mana Crystals
// each pylon's repair takes, and the arrow toured the pylons from wherever the player stood, the far one first. With
// the Codex's use and reagent, each pylon is a use of the Pylon Parts with a gather of four crystals before it, from
// the rifts: the Sieve first, then the crystals, then the western pylon, crystals again (the repair spent them),
// then the eastern one, in the quest log's order, even standing beside the eastern pylon.
#[test]
fn each_pylon_gathers_the_crystals_its_repair_spends_then_uses_the_parts_in_the_log_s_order_4270() {
	let c = ctx();
	let got = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.level = 20\nw.moveTo({}, 70, 31)\n", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"stub.login()
			local E, w = Polestar.Engine, stub.world
			local id = Polestar.Lookup.Guide("quest", 7015)
			local step = Polestar.Guides.Get(id).steps[1]
			local goals = {}
			for _, g in ipairs(step.goals) do
				goals[#goals + 1] = table.concat({ g.t, tostring(g.item or ""), tostring(g.count or ""), tostring(g.oi or ""), tostring(g.npc or "") }, " ")
			end
			w.accept(7015, { { text = "Mana Sieve: 0/1", required = 1 }, { text = "Western pylon repaired: 0/1", required = 1 }, { text = "Eastern pylon repaired: 0/1", required = 1 } }); stub.advance(0.6)
			local function now() return E.GetStepView(1).current or false end
			local trail = { now() }
			w.addItem(8022, 1); w.progress(7015, 1, 1); stub.advance(0.6)
			trail[#trail + 1] = now()
			w.addItem(8023, 4); stub.advance(0.6)
			trail[#trail + 1] = now()
			w.removeItem(8023); w.progress(7015, 2, 1); stub.advance(0.6)
			trail[#trail + 1] = now()
			w.addItem(8023, 4); stub.advance(0.6)
			trail[#trail + 1] = now()
			emit({ goals = goals, trail = trail })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(
		got["goals"],
		json!(["accept    5008", "collect 8022 1 1 ", "collect 8023 4  5017", "use 8024 1 2 ", "collect 8023 4  5017", "use 8024 1 3 ", "turnin    5008"]),
		"a gather of four crystals from the rifts before each pylon's use"
	);
	assert_eq!(got["trail"], json!([2, 3, 4, 5, 6]), "Sieve, crystals, western pylon, crystals again, eastern pylon: {}", got["trail"]);
}

// #4351 (Aireil, The Key to Scholomance): Fire Plume Forged's 2 Thorium Bars were only in the step's tip, so a player
// who read it at the lava lake had to go back for them. What the Codex says the work needs is a line of its own
// right after the accept, before the key: the arrow waits there until the bags hold both, and the line stays done
// once the mold has used them up and the quest is ready to hand in, also in a guide opened only then.
#[test]
fn what_a_quest_s_work_needs_is_a_line_of_its_own_before_the_trip_and_stays_done_once_used_up_4351() {
	let c = ctx();
	let script = r#"stub.login()
		local E, w = Polestar.Engine, stub.world
		local id = Polestar.Lookup.Guide("quest", 7016)
		local step = Polestar.Guides.Get(id).steps[1]
		local goals = {}
		for _, g in ipairs(step.goals) do
			goals[#goals + 1] = table.concat({ g.t, tostring(g.item or ""), tostring(g.count or ""), tostring(g.oi or ""), tostring(g.needFor or "") }, " ")
		end
		local function now()
			local v = E.GetStepView(1)
			return { v.current or false, v.goals[2].status, (v.goals[2].text or "") .. " " .. tostring(v.goals[2].detail) }
		end
		local trail = {}
		@PLAY@
		emit({ goals = goals, trail = trail })"#;
	let run = |before: &str, play: &str| {
		emitted(&RunAddon {
			stubs: vec!["stub_world.lua"],
			before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 52)\n{before}", c.home)),
			addons: vec!["Polestar".into()],
			script: script.replace("@PLAY@", play),
			..Default::default()
		})
		.remove(0)
	};
	let got = run(
		"",
		r#"w.accept(7016, { { text = "Unfinished Key: 0/1", required = 1 } }); stub.advance(0.6)
		trail[#trail + 1] = now()
		w.addItem(8025, 2); stub.advance(0.6)
		trail[#trail + 1] = now()
		w.removeItem(8025); w.addItem(8026, 1); w.progress(7016, 1, 1); stub.advance(0.6)
		trail[#trail + 1] = now()"#,
	);
	assert_eq!(got["goals"], json!(["accept    ", "collect 8025 2  7016", "collect 8026 1 1 ", "turnin    "]), "the bars right after the accept, before the key");
	let t = &got["trail"];
	assert_eq!(t[0][0], json!(2), "the bars first: {t}");
	assert_eq!(t[0][1], json!("active"), "{t}");
	assert!(t[0][2].as_str().is_some_and(|s| s.contains("Forge Bar") && s.contains("Forged at the Lake")), "the bars, for the quest: {t}");
	assert_eq!([&t[1][0], &t[1][1]], [&json!(3), &json!("done")], "then the key: {t}");
	assert_eq!([&t[2][0], &t[2][1]], [&json!(4), &json!("done")], "the bars stay done once the key is had and they are used up: {t}");
	let ready = run(r#"w.onQuest(7016, { { text = "Unfinished Key: 1/1", required = 1, fulfilled = 1 } })"#, "stub.advance(0.6)\ntrail[#trail + 1] = now()");
	assert_eq!(ready["goals"], got["goals"], "the same lines for a quest already in the log");
	assert_eq!(ready["trail"][0][1], json!("done"), "opened with the quest ready, no bars in the bags: {}", ready["trail"]);
}

// #2505 (kaigltv, Hot Wolf Ribs): every recipe went to the profession trainer, though most are taught by a recipe
// item (Recipe: Hot Wolf Ribs is sold in Feralas and Desolace). A craft a recipe item teaches goes to that recipe's
// own best source first (its vendor here), then the profession's steps with the recipe's use; once the recipe is
// in the bags, the vendor step is left out.
#[test]
fn a_craft_a_recipe_item_teaches_buy_the_recipe_first_then_learn_and_craft_2505() {
	let c = ctx();
	assert_plays(
		&c,
		"item",
		8019,
		json!([
			{ "title": "Mira Saddler", "goals": "goto buy" },
			{ "title": "Tailoring", "goals": "train skill learn craft" },
		]),
		"",
	);
	assert_plays(&c, "item", 8019, json!([{ "title": "Tailoring", "goals": "train skill learn craft" }]), "w.addItem(8020, 1)");
}

#[test]
fn a_reputation_reward_reach_the_standing_then_buy_it_from_the_quartermaster() {
	let c = ctx();
	assert_plays(
		&c,
		"tabard",
		8006,
		json!([
			{ "title": "Vale Wardens", "goals": "rep" },
			{ "title": "Quartermaster Ilsa", "goals": "goto buy" },
		]),
		"",
	);
}

#[test]
fn a_vendor_item_behind_a_standing_or_a_skill_rank_reach_it_first_then_buy() {
	let c = ctx();
	assert_plays(
		&c,
		"mount",
		8016,
		json!([
			{ "title": "Vale Wardens", "goals": "rep" },
			{ "title": "Quartermaster Ilsa", "goals": "goto buy" },
		]),
		"",
	);
	assert_plays(
		&c,
		"recipe",
		8017,
		json!([
			{ "title": "Tailoring", "goals": "skill" },
			{ "title": "Mira Saddler", "goals": "goto buy" },
		]),
		r#"w.learnSkill(197, "Tailoring", 60, 150)"#,
	);
}

#[test]
fn npc_quest_and_dungeon_lookups_lead_there() {
	let c = ctx();
	assert_plays(&c, "rare", 5011, json!([{ "title": "Gnash the Unseen", "goals": "goto kill" }]), "");
	assert_plays(&c, "quest", 7001, json!([{ "title": "Trouble in the Vale", "goals": "accept kill collect turnin" }]), "");
	assert_plays(&c, "instance", "ashen_crypt", json!([{ "title": "Ashen Crypt", "goals": "goto" }]), "");
}

// Tazul (#610): a Lookup quest step sent the arrow for a kill objective to the one spawn nearest the giver,
// with no other places to move on to, while most of the mobs were elsewhere. Its kill, collect and interact
// goals now carry every Codex spawn of the target as spawn areas (`spots`), as compiled guide goals do, so the
// arrow takes the place where the player is.
#[test]
fn tazul_s_report_610_a_lookup_quest_objective_lists_every_place_its_mob_spawns_and_the_arrow_takes_the_one_the_player_is_at() {
	let c = ctx();
	let tail = String::from("w.level = 20\n") + r#"w.onQuest(7010, { { text = "Marsh Creeper slain: 0/6", required = 6 } }, "Creepers in the Marsh")"# + &format!("\nw.moveTo({}, 21, 71)", c.home);
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &tail),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local id = Polestar.Lookup.Guide("quest", 7010)
local kill
for _, s in ipairs(Polestar.Guides.Get(id).steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "kill" and g.npc == 5014 then kill = g end
	end
end
stub.advance(0.6)
local p = Polestar.Engine.GetWaypoint()
local spots = {}
for i, s in ipairs(kill.spots or {}) do spots[i] = { x = s.x, y = s.y } end
emit({ x = kill.x, y = kill.y, spread = kill.spread or false, spots = spots, arrow = p and { kind = p.kind, x = p.x, y = p.y } or false })"#
			.into(),
		..Default::default()
	});
	let out = &out[0];
	assert_eq!(json!({ "x": out["x"], "y": out["y"] }), json!({ "x": 50, "y": 52 }), "the goal keeps the spawn nearest the giver as its point");
	let key = |v: &Value| format!("{},{}", js_str(&v["x"]), js_str(&v["y"]));
	// an empty Lua table comes back as {}
	let spots: Vec<Value> = out["spots"].as_array().cloned().unwrap_or_default();
	let mut got: Vec<String> = spots.iter().map(key).collect();
	got.sort();
	let mut want: Vec<String> = CREEPERS.iter().map(|(x, y)| format!("{x},{y}")).collect();
	want.sort();
	assert_eq!(got, want, "every place the mob spawns is a spot");
	assert_eq!(spots.first().map(key).unwrap_or_default(), "50,52", "the search starts at the goal point");
	assert_eq!(out["spread"], true, "places this far apart are searched one after another");
	assert_eq!(out["arrow"], json!({ "kind": "kill", "x": 20, "y": 70 }), "the arrow takes the place the player stands at");
}

// #4433: a Lookup quest's kill goal carries its NPC's side from the Codex record (`npcFaction`, as the guide
// compiler writes it), so the target button searches a friendly kill target by its plain name; a hostile one none.
#[test]
fn a_lookup_quest_kill_of_an_npc_friendly_to_a_side_carries_its_side_a_hostile_one_none_4433() {
	let mut sides = Vec::new();
	for faction in [json!("A"), json!("AH"), Value::Null] {
		let c = ctx_with(|codex| codex["npcs"]["5014"]["faction"] = faction);
		let tail = String::from("w.level = 20\n") + r#"w.onQuest(7010, { { text = "Marsh Creeper slain: 0/6", required = 6 } }, "Creepers in the Marsh")"#;
		let out = emitted(&RunAddon {
			stubs: vec!["stub_world.lua"],
			before: world(&c, &tail),
			addons: vec!["Polestar".into()],
			script: r#"
stub.login()
local id = Polestar.Lookup.Guide("quest", 7010)
local side = false
for _, s in ipairs(Polestar.Guides.Get(id).steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "kill" and g.npc == 5014 then side = g.npcFaction or "none" end
	end
end
emit(side)"#
				.into(),
			..Default::default()
		});
		sides.push(out[0].clone());
	}
	assert_eq!(sides, vec![json!("A"), json!("AH"), json!("none")]);
}

// #2363 and #2445 (Hydro, Shinzle: the Deadmines pick-up guide's A Dynamite Plan): "Collect Rough Dynamite" had
// no place and no word on where to get it, so the arrow stayed on the quest's giver. No mob or object gives Rough
// Dynamite: Engineering makes it, and players' recordings show it collected at Stormwind's auctioneers. A collect
// goal for an item nothing drops takes the objective's recorded place (where players get it), and the step says
// which profession makes it and that it can be bought at the Auction House.
#[test]
fn a_collect_goal_for_an_item_nothing_drops_goes_where_players_get_it_and_says_it_is_made_or_bought_2363() {
	let mut c = ctx();
	c.codex["quests"]["7030"] = json!({ "id": 7030, "title": "A Bolt Plan", "level": 18, "minLevel": 15, "faction": "A", "races": null, "classes": null,
		"start": { "npc": [5008], "object": [], "item": [] }, "end": { "npc": [5008], "object": [] },
		"objectives": [{ "type": "item", "id": 8005, "count": 10, "text": "Lyra's Bolt", "map": c.home, "x": 61, "y": 70, "f": "e" }],
		"pre": [], "preAny": [], "zone": c.home, "rewards": [], "choices": [] });
	c.pack = write_codex_pack(&c.codex, &CodexOpts::default());
	let tail = format!("w.level = 20\nw.moveTo({}, 50, 50)", c.home);
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &tail),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local id = Polestar.Lookup.Guide("quest", 7030)
for _, s in ipairs(Polestar.Guides.Get(id).steps) do
	for _, g in ipairs(s.goals) do
		if g.t == "collect" and g.item == 8005 then emit({ x = g.x or false, y = g.y or false, note = s.note or false }) end
	end
end"#
			.into(),
		..Default::default()
	});
	assert_eq!(json!({ "x": out[0]["x"], "y": out[0]["y"] }), json!({ "x": 61, "y": 70 }), "the place players get it: {}", out[0]);
	assert_eq!(out[0]["note"], "Lyra's Bolt: nothing drops it. It is made with Tailoring, or bought at the Auction House.");
}

// #1996 (swork1, Dwarf Warrior 26 at Menethil Harbor): the pick-up guide for The Greenwarden (463), a breadcrumb to
// Tramping Paws (276), sent him to First Mate Fitzsimmons with Tramping Paws done: the breadcrumb is closed for good,
// so Fitzsimmons no longer offers it. The Codex carries the quests that close a quest (`closedBy`, packed as `c`);
// the guide's accept passes with "No longer offered: you took …" once one is done or in the log.
#[test]
fn t_1996_a_pick_up_guide_s_accept_closed_by_a_quest_taken_or_done_says_so_and_passes() {
	let mut c = ctx();
	c.codex["quests"]["7010"]["closedBy"] = json!([7001]);
	c.pack = write_codex_pack(&c.codex, &CodexOpts::default());
	let run = |setup: &str| {
		emitted(&RunAddon {
			stubs: vec!["stub_world.lua"],
			before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)\n{setup}", c.home)),
			addons: vec!["Polestar".into()],
			script: r#"
stub.login()
local id = Polestar.Lookup.Guide("quest", 7010)
stub.advance(0.6)
local E = Polestar.Engine
local g = E.GetGuide().steps[1].goals[1]
local v = E.GetStepView(1).goals[1]
emit({ t = g.t, closedBy = g.closedBy or false, status = v.status, text = v.unavailableText or false })"#
				.into(),
			..Default::default()
		})
		.remove(0)
	};
	let closed = run("w.complete({ 7001 })");
	assert_eq!(closed, json!({ "t": "accept", "closedBy": [7001], "status": "skipped", "text": "No longer offered: you took \u{201c}Trouble in the Vale\u{201d}" }));
	let open = run("");
	assert_eq!(open["text"], json!(false), "{open}");
	assert_ne!(open["status"], json!("skipped"), "{open}");
}

// #2554: a quest's chain, from the real Codex pack. 9501 -> 9502 -> 9503 -> 9504, then two follow-ups (9505, 9506)
// and a Horde one (9507) that is not this character's. 9502 is done without 9501 (Forever lets some chains skip a
// step), 9503 is in the log and 9504 needs level 25: the chain marks 9501 skipped, counts the step from 9503 (the
// first quest neither done nor skipped), keeps the done and in-log states, says why 9504 waits, and lists the two
// Alliance follow-ups as branches. A quest with no prerequisite or follow-up has no chain. The quest tooltip's line
// says "Chain: 3 of 4", only with Lookup on and once the Codex is loaded (a hover never loads it), and follows the
// quests turned in.
#[test]
fn chain_progress_walks_back_through_prerequisites_and_forward_through_one_follow_up_marking_skipped_quests_2554() {
	let mut c = ctx();
	let quest = |id: i64, title: &str, faction: &str, min: i64, pre: Vec<i64>| {
		json!({ "id": id, "title": title, "level": min + 2, "minLevel": min, "faction": faction, "races": null, "classes": null,
			"start": { "npc": [5008], "object": [], "item": [] }, "end": { "npc": [5008], "object": [] },
			"objectives": [], "pre": pre, "preAny": [], "zone": c.home, "rewards": [], "choices": [] })
	};
	let add = [
		quest(9501, "Chain One", "A", 15, vec![]),
		quest(9502, "Chain Two", "A", 15, vec![9501]),
		quest(9503, "Chain Three", "A", 15, vec![9502]),
		quest(9504, "Chain Four", "A", 25, vec![9503]),
		quest(9505, "Branch East", "A", 25, vec![9504]),
		quest(9506, "Branch West", "A", 25, vec![9504]),
		quest(9507, "Branch Horde", "H", 25, vec![9504]),
	];
	for q in add {
		let id = q["id"].to_string();
		c.codex["quests"][id] = q;
	}
	c.pack = write_codex_pack(&c.codex, &CodexOpts::default());
	let tail = format!("w.level = 20\nw.moveTo({}, 50, 50)\nw.complete({{ 9502 }})\n", c.home) + r#"w.onQuest(9503, {}, "Chain Three")"#;
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &tail),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local LK = Polestar.Lookup
local cold = { tip = LK.ChainTooltipText(9503) or false, loaded = Polestar.Codex.IsLoaded() }
local ch = LK.ChainProgress(9503)
local quests = {}
for i, e in ipairs(ch.quests) do quests[i] = { e.id, e.state, e.why or false, e.skipped or false } end
local branches = {}
for i, b in ipairs(ch.branches or {}) do branches[i] = b.id end
table.sort(branches)
local tip = LK.ChainTooltipText(9503)
Polestar.Set("lookup.enabled", false)
local offTip = LK.ChainTooltipText(9503) or false
Polestar.Set("lookup.enabled", true)
for _, id in ipairs({ 9501, 9503, 9504 }) do stub.world.turnIn(id) end
stub.advance(0.3)
emit({ quests = quests, step = ch.step, total = ch.total, done = ch.done, branches = branches,
	fromFirst = #LK.ChainProgress(9501).quests, alone = LK.ChainProgress(7010) or false,
	cold = cold, tip = tip, offTip = offTip, allDone = LK.ChainTooltipText(9503), aloneTip = LK.ChainTooltipText(7010) or false })"#
			.into(),
		..Default::default()
	});
	let out = &out[0];
	assert_eq!(
		out["quests"],
		json!([[9501, "open", false, true], [9502, "done", false, false], [9503, "log", false, false], [9504, "later", "Requires level 25", false],]),
		"9501 was skipped: not done, though 9502 that needs it is"
	);
	assert_eq!(json!({ "step": out["step"], "total": out["total"], "done": out["done"] }), json!({ "step": 3, "total": 4, "done": false }), "the step is 9503: the skipped 9501 is not one to do");
	assert_eq!(out["branches"], json!([9505, 9506]), "the Horde follow-up is not this character's");
	assert_eq!(out["fromFirst"], 4, "the same line from its first quest");
	assert_eq!(out["alone"], false, "a quest standing alone has no chain");
	assert_eq!(out["cold"], json!({ "tip": false, "loaded": false }), "a tooltip never loads the Codex");
	assert_eq!(out["tip"], "Chain: 3 of 4");
	assert_eq!(out["offTip"], false, "no chain line with Lookup turned off");
	assert_eq!(out["allDone"], "Chain: this part finished", "the finished line still has follow-ups");
	assert_eq!(out["aloneTip"], false);
}

// Follow-ups have live states too. They stay outside the current part's
// progress count, and opening that part again reflects log, level and turn-ins.
#[test]
fn follow_up_quests_show_their_live_states_without_calling_a_finished_part_the_whole_chain() {
	let mut c = ctx();
	for (id, title, faction, min, pre) in
		[(9521, "First Part", "A", 15, vec![]), (9522, "Follow East", "A", 15, vec![9521]), (9523, "Follow West", "A", 25, vec![9521]), (9524, "Other Side", "H", 15, vec![9521])]
	{
		c.codex["quests"][id.to_string()] = json!({
			"id": id, "title": title, "level": min + 2, "minLevel": min, "faction": faction,
			"start": { "npc": [5008] }, "end": { "npc": [5008] }, "objectives": [],
			"pre": pre, "preAny": [], "zone": c.home, "rewards": [], "choices": []
		});
	}
	c.pack = write_codex_pack(&c.codex, &CodexOpts::default());
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)\nw.complete({{ 9521 }})", c.home)),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local LK = Polestar.Lookup
local function state()
	local ch = LK.ChainProgress(9521)
	local branches = {}
	for i, b in ipairs(ch.branches or {}) do branches[i] = { b.id, b.state, b.why or false } end
	table.sort(branches, function(a, b) return a[1] < b[1] end)
	return { total = ch.total, done = ch.done, branches = branches, tip = LK.ChainTooltipText(9521) }
end
local before = state()
w.onQuest(9522, {}, "Follow East")
local held = state()
stub.world.turnIn(9522)
w.level = 30
local after = state()
emit({ before = before, held = held, after = after })"#
			.into(),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["before"]["branches"], json!([[9522, "open", false], [9523, "later", "Requires level 25"]]));
	assert_eq!(out["held"]["branches"][0], json!([9522, "log", false]));
	assert_eq!(out["after"]["branches"], json!([[9522, "done", false], [9523, "open", false]]));
	for key in ["before", "held", "after"] {
		assert_eq!(out[key]["total"], 1, "only the current part is counted");
		assert_eq!(out[key]["done"], true, "that part is done");
		assert_eq!(out[key]["tip"], "Chain: this part finished");
	}
}

// A quest that needs two (`pre` 9511 and 9512): with 9512 done and 9511 not, 9511 is still needed, so it is not
// skipped and the step is 9511. Once 9513 is turned in without 9511, 9511 is skipped, nothing is left to do, and the
// line says the chain is finished with one skipped, not "all 3 done".
#[test]
fn a_quest_still_needed_by_a_later_one_is_not_skipped_and_a_chain_left_with_only_skipped_quests_says_so_2554() {
	let mut c = ctx();
	let quest = |id: i64, title: &str, pre: Vec<i64>| {
		json!({ "id": id, "title": title, "level": 17, "minLevel": 15, "faction": "A", "races": null, "classes": null,
			"start": { "npc": [5008], "object": [], "item": [] }, "end": { "npc": [5008], "object": [] },
			"objectives": [], "pre": pre, "preAny": [], "zone": c.home, "rewards": [], "choices": [] })
	};
	for q in [quest(9511, "Needed One", vec![]), quest(9512, "Needed Two", vec![]), quest(9513, "Needs Both", vec![9511, 9512])] {
		let id = q["id"].to_string();
		c.codex["quests"][id] = q;
	}
	c.pack = write_codex_pack(&c.codex, &CodexOpts::default());
	let tail = format!("w.level = 20\nw.moveTo({}, 50, 50)\nw.complete({{ 9512 }})\n", c.home);
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world(&c, &tail),
		addons: vec!["Polestar".into()],
		script: r#"
stub.login()
local LK = Polestar.Lookup
local function line()
	local ch = LK.ChainProgress(9513)
	local quests = {}
	for i, e in ipairs(ch.quests) do quests[i] = { e.id, e.state, e.skipped or false } end
	return { quests = quests, step = ch.step, done = ch.done, skipped = ch.skippedCount }
end
local before = line()
stub.world.turnIn(9513)
stub.advance(0.3)
emit({ before = before, after = line(), tip = LK.ChainTooltipText(9513) })"#
			.into(),
		..Default::default()
	});
	let out = &out[0];
	assert_eq!(out["before"], json!({ "quests": [[9511, "open", false], [9512, "done", false], [9513, "later", false]], "step": 1, "done": false, "skipped": 0 }), "9513 still needs 9511");
	assert_eq!(out["after"], json!({ "quests": [[9511, "open", true], [9512, "done", false], [9513, "done", false]], "step": 3, "done": true, "skipped": 1 }), "9513 done without 9511");
	assert_eq!(out["tip"], "Chain: finished, 1 skipped");
}

// #2677 (Prodigy, Orc Hunter 30, 0.4.0.1: Lookup's guide for Ursangous's Paw, which starts from the paw Ursangous
// drops): its one step said "Accept Ursangous's Paw" with no place and no arrow, and "it isn't where it's marked".
// A quest started from an item the character has neither in the bags nor as the quest gets a collect goal for the
// item first, at its source's nearest spawn and naming it; holding the item, the step starts at the accept.
#[test]
fn a_quest_started_from_an_item_goes_where_the_item_drops_first_2677() {
	let mut c = ctx();
	c.codex["npcs"]["5020"] = json!({ "id": 5020, "name": "Old Clawfoot", "level": 20, "levelMax": 20, "faction": null, "rare": false, "elite": false, "boss": false, "instance": null, "roles": [],
		"spawns": [{ "map": c.home, "x": 70, "y": 30, "f": "e" }] });
	c.codex["items"]["8030"] = json!({ "id": 8030, "name": "Clawfoot's Paw", "quality": 1, "kind": "item", "spell": null, "reqLevel": null,
		"sources": [{ "type": "drop", "npc": 5020, "chance": 100, "from": ["questie"] }] });
	c.codex["quests"]["7040"] = json!({ "id": 7040, "title": "Clawfoot's Paw", "level": 18, "minLevel": 15, "faction": "A", "races": null, "classes": null,
		"start": { "npc": [], "object": [], "item": [8030] }, "end": { "npc": [5009], "object": [] },
		"objectives": [], "pre": [], "preAny": [], "zone": c.home, "rewards": [], "choices": [] });
	c.pack = write_codex_pack(&c.codex, &CodexOpts::default());
	let first = |setup: &str| {
		emitted(&RunAddon {
			stubs: vec!["stub_world.lua"],
			before: world(&c, &format!("w.level = 20\nw.moveTo({}, 50, 50)\n{setup}", c.home)),
			addons: vec!["Polestar".into()],
			script: r#"
stub.login()
local id = Polestar.Lookup.Guide("quest", 7040)
local verbs, g = {}, Polestar.Guides.Get(id).steps[1].goals
for i, x in ipairs(g) do verbs[i] = x.t end
emit({ goals = table.concat(verbs, " "), item = g[1].item or false, x = g[1].x or false, y = g[1].y or false, from = g[1].from or false })"#
				.into(),
			..Default::default()
		})
		.remove(0)
	};
	assert_eq!(first(""), json!({ "goals": "collect accept turnin", "item": 8030, "x": 70, "y": 30, "from": "Old Clawfoot" }), "where the paw drops, first");
	assert_eq!(first("w.items[8030] = 1")["goals"], "accept turnin", "with the paw in the bags the step starts at the accept");
}

// #5348 (Dorebellious, Human Paladin 60 in Darkwhisper Gorge: More Components of Importance, step A Shifty Merchant):
// the Fel Elemental Rod (21939) is only sold, by Vi'el (16015) in the cave at the mouth of Darkwhisper Gorge, and
// nothing drops it. The collect goal's place came only from drops and objects, so the arrow pointed 11,972 yards
// away from Vi'el. A quest item that only vendors sell is bought from the nearest seller this character may deal
// with, as a hand guide's `buy 21939 npc 16015` (guides/forever/class/mage/dungeon-set-2.guide). Here the item is
// sold by an Alliance vendor at the giver, a Horde one a step nearer the player, and an Alliance one on another map.
#[test]
fn a_quest_item_only_vendors_sell_is_bought_from_the_nearest_seller_of_the_character_s_side_5348() {
	let mut c = ctx();
	c.codex["quests"]["7031"] = json!({ "id": 7031, "title": "A Shifty Saddle", "level": 18, "minLevel": 15, "faction": null, "races": null, "classes": null,
		"start": { "npc": [5008], "object": [], "item": [] }, "end": { "npc": [5008], "object": [] },
		"objectives": [{ "type": "item", "id": 8000, "count": 1, "text": "Amber Strider Reins" }],
		"pre": [], "preAny": [], "zone": c.home, "rewards": [], "choices": [] });
	c.pack = write_codex_pack(&c.codex, &CodexOpts::default());
	let goal = |faction: &str| {
		emitted(&RunAddon {
			stubs: vec!["stub_world.lua"],
			before: world(&c, &format!("w.level = 20\nw.faction = \"{faction}\"\nw.moveTo({}, 51, 50)", c.home)),
			addons: vec!["Polestar".into()],
			script: r#"
stub.login()
local id = Polestar.Lookup.Guide("quest", 7031)
local got = { kinds = {} }
for _, s in ipairs(Polestar.Guides.Get(id).steps) do
	for _, g in ipairs(s.goals) do
		got.kinds[#got.kinds + 1] = g.t
		if g.item == 8000 then got.t, got.npc, got.x, got.y, got.quest = g.t, g.npc or false, g.x or false, g.y or false, g.quest or false end
	end
end
got.kinds = table.concat(got.kinds, " ")
emit(got)"#
				.into(),
			..Default::default()
		})
		.remove(0)
	};
	let a = goal("Alliance");
	assert_eq!(a["kinds"], "accept buy turnin", "{a}");
	assert_eq!(
		json!({ "t": a["t"], "npc": a["npc"], "x": a["x"], "y": a["y"], "quest": a["quest"] }),
		json!({ "t": "buy", "npc": 5001, "x": 52, "y": 50, "quest": 7031 }),
		"an Alliance character buys from Mira Saddler, not the Horde vendor beside her"
	);
	let h = goal("Horde");
	assert_eq!(json!({ "t": h["t"], "npc": h["npc"] }), json!({ "t": "buy", "npc": 5002 }), "a Horde character buys from Grosh Saddler");
	assert_plays(&c, "quest", 7031, json!([{ "title": "A Shifty Saddle", "goals": "accept buy turnin" }]), "");
}
