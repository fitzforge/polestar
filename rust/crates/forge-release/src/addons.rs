//! Which addon folders a release ships, and whether the Codex may ship.

use std::path::Path;

/// Always in the release: the addon (with the game looks and Hearth, the Skin API's checks, the tab styles and
/// our experimental guides inside it since 0.4.3), our guides, the walking router and maps, and the settings
/// window and the quest-log modes, Free mode and the finished-quest planner (loaded on demand; all committed).
pub const RELEASE_ADDONS: [&str; 5] = ["Polestar", "Polestar_Guides", "Polestar_Nav", "Polestar_FreeMode", "Polestar_Options"];
/// The Language setting's early copy: one saved variable, in a folder that loads before Polestar so Polestar's
/// files load in the chosen language (Core/Locale.lua); shipped when present (committed), right after the
/// settings.
pub const LANGUAGE: &str = "Polestar_Language";
/// Our ten skins and the Atlas layout, one folder loaded on demand with the first one used or listed (#3507:
/// their own folders before 0.4.3; not in the settings folder, so a player on one of them never loads the
/// settings for it); shipped when present (committed), right after the settings.
pub const SKINS: &str = "Polestar_Skins";
/// Freedoom Arcade by petllama, Sky Jewels by RikyZ90 and Tetris by beemerwt, loaded on demand the first time
/// Play is pressed; shipped in its own optional zip (`Polestar_Arcade-<version>.zip`, GPL-2.0-or-later: LICENSE,
/// FREEDOOM-COPYING.txt, CREDITS.md) when present.
pub const ARCADE: &str = "Polestar_Arcade";
/// The ground trail (#705): its painter and introduction, loaded on demand when the trail is turned on or its
/// introduction opens; shipped when present (committed), right after our skins.
pub const GROUND_TRAIL: &str = "Polestar_GroundTrail";
/// The group finder (players on the same quests), loaded at login while it is on or when turned on; shipped when
/// present (committed), right after the ground trail.
pub const GROUP_FINDER: &str = "Polestar_GroupFinder";
/// Parts of a shipped folder that stay in the repository and out of the release zip (archive paths; a name
/// ending in `/` is a folder and everything in it): Freedoom Arcade's own build, test and publish scripts, its
/// CurseForge page images, and the standalone addon's TOC under src/ (the client never reads a TOC there).
/// Its licences, credits, README and changelog ship.
pub const NOT_SHIPPED: &[&str] = &["Polestar_Arcade/tools/", "Polestar_Arcade/curseforge/", "Polestar_Arcade/src/FreedoomArcade.toc"];
/// The Codex folder (Lookup, Dungeons and Rares read it): a release refuses to go without it.
pub const CODEX: &str = "Polestar_Codex";
/// The optional recorder, in a zip of its own.
pub const RECORDER: &str = "Polestar_Recorder";
/// The folders 0.4.3 folded into others (#3507), which no release ships any more: the game looks, the Skin
/// API's checks, the tab styles and the experimental guides went into Polestar; our skins and the Atlas
/// layout into Polestar_Skins; the race parts into their faction parts (Polestar_Guides_Alliance,
/// _Horde). Core/Data.lua's FOLDED has the same; the Polestar Client deletes them on update.
pub const FOLDED_ADDONS: &[&str] = &[
	"Polestar_Looks",
	"Polestar_SkinAPI",
	"Polestar_TabStyles",
	"Polestar_Experimental",
	"Polestar_Layout_Atlas",
	"Polestar_Skin_Vellum",
	"Polestar_Skin_Lumen",
	"Polestar_Skin_Beacon",
	"Polestar_Skin_Aurora",
	"Polestar_Skin_Hairline",
	"Polestar_Skin_Umbra",
	"Polestar_Skin_Waymark",
	"Polestar_Skin_Lanterns",
	"Polestar_Skin_Sheen",
	"Polestar_Skin_Atlas",
	"Polestar_Guides_Human",
	"Polestar_Guides_Orc",
	"Polestar_Guides_Dwarf",
	"Polestar_Guides_NightElf",
	"Polestar_Guides_Scourge",
	"Polestar_Guides_Tauren",
	"Polestar_Guides_Gnome",
	"Polestar_Guides_Troll",
	"Polestar_Guides_Skyborne",
];

