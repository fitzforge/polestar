//! Spawn heights for the Codex's NPC and object places (#1024). A place is a map point (`spawns_of` clusters),
//! and a map point has no height: an NPC standing under or over another floor (Apothecary Zamah in the Pools of
//! Vision, under Spirit Rise) is walked to on the top surface. Each place gets `z`, the height of the entity's
//! nearest spawn in spawnz.json within HEIGHT_YARDS of it, as the guides' goals do (forge-guide heights.rs), never
//! a guess; an entity with a single spawn on the place's continent gives it within LONE_YARDS (the place is that
//! spawn read from another source: Clarice Foster's Thunder Bluff point lies 22 yd from her spawn). A place farther
//! than that from every spawn, the middle of a group of them, moves onto its nearest spawn within GROUP_YARDS and
//! takes its height: the middle of a group can lie in the rock between a mine's tunnels, a point no walk reaches on
//! any floor (#4752: the Ogre Miners of Krol'dok's mine, their place 23 yd from the nearest of them, where the
//! grid has only the hill's floors, 244 to 250; the pick-up guide's walk went over the hill). A place with no spawn
//! that near keeps its point and no height.

use forge_guide::js::V;

use super::spawns::frame_of;
use super::util::hypot;

/// How far a place may lie from the spawn whose height it takes (forge-guide's HEIGHT_YARDS).
pub const HEIGHT_YARDS: f64 = 15.0;
/// ... when that spawn is the entity's only one on the continent.
pub const LONE_YARDS: f64 = 40.0;
/// A place farther than HEIGHT_YARDS from every spawn moves onto its nearest spawn within this many yards (KEEP
/// apart).
pub const GROUP_YARDS: f64 = 60.0;

/// `add_heights`' kinds: the Codex's npcs and objects.
pub const NPC: &str = "npc";
pub const OBJECT: &str = "object";

/// A place's world point: (continent, wx, wy), in its own frame (`f: 'e'` Era, else Forever's, else Era's).
fn world(frames: &V, s: &V) -> Option<(f64, f64, f64)> {
	let map = s.get("map").num();
	let era = s.get("f").as_str() == Some("e");
	let fr = if era { frame_of(frames, map, true) } else { frame_of(frames, map, false).or_else(|| frame_of(frames, map, true)) }?;
	Some((fr.c, fr.top + (s.get("y").num() / 100.0) * (fr.bottom - fr.top), fr.left + (s.get("x").num() / 100.0) * (fr.right - fr.left)))
}

/// The map point (x, y in percent, to hundredths: the spawn's own point, which a tenth can move off its floor) of
/// world point (wx, wy) in `place`'s frame, as `world` reads it back.
fn map_point(frames: &V, place: &V, wx: f64, wy: f64) -> Option<(f64, f64)> {
	let map = place.get("map").num();
	let era = place.get("f").as_str() == Some("e");
	let fr = if era { frame_of(frames, map, true) } else { frame_of(frames, map, false).or_else(|| frame_of(frames, map, true)) }?;
	let r2 = |v: f64| (v * 100.0).round() / 100.0;
	Some((r2((wy - fr.left) / (fr.right - fr.left) * 100.0), r2((wx - fr.top) / (fr.bottom - fr.top) * 100.0)))
}

/// The height at `place` of the entity whose spawns (spawnz.json rows `[continent, wx, wy, z, ...]`) are `rows`,
/// and the world point it moves to (the nearest spawn, beyond HEIGHT_YARDS).
fn height_at(frames: &V, rows: &[V], place: &V) -> Option<(f64, Option<(f64, f64)>)> {
	let (c, wx, wy) = world(frames, place)?;
	let mut best: Option<(f64, f64, f64, f64)> = None;
	let mut on_continent = 0;
	for r in rows {
		let (rc, rx, ry, rz) = (r.num_at(0), r.num_at(1), r.num_at(2), r.num_at(3));
		if rc != c || !rz.is_finite() {
			continue;
		}
		on_continent += 1;
		let d = hypot(rx - wx, ry - wy);
		if best.is_none_or(|(bd, ..)| d < bd) {
			best = Some((d, rz, rx, ry));
		}
	}
	let (d, z, rx, ry) = best?;
	let reach = if on_continent == 1 { LONE_YARDS } else { HEIGHT_YARDS };
	if d <= reach {
		Some((z, None))
	} else if d <= GROUP_YARDS {
		Some((z, Some((rx, ry))))
	} else {
		None
	}
}

