//! `forge data escorts`: every known escort quest id from data/forever/quests.json (with
//! forever-db/corrections/quests.json overlaid, by the guide compiler's own escort rule
//! `forge_guide::escort::is_escort`) -> addon/Polestar/Core/EscortQuests.lua. Same inputs give
//! byte-identical output.
//!
//! Read by Engine.EscortQuest (Core/Engine.lua) so Automation holds any escort quest in a group
//! (#2708), including one the active guide does not hold. The ids ship as one space-delimited
//! string, ascending (Core/ClassQuestList.lua style), so the resident memory cost stays tiny.

use std::collections::BTreeSet;
use std::path::Path;

use forge_guide::escort::is_escort;
use forge_guide::js::{parse_json, V};

pub const COMMAND: &str = "forge data escorts";
/// Ids a line of the generated file holds.
const PER_LINE: usize = 16;

fn overlay(q: &V, cq: &V) -> Option<V> {
	if cq.get("remove").truthy() {
		return None;
	}
	let out = match q {
		V::Obj(o) => V::Obj(o.spread()),
		_ => V::obj(),
	};
	for (k, v) in cq.get("set").entries() {
		out.set(&k, v);
	}
	Some(out)
}

/// Every escort quest id in `quests` (data/forever/quests.json), with `quest_corrections`
/// (forever-db/corrections/quests.json) applied over it when given.
pub fn escort_quest_ids(quests: &V, quest_corrections: Option<&V>) -> BTreeSet<i64> {
	let mut ids = BTreeSet::new();
	for (k, q) in quests.entries() {
		let Ok(id) = k.parse::<i64>() else { continue };
		if id <= 0 {
			continue;
		}
		let eff = match quest_corrections.map(|c| c.get(&k)).filter(|cq| !cq.is_undef()) {
			Some(cq) => match overlay(&q, &cq) {
				Some(merged) => merged,
				None => continue,
			},
			None => q,
		};
		if is_escort(&eff) {
			ids.insert(id);
		}
	}
	if let Some(corr) = quest_corrections {
		for (k, cq) in corr.entries() {
			if k.starts_with('_') || quests.has(&k) {
				continue;
			}
			let Ok(id) = k.parse::<i64>() else { continue };
			if id <= 0 {
				continue;
			}
			if let Some(created) = overlay(&V::Undef, &cq) {
				if is_escort(&created) {
					ids.insert(id);
				}
			}
		}
	}
	ids
}

/// The Lua file: a space-delimited ascending string of quest ids and `EscortQuests.IsEscort(q)`.
pub fn emit(ids: &BTreeSet<i64>) -> String {
	let mut l = vec![
		forge_guide::emit::header("lua", COMMAND, "data/forever/quests.json and forever-db/corrections/quests.json"),
		format!("-- Every known escort quest id ({} ids, ascending; rust/crates/forge-data/src/escorts.rs).", ids.len()),
		"-- Read by Engine.EscortQuest (Core/Engine.lua) so Automation holds any escort in a group (#2708).".into(),
		String::new(),
		"local ADDON, ns = ...".into(),
		"local find = string.find".into(),
		String::new(),
		"local EscortQuests = {".into(),
	];
	let nums: Vec<String> = ids.iter().map(|id| id.to_string()).collect();
	if nums.is_empty() {
		l.push("\tids = \" \",".into());
	} else {
		l.push("\tids =".into());
		let chunks: Vec<&[String]> = nums.chunks(PER_LINE).collect();
		for (i, chunk) in chunks.iter().enumerate() {
			let lead = if i == 0 { " " } else { "" };
			let tail = if i + 1 == chunks.len() { " \"," } else { " \" .." };
			l.push(format!("\t\t\"{lead}{}{tail}", chunk.join(" ")));
		}
	}
	l.extend([
		"}".into(),
		String::new(),
		"function EscortQuests.IsEscort(q)".into(),
		"\treturn type(q) == \"number\" and find(EscortQuests.ids, \" \" .. q .. \" \", 1, true) ~= nil".into(),
		"end".into(),
		String::new(),
		"ns.EscortQuests = EscortQuests".into(),
	]);
	l.join("\n") + "\n"
}

/// EscortQuests.lua from data/forever/quests.json and (when present) forever-db/corrections.
/// -> (the ids, the Lua)
pub fn build(data: &Path, corrections: Option<&Path>) -> Result<(BTreeSet<i64>, String), String> {
	let file = data.join("quests.json");
	let text = std::fs::read_to_string(&file).map_err(|_| format!("missing {} (run: forge data build)", file.display()))?;
	let quests = parse_json(&text).map_err(|e| format!("{}: {e}", file.display()))?;
	let quest_corr = match corrections {
		Some(p) if p.exists() => {
			let c = crate::corrections::load(p)?;
			let q = c.get("quests");
			Some(if matches!(q, V::Obj(_)) { q } else { c })
		}
		_ => None,
	};
	let ids = escort_quest_ids(&quests, quest_corr.as_ref());
	let lua = emit(&ids);
	Ok((ids, lua))
}

#[cfg(test)]
mod tests {
	use super::*;

	fn set(v: &[i64]) -> BTreeSet<i64> {
		v.iter().copied().collect()
	}

	#[test]
	fn detects_escorts_by_text_and_applies_corrections_both_ways() {
		let quests = parse_json(
			r#"{
				"155": { "title": "The Defias Brotherhood", "objectives": [{ "type": "event", "text": "Escort The Defias Traitor to discover where VanCleef is hiding" }] },
				"87491": { "title": "Spark of Freedom", "objectiveText": "Escort the captive fire elemental out of Dun Modr." },
				"994": { "title": "Escape Through Force", "objectiveText": "Protect Volcor until you reach the road." },
				"4492": { "title": "Lost!", "objectives": [{ "type": "event", "text": "Escort Ringo to Spraggle Frock" }], "escort": false },
				"9990": { "title": "Removed Escort", "objectiveText": "Escort someone" },
				"7": { "title": "Kobold Camp Cleanup", "objectiveText": "Kill 10 Kobold Vermin." }
			}"#,
		)
		.unwrap();
		let corr = parse_json(
			r#"{
				"_about": "test",
				"994": { "set": { "escort": true } },
				"9990": { "remove": true },
				"94963": { "set": { "title": "Biting the Hand", "escort": true } },
				"94992": { "set": { "title": "Rescue Roundup", "objectives": [{ "type": "event", "text": "Escort the lost horse" }] } }
			}"#,
		)
		.unwrap();
		let ids = escort_quest_ids(&quests, Some(&corr));
		assert_eq!(ids, set(&[155, 994, 87491, 94963, 94992]));
	}

	#[test]
	fn emits_space_delimited_ascending_ids_and_valid_empty_table() {
		let lua = emit(&set(&[97331, 155, 994]));
		assert!(lua.starts_with("-- Generated by `forge data escorts`"), "{lua}");
		assert!(lua.contains("\t\t\" 155 994 97331 \",\n"), "{lua}");
		assert!(lua.contains("ns.EscortQuests = EscortQuests\n"), "{lua}");
		let empty = emit(&BTreeSet::new());
		assert!(empty.contains("\tids = \" \",\n"), "{empty}");
	}
}