/// The generated data addons, shipped when built: the quest and item databases, the Codex, then the
/// language folders `Polestar_<locale>` (our guides' texts and the game's names in each language).
pub fn data_addons() -> Vec<String> {
	let mut out: Vec<String> = ["Polestar_QuestDB", "Polestar_ItemDB", CODEX].iter().map(|s| s.to_string()).collect();
	out.extend(forge_guide::locales::LOCALE_CODES.iter().map(|l| forge_guide::toc::language_addon(l)));
	out
}

/// The release's addon folders present under `addons` in load order, and the data addons left out
/// because they are not built (no `<name>/<name>.toc`).
pub struct Release {
	pub names: Vec<String>,
	pub skipped: Vec<String>,
}

fn has_toc(addons: &Path, name: &str) -> bool {
	addons.join(name).join(format!("{name}.toc")).exists()
}

/// The walking maps' part addons, shipped when `forge nav pack --leffe` wrote them (each continent's maps of
/// Leffe's, loaded on demand by Polestar_Nav's router).
pub const NAV_PARTS: [&str; 2] = ["Polestar_Nav_EK", "Polestar_Nav_Kalimdor"];

/// The release's folders: the five always shipped, the early language folder, our skins, the ground trail and the
/// group finder when there, the walking maps' part addons when written, our guides' faction parts once built (with
/// their races' guides and legs inside), then the data addons that are built (our guides' texts are in the language
/// folders). `Polestar_Arcade` and `Polestar_Recorder` ship in optional zips of their own.
pub fn release_addons(addons: &Path) -> Result<Release, String> {
	let guides = forge_guide::project::OWN_FOLDER;
	let factions = forge_guide::project::FACTION_PARTS.iter().map(|f| forge_guide::project::part_addon(guides, f));
	let (data, skipped): (Vec<String>, Vec<String>) = data_addons().into_iter().partition(|n| has_toc(addons, n));
	let mut names: Vec<String> = RELEASE_ADDONS.iter().map(|s| s.to_string()).collect();
	names.extend([LANGUAGE, SKINS, GROUND_TRAIL, GROUP_FINDER].iter().map(|s| s.to_string()).filter(|n| has_toc(addons, n)));
	names.extend(NAV_PARTS.iter().map(|s| s.to_string()).filter(|n| has_toc(addons, n)));
	names.extend(factions.filter(|n| has_toc(addons, n)));
	names.extend(data);
	Ok(Release { names, skipped })
}

/// The folders under `addons` the language folders replaced (Polestar_Guides_<locale> and
/// Polestar_Names_<locale>, before 0.3.0): never shipped; a release names them so they get deleted.
pub fn retired_addons(addons: &Path) -> Vec<String> {
	forge_guide::locales::LOCALE_CODES.iter().flat_map(|l| forge_guide::toc::retired_language_addons(l)).filter(|n| addons.join(n).is_dir()).collect()
}

/// The folders 0.4.3 folded (FOLDED_ADDONS) still under `addons`: never shipped; a release names them so they
/// get deleted.
pub fn folded_addons(addons: &Path) -> Vec<String> {
	FOLDED_ADDONS.iter().filter(|n| addons.join(n).is_dir()).map(|n| n.to_string()).collect()
}

/// The `## Version:` value of `<dir>/<name>.toc`; None without the file or the line.
pub fn toc_version(dir: &Path, name: &str) -> Option<String> {
	let text = std::fs::read_to_string(dir.join(format!("{name}.toc"))).ok()?;
	text.lines().find_map(|l| l.strip_prefix("## Version:")).and_then(|v| v.split_whitespace().next()).map(str::to_string)
}