/// Whether `place` of `kind` `id` is one of KEEP.
fn kept(kind: &str, id: &str, place: &V) -> bool {
	let (map, x, y) = (place.get("map").num(), place.get("x").num(), place.get("y").num());
	KEEP.iter().any(|&(k, i, m, kx, ky)| k == kind && id == i.to_string() && f64::from(m) == map && (kx - x).abs() < 0.001 && (ky - y).abs() < 0.001)
}

/// Sets `z` on every place of `records` (the Codex's npcs or objects, by id; `kind` NPC or OBJECT) that has a
/// height in `spawnz` (spawnz.json's "npc" or "object" table), and moves a place onto its nearest spawn where that
/// is farther than HEIGHT_YARDS, unless KEEP lists it. -> the number of places given a height.
pub fn add_heights(records: &V, spawnz: &V, frames: &V, kind: &str) -> usize {
	let mut n = 0;
	for (id, rec) in records.entries() {
		let rows = spawnz.get(&id);
		if !rows.is_arr() {
			continue;
		}
		let rows = rows.items();
		for s in rec.get("spawns").items() {
			if let (Some((z, to)), Some(o)) = (height_at(frames, &rows, &s), s.as_obj()) {
				if to.is_some() && kept(kind, &id, &s) {
					continue;
				}
				if let Some((x, y)) = to.and_then(|(rx, ry)| map_point(frames, &s, rx, ry)) {
					o.set("x", x);
					o.set("y", y);
				}
				o.set("z", z);
				n += 1;
			}
		}
	}
	n
}

