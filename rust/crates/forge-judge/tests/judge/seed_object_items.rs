//! The #289 seed (a quest item picked up from objects is collected at one of the objects' spawns) on a
//! guide of its own: a fishing collect points at the water it is fished from, not at an object, so it
//! passes away from the objects (#4853); any other collect of an object's item away from its objects
//! still fails.
//!
//! The data is the data slice with Gnomish Tools (4863, from the toolboxes along the Durotar shore,
//! object 3236) marked as a quest item, which the slice leaves out.

use crate::common;
use forge_judge::seed::{run, Ctx};
use std::path::{Path, PathBuf};

const SEED: &str = "#289: a quest item picked up from objects is collected at one of the objects' spawns";

/// The data slice copied to `<CARGO_TARGET_TMPDIR>/<name>-data`, Gnomish Tools a quest item.
fn data(name: &str) -> PathBuf {
	let dir = Path::new(env!("CARGO_TARGET_TMPDIR")).join(format!("{name}-data"));
	let _ = std::fs::remove_dir_all(&dir);
	std::fs::create_dir_all(&dir).unwrap();
	for e in std::fs::read_dir(common::data()).unwrap() {
		let e = e.unwrap();
		std::fs::copy(e.path(), dir.join(e.file_name())).unwrap();
	}
	let items = dir.join("items.json");
	let mut v: serde_json::Value = serde_json::from_slice(&std::fs::read(&items).unwrap()).unwrap();
	v["4863"]["questItem"] = true.into();
	std::fs::write(&items, serde_json::to_vec(&v).unwrap()).unwrap();
	dir
}

/// The #289 seed's failures on one guide (`body`: its steps) in a guides folder of its own.
fn failures(name: &str, body: &str) -> Vec<String> {
	let guides = Path::new(env!("CARGO_TARGET_TMPDIR")).join(format!("{name}-guides"));
	let _ = std::fs::remove_dir_all(&guides);
	std::fs::create_dir_all(guides.join("forever/professions")).unwrap();
	let head = "guide forever/professions/toolboxes\ntitle Toolboxes\ncategory Professions\nlevels 1-60\nzone Durotar\n\n";
	std::fs::write(guides.join("forever/professions/toolboxes.guide"), format!("{head}{body}")).unwrap();
	let ctx = Ctx::new(&guides, &data(name), &common::root()).unwrap();
	let out = run(&ctx, Some(SEED)).into_iter().find(|o| o.name == SEED).expect("the #289 seed runs");
	out.failures
}

#[test]
fn a_fishing_collect_is_not_read_as_an_object_pickup_4853() {
	// 40,20 is well north of the toolboxes (about 62,61).
	let fished = failures("seed289-fished", "step Fish by the toolboxes\n  collect 4863 x1 gather Fishing 225 @40.0,20.0\n");
	assert_eq!(fished, Vec::<String>::new(), "a fishing collect is caught from the water, wherever the objects are");
}

#[test]
fn an_object_collect_away_from_its_objects_still_fails_289() {
	let away = failures("seed289-away", "step The wreckage\n  collect 4863 x1 @40.0,20.0\n");
	assert_eq!(away.len(), 1, "{away:?}");
	assert!(away[0].contains("collect 4863 @40,20") && away[0].contains("from its objects"), "{away:?}");
	let near = failures("seed289-near", "step The wreckage\n  collect 4863 x1 @62.1,60.7\n");
	assert_eq!(near, Vec::<String>::new(), "at the toolboxes");
}
