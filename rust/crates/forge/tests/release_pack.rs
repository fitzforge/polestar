//! `forge release pack` on the compiler's fixtures (tests/fixtures/dsl, tests/fixtures/packs) and fake addon
//! folders: our release's two zips and SHA256SUMS, reproducible, with the GPL and the players' README in
//! Polestar/, the built data addons in and the others named, the Codex refused unless release-safe; another
//! pack's zip with exactly its built files; the missing-data, invalid-pack and foreign-folder refusals.

use forge_release::zip::read_zip;
use std::path::{Path, PathBuf};
use std::process::Command;

fn repo() -> PathBuf {
	Path::new(env!("CARGO_MANIFEST_DIR")).join("../../..").canonicalize().unwrap()
}

fn fixture(rel: &str) -> String {
	repo().join(rel).to_string_lossy().into_owned()
}

fn tmp(name: &str) -> PathBuf {
	let d = Path::new(env!("CARGO_TARGET_TMPDIR")).join("release-pack").join(name);
	let _ = std::fs::remove_dir_all(&d);
	std::fs::create_dir_all(&d).unwrap();
	d
}

struct Run {
	status: i32,
	stdout: String,
	stderr: String,
}

impl Run {
	fn out(&self) -> String {
		format!("{}{}", self.stdout, self.stderr)
	}
}

fn forge(cwd: &Path, args: &[&str]) -> Run {
	let o = Command::new(env!("CARGO_BIN_EXE_forge")).current_dir(cwd).arg("release").arg("pack").args(args).output().unwrap();
	Run { status: o.status.code().unwrap_or(-1), stdout: String::from_utf8(o.stdout).unwrap(), stderr: String::from_utf8(o.stderr).unwrap() }
}

const VERSION: &str = "0.1.0";
const RELEASE: [&str; 7] = ["Polestar", "Polestar_Guides", "Polestar_Nav", "Polestar_FreeMode", "Polestar_Options", "Polestar_Recorder", "Polestar_Codex"];

/// Addon folders as the release reads them (tests/helpers/cli.js fakeAddons): a TOC with the version, a
/// Main.lua, a hidden file never shipped, and a release-safe Codex.
fn fake_addons(dir: &Path, names: &[&str]) {
	for n in names {
		let d = dir.join(n);
		std::fs::create_dir_all(&d).unwrap();
		let files = if *n == "Polestar_Guides" { format!("{}\n\nPack.lua\nMapFrames.lua\nGuides.lua", forge_guide::format::toc_marker()) } else { "\nMain.lua".into() };
		std::fs::write(d.join(format!("{n}.toc")), format!("## Interface: 16001\n## Title: {n}\n## Version: {VERSION}\n{files}\n")).unwrap();
		if *n != "Polestar_Guides" {
			std::fs::write(d.join("Main.lua"), format!("local ADDON, ns = ...\n-- {n}\n")).unwrap();
		}
		if *n == "Polestar_Codex" {
			std::fs::write(d.join("Meta.lua"), "C.Register(\"meta\", {\n\tlocalExtras = false,\n\tsources = {\n\t\t{\n\t\t\tname = \"pfQuest\",\n\t\t},\n\t},\n})\n").unwrap();
			std::fs::write(d.join("LICENSE-DATA.txt"), "Polestar Codex: third-party notices\n").unwrap();
		}
		if *n == "Polestar_QuestDB" || *n == "Polestar_ItemDB" || forge_guide::locales::LOCALE_CODES.iter().any(|l| *n == forge_guide::toc::language_addon(l)) {
			std::fs::write(d.join("LICENSE-DATA.txt"), format!("{n}: third-party notices\n")).unwrap();
		}
		std::fs::write(d.join(".hidden"), "not shipped\n").unwrap();
	}
}

/// A checkout of our release: package.json, guides/pack.json, LICENSE and addon/ with `addons`.
fn checkout(name: &str, addons: &[&str]) -> PathBuf {
	let root = tmp(name);
	std::fs::write(root.join("package.json"), format!("{{\n  \"name\": \"polestar\",\n  \"version\": \"{VERSION}\",\n  \"private\": true\n}}\n")).unwrap();
	std::fs::create_dir_all(root.join("guides")).unwrap();
	std::fs::write(root.join("guides/pack.json"), format!("{{\n\t\"id\": \"guides\",\n\t\"title\": \"Polestar Guides\",\n\t\"author\": \"Polestar\",\n\t\"version\": \"{VERSION}\",\n\t\"license\": \"GPL-3.0-only\",\n\t\"folder\": \"Polestar_Guides\"\n}}\n")).unwrap();
	std::fs::copy(repo().join("LICENSE"), root.join("LICENSE")).unwrap();
	fake_addons(&root.join("addon"), addons);
	root
}

/// `forge release pack` of our release from checkout `root` with the fixture guides and data.
fn pack_ours(root: &Path, dist: &Path) -> Run {
	let (g, d) = (fixture("tests/fixtures/dsl/guides"), fixture("tests/fixtures/dsl/data"));
	forge(root, &["--root", &root.to_string_lossy(), "--guides", &g, "--data", &d, "--dist", &dist.to_string_lossy()])
}

fn names(zip: &Path) -> Vec<String> {
	read_zip(&std::fs::read(zip).unwrap(), u64::MAX).unwrap().into_iter().map(|e| e.name).collect()
}

fn list(dir: &Path) -> Vec<String> {
	let mut v: Vec<String> = std::fs::read_dir(dir).unwrap().flatten().map(|e| e.file_name().to_string_lossy().into_owned()).collect();
	v.sort();
	v
}

