# codex build golden (release build)

JS: a scratch copy of this checkout's `tools/` (rust-retire, a8f669093) and `tests/helpers/`, with `tools/lib/codex/build.js` and `pack.js` taken from next @ eb7b47840. The Rust port follows next's Codex: mailboxes, and the battlemaster spawns. This checkout's two files predate it; the other codex modules are the same in both.
Command: `node regen.js <that JS tree>`. It calls `buildCodex` the way `codex build --offline` does, with the inputs the test gives the Rust build:
- data: `../world/root/data/forever` plus `../professions/expected/professions.json`, in one folder;
- sources: `input/sources`;
- guides: `../guide/slice/forever`;
- version 0.2.6;
- no pack memory measure (`meta.pack.memoryKB` is null);
- no `--local-extras` build to compare with.

`builtAt` is the world slice's meta.json value.

Inputs:
- `sources/wago/1.60.1.70450` (the 17 tables the Codex reads) and `sources/wago/1.15.9.70003` (Item, ItemSparse, ItemEffect, Map): Blizzard client table rows, verbatim. `node slice.js <data/sources> input` cut them:
  - whole: SkillLine, Map, DungeonEncounter, LFGDungeons, MapDifficulty, ContentTuning, Mount, BattlePetSpecies, GroupFinderActivity;
  - AreaTable: the top-level areas plus the slice zones' sub-areas;
  - SkillLineAbility: First Aid, riding and companions;
  - items: the world slice's, the items of the gear golden's synthetic item list (from when the Codex read it), and the items that teach the first 10 mounts and pets and those skills' spells;
  - the spell rows those need.
- `root/data/codex/*.json`: copies of this checkout's curated tables (attunements, entrances, journal quests, dungeon levels, rep gates). The Rust build reads them from its root; regen.js checks that they match the JS tree's.
- There is no web quest database cache (`sources/web`).

expected/: `codex/*.json`, `Polestar_Codex/*` and `warnings.txt`. Files over 64 KiB are gzipped (`<name>.gz`).

When the curated tables moved out of tools/ to data/codex/, the source names in `codex/meta.json`, `Polestar_Codex/Meta.lua` and `Polestar_Codex/LICENSE-DATA.txt` (which name each table's path) were updated by hand to the new paths, in the Rust and the JS builders alike; nothing else changed. A regen needs a JS tree with that move (its tables in `data/codex/`).

Test: rust/crates/forge-data/tests/data/codex.rs. It byte-compares every file.

Since the JS command was retired, the generated files' first line names `forge data codex` instead of `node tools/polestar.js codex build`; expected/ is the JS output with that line (and the byte counts that include it) as forge writes it.

When ForeverLevelingBiS left the Codex (2026-11), expected/ was rewritten by the Rust build (`FORGE_GOLDEN_BLESS=1 cargo test -p forge-data --test data codex::`): its synthetic item sources, their items and the source's notice went; nothing else changed. The Rust build is the reference now (the JS generators above predate the change), so later changes are blessed the same way and reviewed in the diff.

Spawn heights (#1024, blessed the same way): NPC and object places in `codex/npcs.json` and `objects.json` gained `z` from the world slice's spawnz.json, the pack records (Npcs, Objects, Rares, Treasures) their trailing `z` field, and `meta.json`'s pack bytes grew with them; nothing else changed.

Elites at objects (#1778): four objectives in `codex/quests.json` (an object to use or an item only objects give, among hostile elites in the world slice) gained `elites`, their Quests1 records the `w` fields, and `meta.json`'s pack bytes grew by those 49 bytes; nothing else changed.

Dungeon marks (0.3.8): `Polestar_Codex/Dungeons1.lua` gained its `D.Register("marks", …)` line and `codex/journal.json` its `marks` (the slice's three page quests and the nearest prerequisites of each, per side: `journal.rs` `marks_of`), and `meta.json`'s pack bytes grew by the line's 371 bytes; nothing else changed.

Dungeon levels and group sizes (0.4.0, blessed the same way): `GroupFinderActivity.csv` (build 1.60.1.70450, verbatim: that build's Group Finder lists every dungeon of the slice; its five newest Forever rows came later) and `root/data/codex/levels.json` joined the inputs. Each dungeon page in `codex/journal.json` and its `Polestar_Codex/Dungeons1.lua` summary takes its range and group size from the Group Finder (`players`, and `playersMax` for Blackrock Spire's two wings) and gains `floor` (`journal.rs` `levels_of`; the slice has no recorded entries, so each floor is its range's bottom); The Hall of Thanes' top is levels.json's 18; `meta.json`'s pack bytes and sources follow.

Profession rank trainers (#3784, blessed the same way): `codex/professions.json` and `Polestar_Codex/Professions1.lua` are new (each profession's four ranks with their Alliance and Horde trainer ids and its `trainerSkill`; First Aid, Cooking and Fishing have no trainers on Expert and Artisan, so no record), `Polestar_Codex.toc` gained its `Professions1.lua` line after `Roles1.lua`, and `meta.json`'s pack files and bytes grew by them; nothing else changed.

Quest kinds and log zones (0.4.5, blessed the same way): every quest in `codex/quests.json` gained `kind` (the slice's quests carry no QuestieDB area and no web list row, so none has `logArea`, `money` or `rep`), its Quests1 record the `K` field unless solo, and `meta.json`'s pack bytes grew with them. The slice has no EG Link cache, so `warnings.txt` gained its line, and no `data/recorded/seen.json`, so no quest is `seen`; nothing else changed.

Spawn counts (#5242, blessed the same way): every NPC with spawns in `codex/npcs.json` gained `spawnCount` (every point of the world slice's `pts` and `more` on the maps kept), its Npcs1 and Rares1 records the trailing `c` field, and `meta.json`'s pack bytes grew with them; nothing else changed.

Places moved onto a spawn (#4752, blessed the same way): an NPC or object place more than 15 yd (40 for a lone spawn) from every spawn height moves onto its nearest spawn within 60 yd and takes its height (`heights.rs`, GROUP_YARDS; the places its KEEP list names stay), at the spawn's own point to hundredths. Places in `codex/npcs.json` and `objects.json` gained `z` and those moved changed `x` and `y`; their Npcs1, Objects1, Rares1 and Treasures1 records carry the new points (hundredths as "269.7", `pack.rs` spawn_coord) and heights, and `meta.json`'s pack bytes grew with them; nothing else changed.