/// The first built data addon among `names` (Polestar_QuestDB, Polestar_ItemDB, the language folders of the
/// game's languages) that lacks its third-party notice, LICENSE-DATA.txt, with the command that writes it; None
/// when each has one. A data addon holds facts from the sources its notice credits, so it never ships without it.
/// A language with no game client (trTR) has none of the game's names, only our translations: no notice.
pub fn notice_refusal(addons: &Path, names: &[String]) -> Option<String> {
	let client = |n: &str| match n.strip_prefix(forge_guide::toc::LANGUAGE_PREFIX) {
		Some(l) if forge_guide::locales::LOCALE_CODES.contains(&l) => forge_guide::locales::CLIENT_LOCALE_CODES.contains(&l),
		_ => true,
	};
	for n in names.iter().filter(|n| data_addons().contains(n) && n.as_str() != CODEX && client(n)) {
		if !addons.join(n).join("LICENSE-DATA.txt").exists() {
			let cmd = match n.as_str() {
				"Polestar_QuestDB" => "forge data questdb".to_string(),
				"Polestar_ItemDB" => "forge data itemdb".to_string(),
				_ => format!("forge data names {}", n.trim_start_matches(forge_guide::toc::LANGUAGE_PREFIX)),
			};
			return Some(format!("{n} has no LICENSE-DATA.txt (rebuild it with `{cmd}`)"));
		}
	}
	None
}

/// The first of our guide parts among `names` (Polestar_Guides and its faction parts) that lacks its
/// LICENSE-DATA.txt; None when each has one. Their guides carry the reference data's facts, so like a data
/// addon none ships without the notice `forge guide compile` writes beside it.
pub fn guide_notice_refusal(addons: &Path, names: &[String]) -> Option<String> {
	let guides = forge_guide::project::OWN_FOLDER;
	let parts: Vec<String> = std::iter::once(guides.to_string()).chain(forge_guide::project::FACTION_PARTS.iter().map(|f| forge_guide::project::part_addon(guides, f))).collect();
	let n = names.iter().find(|n| parts.contains(n) && !addons.join(n).join("LICENSE-DATA.txt").exists())?;
	Some(format!("{n} has no LICENSE-DATA.txt (rebuild it with `forge guide compile`)"))
}