fn python_ok(args: &[&str]) -> Option<bool> {
	Command::new("python3").arg("-m").arg("zipfile").args(args).output().ok().map(|o| o.status.success())
}

#[test]
fn pack_zips_polestar_guides_nav_and_codex_and_the_recorder_separately_reproducibly() {
	let root = checkout("ours", &RELEASE);
	let dists = [root.join("dist1"), root.join("dist2")];
	for d in &dists {
		let r = pack_ours(&root, d);
		assert_eq!(r.status, 0, "{}", r.out());
		assert_eq!(list(d), [format!("Polestar-{VERSION}.zip"), format!("Polestar_Recorder-{VERSION}.zip"), "SHA256SUMS".into()]);
	}
	for f in [format!("Polestar-{VERSION}.zip"), format!("Polestar_Recorder-{VERSION}.zip"), "SHA256SUMS".into()] {
		assert_eq!(std::fs::read(dists[0].join(&f)).unwrap(), std::fs::read(dists[1].join(&f)).unwrap(), "{f} differs between runs");
	}
	let zip = dists[0].join(format!("Polestar-{VERSION}.zip"));
	assert_eq!(
		names(&zip),
		[
			"Polestar/",
			"Polestar/LICENSE",
			"Polestar/README.txt",
			"Polestar/Main.lua",
			"Polestar/Polestar.toc",
			"Polestar_Guides/",
			"Polestar_Guides/Guides.lua",
			"Polestar_Guides/LICENSE-DATA.txt",
			"Polestar_Guides/MapFrames.lua",
			"Polestar_Guides/Pack.lua",
			"Polestar_Guides/Polestar_Guides.toc",
			"Polestar_Nav/",
			"Polestar_Nav/Main.lua",
			"Polestar_Nav/Polestar_Nav.toc",
			"Polestar_FreeMode/",
			"Polestar_FreeMode/Main.lua",
			"Polestar_FreeMode/Polestar_FreeMode.toc",
			"Polestar_Options/",
			"Polestar_Options/Main.lua",
			"Polestar_Options/Polestar_Options.toc",
			// The fixture guides are Alliance guides: our pack's Alliance part, built by the pack (format 8).
			"Polestar_Guides_Alliance/",
			"Polestar_Guides_Alliance/Guides.lua",
			"Polestar_Guides_Alliance/LICENSE-DATA.txt",
			"Polestar_Guides_Alliance/Polestar_Guides_Alliance.toc",
			"Polestar_Codex/",
			"Polestar_Codex/LICENSE-DATA.txt",
			"Polestar_Codex/Main.lua",
			"Polestar_Codex/Meta.lua",
			"Polestar_Codex/Polestar_Codex.toc",
		]
	);
	assert_eq!(
		names(&dists[0].join(format!("Polestar_Recorder-{VERSION}.zip"))),
		["Polestar_Recorder/", "Polestar_Recorder/LICENSE", "Polestar_Recorder/Main.lua", "Polestar_Recorder/Polestar_Recorder.toc"]
	);
	// Another implementation reads them too, when there is one.
	if python_ok(&["--help"]).is_some() {
		assert_eq!(python_ok(&["-t", &zip.to_string_lossy()]), Some(true));
	}
}

#[test]
fn pack_zips_polestar_arcade_separately_when_present_without_its_dev_files() {
	let mut addons = RELEASE.to_vec();
	addons.push("Polestar_Arcade");
	let root = checkout("with-arcade", &addons);
	let arcade_dir = root.join("addon/Polestar_Arcade");
	let arcade_license = "GNU GENERAL PUBLIC LICENSE Version 2\n";
	for (rel, body) in [
		("LICENSE", arcade_license),
		("FREEDOOM-COPYING.txt", "BSD-3-Clause\n"),
		("CREDITS.md", "Credits\n"),
		("src/core.lua", "-- core\n"),
		("src/FreedoomArcade.toc", "## Interface: 16001\n"),
		("tools/deploy.sh", "#!/bin/sh\n"),
		("curseforge/logo.png", "png"),
	] {
		let p = arcade_dir.join(rel);
		std::fs::create_dir_all(p.parent().unwrap()).unwrap();
		std::fs::write(p, body).unwrap();
	}
	let dists = [root.join("dist1"), root.join("dist2")];
	let want_files = [format!("Polestar-{VERSION}.zip"), format!("Polestar_Arcade-{VERSION}.zip"), format!("Polestar_Recorder-{VERSION}.zip"), "SHA256SUMS".into()];
	for d in &dists {
		let r = pack_ours(&root, d);
		assert_eq!(r.status, 0, "{}", r.out());
		assert_eq!(list(d), want_files);
	}
	for f in &want_files {
		assert_eq!(std::fs::read(dists[0].join(f)).unwrap(), std::fs::read(dists[1].join(f)).unwrap(), "{f} differs between runs");
	}
	// Main release zip never contains Polestar_Arcade.
	let main_zip = dists[0].join(format!("Polestar-{VERSION}.zip"));
	assert!(!names(&main_zip).iter().any(|n| n.starts_with("Polestar_Arcade/")));
	let main_files = read_zip(&std::fs::read(&main_zip).unwrap(), u64::MAX).unwrap();
	let readme = String::from_utf8(main_files.iter().find(|e| e.name == "Polestar/README.txt").unwrap().data.clone()).unwrap();
	assert!(!readme.contains("     Polestar_Arcade\r\n"));
	assert!(readme.contains("\r\nPolestar_Arcade (a separate zip) is optional:"));
	// Optional Arcade zip keeps its own licence and omits NOT_SHIPPED.
	let arcade_zip = dists[0].join(format!("Polestar_Arcade-{VERSION}.zip"));
	assert_eq!(
		names(&arcade_zip),
		[
			"Polestar_Arcade/",
			"Polestar_Arcade/CREDITS.md",
			"Polestar_Arcade/FREEDOOM-COPYING.txt",
			"Polestar_Arcade/LICENSE",
			"Polestar_Arcade/Main.lua",
			"Polestar_Arcade/Polestar_Arcade.toc",
			"Polestar_Arcade/src/",
			"Polestar_Arcade/src/core.lua",
		]
	);
	let arcade_files = read_zip(&std::fs::read(&arcade_zip).unwrap(), u64::MAX).unwrap();
	assert_eq!(arcade_files.iter().find(|e| e.name == "Polestar_Arcade/LICENSE").unwrap().data, arcade_license.as_bytes());
	// SHA256SUMS covers all three zips.
	let want_sums: String = [format!("Polestar-{VERSION}.zip"), format!("Polestar_Arcade-{VERSION}.zip"), format!("Polestar_Recorder-{VERSION}.zip")]
		.iter()
		.map(|f| format!("{}  {f}\n", forge_release::pack::sha256_hex(&std::fs::read(dists[0].join(f)).unwrap())))
		.collect();
	assert_eq!(std::fs::read_to_string(dists[0].join("SHA256SUMS")).unwrap(), want_sums);
	if Command::new("sha256sum").arg("--version").output().is_ok() {
		assert!(Command::new("sha256sum").arg("-c").arg("SHA256SUMS").current_dir(&dists[0]).output().unwrap().status.success());
	}
}

