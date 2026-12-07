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
/// A place farther than HEIGHT_YARDS from every spawn moves onto its nearest spawn within this many yards.
pub const GROUP_YARDS: f64 = 60.0;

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

/// Sets `z` on every place of `records` (the Codex's npcs or objects, by id) that has a height in `spawnz`
/// (spawnz.json's "npc" or "object" table), and moves a place onto its nearest spawn where that is farther than
/// HEIGHT_YARDS. -> the number of places given a height.
pub fn add_heights(records: &V, spawnz: &V, frames: &V) -> usize {
	let mut n = 0;
	for (id, rec) in records.entries() {
		let rows = spawnz.get(&id);
		if !rows.is_arr() {
			continue;
		}
		let rows = rows.items();
		for s in rec.get("spawns").items() {
			if let (Some((z, to)), Some(o)) = (height_at(frames, &rows, &s), s.as_obj()) {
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
		assert_eq!(add_heights(&npcs, &spawnz, &frames), 3);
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
		let spawnz = parse_json(r#"{"260995":[[0,-7620.3,-3205,181,0],[0,-7613.5,-3175.5,180.3,0],[0,-7588,-3199.7,181.6,0],[0,-7547.2,-3144.9,179.2,0],[0,-7542.4,-3199.7,180.1,0],[0,-7507.5,-3178.9,179.9,0]]}"#).unwrap();
		assert_eq!(add_heights(&npcs, &spawnz, &frames), 1);
		let p = &npcs.get("260995").get("spawns").items()[0];
		assert_eq!((p.get("x").num(), p.get("y").num(), p.get("z").num()), (26.97, 34.68, 181.6), "on the nearest miner, in the mine");
	}
}
