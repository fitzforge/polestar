//! Compat (addon/Polestar/Core/Compat.lua): map frames and world coordinates, quest objective normalization, NPC
//! IDs, player info, against the stub world.

use forge_addontest::run::addons_dir;
use forge_addontest::{emitted, Addon, RunAddon};
use regex::Regex;
use serde_json::{json, Value};
use std::path::Path;

const BASE: &str = r#"w = stub.world
w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
w.addMap(1411, { name = "Durotar", c = 1, left = 0, right = -3000, top = 0, bottom = -3000 })
"#;

fn run_with(script: &str, before: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: format!("{BASE}{before}"),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		script: format!("C = Polestar.Compat\n{script}"),
		..Default::default()
	})
	.remove(0)
}

fn run(script: &str) -> Value {
	run_with(script, "")
}

/// Numbers rounded to 3 decimals (JS Math.round), integral ones as integers.
fn round(list: &Value) -> Value {
	Value::Array(
		list.as_array()
			.unwrap()
			.iter()
			.map(|v| match v.as_f64() {
				Some(f) => {
					let r = (f * 1000.0 + 0.5).floor() / 1000.0;
					if r.fract() == 0.0 {
						json!(r as i64)
					} else {
						json!(r)
					}
				}
				None => v.clone(),
			})
			.collect(),
	)
}