#[test]
fn the_polestar_folder_carries_the_gpl_and_install_steps_naming_every_folder_shipped() {
	let mut addons = RELEASE.to_vec();
	addons.extend(["Polestar_QuestDB", "Polestar_ItemDB"]);
	let root = checkout("readme", &addons);
	let r = pack_ours(&root, &root.join("dist"));
	assert_eq!(r.status, 0, "{}", r.out());
	let files = read_zip(&std::fs::read(root.join(format!("dist/Polestar-{VERSION}.zip"))).unwrap(), u64::MAX).unwrap();
	let get = |n: &str| files.iter().find(|e| e.name == n).unwrap().data.clone();
	assert_eq!(get("Polestar/LICENSE"), std::fs::read(repo().join("LICENSE")).unwrap());
	let readme = String::from_utf8(get("Polestar/README.txt")).unwrap();
	assert!(readme.starts_with(&format!("Polestar {VERSION}\r\n")));
	for n in ["Polestar", "Polestar_Guides", "Polestar_Nav", "Polestar_FreeMode", "Polestar_Options", "Polestar_QuestDB", "Polestar_ItemDB", "Polestar_Codex"] {
		assert!(readme.contains(&format!("\r\n     {n}\r\n")), "{n}");
	}
	assert!(!readme.contains("     Polestar_Recorder\r\n"));
	// The adapted GPL-3.0-or-later code inside Polestar/ is named where it ships.
	assert!(String::from_utf8(get("Polestar/LICENSE")).unwrap().contains("\nPortions Copyright (C) 2026 Cillian Berragan (Shortest Path Forever,\n"));
}

#[test]
fn pack_writes_sha256sums_for_the_zips_it_wrote() {
	let root = checkout("sums", &RELEASE);
	let dist = root.join("dist");
	assert_eq!(pack_ours(&root, &dist).status, 0);
	let want: String = [format!("Polestar-{VERSION}.zip"), format!("Polestar_Recorder-{VERSION}.zip")]
		.iter()
		.map(|f| format!("{}  {f}\n", forge_release::pack::sha256_hex(&std::fs::read(dist.join(f)).unwrap())))
		.collect();
	assert_eq!(std::fs::read_to_string(dist.join("SHA256SUMS")).unwrap(), want);
	if Command::new("sha256sum").arg("--version").output().is_ok() {
		assert!(Command::new("sha256sum").arg("-c").arg("SHA256SUMS").current_dir(&dist).output().unwrap().status.success());
	}
}

