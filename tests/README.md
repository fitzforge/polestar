# tests/

Polestar's tests use Node's built-in runner (`node:test`) and no npm
packages. The addon's tests run the real addon Lua under a real Lua 5.1
against a fake game client written in Lua.

```sh
node --test "tests/**/*.test.js"                                   # everything (npm test does the same)
(cd rust && cargo test -p forge-addontest --test addontest engine::)                              # the Rust addon tests of one module
node --test --test-name-pattern="hand-over" tests/playtest.test.js # the tests in a file whose name matches
```

Needs: Node 24 or newer; `lua5.1` (or LuaJIT, or a `lua` that is 5.1; `$LUA`
picks one) for every addon test; `luac5.1` for the Rust `syntax` test (`rust/crates/forge-addontest/tests/addontest/syntax.rs`); `python3`
for the zip checks in `pack.test.js`. `node tools/polestar.js doctor` checks
Node and Lua.

While working, `npm run test:changed` runs only the test files your change
can reach: `tools/testsel.js` takes the files `git diff HEAD` and untracked
files name (`--base main` adds what is committed since main; paths given on
the command line replace them), maps each to the tests that require it, load
it into the addon or read its path (the rules are the table at the top of the
script), prints `N of M test files` with a reason for each, and runs them:
each file in a `node --test` process of its own, several at once (`--jobs N`,
default half the cores) but another only while the machine has more than
`--reserve GB` available (default 6; a large sim test holds 2-3 GB), printing
the output of the files that fail.
`node tools/testsel.js` alone only prints the selection; `--json` prints the
mapping. A changed file no rule maps to a test is listed as unmapped
(`--all-unmapped` runs the whole suite for it). The selection is a shortcut,
not the gate: `npm test` (every file) is what CI runs, so run it before you
push.