/// Places that keep their point (no move, no height) though no spawn height lies within HEIGHT_YARDS of them:
/// (kind, id, map, x, y) of the place as `spawns_of` gives it. The #5648 sweep (nav eval --reach's, walked ground,
/// 0.4.5's maps) walked every moved place at its old point and its new one: at these, on the same floor as before,
/// the walk to the spawn found no way, or one more than 1.5 times as long against the distance from its start. The
/// gaps are in the walking maps at those spawns, not in the data; listed for the maps after 0.4.5, when the
/// list goes.
const KEEP: &[(&str, u32, u32, f64, f64)] = &[
	(NPC, 584, 1428, 71.1, 85.0),       // Kazon, Redridge Mountains: 73 -> 430 yd, x1.54 against the distance
	(NPC, 735, 1429, 52.2, 68.2),       // Murloc Streamrunner, Elwynn Forest: 141 -> 142 yd, x1.79 against the distance
	(NPC, 1017, 1437, 37.0, 21.6),      // Highland Scytheclaw, Wetlands: 246 -> 328 yd, x1.68 against the distance
	(NPC, 1026, 1437, 25.3, 39.2),      // Bluegill Forager, Wetlands: 160 -> 170 yd, x2.17 against the distance
	(NPC, 1364, 1437, 48.0, 16.0),      // Balgaras the Foul, Wetlands: no walk now (unreachable), 94 yd before
	(NPC, 1522, 1420, 43.8, 32.8),      // Darkeye Bonecaster, Tirisfal Glades: 154 -> 310 yd, x1.67 against the distance
	(NPC, 1548, 1422, 20.4, 51.0),      // Cursed Darkhound, Tirisfal Glades: 155 -> 144 yd, x2.26 against the distance
	(NPC, 1689, 1426, 71.9, 60.6),      // Scarred Crag Boar, Dun Morogh: 532 -> 645 yd, x1.93 against the distance
	(NPC, 1815, 1420, 90.6, 66.5),      // Diseased Black Bear, Western Plaguelands: 122 -> 324 yd, x2.24 against the distance
	(NPC, 2089, 1437, 18.5, 24.3),      // Giant Wetlands Crocolisk, Wetlands: 154 -> 117 yd, x1.69 against the distance
	(NPC, 2253, 1416, 52.1, 44.9),      // Crushridge Brute, Alterac Mountains: 176 -> 267 yd, x2.49 against the distance
	(NPC, 2268, 1424, 29.7, 45.4),      // Hillsbrad Footman, Hillsbrad Foothills: 154 -> 156 yd, x1.89 against the distance
	(NPC, 2323, 1439, 37.3, 91.9),      // Giant Foreststrider, Darkshore: 488 -> 541 yd, x1.75 against the distance
	(NPC, 2522, 1434, 37.4, 81.4),      // Jaguero Stalker, Stranglethorn Vale: 311 -> 185 yd, x1.52 against the distance
	(NPC, 2647, 1425, 65.1, 81.1),      // Vilebranch Soul Eater, The Hinterlands: 374 -> 738 yd, x2.4 against the distance
	(NPC, 2726, 1418, 79.0, 53.2),      // Scorched Guardian, Badlands: 112 -> 550 yd, x2.52 against the distance
	(NPC, 2953, 1412, 61.0, 79.4),      // Bristleback Shaman, Mulgore: no walk now (beside), 191 yd before
	(NPC, 2964, 1443, 82.9, 53.9),      // Windfury Sorceress, Mulgore: 139 -> 734 yd, x1.78 against the distance
	(NPC, 3100, 1413, 64.4, 26.0),      // Elder Mottled Boar, Durotar: 152 -> 166 yd, x1.56 against the distance
	(NPC, 3110, 1411, 36.6, 61.7),      // Dreadmaw Crocolisk, Durotar: 285 -> 328 yd, x1.5 against the distance
	(NPC, 3123, 1413, 64.2, 15.7),      // Bloodtalon Scythemaw, Durotar: 307 -> 261 yd, x1.57 against the distance
	(NPC, 3197, 1411, 52.9, 9.4),       // Burning Blade Fanatic, Durotar: 189 -> 199 yd, x2.53 against the distance
	(NPC, 3791, 1440, 50.8, 38.8),      // Terrowulf Shadow Weaver, Ashenvale: 111 -> 2069 yd, x7.32 against the distance
	(NPC, 3819, 1442, 54.1, 15.5),      // Wildthorn Stalker, Ashenvale: 264 -> 632 yd, x1.54 against the distance
	(NPC, 3824, 1440, 58.5, 67.1),      // Ghostpaw Howler, Ashenvale: 161 -> 216 yd, x1.61 against the distance
	(NPC, 4100, 1441, 28.1, 48.4),      // Screeching Harpy, Thousand Needles: 391 -> 170 yd, x1.75 against the distance
	(NPC, 4126, 1441, 45.9, 59.4),      // Crag Stalker, Thousand Needles: 312 -> 472 yd, x1.71 against the distance
	(NPC, 4133, 1441, 69.7, 87.3),      // Silithid Hive Drone, Thousand Needles: 249 -> 232 yd, x1.56 against the distance
	(NPC, 4281, 1420, 82.6, 30.1),      // Scarlet Scout, Tirisfal Glades: 490 -> 492 yd, x1.53 against the distance
	(NPC, 4282, 1420, 82.5, 29.9),      // Scarlet Magician, Tirisfal Glades: 506 -> 492 yd, x1.56 against the distance
	(NPC, 4324, 1445, 48.2, 79.6),      // Searing Whelp, Dustwallow Marsh: 311 -> 166 yd, x1.59 against the distance
	(NPC, 4329, 1445, 37.8, 68.1),      // Firemane Scout, Dustwallow Marsh: 317 -> 555 yd, x1.64 against the distance
	(NPC, 4329, 1445, 40.7, 65.5),      // Firemane Scout, Dustwallow Marsh: 122 -> 254 yd, x2.97 against the distance
	(NPC, 4341, 1445, 45.3, 20.0),      // Drywallow Crocolisk, Dustwallow Marsh: 114 -> 169 yd, x1.61 against the distance
	(NPC, 4344, 1445, 38.2, 52.8),      // Mottled Drywallow Crocolisk, Dustwallow Marsh: 295 -> 256 yd, x1.53 against the distance
	(NPC, 4392, 1445, 53.9, 53.8),      // Corrosive Swamp Ooze, Dustwallow Marsh: 79 -> 160 yd, x1.78 against the distance
	(NPC, 5247, 1444, 73.3, 63.9),      // Zukk'ash Tunneler, Feralas: 147 -> 116 yd, x1.98 against the distance
	(NPC, 5457, 1446, 31.2, 46.5),      // Centipaar Swarmer, Tanaris: 119 -> 1010 yd, x3.24 against the distance
	(NPC, 5457, 1449, 76.8, 82.6),      // Centipaar Swarmer, Tanaris: 144 -> 1038 yd, x3.3 against the distance
	(NPC, 5844, 1427, 42.6, 32.0),      // Dark Iron Slaver, Searing Gorge: 183 -> 948 yd, x5.55 against the distance
	(NPC, 5852, 1427, 39.4, 57.3),      // Inferno Elemental, Searing Gorge: 412 -> 390 yd, x1.88 against the distance
	(NPC, 6193, 1447, 29.6, 60.4),      // Spitelash Screamer, Azshara: 143 -> 332 yd, x2.25 against the distance
	(NPC, 6378, 1447, 56.6, 18.1),      // Thunderhead Skystormer, Azshara: 239 -> 221 yd, x1.83 against the distance
	(NPC, 6491, 1437, 11.62, 43.36),    // Spirit Healer, Wetlands: 202 -> 430 yd, x1.66 against the distance
	(NPC, 6557, 1449, 47.2, 70.6),      // Primal Ooze, Un'Goro Crater: 297 -> 240 yd, x1.52 against the distance
	(NPC, 6771, 1425, 0.9, 56.6),       // Ravenholdt Assassin, Alterac Mountains: 69 -> 780 yd, x2.32 against the distance
	(NPC, 7118, 1448, 39.0, 47.4),      // Jaedenar Darkweaver, Felwood: no walk now (unreachable), 158 yd before
	(NPC, 8543, 1423, 26.2, 24.2),      // Stitched Horror, Eastern Plaguelands: no walk now (unreachable), 350 yd before
	(NPC, 8563, 1423, 45.6, 12.6),      // Woodsman, Eastern Plaguelands: 170 -> 384 yd, x1.79 against the distance
	(NPC, 8766, 1447, 71.1, 30.3),      // Forest Ooze, Azshara: 64 -> 138 yd, x2.2 against the distance
	(NPC, 8960, 1448, 49.8, 33.3),      // Felpaw Scavenger, Felwood: 115 -> 162 yd, x2.86 against the distance
	(NPC, 9447, 1423, 71.7, 73.4),      // Scarlet Warder, Eastern Plaguelands: no walk now (beside), 202 yd before
	(NPC, 9878, 1448, 42.3, 38.3),      // Entropic Beast, Felwood: 314 -> 327 yd, x1.94 against the distance
	(NPC, 9879, 1448, 42.3, 38.3),      // Entropic Horror, Felwood: 314 -> 327 yd, x1.94 against the distance
	(NPC, 10016, 1448, 48.9, 29.5),     // Tainted Rat, Felwood: 149 -> 152 yd, x2.42 against the distance
	(NPC, 10759, 1441, 34.5, 38.6),     // Grimtotem Stomper, Thousand Needles: 87 -> 806 yd, x3.69 against the distance
	(NPC, 11683, 1440, 72.3, 80.5),     // Horde Shaman, Ashenvale: 266 -> 410 yd, x1.65 against the distance
	(NPC, 11686, 1414, 38.4, 57.9),     // Ghostly Raider, Desolace: 290 -> 269 yd, x3 against the distance
	(NPC, 11723, 1451, 49.8, 24.8),     // Hive'Ashi Sandstalker, Silithus: 333 -> 517 yd, x1.73 against the distance
	(NPC, 11730, 1451, 61.4, 81.7),     // Hive'Regal Ambusher, Silithus: no walk now (no start), 467 yd before
	(NPC, 11732, 1451, 61.6, 73.0),     // Hive'Regal Spitfire, Silithus: 290 -> 662 yd, x3.24 against the distance
	(NPC, 11744, 1451, 20.2, 21.3),     // Dust Stormer, Silithus: no walk now (no start), 209 yd before
	(NPC, 11822, 1450, 45.2, 43.7),     // Moonglade Warden, Moonglade: 169 -> 276 yd, x1.87 against the distance
	(NPC, 12378, 1430, 50.7, 79.4),     // Damned Soul, Deadwind Pass: no walk now (unreachable), 102 yd before
	(NPC, 12802, 1444, 28.7, 71.3),     // Chimaerok Devourer, Feralas: 79 -> 124 yd, x1.53 against the distance
	(NPC, 14991, 1453, 80.23, 36.41),   // League of Arathor Emissary, Stormwind City: 113 -> 187 yd, x2.38 against the distance
	(NPC, 15897, 1450, 36.6, 58.6),     // Large Spotlight, Moonglade: 141 -> 163 yd, x1.69 against the distance
	(NPC, 16228, 1423, 41.1, 34.0),     // Argent Dawn Infantry, Eastern Plaguelands: 320 -> 306 yd, x1.63 against the distance
	(NPC, 16438, 1412, 39.0, 43.2),     // Skeletal Trooper, Mulgore: 169 -> 166 yd, x1.58 against the distance
	(NPC, 252428, 1416, 14.9, 63.0),    // Munchies, Alterac Mountains: 735 -> 491 yd, x1.98 against the distance
	(NPC, 252429, 1416, 14.3, 62.7),    // Prairie Dog, Alterac Mountains: 775 -> 488 yd, x1.87 against the distance
	(NPC, 275164, 1416, 13.3, 61.0),    // Arcane Sentry, Alterac Mountains: 514 -> 661 yd, x1.53 against the distance
	(OBJECT, 2039, 1416, 11.7, 76.4),   // Hidden Strongbox, Alterac Mountains: 146 -> 190 yd, x2.83 against the distance
	(OBJECT, 2039, 1424, 19.1, 15.3),   // Hidden Strongbox, Alterac Mountains: 146 -> 190 yd, x2.83 against the distance
	(OBJECT, 2039, 1421, 70.9, 56.8),   // Hidden Strongbox, Alterac Mountains: 126 -> 190 yd, x2.5 against the distance
	(OBJECT, 2857, 1417, 22.4, 66.2),   // Solid Chest, Arathi Highlands: 1050 -> 1088 yd, x1.53 against the distance
	(OBJECT, 4149, 1434, 33.6, 87.5),   // Solid Chest, Stranglethorn Vale: 84 -> 218 yd, x2.06 against the distance
	(OBJECT, 106318, 1426, 42.1, 48.1), // Battered Chest, Dun Morogh: 334 -> 831 yd, x2.87 against the distance
	(OBJECT, 126049, 1418, 34.7, 13.4), // Magenta Cap Clusters, Loch Modan: 103 -> 1359 yd, x2.6 against the distance
	(OBJECT, 126049, 1432, 34.5, 88.1), // Magenta Cap Clusters, Loch Modan: 343 -> 1359 yd, x3.81 against the distance
	(OBJECT, 128293, 1432, 34.5, 88.1), // Magenta Cap Clusters, Loch Modan: 343 -> 1359 yd, x3.81 against the distance
	(OBJECT, 148515, 1447, 38.0, 60.4), // Tablet of Sael'hai, Azshara: 95 -> 429 yd, x1.89 against the distance
	(OBJECT, 153451, 1425, 67.6, 78.6), // Solid Chest, The Hinterlands: 200 -> 562 yd, x2.56 against the distance
	(OBJECT, 175384, 1441, 17.6, 41.5), // Highperch Wyvern Egg, Thousand Needles: 157 -> 856 yd, x7.22 against the distance
	(OBJECT, 175928, 1441, 35.2, 34.6), // Incendia Agave, Thousand Needles: 189 -> 465 yd, x2.46 against the distance
	(OBJECT, 176583, 1423, 39.8, 26.2), // Golden Sansam, Eastern Plaguelands: 107 -> 299 yd, x1.68 against the distance
	(OBJECT, 176630, 1417, 28.5, 65.5), // Keepsake of Remembrance, Arathi Highlands: 194 -> 245 yd, x1.55 against the distance
	(OBJECT, 176752, 1443, 53.9, 58.9), // Kodo Bones, Desolace: 110 -> 301 yd, x1.71 against the distance
	(OBJECT, 180436, 1451, 21.6, 8.7),  // Twilight Tablet Fragment, Silithus: no walk now (no start), 173 yd before
	(OBJECT, 180436, 1444, 52.7, 82.0), // Twilight Tablet Fragment, Silithus: no walk now (no start), 252 yd before
	(OBJECT, 180658, 1413, 45.1, 23.0), // School of Deviate Fish, The Barrens: 75 -> 191 yd, x2.21 against the distance
	(OBJECT, 180663, 1440, 47.2, 69.7), // Sagefish School, Ashenvale: 155 -> 152 yd, x1.54 against the distance
	(OBJECT, 180663, 1440, 38.5, 48.7), // Sagefish School, Ashenvale: 149 -> 546 yd, x2.35 against the distance
	(OBJECT, 656160, 1420, 30.5, 69.6), // Wilted Peacebloom, Tirisfal Glades: 73 -> 121 yd, x2 against the distance
];