#[test]
fn the_release_zip_includes_the_built_data_addons_and_leaves_out_ones_not_built() {
	let mut addons = RELEASE.to_vec();
	addons.push("Polestar_QuestDB");
	let root = checkout("data-addons", &addons);
	let dist = root.join("dist");
	let r = pack_ours(&root, &dist);
	assert_eq!(r.status, 0, "{}", r.out());
	assert!(r.stdout.contains("note: Polestar_ItemDB not built"), "{}", r.out());
	let tops = |zip: &Path| {
		let mut t: Vec<String> = Vec::new();
		for n in names(zip) {
			let top = n.split('/').next().unwrap().to_string();
			if !t.contains(&top) {
				t.push(top);
			}
		}
		t
	};
	let zip = dist.join(format!("Polestar-{VERSION}.zip"));
	assert_eq!(tops(&zip), ["Polestar", "Polestar_Guides", "Polestar_Nav", "Polestar_FreeMode", "Polestar_Options", "Polestar_Guides_Alliance", "Polestar_QuestDB", "Polestar_Codex"]);
	fake_addons(&root.join("addon"), &["Polestar_ItemDB"]);
	assert_eq!(pack_ours(&root, &dist).status, 0);
	assert_eq!(
		tops(&zip),
		["Polestar", "Polestar_Guides", "Polestar_Nav", "Polestar_FreeMode", "Polestar_Options", "Polestar_Guides_Alliance", "Polestar_QuestDB", "Polestar_ItemDB", "Polestar_Codex"]
	);
	// The language folders last; the folders they replaced are named, never shipped, and so are the ones 0.4.3
	// folded into others (#3507).
	fake_addons(&root.join("addon"), &["Polestar_frFR", "Polestar_Guides_deDE", "Polestar_Names_deDE", "Polestar_Looks", "Polestar_Guides_Orc", "Polestar_Skin_Vellum"]);
	let r = pack_ours(&root, &dist);
	assert_eq!(r.status, 0, "{}", r.out());
	assert_eq!(
		tops(&zip),
		["Polestar", "Polestar_Guides", "Polestar_Nav", "Polestar_FreeMode", "Polestar_Options", "Polestar_Guides_Alliance", "Polestar_QuestDB", "Polestar_ItemDB", "Polestar_Codex", "Polestar_frFR"]
	);
	for old in ["Polestar_Guides_deDE", "Polestar_Names_deDE"] {
		assert!(r.stdout.contains(&format!("note: {old} is left from before 0.3.0")), "{}", r.out());
	}
	for old in ["Polestar_Looks", "Polestar_Guides_Orc", "Polestar_Skin_Vellum"] {
		assert!(r.stdout.contains(&format!("note: {old} is left from before 0.4.3")), "{}", r.out());
	}
}

#[test]
fn pack_refuses_a_release_without_the_codex_or_with_a_local_one_and_writes_no_zip() {
	let none = checkout("no-codex", &["Polestar", "Polestar_Nav", "Polestar_FreeMode", "Polestar_Options", "Polestar_Recorder"]);
	let r = pack_ours(&none, &none.join("dist"));
	assert_eq!(r.status, 1, "{}", r.out());
	assert!(r.stderr.contains("forge release pack: Polestar_Codex not built (run `forge data codex`)"), "{}", r.out());
	assert!(!none.join("dist").exists());

	let local = checkout("local-codex", &RELEASE);
	let meta = local.join("addon/Polestar_Codex/Meta.lua");
	std::fs::write(&meta, std::fs::read_to_string(&meta).unwrap().replace("localExtras = false", "localExtras = true")).unwrap();
	let r = pack_ours(&local, &local.join("dist"));
	assert_eq!(r.status, 1);
	assert!(r.stderr.contains("Polestar_Codex it is a --local-extras build"), "{}", r.out());
	assert!(!local.join("dist").exists());
}

// professions.json is kept, not built, by `forge data build`: pack ships only this forge's build of it from the
// same data and sources, naming the professions that differ; without the source cache it says it did not check.
#[test]
fn pack_refuses_a_professions_json_this_forge_does_not_build_from_the_data_and_writes_no_zip() {
	let unchecked = checkout("professions-unchecked", &RELEASE);
	let r = pack_ours(&unchecked, &unchecked.join("dist"));
	assert_eq!(r.status, 0, "{}", r.out());
	assert!(r.stderr.contains("professions.json not checked against this forge's build: no "), "{}", r.out());

	let root = checkout("professions-stale", &RELEASE);
	copy_dir(&repo().join("tests/fixtures/professions"), &root.join("data/sources"));
	let data = root.join("reference");
	copy_dir(&repo().join("tests/fixtures/dsl/data"), &data);
	let mut o = forge_data::professions::Options::new(&root);
	o.data = data.clone();
	forge_data::professions::write(&data, &forge_data::professions::build(&o).unwrap()).unwrap();
	let (g, d, dist) = (fixture("tests/fixtures/dsl/guides"), data.to_string_lossy().into_owned(), root.join("dist"));
	let pack = || forge(&root, &["--root", &root.to_string_lossy(), "--guides", &g, "--data", &d, "--dist", &dist.to_string_lossy()]);
	let r = pack();
	assert_eq!(r.status, 0, "this forge's build passes: {}", r.out());
	assert!(!r.stderr.contains("professions.json not checked"), "{}", r.out());

	// Another build's file: Tailoring's first rank capped elsewhere.
	let file = data.join("professions.json");
	let mut p: serde_json::Value = serde_json::from_str(&std::fs::read_to_string(&file).unwrap()).unwrap();
	assert_eq!(p["197"]["name"], "Tailoring");
	p["197"]["ranks"][0]["max"] = serde_json::json!(70);
	std::fs::write(&file, p.to_string()).unwrap();
	std::fs::remove_dir_all(&dist).unwrap();
	let r = pack();
	assert_eq!(r.status, 1, "{}", r.out());
	assert!(r.stderr.contains("professions.json is not what this forge builds from the same data and sources (differs in Tailoring)"), "{}", r.out());
	assert!(!dist.exists());
}