`npm run test:reported` runs the reported-problems gate (`tools/reported-gate.js`,
a release gate): for every confirmed player report that was fixed, the tests
`reported-gate.json` names (node files and forge crates' tests), with the
whole of `guides-reported-*.test.js`, the judge's player-report seeds on the
shipped guides and the danger gate (`--levels`, the release candidate's
calibrated level model), then the reports whose tests fail. A fix for a
report adds the report and its test to `reported-gate.json`;
`reported-gate.test.js` checks that every test named there exists.

CI (`.github/workflows/ci.yml`, on pushes to main and next and on pull
requests) installs Lua 5.1, runs `npm test`, the translations check and
`forge changelog check`, then rebuilds the UI renders with
`node tools/polestar.js preview` to show the generator still works.
`.github/workflows/textures.yml` rebuilds the textures with
`node tools/polestar.js media --offline` when a generator or its inputs
change; the client tables it reads come from the Actions cache that
`wago-cache.yml` fills weekly from wago.tools. The committed copies in
`addon/Polestar/Media` and the two doc-embedded renders in `docs/preview`
(`picker-packs.svg`, `options-packs.svg`; the rest are gitignored) are refreshed
by the maintainer (`polestar regen`).

The whole suite, the guide playtests and the gates also run on GitHub on any
pushed branch, started by hand once per batch of work (the `ondemand-*.yml`
workflows), optionally with reference data built there from public sources:
[docs/CI.md](../docs/CI.md).

## Layers

The test files sit side by side in this folder; the name says the subject,
not the layer. They fall into these layers:

| Layer | What runs | Examples |
|---|---|---|
| Tool library | Plain Node: a `tools/lib` module called on fixtures | `dsl*.test.js`, `data*.test.js`, `codex*.test.js`, `route.test.js`, `sim*.test.js`, `travel-build.test.js`, `consume*.test.js`, `find.test.js`, `pack-manifest.test.js` |
| Commands | `node tools/polestar.js <command>` run as a child process (or in-process with its output captured), its exit code and output checked | `compile.test.js`, `lint*.test.js`, `install.test.js`, `pack.test.js`, `new.test.js`, `dev.test.js`, `record.test.js`, `release.test.js` (`version`), `play.test.js`, `cli-help.test.js` (`--help` prints the usage and does no work) |
| Addon modules | The addon's own Lua under Lua 5.1, against the fake client, through `helpers/lua.js` | `core.test.js`, `engine*.test.js`, `nav*.test.js`, `quests*.test.js`, `gear*.test.js`, `maps*.test.js`, `qol.test.js`, `lookup*.test.js`, `dungeons-*.test.js`, `ui*.test.js`, `rares.test.js`, `recorder*.test.js` |
| End to end | A guide compiled by the real compiler and played in the whole addon | `e2e.test.js`, `guides.test.js` (every authored guide, every class), `playtest.test.js`, `acceptance-packs.test.js` |
| Static and docs | Checks over files rather than behaviour at run time | `syntax.rs` in forge-addontest (every addon file compiles, no stray globals, every file loaded by a manifest), `guides-parse.test.js` (every guide parses, and `Polestar_Guides` holds exactly those guides), `media-refs.test.js` (every texture in `Media` is named by the addon), `svg-assets.test.js` (every committed SVG is well-formed for a browser: no `--` in a comment), `wording.test.js` (no tracked file names another guide product or says a route was compared with one; the rules are `tools/lib/public-text.json`), `public-text.test.js` (the same rules over commit messages and pull request text: the commit-msg hook and the *Public text* check), `docs-packs.rs` in forge-addontest (the pack docs name every verb and key), `docs-cheatsheet.test.js`, `packs-parity.rs` in forge-addontest (lint and the runtime refuse the same guides), `text-fit.test.js` (text stays inside its window), the forge-i18n tests, `rust/crates/forge-i18n/tests/i18n/` (every shipped locale file loads with no stale key or broken format, `i18n sync` keeps every translation, a translated client reads its language from the start), `workflows.test.js` (every job's own `defaults.run` names `shell: bash`, so a command piped through `tee` still fails its step) |
| Performance | CPU budgets: the whole addon with every module on, and the Recorder while it records. Memory budgets: what a compiled data pack costs resident, each the figure measured at the release's code freeze plus 3 % ([CI.md](../docs/CI.md#memory-budgets), "Memory budgets") | `perf.test.js`, `recorder-perf.test.js`, forge-addontest's `questdb-memory` (the quest database), `guides-memory.test.js` (the guide pack: what it costs resident, what one faction's share of it weighs, and what validating it allocates) |

## The fake client: tests/lua

`helpers/lua.js` loads `wow_stub.lua`, then the stubs a test asks for, then
the addon files in the order the TOC and XML manifests give, exactly as the
client loads them.

| File | What it fakes |
|---|---|
| `wow_stub.lua` | The generic client every module shares: frames, scripts, events, timers and a clock the test advances, fonts, animation groups, slash commands, settings panels, and the map frames' shape (`stub.newMapCanvas`: the world map's canvas and the getters Polestar reads; `stub.guardMap`: any write of addon code into a map's tables fails, and what it reads is listed), and the gamepad interface's hook on `CreateFrame` (a call from addon code with a parent that is, or is under, a frame addon code did not make fails and is listed in `stub.underGameFrames`). No quest, map data or unit APIs. |
| `stub_world.lua` | The game world for Core tests: the player, quest log, bags, NPCs, the quest, gossip, trainer, merchant and taxi frames, and maps with simple bounds |
| `stub_nav.lua` | A world for Nav: fakes of `Compat` and `Engine`, the world map (guarded), the minimap, super-tracking and an optional waypoint addon |
| `stub_quests.lua` | Quest log enumeration, completed quests, tooltip processing, nameplates, loading `Polestar_QuestDB`, and a fake of `Pins` |
| `stub_questlog.lua` | The client's quest title surfaces (quest log, tracker, gossip, greeting and quest details), for quest levels |
| `stub_gear.lua` | Items, equipment, bags, talents, tooltips and quest reward choices |
| `stub_maps.lua` | The taxi map, instances and saved lockouts, a small travel world, and the world map over it (guarded) |
| `stub_qol.lua` | A world for Quality of Life: fakes of the Engine, Nav and Pins, and the client APIs QoL uses (XP, merchant, rewards, gossip, taxi, death, requests from other players) |
| `stub_lookup.lua` | A stand-in for Search, the Codex and the Lookup runtime, for the Lookup window's tests (global `lookupstub`) |
| `stub_lookup_runtime.lua` | The client pieces the Lookup runtime touches: tooltip post-calls, mount auras, Alt-click (global `lookuprt`) |
| `stub_rares.lua` | Units and vignettes for rare detection |
| `stub_packs.lua` | Load-on-demand data addons from real files: `LoadAddOn` runs a pack's files once and fires `ADDON_LOADED` |
| `stub_encoding.lua` | `C_EncodingUtil.DecodeBase64` and `DecompressString` (zlib inflate) in plain Lua 5.1, so `Polestar_Nav`'s walking maps decode as in the client; `stub.decompressed` counts the blocks |
| `stub_ui.lua` | A stand-in for the Engine, the guide registry, Nav and Compat, with sample guides, for the UI tests and for `preview` (global `uistub`) |
| `stub_gamepad.lua` | A gamepad and the key binding API: `C_GamePad`, `IsKeyDown`, saved and override bindings (refused in combat), and `stub.press(key[, down])`, which delivers a button as the client does: the frames reading the gamepad first, then the override bindings, then the game's binding |
| `stub_recorder.lua` | The Recorder's slice of the world: player, maps, quest log, NPCs (classification, level), deaths, loot windows and their sources, instances, flight masters, talents |
| `profile.lua` | Not a stub: per-handler timing and a stack sampler for `helpers/profile.js` |

A module's tests fake its neighbours; `e2e.test.js` is where the real
modules meet. New client APIs go in the stub of the module that needs them;
`wow_stub.lua` keeps only what every module shares.

**Strict mode.** The stub answers more than the client does: a capitalised
method it lacks is a no-op, and it defines the game functions the tests need.
`POLESTAR_STUB_STRICT=warn` (or `throw`) checks every call addon code makes
into the stub against `wow_api_evidence.lua`, the game functions and widget
methods Forever's own UI source shows (written by `node tools/wow-api.js`,
in-game checks kept in `wow_api_hand.json`). A call with no evidence is
reported with its file and line: `warn` writes each one once, to
`POLESTAR_STUB_STRICT_LOG` (a file runs append to) or stderr; `throw` fails
the run, through `pcall` too. It is off by default. Run it before relying on
an API the stub provides: what it reports may not exist on Forever.

## Helpers

| File | What it gives |
|---|---|
| `helpers/lua.js` | `runAddon({ stubs, before, addons, saved, login, script })`: runs addons under Lua 5.1 and returns what the script `emit`ted. `POLESTAR_ADDON_DIR` loads the addons from another folder. Every file it loads as an addon is listed in `stub.addonSources` (the map guard's addon code). |
| `helpers/dsl.js` | The toolchain tests' helpers: the fixture reference data (`DATA_DIR`, `fixtureData`), `compile` of guide text, `writeTestPack` |
| `helpers/cli.js` | `polestar(args, { cwd, env, input })` runs the command line as a child process; `quiet(fn)` runs a command in-process with its output captured; `fakeAddons` lays out addon folders for pack and install tests |
| `helpers/data.js` | `needs(...files)`: the one skip reason for a test that reads `data/forever` when those files are not built |
| `helpers/locale.js` | `fakeLocale(locale, strings)`: Lua for `runAddon`'s `before` that makes `GetLocale()` return `locale` and fills `Polestar.L` with `strings` when `Core/Locale.lua` asks for the language folder (`C_AddOns.LoadAddOn`), as the client runs its `Interface.lua`. Fake a locale Polestar does not ship (`itIT`); a shipped one throws |
| `helpers/tmp.js` | `tmpdir()`: a fresh temporary folder, removed when the test process exits |
| `helpers/codex.js` | `writeCodexPack`, `sampleCodex`: a loadable `Polestar_Codex` built from a Codex object such as `fixtures/codex/sample.json` |
| `helpers/packs.js` | `TEST_PACK`, `TEST_SOURCE`: the Lua lines that register the test community addon and make it the suggestion source |
| `helpers/profile.js` | `profileGuide`: plays a guide with every handler timed. Also a command: `node tests/helpers/profile.js <guide> [race] [class] --packs [--sample=1000]` |
| `helpers/guide-engine.js` | `officialGuides()`: every guide under `guides/` compiled once with the real data (legacy left out); `stepGroups(guide, data, who, steps)`: the Engine's focus and groups of those steps for one character, with nothing done |

## Fixtures

`fixtures/` holds small, committed inputs, so the suite runs on a fresh clone:
reference data in the `data/forever` shape (`dsl/data`, `questdb`, `route`,
`find/data`), packs good and bad (`packs`), cached source tables
(`data/sources`, `professions/wago`, `travel/sources`), recordings,
installed-addon samples (`codex/addons`, `dungeonjournal`,
`consume/wowsims`), simulator inputs (`sim`) and six compiled guides frozen
for the guide menu scenes of `preview` and `text-fit.test.js` (`preview`).

## Tests that need local data

Some tests read what only a maintainer's machine has. Each checks for its
input at load time and, when it is missing, skips with the reason (for
`data/forever`, the one `helpers/data.js` gives). On a fresh clone, and in
CI, they skip; everything else runs.

| Local input | Built by | Tests that use it |
|---|---|---|
| `data/forever/*.json` (reference data) | `data build` and the other data commands | `guides.test.js`, `guides-caves.test.js`, `guides-floors.test.js` (goals upstairs where the walking maps have no way up come after a goto at the door) and `guides-reported-*.test.js` (player-reported guide fixes, split by area/bracket, one case per report), `guides-patterns.test.js` (the patterns behind those reports, across every guide: the first giver beside the spawn, class letters on a training visit, "Click X" only for clicks, quest clicks shown with their step's kills, vendor-only items bought), `lint-timed.test.js` (the old and fixed orders of timed quest items, every guide in time; needs item durations), `engine-placement.test.js`, `perf.test.js`, `acceptance-packs.test.js`, `playtest.test.js`, `play.test.js`, `play-pack.test.js`, `play-start.test.js`, `new.test.js`, `dev.test.js`, `dsl.test.js`, `maps-zonelevels.test.js`, `profession-gathering.test.js`, forge-data's `questdb` (the real database's size budget), `planner-timeline.test.js` (the Dwarf chain played to level 55; needs `travel.json` too) |
| Client map tables cached in `data/sources/wago` | `exploration build` | `exploration.test.js` |
| Classic Era `TaxiPathNode` cached in `data/sources/wago` | `travel build` | `nav-transit.test.js` (the transport model against every sniffed CMaNGOS period) |
| `addon/Polestar_QuestDB` | `forge data questdb` | forge-addontest `questdb-memory` (data/forever), forge-data `questdb` |
| `addon/Polestar_Codex` | `forge data codex` | `lookup-codex.test.js` (release-safe, and Lookup, Dungeons and Rares read it in game) |
| `data/forever/codex/*.json` | `forge data codex` | `rust/crates/forge-addontest/tests/addontest/dungeons-attune.rs` (the real attunement chains) |
| `addon/Polestar_ItemDB/Items.lua` | `itemdb build` (committed, so present on a clone) | `itemdb.test.js` |
| `addon/Polestar_Nav` (Polestar's walking router, started from Shortest Path Forever's; Polestar's maps of maps 0, 1 and 2991 and `Chokepoints.lua`) | the router hand-written, `forge nav pack` (`PACK.json`); committed, so present on a clone | `nav-maps.test.js` (matches `PACK.json`; the router's headers keep his copyright; walks Goldshire to the Fargodeep Mine mouth on the real maps; Idle trims the graph to its resting ceiling), `nav-router.test.js` (ground classes and faction profiles on synthetic maps; format 1 routes as the router before classes, from git history), `nav-load.test.js` (a missing part file or no decoder drops the map, no Lua error), `rust/crates/forge-addontest/tests/addontest/nav-e2e.rs` (the arrow end to end on the real engine: Polestar's world frame against the engine's, the path through Walk, Travel and Nav.Sample; needs `data/forever/map-frames.json` and `addon/Polestar_Guides/MapFrames.lua` too) |
| `data/local/crossings.json`, `addon/Polestar_Travel` | the local crossings file, `travel build` | `travel-crossings.test.js`, `nav-crossings.test.js` |
| `data/local/nav/` (the navigation grid) | `nav build` | `navmesh-path.test.js` (real routes: the Frostmane Hold cave mouth, the Mesa Elevator, the South Gate tunnel) |
| The Forever client's map tiles and WMO roots cached in `data/sources/casc` | `nav build` | `navmesh-geom.test.js` (WMO bounding boxes on their placements, real tiles) |
| Installed addons in the game's AddOns folder | the game client | `rust/crates/forge-data/tests/data/consume.rs` |

`perf.test.js` also loads the local data addons when they are built.

## Conventions

- **Behaviour, not implementation.** A test drives the addon or a command the
  way the game or a user would, and checks what comes out: emitted state,
  frames, files, exit codes, messages.
- **Deterministic.** The addon's time comes from the stub's clock, which a
  test advances; the simulator runs with a fixed seed; outputs that must be
  reproducible are compared byte for byte.
- **No network.** Downloads are replaced by fixtures or an injected fake
  fetch; the playground tests bind `127.0.0.1` on a free port.
- **Self-contained.** A test writes only under `tmpdir()`, never into the
  repository.
- **Skips say why.** A test that needs local data skips with a reason naming
  what is missing, never fails for it.