#[cfg(test)]
mod tests {
	use super::*;
	use forge_guide::js::parse_json;

	// Thunder Bluff's frame (map-frames.json) and Apothecary Zamah's spawn (CMaNGOS and the Forever server agree).
	const FRAMES: &str = r#"{"era":{"1456":{"c":1,"left":516.667,"right":-527.083,"top":-850,"bottom":-1545.833}},"forever":{}}"#;

	#[test]
	fn a_place_takes_the_height_of_the_spawn_within_15_yards_of_it_or_40_of_a_lone_spawn_moves_onto_one_within_60_and_none_further() {
		let frames = parse_json(FRAMES).unwrap();
		let npcs = parse_json(
			r#"{"3419":{"spawns":[{"map":1456,"x":22.8,"y":20.9,"f":"e"},{"map":1456,"x":40,"y":40,"f":"e"}]},
			"5543":{"spawns":[{"map":1456,"x":27.2,"y":24.4,"f":"e"}]},
			"9999":{"spawns":[{"map":1456,"x":27.2,"y":24.4,"f":"e"}]},
			"3030":{"spawns":[{"map":1456,"x":22.8,"y":21.1,"f":"e"}]}}"#,
		)
		.unwrap();
		// Clarice Foster's Codex point in Thunder Bluff lies 22 yd from her only spawn; 9999 has the same spawn
		// and another one elsewhere on the continent.
		let spawnz = parse_json(r#"{"3419":[[1,-995.4,278.6,112,250]],"5543":[[1,-1033.7,215.3,110.8]],"9999":[[1,-1033.7,215.3,110.8],[1,-2000,0,50]]}"#).unwrap();
		assert_eq!(add_heights(&npcs, &spawnz, &frames, NPC), 3);
		let zamah = npcs.get("3419").get("spawns").items();
		assert_eq!(zamah[0].get("z").num(), 112.0, "Zamah's place in the Pools of Vision has her height");
		assert!(zamah[1].get("z").is_undef(), "a place far from every spawn has none");
		let clarice = &npcs.get("5543").get("spawns").items()[0];
		assert_eq!((clarice.get("x").num(), clarice.get("y").num(), clarice.get("z").num()), (27.2, 24.4, 110.8), "a lone spawn 22 yd off gives its height, the place stays");
		let other = &npcs.get("9999").get("spawns").items()[0];
		assert_eq!((other.get("x").num(), other.get("y").num(), other.get("z").num()), (28.87, 26.4, 110.8), "one of several 22 yd off: the place moves onto it");
		assert!(npcs.get("3030").get("spawns").items()[0].get("z").is_undef(), "an NPC without spawn heights has none");
	}