#[test]
fn inside_a_pack_pack_writes_its_zip_with_exactly_its_five_files_reproducibly() {
	let dir = tmp("mini");
	copy_dir(&repo().join("tests/fixtures/packs/mini"), &dir);
	let (d, c) = (fixture("tests/fixtures/dsl/data"), fixture("tests/fixtures/packs/context"));
	let run = || forge(&dir.join("guides"), &["--root", &repo().to_string_lossy(), "--data", &d, "--context", &c, "--context-data", &d]);
	let first = run();
	assert_eq!(first.status, 0, "{}", first.out());
	assert_eq!(list(&dir.join("dist")), ["PolestarPack_MiniPack-0.3.0.zip"]);
	let zip = dir.join("dist/PolestarPack_MiniPack-0.3.0.zip");
	let bytes = std::fs::read(&zip).unwrap();
	let entries = read_zip(&bytes, u64::MAX).unwrap();
	let want: Vec<String> = std::iter::once("PolestarPack_MiniPack/".to_string())
		.chain(["Guides.lua", "LICENSE-DATA.txt", "MapFrames.lua", "Pack.lua", "PolestarPack_MiniPack.toc"].iter().map(|f| format!("PolestarPack_MiniPack/{f}")))
		.collect();
	assert_eq!(entries.iter().map(|e| e.name.clone()).collect::<Vec<_>>(), want);
	assert!(String::from_utf8_lossy(&entries.iter().find(|e| e.name.ends_with(".toc")).unwrap().data).contains("## Version: 0.3.0"));
	assert_eq!(run().status, 0);
	assert_eq!(std::fs::read(&zip).unwrap(), bytes, "identical across runs");
}

#[test]
fn a_packs_license_ships_as_license_txt_byte_for_byte() {
	let dir = tmp("license");
	copy_dir(&repo().join("tests/fixtures/packs/mini"), &dir);
	let text = "Mini Pack by Ann is dedicated to the public domain.\n\nThe full licence text.\n";
	std::fs::write(dir.join("LICENSE"), text).unwrap();
	let (d, c) = (fixture("tests/fixtures/dsl/data"), fixture("tests/fixtures/packs/context"));
	let r = forge(&repo(), &["--pack", &dir.to_string_lossy(), "--data", &d, "--context", &c, "--context-data", &d]);
	assert_eq!(r.status, 0, "{}", r.out());
	let entries = read_zip(&std::fs::read(dir.join("dist/PolestarPack_MiniPack-0.3.0.zip")).unwrap(), u64::MAX).unwrap();
	assert_eq!(entries.iter().find(|e| e.name == "PolestarPack_MiniPack/LICENSE.txt").unwrap().data, text.as_bytes());
}