/// Why the built Codex folder `dir` may not ship, or None when it may: it must be built, carry its
/// Meta.lua and LICENSE-DATA.txt, and come from release-safe inputs only (never a `--local-extras` build,
/// nor one naming AtlasLoot, RareScanner, DungeonJournal or dungeons.json among its sources), and never
/// one built while it still merged ForeverLevelingBiS (relicensed; named in its sources or notices).
pub fn codex_refusal(dir: &Path) -> Option<String> {
	const REBUILD: &str = "`forge data codex`";
	if !dir.join(format!("{CODEX}.toc")).exists() {
		return Some(format!("not built (run {REBUILD})"));
	}
	if !dir.join("Meta.lua").exists() {
		return Some(format!("Meta.lua is missing (run {REBUILD})"));
	}
	if !dir.join("LICENSE-DATA.txt").exists() {
		return Some(format!("LICENSE-DATA.txt is missing (rebuild it with {REBUILD})"));
	}
	let meta = std::fs::read_to_string(dir.join("Meta.lua")).unwrap_or_default();
	let notices = std::fs::read_to_string(dir.join("LICENSE-DATA.txt")).unwrap_or_default();
	static LOCAL: std::sync::LazyLock<regex::Regex> = std::sync::LazyLock::new(|| regex::Regex::new(r"\blocalExtras = true\b").unwrap());
	static NAME: std::sync::LazyLock<regex::Regex> = std::sync::LazyLock::new(|| regex::Regex::new(r#"\bname = "([^"]*)""#).unwrap());
	static LOCAL_ONLY: std::sync::LazyLock<regex::Regex> = std::sync::LazyLock::new(|| regex::Regex::new(r"(?i)AtlasLoot|RareScanner|DungeonJournal|dungeons\.json").unwrap());
	static FLBIS: std::sync::LazyLock<regex::Regex> = std::sync::LazyLock::new(|| regex::Regex::new(r"(?i)ForeverLevelingBiS").unwrap());
	if LOCAL.is_match(&meta) {
		return Some(format!("it is a --local-extras build (AtlasLoot, RareScanner, DungeonJournal); rebuild it with {REBUILD}"));
	}
	if FLBIS.is_match(&meta) || FLBIS.is_match(&notices) {
		return Some(format!("its sources include ForeverLevelingBiS, which the Codex no longer ships; rebuild it with {REBUILD}"));
	}
	let named = NAME.captures_iter(&meta).map(|c| c[1].to_string()).find(|n| LOCAL_ONLY.is_match(n));
	named.map(|n| format!("its sources include a local-only input ({n}); rebuild it with {REBUILD}"))
}

/// The warning when the built Codex folder `dir` was built from another reference data build than
/// `data_dir` (the Codex's Meta.lua `builtAt` is the builtAt of the data/forever it read), or None.
/// Lookup's quest chains (the pick-up guides), NPC roles and the Dungeons journal read the Codex, so
/// a data fix made since reaches players only with a Codex rebuilt from that data (#999). A warning,
/// not a refusal: a release may ship an older Codex on purpose.
pub fn codex_data_warning(dir: &Path, data_dir: &Path) -> Option<String> {
	static BUILT: std::sync::LazyLock<regex::Regex> = std::sync::LazyLock::new(|| regex::Regex::new(r#"\bbuiltAt = "([^"]*)""#).unwrap());
	let meta = std::fs::read_to_string(dir.join("Meta.lua")).ok()?;
	let codex = BUILT.captures(&meta)?[1].to_string();
	let data: serde_json::Value = serde_json::from_str(&std::fs::read_to_string(data_dir.join("meta.json")).ok()?).ok()?;
	let data = data.get("builtAt")?.as_str()?;
	(codex != data).then(|| {
		format!(
			"{CODEX} was built from the reference data of {codex}, {} is from {data}: quest chain (pick-up guides), NPC role and journal fixes made since reach players only once `forge data codex` rebuilds it",
			data_dir.join("meta.json").display()
		)
	})
}

#[cfg(test)]
mod tests {
	use super::*;

	fn tmp(name: &str) -> std::path::PathBuf {
		let d = std::env::temp_dir().join(format!("forge-release-addons-{name}-{}", std::process::id()));
		let _ = std::fs::remove_dir_all(&d);
		std::fs::create_dir_all(&d).unwrap();
		d
	}

	fn addon(root: &Path, name: &str) {
		std::fs::create_dir_all(root.join(name)).unwrap();
		std::fs::write(root.join(name).join(format!("{name}.toc")), "## Interface: 16001\n## Version: 0.1.0\n").unwrap();
	}

	#[test]
	fn the_release_holds_the_built_data_addons_in_load_order_and_names_the_others() {
		let root = tmp("order");
		for n in [
			"Polestar",
			"Polestar_Skins",
			"Polestar_Codex",
			"Polestar_QuestDB",
			"Polestar_deDE",
			"Polestar_Guides_Orc",
			"Polestar_Guides_Horde",
			"Polestar_Guides_Alliance",
			"Polestar_frFR",
			"Polestar_Guides_deDE",
			"Polestar_Names_frFR",
			"Polestar_Looks",
			"Polestar_Skin_Sheen",
		] {
			addon(&root, n);
		}
		let r = release_addons(&root).unwrap();
		assert_eq!(
			r.names,
			[
				"Polestar",
				"Polestar_Guides",
				"Polestar_Nav",
				"Polestar_FreeMode",
				"Polestar_Options",
				"Polestar_Skins",
				"Polestar_Guides_Alliance",
				"Polestar_Guides_Horde",
				"Polestar_QuestDB",
				"Polestar_Codex",
				"Polestar_deDE",
				"Polestar_frFR"
			]
		);
		assert!(r.skipped.contains(&"Polestar_ItemDB".to_string()));
		assert!(!r.skipped.contains(&"Polestar_Codex".to_string()));
		// The folders the language folders replaced never ship; the release names them.
		assert_eq!(retired_addons(&root), ["Polestar_Guides_deDE", "Polestar_Names_frFR"]);
		// Nor do the ones 0.4.3 folded into others (#3507): a race part, the looks, a skin.
		assert_eq!(folded_addons(&root), ["Polestar_Looks", "Polestar_Skin_Sheen", "Polestar_Guides_Orc"]);
	}

	// Our skins and the ground trail ship when they are there (both committed), after the settings and before the
	// walking maps' parts. Polestar_Arcade ships in its own optional zip, never inside the main release zip.
	#[test]
	fn the_skins_and_ground_trail_folders_ship_after_the_settings_and_arcade_stays_separate() {
		let root = tmp("arcade");
		for n in ["Polestar", "Polestar_Nav_EK"] {
			addon(&root, n);
		}
		let names = release_addons(&root).unwrap().names;
		assert!(!names.contains(&ARCADE.to_string()) && !names.contains(&SKINS.to_string()) && !names.contains(&GROUND_TRAIL.to_string()));
		addon(&root, ARCADE);
		addon(&root, SKINS);
		addon(&root, GROUND_TRAIL);
		let names = release_addons(&root).unwrap().names;
		let at = |n: &str| names.iter().position(|x| x == n).unwrap();
		assert!(!names.contains(&ARCADE.to_string()), "Polestar_Arcade ships in its own optional zip");
		assert_eq!(at(SKINS), at("Polestar_Options") + 1);
		assert_eq!(at(GROUND_TRAIL), at(SKINS) + 1);
		assert!(at(GROUND_TRAIL) < at("Polestar_Nav_EK"));
	}

	#[test]
	fn the_codex_ships_only_built_from_release_safe_inputs() {
		let root = tmp("codex");
		let dir = root.join(CODEX);
		assert_eq!(codex_refusal(&dir).unwrap(), "not built (run `forge data codex`)");
		addon(&root, CODEX);
		assert!(codex_refusal(&dir).unwrap().starts_with("Meta.lua is missing"));
		std::fs::write(dir.join("Meta.lua"), "C.Register(\"meta\", {\n\tlocalExtras = false,\n\tsources = {\n\t\t{\n\t\t\tname = \"pfQuest\",\n\t\t},\n\t},\n})\n").unwrap();
		assert!(codex_refusal(&dir).unwrap().starts_with("LICENSE-DATA.txt is missing"));
		std::fs::write(dir.join("LICENSE-DATA.txt"), "Polestar Codex: third-party notices\n").unwrap();
		assert_eq!(codex_refusal(&dir), None);
		std::fs::write(dir.join("Meta.lua"), "C.Register(\"meta\", {\n\tlocalExtras = true,\n})\n").unwrap();
		assert!(codex_refusal(&dir).unwrap().starts_with("it is a --local-extras build"));
		// An older local build that predates the flag still names its inputs.
		std::fs::write(dir.join("Meta.lua"), "C.Register(\"meta\", {\n\tsources = {\n\t\t{\n\t\t\tlicence = \"GPL-2.0\",\n\t\t\tname = \"AtlasLootClassic\",\n\t\t},\n\t},\n})\n").unwrap();
		assert_eq!(codex_refusal(&dir).unwrap(), "its sources include a local-only input (AtlasLootClassic); rebuild it with `forge data codex`");
	}

	// A Codex built while it still merged ForeverLevelingBiS (the Oct 17 build in an old checkout's addon/):
	// its author relicensed it, and the Codex no longer ships its rows, whatever the version.
	#[test]
	fn a_codex_built_with_foreverlevelingbis_never_ships() {
		let root = tmp("codex-flbis");
		let dir = root.join(CODEX);
		addon(&root, CODEX);
		std::fs::write(dir.join("LICENSE-DATA.txt"), "Polestar Codex: third-party notices\n").unwrap();
		let flbis = "C.Register(\"meta\", {\n\tlocalExtras = false,\n\tsources = {\n\t\t{\n\t\t\tlicence = \"MIT\",\n\t\t\tname = \"ForeverLevelingBiS\",\n\t\t\tversion = \"v0.12.0-beta\",\n\t\t},\n\t},\n})\n";
		std::fs::write(dir.join("Meta.lua"), flbis).unwrap();
		assert_eq!(codex_refusal(&dir).unwrap(), "its sources include ForeverLevelingBiS, which the Codex no longer ships; rebuild it with `forge data codex`");
		// Named only in its notices.
		std::fs::write(dir.join("Meta.lua"), "C.Register(\"meta\", {\n\tlocalExtras = false,\n})\n").unwrap();
		std::fs::write(dir.join("LICENSE-DATA.txt"), "Polestar Codex: third-party notices\n\nForeverLevelingBiS\n------------------\nVersion: v0.12.0-beta\nLicence: MIT\n").unwrap();
		assert!(codex_refusal(&dir).unwrap().starts_with("its sources include ForeverLevelingBiS"));
	}

	#[test]
	fn a_data_addon_ships_only_with_its_notice() {
		let root = tmp("notice");
		addon(&root, "Polestar_QuestDB");
		let names = vec!["Polestar".to_string(), "Polestar_QuestDB".to_string()];
		assert_eq!(notice_refusal(&root, &names).unwrap(), "Polestar_QuestDB has no LICENSE-DATA.txt (rebuild it with `forge data questdb`)");
		std::fs::write(root.join("Polestar_QuestDB").join("LICENSE-DATA.txt"), "Polestar quest database: third-party notices\n").unwrap();
		assert_eq!(notice_refusal(&root, &names), None);
	}

	#[test]
	fn a_language_with_no_game_client_ships_without_a_notice_one_with_names_does_not() {
		let root = tmp("notice-languages");
		addon(&root, "Polestar_trTR");
		addon(&root, "Polestar_zhCN");
		let names = vec!["Polestar".to_string(), "Polestar_trTR".to_string(), "Polestar_zhCN".to_string()];
		assert_eq!(notice_refusal(&root, &names).unwrap(), "Polestar_zhCN has no LICENSE-DATA.txt (rebuild it with `forge data names zhCN`)");
		std::fs::write(root.join("Polestar_zhCN").join("LICENSE-DATA.txt"), "notices\n").unwrap();
		assert_eq!(notice_refusal(&root, &names), None, "trTR: our translations only, no game's names");
	}

	#[test]
	fn a_guide_part_ships_only_with_its_notice() {
		let root = tmp("guide-notice");
		for n in ["Polestar_Guides", "Polestar_Guides_Horde"] {
			addon(&root, n);
		}
		std::fs::write(root.join("Polestar_Guides").join("LICENSE-DATA.txt"), "notices\n").unwrap();
		let names = vec!["Polestar_Guides".to_string(), "Polestar_Guides_Horde".to_string()];
		assert_eq!(guide_notice_refusal(&root, &names).unwrap(), "Polestar_Guides_Horde has no LICENSE-DATA.txt (rebuild it with `forge guide compile`)");
		std::fs::write(root.join("Polestar_Guides_Horde").join("LICENSE-DATA.txt"), "notices\n").unwrap();
		assert_eq!(guide_notice_refusal(&root, &names), None);
	}

	#[test]
	fn the_pack_warns_when_the_codex_was_built_from_other_data() {
		let root = tmp("codex-data");
		let (dir, data) = (root.join(CODEX), root.join("forever"));
		std::fs::create_dir_all(&dir).unwrap();
		std::fs::create_dir_all(&data).unwrap();
		std::fs::write(data.join("meta.json"), "{\"builtAt\": \"2026-11-05T23:10:00.000Z\"}").unwrap();
		// #999: 0.3.3 shipped a Codex from the 2026-11-02 data; the Rath'mael prerequisite came later.
		std::fs::write(dir.join("Meta.lua"), "C.Register(\"meta\", {\n\tbuiltAt = \"2026-11-02T16:05:25.128Z\",\n})\n").unwrap();
		let w = codex_data_warning(&dir, &data).unwrap();
		assert!(w.starts_with("Polestar_Codex was built from the reference data of 2026-11-02T16:05:25.128Z,"), "{w}");
		assert!(w.contains("is from 2026-11-05T23:10:00.000Z") && w.contains("`forge data codex`"), "{w}");
		std::fs::write(dir.join("Meta.lua"), "C.Register(\"meta\", {\n\tbuiltAt = \"2026-11-05T23:10:00.000Z\",\n})\n").unwrap();
		assert_eq!(codex_data_warning(&dir, &data), None);
		// No data build to compare with: nothing to say.
		std::fs::remove_file(data.join("meta.json")).unwrap();
		assert_eq!(codex_data_warning(&dir, &data), None);
	}
}