	// #4752: the Ogre Miners of Krol'dok's mine in the Riverglades (map 2548, Forever's frame), as Forever's data has
	// them. Their Codex place, the middle of their 18 points, lies in the rock between the mine's tunnels, 22.8 yd
	// from the nearest of the six spawns with a height; it moves onto that spawn, on the mine's floor at 181.6,
	// which the walk from the mine's mouth reaches.
	#[test]
	fn a_group_s_middle_moves_onto_its_nearest_spawn_and_takes_its_height_4752() {
		let frames = parse_json(r#"{"era":{},"forever":{"2548":{"c":0,"left":-1891.666,"right":-6741.666,"top":-6466.666,"bottom":-9700}}}"#).unwrap();
		let npcs = parse_json(r#"{"260995":{"spawns":[{"map":2548,"x":26.6,"y":34.3,"f":null}]}}"#).unwrap();
		let spawnz = parse_json(
			r#"{"260995":[[0,-7620.3,-3205,181,0],[0,-7613.5,-3175.5,180.3,0],[0,-7588,-3199.7,181.6,0],[0,-7547.2,-3144.9,179.2,0],[0,-7542.4,-3199.7,180.1,0],[0,-7507.5,-3178.9,179.9,0]]}"#,
		)
		.unwrap();
		assert_eq!(add_heights(&npcs, &spawnz, &frames, NPC), 1);
		let p = &npcs.get("260995").get("spawns").items()[0];
		assert_eq!((p.get("x").num(), p.get("y").num(), p.get("z").num()), (26.97, 34.68, 181.6), "on the nearest miner, in the mine");
	}

	// Terrowulf Shadow Weavers (Ashenvale, Era's frame): their place lies 20 yd from the nearest spawn with a height,
	// but the walk to that spawn took 2,069 yd where the place's took 111 (#5648's sweep), so KEEP holds it where it
	// is, with no height; an object of the same id is not held.
	#[test]
	fn a_place_on_the_keep_list_keeps_its_point_and_no_height() {
		let frames = parse_json(r#"{"era":{"1440":{"c":1,"left":1700,"right":-4066.667,"top":4672.917,"bottom":829.167}},"forever":{}}"#).unwrap();
		let place = r#"{"spawns":[{"map":1440,"x":50.8,"y":38.8,"f":"e"}]}"#;
		let rows = r#"[[1,3163.6,-1178.2,215.7,300],[1,3166,-1203.2,214.9,300],[1,3172,-1186.5,214.9,300],[1,3172.2,-1183.7,214.9,300],[1,3220.5,-1300.5,239.6,300]]"#;
		let npcs = parse_json(&format!(r#"{{"3791":{place}}}"#)).unwrap();
		let objects = parse_json(&format!(r#"{{"3791":{place}}}"#)).unwrap();
		let spawnz = parse_json(&format!(r#"{{"3791":{rows}}}"#)).unwrap();
		assert_eq!(add_heights(&npcs, &spawnz, &frames, NPC), 0);
		let p = &npcs.get("3791").get("spawns").items()[0];
		assert_eq!((p.get("x").num(), p.get("y").num()), (50.8, 38.8), "the weavers' place stays");
		assert!(p.get("z").is_undef(), "with no height");
		assert_eq!(add_heights(&objects, &spawnz, &frames, OBJECT), 1, "an object 3791 moves");
	}
}