#[test]
fn pack_refuses_a_pack_with_errors_and_writes_nothing() {
	let dir = tmp("escape");
	copy_dir(&repo().join("tests/fixtures/packs/mini"), &dir);
	std::fs::write(dir.join("pack.json"), r#"{"id":"mini","title":"Mini","author":"Ann","version":"1","license":"CC0-1.0","folder":"../escape"}"#).unwrap();
	let (d, c) = (fixture("tests/fixtures/dsl/data"), fixture("tests/fixtures/packs/context"));
	let r = forge(&repo(), &["--pack", &dir.to_string_lossy(), "--data", &d, "--context", &c, "--context-data", &d]);
	assert_eq!(r.status, 1, "{}", r.out());
	assert!(r.stderr.contains("folder \"../escape\" is malformed"), "{}", r.out());
	assert!(!dir.join("dist").exists());
}

#[test]
fn pack_without_reference_data_stops_with_one_error_and_no_data_is_for_a_pack_only() {
	let dir = tmp("nodata");
	copy_dir(&repo().join("tests/fixtures/packs/mini"), &dir);
	let missing = tmp("nodata-missing").join("nope");
	let (d, c) = (fixture("tests/fixtures/dsl/data"), fixture("tests/fixtures/packs/context"));
	let r = forge(&repo(), &["--pack", &dir.to_string_lossy(), "--data", &missing.to_string_lossy(), "--context", &c, "--context-data", &d]);
	assert_eq!(r.status, 1, "{}", r.out());
	assert_eq!(r.stderr.lines().filter(|l| l.contains("error:")).count(), 1, "{}", r.out());
	assert!(r.stderr.contains("error: no reference data: the folder does not exist"), "{}", r.out());
	assert!(r.stderr.trim_end().ends_with("forge release pack: no reference data"), "{}", r.out());
	assert!(!dir.join("dist").exists());
	let ours = forge(&repo(), &["--no-data", "--guides", &fixture("tests/fixtures/dsl/guides")]);
	assert_eq!(ours.status, 2, "{}", ours.out());
	assert!(ours.stderr.contains("--no-data builds a community addon; our release needs the reference data"));
}

#[test]
fn our_guide_folder_is_generated_before_its_toc_is_checked_and_a_foreign_one_is_refused() {
	let root = checkout("generated", &["Polestar", "Polestar_Nav", "Polestar_FreeMode", "Polestar_Options", "Polestar_Recorder", "Polestar_Codex"]);
	let ok = pack_ours(&root, &root.join("dist"));
	assert_eq!(ok.status, 0, "{}", ok.out());
	assert!(!ok.stderr.contains("Polestar_Guides.toc says version"));
	assert!(root.join("addon/Polestar_Guides/Polestar_Guides.toc").exists());

	let foreign = checkout("foreign", &["Polestar", "Polestar_Nav", "Polestar_FreeMode", "Polestar_Options", "Polestar_Recorder", "Polestar_Codex"]);
	std::fs::create_dir_all(foreign.join("addon/Polestar_Guides")).unwrap();
	std::fs::write(foreign.join("addon/Polestar_Guides/mine.txt"), "mine\n").unwrap();
	let bad = pack_ours(&foreign, &foreign.join("dist"));
	assert_eq!(bad.status, 1, "{}", bad.out());
	assert!(bad.stderr.contains("forge release pack: refusing to write into ") && bad.stderr.contains("Polestar_Guides"), "{}", bad.out());
	assert!(!foreign.join("dist").exists());
}

#[test]
fn a_polestar_toc_without_an_interface_line_is_a_clear_error() {
	let root = checkout("no-interface", &["Polestar", "Polestar_Nav", "Polestar_FreeMode", "Polestar_Options", "Polestar_Recorder", "Polestar_Codex"]);
	std::fs::write(root.join("addon/Polestar/Polestar.toc"), "## Title: Polestar\n## Version: 0.1.0\nMain.lua\n").unwrap();
	let r = pack_ours(&root, &root.join("dist"));
	assert_eq!(r.status, 1, "{}", r.out());
	assert!(r.stderr.lines().any(|l| l.starts_with("forge release pack: ") && l.ends_with("Polestar.toc has no ## Interface line")), "{}", r.out());
}

#[test]
fn a_guides_pack_json_with_another_version_is_a_warning_and_the_zips_are_still_written() {
	let root = checkout("other-version", &RELEASE);
	let file = root.join("guides/pack.json");
	std::fs::write(&file, std::fs::read_to_string(&file).unwrap().replace(VERSION, "0.0.1")).unwrap();
	let r = pack_ours(&root, &root.join("dist"));
	assert_eq!(r.status, 0, "{}", r.out());
	assert!(r.stderr.lines().any(|l| l == format!("warning: guides/pack.json says version 0.0.1, package.json says {VERSION}")), "{}", r.out());
	assert!(r.stdout.contains("SHA256SUMS"));
}

/// Polestar's experimental pack in the checkout: experimental/pack.json (`manifest_extra` appended to it) and
/// one guide the fixture data knows.
fn with_experimental(root: &Path, manifest_extra: &str) {
	let dir = root.join("experimental/guides");
	std::fs::create_dir_all(&dir).unwrap();
	std::fs::write(
		root.join("experimental/pack.json"),
		format!("{{\n\t\"id\": \"polestar-experimental\",\n\t\"title\": \"Polestar Experimental\",\n\t\"author\": \"Polestar\",\n\t\"version\": \"{VERSION}\",\n\t\"license\": \"GPL-3.0-only\",\n\t\"notes\": \"Experimental guides.\"{manifest_extra}\n}}\n"),
	)
	.unwrap();
	std::fs::write(
		dir.join("elwynn.guide"),
		"guide polestar-experimental/elwynn\ntitle Elwynn preview\nfaction Alliance\nlevels 1-6\nzone Elwynn Forest\n\nstep Kobold camp\n  goto 47.6,35.1 \"Kobold camp\"\n",
	)
	.unwrap();
}

fn tops(zip: &Path) -> Vec<String> {
	let mut t: Vec<String> = Vec::new();
	for n in names(zip) {
		let top = n.split('/').next().unwrap().to_string();
		if !t.contains(&top) {
			t.push(top);
		}
	}
	t
}

#[test]
fn pack_builds_the_experimental_pack_from_experimental_into_polestar_and_ships_it_there() {
	let root = checkout("experimental", &RELEASE);
	with_experimental(&root, "");
	let dists = [root.join("dist1"), root.join("dist2")];
	for d in &dists {
		let r = pack_ours(&root, d);
		assert_eq!(r.status, 0, "{}", r.out());
		assert!(r.stdout.contains("Polestar/Experimental: 1 guide"), "{}", r.out());
	}
	let file = format!("Polestar-{VERSION}.zip");
	assert_eq!(std::fs::read(dists[0].join(&file)).unwrap(), std::fs::read(dists[1].join(&file)).unwrap(), "reproducible");
	let zip = dists[0].join(&file);
	// Inside Polestar (#3507): no folder of its own.
	assert_eq!(tops(&zip), ["Polestar", "Polestar_Guides", "Polestar_Nav", "Polestar_FreeMode", "Polestar_Options", "Polestar_Guides_Alliance", "Polestar_Codex"]);
	let files = read_zip(&std::fs::read(&zip).unwrap(), u64::MAX).unwrap();
	let mine: Vec<&str> = files.iter().map(|e| e.name.as_str()).filter(|n| n.starts_with("Polestar/Experimental/")).collect();
	assert_eq!(mine, ["Polestar/Experimental/", "Polestar/Experimental/Guides.lua", "Polestar/Experimental/LICENSE-DATA.txt", "Polestar/Experimental/MapFrames.lua", "Polestar/Experimental/Pack.lua"]);
	let get = |n: &str| String::from_utf8(files.iter().find(|e| e.name == n).unwrap().data.clone()).unwrap();
	let pack = get("Polestar/Experimental/Pack.lua");
	for field in ["id = \"polestar-experimental\"", "title = \"Polestar Experimental\"", "author = \"Polestar\"", &format!("version = \"{VERSION}\""), "notes = \"Experimental guides.\""] {
		assert!(pack.contains(field), "{field} in\n{pack}");
	}
	let guides = get("Polestar/Experimental/Guides.lua");
	assert!(guides.contains("\nPolestar.DeferGuides(\"polestar-experimental\", function()\n") && guides.contains("id = \"polestar-experimental/elwynn\""), "{guides}");
	// Written into the checkout too, as our guides are.
	assert_eq!(std::fs::read_to_string(root.join("addon/Polestar/Experimental/Pack.lua")).unwrap(), pack);
}

#[test]
fn the_experimental_pack_json_is_checked_as_a_community_pack_s_its_errors_stop_the_release_and_it_never_ships_alone() {
	// A Polestar_ folder in its pack.json: the community rule holds for it too.
	let folder = checkout("experimental-folder", &RELEASE);
	with_experimental(&folder, ",\n\t\"folder\": \"Polestar_Experimental\"");
	let r = pack_ours(&folder, &folder.join("dist"));
	assert_eq!(r.status, 1, "{}", r.out());
	assert!(r.stderr.contains("folder \"Polestar_Experimental\" looks like one of Polestar's own addons"), "{}", r.out());
	assert!(!folder.join("dist").exists());
	// Not Polestar's.
	let author = checkout("experimental-author", &RELEASE);
	with_experimental(&author, "");
	let file = author.join("experimental/pack.json");
	std::fs::write(&file, std::fs::read_to_string(&file).unwrap().replace("\"author\": \"Polestar\"", "\"author\": \"Joe\"")).unwrap();
	let r = pack_ours(&author, &author.join("dist"));
	assert_eq!(r.status, 1, "{}", r.out());
	assert!(r.stderr.contains("experimental/pack.json: author is \"Joe\""), "{}", r.out());
	// An error in its guides stops the release before anything is written.
	let broken = checkout("experimental-broken", &RELEASE);
	with_experimental(&broken, "");
	std::fs::write(broken.join("experimental/guides/stray.guide"), "guide joe/stray\ntitle Stray\nlevels 1-6\nzone Elwynn Forest\n\nstep Camp\n  goto 47.6,35.1 \"Kobold camp\"\n").unwrap();
	let r = pack_ours(&broken, &broken.join("dist"));
	assert_eq!(r.status, 1, "{}", r.out());
	assert!(r.stderr.contains("1 error in experimental (forge guide lint experimental for details)"), "{}", r.out());
	assert!(!broken.join("dist").exists());
	assert!(!broken.join("addon/Polestar/Experimental").exists());
	// Without experimental/ Polestar ships without it, saying so.
	let none = checkout("no-experimental", &RELEASE);
	let r = pack_ours(&none, &none.join("dist"));
	assert_eq!(r.status, 0, "{}", r.out());
	assert!(r.stdout.contains("note: no experimental/pack.json; Polestar ships without addon/Polestar/Experimental"), "{}", r.out());
	assert!(!names(&none.join(format!("dist/Polestar-{VERSION}.zip"))).iter().any(|n| n.starts_with("Polestar/Experimental/")));
	// Never a zip of its own: it ships inside ours.
	let root = checkout("experimental-alone", &RELEASE);
	with_experimental(&root, "");
	let d = fixture("tests/fixtures/dsl/data");
	let alone = forge(&root.join("experimental"), &["--root", &root.to_string_lossy(), "--data", &d]);
	assert_eq!(alone.status, 1, "{}", alone.out());
	assert!(alone.stderr.contains("is Polestar's own pack, shipped inside our release"), "{}", alone.out());
	assert!(!root.join("experimental/dist").exists());
}

#[test]
fn pack_takes_the_pack_folder_as_its_one_argument_and_two_folders_exit_2() {
	let dir = tmp("joe");
	copy_dir(&repo().join("tests/fixtures/packs/joe"), &dir);
	let other = tmp("joe-other");
	copy_dir(&repo().join("tests/fixtures/packs/joe"), &other);
	let elsewhere = tmp("joe-elsewhere");
	let (d, c) = (fixture("tests/fixtures/dsl/data"), fixture("tests/fixtures/packs/context"));
	let root = repo().to_string_lossy().into_owned();
	let dist_before = std::fs::read_dir(repo().join("dist")).map(|r| r.count()).ok();
	let ctx = ["--root", &root, "--data", &d, "--context", &c, "--context-data", &d];
	let with = |first: &[&str]| forge(&elsewhere, &[first, &ctx[..]].concat());
	let (p, o, e) = (dir.to_string_lossy().into_owned(), other.to_string_lossy().into_owned(), elsewhere.to_string_lossy().into_owned());
	let ok = with(&[&p]);
	assert_eq!(ok.status, 0, "{}", ok.out());
	assert_eq!(list(&dir.join("dist")), ["PolestarPack_Joe-1.2.0.zip"]);
	// Our own release folder and the working directory are left alone.
	assert_eq!(std::fs::read_dir(repo().join("dist")).map(|r| r.count()).ok(), dist_before);
	assert!(list(&elsewhere).is_empty());
	let two = with(&[&p, &o]);
	assert_eq!(two.status, 2, "{}", two.out());
	assert!(two.stderr.contains("one pack folder only, got 2"), "{}", two.out());
	let both = with(&[&p, "--pack", &p]);
	assert_eq!(both.status, 2);
	assert!(both.stderr.contains("the pack folder is named twice"), "{}", both.out());
	let none = with(&[&e]);
	assert_eq!(none.status, 2);
	assert!(none.stderr.contains("no pack.json in "), "{}", none.out());
}

/// The fixture guides copied into `root/guides` with a legs.json for every leveling guide but `unbaked`:
/// baked on their current leg ends, 02-elwynn's on ends it has since changed unless `fresh`.
fn guides_with_legs(root: &Path, fresh: bool, unbaked: Option<&str>) -> PathBuf {
	let guides = root.join("guides");
	copy_dir(&repo().join("tests/fixtures/dsl/guides"), &guides);
	let mut diag = forge_guide::diag::Diagnostics::new();
	let data = forge_guide::project::load_project_data(&repo().join("tests/fixtures/dsl/data"), &mut diag).unwrap();
	let (manifest, _) = forge_guide::manifest::read_manifest(&guides, true);
	let project = forge_guide::project::compile_project(&guides, &manifest.unwrap(), &data, diag, false, None);
	let mut legs = serde_json::Map::new();
	for g in project.guides.iter() {
		let Some(sides) = forge_guide::project::legs_sides(g) else { continue };
		let id = g.get("id").to_js_string();
		if Some(id.as_str()) == unbaked {
			continue;
		}
		let entry = |side: Option<&str>| {
			let hash = if fresh || id != "forever/alliance/human/02-elwynn" { forge_guide::bake::guide_hash_for(g, &data.map_frames, side) } else { "000000000000".into() };
			serde_json::json!({ "hash": hash, "steps": { "1": "CgA" } })
		};
		let e = match sides.as_slice() {
			[(None, _)] => entry(None),
			_ => {
				let by: serde_json::Map<String, serde_json::Value> = sides.iter().map(|(f, _)| (f.unwrap_or_default().to_string(), entry(*f))).collect();
				let mut m = serde_json::Map::new();
				m.insert(forge_guide::bake::SIDES.to_string(), serde_json::Value::Object(by));
				serde_json::Value::Object(m)
			}
		};
		legs.insert(id.clone(), e);
	}
	let doc = serde_json::json!({ "schema": 1, "grid": "test maps", "legs": legs });
	std::fs::write(guides.join("legs.json"), serde_json::to_string_pretty(&doc).unwrap() + "\n").unwrap();
	guides
}

#[test]
fn pack_refuses_leveling_guides_legs_json_has_no_legs_for() {
	let root = checkout("unbaked-legs", &RELEASE);
	let guides = guides_with_legs(&root, true, Some("forever/alliance/human/02-elwynn"));
	let dist = root.join("dist");
	let d = fixture("tests/fixtures/dsl/data");
	let r = forge(&root, &["--root", &root.to_string_lossy(), "--guides", &guides.to_string_lossy(), "--data", &d, "--dist", &dist.to_string_lossy()]);
	assert_eq!(r.status, 1, "{}", r.out());
	assert!(r.stderr.contains("1 leveling guide has no legs in"), "{}", r.out());
	assert!(r.stderr.contains("\n  forever/alliance/human/02-elwynn\n"), "{}", r.out());
	assert!(!r.stderr.contains("changed since"), "{}", r.out());
	assert!(!dist.exists(), "no zip");
}

#[test]
fn pack_refuses_guides_whose_legs_are_stale_naming_each_and_writes_no_zip() {
	let root = checkout("stale-legs", &RELEASE);
	let guides = guides_with_legs(&root, false, None);
	let dist = root.join("dist");
	let d = fixture("tests/fixtures/dsl/data");
	let r = forge(&root, &["--root", &root.to_string_lossy(), "--guides", &guides.to_string_lossy(), "--data", &d, "--dist", &dist.to_string_lossy()]);
	assert_eq!(r.status, 1, "{}", r.out());
	assert!(r.stderr.contains("1 guide changed since"), "{}", r.out());
	assert!(r.stderr.contains("\n  forever/alliance/human/02-elwynn\n"), "{}", r.out());
	assert!(r.stderr.contains("--bake"), "{}", r.out());
	assert!(!dist.exists(), "no zip: {:?}", std::fs::read_dir(&dist).map(|d| d.count()).ok());
}

// Since 0.4.3 (#3507) our pack's legs ship in the faction part: shared legs in Legs.lua and race-only legs
// in Legs_<race>.lua (the fixture guides are Alliance's: 02-elwynn shared in Legs.lua, 01-northshire Human
// in Legs_Human.lua), and no race part does.
#[test]
fn pack_ships_current_legs_in_the_faction_part() {
	let root = checkout("fresh-legs", &RELEASE);
	let guides = guides_with_legs(&root, true, None);
	let dist = root.join("dist");
	let d = fixture("tests/fixtures/dsl/data");
	let r = forge(&root, &["--root", &root.to_string_lossy(), "--guides", &guides.to_string_lossy(), "--data", &d, "--dist", &dist.to_string_lossy()]);
	assert_eq!(r.status, 0, "{}", r.out());
	let names = names(&dist.join(format!("Polestar-{VERSION}.zip")));
	assert!(names.iter().any(|n| n == "Polestar_Guides_Alliance/Legs.lua"), "{names:?}");
	assert!(names.iter().any(|n| n == "Polestar_Guides_Alliance/Legs_Human.lua"), "{names:?}");
	assert!(!names.iter().any(|n| n == "Polestar_Guides_Alliance/Legs_Dwarf.lua" || n.starts_with("Polestar_Guides_Human/")), "{names:?}");
}

#[test]
fn bake_options_go_with_bake_and_our_release_only() {
	let root = checkout("bake-usage", &RELEASE);
	let r = forge(&root, &["--root", &root.to_string_lossy(), "--grid", "/nowhere"]);
	assert_eq!(r.status, 2, "{}", r.out());
	assert!(r.stderr.contains("--grid goes with --bake"), "{}", r.out());
	let joe = tmp("joe-bake");
	copy_dir(&repo().join("tests/fixtures/packs/joe"), &joe);
	let r = forge(&root, &[&joe.to_string_lossy(), "--root", &root.to_string_lossy(), "--bake"]);
	assert_eq!(r.status, 2, "{}", r.out());
	assert!(r.stderr.contains("--bake is for our release"), "{}", r.out());
}

fn copy_dir(from: &Path, to: &Path) {
	std::fs::create_dir_all(to).unwrap();
	for e in std::fs::read_dir(from).unwrap().flatten() {
		let p = e.path();
		if p.is_dir() {
			copy_dir(&p, &to.join(e.file_name()));
		} else {
			std::fs::copy(&p, to.join(e.file_name())).unwrap();
		}
	}
}