#[test]
fn maptoworld_uses_registered_era_bounds_for_frame_e_and_the_live_client_otherwise() {
	let out = run(r#"
		Polestar.RegisterMapFrames({ era = { [1429] = { c = 0, left = 1600, right = -1400, top = 600, bottom = -1400 } } })
		emit({ { C.MapToWorld(1429, 50, 50, "e") }, { C.MapToWorld(1429, 50, 50) }, { C.MapToWorld(9998, 50, 50, "e") },
			{ C.MapToWorld(9999, 50, 50) } })
	"#);
	assert_eq!(round(&out[0]), json!([0, -400, 100]));
	assert_eq!(round(&out[1]), json!([0, -500, 0]));
	assert_eq!(out[2], json!({})); // no Era bounds registered for that map: nothing returned (Lua encodes an empty list as {})
	assert_eq!(out[3], json!({}));
}

#[test]
fn an_era_point_converts_back_to_the_live_map_percent_with_worldtomap_with_or_without_getmapposfromworldpos() {
	let script = r#"
		Polestar.RegisterMapFrames({ era = { [1429] = { c = 0, left = 1600, right = -1400, top = 600, bottom = -1400 } } })
		local c, wx, wy = C.MapToWorld(1429, 50, 50, "e")
		emit({ { C.WorldToMap(c, wx, wy, 1429) }, { C.WorldToMap(1, wx, wy, 1429) } })
	"#;
	let with_api = run(script);
	let fallback = run_with(script, "C_Map.GetMapPosFromWorldPos = nil");
	for out in [with_api, fallback] {
		assert_eq!(round(&out[0]), json!([46.667, 45]));
		assert_eq!(out[1], json!({}));
	}
}

#[test]
fn player_positions_map_percent_world_position_nil_in_instances() {
	let out = run(r#"
		w.moveTo(1429, 25, 75)
		local a = { C.GetPlayerMapPosition() }
		local b = { C.GetPlayerWorldPosition() }
		w.inInstance = true
		emit({ a, b, { C.GetPlayerMapPosition() }, { C.GetPlayerWorldPosition() }, C.IsInInstance(), C.GetPlayerFacing() == nil })
	"#);
	assert_eq!(round(&out[0]), json!([1429, 25, 75]));
	assert_eq!(round(&out[1]), json!([0, -1000, 750]));
	assert_eq!(out[2], json!({}));
	assert_eq!(out[3], json!({}));
	assert_eq!(out[4], true);
	assert_eq!(out[5], true);
}

#[test]
fn isininstance_names_the_instance_type_inside_party_for_a_dungeon_and_nothing_outside() {
	let out = run(r#"
		local outside = { C.IsInInstance() }
		w.inInstance = true
		emit({ outside = outside, inside = { C.IsInInstance() } })
	"#);
	assert_eq!(out, json!({ "outside": [false], "inside": [true, "party"] }));
}

#[test]
fn quest_objectives_normalize_to_text_type_finished_numfulfilled_numrequired() {
	let out = run(r#"
		C_QuestLog.GetQuestObjectives = function(q)
			if q == 1 then
				return {
					{ text = "Kobold Vermin slain: 3/10", type = "monster", finished = false, numFulfilled = 3, numRequired = 10, objectiveType = 0 },
					{ text = "Explore the mine", type = "event", finished = true, numFulfilled = 0, numRequired = 0 },
				}
			end
			return {}
		end
		C_QuestLog.IsOnQuest = function(q) return q == 1 end
		C_QuestLog.ReadyForTurnIn = function() return nil end
		C_QuestLog.IsComplete = function() return false end
		emit({ objs = C.GetQuestObjectives(1), none = C.GetQuestObjectives(2) == nil, ready = C.IsQuestReadyForTurnIn(1) })
	"#);
	assert_eq!(
		out,
		json!({
			"objs": [
				{ "text": "Kobold Vermin slain: 3/10", "type": "monster", "finished": false, "numFulfilled": 3, "numRequired": 10 },
				{ "text": "Explore the mine", "type": "event", "finished": true, "numFulfilled": 1, "numRequired": 1 },
			],
			"none": true,
			"ready": false,
		})
	);
}

// #3020 / #1935: one ability under several spell ids. KnowsSpellNamed reads the spellbook's names once and again
// after the spellbook changes.
#[test]
fn knows_spell_named_reads_the_spellbook_names_and_again_after_a_change_3020() {
	let out = run(r#"
		local book = { 900001 }
		local names = { [900001] = "Tame Beast", [900002] = "Bear Form" }
		C_Spell = C_Spell or {}
		C_Spell.GetSpellName = function(id) return names[id] end
		C_SpellBook.GetNumSpellBookSkillLines = function() return 1 end
		C_SpellBook.GetSpellBookSkillLineInfo = function() return { itemIndexOffset = 0, numSpellBookItems = #book } end
		C_SpellBook.GetSpellBookItemInfo = function(k) return book[k] and { spellID = book[k], itemType = 1 } or nil end
		local r = { C.KnowsSpellNamed("Tame Beast"), C.KnowsSpellNamed("Bear Form") }
		book[2] = 900002
		r[3] = C.KnowsSpellNamed("Bear Form")
		stub.fire("SPELLS_CHANGED")
		r[4] = C.KnowsSpellNamed("Bear Form")
		r[5] = C.KnowsSpellNamed("")
		emit(r)
	"#);
	assert_eq!(out, json!([true, false, false, true, false]), "read once; again after SPELLS_CHANGED");
}

// The Witch Doctor's Head: the game said it was ready to hand in with Zum'rah's Head still at 0/1, and the guide
// counted it among the finished quests to hand in elsewhere (#3639). Ready needs the flag and no item or kill line
// short of its count; a line of another kind (a skill, #1952) leaves the flag the word, and a quest with no lines
// has only the flag.
#[test]
fn issue_3639_ready_to_hand_in_needs_every_counted_line_done() {
	let out = run(r#"
		local lines = {
			[1] = { { text = "Zum'rah's Head: 0/1", type = "item", finished = false, numFulfilled = 0, numRequired = 1 } },
			[2] = { { text = "Zum'rah's Head: 1/1", type = "item", finished = true, numFulfilled = 1, numRequired = 1 } },
			[3] = {},
			[4] = { { text = "Zum'rah's Head: 1/1", type = "item", finished = true, numFulfilled = 1, numRequired = 1 } },
			[6] = { { text = "Raise your skinning skill to 20", type = "object", finished = false, numFulfilled = 0, numRequired = 1 } },
			[7] = { { text = "Witch Doctor slain: 0/1", type = "monster", finished = false, numFulfilled = 0, numRequired = 1 } },
		}
		C_QuestLog.GetQuestObjectives = function(q) return lines[q] end
		C_QuestLog.IsOnQuest = function(q) return lines[q] ~= nil end
		C_QuestLog.ReadyForTurnIn = function(q) return q ~= 4 end
		C_QuestLog.IsComplete = function() return false end
		local r = {}
		for q = 1, 7 do r[q] = C.IsQuestReadyForTurnIn(q) end
		emit(r)
	"#);
	assert_eq!(
		out,
		json!([false, true, true, false, false, true, false]),
		"item 0/1: not ready; 1/1: ready; no lines: ready; no flag: not ready; not in the log: not; a skill line: the flag; kill 0/1: not"
	);
}

// Camping 101: Alchemy's one objective, "Raise your alchemy skill to 20", came back from Forever's client counted
// full while unfinished (alchemy 2 of 20): the guide window read "1/1" on a quest still to do (#1952).
#[test]
fn issue_1952_an_unfinished_objective_never_reads_full() {
	let out = run(r#"
		C_QuestLog.GetQuestObjectives = function(q)
			return {
				{ text = "Raise your alchemy skill to 20", type = "object", finished = false, numFulfilled = 2, numRequired = 1 },
				{ text = "Linen Cloth: 6/6", type = "item", finished = true, numFulfilled = 6, numRequired = 6 },
			}
		end
		local o = C.GetQuestObjectives(97938)
		emit({ skill = { o[1].numFulfilled, o[1].numRequired, o[1].finished }, cloth = { o[2].numFulfilled, o[2].numRequired } })
	"#);
	assert_eq!(out, json!({ "skill": [0, 1, false], "cloth": [6, 6] }));
}

// A step's view, an evaluation and the arrival poll each ask for the same quest's lines once per goal on it (a kill
// step of four lines asked four times per poll, a table per line each time: the idle arrival poll's garbage, perf
// sweep). Inside one moment (ns.Moment: no game event, timer or message in between, the same frame) the client is
// asked once and every reader gets the same lines; anything that can change the log starts a new moment.
#[test]
fn quest_objectives_are_read_from_the_client_once_per_moment() {
	let out = run(r#"
		local calls, have = 0, 3
		C_QuestLog.GetQuestObjectives = function(q)
			calls = calls + 1
			if q ~= 1 then return {} end
			return { { text = "Kobold Vermin slain: " .. have .. "/10", type = "monster", finished = false, numFulfilled = have, numRequired = 10 } }
		end
		local r = {}
		local a, b = C.GetQuestObjectives(1), C.GetQuestObjectives(1)
		local none1, none2 = C.GetQuestObjectives(2), C.GetQuestObjectives(2)
		r.moment = { a == b, none1 == nil and none2 == nil, calls }
		have = 4
		stub.fire("QUEST_LOG_UPDATE")
		r.event = { C.GetQuestObjectives(1)[1].numFulfilled, calls }
		have = 5
		Polestar.Fire("POLESTAR_TEST_MESSAGE")
		r.message = { C.GetQuestObjectives(1)[1].numFulfilled, calls }
		have = 6
		stub.advance(0.05)
		r.frame = { C.GetQuestObjectives(1)[1].numFulfilled, calls }
		r.nilQuest = C.GetQuestObjectives(nil) == nil
		emit(r)
	"#);
	assert_eq!(out["moment"], json!([true, true, 2]), "one client read per quest in a moment, the same lines to every reader");
	assert_eq!(out["event"], json!([4, 3]), "a game event starts a new moment: read again");
	assert_eq!(out["message"], json!([5, 4]), "so does a message");
	assert_eq!(out["frame"], json!([6, 5]), "and the next frame");
	assert_eq!(out["nilQuest"], true);
}

// Each change the client makes to a quest (its objectives done, a failure, a hand-in or an abandon) comes with
// QUEST_LOG_UPDATE, as in game; the walk over the log is kept until then.
#[test]
fn issue_1327_a_quest_timer_runs_while_a_log_quest_has_time_allowed_and_is_neither_ready_nor_failed() {
	let out = run(r#"
		local allowed, ready, failed = { [29] = 1800 }, false, false
		C_QuestLog.GetNumQuestLogEntries = function() return 2, 2 end
		C_QuestLog.GetInfo = function(i) return ({ { questID = 0, isHeader = true }, { questID = 29 } })[i] end
		C_QuestLog.GetTimeAllowed = function(q) return allowed[q], 10 end
		C_QuestLog.IsOnQuest = function() return true end
		C_QuestLog.ReadyForTurnIn = function() return ready end
		C_QuestLog.IsComplete = function() return ready end
		C_QuestLog.IsFailed = function() return failed end
		local function changed() stub.fire("QUEST_LOG_UPDATE") end
		local r = { running = C.QuestTimerRunning() }
		ready = true; changed()
		r.ready = C.QuestTimerRunning()
		ready, failed = false, true; changed()
		r.failed = C.QuestTimerRunning()
		failed, allowed[29] = false, nil; changed()
		r.untimed = C.QuestTimerRunning()
		allowed[29] = 1800
		C_QuestLog.GetTimeAllowed = nil; changed()
		r.noApi = C.QuestTimerRunning()
		emit(r)
	"#);
	assert_eq!(out, json!({ "running": true, "ready": false, "failed": false, "untimed": false, "noApi": false }));
}

// While-here's poll (every 0.5 s) and the travel planner (every plan) ask whether a quest timer runs: the quest log
// is walked once per quest-log change, not on every ask, and each answer is the walk's.
#[test]
fn the_quest_timer_walks_the_log_once_until_the_quest_log_changes() {
	let out = run(r#"
		GetQuestTimers = nil
		local allowed, walks = { [29] = 1800 }, 0
		C_QuestLog.GetNumQuestLogEntries = function() walks = walks + 1; return 2, 2 end
		C_QuestLog.GetInfo = function(i) return ({ { questID = 0, isHeader = true }, { questID = 29 } })[i] end
		C_QuestLog.GetTimeAllowed = function(q) return allowed[q], 10 end
		C_QuestLog.IsOnQuest = function() return true end
		C_QuestLog.ReadyForTurnIn = function() return false end
		C_QuestLog.IsComplete = function() return false end
		C_QuestLog.IsFailed = function() return false end
		stub.fire("QUEST_LOG_UPDATE")
		local r = { answers = {} }
		for i = 1, 20 do r.answers[i] = C.QuestTimerRunning() end
		r.walks = walks
		allowed[29] = nil; stub.fire("QUEST_LOG_UPDATE")
		r.after = { C.QuestTimerRunning(), C.QuestTimerRunning() }
		r.walksAfter = walks
		for _, e in ipairs({ "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN", "UNIT_QUEST_LOG_CHANGED", "PLAYER_ENTERING_WORLD" }) do
			allowed[29] = 1800; stub.fire(e, "player")
			r[e] = C.QuestTimerRunning()
			allowed[29] = nil; stub.fire("QUEST_LOG_UPDATE")
		end
		emit(r)
	"#);
	assert_eq!(out["walks"], 1, "twenty asks, one walk: {out}");
	assert!(out["answers"].as_array().unwrap().iter().all(|a| a == &json!(true)));
	assert_eq!(out["after"], json!([false, false]));
	assert_eq!(out["walksAfter"], 2);
	for e in ["QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN", "UNIT_QUEST_LOG_CHANGED", "PLAYER_ENTERING_WORLD"] {
		assert_eq!(out[e], true, "{e} walks the log again");
	}
}

// Engine.lua's Own.hereTick (every 0.5 s while hereOnN < HERE_SHOW) and Timed.lua (quest-log updates and its 5 s tick
// while a timer runs) read Compat.QuestTimers: the quest log is walked once per quest-log change (shared with
// QuestTimerRunning), without a duplicate GetTimeAllowed call on cache miss, while a timed quest's remaining seconds
// and failure state are still read live and another unit's UNIT_QUEST_LOG_CHANGED does not invalidate the cache.
#[test]
fn quest_timers_walks_the_log_once_until_the_quest_log_changes_and_reads_live_countdowns() {
	let out = run(r#"
		GetQuestTimers = nil
		local allowed, elapsed, failed, walks, timeCalls = {}, 10, false, 0, 0
		C_QuestLog.GetNumQuestLogEntries = function() walks = walks + 1; return 2, 2 end
		C_QuestLog.GetInfo = function(i) return ({ { questID = 0, isHeader = true }, { questID = 29 } })[i] end
		C_QuestLog.GetTimeAllowed = function(q) timeCalls = timeCalls + 1; return allowed[q], elapsed end
		C_QuestLog.IsOnQuest = function() return true end
		C_QuestLog.ReadyForTurnIn = function() return false end
		C_QuestLog.IsComplete = function() return false end
		C_QuestLog.IsFailed = function() return failed end
		local buf = {}
		stub.fire("QUEST_LOG_UPDATE")
		for _ = 1, 20 do C.QuestTimers(buf) end
		local r = { emptyWalks = walks, emptyCount = next(buf) ~= nil }
		-- Cache miss in QuestTimers with a timed quest calls GetTimeAllowed once (not twice) during the scan.
		allowed[29] = 1800; stub.fire("QUEST_LOG_UPDATE")
		local beforeMiss = timeCalls
		C.QuestTimers(buf)
		r.missTimeCalls = timeCalls - beforeMiss
		r.t1 = buf[29]
		r.running = C.QuestTimerRunning()
		elapsed = 25; C.QuestTimers(buf); r.t2 = buf[29]
		failed = true; C.QuestTimers(buf); r.failed = buf[29] == nil
		r.sharedWalks = walks
		-- Another unit's UNIT_QUEST_LOG_CHANGED does not invalidate the player's cached timed quests.
		failed = false
		local beforeParty = walks
		stub.fire("UNIT_QUEST_LOG_CHANGED", "party1")
		C.QuestTimers(buf)
		r.partyDelta = walks - beforeParty
		for _, e in ipairs({ "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN", "UNIT_QUEST_LOG_CHANGED", "PLAYER_ENTERING_WORLD" }) do
			allowed[29] = nil; stub.fire("QUEST_LOG_UPDATE"); C.QuestTimers(buf)
			allowed[29] = 1800; stub.fire(e, "player")
			C.QuestTimers(buf)
			r[e] = buf[29]
		end
		emit(r)
	"#);
	assert_eq!(out["emptyWalks"], 1, "twenty untimed polls, one walk: {out}");
	assert_eq!(out["emptyCount"], false);
	assert_eq!(out["missTimeCalls"], 1, "cache miss in QuestTimers calls GetTimeAllowed once per quest: {out}");
	assert_eq!(out["running"], true);
	assert_eq!(out["t1"], 1790);
	assert_eq!(out["t2"], 1775, "remaining seconds are still read live without re-walking");
	assert_eq!(out["failed"], true, "failed quest drops immediately");
	assert_eq!(out["sharedWalks"], 2, "QuestTimers and QuestTimerRunning share one walk per quest-log change: {out}");
	assert_eq!(out["partyDelta"], 0, "party unit's UNIT_QUEST_LOG_CHANGED does not invalidate player cache: {out}");
	for e in ["QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN", "UNIT_QUEST_LOG_CHANGED", "PLAYER_ENTERING_WORLD"] {
		assert_eq!(out[e], 1775, "{e} invalidates the cached timed quest list");
	}
}

// Secret quest-log entries or timer values in combat read as unknown without throwing or freezing an incomplete cache.
#[test]
fn quest_timers_handles_secret_values_without_throwing_or_poisoning_the_cache() {
	let out = run(r#"
		GetQuestTimers = nil
		local function boom() error("secret touched") end
		local SECRET = setmetatable({}, { __add = boom, __sub = boom, __mul = boom, __div = boom, __eq = boom,
			__lt = boom, __le = boom, __index = boom, __tostring = function() return "secret" end })
		function issecretvalue(v) return rawequal(v, SECRET) end
		local numEntries, questId, total, elapsed = SECRET, 29, 1800, 10
		C_QuestLog.GetNumQuestLogEntries = function() return numEntries, numEntries end
		C_QuestLog.GetInfo = function(i) return i == 1 and { questID = questId } or nil end
		C_QuestLog.GetTimeAllowed = function(q) return q == 29 and total or nil, elapsed end
		C_QuestLog.IsOnQuest = function() return true end
		C_QuestLog.ReadyForTurnIn = function() return false end
		C_QuestLog.IsComplete = function() return false end
		C_QuestLog.IsFailed = function() return false end
		local buf = {}
		local r = {}
		stub.fire("QUEST_LOG_UPDATE")
		C.QuestTimers(buf)
		r.secretNum = next(buf) == nil
		numEntries, questId = 1, SECRET
		C.QuestTimers(buf)
		r.secretQuest = next(buf) == nil
		questId, total = 29, SECRET
		r.secretRunning = C.QuestTimerRunning()
		C.QuestTimers(buf)
		r.secretTotal = next(buf) == nil
		total, elapsed = 1800, SECRET
		C.QuestTimers(buf)
		r.secretElapsed = buf[29]
		elapsed = 40
		C.QuestTimers(buf)
		r.recovered = buf[29]
		r.recoveredRunning = C.QuestTimerRunning()
		emit(r)
	"#);
	assert_eq!(out["secretNum"], true, "secret entry count does not throw");
	assert_eq!(out["secretQuest"], true, "secret questID does not throw");
	assert_eq!(out["secretRunning"], false, "secret total does not throw in QuestTimerRunning");
	assert_eq!(out["secretTotal"], true, "secret total does not throw in QuestTimers");
	assert_eq!(out["secretElapsed"], 1800, "secret elapsed falls back to 0 without throwing");
	assert_eq!(out["recovered"], 1760, "cache was not poisoned by earlier secret values");
	assert_eq!(out["recoveredRunning"], true, "QuestTimerRunning recovers once values are readable");
}

#[test]
fn getnpcid_parses_creature_and_object_guids_and_ignores_players() {
	let out = run(r#"
		w.units.npc = "Creature-0-4372-0-17-197-00001A2B3C"
		w.units.target = "GameObject-0-4372-0-17-1617-00001A2B3C"
		w.units.focus = "Player-1-0000ABCD"
		emit({ C.GetNpcID("npc"), C.GetNpcID("target"), C.GetNpcID("focus") or false, C.GetNpcID("mouseover") or false })
	"#);
	assert_eq!(out, json!([197, 1617, false, false]));
}

#[test]
fn player_info_zone_text_bind_location_taxi_and_items_come_from_the_client() {
	let out = run(r#"
		w.race, w.class, w.faction, w.level = "Scourge", "WARLOCK", "Horde", 7
		w.zone, w.subzone = "Tirisfal Glades", ""
		w.bindLocation = ""
		w.items[159] = 4
		w.taxiNodes = { { name = "Undercity, Tirisfal", type = "REACHABLE" }, { name = "The Sepulcher, Silverpine Forest", type = "CURRENT" } }
		local info = C.GetPlayerInfo()
		emit({ race = info.race, class = info.class, faction = info.faction, level = info.level, name = info.name,
			zone = { C.GetZoneText() }, bind = C.GetBindLocation() == nil, items = C.GetItemCount(159), none = C.GetItemCount(1),
			node = C.GetCurrentTaxiNode(), taxi = C.IsOnTaxi() })
	"#);
	assert_eq!(
		out,
		json!({
			"race": "Scourge",
			"class": "WARLOCK",
			"faction": "Horde",
			"level": 7,
			"name": "Testchar",
			"zone": ["Tirisfal Glades"],
			"bind": true,
			"items": 4,
			"none": 0,
			"node": "The Sepulcher, Silverpine Forest",
			"taxi": false,
		})
	);
}

/// Acen (#2512): the Durnholde jailors' keys go onto the keyring (bag -2) when looted. Whether the client's
/// GetItemCount counts the keyring or not, a key there counts once as in the bags; one in a bag stays counted once.
const KEYRING: &str = r#"
	slots = { [-2] = {}, [0] = {} }
	C_Container = {
		GetContainerNumSlots = function(bag) return slots[bag] and 4 or 0 end,
		GetContainerItemInfo = function(bag, slot)
			local id = slots[bag] and slots[bag][slot]
			if id then return { itemID = id, stackCount = 1 } end
		end,
	}
	countsKeyring = false
	C_Item.GetItemCount = function(id, includeBank)
		local n = 0
		for bag, list in pairs(slots) do
			if bag >= 0 or countsKeyring then for _, v in pairs(list) do if v == id then n = n + 1 end end end
		end
		return n + (includeBank and w.bank[id] or 0)
	end
	GetItemCount = C_Item.GetItemCount
"#;

#[test]
fn getitemcount_counts_a_key_on_the_keyring_once_whether_the_client_counts_the_keyring_or_not() {
	let out = run_with(
		r#"
		local function counts()
			Polestar.NewMoment()
			return { C.GetItemCount(3467), C.GetItemCount(3499), C.GetItemCount(3467, true), C.GetItemCount(159) }
		end
		slots[-2][1] = 3467                -- the Dull Iron Key on the keyring
		slots[0][2] = 3499                 -- the Burnished Gold Key in the backpack
		w.bank[3467] = 1                   -- and a second Dull Iron Key in the bank
		local without = counts()
		countsKeyring = true
		local with = counts()
		slots[-2][1] = nil
		local gone = counts()
		emit({ without = without, with = with, gone = gone })
	"#,
		KEYRING,
	);
	assert_eq!(
		out,
		json!({
			"without": [1, 1, 2, 0],
			"with": [1, 1, 2, 0],
			"gone": [0, 1, 1, 0],
		})
	);
}

#[test]
fn getareaname_gives_an_area_s_name_in_the_client_s_language_from_c_map_getareainfo_nil_for_no_id_an_unknown_area_or_no_api() {
	let out = run(r#"
		local names = { [42] = "Sombre-Comté" }
		C_Map.GetAreaInfo = function(id) return names[id] end
		local r = { C.GetAreaName(42), C.GetAreaName(43) == nil, C.GetAreaName(nil) == nil, C.GetAreaName("42") == nil }
		C_Map.GetAreaInfo = function() error("no such area") end
		r[5] = C.GetAreaName(42) == nil
		C_Map.GetAreaInfo = nil
		r[6] = C.GetAreaName(42) == nil
		emit(r)
	"#);
	assert_eq!(out, json!(["Sombre-Comté", true, true, true, true, true]));
}

#[test]
fn skill_ranks_by_line_or_name_from_c_skillinfo_or_the_profession_list_unlearned_is_nil() {
	let out = run(r#"
		w.learnSkill(171, "Alchemy", 42, 75)
		w.learnSkill(129, "First Aid", 10, 75)
		local a = { { C.GetSkillRank(171) }, { C.GetSkillRank("alchemy") }, { C.GetSkillRank("First Aid") }, { C.GetSkillRank(186) },
			{ C.GetSkillRank("Mining") } }
		-- A client with only the older profession API.
		C_SkillInfo = nil
		GetProfessions = function() return 3, nil, 1 end
		GetProfessionInfo = function(i)
			if i == 3 then return "Herbalism", 0, 30, 75, 2, 0, 182 end
			if i == 1 then return "First Aid", 0, 10, 75, 1, 0, 129 end
		end
		emit({ a = a, herb = { C.GetSkillRank("Herbalism") }, herbID = { C.GetSkillRank(182) }, aid = { C.GetSkillRank(129) },
			supported = C.Supports("skill") })
	"#);
	assert_eq!(out["a"], json!([[42, 75], [42, 75], [10, 75], {}, {}]));
	assert_eq!(out["herb"], json!([30, 75]));
	assert_eq!(out["herbID"], json!([30, 75]));
	assert_eq!(out["aid"], json!([10, 75]));
	assert_eq!(out["supported"], true);
}

#[test]
fn spells_count_as_known_from_the_spellbook_or_as_learned_recipes() {
	let out = run(r#"
		w.learnSpell(2580)
		w.recipes[2330] = true
		w.recipes[2333] = false
		emit({ C.IsSpellKnown(2580), C.IsSpellKnown(2330), C.IsSpellKnown(2333), C.IsSpellKnown(1) })
	"#);
	assert_eq!(out, json!([true, true, false, false]));
}

#[test]
fn item_and_spell_links_come_from_the_cache_an_uncached_item_or_spell_is_requested() {
	let out = run(r#"
		local cached, asked = { [20536] = true }, {}
		C_Item = {
			IsItemDataCachedByID = function(id) return cached[id] == true end,
			RequestLoadItemDataByID = function(id) asked[#asked + 1] = "item " .. id end,
			GetItemInfo = function(id) if cached[id] then return "Soul Harvester", "|Hitem:" .. id .. "|h[Soul Harvester]|h" end end,
		}
		C_Spell = {
			IsSpellDataCached = function(id) return id == 23161 end,
			RequestLoadSpellData = function(id) asked[#asked + 1] = "spell " .. id end,
			GetSpellLink = function(id) return "|Hspell:" .. id .. "|h[Summon Felhunter]|h" end,
		}
		emit({ C.ItemLink(20536), C.ItemLink(20534) == nil, C.RequestItem(20536), C.RequestItem(20534),
			C.SpellLink(691), C.RequestSpell(23161), C.RequestSpell(691), asked })
	"#);
	assert_eq!(out, json!(["|Hitem:20536|h[Soul Harvester]|h", true, true, false, "|Hspell:691|h[Summon Felhunter]|h", true, false, ["item 20534", "spell 691"]]));
}

#[test]
fn faction_standing_area_exploration_and_achievements_read_the_client() {
	let out = run(r#"
		w.setRep(72, "Stormwind", 6, 4500, 3000, 9000)
		w.addArea(1429, 40, 60, 50, 70, 87)
		w.explore(87)
		w.addAchievement(9001, "Legacy: Northshire", { { "Kill wolves", 10 }, { "Explore", 0 } })
		w.criteria(9001, 1, 4)
		w.achievements[9001].criteria[2].completed = true -- event criterion: 0/0, completed
		emit({ rep = { C.GetFactionStanding(72) }, unknown = { C.GetFactionStanding(1) },
			inside = C.IsAreaExploredAt(1429, 42, 64), outside = C.IsAreaExploredAt(1429, 20, 20),
			ach = C.GetAchievement(9001), none = C.GetAchievement(1) == nil })
	"#);
	assert_eq!(out["rep"], json!([6, 4500, 3000, 9000, "Stormwind"]));
	assert_eq!(out["unknown"], json!({}));
	assert_eq!(out["inside"], true);
	assert_eq!(out["outside"], false);
	assert_eq!(
		out["ach"],
		json!({
			"completed": false,
			"name": "Legacy: Northshire",
			"criteria": [
				{ "text": "Kill wolves", "completed": false, "cur": 4, "max": 10 },
				{ "text": "Explore", "completed": true, "cur": 1, "max": 1 },
			],
		})
	);
	assert_eq!(out["none"], true);
}

#[test]
fn without_the_client_apis_the_new_functions_return_nil_and_supports_says_so() {
	let out = run(r#"
		for _, f in ipairs({ "skill", "spell", "faction", "explore", "achievement" }) do w.unsupport(f) end
		emit({ skill = C.GetSkillRank("Alchemy") == nil, spell = C.IsSpellKnown(2580), rep = C.GetFactionStanding(72) == nil,
			area = C.IsAreaExploredAt(1429, 50, 50) == nil, ach = C.GetAchievement(9001) == nil,
			supports = { C.Supports("skill"), C.Supports("spell"), C.Supports("faction"), C.Supports("explore"), C.Supports("achievement") } })
	"#);
	assert_eq!(out, json!({ "skill": true, "spell": false, "rep": true, "area": true, "ach": true, "supports": [false, false, false, false, false] }));
}

#[test]
fn secret_unit_values_read_as_unknown_instead_of_throwing() {
	let out = run(r#"
		-- Secret values throw when compared or parsed, as in the client.
		local SECRET = setmetatable({}, { __eq = function() error("secret compared") end,
			__index = function() error("secret indexed") end, __tostring = function() return "secret" end })
		function issecretvalue(v) return rawequal(v, SECRET) or (type(v) == "string" and v:find("^Secret") ~= nil) end
		w.units.npc = "Secret-Creature-0-4372-0-17-197-0001"
		w.units.target = "Creature-0-4372-0-17-197-00001A2B3C"
		w.faction = SECRET
		local info = C.GetPlayerInfo()
		emit({ npc = C.GetNpcID("npc") or false, target = C.GetNpcID("target"), faction = info.faction, race = info.race })
	"#);
	assert_eq!(out, json!({ "npc": false, "target": 197, "faction": "Neutral", "race": "Human" }));
}

// #2533: a player's taint log named Polestar for arithmetic on secret values: the travel planner's run speed
// (GetUnitSpeed) and the map position worked out into percent. Both read as unknown now, never touched.
#[test]
fn a_secret_run_speed_or_map_position_reads_as_unknown_and_is_never_worked_on_2533() {
	let out = run(r#"
		-- A secret value throws when added to, compared or indexed, as in the client.
		local function boom() error("secret touched") end
		local SECRET = setmetatable({}, { __add = boom, __sub = boom, __mul = boom, __div = boom, __eq = boom,
			__lt = boom, __le = boom, __index = boom, __tostring = function() return "secret" end })
		function issecretvalue(v) return rawequal(v, SECRET) end
		local speed, xy, map, vector = 7, nil, 1429, false
		function GetUnitSpeed(unit) return 0, speed, 7, 4.7 end
		C_Map.GetBestMapForUnit = function() return map end
		C_Map.GetPlayerMapPosition = function()
			if vector then return SECRET end
			return { x = xy and xy[1] or 0.5, y = xy and xy[2] or 0.25 }
		end
		local r = { readable = { C.GetRunSpeed(), { C.GetPlayerMapPosition() }, { C.GetUnitMapPosition("party1") } } }
		speed = SECRET
		r.speed = C.GetRunSpeed() or false
		speed, xy = 7, { SECRET, 0.25 }
		r.x = C.GetPlayerMapPosition() == nil
		xy, map = nil, SECRET
		r.map = C.GetUnitMapPosition("party1") == nil
		map, vector = 1429, true
		r.vector = C.GetPlayerMapPosition() == nil
		emit(r)
	"#);
	assert_eq!(out["readable"], json!([7, [1429, 50, 25], [1429, 50, 25]]), "readable values pass through as before");
	assert_eq!(out["speed"], false, "a secret run speed is unknown");
	assert_eq!(out["x"], true, "a secret coordinate is no position");
	assert_eq!(out["map"], true, "a secret map is no position");
	assert_eq!(out["vector"], true, "a secret position vector is never indexed");
}

// #2595: in the client a secret string throws when it is compared, even with "", so each tooltip and map name
// reader asks issecretvalue before it checks the text against anything. A Lua 5.1 string can't throw on ==, so the
// test watches the order instead: given an empty text, every reader still asks whether it is secret first.
#[test]
fn the_tooltip_and_map_name_readers_ask_whether_a_text_is_secret_before_comparing_it_2595() {
	let out = run(r#"
		local asked
		function issecretvalue(v) if v == "" then asked = true end return false end
		C_TooltipInfo = {
			GetHyperlink = function() return { lines = { { leftText = "" } } } end,
			GetItemByID = function() return { lines = { { leftText = "", leftColor = { r = 1, g = 1, b = 1 } } } } end,
		}
		C_Item = C_Item or {}
		C_Item.GetItemNameByID = function() return "" end
		C.GetMapName = function() return "" end
		local function asks(read) asked = false; read(); return asked end
		emit({
			creature = asks(function() return C.CreatureCached(12345) end),
			color = asks(function() return C.ItemTipColor(6462) end),
			name = asks(function() return C.GetItemName(6462) end),
			map = asks(function() return C.MapName(1429) end),
		})
	"#);
	assert_eq!(out, json!({ "creature": true, "color": true, "name": true, "map": true }), "issecretvalue is asked first");
}

#[test]
fn c3_nav_qa_the_world_map_opens_through_c_map_openworldmap_when_the_client_has_it_the_global_opener_only_as_a_fallback_never_in_combat() {
	let out = run(r#"
		local calls = {}
		OpenWorldMap = function(map) calls[#calls + 1] = "global " .. tostring(map) end
		C_Map.OpenWorldMap = function(map) calls[#calls + 1] = "C_Map " .. tostring(map) end
		local both = { C.CanOpenWorldMap(), C.OpenWorldMap(1429) }
		stub.inCombat = true
		local combat = C.OpenWorldMap(1429)
		stub.inCombat = false
		C_Map.OpenWorldMap = nil
		local fallback = C.OpenWorldMap(1411)
		OpenWorldMap = nil
		local none = { C.CanOpenWorldMap(), C.OpenWorldMap(1411) }
		C_Map.OpenWorldMap = function() error("blocked") end
		local failed = C.OpenWorldMap(1429)
		emit({ both = both, combat = combat, fallback = fallback, none = none, failed = failed, calls = table.concat(calls, ";") })
	"#);
	assert_eq!(out["both"], json!([true, true]));
	assert_eq!(out["combat"], false, "nothing opens in combat");
	assert_eq!(out["fallback"], true);
	assert_eq!(out["none"], json!([false, false]));
	assert_eq!(out["failed"], false, "an opener that errors is reported, not thrown");
	assert_eq!(out["calls"], "C_Map 1429;global 1411", "C_Map first; the global only without it");
}

fn walk(dir: &Path, root: &Path, bare: &[Regex], comment: &Regex, found: &mut Vec<String>, skip_compat: bool) {
	for e in std::fs::read_dir(dir).unwrap() {
		let e = e.unwrap();
		let p = e.path();
		if e.file_type().unwrap().is_dir() {
			walk(&p, root, bare, comment, found, skip_compat);
		} else {
			let rel = p.strip_prefix(root).unwrap();
			if p.extension().is_some_and(|x| x == "lua") && !(skip_compat && rel == Path::new("Polestar/Core/Compat.lua")) {
				// The walking maps' parts may hold zlib bytes in their literals (maps format 5): not UTF-8.
				let text = String::from_utf8_lossy(&std::fs::read(&p).unwrap()).into_owned();
				for (i, line) in text.split('\n').enumerate() {
					let code = comment.replace(line, "");
					if bare.iter().any(|re| re.is_match(&code)) {
						found.push(format!("{}:{}", rel.display(), i + 1));
					}
				}
			}
		}
	}
}

#[test]
fn c3_nav_qa_no_addon_code_outside_core_compat_lua_opens_or_moves_the_world_map_itself_openworldmap_toggleworldmap_showuipanel_worldmapframe_worldmapframe_setmapid() {
	let bare: Vec<Regex> = [
		r"(^|[^.:\w])OpenWorldMap\b",
		r"(^|[^.:\w])ToggleWorldMap\s*\(",
		r"ShowUIPanel\s*\(\s*WorldMapFrame\b",
		r"WorldMapFrame\s*:\s*SetMapID\s*\(",
		// The quest log is the world map's side panel: its openers open the map too (Compat.OpenQuestLog).
		r"(^|[^.:\w])(OpenQuestLog|ToggleQuestLog|QuestMapFrame_OpenToQuestDetails)\b",
	]
	.iter()
	.map(|p| Regex::new(p).unwrap())
	.collect();
	let comment = Regex::new(r"--.*$").unwrap();
	let root = addons_dir();
	let mut found = Vec::new();
	walk(&root, &root, &bare, &comment, &mut found, true);
	assert_eq!(found, Vec::<String>::new());
}

// #2924: the client's Lua quest log openers (QuestMapFrame_OpenToQuestDetails and the other QuestMapFrame_ functions,
// OpenQuestLog, ToggleQuestLog, the popup's QuestLogPopupDetailFrame_Show), called from addon code, write the quest's
// page into the map's tables in the addon's name; while it stays open the map's quest pins are blocked in combat (62
// blocked SetPassThroughButtons calls in the report). No addon code calls them, Core/Compat.lua included.
#[test]
fn no_addon_code_calls_the_client_s_lua_quest_log_openers_not_even_core_compat_lua_2924() {
	let bare: Vec<Regex> = [r"(^|[^.:\w])(QuestMapFrame_\w+|OpenQuestLog|ToggleQuestLog|QuestLogPopupDetailFrame_\w+)\b"].iter().map(|p| Regex::new(p).unwrap()).collect();
	let comment = Regex::new(r"--.*$").unwrap();
	let root = addons_dir();
	let mut found = Vec::new();
	walk(&root, &root, &bare, &comment, &mut found, false);
	assert_eq!(found, Vec::<String>::new());
}

// #2924: "Show in quest log" selects the quest and opens the map through the client's C opener at the zone the game
// shows the quest on (the player's own when it shows none), never through the Lua opener; nothing in combat, with the
// gamepad interface, or on a client without C_Map.OpenWorldMap (the global opener taints the map too).
#[test]
fn the_quest_log_opens_by_selecting_the_quest_and_opening_the_map_through_c_map_at_its_zone_2924() {
	let out = run(r#"
		local calls = {}
		QuestMapFrame_OpenToQuestDetails = function(q) calls[#calls + 1] = "lua " .. q end
		OpenWorldMap = function(map) calls[#calls + 1] = "global " .. tostring(map) end
		C_Map.OpenWorldMap = function(map) calls[#calls + 1] = "C_Map " .. tostring(map) end
		C_QuestLog.SetSelectedQuest = function(q) calls[#calls + 1] = "select " .. q end
		GetQuestUiMapID = function(q) if q == 33 then return 1429 end return 0 end
		local r = {}
		r.can = C.CanOpenQuestLog()
		r.opened = C.OpenQuestLog(33)
		r.noZone = C.OpenQuestLog(47)
		stub.inCombat = true
		r.combat = C.OpenQuestLog(33)
		stub.inCombat = false
		r.notQuest = C.OpenQuestLog("33")
		local copen = C_Map.OpenWorldMap
		C_Map.OpenWorldMap = nil
		r.noC = { C.CanOpenQuestLog(), C.OpenQuestLog(33) }
		C_Map.OpenWorldMap = copen
		r.calls = table.concat(calls, ";")
		emit(r)
	"#);
	assert_eq!(out["can"], true);
	assert_eq!(out["opened"], true);
	assert_eq!(out["noZone"], true);
	assert_eq!(out["combat"], false, "nothing opens in combat");
	assert_eq!(out["notQuest"], false);
	assert_eq!(out["noC"], json!([false, false]), "no fallback to the global opener");
	assert_eq!(out["calls"], "select 33;C_Map 1429;select 47;C_Map nil", "selected, then the C opener at the quest's zone");
}

#[test]
fn isindoors_the_client_s_indoor_state_nil_without_isindoors_or_when_it_errors() {
	let out = run(r#"
		local r = {}
		IsIndoors = function() return 1 end
		r.inside = C.IsIndoors()
		IsIndoors = function() return nil end
		r.outside = C.IsIndoors()
		IsIndoors = function() error("no") end
		r.err = C.IsIndoors() == nil
		IsIndoors = nil
		r.none = C.IsIndoors() == nil
		emit(r)
	"#);
	assert_eq!(out, json!({ "inside": true, "outside": false, "err": true, "none": true }));
}

/// `when party` reads the party's size (Compat.PartySize): the players of the party with the character among
/// them, 0 alone, in a raid, or on a client without the calls or that will not say.
#[test]
fn partysize_the_players_of_the_party_the_character_among_them_zero_alone_in_a_raid_or_without_the_calls() {
	let out = run(r#"
		local r = {}
		local party, raid = 0, false
		IsInGroup = function() return party > 0 end
		IsInRaid = function() return raid end
		GetNumGroupMembers = function() return party end
		r.alone = C.PartySize()
		party = 2; r.two = C.PartySize()
		party = 5; r.five = C.PartySize()
		raid = true; r.raid = C.PartySize()
		raid = false
		GetNumGroupMembers = function() return nil end
		r.unsaid = C.PartySize()
		GetNumGroupMembers = function() return party end
		IsInRaid = nil
		r.noRaidCall = C.PartySize()
		IsInGroup = nil
		r.noGroupCall = C.PartySize()
		emit(r)
	"#);
	assert_eq!(out, json!({ "alone": 0, "two": 2, "five": 5, "raid": 0, "unsaid": 0, "noRaidCall": 0, "noGroupCall": 0 }));
}

#[test]
fn isswimming_the_client_s_swimming_state_nil_without_isswimming_or_when_it_errors() {
	let out = run(r#"
		local r = {}
		IsSwimming = function() return 1 end
		r.swimming = C.IsSwimming()
		IsSwimming = function() return nil end
		r.dry = C.IsSwimming()
		IsSwimming = function() error("no") end
		r.err = C.IsSwimming() == nil
		IsSwimming = nil
		r.none = C.IsSwimming() == nil
		emit(r)
	"#);
	assert_eq!(out, json!({ "swimming": true, "dry": false, "err": true, "none": true }));
}

// #837: the colour a tile takes. The red "Retrieving item information" line is never an item's colour.
#[test]
fn item_tip_color_is_the_tooltips_title_colour_and_nil_until_the_item_is_loaded() {
	let out = run_with(
		r#"
		local before = { C.ItemTipColor(15424) }
		tipTitle = "Axe of Orgrimmar"
		local after = { C.ItemTipColor(15424) }
		tipTitle = RETRIEVING_ITEM_INFO
		local kept = { C.ItemTipColor(15424) }
		C_TooltipInfo = nil
		emit({ before = before, after = after, kept = kept, none = { C.ItemTipColor(1) }, notNumber = { C.ItemTipColor("x") } })"#,
		r#"RETRIEVING_ITEM_INFO = "Retrieving item information"
		tipTitle = RETRIEVING_ITEM_INFO
		C_TooltipInfo = { GetItemByID = function()
			local c = tipTitle == RETRIEVING_ITEM_INFO and { r = 1, g = 0.125, b = 0.125 } or { r = 0, g = 0.5, b = 1 }
			return { lines = { { leftText = tipTitle, leftColor = c } } }
		end }
		"#,
	);
	assert_eq!(out["before"], json!({}), "not loaded yet");
	assert_eq!(out["after"], json!([0, 0.5, 1]), "the title line's colour");
	assert_eq!(out["kept"], json!([0, 0.5, 1]), "kept for the session");
	assert_eq!(out["none"], json!({}), "a client without C_TooltipInfo");
	assert_eq!(out["notNumber"], json!({}));
}

// The frFR Forever client's kill objectives: "%1$s : %2$d/%3$d |4personnage tué:personnages tués;", the space
// before the colon sometimes a no-break one. The label is the name alone: no counts, no grammar escape (raw
// "|4…;" in the step window, the tracker or party chat), so it matches the guide's name exactly.
#[test]
fn an_frfr_kill_objective_labels_as_its_name_without_the_counts_or_the_grammar_escape() {
	let out = run(r#"emit({
		C.ObjectiveLabel("Jeune loup : 3/10 |4personnage tué:personnages tués;"),
		C.ObjectiveLabel("Jeune loup\194\160: 1/1 |4personnage tué:personnages tués;"),
		C.ObjectiveLabel("Voyant novice des Sculpte-vents tué: 6/6"),
		C.ObjectiveLabel(" : 0/8 |4personnage tué:personnages tués;"),
		C.ObjectiveLabel("Peau de sanglier\194\160: 2/6"),
		C.ObjectiveLabel("Kobold Vermin slain: 3/10"),
	})"#);
	assert_eq!(out, json!(["Jeune loup", "Jeune loup", "Voyant novice des Sculpte-vents tué", "", "Peau de sanglier", "Kobold Vermin"]));
}

#[test]
fn an_objective_label_without_a_colon_leaves_its_count_to_the_guide_window() {
	let out = run(r#"emit({
		C.ObjectiveLabel("Explora a conciencia el Poblado Peloescarcha 0/1"),
		C.ObjectiveLabel("Explora a conciencia el Poblado Peloescarcha\194\1601 / 1 "),
		C.ObjectiveLabel("3/5 Rebanacabezas Peloescarcha"),
		C.ObjectiveLabel("0/1"),
		C.ObjectiveLabel("Read page 2/5 of the journal"),
		C.ObjectiveLabel("Find model X2/5"),
	})"#);
	assert_eq!(
		out,
		json!(["Explora a conciencia el Poblado Peloescarcha", "Explora a conciencia el Poblado Peloescarcha", "Rebanacabezas Peloescarcha", "", "Read page 2/5 of the journal", "Find model X2/5"])
	);
}
