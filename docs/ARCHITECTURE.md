# Polestar: architecture and contracts

Polestar is a leveling-guide system for **World of Warcraft: Forever** (client
1.60.1, `## Interface: 16001`, product `wowf` in install folder `_forever_`;
`wow_classic_beta` in `_classic_beta_` during the beta).
This file is the contract between modules: the code follows it, and a change
to a contract changes this file with it.

Reference material, checked out locally (gitignored):

- `.ref/wow-ui-source-forever/` — Blizzard's Forever UI source (Gethe/wow-ui-source,
  branch `forever`). `Interface/AddOns/Blizzard_APIDocumentationGenerated/*.lua`
  declares every C API function and event with argument types. **Verify every
  client API you call against it**; a retail or Era assumption is not evidence.
- The live client's AddOns folder, as found by `tools/lib/addons.js`
  (`$WOW_FOREVER_ADDONS`, then the detected clients:
  `<client>/_forever_/Interface/AddOns/`, then a leftover
  `<client>/_classic_beta_/Interface/AddOns/`; read-only for reference;
  EllesmereUI's `SKINNING_API.md` lives there).

## Overview

Polestar is a set of addons, a folder of guides and the Node tools that turn
one into the other. The addons:

| Addon | What it holds | Built by (`node tools/polestar.js …`) | In git | Ships |
|---|---|---|---|---|
| `Polestar` (`addon/Polestar/`) | The addon: engine, navigation, quests, gear, maps, quality of life, Lookup, Dungeons, Rares and every window; also, each its own addon before 0.4.3 (#3507): the Skin API's checks for a skin or colour scheme from another addon (`Theme/SkinCheck.lua`: its fields, colours, legibility, variants, preset, `docs/skins/reference.md`), the game looks (WoW Forever, Blizzard, Classic: their kits, art tables and painters, `Theme/Looks/GameSkins.lua`, `GameArt.lua`; their own waypoint arrow and map pin medallion in the client's art, `Parts.lua`) and Hearth's painters (`Hearth.lua`), the guide window's tab styles past the strip above the step bar (`UI/TabStyles/`: the title switcher, the top edge's and the left side's icon tabs, the switcher's menu rows, `W.MenuRows`) and Polestar's experimental pack (`Experimental/`, below) | hand-written, plus a few generated data files | yes | yes |
| `Polestar_Guides` (`addon/Polestar_Guides/`, with `Polestar_Guides_Alliance` and `Polestar_Guides_Horde`) | Polestar's own pack (pack id `guides`): the factionless guides, and each faction's in a part loaded on demand, the player's faction's with the pack (PACK_FORMAT, "Format 8"); each faction part also carries its races' guides and baked legs (`Guides_<Race>.lua`, `Legs_<Race>.lua`, each returning at once unless `Polestar.IsPlayerRace` names the player's race; their own `Polestar_Guides_<Race>` parts before 0.4.3) | `compile`, from `guides/` | yes (generated) | yes |
| Polestar Experimental (`addon/Polestar/Experimental/`, inside `Polestar` since 0.4.3) | Polestar's experimental pack (pack id `polestar-experimental`): guides for Forever's new zones in testing (alpha), none at the moment (Mount Hyjal joined both routes in 0.4.3); `Polestar.toc` lists its `Pack.lua`, `MapFrames.lua` and `Guides.lua`, whose guides `Polestar.DeferGuides` holds until the pack is shown (out of combat) unless the player switches it off (`behavior.experimentalGuides`, Options > Guide > Show experimental guides, on by default; before 0.4.0 it was off until switched on under Community guides), listed with our guides with an Experimental chip, never suggested, picked or put in a route; the experimental index of the guides our route choices offer is in Polestar_Guides (PACK_FORMAT, "Polestar's own extra packs") | `forge guide compile experimental` and `forge release pack`, from `experimental/` | yes (generated) | yes |
| community addons | Addons by other authors (`X-Polestar-Pack` in their TOC; `docs/PACKS.md`, `docs/PACK_FORMAT.md`) | the same compiler, from their own repositories | in their own repositories | by their authors |
| `Polestar_ItemDB` (`addon/Polestar_ItemDB/`) | Item stats and Forever reward choices for the gear advice; loaded on demand | `forge data itemdb` (`Items.lua`, Classic Era client tables), then `forge data gear` (`Forever.lua`: Forever's item stats from the Forever client's tables and its hotfixes, quest gear from the Codex) | yes (generated) | yes |
| `Polestar_<locale>` (`addon/Polestar_deDE/` … `zhTW/`) | The language folder of one client language: Polestar's interface strings (`Interface.lua`, for `Polestar.L`; translators and `forge i18n sync`), our guides' texts (`Texts.lua`, for `Polestar.GuideTexts`), the quest, NPC, object and item names (`Names.lua`, for `Polestar.Names`) and the walking maps' subzone names (`Subzones.lua`, `Polestar.Names`' kind `subzone`, for the arrow's floor by subzone); loaded on demand by `Core/Locale.lua`, only the client's own, never in English. It replaced `Polestar_Guides_<locale>` and `Polestar_Names_<locale>` in 0.3.0 | `forge guide compile` (`Texts.lua`), `forge data names` (`Names.lua`, from the client's tables, the names the client showed players (`data/i18n/names-observed`), DingDB (pinned) and pfQuest) and `forge data subzones` (`Subzones.lua`, from the client's WMOAreaTable and AreaTable at the client build the data is built from); each writes the one TOC alike (`forge_guide::toc::language_toc`) and leaves the others' files alone | yes (generated) | yes |
| `Polestar_QuestDB` (`addon/Polestar_QuestDB/`) | The quest database behind quest markers and tooltips; loaded on demand | `forge data questdb` | no (local, gitignored) | yes, when built |
| `Polestar_Codex` (`addon/Polestar_Codex/`) | Lookup's Codex, and the Dungeons and Rares data; loaded on demand | `forge data codex`, from release-safe inputs (`--local-extras` builds a local-only one) | no (generated, gitignored) | yes, always: `pack` fails without it |
| `Polestar_Nav` (`addon/Polestar_Nav/`) | Polestar's walking router (started from Shortest Path Forever v1.16.0 by Cillian Berragan, GPL-3.0-or-later; Polestar's since 2026-10-16) with the walking maps of Eastern Kingdoms, Kalimdor and Zephras Isle (maps format 5: Leffe's navigation maps, his surfaces, graph, jumps and drops, with our area names and chokepoints; format 3 from our grid when packed without `--leffe`) and the walk's chokepoints, for the arrow's walking routes; loaded on demand at login, never while an installed Shortest Path Forever guides (the target handed to it, or a journey of its own running; Nav, "In-game walking routes (Polestar_Nav)", "Hand-off to Shortest Path Forever") | the router hand-written (`Routing/`); `forge nav pack --leffe` (the maps, `PACK.json`, from Leffe's navigation maps, the navigation grid and the ground layers) | yes | yes, always |
| `Polestar_Nav_EK`, `Polestar_Nav_Kalimdor` (`addon/Polestar_Nav_EK/`, `addon/Polestar_Nav_Kalimdor/`) | The map parts of each continent's walking maps when they are Leffe's (maps format 5; their metadata stays in Polestar_Nav); loaded on demand by Polestar_Nav's router the first time it searches that continent (Polestar searches only the player's continent and those already loaded), never in combat ("Leffe's navigation maps in game") | `forge nav pack --leffe` | yes | yes, when written |
| `Polestar_Travel` (`addon/Polestar_Travel/`) | Zone crossings for the travel planner, from an optional local crossings file; loaded with Polestar | `travel build` | no (local, gitignored) | no, never packaged (Nav, "Travel planner and zone crossings") |
| `Polestar_Options` (`addon/Polestar_Options/`) | The settings window, its Look pages and previews, the Profiles page and profile strings, Move frames; loaded on demand the first time the settings open (`UI/OptionsLoader.lua` is its door in the core) | hand-written | yes | yes |
| `Polestar_FreeMode` (`addon/Polestar_FreeMode/`) | The quest-log modes: Free mode (`Free.lua`, #3701) and the finished-quest guide's planner (`Route.lua`, `Handins.lua`, #2486). Opening or restoring either guide loads it; the core keeps their doors (`Lookup/Free.lua`, `Lookup/Handins.lua`) and the guide menu's count of ready quests. | hand-written | yes | yes |
| `Polestar_Skins` (`addon/Polestar_Skins/`) | The ten skins that ship (`Skins/<Name>/`: Vellum, Lumen, Beacon, Aurora, Hairline, Umbra, Waymark, Lanterns, Sheen, Atlas, on the Skin API, named in its TOC's `## X-Polestar-Skin`) and the guide window's layout Atlas on Skin API 2 (`Layouts/Atlas/`, `## X-Polestar-Layout`: the step on a timeline with cards above the window, a beta), each its own addon before 0.4.3; loaded on demand when one of them is wanted (`Theme.LoadSkinAddon`: the saved skin or layout at login, a pick, the settings listing the skins); `Polestar_Skin_Example` never ships (docs/SKINS-API.md) | hand-written | yes | yes |
| `Polestar_Arcade` (`addon/Polestar_Arcade/`) | The games offered on flights by `Maps/Arcade.lua` (one picker, `arcade.game`), loaded on demand the first time Play is pressed. Freedoom Arcade by petllama, a program of its own (GPL-2.0-or-later, its `LICENSE` and `CREDITS.md`): his DOOM engine port and three Freedoom levels; Polestar talks to it only through `LoadAddOn` and `FreedoomArcadeAPI`. Sky Jewels by RikyZ90 (`games/skyjewels/`, GPL-3.0-only, its `CREDITS.md`), a match-three game with 60 levels, progress in `PolestarCharDB.skyJewels`; Tetris by beemerwt (`games/tetris/`, GPL-3.0-only, its `LICENSE`), its run and best score in `Polestar_TetrisDB`. Each hands `Arcade.Register` its `Open`, `Close` and `IsOpen`. The folder is never loaded when the standalone `FreedoomArcade` addon is installed and enabled (one engine, the same globals): then Freedoom Arcade is the only game offered | `git subtree` of github.com/petllama/FreedoomArcade with our commits on top; assets by its `tools/build_assets.py` and `tools/subset.py`; Sky Jewels' levels by `tools/sky-jewels.lua`, its textures by `tools/media/sky-jewels.js` | yes | yes |
| `Polestar_Recorder` (`addon/Polestar_Recorder/`) | The optional standalone recorder of play sessions, for authoring | hand-written | yes | yes, as its own zip |

A guide goes from a `.guide` file to the game in four steps. An author
writes it in a pack (`guides/` for Polestar's own). `lint` and
`compile` parse it and fill in names, places and coordinates from the
reference data in `data/forever`. `compile` writes the result as Lua into the
pack's addon folder (`addon/Polestar_Guides` for ours). `install` copies that
folder into the game, where the pack registers its guides with
`Core/Guides.lua` at load time and the Engine plays them ("Guide data" and
"Engine" below).

Where to look next: [docs/README.md](README.md) maps every document;
[addon/README.md](../addon/README.md) lists every addon file with its public
table; [tools/README.md](../tools/README.md) lists the commands, every
generated file and the rebuild order; [tests/README.md](../tests/README.md)
describes the test layers and the fake client.

`addon/Polestar/Polestar.toc` loads thirteen XML manifests in this order. Each
module's manifest lists that module's files.
The module sections below follow this order.

```
Core\Core.xml           Core: namespace, lifecycle, events, settings, Compat, guide registry, Engine, automation, commands
Theme\Theme.xml         Theme + widget kit
Nav\Nav.xml             Waypoint arrow, map/minimap pins, travel planner, TomTom bridge
Quests\Quests.xml       Quest database access, markers, tooltips, quest levels
Gear\Gear.xml           Item stats, stat weights, upgrade tooltips, reward picks
Maps\Maps.xml           World map: no fog of war, coordinates, zone levels, dungeon and travel pins, instances
QoL\QoL.xml             Quality-of-life helpers
Lookup\Lookup.xml       Codex, sources, generated guides, mount spotting
Dungeons\Dungeons.xml   Dungeon quest journal data
UI\UI.xml               Guide window, guide menu, zone art, Lookup and Dungeons views, route choice, options
Rares\Rares.xml         Rare NPCs and treasures: detection, pins, alerts, view
Talents\Talents.xml     Talent plans: the hub section, talent frame marks, reminder
Alts\Alts.xml           Characters: a snapshot of each character on the account, the hub section
```

Manifests use only `<Script file="..."/>` and `<Include file="..."/>` (paths
relative to the XML file, backslashes allowed). The test harness parses the
TOC and these manifests, so tests always load exactly what the client loads.

### Globals

Only these globals may be assigned anywhere under `addon/` (enforced by
`rust/crates/forge-addontest/tests/addontest/syntax.rs` via `luac -l`):

`Polestar`, `PolestarDB`, `PolestarCharDB`, `PolestarRecorderDB`,
`SLASH_POLESTAR<n>`, `SLASH_POLESTARREC<n>`, `SLASH_POLESTARWAY<n>` (`/way`,
claimed only while no addon has it), `BINDING_NAME_POLESTAR_*`, in
`Polestar_Nav` only `Polestar_NavEngine`
(the engine's handoff), `PolestarPathData` (the walking maps) and, in
`Routing/Costs.lua` only, `Polestar_NavCosts` (the router's ground-class
costs), and in `Nav/Journey.lua` only `TomTom` (its stand-in, set while TomTom is not
installed and cleared when it stands down; "Nav API").

Everything else is `local` or lives on the `Polestar` table. Named frames must
be prefixed `Polestar`.

## Core

`local ADDON, ns = ...` in every file; `Polestar = ns` is set once in
`Core/Init.lua` (first file loaded). Packs reach it as the global.

### Lifecycle

```lua
Polestar.OnInit(fn)    -- ADDON_LOADED("Polestar"). Saved settings are loaded; Get falls back to defaults.
Polestar.OnLogin(fn)   -- PLAYER_LOGIN, in registration order. Player info valid.
```

**SavedVariables may come back nil after a cold client restart** on Forever
beta builds (reproduced by Questie, build 69913, file on disk intact). Never
derive guide progress from saved state alone: the current step is always
recomputed from live quest state. Saved state only holds preferences, the
chosen guide, and manual check-offs; losing it must degrade gracefully.

### Message bus

```lua
local h = Polestar.On(msg, fn)   -- fn(...) ; returns handle
Polestar.Off(h)
Polestar.Fire(msg, ...)
Polestar.Dispatching() -> bool   -- a message is being handed out (one of its handlers runs): Polestar.API refuses calls from there
Polestar.RegisterEvent(event, fn)    -- game events, one shared hidden frame; fn(event, ...)
Polestar.UnregisterEvent(event, fn)
```

Messages:

| Message | Args | Fired by |
|---|---|---|
| `GUIDES_REGISTERED` | — | Core, once at PLAYER_LOGIN after packs registered (and installed packs scanned) |
| `PACKS_CHANGED` | packId | `Guides.SetPackShown`: a pack's guides were hidden or shown |
| `GUIDE_CHANGED` | guideId or nil | Engine |
| `STEP_CHANGED` | stepIndex | Engine |
| `STEP_UPDATED` | stepIndex | Engine (goal status/progress changed, same step); Names (names arrived) |
| `NAMES_LOADED` | — | Names, when the names pack loads after a refusal in combat (the quest tracker reads its names again) |
| `NAME_LEARNED` | kind ("npc" \| "object"), id | Names, when a name learned in play is new or changed (the Codex, Dungeons and ItemDB caches drop their copy) |
| `STEP_SKIPPED` | fromStep, toStep or nil, `{ { quest, title, reason, text }, ... }` | Engine, active tab, just before `STEP_CHANGED` (or `STEP_UPDATED`): the live step, or the step the player looks at as it follows forward, moved past a step whose open quest goals became unavailable (reasons as in "Unavailable quests"); while the player looks at another step the notice waits and fires once they are back on the live step, toStep being it |
| `PLAYER_SKIPPED_STEP` | guideId, stepIndex | Engine, after `Skip()` (the window, the menu, `/polestar skip`): the guide window offers the undo |
| `PLAYER_SKIPPED_QUEST` | questID, title or nil, ownUndo or nil | Engine, after `SkipQuest(questID)` (a quest's line, right-clicked): the guide window offers the undo; not with `ownUndo` (`SkipQuest(questID, true, true)`: the hand-in trip's "Left out: …" carries it) |
| `PLAYER_UNSKIPPED_QUEST` | questID | Engine, after `SkipQuest(questID, false)` (a quest's line, the banner's Undo, the step list's Unskip it): the open step list redraws |
| `WAYPOINT_CHANGED` | waypoint or nil | Engine (and Nav when an override is set/cleared) |
| `GUIDE_COMPLETED` | guideId | Engine |
| `GUIDE_END` | guideId, `{ guideId, undone, live, next, choose }` | Engine, after the evaluation, with `behavior.guideEnd = "ask"` (default): the player reached the end of a leveling guide (its last step for the character done, and no step before it still holding required work: skipped, optional and carried work does not), once per guide per character (`CharState().guideEnds`); `undone` the open steps left, `live` the live step (nil when all are done), `next` the guide the hand-off goes to (nil with none or a choice to make), `choose` a route choice the player makes. The guide-end window asks (UI/GuideEnd.lua); see "End of a leveling guide" |
| `GUIDE_STEPS_LEFT` | guideId, `{ guideId, left, live, next, choose }` | Engine, after the evaluation, with `behavior.guideEnd = "ask"`: a leveling guide's last step done while `left` other steps still hold required work (#3517), once, when that step was seen open this session; `live` the live step, `next` and `choose` as `GUIDE_END`'s. No end and nothing recorded: the guide-end window says how many steps are left with "Back to step N" (UI/GuideEnd.lua), and `GUIDE_END` comes once they are done or skipped |
| `GUIDE_CONTINUED` | fromId, toId, carried | Engine, after the evaluation, with `behavior.guideEnd = "continue"`: a finished leveling guide handed off by itself (the guide window's banner says so, chat while it is hidden; `carried`: Engine.CarriedQuests(fromId), said in chat) |
| `GUIDE_PLACED` | guideId, stepIndex or nil, `{ guideId, ... }` | Engine, active tab, once placement of a guide just opened ends (see "Placement"; not for a guide a login or /reload brings back): where the guide resumes, and the guides passed whole on the way; the guide window goes over the steps before it, titles and count rolling (`GF.PlayCatchUp`, after `PLAYER_ENTERING_WORLD`) |
| `CATCH_UP` | true \| false | Guide window, while its catch-up goes over the steps (`GF.PlayCatchUp`): the arrow shows an hourglass turning over in its dial's place (`Arrow.SetBusy`; Media/UI `hourglass`, `hourglass-sand`, tools/media/ui.js) |
| `SETTING_CHANGED` | path, value | Core settings |
| `TOGGLE_FRAME` / `SHOW_FRAME` | — | commands, keybinds → UI (from a hidden Polestar both show it again, the window with it; a window on but out of sight stays on and they say why: see "Out of sight") |
| `POLESTAR_HIDDEN` | hidden (true \| false) | Core, `Polestar.SetHidden` (and true again as "Keep the arrow when hidden" changes while hidden): see "Hiding Polestar" |
| `POLESTAR_PAUSED` | state ("armed" \| "inside" \| nil), why ("hand", "entered", "left", "expired", "window") | Core, `Polestar.SetPaused`: Polestar paused or resumed, or armed to inside (or into another instance); see "Pause" |
| `SHOW_PICKER` | — | commands → UI |
| `SHOW_OPTIONS` | section or nil, question or nil | commands (`/polestar ask <question>`: the question in the search box) → UI |
| `SHOW_WELCOME` | page or nil | About's Install tile, the settings search's Install result, `/polestar install` (and `/polestar welcome`) → UI/Welcome.lua (Install) |
| `SHOW_WHATSNEW` | — | About's "What's new", `/polestar whatsnew` → UI/WhatsNew.lua |
| `WELCOME_CLOSED` | — | UI/Welcome.lua, Install closed (not stepped aside) → UI/WhatsNew.lua |
| `SHOW_COPY` | title, text | `/polestar where` → UI/Copy.lua |
| `SHOW_COMMAND_BOX` | text or nil | the minimap button's menu and the Gamepad page of the settings (gamepad interface) → UI/CommandBox.lua |
| `SHOW_REPORT` | — | `/polestar report` → UI/Report.lua |
| `SHOW_DISCORD` | — | `/polestar discord` → UI/Report.lua |
| `SHOW_QUEST_ROOM` | — | `/polestar questlog`, the full-log banner's Make room → UI/QuestRoom.lua |
| `SHOW_IMPORT` | — | `/polestar import` (Core/Import.lua) → UI/Import.lua: Settings > Community guides at its Import a guide section |
| `FREE_CHANGED` | — | Free mode's pin or left-out quests changed (Polestar_FreeMode/Free.lua) → its page (Page.lua) draws again |
| `TOGGLE_PICKER` / `TOGGLE_OPTIONS` | — | key bindings and gamepad chords (`POLESTAR_MENU`, `POLESTAR_OPTIONS`) → UI: open, or close when open |
| `TOGGLE_FOCUS` | — | `POLESTAR_FOCUS` → UI/GamepadGuide.lua (focus mode) |

`UPDATE_KNOWN` (latest version) is fired by Core/Update.lua when a newer
release than any known becomes known during a session (a party or guild
member's version): the guide window's update line and the update card look
again ("Update notices", under UI). The update line lays the guide window
out again (`GF.Layout`) only when its text would change, never for the login
check alone.

Modules fire their own (`TABS_CHANGED`, `ROUTE_*`, `TRAIN_DUE`,
`CLASS_TRAINED`, `GUIDE_OUTLEVELED`, `CARRIED_CHANGED`, `QUESTDB_*`, `CODEX_LOADED`,
`ITEMDB_LOADED`, `GEAR_UPDATED`, `FLIGHT_STARTED`/`FLIGHT_ENDED`,
`FLIGHT_MARK_CHANGED`, `QOL_HEARTH_CHANGED`, `QOL_XP_UPDATED`, `MOUNT_SPOTTED`, `RARE_SPOTTED`,
`RARE_NAMED`, `RARES_HISTORY`, `SHOW_LOOKUP`, `SHOW_DUNGEON`, `SHOW_RARES`), documented
with their module.

### Settings

```lua
Polestar.RegisterDefaults(section, tbl)  -- at file load; section = "ui" | "nav" | "behavior" | ...
Polestar.Get("ui.scale")                 -- dotted path; falls back to defaults
Polestar.Set("ui.scale", 1.1)            -- writes PolestarDB.settings, fires SETTING_CHANGED
Polestar.CharState()                      -- PolestarCharDB, always a table
Polestar.IsNewCharacter()                 -- true when there was no saved PolestarCharDB as the addon loaded
Polestar.FormatDistance(yards, opts)      -- "120 yd", or "110 m" / "1.2 km" under nav.distanceUnit = "metres"
```

Every distance a player reads goes through `FormatDistance` (the arrow, the
map target's tooltip, the death helper, the rares' toasts and view); text
that embeds one takes the formatted string (`%s`). `opts.round = 5` rounds to
the nearest 5, `opts.compact` writes yards from 1000 as "1.2k yd"
(`Rares.YardsText`); metres turn to kilometres from 1000 m. The bug report
keeps yards for whoever reads it.

`PolestarDB = { schema = 1, settings = { [section] = { ... } }, packs = { [packId] = { off = true } }, imports = { [guideId] = { format, license, guide, frames } }, gearAdjust = { [CLASS] = { [spec] = { [stat] = { x } | { v } } } }, welcomeSeen = 1, gamepad = { chords = { [action] = "PADRSHOULDER+PADDUP" } } }`
`PolestarCharDB = { schema = 1, guide = id|nil, tabs = { guideId, ... }, activeTab = n, absentAt = { [guideId] = place }, closedTabs = { { id, at }, ... }, manual = { [guideId] = { ["s:g"] = true|"tick" } }, skipped = { [guideId] = { [stepIndex] = true, ["s:g"] = true } }, pins = { [guideId] = { step, done } }, offers = { [questID] = true }, skippedQuests = { [questID] = true }, shapes = { [guideId] = shape }, stepKeys = { [guideId] = { hash, ... } }, guideDone = { [guideId] = true }, flags = { fp = { [name] = true }, ... }, dungeons = { [mapId] = true }, welcomeSeen = 0|1 }`

`packs[<id>].off` hides a pack's guides account-wide (the Community guides page's
switch). `imports` holds the guides pasted in Settings, Community guides, Import a guide, as decoded
("The guide registry", imported guides). `welcomeSeen` (UI/Welcome.lua) is the version of Install (the
welcome it grew out of, whose flag it keeps) last seen: in `PolestarDB`, the account has had its Install
(later characters get only their own choices: the stat weights); in `PolestarCharDB`, this character has
(0 while due).
`whatsNewSeen` (`PolestarDB`, UI/WhatsNew.lua) is the version of the release notes last shown; a fresh
install (`ns.IsNewAccount()`: no saved `PolestarDB` as Polestar loaded) is set to the newest without them.
`update` (`PolestarDB`, Core/Update.lua) is what the update notices keep: `firstRun` (when this account
first ran Polestar; 0 for one from before), `since = { version, at }` (when this build was first run),
`peer`, `peerAt` (a player's newer release and when it was heard), `snooze` (Got it, until), `shown`,
`shownAt` (the card's last version and time), `helloAt`, `replyAt` (the guild hello's), `probed` (the
version probe's players, name -> when, at most 300), `heard` (players' answers to our probes, name -> `{ v,
at }`, at most 50, 7 days).
`dungeons` (per character) holds this character's answer per dungeon in leveling
guides, by the instance's Map id: true runs it, false skips it (`Engine.ChooseDungeon`, `when dungeon`);
the setting `behavior.dungeons` ("skip", the default, the solo route; "ask"; "run") answers the rest
("Dungeons in my route", Options, Guide, Automation). Unanswered with "ask", the first
`when dungeon` step with work now holds the route (`Engine.DungeonQuestion`); `Engine.DungeonSoon` is a chosen
run a few open steps ahead (start looking for a group) and `Engine.SkipDungeon` answers "skip" at the run.
All of it is held back while `ns.dungeonRoute` (Core/Init.lua) is false, as this version ships: every dungeon
reads Skip whatever is saved (`Own.dungeonAnswer`), `Engine.ChooseDungeon` writes nothing, `Engine.GuideDungeons`
lists none and `Engine.DungeonRouteOn()` is false, so no window offers the choice; the saved values are kept.
`behavior.suggestFrom` (default `"guides"`) is the pack suggestions come from.
Modules keep their own keys beside these (`rares`, `instances`, `names`, `alts` account-wide;
`ui`, `routes`, `classTrainLevel`, `classTrainVisit`, `qol`, `flightTimes`,
`flightNow`, `instanceRuns` per character), each described in its section or file header.

`manual` holds the player's ticks (`"tick"`, any goal but a note) **and**
latched results (`true`): NPC interactions (talk/train/vendor) are latched
during their step, and conditions that can stop holding later (goto,
sethome, hearth, fly, getfp, buy, bag-count collect, `money`, `train class` with
nothing to learn) are latched once the route moves past their step, so
leaving a zone, rebinding the hearthstone or levelling up never drags the
guide backwards. A hearth or fly that landed is also latched within its step
while that step is the live one, even while the player looks at another
step, so walking out of the arrival's subzone does not send the player back
to the flight master (#362); a step only looked at ahead never latches it,
and stepping back (Prev) keeps it. Quest goals are never latched, but for a `direct` turn-in's
QUEST_TURNED_IN during its step (a repeatable is never flagged completed): abandoning a
quest reopens its step (unless the player ticked it). `skipped` holds the
steps the player skipped (step number) and the optional goals they skipped
(`"s:g"`). `pins` is the step the player was looking at when it is not the
live one (Prev/Next/Goto). (Older saves also hold `offers`, the quests a
giver did not offer; login drops it: no such mark is kept, #741.) All of
them are keyed by step position: `stepKeys` (a hash per step of its verbs and
ids) lets a pack update carry them to the steps it kept (see "Placement"),
and, for a step it changed, to the step that has the same goal now: the
changed step's goals come from `ns.LegacySteps` (Core/LegacySteps.lua,
written by `forge guide legacy-steps` from the guides earlier releases shipped), so a
check-off goes to the goal with the same verb and quest (or item, landing),
a skip and the saved view to the step sharing most of its quest goals
(`Own.remap`, `Own.legacyMaps`). The save's keys are those of the steps as
planned for the character (the feeder plan's left-out quests taken out of
them), the list's and the guide's those of the steps as released: a saved
step neither has is read as a released step (the guide's own, or a listed
one) with every goal of some of its quests taken out, quests no step the
save shares with them has (`Own.plannedSteps`, hashing each released step's
versions; #3440: read as unknown, they held 0.4.1.1 players up to 88 steps
back). `shapeVersions` holds the pack version a
guide's shape was saved with, `ownShapes` the shape of the guide as
registered (never as planned for the character) then.
An update never moves a player back (#1353 upgrade): when a guide's shape
came from another version of its pack and the guide itself changed (its own
shape, the guide as registered, differs from `ownShapes`: `Own.updated`; a
guide a pack update left as it was keeps everything as is, though its shape
as planned for the character differs), `Own.noteAdded` notes what the update
added (steps none of whose quest goals the old guide had there, goals it did
not have or had only further on, and goals of a carried quest an earlier
release had optional only: `required` in LegacySteps.lua; a changed step
whose goals no earlier release in LegacySteps.lua lists adds nothing in its
stretch, as nothing tells what it had: read as all new, it hid quests never
taken, #2350; a feeder step counts as added unless the save's guide had it
planned in too), and the first
placement with the quest log in passes what of it lies behind the player's
place (`Own.passAdded`: the first step that holds for content the old guide
had, by the step's own rule, `Own.holds`: a vendor check-off beside other
work never holds it, nor does work of a quest not taken whose every accept
the update added, `Own.addedWork`, #3464: a kept kill step whose quest the
update moved before it), as `gone` steps and goals that no longer apply; nothing shows as
skipped, and what of it the player has done is not passed: it shows done (a
step passes whole while work of it is open). An accept passed takes its
quest's later goals with it (orphaned). A quest the player carries whose remaining work is among them (its
hand-in ahead or not: a hand-in is no work, #1595) is
noted `behind`: the guide window lists it under the step as "Still to do"
(`Engine.GetBehind`; a click points the arrow, a right-click skips or
abandons it) and While-here offers its objectives nearby; the place stays.
Recovery bypasses the update's `gone` mark, not the step's conditions.
Both lists check `when` against the character now, not the outcome saved
when the route passed the step. A hunt that needs level 34 cannot supply
a badge or an arrow at 33; its saved quest remains available at 34.
A quest ahead that needed something passed is planned again (`Own.replan`,
`Own.goneSource`): the passed step comes back just before it when it is on
the way (the catch-up's local rule), else the quest drops out with what
follows. Safety: the mapping runs once per saved guide (the save is stamped
with the pack version, `shapeVersions`); it runs under `Own.safely`, so an
error puts the save back, restores it by kept steps alone, and writes one
line to the debug log (`/polestar report`) instead of a Lua error;
LegacySteps.lua is a function whose table is built only for that mapping and
dropped at the first `QUEST_LOG_UPDATE`; Reset progress clears `gone` and
`behind`, and none of them binds the step arrows, Skip or the guide list.
What earlier updates passed stays passed through the next one (0.3.5 ->
0.3.6 -> 0.3.7): `Own.noteAdded` sets the save's `gone` and `behind` aside
(`passedBefore`), and the new pass starts from them and adds to them; of
them it drops only a step at or after the player's place whose passed quest
work is open and whose quest is not handed in (`Own.backInPlay`). Passes are
noted by step key, so a passed step the new update changed takes its passes
along: what was passed in the old step (its goals from LegacySteps.lua) is
passed in the new steps of the stretch it became (`Own.carryGone`). A save
from before `ownShapes` existed counts a version change as an update of each
of its guides once, as before, and keeps its passes.
A saved tab of a leveling guide that kept fewer than half of those steps
(`Own.reworked`, a step planned from one the guide still has counting as
kept: an update reused the id for another part of the route, as
0.3.5 did for Horde 04-06, #1328) moves, at the first `QUEST_LOG_UPDATE`
after it comes back, to the pack's leveling guide with the most quests of
the log to work on (`Guides.FollowLog`; never one open already), and chat
says so, naming the guide by its title in the save's release
(`titles` in LegacySteps.lua, by `shapeVersions`). Moved or not, such a tab
notes no update (`Own.noteAdded`: nearly all of it would pass) and opens
where the log puts the player (`Own.logPlaced`, `Own.noteMovedBehind`): the
last step with progress on a quest of the log (a quest an earlier release
offered in another guide counting), read first among the steps the save had,
in the save's order (`Own.reworkedOrder`, noted by `checkShape`: a part of the
guide moved elsewhere keeps the player where their own route got, 0.4.1.1
-> 0.4.3 Burning Steppes' Azshara), else the first with work of one; its
steps before pass as an update's new steps do.

### Profiles

```lua
Polestar.Profiles.List() / Active() / Switch(name) / New(name, copyFrom?) / Copy(from, to) / Rename(old, new) / Delete(name)
Polestar.Profiles.UseForCharacter(on) / UseForClass(on) / Source()   -- "character" | "class" | "account"
Polestar.Profiles.CATEGORIES                              -- { { id, label, help }, ... }: the parts a string carries one by one
Polestar.Profiles.Export(name?, { categories = { id = true, ... } }?) -> string, count   -- every category when nil
Polestar.Profiles.Import(text) -> preview | nil, why     -- nothing changes until Apply
Polestar.Profiles.Changes(preview, pick?) -> { { path, category, label, theirs, reset }, ... }
Polestar.Profiles.Apply(preview, name, pick?) -> true, undo   -- name = Active(): into the profile in use; else a new profile
Polestar.Profiles.Undo(undo) -> true | nil, why           -- an Apply taken back
Polestar.Profiles.CategoryOf(path) -> id, how             -- how: "position" | "own" | "page" | "hidden" | "fallback"
Polestar.Profiles.RegisterPosition(path, shape)          -- a position setting a string may carry ("xy" | "pxy" | "ppxy" | "anchor")
Polestar.RegisterMigration(id, fn(settings, ran), opts?)  -- at file load: runs once per id over every profile; ran: the ids run over those settings before; opts.strings = false: never over a profile string
```

`Core/Profiles.lua`. A profile is a named set of settings. The one in use
stays in `PolestarDB.settings`, so `Get`/`Set` and every module are
unchanged; the others wait in `PolestarDB.profiles[name]`, each its own table
(never one table under two saved keys). `PolestarDB.profileActive` names the
one in `settings`; a character uses its own (`PolestarCharDB.profile`), else
its class's (`PolestarDB.classProfiles[CLASS]`), else the account's
(`PolestarDB.profile`, `"Default"`). At `ADDON_LOADED`, before any `OnInit`
handler (Init.lua calls `Profiles.Load`), that profile is swapped in and the
registered migrations run (`PolestarDB.migrations[id] = true`, over the settings
in use and every stored profile; one registered later runs at once). Each gets
the ids that had run before this login (a string's: those it names), so it can
tell which version the settings are from. An
import runs the ones a string is from before over its settings, except those
registered with `strings = false`: a changed default kept for the players who
had it (`behavior.skipGrey`, on since 0.4.3, stays off in every profile saved
before; a fresh install is marked without it) leaves a string's unset value
at today's default.
Settings saved before profiles are the profile `Default` where they are. A
switch fires `SETTING_CHANGED("")` (as `ResetSettings`), so every module
repaints; any change to the list or the choice fires `PROFILES_CHANGED`. A
rename is kept in `PolestarDB.profileRenamed` so another character's own
choice follows it. `Default` is never renamed or deleted; the profile in use
is not deleted. `/polestar profile <name>` switches.

A profile string is `!PSS1!<Adler-32>!<base64 of zlib of JSON>` (the guide
import string's envelope, its JSON reader and checksum), the JSON
`{ format = 1, name, categories = { id, ... }, screen = { w, h, scale }, migrations, settings = { ["section.key"] = value } }`,
written by the client's encoder when it has one, else as stored zlib blocks in
plain Lua. Data only: each setting needs a registered default and a value of
its type (a colour `{ r, g, b[, a] }` in 0–1; a position of its registered
shape; in a slider's range or among a dropdown's choices when an Options
control says so); `ui.shown` never travels; anything else is dropped and
named; caps on length, payload, settings, texts and names. A string from
before a migration is migrated as it is read.

A string carries the categories ticked on Make a string (`P.CATEGORIES`)
and names them, so a setting it leaves out of one is at its default there:
taken into the profile in use, a category becomes the sender's, the
receiver's own changes in it going back to their defaults (`P.Changes`
lists them, `reset = true`), while a category not taken stays as it is. A
string from before 0.4.0 has `areas` (`look`, `guiding`, `positions`) and
maybe `scope = "look"` instead, which a reader passes over: it holds the
categories its settings fall in, and only the settings it carries change.
Older readers pass over `categories` the same way. A setting's category
comes from where it lives, so a setting added to a page falls in with the
rest of its page or section: its home on the settings pages (the first
page in the sidebar's order that shows it, `O.AllControls`), its page's
category, else its tab's or section's as `PAGES` in `ProfileStrings.lua`
says. Before that, a position (`RegisterPosition`) is Window positions and a
few settings go with another part than the section they sit in (`OWN`, by
key or the start of one); a setting no page shows goes by the start of its
key (`HIDDEN`), and one no rule names goes with Quests & automation rather
than out of the string (`how = "fallback"`). Profiles carry no key bindings:
the bindings are the game's, and a profile's own key is the account's.
`forge-addontest`'s `profiles.rs` fails on a setting of Polestar's that falls
back and on a control whose category is not its page's.

| Category (`id`) | Its settings |
|---|---|
| Skin & colours (`skin`) | Theme: Colour, Names and Frames (the skin, its variant `ui.skinVariants.*`, the accent, backgrounds, names' colours, frames and motion); the game menu's button (`ui.gameMenuButton`); EllesmereUI's accent |
| Fonts & text size (`fonts`) | Theme: Text (fonts, sizes, outline, shadow, text colours); EllesmereUI's font (`ui.matchFont`) |
| Guide window (`window`) | The Guide window page (what it shows, when it hides, show and hide, lock and growth); Guide > While you play > Pause; Guide > Automation > Profession guides; Setup > Profiles > Install & updates; Buttons > Launcher & minimap; Gamepad; the guide menu's scale and faction |
| Arrow & map pins (`arrow`) | The Arrow and Map pins pages; Guide > Arrow & routes > Arrow and Other waypoints; the Map page (guide pins, quest markers, rares', dungeons' and travel's pins, NPC services, zones and coordinates); TomTom |
| Route lines & travel (`routes`) | The Route lines page; Guide > Arrow & routes > Routes, Along the route, Getting around; Quality of Life > Travel; Trackers > Travel (flight timer, journey); Alerts & toasts > Transport alert; Shortest Path Forever |
| Quests & automation (`quests`) | Guide > Automation (but the two below); Guide > While you play > Dynamic Questing; Questing > Quests and Group (the quests-new-in-Forever mark too); Quality of Life > Quests, Social, Game; guide suggestions; the other integrations |
| Buttons, alerts & trackers (`hud`) | Buttons > Action buttons; Questing > Buttons; Alerts & toasts (Rare alert, Heads-up card, Class quest card); Trackers > Instances & XP, Party panel; Discovery > Rares; Quality of Life > Leveling (less Trainers) |
| Gear & rewards (`gear`) | Questing > Rewards & gear (and Talents); Quality of Life > Vendors (merchants, restock, bags) and Leveling > Trainers; `talents.*` |
| Dungeons & lookup (`dungeons`) | Discovery > Lookup and Dungeons; Dungeons in my route (`behavior.dungeons`) and Group quests (`behavior.groupQuests`); `dungeons.*` |
| Window positions (`positions`) | Every registered position (the guide window, the arrow, the floating button, the alerts, the trackers, the party panel); Move frames' snap and grid (`movers.*`); the minimap button's angle; the settings window's size |

`P.Apply` into the profile in use writes what `P.Changes` lists through
`ns.Set` (the look repainted once, `ThemeInternal.batch`) and answers an
undo, `{ profile, was = { { path, value }, ... } }`; as a new profile it
writes the string's settings of the categories picked over the defaults and
answers `{ made, from }`. `P.Undo` puts the profile's values back (through
`ns.Set` while it is in use, else into its table), or switches back to
`from` and deletes the profile made. The strings' code is the settings'
addon's (`Polestar_Options/Core/ProfileStrings.lua`), never in memory at
login: core's `Export`, `Import`, `Changes`, `Apply`, `Undo`, `Portable`,
`FreeName`, `Pack`, `CategoryOf`, `LabelOf`, `ValueText` and `Same` load it
on their first call (`UI.LoadOptions`; in a fight they answer
`nil, "combat"`) and it takes their place; `RegisterPosition` keeps a shape
for it until then.

The Profiles page (`Polestar_Options/UI/Profiles.lua`, settings window,
Setup) has two tabs. **Profiles**: a picture card per profile, its picture
drawn from that profile's own values by the elements' look code (its skin's
guide window as the skin picker draws it, in its colours, `UI.SkinWindow`;
its arrow's dial; the map's target pin; the profile in use
from the live settings, drawn again as they change), "In use" on the one
this character uses, else who else does ("Every Mage", "Whole account"),
the last card a new one; This character (the profile in use, this
character's own choice, its class's); the selected profile (who uses it,
how many settings are off their defaults, Share), with Use, Copy, Rename,
its key and Delete (a second click within three seconds). Picking a card selects
it and Use switches, as in the guide menu; New and Copy switch to the
profile made. A profile's key (Set a key, then the key or gamepad button,
through `Gamepad.Capture`; a key the game or another addon binds is
refused, and with the game's gamepad interface on, a gamepad button;
right-click takes it away) switches to it out of combat, with a word in
chat: `P.Key(name)`, `P.SetKey(name, key)` in `PolestarDB.profileKeys` (the
account's, one profile a key, following renames and gone with the profile),
set by `P.ApplyKeys()` at login and on each change as override bindings of
the hidden button `PolestarProfileKey` (never in a fight: it waits). The
footer's profile menu shows each profile's key in its tooltip. **Share**:
Make a string (the profile it is made of; a checklist of the categories, each
row its box, its name, how many of the profile's settings off their defaults
it holds and a chevron opening the list of them; every one ticked but
Window positions to start with, and a line saying why while it is not; the
string selected for copying, in a copy box three lines tall at most that
scrolls in its well as the report window's, its bar beside it and the page's
wheel left to the page) and Import (a pasted string's preview: whose,
how many settings, how many differ; a checklist of the categories it holds,
each with its changes, its list giving the setting, yours and theirs, a
category that changes nothing and carries nothing greyed; Window positions
unticked when the string was made on another screen or UI scale; what is
left out), then Import as new (named, and switched to) or Apply to current
(after a dialog), and an Undo on the line it leaves. Each card's header
has the quick picks (All, None, Skin only, Skin & fonts); one list is
open at a time.

### Commands

```lua
Polestar.RegisterCommand(name, fn(argString), help, quiet)
```

`/polestar`, `/pole` and `/ps`. No argument fires `TOGGLE_FRAME`. `help` lists
registered commands with their `help` lines (already translated:
`L["..."]`). A command typed while Polestar is hidden brings it back first
(`SetHidden(false)`), as it asks to see something, unless it is registered
`quiet`: one that only prints or sets (`hide`, `status`, `tabs`, `debug`,
`arrow`, `way`, `near`, `route`, `skipleg`, `xp`, `bags`, `questdb`,
`instances`, `restock`, `pause`, `resume`). Core registers (Core/Commands.lua): `guides`,
`options`, `show` (`SHOW_FRAME`), `hide` (hides or shows all of Polestar;
`hide arrow` toggles "Keep the arrow when hidden", see "Hiding Polestar"),
`next`, `prev` (look at the next/previous step; nothing changes), `skip`
(skip the step shown, for good), `reset` (clear ticks, latches, skips and
the saved view for the current guide), `guide <id>`, `status`, `tabs`,
`tab <n>`, `close`, `path` (the route choice), `install` and `welcome` (`SHOW_WELCOME`),
`packs` (Options at Community guides), `gamepad` (Options at Gamepad), `where`, `questlog` (`SHOW_QUEST_ROOM`), `report` (`SHOW_REPORT`),
`discord` (`SHOW_DISCORD`), `debug`, in Core/Perf.lua `perf` (no argument
toggles, `on`, `off`, `report`, `reset`; see "Caught errors and the Polestar
Discord"), and in Core/Pause.lua `pause` (no
argument toggles, `on`, `off`) and `resume` (see "Pause"); Nav adds `arrow`, `way` and `route`;
modules add theirs (`xp`, `gear`, `instances`, `dungeons`, `lookup`, `mount`,
`rares`, `talents`, `alts`, `questdb`, `import` (`SHOW_IMPORT`, Core/Import.lua),
`update` (the update card, Core/Update.lua)).

The flight games (`Maps/Arcade.lua`) register `arcade` (Freedoom Arcade),
`jewels` (Sky Jewels) and `tetris` (Tetris); each loads `Polestar_Arcade` on
first use and puts any other game open away first. Sky Jewels keeps the
current level and settled board in `PolestarCharDB.skyJewels` and its mute in
`PolestarCharDB.skyJewelsMuted`; a saved board it can't use starts a new
board at the saved level when that level still exists. Tetris keeps its run
and best score account-wide in `Polestar_TetrisDB`.

With the game's gamepad interface on, only Tetris is offered
(`Arcade.Available`, the picker, the flight card, the guide menu's Play
row): it plays with the gamepad (D-pad, A, B, X, Y and Start through
`Polestar.Gamepad`, window `PolestarTetrisFrame`), and Freedoom Arcade and
Sky Jewels need the keyboard and mouse (`GAMES[].pad` marks a game that
plays with the gamepad). A saved `arcade.game` of another game stays as
saved: the flight offers Tetris instead, the picker shows Tetris
(`Arcade.Shown`), and playing Tetris from the card leaves the saved game
alone. The flight arcade section of the settings shows with the gamepad
interface (a search for "arcade" finds it), its picker listing only the
games that play there, and its help says why. Polestar_Arcade registers no
Freedoom slash command (`/arcade`, `/doom`) with the gamepad interface on.

`where` prints the player's map and position as two guide lines, `zone map
<uiMapID>` and `goto <x>,<y> live` (two decimals, the client's live frame,
marked `live` because typed coordinates are read in the Era frame), then "For
another goal, add @x,y live", and fires `SHOW_COPY` with the two lines. In an
instance or on a map without a position it prints why instead.

### Caught errors and the Polestar Discord

```lua
Polestar.SafeCall(fn, ...)    -- runs fn; an error is noted, then handed to the error handler (the same message at most once every 30 s)
Polestar.Safe(fn) -> fn'      -- fn through SafeCall (nil stays nil): every OnUpdate script's handler
Polestar.After(s, fn) / NewTicker(s, fn, n) / NewTimer(s, fn)   -- C_Timer's, the callback through Safe; every timer of the addon's
Polestar.Log(text)            -- a line into the rolling log (the last 200, "HH:MM:SS text"), kept whether or not debug is on
Polestar.DebugLog(n?) -> { line, ... }   -- its last n lines, oldest first
Polestar.NoteError(err)       -- notes an error Polestar caught (SafeCall, Hooks' callbacks)
Polestar.Errors() -> { { msg, count, seq }, ... }   -- this session's, oldest first, the last 5 kept
Polestar.NoteBlocked(addon, fn)   -- notes a protected call the game blocked from Polestar or Polestar_*
Polestar.Blocked() -> { { addon, fn, count, at, seq }, ... }   -- this session's, oldest first, the last 5 kept
Polestar.OwnAddon(name) -> bool  -- one of Polestar's own addons (Polestar, or a Polestar_* whose Author is Polestar)
Polestar.OurSite(stack, skip) -> "Polestar/Core/Engine.lua:812" | nil   -- the first line of our code in a debugstack() text, past the files in skip
Polestar.SetProbe(timed | nil)   -- the perf probe's way in: every handler goes to timed(fn, kind, where, ...); nil puts the plain dispatchers back
Polestar.PROBE                -- the probe's kinds: EVENT 1, MESSAGE 2, SAFE 3, CALL 4
Polestar.HandlerPlace(kind, where, fn) -> at, of | nil   -- fn's place among the live handlers of an event or message
Polestar.NoteMadeAt(fn, from) -> fn / MadeAt(fn) -> site | nil   -- where a callback run through a shared function was made (past Init.lua and `from`), for the perf probe's names
Polestar.Perf.Start() / Stop() / Reset() / IsOn() / Ran() / Cost()   -- the perf probe (/polestar perf); Cost: ms a call
Polestar.Perf.ReportText() / ReportLines()   -- all it measured / the report's section; nil when it has not run this session
Polestar.DiscordURL           -- the Polestar Discord's invite
```

Every message and game-event handler, init and login callback and command
runs through `SafeCall`, and Hooks' callbacks through their own `pcall`, so
the errors Polestar catches are noted by their first line, counted, for the
report a player copies (UI, "Reporting a problem"). Polestar never replaces
the game's error handler: wrapping it would shift the stack the game and
!BugGrabber show for every error. Taint is no Lua error: `ADDON_ACTION_BLOCKED`
and `ADDON_ACTION_FORBIDDEN` (the addon blamed, then the function) go to
`NoteBlocked`, which keeps those blaming Polestar or a `Polestar_*` addon
with the addon, how often and the time it last came (`%H:%M:%S`), so a
report on a broken gamepad or button does not read "Errors: none". Each also
says where: the first line of ours on the stack (the event fires inside the
blocked call), or, with none of ours on it, "via <function> <file:line>": the
blocked C function and the game's own line that called it, tainted by ours
earlier. `seq`, one counter for both lists, says which came last.

OnUpdate scripts and timer callbacks are run by the client, not the bus:
each goes through `Polestar.Safe` / `Polestar.After`, so their errors are
noted and passed on like a handler's. An error handed on is passed to the
game's handler at most once every 30 seconds per message (a loop that keeps
failing would flood it); every one is still noted and counted. The rolling
log holds `Polestar.Debug` lines, caught errors and blocked calls whether or
not `/polestar debug` prints them; the report ends its details with its last
five lines under "Log:", before anything else gives way to Discord's 2000
characters, after the quest log ("Quest log 12/40: 783 1/3, 7 done, …", left
out when empty) and the Settings section.

The perf probe (`Core/Perf.lua`, `/polestar perf`, off at every login) finds
which of Polestar's handlers make a player's game stutter. Off, none of it
runs: game events' handlers on every bus, `Fire`, `Safe`'s callbacks and
`SafeCall` are the plain ones (only each `QoL.Coalesce` notes where it was
made as it loads, `NoteMadeAt`, so the report can tell the refreshes
apart). On, `Polestar.SetProbe` swaps in timed ones for each handler,
and the probe wraps Polestar_Nav's `Path.after` (the walking router's
search slices); it times each with `debugprofilestop` (its own cost,
measured when it starts, is about a microsecond a call) and keeps, per
handler, the calls, total and own milliseconds and the slowest call; the
last 200 spikes (a call of 2 ms or more, with its event or message, nested
or not, and the step, quest log count, combat and map then; a frame where
Polestar's handlers, or the game's profiler's figures for Polestar and
Polestar_Nav, came to 5 ms or more, with its three slowest calls); the game
frames of 50 ms or more and how many were Polestar's; and every 5 seconds
`C_AddOnProfiler`'s figures for each of Polestar's addons, all addons, the
whole game and the five addons with the highest peak and the most frames
over 10 ms. A handler is named by where it was made while the probe was on
("timer Nav/Nav.lua:259") or as noted (`MadeAt`), else by its name in
Polestar's tables ("Nav.Refresh"), else by its place among its event's
handlers ("QUEST_LOG_UPDATE #3/14"). A profiler figure far above what the
handlers add up to means the time is in code the probe does not wrap (a
bare OnUpdate or C_Timer: UI/NameTargets.lua's watcher, Alts/Snapshot.lua's
write, Nav/Journey.lua's tell). `/polestar perf report` shows it all in the copy window; once it has
run, the report's details carry a compact section ("Perf: on 10m02s · …",
the worst call, the worst frame, the handlers with the most time, the
profiler's line) after the quest log. No names, realms or positions: only
the map's number.

The Settings section (UI/Report.lua, `settingsSection`) lists the settings
of the profile in use that differ from their registered defaults, so a
report tells a setting the player turned from a bug:

```
Settings: profile Raid (character) · 23 changed
behavior.autoAccept=off behavior.whileHereRadius=180->400 nav.routeStyle=balanced->fastest
gear.minUpgrade=1->5 qol.sellJunk=off
looks: skin=hearth scheme=night · 12 positions moved · 4 other looks
+9 more #3fa2c1d0
!PSR1!3fa2c1d0!eJxL…
```

The first line names the profile and whose choice it is (`Profiles.Source`:
character, class or account), or reads "Settings: all defaults" on the
account's Default profile with nothing changed. Each setting goes by its
key: a switch as `on`/`off` (its default the other one), anything else as
`default->value` (numbers to two places, a choice's id, a place's numbers, a
colour as `#rrggbb`). A key no module registers a default for is left out.
The list ranks what most often changes what Polestar does first (the guide
and its automation, navigation, quests and dungeons, targeting and the quest
buttons, gear, quality of life, then the rest); pure looks (where frames
sit, sizes, colours, fonts, the skin's picks: the Look pages' own sections
and names ending in a place, colour, size, opacity, font, outline, shadow,
backing or icon) make the one `looks:` line. Past `R.SETTINGS_MAX` (600)
characters the list keeps the settings that rank first and ends with
`+N more #<Adler-32 of them all>` (every setting as the list writes it,
the list's order then the looks, one a line), and the packed line carries
the rest, the settings the list left out and then every look, in the import
strings' envelope (`Import.Envelope("!PSR1!", …)`, the writer profile
strings share): with the list it is every setting, which the Discord bot
unfolds on the issue and checks against that Adler-32
(tools/discord-bot/lib/report.js). A
report too long for Discord gives up the packed line first, the looks line
and the list's last lines among the details (counted into "+N more"), the
first line only after Routes. Settings only: no character's name, chat,
account or realm, and a profile named after a character or realm on the
account reads `custom`; the window says so under its buttons until the
report shows.

### Frames under the game's UI

```lua
Polestar.CreateFrameUnder(kind, name, parent, template) -> frame   -- CreateFrame with no parent, then SetParent(parent)
```

Forever's gamepad interface hooks `CreateFrame`
(`Blizzard_GamepadSmartNavigation`, `SetupFrameHooks`): when the parent is,
or is under, one of its open panels (the world map, the quest frame, the
talents, the settings...), it rebuilds that panel's button groups inside the
caller's code. Called from Polestar, the panel's tables are left tainted and
the next gamepad action there is blocked ("An action was blocked because of
taint from Polestar"; seen in game as a quest reward was taken, then on every
panel after it). `SetParent` is not hooked. So every frame of Polestar's
whose parent is a game frame, or is under one (the map canvases, the
minimap, the quest reward and talent buttons, the XP bar, and the frames
under those), is made through `CreateFrameUnder`; frames under Polestar's
own windows, which hang off `Polestar.UIParent` (see "Hiding Polestar"), are made with `CreateFrame`. No
`CreateFramePool` with a game frame either: it calls `CreateFrame` with its
parent. `tests/lua/wow_stub.lua`'s `CreateFrame` raises on a call from addon
code whose parent is, or is under, a frame addon code did not make
(`stub.underGameFrames`), and `rust/crates/forge-addontest/tests/addontest/nav-mapcanvas.rs`,
`rust/crates/forge-addontest/tests/addontest/qol.rs` (the reward marks, the XP bar mark) and
`rust/crates/forge-addontest/tests/addontest/talents.rs` (the talent marks) check that none was made.

### Hiding Polestar

```lua
Polestar.UIParent                  -- PolestarUIParent: the layer every Polestar frame on the screen hangs off
Polestar.Hidden() -> bool          -- Polestar is hidden (this character, kept through a /reload)
Polestar.SetHidden(on) / Polestar.ToggleHidden()
Polestar.HideKeepsArrow() -> bool  -- "Keep the arrow when hidden" (this character)
Polestar.SetHideKeepsArrow(on)
Polestar.ArrowHidden() -> bool     -- hidden and not keeping the arrow: the arrow, its travel button and arrival chime go
Polestar.GuideShown() -> bool      -- the guide window's state shown, Polestar not hidden and not paused
Polestar.GuideWindowOn() -> bool   -- the window's own state (ui.shown, the instance wait), hidden or not
Polestar.PlaySound(kit, channel, arrow) / Polestar.PlaySoundFile(file, channel, arrow)
```

One switch per character hides everything Polestar shows and brings it back
as it was: a click on the minimap button (`Maps/MinimapButton.lua`), on the
floating button (`UI/Launcher.lua`) or on Polestar's row in the addon
compartment, the `POLESTAR_HIDE` binding ("Hide/show Polestar"; a gamepad
chord too, `UI/Gamepad.lua`) and `/polestar hide`. `SetHidden` keeps it in
`PolestarCharDB.hidden` (read as the addon loads, so a `/reload` or the next
login starts hidden and nothing flashes up), then fires `POLESTAR_HIDDEN`
(hidden), and `GUIDE_SHOWN` when `GuideShown()` changes with it. The engine,
party sync, the Recorder, the vendor and delete guards, the quest automation
and the navigation's own state run on, so Polestar comes back on the step the
player reached; nothing it would have shown meanwhile is kept for later (no
toast, alert, sound or ping waits).

How each surface hides:

- Frames on the screen: every Polestar frame that would hang off `UIParent`
  is made with `Polestar.UIParent` as its parent (anchored to `UIParent` as
  before). The layer is a plain frame the screen's size at `UIParent`'s frame
  level; hiding is its `Hide()`, so each window, card, toast and panel keeps
  its own shown state, their OnUpdate scripts stop, and they come back as
  they were. A window whose OnHide closes or resets it checks
  `self:IsShown()` first (an ancestor's hide fires it too). While hidden, the
  windows under the layer leave `UISpecialFrames` (`CloseOnEscape` keeps the
  list): the client's `CloseSpecialWindows` hides a listed window that
  `IsShown`, seen or not, and Escape would close one out of sight instead of
  opening the game menu.
- Not under the layer: the secure buttons (the quest item, target, step,
  Hearthstone, bag, travel, rare and name-target buttons; a protected child would
  make the layer protected in a fight): each follows `GuideShown()` (the
  action set through `QoL.Buttons.Shown`, which with
  `qol.hideButtonsWithGuide` off keeps it while only the window is hidden) or
  `ArrowHidden()` and changes out of combat, as before, so in a fight the
  rest goes at once and they go when it ends (back the same way). The arrow
  (`Nav/Arrow.lua`, `shouldShow`: `not ArrowHidden()`), which "Keep the arrow
  when hidden" may keep, and the ways back: the minimap button (dimmed:
  `Maps.PaintHidden`, its tooltip says how to show Polestar), the floating
  button and the menu they open.
- The maps: every drawing on a map canvas is made under the view's frame
  (`view.frame`, MapCanvas), which `POLESTAR_HIDDEN` hides on every map; its
  listeners get "hide", and "show" with fresh values when it comes back. The
  world map's info bar and the instance and coordinates readouts check
  `Hidden()` too.
- The minimap (its children are the game's, and the route lines, pins, pings
  and trail draw there): `Pins` and `RouteLines` draw nothing and sample
  nothing while hidden (their drivers hang off the layer, so their OnUpdate
  stops), and redraw on `POLESTAR_HIDDEN`; pings due while hidden are marked
  played, not sounded on the way back.
- Marks on the game's frames and lines in its tooltips and menus: the bag
  arrows and glow, the quest bag marks, quest levels, nameplate icons, the
  turn-in captions in another addon's quest tracker, the talent overlay, the
  XP bar mark, the reward marks, the flight map's node mark (the step key
  still flies there), the restock button, tooltip lines (`Hooks.decorate`),
  item clicks, and Polestar's
  entries in the quest log, map tracking and minimap menus: each asks
  `Hidden()` and redraws on `POLESTAR_HIDDEN`. The Quick Keybind Mode shows
  none of Polestar's buttons while it is hidden (`mayForce`), and its key
  catcher hangs off the layer.
- Sounds go through `Polestar.PlaySound` / `PlaySoundFile`: silent while
  hidden; one passed `arrow` (the arrival chime) is silent only while
  `ArrowHidden()`. Toasts and banners showing as Polestar hides are taken
  down (the rare and while-here toasts, the transport banner and notices,
  open menus), and none shows while hidden (a rare spotted, a while-here
  line, a notice: `Alerts`' `present` returns at once).
- `ArrowHidden()` also stops the arrow's mirrors (TomTom's and the game's
  waypoint, `Nav/Bridges.lua`) and the hand-off to Shortest Path Forever
  (`Nav/Handoff.lua`); the cast prompt (`Nav/Prompts.lua`) goes with the
  arrow. `/polestar arrow`, `way` and `near` say why the arrow does not show
  (`Nav.SayGuideHidden`).

"Keep the arrow when hidden" (`PolestarCharDB.hideKeepsArrow`, off by
default): the minimap button's menu, Options (Guide, Window, Show and hide)
and `/polestar hide arrow`. Changed while hidden, it takes effect at once
(`POLESTAR_HIDDEN` true again). The menu also has the guide window
(`TOGGLE_FRAME`) and the arrow (`nav.arrow`, `Nav.ToggleArrow`) on their own.

Opening a window brings Polestar back first: the toggle and show of the
guide window (`TOGGLE_FRAME`, `SHOW_FRAME`: hidden, they show Polestar and
turn `ui.shown` on), the menu's Guides, Lookup and Options, the bindings
for the guide menu, the options, focus and the report, the game menu's
Polestar button, and every command not registered `quiet`.

`rust/crates/forge-addontest/tests/addontest/hide-all.rs` hides and shows a
loaded Polestar with every surface up (the round trip restores each frame's
shown state, nothing draws or plays while hidden, a `/reload` keeps it, a
fight holds only the secure buttons back), and keeps a registry of every
frame parented to `UIParent`, the minimap or a game frame and every sound
call: a new one fails the test until it is listed, so a new surface is
decided on. New frames on the screen take `Polestar.UIParent` as their
parent, new sounds go through `Polestar.PlaySound`, new toasts check
`Polestar.Hidden()`, and new map drawings hang off `view.frame`.

### Out of sight

```lua
Polestar.OutOfSight(frame) -> bool  -- shown, but another addon keeps it out of sight (its scale under 0.2)
Polestar.SayOutOfSight() -> bool    -- one chat line: which of the window and the arrow is out of sight, how to get it back
Polestar.WatchSight(frame, role)    -- role "window" | "arrow": post-hooks its SetScale and OnShow
```

Some UI addons follow the guide's steps in their own quest tracker and route
and keep one arrow on screen by turning the guide window and the arrow down
to nothing (a scale far below a pixel, alpha 0) instead of hiding them, laid
again after each of Polestar's own `SetScale` and `SetAlpha`. Both still read
as shown, so `GuideShown()` holds and the action buttons stay (the target
button may be all the player sees). It is told by the scale alone: Polestar
never sets its own frames' scale that low (the window's is 0.6 at least, the
arrow's 0.5), while the player's own fades take both to alpha 0 in a fight
(`guideWindow.combatAlpha`, `nav.arrowCombatAlpha`) and the window to 0.03 at
rest (`ui.opacity` 0.3 times `guideWindow.idleAlpha` 0.1).

- The guide window (`UI/GuideFrame.lua`) and the arrow (`Nav/Arrow.lua`) are
  watched: the first time on the account one of them goes out of sight
  (`PolestarDB.sightTold`), a notice at the top of the screen for 12 seconds
  and the chat line say so; not while Polestar is hidden.
- The window's toggle (`TOGGLE_FRAME`: `/polestar`, its key, the minimap
  menu's Guide window) leaves a window that is on but out of sight on and
  says why instead: turning it off would take away only the action buttons.
  Showing a window that stays out of sight (the toggle, `SHOW_FRAME`) says
  so too. `Nav.ToggleArrow` does the same for the arrow, and
  `Nav.SayGuideHidden` (`/polestar arrow show`, `way`, `near`) names it.
  Polestar never takes its frames back from the other addon.
- Scales are worked out from the scale Polestar set, never the frame's own:
  `GF.ApplyScale` from `GF.scale`, and unlock mode's `Movers.Ratio` from the
  setting's scale while the frame is out of sight, so a box stands where the
  frame would and a drag saves a place on the screen.

`rust/crates/forge-addontest/tests/addontest/out-of-sight.rs` plays it with a
stand-in for such an addon.

### Pause

```lua
Polestar.Paused() -> nil | "armed" | "inside"
Polestar.PauseHides(part) -> bool  -- "arrow", "window", "nagging" while paused; "map", "automation" with their setting too
Polestar.SetPaused(on, why) / Polestar.TogglePaused(why)
Polestar.PauseInside() -> bool, mapID  -- in a dungeon, raid, battleground or arena (mapID when the client gives it)
Polestar.PauseHowToEnd() -> text   -- the key, the minimap button's menu or /polestar resume
Polestar.Now() -> seconds          -- the pause's clock: Compat.Now(), or time() where the Compat in place has none
```

The player levelling with a guide who goes off to run a dungeon pauses
Polestar, one switch per character: the arrow and the guide window step aside
on the way there and inside, and Polestar resumes by itself once the player
leaves the dungeon alive. Pause stops what Polestar shows and steers with, not
the Engine, which keeps following the quest log. Ways to pause or resume: the
guide window's menu and the minimap and floating buttons' menu ("Pause"), the
`POLESTAR_PAUSE` binding ("Pause the guide"; a gamepad chord too), Options
(Guide, Window, Dungeons and battlegrounds), `/polestar pause` (no argument
toggles, `on`, `off`) and `/polestar resume`; each always says what it did.
Pause is a state of its own beside "Hiding Polestar", not a layer on it: it
never writes `ui.shown`, `nav.arrow`, `hidden` or a `behavior.*` setting, so
resuming brings everything back by itself. Either can be turned on or off
while the other is on, and each leaves the other as it was; hiding takes
more, so a hidden Polestar shows nothing either way.

`PolestarCharDB.pause = { state, at, map }` (Core/Init.lua, read as the addon
loads, so a `/reload` keeps it): "armed" when paused outside (`at`:
`Polestar.Now()` then: `Compat.Now()`, or `time()` where the Compat in place
has none), "inside" in a dungeon, raid, battleground or arena (the
guide window's instance kinds; `map`: the instance's map id). The watcher
(Core/Pause.lua) looks one frame after `PLAYER_ENTERING_WORLD`,
`ZONE_CHANGED_NEW_AREA`, `PLAYER_UNGHOST` and `PLAYER_ALIVE`. An armed pause
that never went in resumes `pause.lasts` after it was armed (1, 2, 4 or 8
hours, two by default, or `never`: then only the player ends it, #4786),
wherever the player is: each arming, and an armed pause loaded at login or a
`/reload` (`Polestar.OnInit`, as the load fires no `POLESTAR_PAUSED`), sets
one `C_Timer.After` for the time it has left, which does nothing if that
arming has since resumed or gone inside, or the length has changed since (a
new length counts from the arming: past it, the pause resumes at once; else
a new timer is set). Every look checks the age first too, so a login after
longer away resumes before a dungeon is taken for it. "Inside" never expires.
In an instance it is "inside" there (another instance moves it on); outside
after being in, it resumes once the player is alive (a Spirit Healer's
resurrection too), and stays paused while dead or a ghost, so a wipe and the
run back do not end it (`PLAYER_ALIVE` also fires on releasing, so the ghost
state is read again each time). Walking out resumes at once. The Spirit
Healer's resurrection counts as leaving alive (deliberately), so after taking
it the player pauses again for the run back. Each change but
the way in says so in one line in chat; pausing by hand puts up a notice
(`Nav.alerts.ShowNotice`) saying how to resume; a line says the guide is back
only when it is (`GuideShown()`). Asking for the guide window resumes and
shows the window (inside, for the visit, as the instance rule's own opening):
`TOGGLE_FRAME` and `SHOW_FRAME` (the menu's Guide window, the key,
`/polestar`), and every other `ui.shown` set to true (a guide picked, a
toast's button, the gamepad's focus: the guide window's `APPLY["ui.shown"]`,
which only an explicit `Polestar.Set` reaches, so a `/reload` stays paused).
The Options toggle repaints on `POLESTAR_PAUSED`.

What it takes, and how:

- The arrow's guide target: Nav's `apply` drops the Engine's waypoint while
  `PauseHides("arrow")`, and every surface keyed off the target goes with it
  (the arrow, route lines, trail, target pin, arrival chime, the TomTom and
  game waypoints, the hand-off to Shortest Path Forever). A hold (`Nav.Hold`,
  the death helper's way back) and points the player picks (`Nav.SetTarget`,
  `/way`, a dungeon's entrance) still show; resuming puts the guide's
  waypoint back. The travel button (`Nav/Prompts.lua`) goes while the guide's
  waypoint is what the pause drops, and shows for a hold or a picked point. A
  click on a step goal's or a while-here line's map pin, which goes through
  the Engine otherwise (`Engine.AimGoal`, `Engine.AimWhileHere`), sets a
  picked point instead (`Nav/Layers.lua`).
- The guide window and what goes with it: `GuideShown()` is false (the action
  buttons, the party panel, the rare and transport alerts), and
  `GF.ApplyVisibility` hides the window, outside `GF.RulesHide()`, so the
  floating launcher stays as a way back.
- The window's nudges: the while-here toast and chime (`UI/WhileHere.lua`).
- With `pause.map` (off by default): the step's goal pins, their areas, the
  while-here pins (`Nav/Layers.lua`) and the upcoming-step pins
  (`Nav/Upcoming.lua`).
- With `pause.automation` (off by default): quest auto-accept, turn-in,
  closing skipped quest windows (`Core/Automation.lua`), the reward pick
  (`QoL/Rewards.lua`), and the flight master's map opening from the gossip
  and its flight taken as the map opens (`qol.flightAutoOpen`,
  `qol.flightAutoTake`: `QoL/Flight.lua`; `qol.skipGossip` leaves a lone
  taxi option too, `Flight.PauseHolds`; #2945).

Party chat progress lines go on as before. The report's Routes line says
"paused armed" or "paused inside" while paused.
`rust/crates/forge-addontest/tests/addontest/pause.rs` covers it.

### Gamepad interface

```lua
Polestar.GamepadUI() -> bool   -- Forever's Gamepad interface style is on (read once, as the addon loads)
Polestar.CloseOnEscape(name)   -- add a Polestar window to UISpecialFrames, except with the gamepad interface
Polestar.RunCommand(msg)       -- what /polestar runs; a slash command only with the keyboard and mouse, the command box's line with the gamepad interface
```

With Forever's Gamepad interface on (Options, Gamepad, Enable Gamepad UI;
`C_InputInterfaceStyle`, which decides: the CVar `InputDeviceInterfaceStyle`
can stay at Gamepad with the keyboard and mouse, so it is read only on a
client without the API), its navigation
(`Blizzard_GamepadSmartNavigation`, `FrameControlsManager`) opens, closes
and focuses the game's windows, popups, menus and chat box from Blizzard's
code, and in the same execution makes protected calls
(`SetPreferredGamepadInteractTarget`, `RunBinding`, `DescendStop`). Addon
code running in that flow gets them blocked, and the "AddOn blocked"
popup's own gamepad handling blocks the next one, thousands of times, until
the client freezes. An addon whose only code is an empty slash command
reproduces it (Blizzard forum threads 2367777 and 2370253). Other Forever
addons (EllesmereUI, Olympus, Questie) do the same as Polestar: with the
gamepad interface on, they keep to their own windows.

`GamepadUI()` reads the style once, as `Core/Init.lua` loads (the client
reloads the UI when it changes). With it on, Polestar:

- registers no slash command: `/polestar`, `/pole`, `/ps`, `/way` (Nav/Journey)
  and `/psrec` (Polestar_Recorder, which reads the style itself). The chat
  box calls a command's function, then closes itself in that function's
  taint. The minimap button (`maps.minimapButton`, on by default) and
  the key bindings open Polestar; the Recorder page calls
  `PolestarRecorder_Command`;
- has the command box (`UI/CommandBox.lua`, frame `PolestarCommandBox`,
  `UI.ShowCommandBox(text)`, event `SHOW_COMMAND_BOX`): "Run a command" in
  the minimap button's menu (only with the gamepad interface) and on the
  Gamepad page of the settings, an edit box of Polestar's own that runs
  what the player would type in chat, with or without the slash, through
  the same `Polestar.RunCommand`: `next`, `/ps options`, `/polestar way 52
  40`, `/way 52 40` (a `/polestar` command too) and, with the Recorder
  loaded, `/psrec on` (`PolestarRecorder_Command`). Nothing in it touches
  ChatFrame or ChatEdit, so no taint reaches the chat box. It takes the
  keyboard (the box is focused as it opens), Enter runs the line and
  closes the box (the window a command opens takes the gamepad), a word
  nothing answers to stays with the commands that begin with it listed,
  Escape or B closes it, and the D-pad moves between the box, Run and the
  ✕ (`Gamepad.Register`);
- adds no entry to the world map and minimap tracking menus
  (`Menu.ModifyMenu`, Nav/Nearby) or to the quest log and objective
  tracker menus (UI/QuestLinks);
- puts no window in `UISpecialFrames` (`CloseOnEscape`), which the
  gamepad's menus read and close;
- opens no world map (`Compat.OpenWorldMap`; a dungeon page has no "Show
  on map") or quest log (`Compat.OpenQuestLog`; no "Show in quest log"
  entry) and adds no canvas click handler to it (Nav/Journey);
- never closes the game's Settings panel for "Open Polestar settings"
  (UI/Options: the chat says to close it);
- hooks no button the gamepad's navigation moves over: no Polestar line on
  talent tooltips (Talents/Overlay), no route on the flight map
  (QoL/Flight; the node keeps its mark), no quest levels or "kept for"
  labels in the game's quest windows (Quests/QuestLevels, Quests/KeptFor,
  whose surfaces lay out windows the gamepad manages);
- leaves the game's request dialogs for the player (QoL/Social) and the
  error-message setting off (QoL/Toggles, which writes the game's
  `BLACK_LISTED_MESSAGE_TYPES`);
- sets no override binding on the gamepad's buttons: a Polestar window
  holding the gamepad reads them through its own frame only; binds no chord
  unasked and names every chord on LB or RB as the game's own; a profile's
  key that is a gamepad button is left unbound (Core/Profiles, and the
  Profiles page refuses one); and only
  reads the gamepad's focused window, never calls into its managers
  (UI/Gamepad, see [Gamepad](#gamepad-uigamepadlua-uigamepadguidelua));
- offers Tetris on flights (the only game with gamepad controls), saves
  Freedoom Arcade's and Sky Jewels's choice untouched, and has
  Polestar_Arcade register no slash command (see "Commands" above).

Frames under the game's frames are made through `CreateFrameUnder` and the
maps are only read (MapCanvas) with either style. The quest automation, the
vendor and the trainer stay on: they call the game's API, never its
windows, and the game opens and closes those from its own event handlers.
`rust/crates/forge-addontest/tests/addontest/gamepad-ui.rs` loads Polestar with each style, and lists every
line of addon code that reaches into the game's UI (slash commands,
`UISpecialFrames`, menus, panels, popups, the world map's tables, the error
frame's settings, override bindings, the gamepad's managers): a new one fails
there until it is guarded and listed.

### Localisation

`Polestar.L[key]`: a key is the English text, and a missing key returns
itself, so a client without a translation reads English. The translations
are `Interface.lua` in each language folder `Polestar_<locale>` (one per
language of forge-guide's `locales.rs`; load on demand), so a client compiles
only its own language's. `Core/Locale.lua` loads the client's folder
(`C_AddOns.LoadAddOn`, not `Data.Pack`: never refused in combat, and a failure
is not kept, so Names and Guide texts still try the folder later) right after
`Core/GuideTexts.lua`: the folder's `Names.lua` and `Texts.lua` fill
`Polestar.Names` and `GuideTexts` as it loads, and every file after it may
read `L` at load. The files before it, Init.lua included, read `L` only when
they print (the commands register in Core/Commands.lua). An English client
loads nothing; a missing or disabled folder leaves the interface in English.
If the early load fails and Names' or Guide texts' later one succeeds, `L`
fills then: what was read at load (key binding names, the options' labels)
stays English, the rest is translated. To try this load on an English
client, `tools/dev/!PolestarLocaleTest` makes Polestar's own files see
another `GetLocale()` (its .lua says how).

The Language setting (#3643) picks the language Polestar shows: Follow the
game (the default), English, or any shipped language. It is account-wide and
lives in a saved variable of its own, `PolestarLanguage` (nil: follow; else
`enUS` or the locale), on Polestar's TOC, which the game hands over only at
ADDON_LOADED. `Core/Locale.lua` reads it there (`Polestar.Language.Get`):
another language than the client's empties `L`, `Names.SetLanguage` and
`GuideTexts.SetLanguage` drop what the client's folder brought, and the
chosen folder loads (none for English), its `Interface.lua` checking
`Polestar.Names.Language()` rather than `GetLocale()`. A change takes effect
at the next /reload, which the setting says, and what is read while the files
load (key binding names, the options' labels) is read before the setting is,
so it stays in the client's language. With another language shown, Names gives the pack's names only:
the client's own (quest titles, learned NPC names, spells, areas) are in its
language. `Polestar.Language.Set(name)` (one of `Language.CHOICES`: `game`,
`enUS`, the shipped locales) and `/polestar language <name>` change it until
the setting has its row in Options. When Language follows the game and the
client's folder is still not loaded at login because it is not in the
AddOns folder at all, one English chat line says so ("the German language
files (Polestar_deDE) are missing…"); a folder turned off in the AddOns list
was turned off on purpose and gets none.
docs/TRANSLATING.md describes the files and `forge i18n`.

A word with more than one meaning gets a key per meaning:
`Polestar.LC(context, text)` is the translation of `"<context>: <text>"`, and
`text` while there is none: a dungeon boss that is a chest is
`LC("boss", "Chest")`.

A quest named in running text is set in the client's quote marks:
`Polestar.Quoted(name)` fills `LC("quote marks", "“%s”")` (deDE „…“,
frFR « … » with no-break spaces, esES and ruRU «…», koKR ‘…’, zhTW 「…」,
the others “…”), and leaves a name that holds double quotes, guillemets or
corner brackets of its own as it is. The Engine quotes the quest of an
accept, turn-in, complete or abandon goal in its `text` (so in the arrow's
label and the waypoint handed to TomTom) but not in its `subject`, the
"for <quest>" detail, the notices (`Requires <quest> first`, the `when`
lines, While here's "Hand in"), and the UI its banners, tooltips' prose and
warnings. A quest name standing alone (a card or row title, the quest
tooltip's Quest line) and NPC and item names stay bare; a quest link keeps
its brackets (#1368).

A game term the client names itself is shown in the client's words and has no
key: reputation standings (`Polestar.StandingName(n)`,
`FACTION_STANDING_LABELn` in the character's gender through `GetText`), item
qualities (`Polestar.QualityName(q)`, `ITEM_QUALITYn_DESC`), the factions
(`Polestar.FactionName(f)`, `FACTION_ALLIANCE`, `FACTION_HORDE`), gear slots
(`Gear.SlotName`, `HEADSLOT`…) and the Dungeon Journal (`ENCOUNTER_JOURNAL`).
The test client (`tests/lua/wow_stub.lua`) holds their English values.
Class and race names come from the client too, keeping their keys only as the
fallback: `UI.ClassName` reads `LOCALIZED_CLASS_NAMES_MALE`, `UI.RaceName`
reads `C_CreatureInfo.GetRaceInfo` by the Era races' ChrRaces IDs. Skyborne
reads its key: the client names it only per side ("High Order Skyborne",
"Windshaper Skyborne").

Every player-facing string is written as a literal `L["..."]` or `LC(...)`
where it appears, so `forge i18n keys` and a translator find every key: a table of
labels holds `L["Home"]`, not `"Home"` translated later through
`L[VIEW_LABEL[v]]`. `L[variable]` is left only for text that comes from data
(a guide's category, race and class names, profession and spec names, the
talent plans' spec names, the release stage), each listed in `DATA_KEYS`
(`rust/crates/forge-i18n/src/keys.rs`, which also reads Gear/Weights.lua's spec labels,
Talents/Builds.lua's `specs` and the Dungeons attunement notes of
`data/codex/attunements.json`). Generated files carry their prose as
literal keys too: `forge data talents build` writes the plan summary and per-level notes
as `L["..."]` in `Talents/Builds.lua`. Data that names a game thing carries
its id instead, and the display asks `Polestar.Names` (quests, NPCs, objects,
items, spells, factions, instances, areas, flight points, encounters). The
optional Recorder has its own `ns.L` and `Locales/<locale>.lua` (listed in
its TOC); `forge i18n check` and `sync` cover it too.

`Polestar.AI_LOCALES` names the languages whose translation is AI-made
(`status: "ai"` in locales.rs; the forge-i18n tests keep the two equal). On
such a client with its file loaded, `Polestar.AITranslation()` is true and
Options > About says so, with the Discord invite.

### Names

`Polestar.Names` (`Core/Names.lua`) names quests, NPCs, objects, items,
spells, factions, areas, instances, flight points and dungeon encounters in
the client's language. The guides and data packs keep their English; where a
name is shown or matched, the caller asks Names first and keeps its English
when the answer is nil:

```
Names.Quest(id) / Names.Npc(id) / Names.Object(id) / Names.Item(id) -> name | nil
Names.Spell(id) / Names.Faction(id) / Names.Area(areaID) / Names.Instance(mapID)
  / Names.Taxi(id) / Names.Encounter(id) -> name | nil
Names.Get(kind, id) -> name | nil      -- the above by kind: quest npc object item
                                       -- spell faction area map taxi encounter,
                                       -- else the kind's pack table
Names.Cached(kind, id) -> name | nil   -- never asks the server; items from the pack only
Names.Learn(unit) -> name | nil        -- keeps the name the client shows for unit
Names.Localised() -> bool              -- false on enUS and enGB
Names.Ready() -> bool                  -- the pack is in, or will not load this session
Names.PackName() -> "Polestar_<locale>" | nil   -- the language folder
Names.AddChunk(locale, kind, lo, hi, text)   -- the pack's files only; any kind
```

- **Order.** The client's own name first, where the client has an API by id:
  a quest's title (`Compat.GetQuestTitle`, `C_QuestLog.GetTitleForQuestID`),
  an item's name (`Compat.GetItemName`, `C_Item.GetItemNameByID`), a spell's
  (`C_Spell.GetSpellName`, `GetSpellInfo`), a faction's (`C_Reputation`,
  `GetFactionInfoByID`; a faction the character has not met falls to the
  pack) and an area's (`Compat.GetAreaName`). An instance is the pack's
  first (`map`, Map.csv), then `GetRealZoneText(mapID)` when that names
  somewhere other than the current zone (an older client ignores the
  argument). Flight points (`taxi`) and encounters are the pack's only.
  Then the names pack of the client's
  language, `Names.lua` in the language folder `Polestar_<GetLocale()>`,
  in since `Core/Locale.lua` loaded the folder; when that failed, loaded
  through `Data.Pack` on the first ask (refused in combat, it loads when
  combat ends, fires `NAMES_LOADED` and redraws the guide window once; a
  missing folder is final for the session and harmless). Then nil. On an English client every answer is nil and nothing
  loads.
- **Learned in play.** The client has no API for NPC or object names by id,
  but it names the units it shows: on `PLAYER_TARGET_CHANGED`,
  `UPDATE_MOUSEOVER_UNIT`, `NAME_PLATE_UNIT_ADDED` and the NPC windows
  (`GOSSIP_SHOW`, `QUEST_GREETING`, `QUEST_DETAIL`, `QUEST_PROGRESS`,
  `QUEST_COMPLETE`, `MERCHANT_SHOW`, `TRAINER_SHOW`: the `npc` unit, a
  quest-giving object's GUID too) `Names.Learn` keeps the unit's name by its
  GUID's id in `PolestarDB.names[<locale>].npc` / `.object` (account-wide,
  per client language, read through `ns.DB()` each time; player-controlled
  units are skipped; a name equal to the pack's is not kept; at most 2,000
  ids, `order` oldest first, the oldest tenth dropped past the cap).
  `Names.Npc` and `Names.Object` answer a learned name before the pack's. A
  new or changed one fires `NAME_LEARNED(kind, id)`, and redraws the guide
  window once when the current or next step names that id. The Codex's
  decoded records, the open dungeon page and ItemDB's parsed quests and
  sources drop their copies on `NAME_LEARNED` and on `NAMES_LOADED`.
- **Asking the server.** A quest or item the client has not cached is asked
  for once a session (`Compat.RequestQuest`, `Compat.RequestItem`); the
  pack's name, or the English, shows meanwhile. When asked names arrive
  (`QUEST_DATA_LOAD_RESULT`, `ITEM_DATA_LOAD_RESULT`), one `STEP_UPDATED`
  per burst refills the guide window's rows.
- **Consumers.** The guide window's labels (`Engine` `describe`, the quest
  title order: on a non-English client the client's title before the guide's
  English one; skill goals' professions through `L`, learn and craft goals'
  spells and rep goals' factions by id; the class trainer of
  `Engine.NearestClassTrainer`), the target button's `/targetexact`
  (`QoL/Buttons.lua`), the
  quest database's names (`QuestDB.GetQuestTitle`, `EntityName`, `GetNpc`,
  `GetItem`, `GetItemDroppers`, `GetObjectiveMobs`: tooltips and the target
  button's droppers), objective matching (`Quests/Tracker.lua`: a client line
  is matched on the translated name before falling back to order, and object
  tooltips find their objectives by the translated name), the Codex's
  records (`Codex.Item/Npc/Object/Quest`, an instance's bosses and
  `Codex.Name` for those kinds: so Lookup, its sources, the item-tooltip
  spotter and Rares read them translated), a dungeon page as it is decoded
  (`Dungeons/Dungeons.lua`: quest titles, start and finish points, reward and
  starting items, keys, bosses by encounter, NPC or object, attunement
  names), the gear advice's leveling data (`ItemDB.ItemName`, `Quest`,
  `Sources`), and `Search`: on a
  non-English client each Codex kind's index gets, once, a line per id whose
  translated name (or, for zones, the client's map name) differs, a match
  counts an id once and is listed under its translated name. The collect
  goals' compiled sources carry their ids (`fromId`, `fromAlsoId`, of kind
  `fromKind`), so the goal line names them in the client's language;
  `from` and `fromAlso` are the English for older packs and English clients.
- **The packs.** One load-on-demand language folder per language,
  `addon/Polestar_<locale>/`, shared with our guides' texts (Guide texts)
  and the interface strings (`Interface.lua`, Localisation):
  `Names.lua` handing `Names.AddChunk`
  each kind's names as LuaChunks text, `"<id>\t<name>"` lines of up to 500
  names a chunk, cut out when a name is asked (about 1 MB resident instead
  of 3 to 4), `LICENSE-DATA.txt`, Ding's `CREDITS.md`, `Subzones.lua`
  (below), and the folder's TOC, which `forge data names`, `forge data
  subzones` and `forge guide compile` write alike (each leaves the others'
  files alone; `forge data names` and `forge guide compile` remove the folder
  only once none of its `Interface.lua`, `Names.lua`, `Subzones.lua` and
  `Texts.lua` is left in it, and `forge data names` the old
  `Polestar_Names_<locale>`), committed and shipped. Kinds: `quest`, `npc`, `object`, `item`, and `map`
  (instance maps), `encounter` (DungeonEncounter ids), `faction`, `taxi`
  (TaxiNodes ids) and `objective` (the objective text of the dungeon quests
  whose objective is an event). `forge data names` builds
  them, per id the first source with a name winning: the client's own
  tables in that language (wago.tools with `&locale=`: Forever's ItemSparse,
  Map, DungeonEncounter, Faction and TaxiNodes, then the Era client's
  ItemSparse for the items Forever's lacks; the newest build holding every
  one in English and each language, and none stops the build), the names the
  client showed players (`data/i18n/names-observed/<locale>.json`: the server's
  own names, from the client's cache and from names learned in play, reviewed in
  the repository), Forever's quest data in that language (read from `data/sources/web/names`;
  without that cache this source is empty; a bracketed name is no translation), DingDB (cloned into
  `data/sources/ding`, pinned to a commit and its files' sha256s: `ding_pin` in
  `rust/crates/forge-data/src/names_sources.rs`), then pfQuest's `db/<locale>` (no esMX). A name
  equal to the English one, from any source, is never stored: a translation
  from a later source wins, else the English shows as it would; a name
  marking unused content (`[PH]`, `[UNUSED]`, `(DNT)`, `<NYI>`, `(test)`
  and their translations) is none, and so is a Korean, Chinese or Russian
  name with Latin letters and none of the language's own script (another
  language's, as the web data once gave a koKR NPC its Portuguese name).
  Areas need no pack: the client names them by id (`Compat.GetAreaName`). Only the ids the compiled guides, the
  quest database, the Codex's data and the travel data name are kept.
  The walking maps' areas are WMOAreaTable rows, which no client API names,
  and the client tells only the subzone's name in its language
  (`GetSubZoneText`): `Subzones.lua` (`forge data subzones`) hands
  `Names.AddChunk` the kind `subzone`, each row the walking maps carry
  (Polestar_Nav's `areaNames`) named as that language's client names the
  subzone there (the row's own name, else its AreaTable row's: the rule the
  grid names them by in English), from the Forever client's WMOAreaTable and
  AreaTable in English and that language (wago.tools) at the client build the
  data is built from (`subzones::BUILD`, held to data/forever's meta.json:
  data naming another build stops it), the rows named as in English left out;
  Nav/Walk.lua's floor by subzone reads it (`Names.Get`), else the row's
  English name (#2244). Rebuild it after `forge nav pack`.
  `--no-questie` leaves DingDB out. `Data.CheckInstall` checks the client's
  language folder like the other optional data packs: never missing, named
  when its version differs. It also lists the languages whose old folders,
  `Polestar_Guides_<locale>` or `Polestar_Names_<locale>` (before 0.3.0),
  are still installed: Polestar never loads them, and at login one line asks
  the player to delete them.

### Guide texts

`Polestar.GuideTexts` (`Core/GuideTexts.lua`) shows a guide's own words in
the client's language. A compiled guide's texts (its `title`, `why`, `pitch`,
`pros`, `cons` and reward `text`; each step's `title` and `note`; each goal's
`note` and `text`) carry the game's names as tokens, `{kind:id}`, and the
guide's `names` hold each token's English (tools/lib/dsl/tokens.js;
docs/PACK_FORMAT.md, "Format 3"). `RegisterGuide` hands each guide to
`GuideTexts.Prepare` before escaping it, which rewrites every text in place
as the pack's translation into the client's language (else the English)
with each token filled: `Names.Cached` for quests, NPCs, objects and items
(never asking the server), `Names.Get` for spells, factions and areas, the
client's map name for a zone, `L` for a profession; else the token's
English. A guide's `folder` and the pack's title and notes are the pack's own
texts; a folder named after a class reads as `LOCALIZED_CLASS_NAMES_MALE`'s.

```
GuideTexts.Prepare(def, live) / GuideTexts.Refresh(def) -> changed
GuideTexts.Load(addon) -> "loaded" | "combat" | nil
GuideTexts.TextsAddon(addon) -> "<addon>_<locale>" | nil   -- nil on English; our pack's "Polestar_<locale>"
GuideTexts.PackText(packId, text) -> translation | text
Polestar.RegisterGuideTexts(locale, packId, { pack = {...}, guides = { [id] = {...} } })
```

- **Loading.** The translations of a pack are its texts addon for the
  client's language, `<pack addon>_<locale>` (load on demand, generated by
  `compile` from the pack's `locales/<locale>/` files; our own pack's,
  `Polestar_Guides`, are `Texts.lua` in the language folder `Polestar_<locale>`
  beside the game's names, so one load brings both, and `Core/Locale.lua`
  has loaded it before our pack registers): only that one loads,
  only on that client, through `Data.Pack`, at the pack's own
  `ADDON_LOADED`. While the pack's files load, its guides show their English
  names (asking Names then would load the names pack in the middle of
  another addon's files); at its `ADDON_LOADED` `Core/Guides.lua` loads the
  texts addon and refreshes the pack's guides, their headers and the pack's
  title and notes, with the names. A texts addon refused in combat loads on
  `PLAYER_REGEN_ENABLED`; a names pack landing late (`NAMES_LOADED`)
  refreshes every guide; a refresh after login fires `GUIDES_REGISTERED`, so
  the guide window, the menus and search read the new texts.
- **English clients** fill the tokens once at registration and keep nothing
  else; no texts addon loads. A text in the guide's `written` (one spelling
  a name otherwise than its token's English, "Dendrite" for Dendrite
  Starblaze) reads as the author's words there.
- `Data.CheckInstall` checks the client's language folder once, for our
  pack's texts and the names alike: never missing, named when its version differs.

### Polestar.API — calls other addons build on

`Core/API.lua` holds `Polestar.API.version` (1) and `API.ReplaceSteps`.
[docs/API.md](API.md) lists every call another addon may rely on, with its
arguments, returns and messages, and the version rule; most of them live in
their modules (`Lookup.RegisterPlanner`, `Lookup.BuildGuide`,
`RegisterGuide`, `Engine.SetGuide`, Compat's quest state, `On`/`Off`).
forge-addontest's `api.rs` pins that page (it loads Core and Lookup only, so
none of the calls may need the guide window): a change that breaks one of
them raises the version and says so on that page and in the changelog.

### Compat — the client's game data goes through here

UI, Nav and Engine read the client's quests, map, units and items through
`Polestar.Compat`, with these exceptions that call the client themselves:
Nav's Blizzard user waypoint (`C_Map`, `C_SuperTrack`, and Waypoint UI's
`WaypointUIAPI.Navigation` when that addon is loaded; `Nav/Bridges.lua`),
the minimap's radius, shape, rotation and indoors state (`Nav/Pins.lua`;
`Maps/RouteLines.lua` reads them through `Pins.MinimapView()`), the gamepad's
map cursor and A (`SoftCursor`, `IsKeyDown`; `Nav/Pins.lua`), the map frames
Polestar draws on (only read; `Nav/MapCanvas.lua`),
the run speed, taxi nodes, hearthstone cooldown and ghost state (`GetUnitSpeed`,
`C_TaxiMap`, item cooldown, `UnitIsGhost`; `Nav/Travel.lua`), the player's
height for the walking engine (`Compat.GetPlayerUnitPosition`, `Nav/Walk.lua`), the zone art's map art
layers and exploration (`UI/ZoneArt.lua`), the class name in the options
(`UnitClass`, `UI/Options.lua`), quest level colours
(`GetQuestDifficultyColor`, `UI/Dungeons.lua`), item names, icons and
quality colours (`C_Item`; `UI/Dungeons.lua`, `UI/GearPick.lua`,
`UI/Lookup.lua`, `Rares/View.lua`), the game's item and spell tooltips
and modified clicks on Polestar's item and spell buttons
(`GameTooltip:SetHyperlink`, `SetSpellByID`, `HandleModifiedItemClick`,
`ChatFrameUtil.InsertLink`; `W.ItemTip`, `W.SpellTip`, `W.ItemClick`,
`W.SpellClick` in `Theme/Widgets.lua`), the
travel button's secure action button
(`SecureActionButtonTemplate`, `CooldownFrameTemplate`), its item and spell
icons, names and cooldowns (`C_Item.GetItemIconByID`, `GetItemIcon`,
`C_Spell.GetSpellName`, `GetSpellInfo`, `C_Spell.GetSpellTexture`,
`GetSpellTexture`, `C_Container.GetItemCooldown`, `GetItemCooldown`)
(`Nav/Prompts.lua`), the
transport alerts' game sound and taskbar flash (`PlaySoundFile` on the Master
channel, `FlashClientIcon`; `Nav/Alerts.lua`), and the flight map's node
slots and hop lines (`GetTaxiMapID`, `C_TaxiMap.GetAllTaxiNodes`,
`TaxiNodeGetType`, `GetNumRoutes`, `TaxiGetNodeSlot`, `DrawLine` on
`TaxiRouteMap`; the step key's flight: `TaxiNodeCost`, `TakeTaxiNode`;
`QoL/Flight.lua`), and the transit sync's addon messages and
who hears them (`C_ChatInfo.RegisterAddonMessagePrefix`,
`C_ChatInfo.SendAddonMessage`, `CHAT_MSG_ADDON`, `IsInGuild`, `IsInGroup`,
`IsInRaid`, `IsInInstance`, `GetNormalizedRealmName`, `UnitName`, `Ambiguate`; `Nav/Transit.lua`), the hand-off to Shortest Path Forever
(`ShortestPathForever.API`, `UnitIsDeadOrGhost`; `Nav/Handoff.lua`), map clicks, `/way`
and the TomTom stand-in (`Nav/Journey.lua`: `IsShiftKeyDown`, `IsAltKeyDown`,
`IsControlKeyDown`, `GetMouseFoci` or `GetMouseFocus`, the open chat box
through `ChatFrameUtil.GetActiveWindow` or `ChatEdit_GetActiveWindow`,
`WorldMapFrame:AddCanvasClickHandler` (kept in Blizzard_MapCanvasSecureUtil's
registry, which calls addon handlers through `securecallfunction`),
`GetNormalizedCursorPosition`, `ScrollContainer:IsMouseOver`, the
`GLOBAL_MOUSE_DOWN` event, `Minimap:HookScript("OnMouseUp")`,
`C_Map.GetMapInfo`, `C_Map.GetMapInfoAtPosition`, `C_Map.GetBestMapForUnit`,
`C_Map.GetMapChildrenInfo`, `hooksecurefunc` on TomTom's own table, the
`TomTom` global and `SlashCmdList`), the cursor on the minimap
(`GetCursorPosition`; `Pins.MinimapCursor()`, `Nav/Pins.lua`), the nearby
services' tracking menus (`Menu.ModifyMenu`, `Nav/Nearby.lua`), the quest
log and objective tracker menus (`Menu.ModifyMenu`, `GetMouseFoci`;
`UI/QuestLinks.lua`) and the
gamepad and key binding API (`C_GamePad`, `C_InputInterfaceStyle`,
`C_KeyBindings`, `SetBinding`, `GetBindingKey`, `SetOverrideBindingClick`,
`IsKeyDown`; `UI/Gamepad.lua`). Frame and system calls (`GetTime`, `GetServerTime`, `C_Timer`,
`InCombatLockdown`, the cursor, CVars, addon loading, the build and locale)
are not routed either. `Polestar_Nav` is a separate addon whose router
(started from Shortest Path Forever's) has no Compat, so it calls the client directly:
`C_EncodingUtil.DecodeBase64` and `C_EncodingUtil.DecompressString` with
`Enum.CompressionMethod.Zlib` (decoding a map cluster, `Routing/PathGrid.lua`),
`debugprofilestop` (the frame budget), `C_Timer.After`, `InCombatLockdown`
with a `CreateFrame` frame waiting for `PLAYER_REGEN_ENABLED`, and
`geterrorhandler` (`Routing/PathJobs.lua`). The world map is opened only
through `Compat.OpenWorldMap(uiMapID)` (`C_Map.OpenWorldMap`, the global
`OpenWorldMap` only on a client without it, never in combat;
`Compat.CanOpenWorldMap()` says whether it can): the global opener called
from addon code taints the map frame (NAV_QA C3), and
`rust/crates/forge-addontest/tests/addontest/compat.rs` rejects any other code that opens or moves the world
map. The quest log, the world map's side panel, opens only through
`Compat.OpenQuestLog(questID)`: the quest selected (`C_QuestLog.SetSelectedQuest`)
and the map opened through `C_Map.OpenWorldMap` at the quest's zone
(`GetQuestUiMapID`), under the same rules (`Compat.CanOpenQuestLog()`; no
fallback without `C_Map.OpenWorldMap`). The client's Lua openers
(`QuestMapFrame_OpenToQuestDetails`, `OpenQuestLog`) are never called, not even
in Compat: from addon code they write the quest's page into the map's tables
in Polestar's name, and the map's quest pins are blocked in combat while it
stays open (#2924). The same test rejects them everywhere. Routing the rest keeps Forever specifics in few places and lets other modules' tests
replace Compat with a fake.

Coordinates: map percent `x, y` in **0–100**. World coordinates follow
`C_Map.GetWorldPosFromMapPos`: `wx` is the north–south axis (larger is north),
`wy` is the east–west axis (larger is west), in yards.

```lua
Compat.IsSecret(v)              -> bool   (a secret value: comparing, indexing or parsing it throws)
Compat.Readable(v)              -> v | nil (a secret value reads as unknown)
Compat.Now()                    -> seconds since the epoch, server clock
Compat.GetPlayerInfo()          -> { name, realm, guid, level, xp, xpMax, race, class, faction }
                                   -- race = raceFile ("Human","Scourge",...), class = classFile ("WARRIOR"), faction = "Alliance"|"Horde"|"Neutral"
                                   -- realm = Compat.RealmName()
Compat.RealmName()              -> string | nil  (GetRealmName; nil for "", a secret or none: "Unknown realm" below)
Compat.NormalizedRealmName()    -> string | nil  (GetNormalizedRealmName, the same way)
Compat.GetPlayerFaction()       -> "Alliance" | "Horde" | nil  (UnitFactionGroup; nil when neutral, unread or secret;
                                   -- the walking router's profile, Nav/Walk.lua)
Compat.GetPlayerMapPosition()   -> uiMapID, x, y | nil      (nil in instances / unknown)
Compat.GetPlayerWorldPosition() -> continentID, wx, wy | nil  (via MapToWorld of the above)
Compat.GetPlayerUnitPosition()  -> wx, wy, z | nil, instanceID | nil  (UnitPosition; the one place its height is read; nil while secret;
                                   -- z nil also when the client reports exactly 0, as Forever's does)
Compat.PlayerSpot()             -> wx, wy, instanceID | nil  (UnitPosition without the height: has the player moved? No map position read)
Compat.MapToWorld(uiMapID, x, y, frame) -> continentID, wx, wy | nil
                                   -- frame "e": use registered Era frame for uiMapID (see Map frames); nil: live client
Compat.WorldToMap(continentID, wx, wy, uiMapID) -> x, y | nil
Compat.GetMapName(uiMapID)      -> string | nil
Compat.MapName(uiMapID)         -> string | nil   (the client's name, else the Codex zone's)
Compat.GetAreaName(areaID)      -> string | nil   (C_Map.GetAreaInfo: the area's name in the client's language)
Compat.GetContinentMap(uiMapID) -> continent uiMapID | nil
Compat.IsWideMap(uiMapID)       -> bool   (a continent or wider: UIMapType below Zone; false for a zone, narrower, or unknown)
Compat.GetUnitMapPosition(unit) -> uiMapID, x, y | nil      (a party unit's place, 0-100; nil in instances / unknown)
Compat.GetUnitZone(unit)        -> zone uiMapID | nil        (its best map climbed to Enum.UIMapType.Zone)
Compat.GetPlayerFacing()        -> radians | nil   (0 = north, counter-clockwise positive)
Compat.GetZoneText()            -> zone, subzone
Compat.IsQuestCompleted(questID)       -> bool   (flagged completed / turned in)
Compat.IsOnQuest(questID)              -> bool
Compat.IsQuestReadyForTurnIn(questID)  -> bool
Compat.GetQuestObjectives(questID)     -> { { text, type, finished, numFulfilled, numRequired }, ... } | nil
Compat.GetQuestTitle(questID)          -> string | nil (client cache; may be nil)
Compat.GetOfferedQuests(source)        -> { questID, ... } | nil   (source "gossip" | "greeting" | "detail")
Compat.GossipHasChat()                 -> bool   (the open gossip has an option that is no goods, training, bind or flight one)
Compat.IsQuestTrivial(qlvl, level)     -> bool   (grey for that level)
Compat.GetItemCount(itemID, includeBank) -> number   (includeBank: the bank's too)
Compat.GetItemQuality(itemID)          -> 0..7 | nil (nil while not cached)
Compat.ItemTipColor(itemID)            -> r, g, b | nil (its tooltip's title colour; nil until loaded)
Compat.ItemQualityHex(quality)         -> "ffrrggbb" | nil
Compat.ItemIcon(itemID)                -> icon | nil (C_Item.GetItemIconByID; no cache needed)
Compat.SpellIcon(spellID)              -> icon | nil
Compat.ItemLink(itemID)                -> link | nil (nil while not cached)
Compat.RequestItem(itemID)             -> bool   (cached; else requested: GET_ITEM_INFO_RECEIVED follows)
Compat.SpellLink(spellID)              -> link | nil
Compat.RequestSpell(spellID)           -> bool   (cached; else requested: SPELL_DATA_LOAD_RESULT follows)
Compat.CreatureCached(npcID)           -> bool | nil (in the creature cache; else asked of the server via its unit link's tooltip, no event; nil: cannot tell)
Compat.GetBindLocation()               -> string | nil
Compat.IsOnTaxi()                      -> bool
Compat.GetCurrentTaxiNode()            -> name of the open taxi map's node | nil
Compat.GetNpcID(unit)                  -> number | nil   (from UnitGUID)
Compat.InCombat()                      -> bool
Compat.IsInInstance()                  -> bool, instanceType ("party" | "raid" | "pvp" | ... inside)
Compat.IsIndoors()                     -> bool | nil (the client's indoor state; nil without IsIndoors or when secret)
Compat.IsSwimming()                    -> bool | nil (the client's swimming state; nil without IsSwimming or when secret)
Compat.IsShiftKeyDown()                -> bool
Compat.AddOnPresent(name)              -> bool   (installed and enabled: loaded, or loadable after Polestar)
Compat.Supports(feature)               -> bool   ("skill" | "spell" | "faction" | "explore" | "achievement")
Compat.GetSkillRank(skillLineOrName)   -> rank, maxRank | nil  (profession/secondary skill)
Compat.IsSpellKnown(spellID)           -> bool
Compat.GetSpellCooldown(spellID)       -> start, duration (GetTime seconds; 0, 0 when ready or secret)
Compat.GetFactionStanding(factionID)   -> standingID (1 Hated .. 8 Exalted), value, barMin, barMax, name | nil
Compat.IsAreaExploredAt(uiMapID, x, y) -> bool | nil   (C_MapExplorationInfo)
Compat.GetAchievement(id)              -> { completed, name, criteria = { { text, completed, cur, max }, ... } } | nil
```

#### Unknown realm

Forever's client stopped telling addons the realm in 1.60.1 (a hotfix in
November 2026): GetRealmName and GetNormalizedRealmName read `""`,
GetRealmID `0`. `Compat.RealmName()` and `Compat.NormalizedRealmName()` read
those as nil, and nothing else in the addon calls them. Every key filed by
realm falls back, and takes over its old entry once, at login (or the first
read), while the realm is unknown:

| Data | Key with the realm | Key without | Taken over |
|---|---|---|---|
| Characters page (`PolestarDB.alts.chars`) | `"Name-Realm"` | `"Name"` | the character's one `"Name-<realm>"` entry, its saved `realm` kept; with several (one name on more than one realm) none, and the page says so under the list (`Alts.Unclaimed`) |
| Instance entries (`PolestarDB.instances.entries[].char`) | `"Name-Realm"` | `"Name"` | entries naming one realm for this name; several: kept |
| Prices (`PolestarDB.materials.prices`) | `"Realm-Faction"` | `"Faction"` | the faction's one realm; several: kept until they age out (14 days) |
| Boat and zeppelin timings (`PolestarDB.transit`) | `realm` | `"?"` | the one realm's sightings, the newer per route; several: kept until they age out (6 hours) |
| Rares met (`PolestarDB.rares.history`) | `realm` | `"?"` | the one realm's history (a rare in both keeps the newer entry, both counts); several: kept, and the Characters page says so (`Rares.UnclaimedRealms`) |

Keys written while the client already read `""` and before this was handled
(`"Name-"`, `"-Faction"`) always move to the key without the realm: they are
this character's. Matching realms: Materials counts an alt's materials when its
saved realm matches the character's, the client's realm or else the one
saved on the character's own entry, and when either is unknown; a transit
sighting from a sender named with a realm counts only when that is this
realm's name, so never while it is unknown. The Characters page's subtitle
names the realm only while the client gives it ("3 characters", "1
character"). Two characters with one full name on different realms share
the realm-less key; Forever's names carry a surname, so this is rare.

#### Creature and object GUIDs

`Creature-0-<realm>-<instanceMap>-<server>-<id>-<spawn>` (also `Vehicle`,
`Pet`, `GameObject`). Forever obfuscates the server and spawn parts, and
(announced for a later hotfix) the realm part too, so every reader takes the
kind and the id by their place (`strsplit` or `[^-]*` per part) and never
reads or keeps the other parts across sessions. A GUID used as a key (a
rare's sighting debounce and held card, the Recorder's units seen) lives in
memory for the session only; the Recorder's `spawn`/`unitx` records carry the
spawn part as a tag within one recording, and nothing reads it across
recordings. The one reader of another part is Instances'
copy check (the fifth part): it trusts the part only once two creatures of one
visit agree on it, compares it only with a value read in this session, and
stops for the session when two creatures of one visit disagree
(`Maps/Instances.lua`'s header).

#### Map frames

Guide coordinates from Era-sourced data are in the **Era map frame**. Four
Forever maps changed frame versus Era (QuestieDB evidence: Mulgore, Eastern
Plaguelands, Redridge Mountains, Stormwind City), and more may. Packs embed
the Era world bounds for every map they reference:

```lua
Polestar.RegisterMapFrames({ era = { [uiMapID] = { c = continentMapID, left = wy0, right = wy1, top = wx0, bottom = wx1 }, ... } }, packId)
```

`packId` nil is Polestar itself (its data addons, class trainers). Frames from
Polestar and our pack (`guides`) win for a map both cover, whatever the load
order; another pack only adds maps they lack (lint warns where its frame
differs).

For frame `"e"`: `wx = top + (bottom - top) * y/100`, `wy = left + (right - left) * x/100`.
`Compat.MapToWorld(map, x, y, "e")` uses that; everything downstream (distance,
arrow, pins) works in world coordinates and converts back to live map percent
with `Compat.WorldToMap`. Coordinates without `f` are live-frame (recorded in
Forever) and use `C_Map.GetWorldPosFromMapPos` directly.

### Core services: Data, Hooks, Search

Shared by every module (summarised in `docs/SUITE.md`, "Runtime services");
each file's header lists its full API.

```lua
Polestar.Data.Pack(name) -> loaded, reason|nil   -- C_AddOns.LoadAddOn once per session; never in combat ("combat", retried later)
Polestar.Data.Info(name) -> { loaded, reason, memoryKB }
Polestar.Data.CheckInstall() -> missing, stale, retired   -- stale: "name version" of every Polestar_* folder (loaded or not, Polestar_Recorder aside) whose known version differs from Polestar's
Polestar.Data.InstallLine() -> string|nil   -- a mixed install in one English line for the report ("mixed: Polestar 0.3.5, Polestar_Guides 0.3.4")

Polestar.Hooks.ItemLines(owner, fn(tooltip, link, itemID))       -- GameTooltip, ItemRefTooltip
Polestar.Hooks.UnitLines(owner, fn(tooltip, unit))               -- GameTooltip
Polestar.Hooks.ObjectLines(owner, fn(tooltip, objectID, name))   -- GameTooltip; either may be nil
Polestar.Hooks.QuestRows(owner, fn(tooltip, kind, id, name, row, rowType, data) -> true)  -- the client's own quest rows on a unit or object tooltip, each before it is drawn; true leaves it out
Polestar.Hooks.ItemClick(owner, fn(link, itemID))                -- modified clicks on chat links, bag and loot items
Polestar.Hooks.AddLine(tooltip, left, right?, r, g, b, rr, rg, rb)

Polestar.BagSlots.Painter(owner, fn(button, view, itemID, link))  -- view "client" or "ellesmere"; one painter per owner, in registration order through SafeCall
Polestar.BagSlots.Widget(owner, id, label, show, make, corner)  -- show(details) -> bool, make(button) -> region; Baganator and BagSmith, registered once each
Polestar.BagSlots.Redraw(owner)  -- that owner's shown client slots and active corner widgets; EllesmereUI's shown slots with every painter

Polestar.Search.Query(text, opts) -> results, counts, more   -- opts = { kinds, limit = 60, perKind, offset, subtitles = false }
   -- result = { kind, id, title, subtitle, quality, score, status, curated }; exact > prefix > word prefix > substring
Polestar.Search.Subtitle(result) ; Search.KINDS ; Search.Status() -> codexLoaded, reason
```

`Hooks` owns the client hooks: `TooltipDataProcessor.AddTooltipPostCall`
(Item, Unit, Object) and a `hooksecurefunc` post-hook of
`HandleModifiedItemClick`, which bag buttons, loot buttons and chat links
(`SetItemRef`) all reach. One entry per owner, callbacks in registration order,
each in its own `pcall`; forbidden tooltips and secret values are skipped.
`Search` matches guides (titles, `keywords`, folded once per guide list) and
the Codex kinds through the pack's prebuilt index (`Codex.Index(kind)`: one
string of folded names per kind), so a keystroke is a few plain `string.find`
calls and never decodes a record. Each kind reads at most 200 candidates per
query, best tiers first (`more[kind]` says there were more); a one-letter
query matches name prefixes only. Only the results returned are named, and
subtitles are filled per shown row (`Search.Subtitle`). Generated `lookup/`
guides are not listed.

Measured with the real pack (lua5.1, `rust/crates/forge-addontest/tests/addontest/lookup-codex.rs` setup):
the pack loads in about 20 ms (4.4 MB; it never loads at login), the first
query costs 7 ms (guide headers), a keystroke 1.5–4 ms (1 to 8 letters), a
detail page (`Lookup.Sources`) 0.1 ms for a mount up to 10 ms for an item
with 40 drop sources.

### Guide data (compiled Lua) — the toolchain/Engine contract

Generated by `forge guide compile` from `.guide` sources
(`docs/GUIDE_FORMAT.md`) into the pack's addon folder: the generated TOC,
`Pack.lua`, `MapFrames.lua`, `Guides.lua` (one `RegisterGuide` per guide, each
built in its own function) and `LICENSE-DATA.txt`, plus `LICENSE.txt` (the
pack's `LICENSE`) when the pack folder has one. Ours is
`addon/Polestar_Guides/`; a community pack's is `<pack>/dist/<folder>/`. Our
faction parts (`Polestar_Guides_Alliance`, `Polestar_Guides_Horde`) carry the
same `LICENSE-DATA.txt`, and `forge release pack` refuses a guide part
without one, as it refuses a data addon without its notice. The
full contract for pack authors' tools is `docs/PACK_FORMAT.md`.

```lua
local ADDON = ...
Polestar.RegisterPack({ addon = ADDON, id = "guides", format = 2, title = "Polestar Guides",
  author = "Polestar", version = "0.2.0", license = "GPL-3.0-only" })   -- optional: website, source, notes

Polestar.RegisterGuide({
  id = "forever/alliance/human/01-elwynn-forest",
  pack = "guides",
  title = "Elwynn Forest",
  faction = "Alliance",            -- "Alliance" | "Horde" | nil (either)
  races = { "Human" },             -- raceFile list or nil (any)
  classes = nil,                   -- classFile list or nil (any)
  minLevel = 1, maxLevel = 13,
  category = "Leveling",
  zone = 1429, zoneName = "Elwynn Forest",
  next = "forever/alliance/02-westfall",   -- or nil
  author = "Polestar", version = 1,
  group = true,                    -- or nil: a goal of the route (not optional) needs a group
  reward = { { spell = 23161, spellName = "Summon Dreadsteed" } },  -- or nil: what the goal gives (format 2)
  why = "...",                     -- or nil: one line on why it is worth doing (format 2)
  steps = {
    {
      title = "Deputy Willem",     -- optional
      note = "...",                -- optional, player-facing
      only = { classes = { "WARRIOR" }, races = { "Human" }, factions = { "Alliance" } },  -- optional, AND across keys, OR within
      when = { { k = "level", op = "<", n = 6 }, { k = "onquest", q = { 788 } } },  -- optional (format 4): conditions checked during play, all must hold
      along = "camp",              -- optional (format 4): true or a later step's label; the route passes over the step
      label = "camp",              -- optional (format 4): the step's name, unique in the guide
      skipto = { { to = "camp", when = { k = "turnedin", q = 1235 } } },  -- optional (format 5): jumps to a later step's label, checked when the route reaches the step
      goals = { goal, ... },       -- at least one
    },
  },
})
```

Goal fields. Common: `t` (verb), `text` (display override), `note`,
`optional` (true = never blocks the step), `either` (format 11: one of its
step's set of alternatives; once one that applies to the character is done
the others read done, `Own.eitherDone`, while latches, placement and the set
itself ask each goal by its own state, `Own.ownDone`; an `either` accept is a
choice as an `optional` one is, so its quest's later goals are `orphaned`
for those who passed it over and `Own.wantsFrom` stops asking for it),
`only` (same shape as step `only`),
`map`, `x`, `y` (0–100), `f` (`"e"` = Era frame, absent = live), `r` (arrival
radius in yards), `group` (group content, below). A goal placed at an NPC or
object that spawns at several
places carries spawn areas, `spots = { { x, y, r, n, alt }, ... }` (in
Polestar's own pack one string, `spotsPacked`, built into these tables on the
goal's first read of `spots`, shared by every goal with the same string on the
same map and frame; PACK_FORMAT, "Format 8"): cluster
centre in the goal's `map` and frame, radius in yards, spawn count; together
they cover every spawn of the target on that map. Camps nearest to the goal's
`x`/`y` first, at most 6 (a target with 6 spawns or fewer gets a spot at every
place it spawns); with `spread = true` (an area objective, or a few places far
apart) up to 12 spread over the whole area, as a walk from `x`/`y`. The other
places follow with `alt = true`; a hand-placed point is the first spot, the
data's places its alternatives (GUIDE_FORMAT, "Spawn areas"). A kill, collect
or interact whose target stands at a few known points (every spawn of an
object, up to 40; a creature at up to 8 places, none in a camp or walking
about; #1944) carries each point as a spot of radius 0 and no `n` instead:
exact points (GUIDE_FORMAT, "Spawn areas", Points). A `loop` step's
goals carry its `goto` points instead, in order, with `spread = true` and no
`n` or alternatives (compile-time: `resolve.js` applyLoop): its kill, collect,
interact and skill goals, or with none of those its accept, turnin and talk
goals. A skill, accept, turnin or talk goal with them is no field goal, but
the dwell moves the arrow along its points all the same (`Own.isSearch`); a
channelled spell (fishing at a round's stand) counts as work there, as a fight
does (`Own.channelling`). A
kill, collect or interact bound to a quest objective that players' recordings
place (`data/recorded/quests.json`) takes its places from the trusted recorded
spots (an area of a spot's own size, no `n` where no spawn of the target lies
in it; GUIDE_FORMAT, "Spawn areas", Recorded). That pass is forge's
(forge-guide resolve.rs `recorded_areas`) only: the node tests' JS compile
(`tools/lib/dsl`) has none and keeps the data's places, so a node test of a
goal's places reads them without the recordings; the forge-judge seeds (the
reported gate) compile with forge and check what ships. `x`/`y` stay the
default point. `z` (optional, 0.2.4) is the height of the NPC or object the
goal's `x`/`y` stands for (the compiler's, from `spawnz.json`: GUIDE_FORMAT,
"Heights"); a spot and a smart target's candidate may carry their own `z`
(0.2.5, #180), by the same rule from their own point. The Engine puts the
height of the place it leads to on the waypoint (`posOf`: the chosen
candidate's `z`, else the chosen spot's, else the goal's while the waypoint is
the goal's own point), and on the step view's goals and groups, so a click on
a goal's row, header or map pin and the training reminder's and Nearby's class
trainer (`Nav.SetTarget`'s `z`) keep it; the walk to it is searched with it
("Walking paths" under Nav). Packs stay format 2: an older Polestar ignores it.

Group content (format 2; GUIDE_FORMAT, "Group content"): `group = { kind =
"elite", rank = 1|2|3 }`, `{ kind = "dungeon"|"raid", name = "Dire Maul" }` or
`{ kind = "group", size = 3 }` (`size` optional), derived by
`tools/lib/dsl/group.js` (elite work; the solo filter's instance rule,
`tools/lib/sim/solo.js`) unless the author wrote `group [N]`. Display only:
the Engine carries it into the goal view as `party` (the view's `group` is
the goal's field group) and the guide window says it under the goal
(`UI.GroupLine`: "Elite: group advised", "Dungeon: Dire Maul", "Group of 3
advised"), once per card. The guide's `group = true` (some non-optional goal
has `group`) is the guide menu's "Group" chip.

Escort quests (GUIDE_FORMAT, "Escort quests"): `escort = true` on an escort
quest's accept, `complete` and objective goals, derived by
`tools/lib/dsl/escort.js`. The Engine carries it into the goal view as
`escort` and the guide window says it under the goal (`UI.EscortLine`:
"Escort: if the NPC is not there, wait for it to respawn"), once per card.
While you're here never takes an escort's accept ahead of its own step
(`Own.aheadOk`: no "Take X: saves a trip back" line, no early auto-accept),
since the NPC walks off the moment it is taken (#1618). Older Polestar
ignores it.

A dungeon's way in: the goal view's `entrance` is set on a dungeon guide's
"Enter <dungeon>" goal (Dungeons pick-up and attunement guides, Lookup's
instance and entrance guides: the generated goal's `entrance = true`) and
on every goal of a leveling guide's dungeon run (`when dungeon`,
`Own.dungeonStep`). The guide window says under it, once per card
(`UI.FinderLine`), "Need a group? Press I for the group finder." with the
player's key for the client's TOGGLEGROUPFINDER binding (`GetBindingKey`,
named by `GetBindingText`), or "Need a group? Open the group finder."
without one; never inside an instance or in a full party. The same goal's
line also says the hourly instance count (`UI.InstanceCapLine`: "instances
this hour: 4 of 5") from one short of the cap, in the warning colour at it.

A guide's `reward` (format 2; GUIDE_FORMAT, `reward`) lists what its goal
gives: `{ item, itemName, quality, choice }`, `{ spell, spellName }` or
`{ text }`; its `why` is one line on why. Display only: the guide menu's
details lead their facts with them (UI/Picker.lua): the entries given
outright under "Reward", the `choice` ones under "Choose one", each a tile
with the item's or spell's icon (`Compat.ItemIcon`, `Compat.SpellIcon`; a
glyph for words and unknown ids), an item's name in its quality colour
(the client's when cached, else the compiled `quality`) and the game's item
or spell tooltip on hover (`W.ItemTip`, `W.SpellTip`: set again when an
uncached item or spell arrives while the tile still owns the tooltip; the
pane requests its items and spells as it paints them); a modified click acts
as on a bag item (`W.ItemClick`: Shift links, Ctrl tries it on, Alt guides;
`W.SpellClick`: Shift links the spell); then "Why".

| `t` | Required | Optional | Done when (Engine) |
|---|---|---|---|
| `accept` | `quest`, `title` | `npc`/`npcName`, `object`/`objName`, `item`/`itemName`, `minLevel`, `qlvl`, `limit`, `pre`, `preAll`, `closedBy`, `parent`, `preTitles` | on quest **or** completed (or abandoned by the guide); a hand tick never stands for it (#739): the accept stays open with `noticeText` "<title> isn't in your quest log", and its quest's later goals stay (never orphaned by the tick) |
| `turnin` | `quest`, `title` | `npc`/`npcName`, `object`/`objName`, `rewards = { choices = { { item, itemName, quality } }, items = { ... }, xp, money }` (copper), `direct`, with `direct` its giver's wait as an accept's (`pre`, `preAll`, `parent`) | completed; `direct` (never accepted): its QUEST_TURNED_IN during the step (latched) or the completed flag, not the session's turn-ins, so one hand-in of a repeatable closes one goal. It reads "Hand in" with `directText` ("<giver> offers it and takes it back in one talk: it never goes in your quest log", on `UI.GoalSubline`), and is orphaned only through the quest its giver waits on: one this guide accepts that the character neither has nor has done and does not take at or before the step (`Own.directOrphaned`: Unbagwa's Stranglethorn Fever 349 without Fin Fizracket's 348) |
| `complete` | `quest`, `title` | — | ready for turn-in or completed |
| `kill` | `target` | `npc`, `count`, `quest`, `oi` | its objective finished (the quest-log line named after `target`, else line `oi`), or quest ready/completed (not while the log lists no objectives yet, right after the accept); without `quest`: manual |
| `collect` | `item`, `itemName` | `count`, `quest`, `oi`, `gather` (`true` or `{ skill, skillLine, rank, min, max }`: the item's gather way, applying only while its way is gather; see "Materials") | objective finished (the line named after the item, else `oi`) / quest ready (as `kill`) / completed; without `quest`: item count ≥ `count`, or, for a single item the step's next `accept … item` starts its quest with (paired as in the step view), that quest in the log or done (accepting uses the item up); for a single item a later `turnin` of the guide asks for (`QuestDB.Asks`, `Own.handInsOf`: a library book, #4280), also that quest handed in (not a `direct` or `repeatable` hand-in: the client never flags those completed, but the session's hand-ins (`turnedIn`) count for `questDone`, so one round would collect every later round's item; without the quest database, the bag count alone). The bank never counts: the hand-in takes the item from the bags |
| `goto` | `map`, `x`, `y` | `text`, `r` (default 8 yd), `area` (its name in the client's language shows instead of `text`) | within radius, **or** gone into its `area` (subzone text equals the client's name of it, not the zone's, while indoors, after being seen elsewhere since the step came up; not for a goto after one into the same area in the step), **or** any later goal in the step is done, **or**, when only gotos, notes and goals that do not apply follow it in the step, the next step that applies is done with a quest goal of it done (`Own.nextStepDone`, counted as anchorStep counts: not a skipped step or one with `only`, not a goal with `only`; a cave's mouth or a dock ahead of work done ahead of the guide, #240) |
| `talk` | `npc`, `npcName` | — | the player acts at that NPC during this step: a gossip option picked (`C_GossipInfo.SelectOption`/`SelectOptionByIndex`, `SelectGossipOption`, post-hooked), a quest accepted, completed or handed in there (`AcceptQuest`, `CompleteQuest`, `GetQuestReward`, QUEST_ACCEPTED / QUEST_TURNED_IN while its window is open or within 2 s of it closing), or its trainer, merchant or flight window opened; a gossip or quest window only opened is no check-off (#741); else manual |
| `interact` | `object`, `objName` | `quest`, `oi` | objective state if `quest` (the line named after the object, else `oi`); else manual |
| `use` | `item`, `itemName` | `quest`, `oi` | objective state if `quest`; ticked earlier by a successful cast of the item's spell (`Compat.GetItemSpellID`, `Own.latchCast`) while it is open, when its next goal collects one item from an object for the same objective (a summon and its bag, #2107); that tick is marked `item-cast:<quest>` and taking the quest again clears it (`QUEST_ACCEPTED`). Without `quest`: done with its next goal when that is a quest-less `collect` (what the use makes, #2101), else once a later quest goal of its step is (#1120) |
| `sethome` | `location` | `npc`, `npcName`, `area` | bound at the goal's inn (`npc`'s, else the inn `location` names, in Nav/Travel.lua's data), by any of: the inn Travel finds for `GetBindLocation()` (`Nav.BoundInn`: the innkeeper learned at bind time in `flags.inn`, else the inn whose `area` the client names so, else its names); `GetBindLocation()` equal to the client's name of that inn's or the goal's `area` (`Compat.GetAreaName`); last, equal to `location` (case-insensitive). Binding at that innkeeper during the step latches it: on `HEARTHSTONE_BOUND` the innkeeper is the `npc` unit, else the open NPC window, else the last one closed within 2 minutes (the bind confirmation closes the innkeeper's window before the event, #1298). `Engine.IsSethomeInnkeeper(goal, npc)` says whether `npc` is that innkeeper (for `sethome nearest`, one of its candidates); QoL's bind helper asks it |
| `hearth` | `location` | `area` | zone or subzone equals the client's name of `area` (without one, `location`), else manual; latched once it lands in its live step. A step whose only goals are `hearth` is hidden and passed over (`Own.hearthOnly`, see "Steps the character has"). Its view's `hearthText` (`Own.hearthPlan`): with the Hearthstone waiting or missing, the time left and, where `Nav.EstimateTravel(nil, inn, nil, true)` knows the trip, "set off now" (trip ≤ wait + its 15 s cast) or "wait for it"; ready, "travel there" when the trip is within `Nav.HEARTH_SECONDS + Nav.HEARTH_MARGIN` or under `Nav.HEARTH_MIN_TRIP` (the planner's own long-haul rule), the arrow then leading to the inn as while it waits |
| `die` | `location`, `map`, `x`, `y` | — | back alive (never a ghost) within `Own.DIE_RADIUS` (40 yd) of the Spirit Healer; applies only while `Own.deathskips()`: `behavior.deathskips` on (Options, Automation > Guides, "Use deathskips"; off by default) and not Hardcore (`C_GameRules.IsHardcoreActive`), else its step passes |
| `getfp` | `location` | `npc`, `npcName`, `node`, `area` | with `node`: that taxi node among the known ones (`flags.taxi`, recorded by Nav/Travel.lua from the flight map); without: taxi map opened at a flight master of that name (persisted in `flags.fp`); else manual |
| `fly` | `location` | `area`, `node` | as `hearth`, including the in-step latch (`node`: the flight point, named in the client's language where no `area` names the place). On a travel step (`Own.transitKind`: open goals all `fly`/`goto`) its last open `fly` or `goto` goal's view carries `purposeText` (0.3.7, #1588, `Own.travelPurpose`), shown under it: the first of the next `PURPOSE_STEPS` (6) steps with open quest work for the character, "For Sputtervalve's quests" (one NPC or object taking or handing in), "For quests from X and Y" (two; "X, Y and more"), else the quests whose objectives it does ("For “The Tear of the Moons”"); only on the live or viewed step |
| `enter` | `location` | `area`, `map`, `x`, `y` | zone or subzone equals the client's name of `area` (without one, `location`), as `hearth` without the hearthstone: the in-step latch keeps it once its live step had it (`latchable`, so passing it keeps it too); the coordinates only make its waypoint |
| `train` | — | `npc`, `npcName`, `text` | a spell learned (LEARNED_SPELL_IN_SKILL_LINE) while the trainer's window is open during this step: that NPC (`npc`), one of the candidates for the character's class (`candidates` with `classes`), or, for `train class`, a class trainer of the character's class; the window opening alone is no check-off (Fitz); else manual |
| `buy` | `item`, `itemName` | `count`, `npc`, `npcName` | item count ≥ `count` (default 1) |
| `auction` | `item`, `itemName`, `count` | `candidates` (the auctioneers of the player's faction) | as `buy`: item count ≥ `count` (under a section, what its crafts still need: Own.needOf), latched in its step; applies only while its item's way is buy (see "Materials") |
| `vendor` | — | `npc`, `npcName`, `text` | that merchant's window (`npc`, or one of the `candidates`; a plain `vendor`, any merchant) opened during this step; a window still open when the step comes up does not count (no carry-over for any NPC window); else manual. Beside other goals that hold the step and apply to the character it is a stop on the way, never holding the step (`Own.sideVendor`, `Own.holds`; its view's `side = true`): the step is done when those are, sold or not. A step of only vendor goals waits for the window, a tick or a skip |
| `level` | `level` | `frac` | player level > `level`, or = `level` with XP / XPMax ≥ `frac` (no `frac`: level ≥ `level`); or (0.4.0, #1431) the finished quests in the log the guide hands in after the step and before the level is next needed (the first later step with a `level` goal or an accept above the character's level) give at least what is left (`Own.levelCover`; each quest's XP the client's `GetQuestLogRewardXP`, else the Codex's at `Levels.Share`): "hand in first", the route moves on to them, a later `level` goal holds if they fall short. Its view's `xpLeft` is the XP still to earn (`Own.xpLeft`: the client's XP to level for the level the character is at, the 1.12 table past it), shown "1,240 XP to go"; `readyXp` those quests' XP ("your finished quests give 7,600: hand them in first"), `handInFirst` when they cover it |
| `wait` | `seconds` | `text` | that many seconds after its countdown began: once every goal before it in the step that holds the route is done (`Own.startWaits`, `Own.waitStart`, for the session); its view's progress is `{ cur = seconds left, max = seconds, kind = "wait" }`, drawn as a draining line "0:23 left" (`UI.GoalBar`); `Own.watchWait` evaluates each second while one counts; latched on the live step |
| `note` | `text` | — | never blocks (informational) |
| `skill` | `skill` (name), `level` | `skillLine` | skill rank ≥ `level` |
| `learn` | `spell`, `spellName` | `skillLine`, `npc`/`npcName` (trainer), `item` (recipe item) | spell known |
| `cast` | `spell`, `spellName` | `map`, `x`, `y` | ticked by `Own.latchCast` on the player's `UNIT_SPELLCAST_SUCCEEDED` for `spell` (values read with `Compat.Readable`) while the goal is open: the live step, the step in view, or an along step listed under them; stored as a check-off (`CharState().manual`), so it is kept like the player's own tick; else manual |
| `craft` | `spell`, `spellName` | `item`/`itemName` (created), `count`, `untilSkill`, `skillLine`, `reagents = { { item, itemName, count } }` | skill ≥ `untilSkill` if set, else created-item count ≥ `count`, else manual |
| `buff` | `spell`, `spellName` | `off`, `map`, `x`, `y` | the player has the aura of `spell` (`Compat.PlayerHasAura`; with `off`, has it not), latched in its live step; manual where the client has no aura API. `UNIT_AURA` for the player updates only while a tab's guide asks about an aura (`Own.asks`, which gates `PLAYER_EQUIPMENT_CHANGED` for `equip`/`when equipped`, `PLAYERBANKSLOTS_CHANGED` for `deposit` and the indoor events for `when indoors` the same way) |
| `rep` | `faction`, `factionName`, `standing` (1–8) | `points` | standing ≥ `standing` (`Own.standingAtLeast`); with `points`, that many points into `standing` or any higher standing, the progress counting toward them |
| `deposit` | `item`, `itemName` | `count`, `map`, `x`, `y` | the bags hold none of `item`, latched within its live step (never on a step ahead); with `count`, the bank holds that many (`Compat.GetItemCount(item, true)` less the bags'), the progress counting them. `PLAYERBANKSLOTS_CHANGED` updates |
| `equip` | `item`, `itemName` | `off`, `map`, `x`, `y` | the player wears `item` (`Compat.IsItemEquipped`; with `off`, wears it not), latched in its live step; manual where the client cannot say. `PLAYER_EQUIPMENT_CHANGED` updates |
| `explore` | `map`, `x`, `y` | `text` (area name) | area at that point explored; else arrival (latched) |
| `achieve` | `achievement`, `achievementName` | `criteria` (index) | achievement (or that criterion) completed |

Objective index `oi` is 1-based, matching `C_QuestLog.GetQuestObjectives`.
An objective goal's `upto` (format 11) is the part of that line's count the
goal is done at (`objectiveState`: done at `upto` or once the line is
finished, its progress running to `upto`; a line counting `upto` or less is
read as without it).
Field names `npc`, `object`, `item`, `quest` always hold numeric IDs.
Objective goals also carry the quest's `title`; `accept` carries `minLevel`
from the data when the author gave none, `qlvl` (quest level), `limit` (a
timed quest's seconds once taken, quests.json `limit`: the Forever TDB's
TimeAllowed, a Forever quest's from a correction), the blocking
prerequisites `pre` (one of) and `preAll` (every one), `closedBy` (the quest
its breadcrumb leads to and the quests exclusive with it: once any of them is
taken or done the giver never offers it again), `parent` (a child quest's
parent, the data's `parent`: its giver offers it only while the parent is in
the log, #1661; not one that is the quest itself, exclusive with it, or one
nobody can start) and `preTitles` (titles of the
quests those name, for the reason texts). Every goal of a quest only
characters with a profession can take (quests.json `skill`, `skillLevel`:
QuestieDB's Forever `requiredSkill`; pfQuest's Classic skill is not used for
a quest the Forever store lists)
carries `profLine` (skill line), `profName` and `profRank` (1 when the data
has no level): the Engine treats the goal as not this character's (status
`"na"`, like another class's goal) while `Compat.GetSkillRank` reports no rank
or a lower one, unless the quest is in the log or done or the client cannot
read skills, and checks again on `SKILL_LINES_CHANGED`. `only !Class` compiles
to the list of the other eight classes, so compiled guides never contain
negations.

### The guide registry (`Core/Guides.lua`)

Every guide belongs to a registered pack. The rules a pack meets (ids, no
overrides, clashes, map frames, format, problems, literal text, packs on disk
and their statuses) are in PACK_FORMAT.md, "Rules Polestar enforces"; lint
applies the same ones (`rust/crates/forge-addontest/tests/addontest/packs-parity.rs`). Where `Core/Guides.lua`
implements them:

- Ids: `Guides.RESERVED` (reserved pack ids, as forge's `RESERVED_IDS`; only
  `guides` from `Polestar_Guides` and `polestar-experimental` from
  `Polestar` (`Experimental/`, its own folder before 0.4.3) may register theirs) and `Guides.OwnsId` (which
  prefix a pack owns: `forever/` and `draft/` for `guides`, `lookup/` for the
  internal `lookup` pack, registered with `internal = true` and never listed
  or switchable, every `<author>/` that is a valid, unreserved pack id for
  `imported` (below), `<id>/` for every other pack). An id another pack's
  guide holds is refused, so an imported guide never takes a pack's place.
- Clashes: guides and map frames a refused pack's files register are dropped
  until that addon's `ADDON_LOADED`; guides registered before their pack are
  refused, their ids kept in a per-pack list and listed as `guide-refused`
  problems when it comes.
- Format: `Guides.FORMATS` (the formats this Polestar reads, `1` to `4`);
  `Guides.Validate` checks each guide against the `REQUIRED` verb table
  (`Guides.VERBS`).
- Problems: each refusal goes on the pack's record,
  `problems = { { kind = "pack-refused"|"guide-refused"|"no-guides", guide?, message } }`,
  and to `ns.Debug`.
- Literal text: `ns.EscapeText` (`|` doubled), ids excepted.
- Packs on disk: `Guides.ScanInstalled`, at login before `GUIDES_REGISTERED`,
  gives every addon whose TOC has `X-Polestar-Pack` and never registered a
  record from its TOC (`tocOnly`).
- Packs that load on demand (`## LoadOnDemand: 1`; `Own.demand`, pack id ->
  addon; PACK_FORMAT rule 10): off until switched on (`PolestarDB.packs[id].on`);
  `SetPackShown(id, true)` and the login handler (after the scan, before the
  Engine reopens the saved tabs) load the addon through `Data.Pack`, a load
  refused in combat waits for `PLAYER_REGEN_ENABLED`; the scan then merges
  the registered record in place of its TOC's.
- Never suggested: `Guides.NEVER_SUGGESTED` (`polestar-experimental`) is
  never a suggestion source, and its guides never in `OfferedBy`.
- Experimental index (PACK_FORMAT, "Polestar's own extra packs"):
  Polestar_Guides' `Guides.lua` ends with `Polestar.RegisterExperimental`,
  the guides of a NEVER_SUGGESTED pack our route choices offer, each a header
  without steps (`steps = {}`) plus its route's `topLevel`, `questIds`,
  `joins`, `start`, `focus`, `viaMap`/`via`; its texts go through GuideTexts
  as a guide's (English names until the names are in, then refreshed with
  our pack's). `Guides.ExperimentalOffer(from, id)`: whether option `id` of
  `from` leads from outside such a pack into it (an experimental guide's own
  `next` is its route, no offer).

A pack record: `id`, `addon`, `format`, `title`, `author`, `version`,
`license`, `website`, `source`, `notes`, `official` (ours), `imported` (the
imported guides' pack), `tocOnly` (made from its TOC: its guides are not
in), `status` (the statuses of PACK_FORMAT rule 9; `off` from
`PolestarDB.packs[id].off`, or for a pack that loads on demand from no
`PolestarDB.packs[id].on`), `reason`, `needs`, `problems`, `guides` (ids),
`guideCount`.

```lua
Polestar.RegisterPack(meta) -> ok, err
Polestar.RegisterGuide(def) -> ok, err      -- def.pack must be registered and own def.id; validates shape
Polestar.RegisterMapFrames(frames, packId)
Polestar.Guides.Packs() -> { record, ... }  -- every pack but internal ones and `imported`, ours first, then by title
Polestar.Guides.Pack(id) -> record | nil
Polestar.Guides.PackShown(id) -> bool
Polestar.Guides.SetPackShown(id, shown)     -- PolestarDB.packs[id].off (.on for a pack that loads on demand: on loads it); fires PACKS_CHANGED(id)
Polestar.Guides.ProblemCount() -> n         -- over every listed pack (the Options dot)
Polestar.Guides.OwnsId(packId, guideId) -> bool
Polestar.Guides.SuggestSources() -> { packId, ... }  -- "guides", then shown packs with leveling guides (never `imported` nor NEVER_SUGGESTED)
Polestar.Guides.SuggestSource() -> packId   -- behavior.suggestFrom when it can, else "guides"
Polestar.Guides.OfferedBy(id) -> { guide, ... }      -- shown guides whose route choice offers id now (Engine.RouteOffered), none of a NEVER_SUGGESTED pack
Polestar.RegisterExperimental(list)        -- the experimental index (Polestar_Guides only; an entry of no NEVER_SUGGESTED pack is dropped)
Polestar.Guides.Experimental(id) -> entry | nil      -- an experimental guide's index entry
Polestar.Guides.ExperimentalOffer(from, id) -> bool  -- `from`'s option `id` is an experimental guide offered from outside its pack
Polestar.Guides.ExperimentalLoadable(id) -> bool     -- its pack is installed and enabled, and not loaded yet or loaded with it
Polestar.Guides.DropImported(id) -> bool    -- takes an imported guide out (Import.Delete), nothing else
```

**Imported guides** (`Core/Import.lua`; the string's format: PACK_FORMAT.md,
"Import strings"). A guide shared as one line of text and pasted in Settings, Community guides,
Import a guide, belongs to the reserved pack `imported`, which Import.lua
registers (`imported = true`) as its file loads, before any pack can. Its
guides keep their authors' ids (`yendi/cozy-sleeping-bag`), carry
`license` (the string's) and are kept in `PolestarDB.imports[id]` as
decoded. Guides.lua's login handler calls `Import.Load` after
`ScanInstalled` and before `GUIDES_REGISTERED`, so every stored guide goes
through the same checks as a pasted string with every community addon
known. The reader: the client's `C_EncodingUtil.DecodeBase64` and
`DecompressString` (zlib, as `Polestar_Nav`'s maps; a client without them
is told it cannot read strings), Adler-32 over the payload, a JSON parser of
its own (no `null`, 12 levels deep at most), then the guide built field by
field from a fixed schema of the compiler's keys and types (`Import.KEYS`;
`rust/crates/forge-addontest/tests/addontest/import.rs` holds it to emit.js's key lists), then the id,
prefix, `next`, step-cap and `Guides.Validate` checks. Nothing in a string
is run. The record is never listed on the Community guides page (`Packs`)
nor a suggestion source; the guide menu lists it as "Imported" under
Community guides, and `P.Credits` takes the guide's own `license`. Saving or
deleting fires `PACKS_CHANGED("imported")`; a guide registered again in its
place is taken by its open tab where it stands (Engine, `PACKS_CHANGED`:
`restoredTab`, so ticks and skips follow the steps it kept).

```lua
Polestar.Import.Decode(text) -> entry | nil, reason   -- entry = { format, license, guide, frames }
Polestar.Import.Preview(text) -> info | nil, reason   -- info: entry, id, title, author, version, steps, minLevel, maxLevel, faction, license, state ("new"|"update"|"same"|"older"), have
Polestar.Import.Save(entry) -> ok, reason             -- checks again, registers, stores
Polestar.Import.Delete(id) -> bool
Polestar.Import.List() -> { { id, title, author, version, license, steps, problem }, ... }  -- by title
Polestar.Import.Load()                                -- at login
Polestar.Import.LIMITS                                -- { length = 50000, steps = 60, payload = 262144, text = 4096 }
Polestar.Import.Adler32(s) -> 8 hex digits
Polestar.Import.Envelope(prefix, payload) -> string   -- prefix .. Adler-32 .. "!" .. base64 of zlib: profile strings (!PSS1!) and the report's packed settings (!PSR1!); the client's encoder when it reads back the same, else stored zlib blocks in plain Lua
```

Only guides of shown packs (`on`, plus the internal `lookup`) are visible to
`Get`, `List`, `Suggestions`, `Suggest`, `OfferedBy`, search and
`Lookup.CuratedGuide`. `PACKS_CHANGED` refreshes the picker, search, the guide
window, Lookup and the Engine's tabs ("Tabs", absent guides).

### Engine

```lua
Polestar.Guides.Get(id) -> guide | nil
Polestar.Guides.ReplaceSteps(id, steps) -> guide | nil, reason   -- Engine.ReplaceSteps' registry part: the steps checked and prepared as at registration, in a new table with the guide's other fields as registered (no baked legs), for the session; Polestar's own guides refused
Polestar.Guides.List() -> { header, ... }   -- header = guide without steps, plus stepCount
Polestar.Guides.Suggestions() -> { id, ... } -- the leveling guides of the suggestion source (Guides.SuggestSource) for the player's faction/race/class/level, best first; ours fill in where it has none; none fits: the nearest upcoming one alone
Polestar.Guides.Suggest() -> id | nil       -- the first of Suggestions()

Polestar.Engine.GetGuide() -> guide | nil
Polestar.Engine.SetGuide(id)                -- persists CharState().guide, recomputes, fires GUIDE_CHANGED
Polestar.Engine.ReplaceSteps(id, steps) -> true | false, reason   -- Polestar.API.ReplaceSteps: the guide takes `steps` in place, in its tab; done steps before the live step that the list leaves out stay in front (Own.stepsKept); ticks, skips, `when` outcomes and the view go with their steps by step key (Own.remap with the old steps' goals); the live step is found again, not placed afresh; GUIDE_CHANGED once while its tab is active
Polestar.Engine.GetStepIndex() -> i | nil
Polestar.Engine.GetStepCount() -> n
Polestar.Engine.GetStepView(i, shared?) -> view | nil   -- built afresh; shared = true for a reader that never writes into the view: one view per step for every such reader of the same moment (the same frame and ns.Moment(): no timer, script, game event or message since, no Engine.RequestUpdate; the same evaluation and guide). QoL.CurrentStep, the map layers, the quest log's room, Gossip, Up next, the hand-off and party share it; the guide window, which keeps its view, does not. Every view of one such moment, shared or not, works each quest's prerequisite chain out once (Own.momentComing, #2827: a reader of every step, the step list or the route plan, followed each chain again from every step); the Engine's own evaluations and tries ask afresh
Polestar.Engine.GetSection(i) -> { index, title, skill, skillLine, from, to, rank, state } | nil   -- the skill range step i of a profession guide is under (GUIDE_FORMAT.md, "Sections"): title "First Aid 1-40" (the client's profession name), state "done" (the player's skill reached `to`), "current" (the first range it has not) or "ahead"; the view's `section`. The steps of a done range are done unless one trains a rank the player lacks, and a range's counted collect/buy goals ask for their count less what its `craft … until` goals would have used from `from` to the skill (Own.needOf)
Polestar.Engine.Next() / Prev() / Goto(i)    -- look at another step; changes nothing (Goto un-skips its target)
Polestar.Engine.Skip() -> stepIndex         -- skip the step shown, saved; fires PLAYER_SKIPPED_STEP
Polestar.Engine.Unskip(i) -> bool           -- undo a skip
Polestar.Engine.SkipUpTo(i) -> n             -- party sync accepted: skip the open steps from the live one up to i (ticks, skips kept); one undo of the first takes all back
Polestar.Engine.GetLiveStep() -> i | nil    -- the first open step, whatever step is shown
Polestar.Engine.LevelTarget(level?) -> N, stepIndex, frac | nil   -- the first `level N` goal from the step shown for this character (step `only`/`when`, goal `only`; skips left out) with N above `level` (default: the character's), or a point inside that level (`frac`) not reached yet; QoL's XP bar mark
Polestar.Engine.KeptItems() -> { [itemID] = stepIndex }   -- items the active guide still needs in the bags (see "Items kept for later"); built once per evaluation, read only
Polestar.Engine.StartGate(id) -> gate | nil -- a Class guide this character cannot start yet: { level } or { pre, preTitle }, with giver, map (see "Not yet available")
Polestar.Engine.AwayStart(id) -> away | nil -- another race's starting zone the player has not reached: { races, zone, zoneName } (see "Another race's starting zone")
Polestar.Engine.GoalDone(stepIndex, goalIndex) -> bool     -- the goal is done (live state, arrival or check-off); Nav/Walk.lua's FollowsGoto asks it of a guide `goto`
Polestar.Engine.ToggleGoal(stepIndex, goalIndex) -> bool   -- tick any goal but a note done, or clear its check-off
Polestar.Engine.SkipGoal(stepIndex, goalIndex) -> bool     -- skip an optional goal, or bring it back
Polestar.Engine.SkipQuest(questID, on) -> bool               -- skip a quest and what follows from it, in every guide; on = false brings it back
Polestar.Engine.IsQuestSkipped(questID) -> bool
Polestar.Engine.SkipLoses(questID?) -> { { id, title }, ... } | nil   -- the open accepts of this guide (other quests, other steps) that skipping questID, or with none the live step, would leave out; tried on the saved state and put back (see "Quests the player skipped")
Polestar.Engine.SkippedOut() -> { step, title } | nil   -- with no live step, the player's step skip that left the rest of the guide out (see "Quests the player skipped")
Polestar.Engine.AcceptGate(stepIndex, goalIndex) -> { level, short, needs = { text, ... } } | nil   -- what the game asks before it offers an accept (its tooltip's Level and Needs lines, #1247): the quest's minimum level above 1 (`short`: the character is below it) and, until the quest is taken or done, the prerequisites not handed in yet (each missing `preAll` by name; a `pre` list none of which is done as one "A or B" entry; a child quest's `parent` while it is neither in the log nor handed in, "X in your quest log"); from the compiled goal, else from the quest database when it is loaded (never loads it); nil for a goal that is no accept or one with nothing known
Polestar.Engine.LostQuestion() -> questID, title | nil      -- a quest the route had passed that left the log, held for the player's answer (see "Quests that leave the log")
Polestar.Engine.AnswerLost(questID, "back" | "skip")        -- go back to its giver, or skip it and what follows (SkipQuest)
Polestar.Engine.AimGoal(stepIndex, goalIndex) -> bool[, "accept", title]  -- lead the arrow to a goal of the current step (a click on its line, on the step's header for the header group's first open goal, or on its map pin: #1653, so the arrow keeps its spots); a goal whose quest waits for its accept in the step leaves the arrow on that accept: false, "accept", the quest's title (the window says "Take <quest> first")
Polestar.Engine.GetAlong() -> { { index, title, untilStep?, goals = { goal view, ... } }, ... }  -- open goals of along steps behind the live step; untilStep: an `along until` step's labelled step
Polestar.Engine.AimAlong(stepIndex, goalIndex) -> bool     -- lead the arrow to one of them (row click); holds while it is listed
Polestar.Engine.GetWaypoint() -> waypoint | nil
Polestar.Engine.GetProgress() -> doneSteps, totalSteps
Polestar.Engine.ProgressSoon(fn) -> doneSteps, totalSteps | nil   -- the same count for the guide window's bar without the frame's spike: kept for this evaluation, else nil and counted 40 steps a frame (none while an update is due; an evaluation half way starts it again), then fn(done, total), each fn once
Polestar.Engine.StepGate(i) -> nil | 0 | k          -- step i applies (nil), is not for this character or gone (0), or its k-th `when` predicate is the first to fail; reads no goal
Polestar.Engine.StepNumber(i) -> number, hidden     -- step i of the active guide as the player counts it (see "Steps the character has")
Polestar.Engine.StepTotal() -> number               -- the steps the player sees
Polestar.Engine.StepNumberOf(guide, i) -> number, hidden; Polestar.Engine.StepTotalOf(guide) -> number  -- the same for any guide
Polestar.Engine.StepHiddenFor(step, who?) -> bool  -- no step of its own for who = { class, race, faction } (default: the player); party sync counts the steps both have
```

#### Smart logic

- **Candidate goals.** A compiled goal may carry `candidates = { { npc, npcName, map, x, y, z?, f, faction = "A"|"H"|"AH", races?, classes? }, ... }`
  (from `train <Profession>`, `train class`, `buy … nearest`, `vendor nearest`, `sethome nearest`; see GUIDE_FORMAT;
  `skill … nearest` gives places with no `npc`: the step's gotos, #2529).
  The Engine filters by the character's faction (and races/classes when given),
  then picks the cheapest by `Polestar.Nav.EstimateTravel(from, to)` seconds when
  Nav provides it, else world distance on the same continent with a large penalty
  across continents. A candidate in a zone whose level range (`Maps.GetZoneLevels`)
  starts more than 10 levels above the character comes after every other
  choice, other continents included. A `train class` goal carries its step's zone
  (`zone`, a uiMapID): when that map has a candidate for the character, every
  candidate off it comes after all of the map's, unless it stands within 100 yards of the
  player, so the step's town wins wherever the step comes up (#1357). Only Polestar's own packs rank by that zone (an id
  reserved for Polestar): Guides' `Own.trainZones` lists a community pack's or an imported guide's `train class` goals
  in `Guides.AnyTrainer` as their steps come in, since those can't know the player's race, and they go to the nearest
  trainer. The goal keeps its zone as written (a shared string carries it, #1364). It re-picks on step start, zone change and landing, never per
  frame. In a tab behind the one shown, a goal (a gathering area's aside) is ranked by distance alone, without the
  route plans; once that tab is the one shown it is ranked again in full. The goal view then carries the chosen `npc`, `npcName`, `map`, `x`, `y`,
  `f`, plus `alternatives = n`; `Polestar.Engine.CycleCandidate(stepIndex, goalIndex)`
  moves to the next-best one. Profession `train` goals are done when the
  profession's max rank reaches that rank's cap (75/150/225/300), so a trainer
  anywhere counts. `train class` is done on a spell learned at a candidate
  of the character's class (its `classes`) during the step, or when there is
  nothing new to learn: the character last learned a spell at its class
  trainer, or opened one whose list had no "available" service
  (`classTrainVisit`, on TRAINER_SHOW and TRAINER_UPDATE; not with the
  list's "available" filter off), at this level, or at the even level below an
  odd one, since class trainers teach on even levels only. Opening a
  trainer's window that lists a spell to learn is no check-off (Fitz).
- **Spawn areas.** A goal with `spots` is positioned at one spot, distances
  measured to each area's edge (`Compat.GetPlayerWorldPosition`). Camps: the
  spot nearest the player; a different spot takes over only once it is 40 yd
  (`Spots.SWITCH`) nearer than the current one, so the waypoint never flaps
  between two camps and never moves while the player is inside the current
  area. Area objectives (`spread`): a spot counts as visited once the player
  has been within its arrival radius (`r` past its edge); the current spot
  stays while the player is within `r` + 4 yd of it, then the nearest spot not
  visited in the last 300 s (`Spots.FORGET`) takes over (the one the player
  stands in counts as not visited; all visited: the one visited longest ago),
  so the spots form a circuit. Dwell (Fitz, 2026-11-09): when the player has
  stood within the arrival radius of the waypoint's place (a camp, a searched
  spot, a field goal's point) for 7 s (`Spots.DWELL`), moving at most 10 yd
  (`Spots.STILL`: running across a wide camp never counts), out of combat, with no
  progress on the goal (`Own.workSign`: its count, a level goal's XP; a change
  or a fight starts the count again), and with no fight or progress noted
  within its radius and 40 yd around it in the last 300 s (`Spots.noteWork`
  keeps where the player fought or progressed, by position, so the ground
  counts for every goal with a place there; `Own.workedNear`: a camp being
  cleared keeps the arrow through the drink and the walk to the next pull,
  and moving on never picks it again), the place is left (`Spots.left`, for
  `Spots.FORGET`; work inside it later brings it back): the arrow moves on to the nearest place not left, never
  back to one left while another is open (all left: the one left longest
  ago). Among a step's several field goals (the tour, see "Current goal and
  waypoint"), a place of the tour that is left has the tour planned again
  without it, and a goal whose places are all left measures no distance and
  leaves the tour, so one of the step's other open field goals takes over
  (`Own.nearestField`). A
  spot picked by hand is not counted until reached. The automatic picks (a
  goal's spot, the tour's stop) hold while the player fights
  and 5 s after a fight or progress (`Spots.busy`, `Spots.SETTLE`): the arrow
  never moves under a fight or right after a kill. Spots with `alt` are never
  picked by these rules; they are reached by hand and, once picked, hold like
  any current spot (camps: until another spot is 40 yd nearer). Levels (#827): a kill or
  collect goal's spot carries `lvl`, the highest level of the mobs spawning in
  it (compiled from the data; with a level for every spot, the goal's own `lvl`
  is the one most share and a spot carries `lvl` only when it differs; a
  `loop` step's points carry none). While a goal
  has a spot whose mobs are at most one level above the player
  (`Spots.ABOVE`) and one above that, these rules leave the higher spots as
  they leave alternatives (a current one above is left at once); with none at
  the player's level every spot counts. A step with several open field goals
  likewise tours only the goals that have such a spot, by those spots (a spot
  without `lvl`, or a goal without spots, counts as at the player's level),
  and only with none all of them by every spot; a level up plans the tour
  again. Exact points (#1944: every spot of the goal radius 0, `Spots.exact`,
  kept per spot list) are searched as an area objective's spots, with two
  differences: a point is done once the player has been within the arrival
  radius of it, so the arrow moves on at once to the nearest point not
  checked in the last 300 s (no `r` + 4 yd hold, and the point the player
  stands at is not fresh); and only checking counts, never work near a point
  (`Own.workedNear`: a trap ten yards from the one just looted is still to
  check). `Engine.SpotsExact(goal)` says whether a goal's spots are exact
  points, `Engine.SpotChecked(spot)` whether the player checked that spot in
  the last 300 s. `Engine.CycleSpot(stepIndex,
  goalIndex[, index])` moves on by hand to the nearest spot not visited lately,
  alternatives included (the current spot counts as visited), or to spot
  `index`; a spot picked that way holds until the player reaches it. It returns
  the new spot's index, or nil. Without a player position the first spot is
  used. The goto-arrival poll (0.5 s) re-picks the spot while the waypoint's
  goal has spots; a change re-evaluates (`STEP_UPDATED`, `WAYPOINT_CHANGED`). The goal
  view's `map`/`x`/`y` follow the chosen spot and it carries `spots` (count),
  `spread` and `exact`; the waypoint carries `area` (the spot's radius in yards) next
  to `r`, and with several spots `spots` (the goal's list) and `spot` (the
  current index), plus `search = true` for an area objective or exact points
  and `exact = true` for exact points. The guide
  window's "Other" button cycles spots (CycleSpot) when the goal has no
  candidates; an area objective's subline reads "<mobs> all over this area: N spots",
  a goal of exact points' "N known places: the arrow leads to each in turn".
  A click on the step's header (its group's first open located goal) or on a
  step goal's map pin (Nav/Layers) aims the arrow at that goal (`AimGoal`)
  rather than setting a point by hand (#1653): `Nav.NextSpot`, a click on the
  arrow, only moves the Engine's waypoint on, so a point by hand held the
  arrow on one spot. An Along the way goal's pin still sets a point. A
  hand-in (`t = "turnin"`, every guide kind) gets no pin, nor does a While you're
  here hand-in line: the game marks a finished quest's NPC on the map itself.
  The arrow still leads to a hand-in, and its target marker stays.
  Cycling a goal of the current step (spots or candidates) aims the arrow at
  that goal (`AimGoal`), whichever goal it pointed at before, and the window
  releases any point picked by hand (`Nav.ReleaseTarget`), so the arrow moves
  to the chosen spot at once. `Engine.SpotIndexOf(goal)` gives the index of
  the spot the arrow takes for a guide goal (the chosen one, else the nearest
  to the player), changing nothing: a collect with `fromNpcsAt` has the
  target button name that spot's own mobs (#1616).
- **Race names.** `"Scourge"` and `"Undead"` are the same race everywhere a race is
  compared (Forever's client name is unconfirmed).
- **Context-aware Suggest.** `Guides.Suggestions()` orders the leveling guides
  that fit faction/race/class and level: the one whose zone is the player's
  current zone first, then the nearest by travel, then (0.4.0) one whose
  quest XP mostly follows on from an earlier guide the character has not
  done last (`Engine.FreshFor`); ties keep the race's own chain. `Suggest()`
  is its first. The hub's Home lists all of them under "Suggested for you",
  open ones included (marked with their tab), then an open guide's follow-up
  once the player is one level below it (0.3.7; it was two).
- **Fresh start (0.4.0, #1562).** A leveling guide's compiled `fresh` header
  (`forge_guide::fresh`: `from`, `share`, `xp`, `needs`; GUIDE_FORMAT.md,
  "Fresh starts") says how much of its quest XP hinges on earlier guides'
  quests. `Engine.FreshFor(g)` scales that share by the part of `needs` the
  character has neither done, nor in the log, nor taken on the way (a feeder
  step of the guide's plan), nor grey for them (#3879: the quest's level from
  `from`'s accept), and from `FRESH_NOTE` (30) percent in whole percent,
  below the guide's top level and with `from` a guide for this character,
  returns `{ guideId, from, fromTitle, share }`. `Engine.FreshStart()`
  is the active guide's once the quest log is in, while its live step is in
  the guide's first third: the guide window's "fresh" banner, an offer with
  no percent and no minutes ("Some of this guide's quests follow on from X.
  Start there for the full set, or carry on here; the guide fills in with
  nearby quests.", "Open X" opens it in a new tab; taken or dismissed, gone
  for that guide for the session).
- **Out-levelled guides.** When the player's level exceeds the active guide's
  top (`maxLevel`, or their side's `factionLevels` one: `Guides.Levels`) by
  `Engine.OUTGROWN` (3) or more (`Engine.Outgrown`; a Class guide by
  `Engine.CLASS_OUTGROWN` (5), and only once the character knows every spell
  its `reward` lines name, the level where QoL/ClassQuests.lua stops
  offering it, #3845), the Engine fires `GUIDE_OUTLEVELED(guideId,
  suggestedId)` once per guide per session, once the guide is placed (a
  catch-up may pass it whole first); the UI offers the jump. While the
  guides between the active one and the level-best suggestion still hand in
  finished quests the character carries (`RoutePlan.LeftBehind`: the
  hand-ins placed on the active route from the live step on, before that
  guide), the next guide is suggested instead. The outlevelled banner adds
  "N finished quests here first (X XP)" for those before the suggested
  guide, and its first click asks ("Jump anyway? They stay in your log, and
  the guide lists who takes each in.", the link reading "Jump anyway"); the
  guide menu's Load asks once (a popup) before replacing the active leveling
  guide while the route still hands some in before the guide loaded. Setting
  `behavior.skipGrey` (on by default since 0.4.3, off in profiles saved before; leveling guides only, see "Every step")
  auto-skips `accept` goals for quests already grey for the character (and
  `turnin ... direct` goals, which the compiler gives their quest's level
  too), and with them the quests' turn-ins and objectives,
  unless the quest is a prerequisite (`pre`, `preAll`) of a quest later in the
  guide or its chain that is not grey, directly or through other grey ones.
- **Class-training reminder.** Class trainers ship in the core:
  `Core/ClassTrainers.lua` (generated by `forge data trainers`,
  one trainer per town and class, with the Era frames of their maps) calls
  `Polestar.RegisterClassTrainers({ { npc, npcName, map, x, y, f, faction, classes }, ... })`,
  then `Polestar.RegisterClassTrainerIds({ WARRIOR = { npcId, ... }, ... })`
  with every class trainer in `trainers.json`, not only one per town.
  `Engine.NearestClassTrainer()` returns the best one for the character (same
  ranking as candidate goals) or nil; `Engine.IsClassTrainer(npc)` whether an
  npc is any class trainer of the character's class, from the full id list
  (training reminders only; players buy spells themselves).
  Opening the trainer window of one of the character's class stores
  `CharState().classTrainLevel = level` and fires
  `CLASS_TRAINED(level)`; a character first seen without a stored level counts
  as trained at that level. With `behavior.trainReminder` `"2"` (default; even
  levels only), `"1"` or `"off"`, the Engine fires `TRAIN_DUE(level, trainer)`
  once per level when `level - classTrainLevel >= N`, unless the active tab's
  live step (not the one on screen) or its next applicable steps (4 in all) hold an applicable class
  `train` goal (an npc in the registry or `train class`). The trainer named is
  the one with the least detour on the guide's route (the first open goal with
  coordinates of each of the next 8 applicable steps from the live step,
  `Engine.NearestClassTrainer(true)`);
  straight lines shortlist 4 trainers of the best continent and zone-level tier
  and the route planner (`ns.TravelCost`) prices each one's best leg; a trainer
  within 15 seconds of a nearer one loses to it, and a guide with no route
  ahead gets the nearest one. The pick is kept per zone for the guide
  (`Own.trainerOnRouteKept`, #3451): walking, a step change, coming back to
  a zone and a trainer window price nothing; the next training level (an
  even level) or a flight learned (a flight map closed with more flight
  masters known) prices it again, and on a flight the boarding zone's pick
  stands. The UI shows a slim
  banner with Show (temporary `Nav.SetTarget`) and Later, cleared by
  `CLASS_TRAINED`; Options → Guide → Automation → "Trainer reminders". What
  the banner names comes from `Engine.TrainingAdvice()`, live at each layout
  (the level-up spell card asks the same function, so the two always
  agree): when the guide has its own training stop ahead, however far
  (`Engine.GuideTrainStop`; while the active tab is no leveling guide, a
  Lookup or dungeon guide, the leveling tab's: `Own.routeTrainStop`, #2843),
  the banner names that ("The guide trains you in 10 steps (Orgrimmar).", or
  "Your guide's current step trains you.") and no other trainer, without
  Show; otherwise the planner's pick above (the notice's trainer when the engine
  has none). The route planner prices a walk it has not measured as a
  straight line × 1.25 (`Nav.EstimateTravel`: walks into a live target are
  measured by the walking engine, candidates' are not), so a straight line
  across the Barrens–Durotar river canyon once named Jen'shan in the Valley
  of Trials to a Tauren at the Crossroads whose guide trained in Orgrimmar.
  With `behavior.offerClassQuests` (default on; QoL/ClassQuests.lua), a
  Class guide that opens for the character (`GuideMatches`, its gate gone,
  `Engine.StartGate`, nothing of it under way) fires `CLASS_QUEST_READY`
  on level-up, a turn-in or login, and the banner offers it in a tab (Later:
  again at a higher level; dismissed: never; `CharState().flags.classOffered`),
  one at a time; Options → Guide → Automation → "Offer class quests". Since
  0.3.7 it waits for one level below the chain's first quest's level
  (`ClassQuests.QUEST_MARGIN`; the accept's compiled `qlvl`), not for the
  game's first offer 3-5 levels earlier; the guide list opens it from its
  gate as before. Since #3925 (Fitz, 2026-11-24: a hand-written list, no
  gear scoring) only the chains worth an alert are offered
  (`ClassQuests.Prompted`): the hand-written `data/codex/class-quests.json`
  names for every Class guide why it is alerted for (`spell`, `ability`,
  `mount`, `key`, `unlock`, or `worth`: an item chain on the hand-picked
  worth-it list, such as the Whirlwind Axe) or that it is `optional` (every
  other chain that gives only items, experience or reputation, such as the
  Enchanted Gold Bloodrobe). `classquests build` writes the optional ones
  into `Core/ClassQuestList.lua`: their guide ids and the quests only they
  take, each a space-separated string (`OptionalGuide(id)`,
  `OptionalQuest(q)`: about 4 KiB at login, held to the core's budget).
  An optional chain is never offered, has no level-up heads-up and no class
  card outside its own guide, is never a leveling guide's feeder, and is
  listed in the guide menu's optional class quests with its reward named; a
  guide the list does not name (a community pack's) is alerted for as before.
- **Conditions checked during play.** A step with `when` (format 4;
  GUIDE_FORMAT, "Conditions checked during play") applies only while every
  predicate holds (`Own.whenFails`, `Own.predicateHolds`): the level, quests
  in the log, ready to turn in, handed in or available (an accept's own
  test: level, `pre`/`preAll` through `missingPre`, `closedBy`), the money
  held (`Compat.GetMoney`, copper), an item count in the bags, the zone or subzone text, the bind location (place
  names as the area's name in the client's language, `Compat.GetAreaName`,
  else as written), the dungeons the player runs
  (`Engine.DungeonChosen(map)`: the answer for that dungeon, `CharState().dungeons[map]`
  true or false through `Engine.ChooseDungeon(map, answer)`, else the setting `behavior.dungeons`,
  Skip by default; with "ask" a `when dungeon` step holds while it has work now, `Own.whenFails` and
  `Own.dungeonPending`; a predicate without `map` never holds, nor one of a city dungeon of the other
  faction, whatever the answers: `Engine.EnemyCityDungeon(map or Codex key)`, Ragefire Chasm and the Ruins
  of Lordaeron the Horde's, The Hall of Thanes and the Stockade the Alliance's, which also keeps such a
  dungeon out of `Engine.ChooseDungeon`'s Run, `Engine.GuideDungeons`, the hub's For your level
  (`Dungeons.EnemyCapital`) and the dungeon heads-up (`UI.DungeonToast.Candidates`); none holds while `ns.dungeonRoute` is off),
  Polestar's gear advice on an item (`Own.isUpgrade`: `Gear.IsUpgrade`,
  counted as an upgrade when the advice is off or cannot judge the item), a
  profession's rank (`Compat.GetSkillRank` by skill line, else by name; not
  learned is 0), and an item or spell on cooldown (`Own.onCooldown`: longer
  than the global cooldown and not run out; it times an update for when it
  ends, and `BAG_UPDATE_COOLDOWN`/`SPELL_UPDATE_COOLDOWN` update once a guide
  has asked), whether the character knows a spell (`Compat.IsSpellKnown`,
  else `Compat.IsPlayerSpell`; `SPELLS_CHANGED` updates), whether it knows a
  flight path (`taxi`, format 10: `Own.fpKnown`, as for a `getfp` goal: the
  node in `CharState().flags.taxi`, else the name among the flight maps
  opened; learning one updates), a standing with a faction (`rep`:
  `Own.standingAtLeast`, by faction id, with points inside the standing; a
  faction not met is below every standing), an aura on the player (`buff`:
  `Compat.PlayerHasAura`; while the client refuses to say, neither `buff` nor
  `!buff` holds), whether an item is worn (`equipped`:
  `Compat.IsItemEquipped`) or the character is indoors (`indoors`:
  `Compat.IsIndoors`; `ZONE_CHANGED_INDOORS` and `MINIMAP_UPDATE_ZOOM`
  update while a tab's guide asks, `Own.asks`), neither holding either way while the client cannot say, and the
  player's
  answer at a group quest (`Own.groupAnswer`:
  `CharState().groupQuests[q]`, "do" or "skip", set by `Engine.AnswerGroup`
  from the guide window's banner or Options, Discovery, Group quests; the
  banner's "Skip it" offers its undo there for 20 seconds, `AnswerGroup(q,
  nil)`, which asks again, #2404;
  `Engine.GroupQuests` lists a character's; a quest not answered takes
  `behavior.groupQuests`, "do" or "skip" for all of them, or "ask", none,
  re-evaluated on `SETTING_CHANGED`; Options, Guide, Automation, "Group
  quests", shown while `GroupQuests` lists one). An unanswered `group` predicate
  holds and `stepDone` is false while `Own.groupPending` names its quest (not
  on an along step), so the route waits at the step; `Engine.GroupQuestion`
  gives the banner the quest, and `Own.wantsFrom` keeps automation off it. `stepApplies` reads them, so such a step counts as one
  for other characters while they fail, and a turn-in whose only accept sits
  there goes with it (`orphaned`). When the route moves past a step
  (`latchPassed`), its outcome is stored per character (`Own.latchWhen`): a
  `when` that held in `CharState().when[guideId][step]`, one that failed as
  a skip in `CharState().skipped`, read from then on (`Own.whenHolds`): a
  step passed because its condition failed never comes back when the
  condition changes, one that applied stays applied, and `Unskip` brings a
  wrongly stored step back (storing it as held). A failure that can still
  turn while the guide lasts (`Own.mayComeTrue`: `level>=N`/`level>N`, or
  `onquest`/`complete`/`turnedin` of a quest the guide still takes or that
  waits for a level; never a step with `group` or `dungeon` in its `when`) is
  not stored: the step waits in `Own.whenPending` (session, per guide table,
  worked out again from the placement) and comes back if the route reaches it
  again; once it holds behind the live step, `Own.settlePending` (after
  `computeCurrent` in `evaluateLoaded`) stores it as skipped instead of
  letting it pull the route back, notes its quests' work behind the player
  where nothing ahead works them (`Own.noteBehind`: the "Still to do" row and
  While you're here), and leaves a level-gated step's accepts waiting
  (`Own.waitsOf`); the guide's end stores the rest (`Own.endPending`, from
  `Own.noteEnd` and the completion). Nothing is stored before
  `QUEST_LOG_UPDATE` (`logReady`; the log lags `PLAYER_LOGIN`):
  `Own.latchCaughtUp` stores the steps passed meanwhile once it can. A step
  stored as skipped can leave out work after it (the prerequisite it handed
  in no longer comes, `Own.coming`), so `evaluateLoaded` works the live step
  out again in the same evaluation, storing what that passes in turn, until
  nothing more is stored: the route never rests on a step left with nothing
  to do until some event comes.
  `ResetProgress` forgets them; a pack update moves them with the steps
  (`Own.remap`). The live state they read already re-evaluates the guide
  (quest log, `BAG_UPDATE_DELAYED`, zone changes, `PLAYER_LEVEL_UP`,
  `PLAYER_XP_UPDATE`, `HEARTHSTONE_BOUND`, `PLAYER_MONEY`, `GEAR_UPDATED`), and `Engine.ChooseDungeon`
  asks for an update itself. A bag change re-evaluates only when an item
  count or worn state Polestar has read (`Compat.GetItemCount`,
  `Compat.IsItemEquipped`) reads differently now (`Compat.ItemsChanged`,
  `Own.bagsChanged`), or once a guide has asked for a `when upgrade` verdict
  (`Own.upgradeAsked`, which reads the bags as a whole; the bags' own
  `GEAR_UPDATED` waits for it too): an item no step reads, looted, sold or
  moved, costs no evaluation (`perf-bag-eval.rs`). A `level` predicate with `frac`
  (`when level>=12.5`) compares the level plus the share of it done
  (XP / XPMax) with `n + frac`.
- **Along the way.** A step with `along` (format 4; GUIDE_FORMAT, "Along
  the way") counts as done (`stepDone`), so the route passes over it and
  latches it like any passed step (a `when` on it is stored then). While the
  live step is past it, it applies and was not skipped, `Own.alongListed`
  holds and `Engine.GetAlong` lists its open goals (status `active`), until
  they are done or, with `along = "<label>"`, until the live step reaches
  the step labelled so (`Own.marksOf`: labels and along steps per guide).
  Their statuses are in the step signature, so progress fires
  `STEP_UPDATED`. `Engine.AimAlong` sets `aim` to such a goal: `findWaypoint`
  leads there (`waypointOf` with the goal's own step) while it is listed and
  open, and a step change keeps it. When the current goal is a `turnin` of
  a quest that is not ready while listed along steps hold its work
  (`Own.alongWork`: goals past their label kept by `Own.alongHeld`, #853),
  `findWaypoint` leads to the nearest of those with a place
  (`Own.alongAim`) instead, until the quest is ready; that turn-in's goal
  view has `pinOpen = "along"`. The guide window lists them under "Then:"
  ("Along the way", `fillAlong`, at most six rows, not in compact mode);
  "Then:" and Up next skip along steps (`GetStepView(i).along`).
- **Pinned quests** (#644). The player pins a quest of the log as along the
  way (`Engine.PinQuest`, from the window menu's step entries `GF.PinItems`
  and the quest log's `MENU_QUEST_MAP_LOG_TITLE` menu); pins are per
  character (`CharState().pinnedQuests`, quest id -> true) and a quest
  turned in drops its pin (`Own.pinList`). While the quest is in the log
  with a line open, `Engine.GetAlong` lists one goal per open line after
  the along steps (`Own.pinGoals`): the guide's first open objective goal
  bound to that line (`Own.objectiveLine`), else one built from the quest
  database (`Own.pinBuild`: its mob, item or object at that one's spawns on
  the player's map, else the map with most, as `spots`; without a record,
  the log's label by the line's type) at step `Own.PIN_STEP` (0), goal
  `quest * 100 + line`. Each listed goal view carries `step`, and
  `Engine.AlongGoal(step, goal)` returns its goal: `AimAlong` accepts it
  (`Own.pinListed`), and the map's goal marks and spawn areas (Nav/Layers)
  and the target button (QoL/Buttons `TargetNames`) take the Along the way
  goals after the step's. Their statuses are in the step signature. A
  `turnin` at or after the current step of a pinned quest whose lines are
  open has `pinOpen` (true) in its goal view: its row and its Up next line
  show in the warning colour and say so ("along": the same, without
  "Pinned").
- **Ticked objectives** (#1135). A quest objective goal (kill, collect,
  interact or use with `quest`) the player ticked by hand
  (`Engine.ToggleGoal`, `"tick"` in `CharState().manual`) is done for the
  route, which moves on, but never for its quest: while the game still
  counts it open and the quest is in the log not ready (`Own.tickedOpen`),
  the quest's `turnin` keeps its step (it still blocks) yet takes no focus
  (`stepGroups` counts it as held), so the arrow does not lead to the
  ender; its goal view has `pinOpen = "ticked"` and the window says to
  finish the objectives first.
- **Shared quest supplies.** When several held quests require the same
  item, `Own.sharedCollect` compares the bag count once with the sum of
  their payments. Repeated goals for one quest count once. A skipped quest
  or an optional collect (including one the player skipped) adds nothing.
  The step view shows one required row per item. Paying a quest updates
  both sides: three lungs spent on one bloodmage are no longer in the bags,
  and those three are no longer owed.
- **Background goals** (#1135; GUIDE_FORMAT, "Background goals"). A
  `background` along step is compiled as the along step it is: the
  `background` line only drives the lint (a finish step before the
  hand-in) and the writer.
- **Dynamic Questing (While you're here).** While the player works the live step, an open
  objective of a later step whose quest is already in the log, close by,
  becomes a line under the step, up to `HERE_SHOW` (3) at once
  (`Engine.GetWhileHereList`, nearest first, `Engine.GetWhileHere` its
  first: each the goal view of its later step with `step`, `here` = "work" |
  "turnin", `left`, `yards` and `hereText`, "Kill Kobold Vermin, 2 more";
  `Engine.AimWhileHere(i)` and `Engine.DismissWhileHere(i)` take the line's
  place in the list, 1 by default). Work gated by `when group` is offered remotely only
  after **Do**, even if the character already carries the quest. Changing the answer to
  **Skip** or back to **Ask** withdraws it; the live route still asks at the step itself.
  `Own.hereBuild` builds the
  candidates (`Own.hereAll`, route order) the frame after an `evaluate`
  (`Own.hereLater`, so a step change's frame holds only the evaluation and
  what it announces) and only when something
  changed them (`Own.hereDirty`: a step change of the active tab, another
  guide, the quest log, the level, a new zone, group answers, the `behavior.whileHere*`
  settings): the open kill, collect, interact and use goals with a place on
  the player's continent, and the placed `complete` goals (no escort) of
  quests the guide gives none of those (#2484: /sit by Eleanor's campfire for
  The Great Outdoors, read as "Complete <quest>: <the goal's note>"), whatever zone map it is on, in every step of the
  loaded guide after the live step (a trip away and back, a flight or a hearth
  in between change nothing; never another tab's guide or the next guide; Fitz,
  0.3.6: no zone of the guide stops it), each for a quest in the log and not ready, for
  the character (`stepApplies`, `goalApplies`), not skipped, not shown
  already (an open goal for the same objective in a listed along step,
  background goals included, `Own.hereShown`, or a pinned quest: Along the
  way lists them; a later along step not listed yet counts like any step),
  not an objective the live step works itself, with mobs (a spot's `lvl`,
  else the goal's) at most `HERE_MOBS_ABOVE` (1) level over the player
  (Fitz's rule: never send a solo player at mobs 2 or more levels above
  them; a quest carried for later is not offered back at a camp 2 over as
  the route passes it), whatever is left (no size cap: the
  player is there already). One objective is one line however many steps
  hold it (`Own.hereGroups`, by `Own.hereKey`: the quest's objective `oi`,
  else the item collected or the mob killed; Fitz, 0.3.6: Raptor Horns read
  three times, from steps 21, 34 and 45): each step's copy stays a candidate
  with its own places, in one group (`e.group`); only one shows, measured to
  the nearest copy (`Own.hereNearest` hands the line over, its serial kept),
  its row naming the earliest step (the view's `firstStep`, `later` from it);
  a dismiss or an expiry is for the whole group. If two quests in a later
  step share a creature for kills or drops and the next few steps offer the
  other quest, `Own.waitForHuntPartner` defers the hunt invitation until
  that pickup. A single shared source defers the whole goal by creature ID.
  For a goal with multiple sources, a camp with explicit source IDs waits
  when every source shares work. Where those IDs are missing, a camp can
  wait if the other objective places a shared creature in an overlapping
  area on the same map. A mixed-source goal placed at a point uses
  `HERE_HUNT_POINT` (10 yards) for this overlap check. The candidate's
  `wait` field records the waiting camps of a goal with spawn areas.
  `Own.hereDistance` suppresses the line when its selected camp is waiting.
  It does not defer a live goal, discard incidental loot, or wait for a
  quest already held, paid, declined or unavailable.
  A hand-in or a pick-up keeps only its first step. With `behavior.whileHereTurnins`, a later
  `turnin` of a ready quest counts too, weighed by what it costs rather than
  by its distance (a hand-in is a short walk to one NPC and a click): its
  detour (`Own.hereDetour`, on every poll: the seconds of extra walking to
  visit the NPC and go on to where the waypoint leads, against going there
  straight; straight lines `HERE_WINDING` (1.25, Nav's `WALK_DETOUR`) times
  longer at `HERE_SPEED`, as the router counts open ground; headed nowhere
  or to another continent, there and back) at most
  `behavior.whileHereTurninSeconds` (0 to 60, 20 by default, Options'
  "Hand-ins: how far out of your way", apart from "How close"; 0: in town
  only), or any detour for an NPC within `HERE_TOWN` (100) yards while the
  player rests in a town (`IsResting`: an inn's or a city's rest area, the
  same town); never past `HERE_FAR` (250) yards, however little the detour.
  It shows once the walk confirms it (`Own.hereTurninOk`, in
  `Own.hereMayShow`): not on another floor (the goal's `z` against Nav's
  walking floor, more than `HERE_FLOOR` (8) yards apart: Undercity's
  levels, a Thunder Bluff rise), in town a walk at most `HERE_WALK` times
  the straight line, else the router's detour (`Nav.EstimateTravel` there,
  on to the waypoint, less the waypoint straight from here) within the
  seconds: an NPC across a river is minutes out of the way. One turned away
  (`Own.hereWalked`) is weighed again `HERE_RECHECK` (15) s on, after
  `HERE_REPICK` yards moved, at another waypoint or a new setting, never
  quiet for the zone. It goes once out of town with its detour past
  `HERE_CLEAR` times the seconds and `HERE_SLACK` (10) more, or past
  `HERE_CLEAR` times `HERE_FAR`. One the route walks to about now is left
  to the guide (`Own.hereSoon`, by walking since 0.3.7, no longer "the next
  2 steps": the Dynamic Questing audits counted 27 hand-ins held back while
  the route walked 150 yd and more away first): following the open goals
  with a place from the live step on, in order, the route gets to the
  hand-in's own step or an open goal at the same NPC or object with every
  place on the way within `HERE_SOON_NEAR` (100) yards of the NPC, at most
  `HERE_SOON_SECONDS` (60) of walking between them, within
  `HERE_SOON_STEPS` (8) steps; a place further out or on another continent,
  or an open `level`, `fly`, `hearth`, `wait` or `die` goal with no place
  (`HERE_SOON_AWAY`), leads away first. The guide sends the player there in
  a moment, unless the player stands
  at the NPC: within `HERE_AT` (30) yards a hand-in shows whatever its step
  or detour (0.3.5's reach; with the seconds above 0 or in town), and stays
  while there (`Own.hereAt`); a "soon" one goes past `HERE_CLEAR` times
  `HERE_AT`. Fitz on 0.3.6 walked past Seer Graytongue with Rites of the
  Earthmother ready while the guide sent him 411 yd north to Grull and
  then back to the Seer: the route led away, so the hand-in is no "soon"
  one. A hand-in whose NPC the route comes back to in its next `AHEAD` (5)
  steps is the whole visit there when every open goal of that step is a
  hand-in ready now or an accept there that may be taken now
  (`Own.hereVisit`, `Own.aheadOk`, below): one line "Hand in X to Y, then
  take A, B: saves a trip back", its seconds raised by the trip back it
  saves (`visit.credit`: the route's walk from its last place before that
  step to the NPC and on to the first place after it, less the walk that
  skips the NPC; straight lines `HERE_WINDING` longer at `HERE_SPEED`; not
  with the seconds at 0). When waiting costs XP (`Own.hereXpLoss`: at the
  guide's hand-in the character will be more levels over the quest than now,
  past the 5 that keep its full reward, `Levels.Share`; that level from the
  guide's `level` goals on the way and, with the Codex, `Levels.ForGuide`
  of the steps between, `Own.herePlanned`), it may be `HERE_XP` (2) times
  the seconds out of the way.
  Accepts ahead (`Own.aheadWants`, Automation): at an NPC's window,
  auto-accept also takes an accept of that NPC (`npc`) in any later step of
  the loaded guide for the character, so the route need not come back; the
  goal then reads done, the live step and the arrow stay. Only when
  `Own.aheadOk`: the step and goal apply and are not skipped, no unanswered
  group question in the step, no `optional` accept, a `group` (elite,
  dungeon) one only after the player said "do", the quest not skipped,
  closed, dropped by an `abandon` of the guide, below its `minLevel` or more
  than `HERE_ABOVE` (2) levels over the character (`qlvl`: the quest's own
  level alone makes no camp dangerous, so it keeps the wider margin), the log keeping
  `LOG_SPARE` (2) slots free (`Own.logRoom`, of `Compat.GetLogCap`: Forever's
  client answers 0 to `GetMaxNumQuestsCanAccept`, and its log holds 40), and
  a timed quest (`limit`) only in the route's next `AHEAD` (5) steps and when
  the route's walk from the NPC to its hand-in (open goals with a place in
  order, `GOAL_SECONDS` (10) each) fits `LIMIT_SHARE` (0.6) of its time
  (`Own.aheadLimitOk`; no hand-in in the guide or one on another continent:
  not taken). The same check runs on the window the game opens after a
  hand-in (a follow-up: Thork's The Disruption Ends after Disrupt the
  Attacks). Each quest a gossip, greeting or quest window offers that
  auto-accept leaves gets a debug-log line saying why (`Engine.AcceptRefusal`).
  Pick-ups (Fitz on 0.3.6, walking past Thork with The Disruption Ends open
  since Disrupt the Attacks went in earlier): with
  `behavior.whileHereTurnins`, whatever the auto-accept setting, such an
  accept whose prerequisites are done (`Own.READY_NONE`) and whose
  quest-log parent, if it has one, is in the log (and not handed in on the
  same visit) is a line of its own, kind "take": "Take X from Y: saves a trip
  back", weighed as a hand-in (the same seconds, town, `HERE_FAR`,
  `Own.hereSoon` and walk rules), one per quest and none an NPC's whole visit
  names, at most `HERE_TAKES` (2) of the `HERE_SHOW` lines. Where the data
  has no such link, an earlier required hand-in at the same object in that
  step goes first (A Way In before Master of Disguise at the Syndicate
  Footlocker, the Pyrewood Dead Drop's payments after their letters). Timed
  pickups stay with the guide, and so does an accept whose own step's `when`
  does not hold (Old Habits' Tattered Spellbook, `when onquest 465,474`,
  #1705). Clicked, the arrow points at
  the NPC; with auto-accept on, talking to them takes it (`Own.hereWants`
  "take"); taken, the line goes. A turn-in (`QUEST_TURNED_IN`) builds the
  candidates again, so the follow-up comes up where the player stands.
  Lines of the route's next `AHEAD` steps (`near`) rank and list before
  those further on, which read "Step N, later in this guide".
  The guides after the loaded one (`Own.laterGuides`): for a quest the loaded
  guide does not take, both look on into the guides the route plays next
  (each guide's `next` as the hand-off takes it, `routeNext`: the route
  chosen there, the only option for the character, or the recommended one
  with "always recommended"; never past a choice still to make), while that
  guide's `levels` start at most `HERE_ABOVE` (2) over the character
  (`Guides.Levels` for their faction; `NEXT_MAX` (8) guides at most).
  Auto-accept takes the first such guide's accept at the NPC
  (`Own.laterWants`) and says so in chat ("Took <quest> now for <guide>,
  later on your route: this saves a trip back.", Automation through
  `Engine.LaterAcceptGuide`; the loaded guide's accepts stay silent), and the
  line shows it at its giver (`Own.hereNext`, step `Own.NEXT_STEP`, after the
  loaded guide's lines, its sub-line "For <guide>, later on your route."),
  under the same guards read in that guide
  (`Own.laterOk` through `Own.inGuide`, which runs a check with that guide
  as the loaded one: its steps for the character, skips, `when`), never a
  timed quest, and not one an `abandon` drops on the way there (the loaded
  guide's or a guide's before it). The debug log names the guide when it
  declines ("timed (<guide> step N)", "<guide> starts at level N"). Its
  accept reads done when the route gets there (in the log), and the route
  plan has the quest handed in later, so it is no quest off the route.
  A build reads the goals on the player's continent: `Own.hereGoalsOn`
  indexes each guide's goals with a quest and a place by continent once
  (weak per guide; again `HERE_INDEX_RETRY` (10) s on while a goal's map is
  not known yet).
  Flight paths passed (0.3.7, Fitz; `behavior.whileHereFlights`, on by
  default, Options' "Flight paths you pass"): a friendly flight master
  (`Nav.UnknownTaxiOn`: the travel data's nodes on the player's continent
  for the character's faction or neutral, and its class, that Nav does not
  know, once a flight map has opened on that continent for the character,
  `flags.taxiSeen`, below; on another, none: one not known there may have
  been learnt before Polestar ran, #1795) within the
  radius is a line of its own, kind "flight": "Learn the flight path at
  Thelsamar" (the node's name in the client's language before the comma),
  under it the later step whose `getfp` learns it ("Step 25"), else "Flight
  path"; a click leads the arrow there (the waypoint's step is `FLY_STEP`,
  -2, which no guide step has). One at a time, after the quest lines (it
  joins only while fewer than `HERE_SHOW` show), measured to the flight
  master as an objective is (`HERE_RADIAL`: the radius, `HERE_CLEAR`, the
  walk check), with the lines' dismiss, expiry and blocks; not while a timed
  quest's clock runs. Candidates: `Own.hereFly` (`Own.hereFlyBuild`, with
  each build), each travel-data node's goal (at the node's own world point)
  and entry kept while the node is (`Own.hereFlyOf`, weak by node), so a
  dismiss holds across builds. Learning it (the flight map, "New flight path
  discovered": Nav marks the node known, a build
  follows) ends the line and ticks the guide's later `getfp` goal for that
  flight master (`Own.fpKnown`), as an early pick-up does; the live step stays.
  Gathering spots (0.4.0; `behavior.whileHereGather`, off by default,
  Options' "Gathering spots"; `Core/Gather.lua` with the data of
  `Core/GatherData.lua`, `node tools/polestar.js profession gathering spots`:
  each herb, ore and fishing pool kind's spawns, points within 40 yd one spot,
  and the skill it asks): within the radius, a spot where a node the character
  gathers at its skill (Herbalism, Mining, Fishing) can spawn is a line of kind
  "gather" after the quest lines and a flight master's, one at a time, with a
  flight path line's rules: "Peacebloom can grow here" ("can spawn here" for a
  vein or a pool), under it the profession and the skill ("Herbalism 50"); the
  waypoint's step is `GATHER_STEP`, -3. A spot is where a node can spawn, never
  a promise one is up: the line reads "Peacebloom is up here" only while the
  Interact Key picks an object of its kind (`PLAYER_SOFT_INTERACT_CHANGED`, the
  GameObject GUID's entry id: `Gather.UpNow`), and its view carries `tracking`
  (the panel's "Tracking is on" chip) while the minimap tracks that
  profession's nodes (`C_Minimap.GetTrackingInfo`, Find Herbs 2383, Find
  Minerals 2580); Polestar never changes the tracking nor the Interact Key's
  settings. Candidates: one per kind with spots on the continent
  (`Own.hereGather`, `Own.hereGatherOf` kept across builds: a dismiss mutes the
  kind around here, twice for the zone); its goal, a `gather` of its own (no
  guide step holds it and no goal state ends it; the arrow, on a click, says
  what the line says), moves to the spot its line shows. A spot the walk check
  turns away stays away for the zone stay
  (`Own.hereGatherBad`). The spots of a continent are decoded the first time
  the option asks for them there (only the kinds the character gathers, in
  200 yd cells; `GATHER_CHANGED` after a skill opens or closes a kind), and
  `Gather.Nearest` measures only the cells within the radius, allocation-free.
  Sell and repair before heading out (0.4.0, #2344, an idea of Caliber's;
  `behavior.whileHereVendors`, on by default, Options' "Sell and repair
  reminders"): when the route heads out (a live step with an open `fly` or
  `hearth` goal, whose arrow may lead to the flight master in town; else the
  waypoint `VENDOR_OUT` (250) yards past the merchant or on another
  continent) and the bags are nearly full
  (fewer free slots, QoL's `Space.Count` of the bags that take any item, than
  `behavior.whileHereSellSlots`, 4 by default, 0 to 16, or than the distinct
  items the open `collect` goals of the live step and the route's next
  `AHEAD` steps want that the bags hold none of) or the gear is worn (an
  equipped piece, `GetInventoryItemDurability`, under
  `behavior.whileHereRepairPercent`, 30% by default, 0 to 90, 0: never), the
  nearest friendly merchant or repairer on the way is a line of its own, kind
  "sell" or "repair": "Sell before heading out: 3 free slots", "Repair before
  heading out: gear at 22%", under it the NPC and their title; with both
  needed, the repairer's line says both ("Repair and sell before heading out:
  gear at 22%, 3 free slots") and no sell line comes beside it. The places are
  Nav/Nearby.lua's (`Nearby.PlacesOn`: the Codex's vendors without the
  trainers, its repairers, the character's side or both, outside instances;
  the Codex loads only once a reminder is needed and never in combat,
  `PLAYER_REGEN_ENABLED` asks again); the nearest within `HERE_FAR` in a
  straight line, picked again each `HERE_REPICK` yards, is weighed as a
  hand-in (`Own.hereIn`: `behavior.whileHereTurninSeconds` out of the way, any
  detour in the town the player rests in; the walk check), after the quest
  lines and before a flight master's and a gathering spot's, with the lines'
  blocks, dismiss and expiry. Once per visit and kind: once its line shows, or
  the player opens a merchant's window (`MERCHANT_SHOW`; the repair kind only
  at a merchant who repairs, `CanMerchantRepair`), that kind waits until the
  player has been `VENDOR_AWAY` (400) yards from there
  (`Own.hereVendorSpent`), so a dismiss holds for the visit; none comes while
  a merchant's window is open, and none when the route's own next steps sell
  (an open `vendor` goal). A click leads the arrow to the NPC ("Sell at Brog
  Hamfist"; the waypoint's step is `VENDOR_STEP`, -4, its goal index the
  kind's: 1 repair, 2 sell); sold or repaired, the line goes and the arrow
  returns to the guide. The needs are read with each build, which
  `BAG_UPDATE_DELAYED` asks for when the selling need flips or a line says the
  free slots, and `UPDATE_INVENTORY_DURABILITY` when the repair need flips (a
  shown repair line takes the new share without one); the poll allocates
  nothing. Their glyphs (`icon-sell`, `icon-repair`, tools/media/ui.js) draw
  the game's own signs for them, the merchant's tied coin bag and the
  repairer's anvil, with a coin and a hammer.
  The arrival poll measures at most `HERE_MAX` of them (`Own.hereList`): all
  when that many fit, else the nearest (`Own.herePick`, again each
  `HERE_REPICK` yards the player moves). It (`Own.hereTick`, allocation-free:
  cached world points, no tables, a message only when the shown distance
  moves by `HERE_STEP`) measures from the player, wherever the live step's
  target is: of those within `behavior.whileHereRadius` yards of the centre
  of a place the target spawns (`Spots.dist`, never an area's edge: a zone-wide
  area's edge was in reach while its spot, where the arrow leads, was 393 yd
  off; once aimed, the spot the arrow leads to, so the row and the arrow say
  the same yards) at the player's level (every spot, `alt` ones included: Fitz
  stood among Zhevra Runners in an alternative camp 33 yd off while the
  nearest picked spot was 94 yd away), or with one of their mobs in sight
  (`Own.hereSaw`: a nameplate, the target, the mouseover for `HERE_MOUSE`
  s; the goal's `npc`, its named drop source and, with the quest database
  loaded, every creature that drops its item, `Own.hereNpcsOf`; it counts as
  `HERE_SEEN` yards and skips the walk check), the one whose target spawns in
  the fewest places on the map (`places`, its spots with the alternatives;
  a point counts 1), then the nearest, ranks first; while fewer than
  `HERE_SHOW` lines show, the best in reach join in that order (with all
  shown, the poll measures only them; each keeps its own time, distance and
  dismiss). The rows read nearest first: a new one takes its place by
  distance, and a row moves up past the one above it only once `HERE_ORDER`
  (30) yards nearer, so rows do not jump. The ranking picks which show, so a pool or camp
  wins over mobs found all over the zone, after one budgeted walk check
  (`Own.hereMayShow`: not on a boat, and `Nav.EstimateTravel` at most
  `HERE_WALK` times the straight line); it goes past `HERE_CLEAR` times that
  radius (at most `HERE_CLEAR_MAX`, 600 yd; the radius is 180 by default, 60
  to 400), once done, after `HERE_SECONDS` out of reach while still inside
  that clear distance (in reach, a spawn area near or one of its mobs in
  sight, it never expires: Fitz went AFK among the Zhevra Runners and the
  line went), or on `Engine.DismissWhileHere`.
  Nothing appears, and nothing goes by distance or time, during a fight. A
  dismissed line is muted (`Own.hereMuted`): it may come again once
  `HERE_MUTE` (2 minutes) have passed and the player has been
  `HERE_DISMISS_AWAY` (100) yards from where they stood when dismissing it,
  then in its reach anywhere, the same spawn area too (the Fungal Spores grow at one pool).
  Dismissed a second time in the zone stay it stays quiet for the
  rest of it (`Own.hereStrikes`, `Own.hereQuiet`; all emptied when
  `GetRealZoneText` changes). An expired one comes again once in reach,
  `HERE_AGAIN` s on at the earliest (`Own.hereAgain`). Never in an instance, on a taxi,
  while a Hearthstone or Astral Recall is cast, or while the live step
  escorts (`Own.hereBlocked`): there the lines shown
  hide and wait (`Own.hereHeld`; nothing new, nothing goes or counts as
  left), and back they show as they were, their time starting anew, with no
  chime or ping (their `appeared` unchanged). With a quest timer running
  (not ready, not failed) only the timed quest's own lines come; the others
  wait parked as they were (`Own.herePark`) and show again, in their places
  by distance, once the clock stops (`Own.hereUnpark`). A timed quest's line
  (`Own.hereTimed`: `Compat.QuestTimers`, or Quests/Timed.lua's clock for a
  delivery the client does not report) ranks before every other
  (`Own.hereBefore`).
  The line never takes
  the arrow: `Engine.AimWhileHere` sets `aim` to its goal (`findWaypoint`
  leads there while it shows, a step change keeps it), and when the line
  goes `aim` is cleared and the arrow returns to the guide. Messages:
  `WHILE_HERE_CHANGED` (a line came, its count changed, it went) and
  `WHILE_HERE_MOVED(yards, i)`. The window draws them between the step's goals and
  "Then:" (`GF.FillHere`, in every mode and style), the toast says it with the window hidden
  (UI/WhileHere.lua), and a line that appears (a new `appeared`, a line
  coming back too, whichever row it takes) plays a soft chime, "star twinkle"
  (`behavior.whileHereSound`, `Media/Sounds/while-here.ogg`, our own
  synthesized file, `tools/sounds/while-here-chime.py`, on the SFX channel, at least 5 s apart so several at once chime once; a line already up never chimes again). Nav/Layers
  draws each line's mark and spawn areas in the accent on both surfaces (layers
  `nav.here`, an edge layer, and `nav.hereAreas`; a hand-in line no mark, only its NPC's spawn areas, the circle
  of one who walks about, #3019) until the arrow leads
  there; each mark carries its line's `appeared` as its Pins `ping`, so it
  pings once on the minimap as the line appears. The quest item button falls back to its item
  (QoL/Buttons `ChooseQuestItem`). The target button names the lines' kill
  and collect mobs after the step's own mobs (or alone), one from each line
  nearest first, the arrow's line first (QoL/Buttons `TargetNames` with
  `here`; #1441). On a step whose goals are NPCs they come after the NPCs
  while the player is within `behavior.whileHereRadius` of one of them, and
  before the NPCs farther off (`npcSpots`/`npcsFar`; #1623); a check each
  second re-orders them as the player crosses the radius, and each name takes
  its own kind's mark and ping. Clicking a line with an NPC, such as a
  pick-up, hand-in or flight master, puts that NPC first on the target
  button. The step's own NPCs still go behind the lines' mobs when far away.
  The step key, while it targets or has nothing else to do, takes the same
  names alone (`HereNames`) after the step's own,
  as many as fit its macro, and on an NPC goal after or before the NPC the
  same way (`StepAction`; `behavior.whileHereStepKey`, on by default; #1316,
  #1623). Both macros change only out of combat (`QoL.Secure`). An item keeps the step key, including the
  first line's item that `ChooseQuestItem` falls back to (its `use` item or
  its quest's log item). Done early, the later step is done or shorter
  when the route gets there, as any objective done ahead.
- **Timed quests** (Quests/Timed.lua, 0.3.6). While a timer runs, its quest's
  open goals in the window (card, full and compact, and the While-here
  rows: `UI.GoalLine`, `UI.HereText`) end in "M:SS left" after an hourglass,
  warning colour under `Timed.WARN` (120 s), danger under `Timed.DANGER`
  (60); `QUEST_TIMER` each second repaints them (`GF.TimerTick`). The clock
  is `Compat.QuestTimers` (the old `GetQuestTimers` with
  `GetQuestIndexForTimer`, else `C_QuestLog.GetTimeAllowed` total less
  elapsed, ready quests included: the hand-in is timed too), else the
  accept's server time plus the `limit` of the guide's accept, else of the
  quest database (`QuestDB.TimeLimit`: Polestar_QuestDB's 20th quest field,
  quests.json's `limit`; 0.3.7) (`CharState().timedAccepts`); each deadline only moves earlier. A chat line
  and a Master-channel sound at 5 and 1 minutes left and when the quest
  fails (`qol.questTimerAlerts`); the shown step's turn-in of the quest (else
  its last goal of it) carries "The way to X takes about N min, longer than
  the time left" when `Nav.EstimateTravel` to the route's hand-in says so
  (every `Timed.READ_EVERY` s). An open accept with a `limit` says "Timed:
  N min once accepted" (`UI.GoalSubline`). The arrow shows the same
  countdown between its distance and its label (`Arrow.SyncTimer` on
  `QUEST_TIMER` and a new target): its target's quest's (the Engine
  waypoint's `quest`), else the timer that ends first (a flight or walk on
  the way to a hand-in has no quest). A failed quest (`C_QuestLog.IsFailed`)
  loses its countdown at once (`Timed.Countdown`; goals the Engine greys,
  `lost`, never carry one); the Engine's "failed: abandon it and take it
  again" and the failure alert say the same thing. A running timer whose
  hand-in the active guide does not make from the live step on (0.3.7:
  Apothecary Zamah on the Barrens route) opens the While-here panel with a
  row of its own above the others (`Timed.OffRoute`, `GF.FillHere`):
  "<quest>  M:SS left", under it "<zone> ~N min · this guide doesn't go
  there" (the Codex ender's nearest spawn, `Lookup.QuestEnd`;
  `Nav.EstimateTravel` each `Timed.READ_EVERY` s; danger colour when longer
  than the time left); the panel's label reads "Timed quest" when no other
  row shows. A click points the arrow there (`Timed.AimOff`: `Nav.SetTarget`
  with the spawn's `z`), a right-click hides it until the timer ends
  (`Timed.MuteOff`). In combat such rows never come or go (`GF.offs` is
  kept; `PLAYER_REGEN_ENABLED` catches up). The hand-in pulled forward
  (0.3.8, plan 3F-C7): each reading also takes the way straight to every
  running timer's hand-in on the route (`Timed.Way`), whichever step is
  shown, and with the quest ready to hand in, when the route's own way there
  (`Engine.RouteSeconds`: the open goals from the live step on, in order,
  straight lines `HERE_WINDING` longer at `HERE_SPEED`, `GOAL_SECONDS` each;
  one on another continent or leading away counts as forever) gets in after
  the timer and the way straight there still makes it, the hand-in is pulled
  (`Timed.Pulling`, `Timed.Pulled`: its step and goal): the Engine's arrow
  leads to it ahead of the live step's errands (`Own.timedAim`, after a
  lost quest's and the party's, before the step's goals; the player's own
  choice wins), the live step stays, and the panel opens with the quest's
  row, "<NPC> ~N min · go now, the route gets there too late". A right-click
  lets the route be (`Timed.MuteOff`: no pull, the arrow back to the step);
  `TIMED_PULL` when a pull starts or ends (the Engine evaluates again).
- **Jumps.** A step with `skipto` (format 5; GUIDE_FORMAT, "Jumps") is
  checked when `computeCurrent` reaches it as the first open step, once the
  quest log can be read (`logReady`): `Own.jump` takes the first jump whose
  predicate holds (`Own.predicateHolds`) and saves the step and every step
  before the labelled one as `"jump"` in `CharState().skipped` (a skip already
  there stays), and `computeCurrent` goes on from there. A step done before
  the route reaches it never jumps, nor does any once the player went into
  its block (`Own.jumpEntered`: a step before it with a jump to the same
  label done, or quest work of theirs done in one up to it; a save from a
  release without the jump). `Unskip`, and `Goto` on a jumped step with
  `skipto`, mark it in `CharState().when` (`Own.keep`), so it takes no second
  jump. A `done` predicate (`Own.labelDone`) holds when the labelled step
  applies, is not skipped and its goals are done (`Own.goalsDone`, which is
  `stepDone` without the along pass).
- **Unavailable quests.** An `accept` whose `closedBy` names a quest that is
  in the log or done is unavailable before any visit (reason `"closed"`,
  "No longer offered: you took <quest>"): a breadcrumb whose follow-up is
  taken, or one version of an exclusive chain when another was taken. An
  `accept` that lacks a prerequisite the route no longer brings is
  unavailable before any visit too (reason `"pre"`, "Requires <quest>
  first"): one of `preAll`, or of `pre` when none of those is done, that is
  not done and that this guide does not still turn in (issue #70: Jorn
  Skyseer at the Crossroads needs The Angry Scytheclaws, the end of Sergra's
  chain in the previous Barrens guide). "Still turns in" is a `turnin` of
  that quest anywhere in the guide, before the accept or after it, that is
  not optional, applies to the character, is not in a skipped step, not
  skipped or ticked itself, and not unavailable in turn (followed down the
  chain of prerequisites, at most 8 deep): that prerequisite is the route's
  own business, so a chain the guide does later (or one lint warns about,
  taken before its prerequisite is handed in) keeps its accept, and its
  giver's window decides as below. So does a prerequisite whose goals in the
  guide are all for other characters (`only`): another race's or class's
  version of the chain, whose own the data does not list (the paladin
  charger's Emphasis on Sacrifice names the Human's Lord Grayson
  Shadowbreaker, not the Dwarf's). So does one the guide does not turn in
  for the character that the player holds, unless they skipped it, when a
  step of the guide for the character stands at an NPC or object the Codex
  says takes it in (or the Codex cannot say): another giver's version of a
  breadcrumb the guide takes elsewhere, handed in at the same NPC (a Tauren
  Shaman's Call of Water from Thunder Bluff where the Barrens takes
  Orgrimmar's: Islen's next part stays open, not "Requires Call of Water
  first", #1372). A held prerequisite the route never takes the player to
  hand in marks its follow-up "Hand in X to <ender> first" (a Night Elf in
  Darkshore holding Washed Ashore, whose steps there are for the other
  races), and so does one still in the log whose hand-in step the player
  skipped ("Requires X first" stays for a quest not in the log, or one
  skipped with Skip this quest); the catch-up plan (below) may put a cheap
  local hand-in of it in,
  and never leaves such a follow-up out. A child quest's `accept` (`parent`: Valik,
  offered only while Infiltration is in the log, #1661) is closed for good
  the same way once its parent is handed in (reason `"closed"`, "Only
  before <parent> is handed in"), and marked `"pre"` ("Only with <parent>
  in your quest log") while the parent is not in the log and the guide no
  longer brings it (the same "still turns in" test). Prerequisites the data lacks (issue #51)
  mark nothing in advance; the giver's window covers them. The mark is live:
  it does not hold the step, the focus or the arrow, and it goes the moment
  the prerequisite is done (the guide then goes back to it), not
  on an unrelated turn-in. Every guide stands on its own (#1353): where
  the missing quest is given by an earlier guide of the route (a fresh start
  at the guide's level, a skipped guide, an older route order), the guide's
  steps are planned for the character (`Own.withFeeders`: each time a tab
  opens it afresh, a route hands over to it or a reworked tab follows the
  log, and once for the saved tabs at the first `QUEST_LOG_UPDATE`; planned
  from the guide as registered). `Own.feederPlan` follows each such accept
  to the quest it lacks that the guide does not bring, then down that
  quest's chain in the guides leading here (`next` or a route choice, back
  8 guides; a quest in the log needs no pickup). A chain goes in when it
  opens an accept that is not grey, all its places are in the guide's own
  zones, and, done before the first accept it opens, it costs at most 5
  minutes (`Own.feedCost`: a straight-run detour there and back from the
  nearest place the guide and the feeder steps already in go before that
  accept, plus 90 s per objective); its source steps, with its goals only,
  go after the guide's nearest step before that accept. A feeder step
  keeps the source step's `when` conditions: a bag requirement still
  gates the pickup or payment. If two chains share a visit, the first
  occurrence pulls forward the other chain's unpaid work before the
  shared hand-in; the visit itself appears only once. Every other such
  accept is left out with all of its quest's goals, and a step left with no
  quest goal goes (`Own.rebuilt`: a new guide table in the registry,
  `Guides.Replace`, with `feeders`, `hidden`, `fromBase`, baked legs kept
  where the way in is unchanged). An optional class chain's accept
  (`Own.optionalClass`: a class quest `Core/ClassQuestList.lua` lists
  optional, #3925) is never worth a feeder and is left out the same way; a
  quest of the chain in the log keeps its hand-in (the chain under way
  stays). A missing quest no guide leading here
  gives is a gap of the route and keeps its "Requires" line. A hand-in of a
  quest the player carries unfinished, which the guide never works (its work
  is in an earlier guide: Fire Taboo's flint, #2871; Panther Mastery's
  panthers, #2792), is planned the same way (`Own.workChains`): that quest's
  work goals from the guides leading here, never their accept or hand-in, go
  before the hand-in under the same zone and 5-minute rules; one that cannot
  go in leaves the guide as it is. Nothing shows in
  the guide window; the report names the planned steps (`[feeder from <id>
  step N]`) and the quests left out (`[hidden: needs <quest> from <guide>]`).
  `Own.feedGaps` checks each insertion in source order against both ends of
  the route leg. A flight can bring the player to a feeder at its destination.
  A goal on neither map needs a measured detour within the same time limit;
  an unknown distance never justifies inserting it at the start of the guide.
  `checkShape` carries saved check-offs and skips to the new step numbers; a
  feeder step the player skips keeps its quests out of later plans
  (`CharState().feedSkips`). A giver's window that offers the quest (this
  session) beats the data: no mark in advance after that. Beyond
  that, when a gossip/greeting/detail window opens on an `accept` goal's NPC
  (any tab's current step) and the quest is neither offered, listed as active
  by that window (just accepted: the window refreshes before the quest log),
  in the log, nor
  completed, the Engine marks that accept unavailable for the session when
  the data gives a reason: `"level"` (below minLevel) or `"pre"` (a `pre`
  quest not done, title given, or a child quest's `parent` not in the log,
  "Only with <parent> in your quest log", a mark that goes once the parent
  is taken). A refusal the data does not explain is never
  a skip (Fitz, #741: a giver the server lacks would otherwise take the quest
  and its later steps out of the guide): the accept stays open, the focus and
  the arrow stay on that giver, and its view's `noticeText` reads "Not
  offered by <giver>? Report it with /polestar" (`Own.notListed`, for the
  session, until that giver's window lists the quest or it is taken; never
  saved). From a gossip window with a chat option (`Compat.GossipHasChat`:
  an option whose icon is not the goods, training, bind or flight one) it
  reads "Not in <giver>'s quest list: try a chat option, or report it with
  /polestar if none offers it": the quest can sit behind that option (Sovik
  gives Chief Engineer Scooty only from his, #1762), and the quest's detail
  window opened from it clears the line. The player can still skip it (Skip
  this quest). Nor is a refusal
  while the missing prerequisite is in the log ready to hand in
  (`Own.preReady`): the window shows before the hand-in that opens the quest
  (Regthar Deathgate offers Verog the Dervish once Kolkar Leaders is in,
  #998), so nothing is marked or reported. A detail window
  says nothing about the NPC's other
  quests when it opens within 30 s of that NPC's gossip/greeting list, reward
  panel or turn-in (the quest picked from the list, or the follow-up the
  client pops after a turn-in), or when an item starts it. An unavailable
  accept and the goals of that quest in the
  guide (objectives, complete, turnin) count as skipped, so the guide moves on
  instead of stalling. The session marks clear on level-up and on any quest
  turn-in (either can open a quest whose prerequisite the data lacks). In
  steps a tab has moved past, a mark clears only once the data says the
  quest is open (level reached, prerequisites done: the guide goes back to
  it) and otherwise stays with its reason brought up to date. Every mark goes
  for the quest itself when it is accepted, when its giver's window offers it
  (also from a later step: the guide then goes back to it, the player
  standing at that giver) or lists it as active. No mark is saved across a
  logout. The view carries `unavailable = reason` and `unavailableText`.
  When such marks move the guide past a step during play, the Engine fires
  `STEP_SKIPPED`; the guide window's banner then reads "Skipped <quest>  ·
  <reason>" (one line per quest) until the step changes again, it is
  dismissed, or 20 seconds pass. With the window hidden it goes to chat
  instead. Passed while the player looks at another step (Prev, Next,
  Goto), it waits for their return to the live step (`Own.skipQueue`), so no
  quest is passed over unsaid. Placement at load never fires it.
- **Quests past by their chain** (#2461). A quest counts as done (Engine's
  `questDone`: its accept, objectives and hand-in, and as a prerequisite) when
  it is handed in, or when a later quest of its chain is in the log or done
  (`Own.chainPast`): the loaded quest database's follow-ups of it
  (`QuestDB.FollowUps`, transitively) that this character can take (faction,
  race, class) and that need it, in `preAll` or as a one-of `pre` naming no
  other quest this character can take. So a chain taken early (Betrayed in
  Orgrimmar, carried on to Ag'tor before the guide's step) never holds the
  route. Without the database loaded nothing is inferred (it is never loaded
  for this). The follow-up lists are kept per quest (`Own.laterOf`), the
  answer once per quest per evaluation.
- **Quests the player skipped** (`Engine.SkipQuest`, a quest's line
  right-clicked in the guide window: Skip this quest): saved per character
  by quest id (`skippedQuests`), so in every guide. Until the quest is done,
  each of its goals (accept, objectives, turn-in) has the unavailable mark
  `"skipped"` ("You skipped this quest"), even with the quest in the log, so
  its steps pass and the automation neither takes nor hands it in
  (`WantsQuest`). Its follow-ups go with it, their prerequisite no longer
  coming (`Own.preBlocked`), here and in the guides after. The other quests
  of the step stay. Done anyway, the quest counts as done and its follow-ups
  come back. The window's banner (`PLAYER_SKIPPED_QUEST`), the accept's Undo
  or a right-click on the line bring it back (`SkipQuest(questID, false)`).
  A follow-up left out because of such a skip carries `skippedWith` in its
  goal view: the title of the quest the player skipped, directly or down the
  chain (`Own.skipRoot`: the skipped quest, or a step the player skipped
  that held its accept or turn-in; a step with a `when` does not count, its
  failed condition being stored as a skip too). Before any skip,
  `Engine.SkipLoses` names what it would take with it: it sets the skip in
  the saved state, lists the open accepts that are no longer open, and puts
  the state back, with nothing evaluated or fired (the guide window's Skip
  button and the Skip this quest menu item: "Skipping also skips: …").
  After a skip, a guide that is no leveling guide (`Own.everyStep`: a class
  quest, a dungeon, a profession…) with no live step whose undo would open a
  later step (`Engine.SkippedOut`: the first step skipped by hand, not a
  `when` or `skipto` one, whose skip left out the steps that follow from it)
  is not complete: no `GUIDE_COMPLETED` and no hand-off, "started" in the
  guide list, and the window says the rest follows from the skipped step,
  with Undo the skip (`Engine.Unskip`) and Choose a guide; taking that
  step's quests by hand brings the rest back too (#1372). A leveling guide
  skipped to its end finishes, hands off and asks as before. With no step
  open, the guide menu's Skip this step is off and `/polestar skip` says
  there is nothing to skip.
- **Quests that leave the log** after the route has passed their accept
  (abandoned, failed): the live step does not jump back to the giver
  unasked. A quest that left the log this session (`QUEST_REMOVED`, until it
  is taken again: `Own.removed`) whose open accept would pull the live step
  back is held (`Own.holdLost`, saved per character and guide as
  `lostQuests[guideId][questID] = the live step`): its accepts before that
  step read done, so the step stays. While it is held, the quest's other
  goals (kills, collects, its turn-in: `Own.lostGoal`) read as skipped in the
  step views without being skipped: greyed, saying the quest is not in the
  log, never the current goal, the focus, a map pin or the arrow's; the step
  still waits on them. On the live step the arrow leads back to the giver
  instead (`Own.lostAim`: its first accept that applies before the held
  step), where Go back for it would take the route (#1365). The guide
  window's banner asks, and is
  answered rather than dismissed: Go back for it (`AnswerLost(q, "back")`,
  the route returns to the giver) or Skip it and what follows (`"skip"`,
  `SkipQuest`, with its usual undo). Setting `behavior.lostQuests` ("ask",
  the default; "back"; "skip": Options, Guide, Automation, "When you abandon
  a guide quest") gives that answer at once instead of holding: "back"
  holds nothing, "skip" marks the quest skipped, and either is said in chat
  (`Own.lostSaid`; a skip also fires `PLAYER_SKIPPED_QUEST` for its undo).
  Choosing an always answer answers a question already up. Taking the
  quest again, finishing it
  or skipping it otherwise forgets the hold (`Own.pruneLost`). A step the
  player brings back (Unskip, Goto) asks nothing unless its quest left the
  log.
- **Quests kept for a later guide** (#3390: the Booty Bay quests the
  Stranglethorn guide takes for the next one's Wild Shore stop). One
  abandoned while the route still hands it in (`RoutePlan.StillHandsIn`) is
  noted on `QUEST_REMOVED` (`heldLeft[questID]`, per character). Once the
  loaded guide hands it in ahead without taking it itself, it is held and
  asked about as above (`Own.retakeAsk`; titled from its hand-in), its goals
  staying the guide's meanwhile (`orphaned` leaves a held quest's goals
  alone); `behavior.lostQuests` answers it at once too. Go back for it waits
  it as a level wait does (`levelWaits`, from the nearest accept in the
  guides leading here: `Own.retake`) and plans the guide again, so the
  carried accept goes in where the route passes its giver
  (`Own.carryChains`). Auto-accept takes a quest the loaded guide hands in
  and does not take itself at its giver (`Own.retakeWants`, in
  `Engine.WantsQuest`), one the player never had too: its goals apply again
  and the route comes back for them. While carried, the quest log's and the
  tracker's titles say "kept for <guide>" (`Quests/KeptFor.lua`,
  `RoutePlan.KeptFor`), and so does its While-you're-here line (`keptFor`
  after its step; a stranded hand-in's line says it in place of "Handed in
  later on the route").
- **Quests that failed in the log** (an escort lost, a timer run out, an
  event's NPC killed: `Compat.IsQuestFailed`, C_QuestLog.IsFailed, which
  Forever answers: the Recorder's `fail` events) can't be done until they
  are abandoned and taken again. Their goals other than the accept read as
  lost (`Own.lostGoal` via `Own.failedQuest`): greyed with "<quest> failed:
  abandon it and take it again", never the current goal, the focus, a map
  pin, the arrow's or a While-you're-here line; the step still waits on
  them. Other open work of the step leads; with none, the arrow leads to the
  quest's giver (`Own.failedAim`: its accept nearest before the step).
  Abandoning it (`Own.wasFailed`) sends the route back to the giver without
  asking, whatever `behavior.lostQuests` says, with the chat line.
- **Room in the quest log** (`Core/RoutePlan.lua`; nothing is ever
  abandoned for the player). `RoutePlan.Unneeded()` lists the log's quests
  no open route hands in (`GetTurnIn` status `missed`, `skipped`
  or `unplanned`) and the grey ones it doesn't hand in in this chapter
  (status `grey`, which also replaces those three: `Compat.IsQuestTrivial`
  on `Compat.GetQuestLevel`, the client's `GetQuestDifficultyLevel`, at the
  character's level; a grey quest the route hands in later in this chapter
  stays, still worth its reward or its chain; one a later chapter hands in
  stays unless that chapter leaves it out too: `Engine.GreyLeftOut`, Skip
  grey quests on and nothing on its chain needing it, and every guide down
  that chain loaded, so an unknown need keeps it), or nil while the plan
  cannot say (no guide, a route choice to make, a guide not loaded). A quest
  the route's quest work marks `carriedTo` a later guide (the compiler's,
  GUIDE_FORMAT.md "Quests carried to a later guide") is status `later` at
  that guide even where the plan cannot reach it, never `unplanned`.
  `GetTurnIn` asks the active tab's route first; a quest it doesn't hand in
  ahead is status `other` (`via` that route's status) when another open
  tab's route hands it in (`Engine.TabLiveSteps`: each tab's guide and live
  step), or when it is a page quest of a dungeon whose pick-up or hand-in
  guide is open in a tab (`dungeon`: what `Dungeons.HandinPlan` turns in
  after the run; read only while the dungeon data is loaded). So a
  dungeon's pick-up guide in the active tab never lists the dungeon's
  quests or the leveling guide's (#1830). When no tab has that dungeon's
  hand-in guide open, only its pick-up guide, the result carries
  `pickupOnly`: the status stays `other` (so `Unneeded()` never offers it),
  but `Carried()` lists it, and `Describe` and the "While you're here" line
  say the route ahead doesn't hand it in. With no route handing it in, a
  choice to make leaves a quest that any option uses undecided; a quest that
  none of the options uses is unplanned. A guide that has yet to load can
  still make the answer unknown. Otherwise the status is a passed or
  skipped hand-in's, the leveling routes' first. The routes are built when
  asked and kept until a tab, guide, route choice or pack changes.
  `RoutePlan.LogOverflow()` is
  `{ take, free, drop }` when the live step's open accepts outnumber the
  free slots (`Compat.GetLogCap`: the client's `GetMaxNumQuestsCanAccept`,
  else Forever's 40): `drop` names enough quests to make room, the unneeded
  ones first, then the ones handed in last, never one of the live step's,
  and each once.
  The guide window's banner says so on the live step ("Quest log full …",
  dismissed per step) and its Make room opens `UI/QuestRoom.lua`
  (`/polestar questlog`, `SHOW_QUEST_ROOM`; also the guide window menu's
  "Clean up quest log (N)", shown while `Unneeded()` lists any, and the
  button under Questing > Quests > Tooltips and quest log): the unneeded
  quests, each with its reason and
  an Abandon button that asks through the game's own confirmation
  (`Compat.AskAbandonQuest`: `C_QuestLog.SetSelectedQuest`,
  `SetAbandonQuest`, then the `ABANDON_QUEST` popup).
- **Finished quests you're still carrying** (jaff's report).
  `RoutePlan.Carried()` lists the log's finished quests (ready to hand in)
  no open route hands in (`missed`, `skipped`, `unplanned`: never a later
  guide's `carriedTo` quest nor another tab's or open dungeon's `other`,
  except a dungeon `other` with `pickupOnly`, whose pick-up guide hands
  nothing in),
  each with whether it is grey and what it gives now (the Codex's XP times
  `Levels.Share`); `RoutePlan.Ender(q)` is the Codex ender of the
  character's side nearest the player (`Lookup.QuestEnd`). The guide
  window's "Still to do" list gives them one row, "N finished quests to hand
  in elsewhere (X XP)" (with the quests an update left behind, both off with
  `guideWindow.stillToDo`, Guide window > Parts > Still to do; #3303; the
  row alone also off with `guideWindow.questLogNotices`, Guide window > Parts
  > Quest log notices; #4112). Clicking the row lists those same quests. From
  Make room, "Finished quests you're still carrying (N)" opens the full
  list instead. Both views show who takes each quest and where, and offer
  Abandon for a grey quest. Guide me opens the shared guide for every ready
  quest in the log, even without a selected route (Lookup planner kind
  `carried`, `lookup/carried/log`; see "Completed quests across the quest
  log"). While you're here lists nearby off-route hand-ins too
  (Engine `Own.hereStranded`, after `Own.hereGroups`): a finished quest no
  step of the loaded guide from the live one on hands in, whose ender
  stands on the player's map, is a hand-in line
  at step `Own.STRAND_STEP` (-2) with its built goal (`Own.strandGoal`,
  cached per map), measured like a later step's hand-in and ranked after the
  route's next steps, its sub-line and tooltip saying why (`hereSub`,
  `hereTip`). Auto turn-in hands one in only when an open tab's guide hands
  that quest in at any step (`Own.openGuidesHandIn`, #2918); one no open
  guide has is left to the player. A held quest that is not finished and
  that no step from the live one on works or hands in (one taken off the
  route, #2652) gets a work line per open quest-log line, after the stranded
  hand-ins (`Own.hereOffRoute`, step `Own.OFF_STEP` (-4), `g` = quest × 100 +
  line): its goal built from the quest database (`Own.objectiveGoal`, as a
  pinned quest's: its mob, its item's best dropper or its object) when that
  places it on the player's map, cached per map, only while the database is
  loaded, with the stranded sub-lines.
- **Missable quests** (`Core/Closes.lua`, setting `behavior.warnClosing`,
  default off). `Closes.For(q, title)` lists what taking `q` closes for good
  for this character: the guide accepts whose `closedBy` names `q`, across
  every shown guide (indexed once, rebuilt on `GUIDES_REGISTERED` and
  `PACKS_CHANGED`), and, with the quest database loaded, the quests whose
  `excl` lists `q` (`QuestDB.ClosedBy`; `excl` is one-way for about one link
  in fifteen, so it is read from the closed quest's side). Left out: quests
  done or in the log, an accept whose guide is not for this character
  (`Guides.GuideMatches`: faction, race, class), the accept's `only` or the
  database's faction, race and class not matching, a quest one of its own
  `closedBy`/`excl` already closed,
  and other versions of `q` (the same title). `Closes.Missed(q, title, npc)`
  drops from that list what leaves nothing to miss at NPC `npc`: a quest
  handed in to that NPC (the accept's `endNpcs`, else the database's finish:
  a breadcrumb to where the player stands) or worth no XP (`xp` 0). On
  `QUEST_DETAIL` (not a quest the game accepted itself) with anything left,
  the setting prints "Taking <quest> closes <quests> for good. Decline to
  keep it, or click Accept to skip it.", each closed quest with what its
  guide accept tells (its giver, the distance to the giver's point on this
  continent, its XP at the player's level), and Automation leaves that
  accept to the player; with nothing left it says nothing and holds nothing.
- **What a quest unlocks** (`Core/Unlocks.lua`, the guide window's quest
  tooltips). `Unlocks.For(q)` lists `q`'s follow-ups for this character: the
  guide accepts whose `pre`/`preAll` names `q`, across every shown guide
  (indexed once with each quest's accepts and turn-ins, rebuilt on
  `GUIDES_REGISTERED` and `PACKS_CHANGED`), then, with the quest database
  loaded, the quests whose `pre`/`preAll` lists `q` (`QuestDB.FollowUps`,
  read from the follow-up's side, built on the first ask). Left out: quests
  done or in the log, and ones the character can never take (as in
  `Closes.For`). Each names its giver when someone other than `q`'s ender
  gives it. `q`'s chain is walked back while each prerequisite is the only
  one and carries on to the next quest, and on while the quest carried on to
  has the last as its only prerequisite; a quest carries on to its only
  follow-up, or at a branch to the only one with its own title (a series'
  next part: The Defias Brotherhood part 6 also opens Red Silk Bandanas).
  Found whole (a first quest needing nothing, a last opening nothing, three
  quests or more), the next part leads the list, numbered ("part 2 of 7"),
  and the chain's last quest follows with its reward (a guide's turn-in
  `rewards`, else the Codex's when Lookup has it loaded; a tooltip never
  loads it). A branch it cannot follow stops the count.
- **Not yet available.** A Class guide (`category = "Class"`) the character
  has not played (no step skipped, no goal ticked, none of its quests in the
  log or done) whose opening, the first step for this character with an
  accept or a `level` goal, waits on them (a `level` goal above their level,
  or accepts none of which they can take yet: the lowest `minLevel`, else a
  missing `pre`/`preAll`) holds at that step without placing: no waypoint, no
  unavailable marks moving it on, never complete. `Engine.StartGate(id)`
  gives the gate from the guide's data (no table kept by hand); the guide
  window shows "Available from level N" (or "Not available yet" and the
  quest to finish first) with who starts it, in place of the step, and the
  guide menu's row dims with "From level N". Next still looks at the steps.
  The gate is part of the step signature, so a level-up or turn-in that opens
  it re-renders the window and the guide starts by itself. Leveling and other
  guides are unchanged.
- **Another race's starting zone** (Fitz, 2026-10-30). A character may follow
  another race's start of their own faction (`Guides.OtherStart`: a Leveling
  guide from level 1 with `races` they are not, their faction, their class;
  the one exception to `Guides.GuideMatches`, and no other race-locked guide
  is one). Polestar does not guide them there: while the player is outside the
  guide's `zone` and nothing of it is played (as above), `Engine.AwayStart(id)`
  gives `{ races, zone, zoneName }` and the guide window shows "Another race's
  starting zone" with where to make their own way to and that the class
  trainer may be elsewhere, in place of the live step, with no waypoint; it
  is part of the step signature, so arriving re-renders the window and lifts
  it, and once a quest of it is taken it does not come back. In such a guide
  a goal whose quest the character can never take (the quest database's race,
  class or faction: the Human class letters for a Night Elf Warrior, the Night
  Elf druids' Body and Heart for a Skyborne druid) does not apply, like
  another class's (`Own.barred`, in `goalApplies` and the orphaned turn-in
  check; without the database those goals stay). So do the goals that only
  serve such quests: in a step whose quest goals are all barred, the travel
  and item goals without a quest (`Own.SERVES`: goto, fly, use, enter, hearth,
  kill, collect, interact, talk, level, cast), so the Moonkin Stone step's
  flight to Auberdine and its Cenarion Moondust go with Body and Heart; a
  step with one quest the character can take keeps all its goals, and a goal
  that stands alone (train, vendor, getfp, sethome) stays. Steps for
  the guide's race only (`only Human`) never applied. No class steps are made
  for classes the guide's race does not play. Its `next` hand-off is unchanged:
  the shared route it leads to fits every race of the faction.
- **Farm spots.** `collect <item> xN nearest` (no quest) compiles `candidates` of
  farm spots `{ map, x, y, f, faction, npcName, lvl = { min, max }, rate, spawns }`
  (clustered item droppers; `faction` is zone safety; `rate` is the items a
  looted kill yields; no `npc`). Among the spots the character's faction may
  use, the Engine drops those whose weakest mobs (`lvl.min`) are 2+ levels
  above the player (`Own.TOO_HIGH`, the route rule; Polestar 0.4.4, #3661),
  unless every spot is: then it keeps them all and ranks the smallest level
  gap first. Spots rank (after the continent tier, as for other candidates)
  by travel seconds plus farm seconds `missing / (rate * killsPerMinute) * 60`,
  where `missing` is `count` minus the items in the bags (at least 1) and
  killsPerMinute, from the middle mob level, is 1.0 for 1+ levels above, 1.5
  for 0 to -4, 2.0 below that, 2.5 for grey, scaled by `min(1, spawns / 8)`
  (missing `rate` = 1, missing `spawns` = 8): mobs at or below the player
  farm faster, then the denser camps and better rates, then the nearer. The
  pick is made again on zone changes and level-ups (`Own.onContextEvent`); a
  subzone or indoor change on the same map within 50 yd of where the last one
  re-picked does not (a doorway's events, #5019), though the step is still
  evaluated on it. A
  goal with a usable spot always has a target; the view carries the chosen
  spot's `map`, `x`, `y`, `f`, `npcName`, `lvl` and `alternatives`, and, for
  an open goal with items still missing, `farm` (`Own.farmView`): `kills`
  (missing / rate, rounded up), `minutes` (the farm seconds), `above` (levels
  the weakest mobs are above the player, when they are), `second` (the
  next spot of the ranking on another map, else the next one: `npcName`,
  `map`, `lvl`), `levels` (the `gather levels` of a material the Auction
  House sells) and `market` (it sells there). The guide window adds them to
  the farm line (`UI.FarmLine`: "1 level above you: careful", or "No farm at
  your level: 3 levels above you"; "about 60 kills, 25 min"; "or Riverpaw
  Gnoll (Westfall)"). A farm over `UI.FARM_LONG` (60) minutes is no plan to
  send a player on: the line says "Most of it drops as you level 15–30 · or
  the Auction House" instead of its kills, minutes and second spot.
  `CycleCandidate` walks the ranking.

#### Steps the character has

Some steps are not the character's (#942, Fitz; `Own.hiddenStep`): an
`along` step, whose goals read under "Along the way" of the steps after it,
a step whose `only` leaves out the character's class, race or faction,
or every goal's `only` does (the Druids' Moonglade steps for a Mage), and a
step whose only goals for them are `hearth` (0.3.3, Fitz; `Own.hearthOnly`):
hearthing is no step of its own, the route passes over it like an along
step (`stepDone`), and the arrow's route to the next step's work takes the
Hearthstone when it pays (see the travel planner's long-haul rule).
`sethome` stays a step, and so does a hearth beside another goal. Such a
step does not exist for them: Next, Prev and Goto never land on it
(`Own.lookable`), it has no number, it counts in no progress, and nothing
explains it; a view of it saved before (`CharState().pins`) opens on the
next step they can look at. `Engine.StepNumber(i)` gives step i's number as
the player counts it (a hidden step reads as the next shown step's number,
with `hidden` true) and `Engine.StepTotal()` how many they see
(`Own.numbersOf`, per guide, character and dungeon answers). Every place that
shows a step number uses them; the bug report adds the guide's own index
("Step 7 of 33 (guide step 9)"). A step that depends on what the player does
(`when`) is theirs: it keeps its number and says why it does not apply now
(`Own.stepWhy`). The one exception is a dungeon's (`Own.dungeonHidden`): a
`when dungeon` step of a dungeon the character skips, or a `when !dungeon`
step of one they run, cannot apply for that answer and has no number either,
so a character on Skip (the default) counts the solo route's steps; the
numbers are counted again on every answer (`Own.dungeonGen`).

#### Flight steps and the travel route

A travel step holds, for the character, nothing open but gotos and a `fly`
(a flight step: the walk to a flight master and the flight) or gotos alone
(a walk): it is a way to the work after it (#1191, #1212; `Own.transitKind`).
With the travel planner leading on Polestar's own arrow (`nav.travel` and
`nav.arrow` on, not TomTom's arrow, not handed off; `Own.plannerFlies`) and the flight's end
a node the character knows (`Nav.GetTaxiNode`, `Nav.GetKnownTaxiNodes`):

- a flight step's arrow leads to the flight's end (`Own.flyAim`) and the
  window marks the flight, so the route flies there in one flight from the
  flight master that reaches it soonest, not via the one the step names;
- a travel step passes (`stepDone`, `Own.flightOn`) when the next open step
  after it, past walks on the same continent, is another flight step: the
  stop between holds nothing left for the character (its work done, skipped,
  unavailable or for other characters), so the route flies on directly;
- a flight step whose next open step is work is judged once when the route
  reaches it (`Own.flightJudged`, never on a taxi): it passes, with the walks
  between, when `Nav.EstimateTravel` reaches that work at least
  `Own.FLY_MARGIN` (60 s) or `Own.FLY_SHARE` (10%) sooner than landing at
  the flight's end first (a nearer flight path the character knows, or a stop
  whose own work is behind them). The verdict holds until the character
  learns a flight path (`Own.flyVerdicts`).

A walk passes too, whatever comes after it, when the stop it leads to holds
nothing for the character (#1596; `stepDone`, `Own.stopEmpty`; planner leading,
quest log read): their own steps after it that are written with work (a
hand-in, a flight path, training) are, up to their next travel step, all done,
skipped or not applying now (a false `when`, a flight path known). A skipped
step counts like one that does not apply: passing a stop stores the `when` that
failed there as a skip (`Own.latchWhen`), so the stop reads the same on the
next evaluation and after a reload. Open optional work (a riding trainer) keeps
the stop. Steps for other classes or races, and steps of notes alone, are no
stop: a walk followed only by those holds (it is the way on), as does one with
no travel step after its stop (the guide's end).
Standing in Camp Taurajo with nothing to do in Thunder Bluff, Ashenvale &
Thousand Needles' walk up to Thunder Bluff passes and The Tear of the Moons
leads; the 'Fly to Camp Taurajo' step reads done there, so no flight follows
for `Own.flightOn`.

A walk to a boat or zeppelin passes when the player is already across
(#1971, #1978; `stepDone`, `Own.alreadyAcross`; quest log read, planner on or
off): the walk's last goto lies on another continent than the step the route
goes on to after it (`Own.travelOnto`), and the player stands on that step's
continent. Thousand Needles & Desolace opens at the Undercity's zeppelin to
Orgrimmar, where the previous guide ends; a player who loads it at Freewind
Post goes straight to Orgrimmar instead of to the Undercity's tower and back.
Along one continent (#1983, `Own.pastDock`), a walk that ends at a crossing's
dock passes when both the player and the next step's work lie nearer the
crossing's far end than the dock. A walk-in portal counts by its mouth, its
far end being where it lands (#3906): the portal takes the player before the
walk's goto is reached, so Tanaris's "Portal to Darnassus" passes once the
player is in Darnassus.

With the planner off the other steps hold as written. `forge guide lint`
reports a flight to a stop with nothing to do followed by another flight
(`check_flight_hops`, a house rule).

A travel step the planner passed (`Own.flightOn`, a verdict), or a walk the
player was already across (`Own.alreadyAcross`), stays passed once
the route moves beyond it: its gotos and flight are latched like any travel
goal the route passes (`latchPassed`), so the landing never reopens it. Before
that (#1768), landing at the flight's end left nothing to fly on to, the walk
before it read open again and the arrow sent the player back (Camp Taurajo to
Thunder Bluff's rise, then the flight to Camp Taurajo again).

#### Travel steps defer to the planner

A travel step says where to get to and the planner picks how (#3922,
0.4.4). Run time only: the guides, the compiled steps and the legacy step
map are as written, so no step moves. With the planner leading
(`Own.plannerFlies`):

- a flight's landing is its `node`, else the node of its town serving the
  character's faction (`Own.flyNodeId`, `Nav.FindTaxiNode`): a flight for
  both factions to a town with one flight master per side (Mount Hyjal's
  "Fly to Everlook") carries no node and had no arrow before;
- a walk that ends at a boat's, zeppelin's or tram's end or a portal's mouth
  (`Own.DOCK_REACH`) leads to the far end of that crossing nearest the work
  after it (`Own.crossEnd`, `Own.crossAim`), when that end is nearer the work
  than the dock; arriving on that side by any way passes it, as above;
- the live step's title and its travel row read the route's way
  (`Own.travelWay`): the first leg that is not a walk ("Hearth to Everlook",
  "Take the boat to Auberdine"), then a second ride ("..., then fly to X") or
  a walk of `Own.WAY_WALK` (60 s) or more ("..., then ride to X"); only roads:
  "Ride to X". `ROUTE_CHANGED` redraws the step when it changes;
- the travel waypoint carries `keepHearth` (`Own.keepHearth`), which the
  planner takes as `noHearth`, when the character's steps after it, up to
  the next `sethome` (this guide, then the next one; at most
  `Own.KEEP_STEPS`, 60), hold a `hearth` goal, or, for a step whose end is
  more than `Own.KEEP_NEAR` (400 yd) from the bound inn, work by that inn:
  the route comes back there and wants the Hearthstone then.

Planner off, TomTom's arrow or a hand-off: the step leads as written, except that a flight to a landing the
character never learned leads there as travel ("Go to") when the way is handed to Shortest Path Forever too, as
with Polestar's arrow on or off (#4192): the hand-off then plans its own way to the landing (`Own.travelsToLanding`).

#### Steps of places only are vias

In a leveling guide the compiler writes a step whose goals, notes aside, are only gotos, a flight or `enter` with
`via = true` (#4467; `markVias` in tools/lib/dsl/resolve.js, `mark_vias` in forge-guide's resolve.rs), unless a
`keep <kind> <reason>` line keeps it (`keep = "<kind>"`; docs/GUIDE_FORMAT.md, "Steps of places only"), or it is in
the guide's trailing run of such steps (no step of work or kept step after it: the guide's end, which stays as
written). The step keeps its index. The Engine:

- treats a via step as no step of its own (`Own.hiddenStep`: no number, no progress share, paging never lands on
  it), done as the route reaches it (`stepDoneLive`, like an along step), so the live step is the next one and a
  saved pin or view on it moves on; a via step's `skipto` jump is taken as the route reaches it, and a `done
  <label>` on one holds once the route is past it (`Own.labelDone`);
- reads the run of via steps right before the live step as its vias (`Own.viasOf`; each via's place is its last
  goto or `enter`, or the flight's landing by `Own.flyNodeId`), and `findWaypoint` puts the arrow on the first
  one still ahead (`Own.viaAim` → `Nav.ViaPick` in Nav/Travel.lua). `Nav.ViaJudge` calls a via reached within
  `VIA_REACH` (40 yd) on its floor (`VIA_FLOOR`, 8 yd, when both heights are known: a via on a mesa is not reached
  from the ground below), passed when the player is nearer the work than it is or going by it is more than
  `VIA_DETOUR` (1.5) times the straight way. A detour via (by its place in the route: from the via before, going by
  it is more than `VIA_DETOUR` times the way straight to the work; the way round a cliff) is never judged by the
  straight line: only reaching it, or the work itself, ends it. With the planner on, `Travel.ViaFaster` drops the
  vias when `Nav.EstimateTravel` straight to the work (class teleports, the Hearthstone, flights, boats) beats the
  way by the via (a detour via: the straight walk) by more than `VIA_DETOUR` and `VIA_SLACK` (30 s); one estimate a
  refresh at most (the Engine asks again while the verdict is pending), reused while the player stays within
  `VIA_MOVE` (100 yd). What was reached or passed stays done while the step is live (`Own.viaGone`), so the arrow
  never swings back to a via at the edge of a verdict. The waypoint carries `via` (the via step), its height,
  `detour`, `work` (the live step's own waypoint) and `rest` (the yards from the via on to the work); its label is
  the work's. Nav never chimes or shows "arrived" for it: reaching it on its floor fires `NAV_VIA_REACHED` from
  the frame's own check and the Engine aims on (`Own.viaReachedAt`); the arrival poll checks it too
  (`Own.viaTick`). The arrow's yards count on to the work (`Nav.Sample` adds `rest` off a routed leg);
- titles the live step "<title> · <zone>" while its work is in another zone and it has vias, used or not
  (`Own.carriedWhere`), with `travel`, the planner's way to it (`Own.travelWay`), as the line under the header
  (GuideFrame's `Why` line when there is no `why`);
- passes a kept step of places only once the step it leads to is done (`Own.keepPassed`), as `Own.stopEmpty`
  passes an empty stop with the planner on.

Planner off or TomTom's arrow: a via is a plain waypoint (the place checks only), passed on arrival.

#### Focus: one person at a time

A step's goals form **groups**, walked in authored order: a goal joins the
current group when it has the same "who", else starts a new one. "Who" is the
goal's NPC (`npc`, or the chosen candidate's for smart goals) or object
(`object`) for accept, turnin, talk, train, vendor, sethome, getfp, learn,
buy and interact goals; every other goal (goto, kill, collect, use, complete,
explore, level, skill, craft, rep, achieve, note, and NPC verbs without an
NPC) is "here". An interact for a quest objective (`quest`: totems, mounds,
cages, braziers) is "here" too: it is field work beside the kills, not a
visit, so it shows with them instead of waiting behind them; a plain interact
(no quest) is still a visit. So a hub step reads person by person, and a field
step (goto the camp, kill, collect) stays one group. A goal that does not
apply to the character (`only`, grey-skipped, never-had) joins the group
around it instead of starting one, so a class-only line between two goals at
the same person never splits that person's group.

- **Done:** a group is done when none of its applicable goals still blocks
  (done, `na`, skipped or optional). **Focus** is the first group that is not
  done; nil when the step is done.
- **View:** `GetStepView(i)` adds `groups = { { kind = "npc"|"object"|"here",
  npc, object, name, map, x, y, f, goals = { goalIndex, ... }, done,
  pending }, ... }` (`pending`: blocking goals still open) and `focus =
  groupIndex`; each goal view carries `group = groupIndex`. `name` is the
  NPC's or object's name (nil for "here"); map/x/y/f its position (the first
  located goal of the group).
- **Current goal and waypoint:** the view's `current` is the goal the window
  marks and the arrow leads to: in the focus group, the first open blocking
  goal, else the first open optional one (not skipped); a "Go to" naming the
  step (the group's header, an area) only when nothing else is open. Where
  that first blocking goal is a field goal (`kill`, `collect`, `interact`
  with a place, no candidates; `Own.isField`) and two or more are open, the
  first stop of a tour through them takes its place (`Own.nearestField`,
  `Own.routedField`; the tour is `Core/FieldRoute.lua`, plain geometry with
  no game calls):
  - *Which goals.* The group's open blocking field goals in written order up
    to its next open blocking goal of another kind (a talk, a wait, a goto:
    the barrier, `Own.currentGoal`). Work after the barrier waits for it, so
    a tour never crosses a required interaction; a goto that gives way to a
    grind (`Own.grindAfter`) is no barrier. With a place at the player's
    level (`Spots.ABOVE`, see "Spawn areas") only the goals that have one.
  - *Their places.* One per goal, taken when the tour is planned and kept
    for its life (`Own.fieldPoint`): the eligible camp nearest the player
    (alternatives, camps left after a dwell and, with a place at the
    player's level, higher camps left out), since the arrow re-picks a
    goal's camp from where the player stands when its turn comes; the chosen
    camp for the current stop and for a camp picked by hand; a goal without
    spots, its point. A camp chosen only for a row of the window does not
    count: it was picked where the player stood when the step was first
    shown.
  - *The order.* The shortest open walk from the player through every place
    (straight lines; it does not return), ending towards the finish hint
    when there is one, plus the level delay. Up to 8 goals
    (`FieldRoute.EXACT`) it is the best order there is (Held-Karp); up to 32
    (`FieldRoute.LIMIT`) a 2-opt improvement of nearest-first, written order
    and four other starts, never worse than nearest-first. A goal with no
    place to measure (every place left after a dwell, another continent) is
    left out until it has one; with fewer than two goals to tour, or more
    than 32, the nearest-goal rule below.
  - *The finish hint* (`Own.fieldExit`): the place of the first goal still
    blocking after the tour's (later in its group, else in the groups after
    it, else in the next step when that step applies; notes, optional and
    done goals are passed over), a cost for the last leg only, never a stop.
    None when that goal is a flight, a hearth or an entrance, has no place,
    has candidates or spots with none chosen yet, or is on another
    continent.
  - *The level delay* (`Own.fieldDelay`): a goal whose quest is more than
    one level (`Spots.ABOVE`) above the player costs 40 yd
    (`Own.DELAY_YARDS`) times the levels above that, squared, capped at 10
    levels (`Own.DELAY_LEVELS`), for every stop made after it: 40 at two
    levels above, 160 at three, 360 at four. So a hard quest moves one place
    later whenever that costs fewer extra yards than its delay, and is never
    excluded. The quest's level is the client's (`Compat.GetQuestLevel`),
    else the goal's `qlvl`, else its accept's; with none, no delay. An
    estimate, not tuned on recordings.
  - *When the stop changes.* The tour is kept per step (`Own.fieldTours`)
    and the arrival poll only checks it; it is planned again when a goal in
    it is done, skipped or has no place left to measure (or has one again),
    when the player's level or a quest's changes, when a goal's place in it
    is left after a dwell, on another continent, and on a detour: 80 yd
    walked (`Own.DETOUR`) with less than half of it made good towards the
    current stop, unless the player is at the stop (within its arrival
    radius and 40 yd, `Spots.SWITCH`, of one of its camps). Walking to the
    stop, or between its camps, plans nothing. A new plan moves the arrow
    off an open current stop (`Own.nearPick`) only when the whole trip from
    where the player stands then scores under 75% of the trip that keeps it
    and 40 yd less (`Own.NEAR_SHARE`, `Own.NEAR_YARDS`; yards plus delay);
    the stop is never changed while the player fights or for 5 s after a
    fight or progress (`Spots.busy`).
  - *The nearest-goal rule*, where no tour can be planned: the nearest of
    them takes its place (the player's distance to each one's nearest spawn
    area, alternatives left out, else its point), at the player's level
    first. Sticky per step: another takes over only once it is at most 75%
    of the current one's distance and 40 yd nearer, or the current one is
    done; never in a fight. No position or nothing measurable: written
    order.

  The goal list keeps written order either way, and a `loop`
  step's spots still form the circuit, its first pick the spot nearest the
  player. A grind (`level N grind <npc>`, `Own.isGrind`: the compiler placed
  it at the mob's spawn areas) is a field goal too, and a goto before it in
  its group, with only notes, optional or done goals between, gives way to it
  (`Own.grindAfter`): the arrow leads to the mob's nearest spawn area, the
  goto only when the mob has no known spawns (the goal has no place); the goto
  is done with the level, as any goto before a done goal. The
  arrow goes to the goal the player chose in the current step (`AimGoal`, a
  cycled spot or candidate) while it is open and its quest is not waiting for
  its accept in the step (#1385: a row click there says "Take <quest> first",
  and the waypoint keys pass it), else the current goal's own
  place (its coordinates, its spawn area, the source of its item), else the
  header's, else the focus group's first open located goal (blocking, then
  optional, then notes), else a quest's current goal at the place of the
  focus group (a goto already reached) or of the nearest group before it for
  the same quest (the giver of a bare `complete`), never of a later group;
  nil on a done step (no focus). An along step is never looked at
  (`Own.lookable`, see "Steps the character has"), so neither the arrow, the
  route line nor the target pin leads to it; its goals lead only when chosen
  from Along the way (`AimAlong`) or before a turn-in that is not ready
  (`Own.alongAim`), and their spawn areas show on the map. Reaching the place of
  any other goal of the step arrives at its header. A focus change fires
  `STEP_UPDATED(step)` and `WAYPOINT_CHANGED` like any other progress.
- Out-of-order play still counts: finishing a later person's goals marks that
  group done; the focus stays on the first open group.

#### Route choice ("Choose your path")

A guide whose `next` lists several guides compiles to `next` (the author's
default, the first) plus `nextChoices` (all of them, in order); each option may
carry `pitch`, `pros`, `cons` (see GUIDE_FORMAT). `next <id> when ...` adds
`nextWhen` (format 4: option id -> predicates, as a step's `when`), and
`nextChoices` then lists the options even when there is one.

```lua
Polestar.Engine.GetRouteChoice(fromId) -> { from, fromTitle, recommended, chosen, joinsAt,
    options = { { id, title, zoneName, minLevel, maxLevel, pitch, pros, cons, seconds,
                  quests, steps, recommended, chosen, outleveled, open, experimental,
                  newInForever, thenId, thenGuideTitle, thenLevel, detour }, ... } } | nil
Polestar.Engine.ChooseRoute(fromId, toId) -> bool, why -- remembers, loads, fires ROUTE_CHOSEN; an experimental
                                                    -- offer's pack switched on first (why: its load failed)
Polestar.Engine.PendingRouteChoice() -> fromId | nil -- the active tab's finished guide waiting for a choice
Polestar.Engine.RouteChoiceFor(id) -> fromId | nil  -- the choice that offers guide `id` to this character
Polestar.Engine.RouteOffered(fromId, toId) -> bool  -- fromId's `next` names toId and its `when`, if any, holds now
Polestar.Engine.NextGuide(fromId) -> id | nil       -- where the hand-off goes now; nil: none offered, or the player chooses
Polestar.Engine.OfferRouteChoice() -> fromId | nil  -- /polestar path: fires ROUTE_CHOICE
Polestar.Engine.GuideFocus(id) -> x, y | nil       -- live-frame percent of where the guide is for this character, for the
                                                    -- guide menu's zone art: open in a tab and unfinished, the current
                                                    -- step's first goal on the guide's zone map (`zone`); else (or when
                                                    -- that step is elsewhere) its first goal on it: a route option's focusX/Y
```

- **Options** are the `nextChoices` that fit the character (faction, race,
  class) and are offered now: an option with `nextWhen` only while its
  predicates hold (`Own.optionHolds`, `Own.predicateHolds` on the live state,
  checked each time the options are listed: `routeOptions`, `ChooseRoute`,
  `RouteOffered`, so `Guides.OfferedBy`, the guide menu's "Next" line and its
  suggested follow-ups, and "Up next" on a finished guide); nothing is stored.
  `outleveled` when the level is at or past the option's maxLevel.
  `seconds` is `TravelCost` from the player to the option's first located goal;
  `quests` counts the accepts this character gets there (`Own.optionQuests`;
  never a dungeon run's, `when dungeon`, so it reads the same with dungeons
  off); `joinsAt` names the
  guide every option continues to, when they share one; else each option's
  `thenId`/`thenGuideTitle` names its own (`Own.followsOn`: the first `next`
  option of ours that fits the character, so a shared guide's other-faction
  lines never count) and `thenLevel` the level it takes the character to.
  `newInForever`: most of its quests are Forever's own (`NewQuests.IsNew`).
- **Experimental offers** (`experimental`): an option that is one of
  Polestar's experimental guides (`Guides.ExperimentalOffer`). While its pack
  is off it comes from the experimental index (`Guides.Experimental`, offered
  only while `Guides.ExperimentalLoadable`), and either way its card reads
  its whole route from the index: levels to `topLevel`, `quests` of every
  guide on the way, `seconds` to its `start`, art at its `focus`, and it goes
  on to the guide of ours it rejoins (`Own.rejoins`). One that rejoins another
  option of the choice is a detour: `detour` names the zone it travels
  through first (the index's `viaMap`, in the client's language), unless the
  character is in it. It is never recommended (`rankRoutes` skips it;
  `recommended` is nil when nothing else fits), never the one option taken
  without asking, and asked about only beside another option: with
  `behavior.routeChoice = "recommended"` the route goes on exactly as without
  it. `ChooseRoute` remembers it, switches its pack on (`Guides.SetPackShown`,
  which loads it) and goes on there; a load a fight puts off finishes on
  PACKS_CHANGED (`Own.pendingOffer`); one that fails is forgotten and returns
  why (UI/RouteChoice.lua says it in chat). Until the player chose it and its
  guides are in (`Own.offerTaken`), the catch-up (`Own.likeliestRoute`), the
  hand-in plan (`Core/RoutePlan.lua`), `chainNeeds` (`Own.chainOf`, built
  again when that changes) and the guide menu's suggested follow-ups leave it
  out.
- **Recommended:** not outlevelled, then the quickest to reach (1-minute
  bands), then the author's order.
- **At completion** (the guide either auto-loaded or seen incomplete; a
  leveling guide only with `behavior.guideEnd = "continue"`, else see "End
  of a leveling guide"): the remembered choice
  (`CharState().routes[fromId]`), else the only option offered, else with
  `behavior.routeChoice = "recommended"` the recommended one. With none
  offered (every option's `when` fails) the guide ends there, as without
  `next`. Otherwise the finished guide stays in its tab and
  `ROUTE_CHOICE(fromId)` fires once, after the evaluation.
- **Fresh start:** with no saved tabs, when the suggested guide is an option of
  a choice the character fits, and the character is at most one level into
  that guide's range, login also fires `ROUTE_CHOICE` (the suggested route
  stays loaded meanwhile).
- **ChooseRoute** loads the option in place of the finished guide, else of an
  open option of the same choice (changing route), else in the active tab.
- **Never-had quests:** a turn-in, complete or objective goal for a quest the
  character neither has nor has done, and that its guide does not accept (for
  this character) at or before that step, does not apply (status `na`): it was
  picked up on another route, or skipped. `chainNeeds` follows every route
  option but one whose `when` can no longer hold (`Own.optionClosed`: a
  `level<N` or `level<=N` the character is past, a `!turnedin` quest handed
  in); the chain is built again once a kept conditional option closes. The
  hand-in plan (`Core/RoutePlan.lua`) treats a guide with a conditional
  option like a choice not made yet, unless the remembered choice is an
  unconditional option.
- **UI** (`UI/RouteChoice.lua`, frame `PolestarRouteChoice`): one card per
  option. Each card opens on the zone's art (`UI.ZoneArt`, below) framed on
  `focusX/focusY` (where the route starts), lightly desaturated, inset in its
  own hairline, with the zone's name on it and the ∞ mark after the name for
  a zone that is mostly Forever's own (`newInForever`). Polestar ships no zone
  art; without the API or art for the map, a stretch of the night band stands
  in. Under the art one line of facts: levels (in text), travel time and
  quest count. Then the chips (the state, "New in Forever"), the pitch, and
  3 pros and 1 con one line each (the full lists in the card's tooltip), on a
  grid every card shares so every row lines up; the header says where the
  routes meet again (`joinsAt`) or which route comes back to another (an
  option whose `thenId` is another option). The recommended card has the
  accent ring and the primary button; "From now on, take the recommended zone"
  sets `behavior.routeChoice`; "Decide later" and the header ✕ close. It
  waits out combat. The guide window's completed state and the out-levelled
  banner open it when a choice applies; Options → Guide → Automation →
  "Where to level next".
  `POLESTAR_CLIENT_ART=<folder>` lets `preview` draw real map art from a local
  cache of decoded client tiles (base and overlay tiles, `maps.json` with each
  map's `artID`); those renders go to `<folder>/preview/`, never into `docs/`.

#### End of a leveling guide

```lua
Polestar.Engine.GuideEnded(id) -> bool       -- the player reached the end of leveling guide `id` (this character)
Polestar.Engine.StartNext(fromId) -> bool    -- the guide after fromId (NextGuide) in fromId's tab, as the hand-off;
                                             -- false with none or a route choice to make first
```

`behavior.guideEnd` ("When a leveling guide ends", Options → Guide →
Automation): `"ask"` (default) or `"continue"`. It applies to leveling
guides (category Leveling or none: the starting zones and community leveling
guides); every other guide hands off by itself as before. It replaced the
`behavior.autoNextGuide` toggle in 0.3.1; the stored toggle is dropped at load
and both of its values start on `"ask"`.

- **The end** (`Own.noteEnd`): every step done, or the guide's last step
  with work for everyone (`Own.lastWork`: it applies, is not an `along`
  step, and has a goal that applies and is neither a note nor optional;
  trailing steps that only offer, such as riding at 40, are not the end;
  nor is a class's or a race's own step, `Own.forSome`: its `only`, or that
  of each goal of its work, names classes or races, or the quest database
  says its quest is a class quest, as Cat Form closing The Barrens for
  Druids, done in the class guide too)
  done ahead of the live step, once no step before it still holds required
  work (below). With the live step past that step, such own steps still to come are
  no end; the end comes with them (completion). It counts once the guide
  was seen unfinished after placement this
  session (`Own.endOpen`), and for the last step done ahead, that same step
  seen open (`Own.lastOpen`), so a guide opened, or brought back by a login,
  already at its end does not ask, nor does a last step that reads done from
  the start (its quest not offered yet) until the rest is done; and once per
  guide per character (`CharState().guideEnds`). The last step's work must
  be really done (`Own.endWorkDone`, #998): a goal only passed over as
  unavailable for now (a level, a missing prerequisite, a giver's refusal)
  comes back, so it is no end; out for good (closed, skipped by the player)
  passes, but a step of nothing else is void.
- **Steps left** (`Own.stepsLeft`, #3517): the last step done ahead while
  other steps still hold required work (from the live step on, a class's or
  race's own steps after it too: applying, not skipped, not done, with a
  goal that holds the route, `Own.holds`, is not carried to a later guide,
  its compiled `carriedTo`, and is not unavailable for now; a step waiting
  for the player's answer, a group quest or a dungeon, counts, and so does a
  live step done but held, on a level, `Own.levelHold`, or on the group,
  `Own.partyHold`) is no end. The last step itself held for the group is no
  end yet either. Carried
  work is no work for the end at all: a guide's last steps of only such
  work are not its last step (`Own.lastWork`'s `uncarried`). It does not matter how the step got done: a
  hand-in a "While you're here" line offered (#3501) and a player who went
  ahead to the last NPC on purpose are the same case. `GUIDE_STEPS_LEFT`
  says how many, once per guide per session (`Own.leftTold`), and only when
  that step was seen open (`Own.lastOpen`); seen so first (a login, a
  reload, the guide opened again) it says nothing. Nothing is recorded: the
  end comes as above once the steps are done or skipped (a player who left
  one behind for good skips it). Up to 0.4.2.2 the end fired here, as
  "You've reached the end" with the next guide, and players read it as a
  bug (#2474, #2785, #3517).
- **The record** (`CharState().guideEnds`) is not the end itself: with a live
  step it stands only while the end still holds (`Own.endHolds`, judged as
  above at every evaluation); one that no longer does (a quest of the last
  step abandoned) is forgotten, and reached again it asks again. So is an
  end an older version saved with steps left (#3517), with either
  `behavior.guideEnd`, so the banner below does not offer the next guide
  early: Init.lua lists the records it finds from 0.3.6 up to 0.4.2.2
  (`guideEndsV` 2) in `guideEndsOld`, and the Engine looks at each once,
  so an end this version told stands when a skipped step is brought back
  later (Unskip), over a reload too. Reset guide progress
  (`Engine.ResetProgress`) forgets it, so does a pack update that changes
  the guide's steps (checkShape), and every record saved before 0.3.6 is
  dropped once on load (`guideEndsV` unset): 0.3.5 reused guide ids and
  ended guides by where the player stood.
- **Ahead of the live step** (`Own.endDoneAhead`), by what the game keeps:
  quest state, level, bags, flight paths, spells. Never by where the player
  is or has been, nor by an NPC's window (`Own.byPresence`: goto, explore,
  fly, hearth, enter, die; train, vendor, sethome, a talk with no quest):
  0.3.5 ended Hillsbrad Foothills & Arathi Highlands (30-32) at step 2 when
  the player walked into the Undercity, where it flies at the end and stops
  on the way. Such a goal counts once its step is on screen, when it is
  ticked, or when work after it in the step is done (the walk to the last
  turn-in). tests/addontest/guides-end.rs plays every leveling guide's last
  step ahead (with the reference data: the steps left told, no end, then the
  end once they are skipped), a class's or race's own last steps
  first (no end), and lists the guides whose last step is a place
  (no end ahead); guides-end-early.rs plays every one in order, each
  hand-in after its giver's window and each move in its map's zone (no end
  while a step is live), optionally as a character with an older route's
  quests done (`GUIDES_END_HISTORY`).
- **Ask:** no hand-off by itself (the catch-up still passes guides done
  whole); `GUIDE_END` fires after the evaluation and the guide-end window
  (`UI/GuideEnd.lua`, frame `PolestarGuideEnd`) says "You've completed
  <guide>" or "You've reached the end of <guide>" with the open steps left,
  and names the next guide, with where the character stands against its
  levels under it (`GE.Standing`: "Level 40.9: right on time" from a level
  under its start through its top level, "N levels ahead" past that, "N
  levels behind: …" further under); its footer offers Start <next guide>
  (`StartNext`, #4836) as the main action when there is one, beside Close (or
  Back to step N), which keeps the guide; a route choice or the route's end
  keeps the one button. For `GUIDE_STEPS_LEFT` the same window says
  "2 steps left in <guide>" and what follows once they are done or skipped
  (the next guide, a route choice, or the guide's end), with Back to step N
  (the guide's tab at its live step), no next guide shown or started, no
  quest lists and no chime; it closes once the live step moves on. The guide
  window offers the next guide too, for a player who closed this one: while
  steps are open its banner (`GF.EndOffer`) until dismissed, and a finished
  guide's completed state.
- **Continue:** the hand-off at completion as under "At completion", and
  `GUIDE_CONTINUED(fromId, toId, carried)`: the guide window's banner reads
  "Durotar complete — continuing with The Barrens" for 20 seconds (chat while
  the window is hidden), and chat names the quests still in the log that a
  later guide hands in (`carried`, `Engine.CarriedQuests(fromId)`).
- **Carried quests:** `Engine.CarriedQuests(id)` -> `{ { quest, title,
  guideId } }`, the guide's quests still in the log whose quest work carries
  `carriedTo` for this character, in step order; the guide-end window lists
  them under "Carried to later guides", and the guide window's end card says
  how many ("10 quests in your log carry on to later guides", a link opening
  that list in the Quest room, `UI.ShowQuestRoom("later", id)`).
- **Quests not part of the route:** `RoutePlan.OffRoute(id)` -> `{ { quest,
  title, ready } }` | nil, the quests in the log that no guide of the route
  of guide `id` (its unambiguous predecessors, it, and every guide after it,
  each option of a route choice not made yet) takes, works or hands in for
  this character, names in a `when`, or needs before an accept (`pre`,
  `preAll`, `crumbs`), leaving out the steps of a dungeon the character
  skips (`Engine.DungeonAnswer` false), nor any other open tab's chain or a
  dungeon open in a tab; nil when a guide of a chain is not loaded. The
  chains' quest sets are kept until `RoutePlan.Invalidate` (also on
  `DUNGEON_ANSWERED` and a change of `behavior.dungeons`). Read when the end
  card is painted and when the guide-end window opens, never on a frame
  tick: the card's second line ("2 quests aren't part of your route") opens
  `UI.ShowQuestRoom("offroute", id)`, each row with its Abandon button (the
  game's own confirmation; the line off with `guideWindow.questLogNotices`,
  #4112); the guide-end window lists them under "Not part
  of your route" with "Keep or abandon them". Nothing is abandoned by itself.
  On the step view a goal's `carriedTo`
  is set once per quest and step (`Own.carriedTo`: its last such goal there
  that applies), and `UI.CarriedLine` reads "Keep this: you hand it in later
  in <guide> (<levels>)" (`UI.GuideLabel`, as the guide-end window names
  guides), on its own line after the goal's subline (`UI.GoalSubline`).

#### Tabs (several guides at once)

```lua
Polestar.Engine.GetTabs([counts]) -> { { guideId, title, category, stepIndex, stepCount, done, total, complete }, ... }, activeIndex
                                     -- done, total only with counts (the done rules over each tab's steps: the tab tooltip, the guide menu)
Polestar.Engine.OpenTab(guideId [, activate])  -> index   -- already open: just activates it (when activate ~= false)
Polestar.Engine.CloseTab(index [, quiet])                  -- the last tab may be closed (no guide); quiet: Polestar's own close
Polestar.Engine.ReloadTab(guideId) -> index | nil          -- the guide registered anew under its open tab's id takes that tab in place: placed afresh, one evaluation
Polestar.Engine.ClosedTabs() -> { { guideId, title, at }, ... }   -- newest first, registered and not open
Polestar.Engine.ReopenClosedTab([guideId]) -> index | nil -- the last closed (or guideId's), at its old place, active
Polestar.Engine.SelectTab(index)
Polestar.Engine.MoveTab(from, to)
```

Up to 6 tabs per character, persisted as `CharState().tabs = { guideId, ... }` and
`CharState().activeTab`. Every single-guide call above (`GetGuide`, `SetGuide`,
`GetStepIndex`, `GetStepView`, `Next`, ..., `GetWaypoint`, `GetProgress`) acts
on the **active** tab; `SetGuide(id)` replaces the active tab's guide (opening a
first tab when none exist). Each tab keeps its own step state; per-guide manual
and skip state stays keyed by guide id. Selecting a tab fires `GUIDE_CHANGED`
(and `STEP_CHANGED`, `WAYPOINT_CHANGED`) for the newly active guide; any tab
change fires `TABS_CHANGED(tabs, activeIndex)`. The waypoint follows the active
tab only. Automation considers the live step of **every** open
tab. The hand-off replaces the finished guide within its own tab. On login,
saved tabs reopen; `Guides.Suggest()` opens a first tab only when none survive
(SavedVariables can come back nil). Each tab in the guide window reads
`Title (min–max)` like the menu's rows; a narrow tab cuts the title, never the
range (DESIGN, Guide-window tabs).

**Absent guides keep their place.** A saved tab whose guide is not
registered (its pack missing) or hidden (its pack switched off) is **absent**:
it is not opened, but it stays in `CharState().tabs` after the open ones, with
its place in `CharState().absentAt = { [guideId] = place }`, and its saved
view (`pins`) is kept. At login and on `PACKS_CHANGED`, an absent guide that is
shown again reopens at its old place, up to the tab limit; on
`PACKS_CHANGED`, open tabs whose guide is gone close together and become
absent (the active one hands over to its right neighbour, as `CloseTab`).
Check-offs are keyed by guide id and survive regardless.

**Closed tabs come back.** The player's close (`CloseTab(index)`) and a
guide loaded over a tab (`SetGuide`, a route changed with `ChooseRoute`;
`Own.replaceTab`) keep the guide among the closed ones (newest first, at
most 10), saved as `CharState().closedTabs = { { id, at }, ... }` with their
saved views (`pins`, which `persist` used to drop on close), and `CloseTab`
fires `TAB_CLOSED(guideId)`. Opening a closed guide again by any way
(`ReopenClosedTab`, `OpenTab`, `SetGuide`, `ChooseRoute`) takes it out of the
list and opens it as a reload restores a saved tab: at the step the player
was looking at (`Own.takeClosed`, the pin carried by `checkShape` to the
steps as planned now), placed from the quest log. Ticks and skips are per
guide and never went with the tab.
`CloseTab(index, true)` is Polestar closing a tab it is done with (a finished
dungeon pick-up or class guide, a generated Lookup guide reopening rebuilt):
not kept, no `TAB_CLOSED`. The guide window offers "Closed <guide> · Reopen"
for 10 seconds (also with no tab left); its menu and the tab menu have
"Reopen closed tab"; `/polestar reopen` and the `POLESTAR_REOPEN_TAB` binding
reopen the last one; the guide menu's Recent leads with Recently closed.

Step view (render-ready; the UI never re-derives status):

```lua
{
  index = 3, title = "Kobold Camp", note = "...",
  status = "current" | "done" | "skipped" | "upcoming" | "na",
  goals = {
    {
      index = 1, t = "kill",
      status = "done" | "active" | "pending" | "na",
      text = "Kill Kobold Vermin",        -- plain default rendering, no color codes
      verb = "Kill", subject = "Kobold Vermin",
      subjectKind = "quest" | "npc" | "item" | "place" | "object" | "level" | "text",
      detail = "for Kobold Camp Cleanup",  -- or nil
      progress = { cur = 3, max = 10 } | nil,
      manual = true | false,               -- UI shows a checkbox when true (a `task` always: done only by the tick)
      optional = false, note = nil,
      side = nil,                          -- true: a vendor check-off beside other work, which does not hold the step
      map = 1429, x = 47.6, y = 35.1, f = nil,   -- when the goal has coordinates
      quest = 7, npc = 6, item = nil,
      -- A collect's compiled source (GUIDE_FORMAT "What the compiler fills
      -- in"): enemy = an NPC not of the character's faction.
      source = { name, kind = "npc" | "object", rank, enemy } | nil,
      -- The compiled `group` (group content), shown as the goal's group line.
      party = { kind = "elite" | "dungeon" | "raid" | "group", rank, name, size } | nil,
      -- The reading flow (below): starterOf, starter, folded, header.
    },
  },
}
```

Current step = first step, in order, that is applicable (`only` matches
and, with `when`, its predicates hold), not skipped, and not done. A step is done when every applicable,
non-optional goal is done, a `vendor` beside other such goals aside (`Own.holds`); a step of only notes/optional goals is done at
once, and so is an `along` step. Step views for indices before the current step report `done`,
`skipped` or `na`; after it, `upcoming` or `na`. A view carries the step's
`along` and `label`.

The reading flow shows one line per thing to do; the view flags what folds,
statuses and verbs unchanged (the Engine and every other reader still see
each goal):
- **A quest started by an item** (an `accept` with an `item` and no giver,
  after a `collect` of that item outside a quest objective, in the same
  group) is one line. Until the item is in the bags the collect stands for
  it: `starterOf = <accept's index>` and `starter = { item, source, note }`;
  the accept is `folded`. The row reads as the collect it is, with its verb,
  text, counter and icon ("Kill Shadumbra for Shadumbra's Head"), never as
  "Accept": there is no quest to take until the item drops. The line under
  it says the item starts the quest ("Starts the quest “Shadumbra's Head”",
  then the accept's note). `UI.ReadingGoal` gives the row the accept's quest
  (its menu, tooltip and skip) and title; the index, waypoint and spots stay
  the collect's. Then (item held, quest taken or out of reach) the collect is
  `folded` and the accept is the row, carrying `starter` (`held = true` until
  taken): "Shadumbra's Head: in your bags, right-click it". With the collect
  skipped, the accept says how the item is got ("Runed Scroll: kill Aean
  Swiftriver (rare elite)"). `tests/guides-item-starts.test.js` holds every
  guide to it: an accept an item starts follows the collect of its item, or
  its step shows only with the item (`when has`), or the test says why not.
- **A "Go to" naming the step's own place** in a field group is
  `header = true`: the group's header already says it, so the window shows
  no row for it while the group has others, and the header carries the
  arrow's mark while it is the target.
- **A walk's "Go to" named only by its zone** (the guide writer's label for
  a point on the way through a zone, "Go to Mulgore"), in a step of gotos
  and notes alone, reads while the zone text is that zone's name "On through
  Mulgore to The Earthen Ring": the title of the next step for the character
  (not along, not skipped) that is not titled after the zone, so it never
  reads as done to a player already in the zone (#1334,
  `Own.onThroughZone`). Elsewhere, or with no such step, it reads as written.
  The row and the arrow's label only: the goto completes as before.

Placement: when a tab loads a guide (login and reload, `SetGuide`/`OpenTab`,
auto-chaining to `next`, `/polestar reset`), the evaluations until the quest
log is readable (the first `QUEST_LOG_UPDATE` of the session), at most 10 s,
and ended early by the player's own Next/Prev/Skip/Goto or check-off, place
it from the quest log (a Class guide not yet available is not placed: it
holds at its opening, see "Not yet available"):

- **Start** = the first open step with work the player has *started* (an open
  goal of a quest in the log: objectives in progress, ready to turn in) or
  *can do now* (an accept their level and prerequisites allow). Skipped steps
  are never the start, even with their quest in the log, and ticked or
  skipped goals are no open work: a reload never pulls the player back to
  what they chose to pass. (Before this rule, a saved skip on a step with its
  quest in the log was dropped at every load, so a player who had skipped
  ahead with › was sent back to the first such step on every reload.)
- An accept waiting for the character's level is no task in the step view
  (status "na", no "Requires level" line: Fitz, 0.3.6, no level text on
  pick-ups); the route passes it as below and the level-up brings it back.
  Passed, it waits by quest id (`Own.noteWaits` from `latchPassed`;
  `CharState().levelWaits[q] = { level, guide }`, forgotten once the quest is
  in the log, done, or skipped). When the guide ends first, the next guides'
  plans put it in (`Own.carryChains` in `Own.feederPlan`: its accept and the
  quest's goals in the guides passed since, under the feeder rules, before
  the guide's first goal of the quest): at the level when the route gets
  there, it is taken on the way. Passed there under the level, it is marked
  passed for that guide (the wait's `passed`, `Own.carryPassed`) and no longer
  holds its step (`Own.holds`), so the level-up never pulls the route back to
  it; While you're here offers it as a pick-up at its giver (`Own.hereBuild`
  lets such a step behind the live one in), and a later guide's plan puts it
  in again. One that does not fit waits on. The skip notice says which
  (`Own.waitText`), and the guide-end window and "Continue automatically"
  list the ones still waiting (`Engine.WaitingQuests`).
  The goals of its quest further on keep their "Requires level" line. Where
  the route waits on it instead (`Own.waitsOnLevel`: computeCurrent's own
  rule, the level hold with nothing else open there and the next open step
  held behind it, i.e. a guide that is no leveling guide or a chosen dungeon
  run ahead) it keeps its "Requires level" line, the one thing that step
  says (without it the Orgrimmar reputation guide's Crossroads hub sat
  empty and never moved on). The Rust port's step view (forge-judge
  `Sim::view`) does the same.
- The last quest progress (`anchorStep`) counts only goals of quests the
  guide offers at or before that goal (or `direct` hand-ins): progress on a
  quest taken in another guide is no sign of where the player is in this
  one (Fitz, 0.3.6: Tincho at 28.7, carrying Dangerous! from the 22-24
  Hillsbrad visit, was put past Orgrimmar, training and the Undercity in
  Hillsbrad 29-32, at every load), nor on a quest an earlier release's route
  offered in another leveling guide (`ns.LegacyMovedIn` in LegacySteps.lua,
  resident, from `forge guide legacy-steps`: 0.4.0 offers Dangerous! on Hillsbrad
  30-40's first Tarren Mill stop, and Tincho's old-route progress put him there
  again). And a soft step behind it passes only
  when the quest work it leads to (the next quest goal for the character
  after it they can do, not waiting for a level or a prerequisite) is done or
  under way, or left out by the catch-up (`leadsToDone`): progress on a quest
  done before this guide (an earlier visit, an earlier guide offering it
  too) is no sign of the travel before the work still to do (the skip-ahead sweep:
  Stranglethorn's flight to Darkshire, Feralas' zeppelin, Darkshore's boat).
  The judge's Rust engine (forge-judge `place`, `anchor_step`,
  `leads_to_done`) mirrors it.
- Before the start (with no start: before the last quest progress), a step
  passes when every open goal is an accept the character cannot take yet
  (level, prerequisite; marked unavailable for the session, so it comes back
  once the level is reached or the prerequisite done), a soft goal (goto,
  fly, getfp, train, vendor, hearth, sethome, talk, non-quest
  kill/collect/buy) in a step before the last
  step with live quest progress (a done quest goal or an objective with some
  progress; class or race steps and goals, and optional goals, are no
  evidence), or a travel goal (goto, fly, hearth, explore) while the player
  stands within 150 yd of the start step's work. Soft goals passed are
  latched. Any other open goal holds the step.

**The catch-up** (`Own.catchUp`, with `behavior.skipGrey` on, in a guide that
does not do every step) judges a quest by what Forever pays for it at the
character's level (`Own.payShare`, `Levels.Share`: 100% up to 5 levels over the
quest, 80% at 6, 60% at 7, 50% from 8, the curve of forge-guide's `xp.rs`, pinned
by forge-addontest's levels test) and the walk it costs (#2620). A quest still
paying full XP is never left out. One paying less is left out only when it is
a detour (`Own.detours`): the walk from the nearest place of the route's own
work to each of its places and back, `HERE_WINDING` over the straight line at
`HERE_SPEED`, takes more than `Own.DETOUR_SEC` (60 s, forge-sim's
`DETOUR_CHEAP_SEC`). Before the start is worked out, such accepts behind the
last quest progress and not taken yet are left out, unless a quest worth doing
needs them first (`Own.needsFrom` down `pre`/`preAll`, over the guide and the
guides after it: `Own.chainOf`). Worth doing: an accept that is not grey
(`Own.greyOut`), behind the anchor only one not left out. A quest in the log
goes by the same rules (`"log"`): left out while not done, kept once it only
has to be handed in. Left out (`Own.leftOut[guideId]`, with each quest's share
and detour in `Own.leftOutWhy`, for the session; each placement works it out
again; turning the setting off clears both), an accept no longer applies,
with its turn-in and objectives; taking the quest by hand brings it back. In
a guide the character is past (`maxLevel` + 2) the route's own work is the
guide's quests still paying full XP: every accept paying less and not taken
yet is left out when it is a detour from them, anywhere in the guide, unless
at least `Own.CHAIN_WORTH` (3) accepts paying full XP need it down the chain
(`Own.catchUpPast`); a quest in the log too, until it only has to be handed
in. Grey accepts anywhere go by `behavior.skipGrey`'s own rule (greyNeed):
grey in the client and paying less than full XP (`Own.greyOut`).
Travel goals (goto, fly, hearth, explore) before the start also pass in a
step before the last left-out or grey-skipped accept: the way to what was
left out goes with it. A flight path, a hearth, training or a purchase there
still holds unless it is behind the last quest progress: the character may
never have been there. A guide the character is past (an accept left out or
grey-skipped, or `maxLevel` reached) with no start, no accept waiting for a
level (a missing prerequisite is often a grey quest it left out, which never
comes) and the quest log read passes whole (`Own.passedWhole`), its travel
too. Only a guide just opened for the player (`Own.opened` with
`autoChain`: the login's pick, Start guide, a guide chained to) then chains
to `next` as a finished one does (`Own.placedThrough`); its flight paths,
hearths and training ahead of the last quest progress pass for the session
only (`Own.passedNow`), never stored as done. A guide the player opens by
hand, or a login or /reload brings back, stays where placement puts it: at
such a step, or finished. With every quest of a guide done
(`Own.allQuestsDone`) all its soft goals pass and are latched. Start guide
(`Engine.StartGuide`: the guide window with no guide, Install's last page) opens
`StartingGuide()` for the player (`OpenTab(id, true, true)`, `autoChain`), so
it goes on through such guides as the login's pick does. The next guide is
placed the same way, even when it finished earlier in the session (another
try): only a guide passed on the same run stops it (`Own.chainSeen`), against
a loop of `next`. The picker's "done" check (`GetGuideState`) for a guide
placement passed whole needs every quest the character can take in it turned
in, so a guide passed with grey quests never done is not checked; a guide
finished in play is done as before, and stays done over a reload or relog
(`CharState().guideDone`, forgotten by Reset guide progress and by a pack
update that changes its steps); a save from before that record checks a
leveling guide at its saved end (`guideEnds`, 0.3.6 on). Where it offers a
route choice, the catch-up takes the option with the most quest work done
(`Own.likeliestRoute`, `Own.doneIn`), the recommended one among equals. With
no tab open at login (`behavior.autoSelectGuide`), a character who did quests
in their race's first guide (`Guides.FirstGuide()`: the suggestion at level
1) starts there and goes through the guides to where they are; one with
nothing done there gets `Guides.Suggest()`, as before; a character at the
level cap (`Levels.MAX_LEVEL`) gets no tab, and Start guide opens one when
they want it (#3395). `GUIDE_PLACED(guideId, step, passed)` fires for the
active tab once placement of a guide just opened ends, with the guides
passed whole.

**Every step** (`Own.everyStep`): any guide but a leveling one (category
`Leveling` or none) does every step: no grey quest is left out and nothing
is caught up (an item, a mount, a reputation, a profession, a class chain is
done whole).

Ticks and stored check-offs keep counting. After placement soft steps hold
as usual, so a quest taken out of order during play never jumps a training
stop. A turn-in or objective of a quest whose accept sits in a skipped step
(and that the player neither has nor has done) no longer applies. A reload
asks every giver afresh: no "not offered" mark is saved.
A pack update that changes a guide's shape matches the old and new steps by
`stepKeys` (longest common run of equal step hashes) and moves ticks, skips
and the saved view with them; saves from before step keys existed lose them.

Navigation: `Next`, `Prev` and `Goto` only change the step on screen (the
pin); `Skip` is the only way to skip a step (saved, undone by `Unskip`;
`Goto` to a skipped step un-skips it). A skip moves the live step past more
steps than the one skipped, and the route stores what it finds there (their
`when` outcomes, `skipto` jumps); the skip records those, and the feeder
quests it left out (`feedSkips`), in `CharState().skipStored[guideId][step]`,
and its undo (`Unskip`, `Goto`) takes them back with it, so a step passed at
level 19 for `when level>=20` comes back at 20 once the skip is undone
(`Own.skipStore`, `Own.skipRestore`; a step the player keeps meanwhile,
`Own.keep`, stays). A step the route passed because its `when` failed is
saved as skipped too, with the route's mark beside it
(`CharState().whenPassed[guideId][step]`, set by `Own.latchWhen` and
`Own.settlePending`, dropped by the player's skips and unskips; #4158): the
step list says "Not for you" and why, with no Unskip (one whose condition
holds now says the guide passed it, with its Unskip), and the end card lists
the quest chains left out. A skip saved without the mark reads as the
player's. The pin is saved (`pins`), so a reload
shows the step the player was looking at; it is released at the live step,
and while the step it shows gets done it follows forward (behind the live
step up to it, ahead of it to the next open step, latching the step's
transient goals). `Prev` and `Next` walk the same applicable steps, done,
skipped or open. NPC interactions count for the live step too while another
step is shown.

Reset guide progress (`Engine.ResetProgress`) clears the guide's check-offs,
skips, kept `when` steps, skip records, update passes and recorded end, then
places the guide again as if just opened. What it clears starts at the last
step with quest progress the game shows (`anchorStep`, read with every mark
gone); the player's own marks and skips before it stay, so a step skipped
long ago, its quests never taken, does not become the start and send the
guide back (#1764); `Goto` brings one back. With the quest log not read yet,
everything is cleared.

Waypoint:

```lua
{ map = 1429, x = 47.6, y = 35.1, f = nil, label = "Kill Kobold Vermin", stepIndex = 3, goalIndex = 2, kind = "kill", r = 8 }
```

= the goal of the current step the player aimed at (`AimGoal`) while it is
open and its quest is not waiting for its accept in the step; else the current goal (the focus group's first open blocking goal, or
the first stop of the tour through its open field goals when it has two or more, else its first
open optional one, else its header); else the focus group's first open goal
with coordinates (blocking, then optional, then notes). A done step has none.
Re-evaluation is event-driven and coalesced (≤ 10 per second); `goto` and
`explore` arrival is polled only while some tab's current step has one open,
while the waypoint's goal has spots, or while the active step picks among
several open field goals (the same poll checks their tour, and plans it
again only on the events under "Current goal and waypoint").

Automation (setting `behavior.autoAccept`, `behavior.autoTurnin`, default
on; holding Shift suppresses): accept only quests that are `accept` goals, and
turn in only quests that are `turnin` goals, of the live step (Fitz:
never a step the player is only looking at with
Prev/Next/Goto; `Engine.WantsQuest` evaluates first when a change is
pending, so a hand-in that finished the step counts the next one as live;
a `direct` one is picked from the gossip or greeting list of offered
quests, and only while its goal is not done: the giver of a repeatable keeps
offering it); a While-you're-here hand-in line up in the active tab
(`Own.hereWants`, #1408: the guide shows it to be handed in now; never one
held, of a group quest not answered for, of a quest the group waits on or
one left out, nor a stranded hand-in no open guide has, #2918); and an
accept of the next steps, or of the guides after the loaded one, at the NPC whose window is
open (`Own.aheadWants`, "While you're here" above, with its guards); never choose among
multiple rewards; with `behavior.warnClosing` on,
never accept a quest that closes another for good (Missable quests).

After its own accept or turn-in, the game often opens the NPC's next window
by itself: the follow-up of the quest just handed in, or the NPC's other
quests (#360). With `behavior.closeSkipped` (default on) Automation closes
that window (`CloseQuest`, `C_GossipInfo.CloseGossip`) on the next frame when
it shows nothing the guide takes: no `accept` goal not yet taken, no quest in
the log with a `turnin` goal, no `direct` goal, in the live step,
whatever the automation settings. Only the first quest or gossip
window at the same NPC within 2 seconds of Polestar's accept or turn-in
counts; a later window, one at another NPC or one the player opens from a
list stays. Never in combat, with Shift held, on a progress or reward
window, or on a gossip window with options of its own (a vendor, trainer or
innkeeper). A quest the guide still wants at that NPC is taken on the next
talk.

With `behavior.spokenDelay` on (the default; Options, Integrations, Spoken,
shown and honoured only while Spoken Quests is installed) each quest or
gossip window waits 200 ms before automation acts on it, and `QoL/Rewards.lua`'s reward pick waits the same
(`Automation.Delay`). Spoken Quests records a quest page in its own handler of
the event that opened the window; it loads after Polestar, so an accept made
in Polestar's handler leaves it nothing to record and the page is never read.
Everything is decided when the wait ends, so Shift held then skips the action.
A newer window replaces the wait, and only a close of its own kind drops it:
`QUEST_FINISHED` for a quest window, `GOSSIP_CLOSED` for a gossip window, since
picking a quest in a gossip window ends that window and its `GOSSIP_CLOSED` may
come after the quest window it opened. The test is the events, not
`QuestFrame`: DialogueUI and the like keep that frame hidden.

## Theme — used by UI and Nav

```lua
Polestar.Theme.Accent() -> r, g, b
Polestar.Theme.ClassColor(classFile) -> r, g, b | nil     -- the client's colour for a class file; nil: the player's class
Polestar.Theme.Color(name) -> r, g, b, a
   -- grounds "bg","panel","panelAlt","sidebar","footer","sky"; text "text","textDim","textMuted";
   -- "accent","ink" (hairlines/washes),"star","shade" (wells, text shadows, art fades),
   -- "scrim" (dark grounds on zone art),"onAccent" (text on accent fills),"shadow";
   -- "success","warning","danger","quest","npc","item","place","object","level","skill",...,
   -- "dungeon" (dungeon and raid entrances); "mapUnexplored" (tint multiplied onto unexplored
   -- world map overlays: game art, the same in every scheme, outside the legibility guard);
   -- "discord" (Discord's Blurple, on its own mark only, outside the legibility guard)
Polestar.Theme.Wash(role) -> r, g, b, a     -- ink at the role's alpha: "border","divider","hover",
   -- "selected","progress","track","toggle" (the off switch's edge),"box","thumb","swatch","chip","watermark","mover"
Polestar.Theme.SwitchColors(on, hover, enabled) -> { track, edge, knob, contact = { r, g, b }, shadow = { r, g, b, a } }
   -- the settings switch's colours for one state (W.Toggle, W.Switch); disabled: hueless; contact: the track where
   -- the knob's shadow meets the knob (what an on knob is read against; tests hold it and the off knob to 3:1)
Polestar.Theme.Hex(name) -> "ffrrggbb"     -- for |c escapes
Polestar.Theme.TipColor(name) -> r, g, b   -- name's colour for a line on the game's tooltip: as it is where it reads
   -- at 4.5:1 on the tooltip's dark ground (Theme.TIP_GROUND), else (a light look's ink) moved toward the look's
   -- paper until it does; W.Tooltip's lines and Gear's item tooltip lines take it
Polestar.Theme.Palette() -> { name = { r, g, b, a }, ..., scheme = key }  -- resolved, read-only
Polestar.Theme.SchemeKey() -> "dusk" | "night" | "graphite" | "ellesmere"
Polestar.Theme.Band(parent, layer, sub) -> sky texture  -- the night-sky band (sky mask + stars)
Polestar.Theme.GroundAlpha() -> a          -- ui.bgOpacity, every Polestar window's ground
Polestar.Theme.Font(fontString, role)     -- role: "hero","display","title","heading","body","label","note","small","number","caption","goal","name","mono"
Polestar.Theme.FontSpec(role) -> path, size, flags
Polestar.Theme.SetOutline(fontString, on)   -- true: OUTLINE, "thick": THICKOUTLINE, nil: follow ui.fontOutline
Polestar.Theme.SetFontScale(fontString, k)  -- one string's own size against its role's (nil/1: the role's)
Polestar.Theme.FontChoices() -> { { value, label, font = path }, ... }   -- the faces ui.font offers
Polestar.Theme.FacePath(family, weight) -> path   -- "skin" resolves; weight "regular"|"medium"|"semibold"
Polestar.Theme.OutlineFlags() -> "" | "OUTLINE" | "THICKOUTLINE"   -- ui.fontOutline
Polestar.Theme.ShowsRim() -> bool         -- ui.rim
Polestar.Theme.SUBJECTS                   -- the subject/status colours a player may set (ui.colors.<name>)
Polestar.Theme.Skin(frame, kind)          -- "window","panel","inset","button","editbox","checkbox","dropdown","scrollbar","tab","close"
Polestar.Theme.Media(name) -> texturePath -- e.g. "icon-accept", "check", "white", "glow"
Polestar.Theme.SharpMedia(family, region, height) -> texturePath   -- "disc", "switch-edge", "switch-fill", "switch-focus"
   -- (Media/UI <family>-16/-32/-64): the smallest at or above `height` (region units) on screen, so the client, which
   -- makes no mipmaps for addon textures, never shrinks one by two or more
Polestar.Theme.PixelsPerUnit(region) -> n -- physical pixels per unit of the region's coordinate space
Polestar.Widgets.Capsule(parent, w, h, art?, mode?) -> frame   -- a capsule from one disc's halves and middle column
   -- (no join, any width or alpha; :SetColor, :SetCapsule(w, h), :SetSpan(w)); mode "whole": the art at its own
   -- shape over the frame, "span": whole while square (a knob). W.Pill is the same.
Polestar.Theme.OnChanged(fn, full)        -- fn() on any scheme/colour/font change; full: after a full refresh only, not a dragged slider's live repaint
Polestar.Theme.LiveChanged() -> { [token] = true } | nil   -- while listeners hear a live repaint: the palette tokens it changed
Polestar.Theme.IsEllesmere() -> bool   -- a UI suite's look is followed (EllesmereUI, or ErgoBars: the same contract)
Polestar.Theme.SkinProvider() -> "EllesmereUI" | "ErgoBars" | nil   -- whose; named in the scheme, accent note and Integrations
Polestar.Theme.SkinId() -> id             -- ui.skin as drawn: a registered skin that has not failed, else "polestar"
Polestar.Theme.SkinKey() -> "polestar" | "halo" | "hearth" | "forever" | "blizzard" | "classic"   -- the built-in look SkinId() is drawn from
Polestar.Theme.SkinChoices() -> { { value, text, addon?, desc?, author? }, ... }   -- built-ins, then registered skins (loads the installed skin addons first)
Polestar.Theme.SchemeChoices() -> { { value, text, addon?, desc?, author? }, ... }
Polestar.Theme.RegisterScheme(id, spec) / RegisterSkin(id, spec) -> ok, message   -- the Skin API (version 2), docs/skins/reference.md
Polestar.Theme.API_VERSION, HasCapability(name), Capabilities(), SkinSurfaces(), SkinInfo(id), SchemeInfo(id), SkinScheme()
Polestar.Theme.SkinVariants(id), SkinVariant(id), SkinToken(name), GuideParts(), TintArt(texture, r, g, b, a)
Polestar.Theme.InstalledSkins(), LoadSkinAddon(id), LoadInstalledSkins()   -- skin addons that declare ## X-Polestar-Skin
Polestar.Theme.SkinArrowStyle(), SkinMapIcons(), SkinMedia(name)   -- read by Nav/Arrow.lua, Nav/Pins.lua
Polestar.Theme.SkinHook(surface, ...), SkinHookValue(surface, ...) -> ran, answer, SkinHooks(surface)   -- a module hands its frames to the skin in use
Polestar.Theme.DrawSkinCard(frame, id, variant?, fit?), DrawSchemeCard(frame, id)   -- the Theme page's picker cards (Polestar_Options/Theme/SkinPicker.lua); fit: the whole window shrunk to a small frame (Install's look thumbnails), never the crop at the least legible scale
Polestar.Theme.PaletteFor(id)
Polestar.Theme.Metric(key, house) -> n   -- a size in the skin in use; `house` in the house style
Polestar.Theme.House(key) -> token | nil   -- the house look's own (Theme/House.lua); nil in every other look
Polestar.Theme.Icon(name) -> name        -- a glyph a skin draws its own way ("bug" -> "flag")
Polestar.Theme.FontKey() -> "opensans" | "game" | "inter" | "fira"   -- ui.font, "skin" resolved
```

**The house look** (`Theme/House.lua`, loaded before `Theme/Theme.lua`):
Polestar gold, the status and subject colours every look starts from
(`SHARED`), the colour schemes (`SCHEMES`), the type ladder (`ROLES`) and
the frame painters (`HOUSE_PAINT`, handed Theme.lua's paint helpers by
`House.Bind` as Theme.lua loads). Theme.lua takes them as its own locals; the
Skin API fills the same tables. The house's sizes stay each module's own
constants, read through `Theme.Metric(key, house)`. What the house look alone
draws (the 0.3.8 glow-up, docs/DESIGN.md "The House Look's Own Touches") is
its own `TOKENS`, read through `Theme.House(key)`: the token while the house
skin itself is drawn (`Theme.SkinId()` is `polestar`), nil for every other
look, a skin built on the house look and a picker card of another skin
included, where the caller keeps its own way.

**Skins** (`ui.skin`, Appearance > Windows > Frame): `polestar`, the house
style everything below describes (the default); the two directions of the
design handoff, `halo` (Forever · Halo: no frame, a dark veil with soft edges,
an off-white ladder, the game's gold, Fira Sans) and `hearth` (Forever ·
Hearth: an inn by the fire, in Polestar's own art: walnut grounds lit from
above by an ember light, parchment text, copper hairlines, an ember accent,
the game's font); and the game's own looks, `forever`, `blizzard` and
`classic` (below). `Theme.GameSkin()` is true for the game's looks alone: the
client's check boxes, sliders and red buttons, its font and hard shadow. A
skin brings:
- its palette (`Theme.SKIN_PALETTES`: the handoff's tokens as given, washes
  included; the game's looks start from `GAME_BASE`, the client's colours);
  the scheme, ground colour, brightness, band and shadow are the house
  style's (their options are greyed out in a skin); the player's own accent,
  window border and arrow colours win in every skin. Tokens the skins added
  (`textOff`, `title`, `link`, `todo`, `later`, `manual`, `skipped`,
  `arrive`, `veil`, `veilWindow`, `menuBg`, `inputBg`, `control`,
  `accentLine`, `padSelect`, `chipAccent`, `separator`, `rowLine`, `icon`,
  `iconHover`, `buttonText`, `personName`, `tabRest`) exist in the house
  style too, as their house equivalents; `menuBg`, the ground of the menus
  and popups that open over other frames (a panel marked `psMenu`: the
  dropdown menus, a setting's cog, Quick settings, the settings search's
  list; the tooltip), is never see-through: the panel colour at full
  opacity in the house style, solid in the other built-in looks (the game
  looks lay their menu art over it at the game's own 92.5 %), a skin's own
  held at 0.97 at least;
  `ember` (the firelight) is read by Hearth's own painters alone;
- its paints (`Theme.SKIN_PAINT`, falling back to the house paint): Halo's
  veil (Media/UI/veil-soft, nine slices laid 24 units out); Hearth's board (a
  bg → bgBottom gradient on its own texture, `psSkin.kit.board`, so the house
  fill stays flat), the ember light along every window's top edge (the lower
  half of Media/UI/glow, added, `psSkin.kit.ember`), planks for its buttons
  and dropdowns, recesses for tiles and tick boxes, a copper hairline by the
  window border setting (#7A4A22 by default) and the house drop shadow; the
  guide window's mantel band and tab planks are its own (UI/GuideFrame.lua).
  A frame painted in another skin is cleared first, so a switch and back
  leaves it as it was;
- its fonts (`ui.font` "skin", the default: the game's in the house style,
  Fira Sans in Halo, the game's in Hearth and the game's looks), its type sizes and text shadow;
- its sizes (`Theme.Metric`): setting rows, buttons, menus, dropdowns,
  sliders, the guide window (`readMetrics` / `GF.ApplySkin`), the shell
  (`W.SHELL` reads them) and the guide menu. The big windows take them as they
  are built.

The arrow follows the skin (`nav.arrowStyle` "skin", the default: 3D in the
house style, the `halo` dart in Halo, the `hearth` dart in Hearth and the
game's looks; Nav/Arrow.lua). The game's looks' far dart is its baked gold;
Hearth's is tinted in the accent (ember by default), as Halo's and every
dart up close. The skins' textures are drawn by `tools/media/skins.js`.

**Skins and schemes from other addons** (the Skin API, version 2:
[SKINS-API.md](SKINS-API.md), [docs/skins](skins/README.md)). Three files:
`Theme/SkinApi.lua` (resident: the version and capabilities, the built-in
schemes and skins taken as they are, the hooks' dispatch, the facts a picker
shows, installed skin addons), `Theme/SkinCheck.lua` (with the core since
0.4.3, `Polestar_SkinAPI` before: the checks a spec goes through, taken by
`Theme.RegisterScheme` / `Theme.RegisterSkin` as `ThemeInternal.register`)
and `Polestar_Options/Theme/SkinPicker.lua` (with
the settings window: the picker's cards and the presets applied and undone).
A card is a small guide window and the arrow built from frames and painted
with Theme.lua's own paint and font calls (`ThemeInternal.paint`,
`paintFont`, which register nothing for the live repaint) while
`ThemeInternal.drawing` names the card's skin and palette: `Theme.SkinId`
and `Theme.Palette` answer with them, so every painter, metric, font, kit
part and the arrow's dial (`Nav.ReadPalette`, `Arrow.ReadSkin` before and
after) draw that skin whatever skin is in use; a painter that raises there
stands down to the base look's paint without failing the skin. The cards
draw again after every repaint (`Theme.OnChanged`; a card off screen when
it shows next). `UI.SkinWindow(frame, id)` draws the window alone, filling
`frame`, once: the Profiles page's cards draw it under a profile's values
at every layout.
The checks validate a spec (fields, ids, colours, variants, shadow, art tint,
preset, and the legibility floors above: grounds too close to the text are
moved, or the spec refused with `strict`) and fill the same tables the
built-ins use (`SCHEMES`, `SKIN_PALETTES`, `SKIN_FONT`, `SKIN_ROLES`,
`SKIN_SHADOW`, `SKIN_ICON`), keyed by the skin's id. A registered skin
extends a built-in look (`spec.base`, or its variant's), so `Theme.SkinKey()`
(what modules key their own art by) returns that base and `Theme.SkinId()`
the skin itself; a skin's resolver (`spec.resolve`) is asked with the
player's context on every palette build and on a new zone (`CTX`, a repaint
only when its answer changed). `paint(frame, kind)` runs the skin's own
painter (`spec.paint[kind]`, `guide` / `toast` for psGuide / psLight
windows) under `pcall` with the base look's painter and `Theme.SkinKit`, then
its window shadow and art tint (`finishPaint`). The art modules hand their
frames and parts to `Theme.SkinHook` / `Theme.SkinHookValue` after their own
look: the arrow (`Arrow:OnTheme`), the pins (`Pins.SkinHook`), the guide
window's files (title, rows, layout, render, progress, tabs, the parts a
skin places itself, the menu; the heads-up card's edge in UI/ClassToast.lua),
UI/Toasts.lua (cards and toasts) and the buttons (QoL/Buttons.lua,
Nav/Prompts.lua, UI/Launcher.lua); the hooks of the skin in use are kept as it
changes (`I.onSwitch`), so a point no skin hooks costs one lookup. The first
error of a registered skin's painter, hook, resolver, `onApply` or `onLeave`
is noted (`ns.NoteError`, one chat line) and the skin is off for the session
(`FAILED`), the saved `ui.skin` kept; Theme.Refresh repaints everything in
the house style. A saved `ui.skin` / `ui.scheme` naming an unregistered one
draws the house style until it registers, then applies at once; an installed
addon that declares it (`## X-Polestar-Skin`) is loaded for it at login, when
the player picks it, and when the settings list the skins. A refused skin the
player chose says so once in chat. The example addon
`addon/Polestar_Skin_Example` is never shipped (forge-release's list is
closed) and the install check skips `Polestar_Skin_*` folders.

The arrow's look (Settings > Arrow, `Nav/ArrowOptions.lua`; the `nav.arrow*`
keys registered in Nav/Arrow.lua, each default the old look): glow on/off and
strength, the arrival ring's colour and pulse, where the colour starts
shifting (`nav.arrowNearRange`, colour only), turning speed, the distance,
label and time's size, colour, font, outline, position (under or over the
dial), label lines and width, a backing plate, opacity in combat, and a faint
ring with no goal (`nav.arrowNoTarget` "dim", mode `idle`, no OnUpdate work).
Region construction is `Arrow.BuildDial(parent)`; the paint functions take a
dial, so the page's preview builds sandbox dials and paints them through
`Arrow.PaintDial` / `Arrow.PulseDial` with no target, sampling or Nav hook;
the skin picker's cards paint theirs in another skin after `Nav.ReadPalette`
and `Arrow.ReadSkin` (the colours, the skin's dart and glow, read again).

**The game's looks** (Theme/Looks/GameSkins.lua, with the core since 0.4.3) draw Polestar in the client's art,
the three looks EllesmereUI offers on the Forever client (its visual spec
only; nothing of that addon is used), composed as the client's own FrameXML
composes its windows: SharedUIPanelTemplates (ButtonFrameTemplateNoPortrait,
InsetFrameTemplate, UIPanelButtonTemplate, UIPanelCloseButton), the
NineSliceLayouts with the Forever client's offset overrides, and the Settings
panel's controls (MinimalTab, the minimal check box, MinimalSliderWithSteppers,
WowStyle2Dropdown, MinimalScrollBar, the MenuStyle1 menu ground). Each look is
a kit of parts by role (`Theme.KITS`), drawn by `Theme.Kit*` helpers the
widgets and the guide window call, and kept in `frame.psSkin.kit` so a skin
change hides them:
- the big windows (shells, dialogs) are the template's Bg: its metal frame
  lies outside them, with the title bar above (a drag strip and the title on
  it) and the close button on its corner; the sidebar an inset, gold setting
  labels and list rows (`rowLabel`, `navRest`). Under the content: Forever
  the Settings panel's flat black ground (SettingsFrameTemplate, where the
  Settings tabs and controls are at home), Blizzard the rock with its top
  streaks;
- the guide window and the toasts (`psLight`): Forever's bronze micro menu
  line round the whole window, tab strip included, with the Settings tabs on
  the Settings divider at the strip's foot (each tab's outline stops
  `tabClear` under the window's edge and `tabGap` in from its sides, so it
  closes as a tab does: #312); Blizzard's own damage meter, apart from
  Forever's look (its window's ground cut at its slices with no other fill,
  its flat charcoal header over the tab strip and navigator, `kit.headerFill`,
  grey hairlines, its selected row flat grey, `kit.rowFlat`, for the active
  tab and the current goal, the header's buttons and a tab's or card's close
  as their glyphs alone, `kit.bareIcons`, no ornament under the focus,
  `header = false`), the toasts and cards in the alert toasts' frame;
  Classic's chat frame (the tooltip tile in the window colour under the chat
  tab's rim, its tabs cut from the chat tab sheet) with a toast as the
  game's tooltip. A tab's red close button is 14 high in Forever and
  Classic, on the middle of its tab's art; the tab's text ends 6 clear of
  the close in every game look (metric `guideTabClosePad`), and Classic's
  rests at full strength (`guideTabCloseRest`);
- atlases the client draws sliced (UiTextureAtlasElementSliceData) are cut at
  the same margins (`ns.GameArtSlice`);
- the waypoint arrow and the map marks: each look's own dart and medallion
  (`Theme/Looks/Parts.lua`), given as a skin addon's `media` is and read
  through the same lookup (`Theme.SkinMedia`; an `atlas:` part drawn by
  `Theme.SetArt`): Forever's quest arrow and the campaign quest's shield,
  Classic's world map arrow (`UI-WorldMapArrow`, the vanilla silver arrow
  at 64 px, the client's sharpest) and the minimap's dark disc, Blizzard's
  Polestar's own dart in its accent, the damage meter's light grey, edged in
  the meter's black (`dartEdgeTint`), and the quest marker: the client has
  no crisp neutral arrow (its navigation arrow is 22 by 18). A dart of the
  client's (`dartArt`) shows in its own colours with no edge while far; each
  takes the arrival colour (or the player's own arrow colour) as the house
  dart does. Every dart is square art pointing straight up, turned by the
  heading alone. The client's art sits in its own outline and shadow margin,
  so a part is drawn larger than its square (`dartScale`, `medallionScale`)
  to show at Polestar's size.

Sources: `forever` names atlas elements (the Forever client draws its own
-c60 art for them); `blizzard` draws the same elements in their retail art,
which still ships with the client but which SetAtlas does not draw there, by
file ID and coordinates from `Theme/Looks/GameArt.lua` (generated with the slice
margins by `node tools/polestar.js media game-art`, tools/media/game-art.js);
`classic` names the vanilla files, composed as InterfaceOptionsFrame and the
chat frame compose them: the dialog box's tile and 32-unit border with the
header plate on its top edge round the big windows, the options list's box
(a tooltip border at 40 % grey) for the sidebar, panels and cards, the game's
tooltip for menus and toasts, the options slider's border, the input box, the
quest log's gold and silver title highlights, and the XP bar's purple in the
cast bar's frame. Every backdrop is drawn piece by piece (`Theme.KitEdge`
cuts the edge file as BackdropTemplate does, the top and bottom edges in the
corner form of SetTexCoord), never through a BackdropTemplate frame, so the
previews draw it and nothing sits between a window and its content.

No client art is copied into the addon; the kits name files and atlases. With
POLESTAR_CLIENT_ART holding the client's UI textures decoded to <fileID>.tga
plus atlases.json and files.json, `node tools/polestar.js preview` draws them
(SetAtlas, GetAtlasInfo and file paths resolve) and renders the local-only
`skins-game-*` scenes into that folder.

**Colour schemes** (`ui.scheme`, `Theme.SCHEMES`): Dusk (default: Night's
navy lifted to dusk), Night (the original deep navy-black, values unchanged),
Graphite (neutral, lighter), and EllesmereUI (offered only while it is
installed; grounds derived from its `S.GetPanelColor()`, its accent). A scheme
is data: the grounds, the text ladder, ink, shade, scrim, onAccent and shadow;
the subject and status colours are shared. No light scheme ships: transparent
mode and the arrow draw text straight on the game world, where it must be a
light ladder with a dark outline, and the starfield band has no daylight form,
so a light scheme could not reach every surface.

**Resolution** (`Theme.Palette()`, rebuilt on any look setting change), per
colour: the user's own value > "Match EllesmereUI" (installed and on) > the
scheme.
- Accent: `ui.accent` (`false` or `{ r, g, b }`) > the class colour when
  `ui.classAccent` (default off; `C_ClassColor`/`RAID_CLASS_COLORS`, moved
  toward the text colour until it reads at 4.5:1 on the panel) > EllesmereUI's
  when `ui.matchAccent` (default on) or the EllesmereUI scheme > Polestar gold.
  One source at a time: turning one of `ui.accent`, `ui.classAccent`,
  `ui.matchAccent` on turns the other two off.
- Grounds: `ui.bgColor` (`false` or `{ r, g, b }`; every ground derived from it
  by Dusk's lightness steps in OKLab) > the scheme; then `ui.brightness`
  (-1..1, every ground's OKLab lightness by up to ±0.2); then the legibility
  guard: if any ground would carry primary text under 7:1, secondary or muted
  text under 4.5:1, or a subject/status colour under 4.5:1 (not on the sky),
  every ground is darkened together by the least lightness that restores it.
- Ground opacity: `ui.bgOpacity` for every window skin.
- Font: EllesmereUI's when `ui.matchFont` (default off) and installed, else
  `ui.font` (`skin` by default: the skin's | `opensans` | `game` | `inter` |
  `fira`; CJK clients use the game font for bundled faces). A string holding Hangul, kana or Chinese
  characters on a client whose locale does not draw that script (a player's
  name in Chinese on an English client) takes the client's font for it
  (`Theme.ScriptFont`: Fonts\2002.TTF, Fonts\ARKai_T.ttf), checked again
  whenever the text changes.
- Text size: `ui.textSize` (0.8–1.4, default 1; Theme > Type) scales
  every role's size in `Theme.FontSpec` (`Theme.TextScale()`, rounded to half
  a point), apart from `ui.scale`; `ui.headingSize` (hero, display, title,
  heading) and `ui.smallSize` (small, caption, number), 0.7–1.6, move those
  roles on top of it; `Theme.SetFontScale` one string on top of that. A change
  repaints every fonted string at once (they are looks `Theme.Refresh` follows).
- Headings: `ui.headingFont` (`body`, the default: the text's face, EllesmereUI's
  included | `skin` | `opensans` | `game` | `inter` | `fira`).
- Outline and shadow of every fonted string: `ui.fontOutline` (`none` |
  `outline` | `thick`; a string outlined for the world keeps at least OUTLINE)
  and `ui.textShadow` (`skin`: the skin's own | `soft` | `hard` | `none`).
- The player's own text and name colours, in every skin: `ui.textColor`,
  `ui.textDimColor`, `ui.textMutedColor` and `ui.colors.<subject>`
  (`Theme.SUBJECTS`; `false` or `{ r, g, b }`), each held to its floor: a pick
  that does not read is moved toward the text colour until it does (the ladder
  at 7:1 / 4.5:1 on every opaque ground, a name at 4.5:1 on the lightest place
  it sits). House style only: `ui.panelColor` and `ui.sidebarColor` (`{ r, g,
  b[, a] }`), before the brightness and the ground guard.
- Depth and light, in every skin: `ui.hairlineOpacity` (0–3, the border,
  divider, separator and row-line washes against the skin's),
  `ui.shadowStrength` (0–2, the `shadow` token's alpha), `ui.starAlpha` (0–1,
  the band's stars), `ui.haze` (the header haze), `ui.rim` (`Theme.ShowsRim()`,
  the accent rim of `W.Rim`).
- Motion: `ui.animSpeed` (0.5–2) divides every `Polestar.Anim` tween's
  duration, after `ui.reduceMotion`.
- Settings from before schemes: a stored accent equal to the old gold default
  is dropped at load (Theme.lua's `migrate`); any other stays the user's own.
- Window frame (the `window` skin of every top-level window, live):
  `ui.border` (default on) and its thickness `ui.borderSize` (1–4 physical
  pixels, growing outward; `Theme.WindowBorder()`), its colour the
  `windowBorder` token: `ui.borderColor` (`false` or `{ r, g, b }`) > the
  accent at 80% when `ui.borderAccent` > a registered skin's own
  `windowBorder` token > the scheme's `border` hairline (the two player
  sources turn each other off); `ui.shadow` (default on) for the drop
  shadow; `ui.band` (default on, `Theme.ShowsBand()`) paints every header band
  clear when off (a band standing in for missing zone art stays).
- The arrow: the `arrow` token is `nav.arrowColor` > the accent; `arrowNear`
  is `nav.arrowNearColor` > success. Their `arrowText` / `arrowNearText` forms
  carry the arrow's text, lifted toward the text colour until they read at
  4.5:1 on the lightest ground (`Theme.Legible`'s rule); the arrow, its ring,
  the map target pin and the route stops wear the colours unchanged.

EllesmereUI is read only through its documented skinning API
(`EllesmereUI.RegisterSkin`, `S.GetAccentColor`, `S.GetPanelColor`, `S.GetFont`,
`S.OnLooksChanged`); its frame primitives are not applied. ErgoBars, a whole UI
for Forever, offers the same contract as `ErgoBarsLooks.RegisterSkin` (the same
`S` calls, handed over at `PLAYER_LOGIN`), so Polestar follows it on the same
path when EllesmereUI is not installed; EllesmereUI wins when both are.
`Theme.SkinProvider()` names which, and the "ellesmere" scheme and the
Integrations section carry that name. Every surface paints
from tokens (`W.Color`, `W.Painter`, `Theme.Skin`, `Theme.Band`), so a scheme or
colour change repaints live without a reload.

When a repaint runs: a plain look change is a full refresh (`Theme.Refresh`):
what shows is painted at once, and a coloured region, painter or greyed-out
setting row that a hidden frame above it keeps out of sight (another settings
page, a closed window) is painted when that frame shows next, from its own
OnShow (`Theme/Widgets.lua`: `staleColor`, `stalePaint`, `W.RefreshShown`); an
object hidden itself is painted at once, its painter may be what shows it.
Strings take a new font only when a font input moved. A slider or the colour
wheel dragged writes each value live (`ns.Live`): the next frame repaints the
colours that changed on what shows (`Theme.LiveChanged()`, the listeners
registered with `Theme.OnChanged(fn, true)` left out), and the drag's end
settles it with one full refresh (`ns.SettleLive`; the colour wheel's 0.25 s
after its last value).

## Nav

```lua
Polestar.Nav.SetTarget(map, x, y, label, f, stop, z)   -- user picked a goal; overrides the engine waypoint until the step changes;
                                                        -- stop: what stands there ("dungeon", "trainer", ...), for the hand-off below;
                                                        -- z: the height of the NPC or object there, optional (the walk ends on its floor);
                                                        -- returns the override (the target table) or false
Polestar.Nav.ClearTarget()
Polestar.Nav.ReleaseTarget()                           -- the point picked by hand lets go; the engine waypoint is guided to again
Polestar.Nav.IsOverride() -> bool                      -- the arrow is on a point picked by hand ("your own waypoint")
Polestar.Nav.StartTrip(target, name, label, ends) -> trip | nil   -- SetTarget's target becomes a trip (below); ends "arrive" (default) | "instance"
Polestar.Nav.Trip() -> { target, name, label, ends, inside } | nil   -- the trip under way, while its target is the one shown
Polestar.Nav.EndTrip(arrived) -> ok                    -- back to the guide: the trip's target lets go
Polestar.Nav.BackToGuide() -> ok                       -- any point picked by hand lets go (a trip as EndTrip); false on the guide's own
Polestar.Nav.MoveTarget(target, map, x, y) -> ok       -- a point of your own that moves (a party member): the same target, its arrival kept (one chime)
Polestar.Nav.Hold(map, x, y, label, f, z) -> target | nil  -- the arrow held there over every other target until Unhold (the death helper); z: the floor's height there, optional
Polestar.Nav.Unhold()
Polestar.Nav.IsHeld() -> bool
Polestar.Nav.GetTarget() -> waypoint | nil
Polestar.Nav.GetDistance() -> yards | nil      -- to an area target's edge, 0 inside it
```

Settings live under `nav.*`; `nav.distanceUnit` (`"yards"`, the default, or
`"metres"`) sets how distances read, and the arrow redraws its distance as
soon as it changes. Nav hides itself in instances, on taxis, and when
the target is on another continent (shows the zone name instead). Where the
client gives no player position (the Deeprun Tram is a map of its own, Map
369, with no UiMap), `Nav.Sample` returns "instruction" while the route's
current leg is a ride, flight or hearth, so the arrow keeps that leg's glyph
and caption ("Take the tram to Stormwind"), and "nopos" otherwise: the arrow
says "No position here" over its label. It points again as soon as a
position returns.

A target with a height (`z`: a guide goal, candidate or spawn area at an NPC
or object) is not arrived at while the player stands a floor away: within
`max(2r, 20)` yards of it, `Walk.Floor` more than 8 yards above or below the
target's height sets `Nav.FloorHint()` to "down" or "up", holds "arrived"
off (and ends one), and the arrow shows a chevron of that way left of its
distance. Without a known floor nothing changes.

An area target (a waypoint with `area`, yards: a spawn area) is reached
anywhere within `area + r` of its centre; outside, the distance shown is to
the area's edge. A camp then shows the arrived state with the goal label. An
area objective (`search`) never says arrived: `Nav.Sample` returns "search"
and the arrow says "Search here", the goal label, and "Click the arrow for the
next spot". A left click on the arrow (not a drag) calls
`Nav.NextSpot([index])`, which asks the Engine (`CycleSpot`) for the next spot
while the target is the Engine's waypoint with `spots`. A guide goal's area
shows as its spawn regions (below); any other area target's `nav.target` pin
carries the `area`, so the world map and the minimap draw the area's soft disc
under the target pin. The `nav.spots` layer (world map, under `nav.worldPins`)
marks every other spot of the target as a small pin (an `alt` spot smaller and
fainter, its tooltip "It also spawns here"); clicking one searches there next
(`Nav.NextSpot(i)`). A target of exact points (the waypoint's `exact`, #1944)
marks every other point on the minimap too (under `nav.minimapPins`), one
mark each in place of shaded regions, a point the player checked in the last
300 s (`Engine.SpotChecked`) faintest (alpha 0.35, tooltip "Checked
recently"). TomTom's arrival distance is `area + r`.

Every place the current step's open goals spawn is a region on the map
(`Layers.lua`, read from `Engine.GetGuide().steps[step].goals[i].spots` for
the goals `GetStepView` shows active or pending). `Layers.Regions(goal)`
groups a goal's spots once per goal (cached by the compiled goal table)
through `Polestar.Regions.Of(cs, xs, ys, rs [, work])` (`Nav/Regions.lua`,
shared with the quest objective areas): each
spot's disc (its radius covers its spawns, at least 15 yd, plus 10 yd) joins
the spots on its continent whose discs come within 90 yd, nearest first, while the region stays
at most 700 yd across (a coast of spawns is a chain of regions, not one hull
over the sea). A region is the polygon whose sides touch the convex hull of
its discs from outside (16 sides, 8 under 200 yd), so it covers every spawn
of its spots (`members`: their indexes); `alt` when all its spots are. A grouping past
50,000 pair checks (`Regions.WORK`; only a crafted guide) draws no regions. `nav.areas` holds the target's
goal's regions as `hull` pins in the arrow's colour (alpha 1, `alt` 0.6), on
the world map and the minimap (`nav.worldPins`, `nav.minimapPins`);
`nav.goalAreas` the step's other goals' regions in `place` at 0.6 (`alt`
0.35), on the world map only. A goal of exact points (`Engine.SpotsExact`) has
no regions: the target's goal's points are `nav.spots`' marks, another goal's
are small marks in `place` (0.6, `alt` 0.35) in `nav.goalAreas`, and a While
you're here line's in the accent in `nav.hereAreas`. A point picked by hand
(`SetTarget`) leaves every goal's regions (and points) in `nav.goalAreas`. The
layers are set again only when what they show changed (step, open goals, the
arrow's goal, colours, surfaces), so route and progress updates redraw
nothing.

A gathering area goal (docs/GUIDE_FORMAT.md "Gathering areas"; `Engine.IsAreaGoal`) has no spots and no shape on the
maps. The Engine's waypoint carries the area it leads into (`areaCand`); `Engine.InArea(target, pc, px, py)` says
whether the player is in it: the client's subzone (`aid`, `C.GetZoneText`), or for open ground within 150 yd of its
outline, and out again 15 yd past where they last were in it. Resting there (Nav's `target.roam`, `Nav.Sample()`
"arrived") the arrow's dial wears the profession's glyph (`Arrow.RoamGlyph`, Media/UI prof-*, a gentle alpha swell
unless `ui.reduceMotion`) and the roam line (`Arrow.RoamLines(Engine.AreaRoam())`, mode "roam") in place of
"Arrived": "Roam Red Cloud Mesa for Copper Veins" over "Veins show on your minimap" ("Herbs show …"; beasts: "Roam …
for Durotar Tigers and Scorpids", two names at most, then "and 2 more", over "Loot, then skin them"; a water: "Fish here until 150" over its name),
both wrapped at the arrow's width. A step is named one way wherever it is said: the arrow's and the journey's label
on the way ("Mine Copper Veins in Red Cloud Mesa", `Own.areaLabel`) and the roam line take the action row's words
(`KindCraft.GatherAction` / `GatherObject`: the kinds or beasts the step's areas offer the character).

Node spawn markers (`Nav/Nodes.lua`, data `Core/NodeData.lua` from `profession gathering spawns`): while any
gathering guide's tab is open, active or not, `Engine.TabNodeWants()` gives each tab's current step's wants (its
areas' `nodes`, Skinning's `beasts`, else a collect's item; Fishing every pool; none for a material bought) and
every known spawn of those kinds shows: on zone maps (the world map and `MapCanvas.Add` maps; a stitched world map
through its own canvas projection, as Maps/RouteLines.lua reads it) the kind's item icon, zoomed past its frame and cut round on a soft shadow (no rim), 16-20 px on screen, a
tooltip with its name; never on a continent or the world, nor on a view zoomed out past 22 yd a unit on screen; on
the minimap an 18 px hollow ring, neutral light grey at 75% over a faint dark outline, the same for every kind (the game's yellow tracking dot shows through its 9 px hole; beasts a small neutral dot),
under Pins' frames, at most 80, the nearest. Each kind's points and 200 yd grid are decoded once and kept; a step
change swaps which kinds show. The minimap redraws on `Pins.WatchMinimapView` only; the zone map on MapCanvas'
view events. The window's line under the areas switches that guide's own spawns (`Nodes.GuideSet`, CharState
`gatherSpawns`: only the guides turned off; the markers are the union of the open tabs whose switch is on);
`nav.gatherNodes` (default on; Settings > Map pins) is the master over them all, the line's switch greyed while it is
off; `nav.worldPins` / `nav.minimapPins` and the step-pins pause apply as to Nav's other layers. The
window's line (`Nodes.StepLine`) is one measured line with no glyph and the switch in the count column: the kinds by
name ("Copper spawns on your map and minimap"), else their category ("Ore spawns …"), else "Ore spawns on your map".

While a `SetTarget` override is active the Engine keeps announcing its own
waypoint; `Nav.GetTarget()` is the point actually being guided to. Nav fires
`WAYPOINT_CHANGED` when it sets or drops an override. `ClearTarget` hides the
Engine's waypoint until the Engine announces a different one or the step changes.

`Nav.Hold` sits above both: the death helper (`QoL/Death.lua`) holds the
arrow on the corpse (or the Spirit Healer, the dungeon's entrance) for as
long as the character is a ghost (#1382). A step change, the Engine's next
waypoint, a point picked by hand and another addon's `SetTarget` all go on
underneath without touching the arrow (no replan, no `WAYPOINT_CHANGED`);
`Nav.Unhold` once alive shows what is underneath then (a picked point only
while the step is still the one it was picked on, as an override always is).
While held, `Nav.HiddenWithGuide()` is false. The corpse is held with the
height of the floor the character died on (`Walk.Floor` at `PLAYER_DEAD`,
kept as `QoL.State().diedAt` while it is within 10 yd of the corpse), so the
walk back ends on it: a corpse in a cave, not the ground above it.

#### Materials: gathered or bought (`Core/Materials.lua`)

An item a profession guide both gathers (`collect … gather`) and buys
(`auction`) takes one way at a time (GUIDE_FORMAT.md, "Materials"), and only
the goals of that way apply (`Own.materialApplies` in `goalApplies`), so a
step whose goals all take the other way passes as one for another class does,
and changing a way moves the route at once: Buy picked on a get step brings
the route back to the section's Auction House step, the farm picked goes on
to the gather steps. The way is never stored on a step; only the goals' own bag-count
latches are, as for `collect` and `buy`.

```lua
Polestar.Materials.Way(guide, item, player[, farmMinutes]) -> "gather" | "buy", reason   -- first rule that fits: Self-Found (C_PlayerInfo.IsSelfFoundActive) gathers ("selfFound"); no auction goal for the character gathers ("noBuy"), no gather goal buys ("noGather"); the player's pick ("picked"); else bought when the character can't gather it: a profession or rank it lacks ("skill"), mobs more than Materials.LOW (2) levels above ("low"), a bag count with no place more than Materials.PAST (5) levels past its mobs ("past"), a farm of what is still needed longer than Materials.LONG (45) minutes ("long": farmMinutes(), the Engine's Engine.FarmMinutes(item): the current stretch's need at the farm spot's rate, Core/KindCraft.lua); else gather ("can")
Polestar.Materials.Pick(guideId, item) -> "gather" | "buy" | nil  -- the player's pick (CharState().materials.guides[guideId] = { ways = { [item] = way } })
Polestar.Materials.SetWay(guideId, item, "gather" | "buy" | nil) -- a pick from the get step's ways (nil: back to the automatic way); MATERIALS_CHANGED, Engine.RefreshMaterials
Polestar.Materials.Have(item) -> total, { bags, bank, mail, coming, alts = { { name, count } }, altsCounted }
Polestar.Materials.Stored(item) -> bank, mail, coming
Polestar.Materials.Price(item, count) -> copper | nil, { each, age, source = "search" | "auctionator", short }
Polestar.Materials.NoteSearch(item, rows)                        -- a search's listings: { { price, quantity } }
Polestar.Materials.BuyRows() -> { { guide, guideTitle, section, item, name, toBuy, need, have, price, info } }  -- the running guide's materials whose way is Buy, still to buy, the earliest section first (the shopping list at the Auction House)
Polestar.Materials.Search(item, count) -> bool                   -- at the open Auction House: the game's own buy view of the item, the count filled in once its listings come; one native search out at a time, a click meanwhile waits (the last one wins)
Polestar.Materials.SearchWait() -> bool                          -- a native search is out or waits, or the Auction House's throttle is not ready (MATERIALS_SEARCH on each change)
Polestar.Materials.SearchFailed(item) -> bool                    -- the item's search was dropped by the throttle twice, until its next search or the Auction House closes
Polestar.Materials.ToAuctionator(title, { { item, name, count } }) -> bool  -- Auctionator's shopping list, while it is installed
Polestar.Engine.MaterialRows() -> { { n, title, from, to, rank, items = { { item, name, need, held, toGet, way, reason, buy, price, info } } } }  -- the sections the skill has not passed; what the character holds counts toward the earliest section first
Polestar.Engine.RefreshMaterials()                               -- the ways changed: forget them, evaluate
```

- **Once per evaluation.** The Engine works out each item's way once per
  evaluation and guide (`Own.wayCache`, keyed by `generation`); level-ups and
  skill changes evaluate anyway, and `Engine.RefreshMaterials` drops the cache
  when a way or a setting changes. `Materials.Index(guide)` lists each item's
  gather and auction goals, walking the steps once per steps table (weak).
- **Counts.** Bags live; the bank live while it is open, else as at the
  character's last visit (`BANKFRAME_OPENED`, `PLAYERBANKSLOTS_CHANGED`,
  `BANKFRAME_CLOSED`; before any, what `GetItemCount(id, true)` reports); the
  mail as at the last look at the inbox (`MAIL_INBOX_UPDATE`, cash on delivery
  left out) plus what was bought at the Auction House since
  (`COMMODITY_PURCHASED`, `ITEM_PURCHASED`: it comes by mail); the account's
  other characters of this realm and faction from their Characters entry
  (`mats`), shown always and counted only with `professions.altMaterials`
  (off by default). `Materials.Have` is the one count of what a character
  holds: the auction house buys (`Quests/AuctionBuys.lua`) count quest items
  with it too, so the mail and the purchases on their way count every item;
  the bank snapshot holds the materials of the profession guides and of the
  guides in the tabs (`Materials.Tracked`), never the whole bank, and an item
  it does not hold reads what the client reports. `MATERIALS_COUNTS` follows a
  new bank or mail count.
- **The goal.** A material goal still to do carries `materials` in its view
  (`Own.materialView`: way, reason, need, bags, bank, mail with what is on its
  way, alts, toGet, and on an `auction` goal the price for the count still to
  buy); `UI.MaterialsLine` shows it under the goal ("40 in your bank · 47 to
  buy · ≈ 87s"; the sign is `Theme.Approx`'s, "~" in a face without "≈").
  With the bags short and nothing left to get, the goal is
  fetched instead (`Own.materialPlace`): "Take <item>", from the mail (the
  purchases on their way included) at the nearest mailbox, else from the bank
  at the nearest banker (`Materials.Nearest`, Nav/Nearby.lua), picked again on
  zone changes; the arrow, the step's person and the view's NPC follow. The
  step browser's reason for a step of the other way (`Own.materialWhy`):
  "Gathering this yourself", "Buying it at the Auction House", "Bought at the
  Auction House: needs Skinning 200" (or the levels), "No Auction House for
  self-found characters".
- **Prices.** From the searches the shopping list opens and those the player
  makes for a tracked material (`COMMODITY_SEARCH_RESULTS_UPDATED`,
  `ITEM_SEARCH_RESULTS_UPDATED` into `Materials.NoteSearch`): the cheapest
  listings, up to 40, so a count is priced for that many ("only N listed" past
  them), kept per auction house (realm and faction; the faction alone while
  the client does not give the realm, "Unknown realm") for 14 days and dropped at
  login after; else Auctionator's (`Auctionator.API.v1.GetAuctionPriceByItemID`
  and `GetAuctionAgeByItemID`, caller "Polestar") when it is installed. Shown
  with their age, never a gate.
- **Searching.** `Materials.Search` does at the open Auction House what a click
  on the item in the game's browse list does
  (`AuctionHouseFrame:SelectBrowseResult` with `C_AuctionHouse.MakeItemKey`,
  once `GetItemKeyInfo` has the item: `ITEM_KEY_ITEM_INFO_RECEIVED`), then
  fills in the count to buy through the window's own quantity event
  (`CommoditiesQuantitySelectionChanged`) once the listings are there.
  A buy view already up only takes the new item and sends nothing (its list
  queries when it comes up), so there the search also asks for the listings
  as the view's refresh button does (`AuctionHouseFrame:RefreshSearchResults`).
  The server throttles these queries (`C_AuctionHouse.IsThrottledMessageSystemReady`
  and the `AUCTION_HOUSE_THROTTLED_*` events, which name no query: one sent
  too soon is queued, one queued behind another dropped). One Polestar search
  is out at a time and goes only while the throttle is ready; a search while
  one is out or the throttle is busy waits, the last one winning, and goes on
  `AUCTION_HOUSE_THROTTLED_SYSTEM_READY` or once ours is answered (its
  results event, or the throttle's response after our message went out: an
  item with no listings may bring no results event). A message dropped before
  ours went out was ours: sent again once, dropped again it is
  `Materials.SearchFailed`. One unanswered after `Materials.SEARCH_TIMEOUT`
  (5 s) is let go; `AUCTION_HOUSE_CLOSED` clears it all. The gamepad's
  browse query is the same, answered by `AUCTION_HOUSE_BROWSE_RESULTS_UPDATED`.
  Buying stays the game's Buy Now, the player's own click; nothing else of the
  Auction House is touched (no scans, no favourites), and nothing queries
  without the player's click.
- **On screen.** The get step's ways (`UI/GuideFrameKindCraft.lua`, the
  `get` region over `KindCraft`'s model: GUIDE_FORMAT.md, "Materials") are
  the one place a way is picked, a click on one is `Materials.SetWay`; the
  shopping list beside the Auction House reads `Materials.BuyRows`. Nothing
  asks for a guide-wide way (0.4.4 took away the heads-up card, the Materials
  window, its menu rows, `/polestar materials` and `professions.materials`;
  the migration `materialsAskGone` drops that setting, and the login drops
  the saved guide-wide `mode` and the card's `asked`, keeping the picks).
  Options: Guide › Automation › Profession guides
  (`professions.altMaterials`).

### Nav API — journeys for players and other addons

`Nav/Journey.lua` and `Nav/Nearby.lua` (adapted from Shortest Path Forever by
Cillian Berragan, GPL-3.0-or-later, with permission). Every target they set
is a `Nav.SetTarget` override, so it is routed (and timed) like any goal and
dropped when the guide's step changes.

```lua
-- Public, for other addons. Points: a uiMapID and x, y as 0-1 fractions (as TomTom and C_Map).
Polestar.Nav.API.version                      -- 1
Polestar.Nav.API.Estimate(fromMap, fromX, fromY, toMap, toX, toY) -> seconds | nil, "invalid" | "unknown" | "busy"
    -- the travel planner's estimate (Nav.EstimateTravel: flights, boats, timetables, cached a few
    -- seconds per start cell and destination), else a straight run on one continent; fromMap nil:
    -- from the player, the Hearthstone counted. An uncached call runs a full route plan
    -- (up to its 40 ms cap). Once a frame has spent 25 ms planning estimates (Polestar's own
    -- included) no new plan starts for the API and the answer is nil, "busy": ask again next frame
Polestar.Nav.API.Navigate(owner, map, x, y, title) -> true | false   -- owner: a non-empty string
Polestar.Nav.API.Cancel(owner) -> true | false  -- that owner's target, while it is the one shown, lets go
Polestar.Nav.API.Active() -> active, owner      -- anything guided to; owner while an API caller's target shows
-- Minor 1 (Polestar.Nav.API.minor): for an addon that shows Polestar's target itself (a world pin, a bar)
Polestar.Nav.API.Target() -> t | nil            -- a new table each call: { map, x, y, title, kind, quest, area,
    -- search, handedOff, next }; map, x, y in C_Map's terms (0-1 of the map's live frame, Nav.LiveCoords);
    -- quest only > 0; next = { map, x, y, kind, title }: the end of the leg the arrow is on while more legs
    -- follow (the flight master, the landing), path nodes on the way (a `via` leg) skipped, else nil
Polestar.Nav.API.Follow(owner, fn, { pin, shows }) -> true | false  -- fn() the frame after the target or the
    -- route changes (many changes in one frame: one call); again for the same owner replaces its options
Polestar.Nav.API.Unfollow(owner) -> true | false
Polestar.Nav.API.Dismiss(owner) -> true | false -- a follower's player let the target go: as Nav.ClearTarget
-- Internal
Polestar.Nav.journey.PlanTo(map, x, y, label, f) -> ok   -- onto the zone under a continent spot; refuses open sea
Polestar.Nav.journey.Estimate(from, to, budgeted) -> seconds | nil[, "busy"] -- from, to = { map, x, y, f } (percent); from nil: the player; "busy" only when budgeted (the API)
Polestar.Nav.nearby.Find(kind, skillLine) -> place, seconds | nil, "kind" | "codex" | "combat" | "none"
Polestar.Nav.nearby.Go(kind, skillLine) -> ok           -- weapon: skillLine is the weapon skill's line, or nil for any
Polestar.Nav.nearby.Weapons() -> { { line, label, known, level }, ... }   -- the weapons the class can use that a master of its side teaches
Polestar.Nav.nearby.MenuItems() -> items                  -- the guide window button's list (vendor first; a weapons page)
Polestar.Pins.MinimapCursor() -> dNorth, dWest | nil      -- yards from the player to the cursor on the minimap
```

- **Followers** (minor 1). An addon that shows the target itself follows it:
  `Follow` with `pin` (it sets the game's waypoint) makes the Blizzard
  waypoint bridge step aside (`Nav.FollowerPins`); with `shows` (it shows the
  target on screen) the arrow steps aside too while
  `nav.arrowToFollower` ("Let a following addon show the way", Other
  waypoints, off) is on (`Nav.FollowerShows`). While any addon follows and
  the arrow is hidden, Nav samples every 0.25 s itself (`Nav.Sample`, the
  arrow's own sample): the player's floor is followed only by sampling
  (Walk.Aim), so without it a route from the Ruins of Lordaeron went by the
  Undercity's lift all the way out. `Dismiss` is `Nav.ClearTarget`: the
  guide's goal stays hidden until the guide moves on.
- **Plan to anywhere** (`nav.mapPlan`, on): Shift-click empty space on the
  world map (a canvas click handler, so it takes the click before the map
  zooms) or the minimap; Alt-click anywhere on the world map, its icons
  included (`GLOBAL_MOUSE_DOWN`; the icon's name labels the target), except
  Polestar's own clickable pins. The label is "Zone x, y". Shift- or
  Alt-clicking within 1.5% of the map's width (8% of the minimap's radius) of
  the shown pick, or Shift-clicking its pin (`Pins.OnWorldClick`; Polestar's
  pins are its own frames, `Pins.WorldPinOf` tells them under the mouse),
  lets it go. With a chat edit box
  open Shift-click stays Blizzard's (links into chat). A spot on no zone (open
  sea, the world map, the minimap's corner) prints one line and plans nothing.
- **Ownership**: a target replaced by another is not the owner's while it is
  away; while the death helper holds the arrow (`Nav.Hold`) the owner's target
  waits underneath and is theirs again once it lets go.
- **TomTom stand-in** (`nav.answerTomTom`, off): while TomTom is neither loaded
  nor enabled in the AddOns list, the global `TomTom` answers `AddWaypoint`,
  `AddMFWaypoint`, `AddZWaypoint` (0-100), `AddWaypointToCurrentZone`,
  `RemoveWaypoint`, `ClearWaypoint`, `ClearAllWaypoints`, `SetCrazyArrow`,
  `IsValidWaypoint`, `WaypointExists`, `GetDistanceToWaypoint`, `GetKey` and
  `SetClosestWaypoint` through `API.Navigate("TomTom", ...)`, one waypoint at a
  time; `corpse` waypoints (the death helper's job) and `from = "Polestar"`
  ones are refused. Any other method name with an upper-case first letter
  (TomTom's style) is a no-op returning nil, so an addon calling more of
  TomTom's API never errors; fields (`TomTom.db`, profiles) are not provided
  and read as nil. The global is taken at login, once every addon has loaded,
  so an addon bringing its own TomTom-compatible global keeps it; it is given
  back (cleared) when the setting goes off or TomTom loads. `Nav/Bridges.lua`
  mirrors into TomTom itself only (installed and enabled:
  `Compat.AddOnPresent("TomTom")`), never into this stand-in, Shortest Path
  Forever's own (a waypoint there starts a journey of its own, which Polestar
  steps aside for, #306) or another addon's TomTom-compatible global (a
  waypoint addon's makes the mirror its own arrow's when it has none: a second
  arrow on Polestar's target). Default off: the
  stand-in has methods only, so an addon that finds the global and reads
  TomTom's settings (`TomTom.db`, its profile) would error; the option ("Let
  other addons set waypoints", Options, Integrations, TomTom) says so. With it
  off nothing sets `TomTom` and `/way` is not claimed.
- **Following TomTom** (`nav.followTomTom`, off; real TomTom only): hooks on
  TomTom's table: `SetCrazyArrow(uid)` points Polestar's arrow at that
  waypoint (not `corpse`, not `from = "Polestar"`), `RemoveWaypoint` and
  `ClearWaypoint` of it let it go ("Remove all waypoints" clears through
  `ClearWaypoint` alone). Waypoints TomTom restores at login are followed one
  frame after `PLAYER_ENTERING_WORLD`, the one its arrow was left on, unless
  something is picked already. A followed waypoint is not mirrored back.
- **TomTom's arrow** (`nav.useTomTomArrow`, off; real TomTom with
  `nav.tomtom`): `Nav/Bridges.lua` mirrors the target with `crazy` and
  Polestar's arrow hides while `Nav.TomTomArrowGuides()`: the player and the
  target on one continent, or either unknown. TomTom's arrow measures no
  distance to a waypoint on another continent and hides itself there, so on
  the way to one Polestar's own arrow and its route guide (#1325), and give
  way to TomTom's on arriving (`ZONE_CHANGED_NEW_AREA`, `Nav.Refresh`).
  While it guides a route, the waypoint is the current leg's stop
  (`Travel.Stop`: a flight master, a dock, a portal), moved on at every
  `ROUTE_CHANGED` and `ROUTE_ADVANCED` (an unchanged stop is not sent again),
  and the target once the last walk begins: from Booty Bay to Grom'gol with
  the flight known, Booty Bay's flight master, not the far target up the
  coast (#1834). As a mirror only (TomTom's arrow off) it stays on the target.
- **`/way`** (with `nav.answerTomTom`): claimed at login (`SLASH_POLESTARWAY1`)
  only when TomTom is not loaded and no `SLASH_*` global spells `/way`.
  `/way [#mapID | zone] x y [title]`: the zone is any name under the player's
  world, exactly, the one zone it begins, else the one it is part of
  ("barrens"); several print their names. `/way reset` clears.
- **Nearby services** (`/polestar near <kind> [profession]`; `nav.nearbyMenu`
  adds a "Nearby services" submenu to `MENU_WORLD_MAP_TRACKING` and
  `MENU_MINIMAP_TRACKING`): kinds trainer (profession, by skill line, or any),
  class, weapon (a weapon skill's line, or any), repair, reagents, vendor,
  food, general, arrows, bullets, ranged, innkeeper, bank, mailbox, auction,
  flight, stable. Food, arrows, bullets and ranged are vendors by what they sell:
  `forge data codex` gives every NPC an item lists as its vendor a role from
  the item's class and subclass (`sells_role` in forge-data's
  `codex/merge.rs`, with `sellsRole` in `tools/lib/codex/build.js` in step:
  `sells:food` 0/5, `sells:arrows` 6/2, `sells:bullets` 6/3, `sells:ranged`
  2/2, 2/3, 2/18). General goods go by the vendor's title instead
  (`is_general_goods`, `sells:general`), as no item tells them apart: cooks
  sell the same flint and wood. Vendor and these kinds
  leave out NPCs that are also trainers (`without`: the data lists Forever's
  Junior trainers as vendors, and they sell the player nothing), and their
  target names the NPC's title ("Keina (Bowyer)", `titled`). Weapon masters are the NPCs of
  `WEAPON_MASTERS` (the weapon skills each teaches, noted by hand) of the
  player's side. Mailboxes are the Codex's objects with the mailbox flag
  (`object`: `Codex.Each("object")` and `Codex.Object(id).mailbox`, walked
  once and cached), of the player's side or of both; one with no known side
  never counts.
  Places are the Codex's NPCs with that role (`Codex.WithRole`, loaded on
  demand, never in combat), friendly to the player's faction and outside
  instances; reagents are vendors listed in `QoL.data.reagentVendors` (`qol
  build`: a vendor whose subtitle names reagents); the class trainer is
  `Engine.NearestClassTrainer()`. A profession trainer must also teach the
  character's next rank and accept their skill (`ProfessionTrainers`, from the
  Codex's `profession` records, #3784); when none on the player's side does,
  one chat line says so and the arrow stays where it was. The nearest spawn
  of each NPC by straight line (the player's continent first), the six nearest
  of those estimated by
  `Journey.Estimate`, the quickest becomes the target and one chat line names
  it, its zone and the time.
- **The guide window's button** (`nav.nearbyButton`, on: Options, Guide,
  Arrow & routes): an icon left of the bug, Skip left of it (left of the bug
  when it is off). Its menu is `Nearby.MenuItems()`: the services, a trainer
  per profession the character has, Vendor, a page of `Nearby.VendorPage()`
  (Nearest, Food & drink, and Arrows, Bullets, Bows & guns only for a class
  that can use a bow or crossbow, a gun, or either: `Nearby.Fits`, by
  `Gear.PROFICIENCY`; the map menus' Vendor submenu lists the same), and
  Weapon master, a page of
  `Nearby.Weapons()` (a known weapon, by `Compat.IsPlayerSpell` on its
  skill's spell, and polearms before level 20 are listed and off); off in
  combat.
- **The trip back to the guide.** `Go` starts a trip (`Nav.StartTrip`, the
  service's name and kind). `Nav` fires `NAV_ARRIVED(target)` once per
  arrival; on the trip's target, `Nav.EndTrip(true)` releases it and the
  arrow is back on the guide's step. Any other target (a goal clicked, a map
  click) ends the trip quietly. `NAV_TRIP(trip)` fires as a trip starts and
  `NAV_TRIP(nil)` as it ends. On the way, the guide window shows a banner
  and the button's list a first entry, both "Back to the guide"
  (`Nav.EndTrip()`).
- **Trips are Nav's** (#1686), for every "take me there": nearby services,
  a dungeon's entrance (the Dungeons page's "Guide me to the entrance" and
  the world map's dungeon pins, `ends = "instance"`: it ends through the
  instance's portal, going in, or coming out when it was started inside;
  reaching the door is not the goal), the training and riding banners'
  Show (`Class trainer`, `Riding trainer`), the class card's Show me (a
  quest giver) and a party member picked on the party panel (`Party`: one
  target moved with them by `Nav.MoveTarget`, so standing by them is one
  arrival and one chime; it also ends once they leave the party, go offline
  or have no place the client gives), which end on arrival. A point set on
  the map, by `/way`, another addon or a goal of another step is the
  player's own and stays until the step changes or they let it go: the
  arrow's menu (right-click, or a click on the journey's current step) and
  the journey panel's header x both say "Back to the guide"
  (`Nav.BackToGuide`).

### Hand-off to Shortest Path Forever

`Nav/Handoff.lua` (`Nav.handoff`; loaded after the other Nav modules). With
[Shortest Path Forever](https://github.com/cjber/shortest-path-forever)
installed (its global `ShortestPathForever.API`, `version` 1 or 2, with
`Cancel` and `NavigateRoute` or `Navigate`; a later `version` counts as not
installed; every other function checked before it is called, as its `minor`
grows) the two never guide at once:

- **Hand-off** (`nav.spfHandoff` on; an option, off by default since 0.2.5:
  Options, Integrations, Shortest Path Forever: "Hand guiding to Shortest
  Path Forever", shown only with it installed): Polestar's target is guided
  by it and Polestar's own guidance steps aside.
- **Yield** (the option off, the default): Polestar guides, and steps aside
  exactly as it does when handing off while Shortest Path Forever runs a
  journey that is not Polestar's (`Active()` true and no
  `CurrentStop("Polestar")`: one the player started there, or another
  addon's). It looks on `Subscribe`'s news (else on Nav's once-a-second
  tick), at `PLAYER_ENTERING_WORLD` and when the option is turned off; never
  in combat (the news waits for `PLAYER_REGEN_ENABLED`). When that journey
  ends Polestar guides again (`Nav.Reapply()`, the TomTom stand-in with it).
  `Nav.SayHandedOff()` then says "Shortest Path Forever is guiding a journey
  of its own. Polestar's arrow comes back when it ends."
  A journey of Polestar's left running in it from 0.2.4 (which handed off by
  default) is cancelled once with the option off, at the first
  `PLAYER_ENTERING_WORLD` (in combat, when combat ends; until then Polestar
  steps aside as if yielding, since that journey may still guide).
  `Subscribe` is called at `PLAYER_ENTERING_WORLD` and when the option
  changes, never in combat (then once combat ends); turning the option off in
  combat cancels Polestar's journey there once combat ends.

```lua
Polestar.Nav.HandedOff() -> bool   -- the one predicate: handing off (installed, on, the last stop not refused, and it guides that stop), or yielding
Polestar.Nav.Reapply()             -- (Nav.lua) re-plan and tell every module the same target again, unannounced
Polestar.Nav.handoff.Available() -> bool
Polestar.Nav.handoff.Yielding() -> bool  -- the option off and a journey not Polestar's runs in it
```

- **What steps aside.** While `Nav.HandedOff()`: the arrow hides
  (`Arrow.lua`); the travel planner plans no route (`Travel.Replan`), so there
  are no route lines, journey steps (`UI/JourneyPanel.lua`), travel button
  (`Nav/Prompts.lua`) or leg alerts; the trail is cleared (`Layers.lua`);
  transport alerts are off (`Alerts.Check`); `Nav/Walk.lua` neither loads
  `Polestar_Nav` (`Data.Pack` is never called) nor searches; Shift/Alt map
  clicks plan nothing, the TomTom stand-in is not installed and `/way` is not
  claimed (`Nav/Journey.lua`, at login and when the setting changes; the
  addon then claims its own); `Nav/Bridges.lua` mirrors into neither TomTom
  (its stand-in would start a second journey) nor Blizzard's user waypoint.
  The guide window, the target pin, spawn regions, every other pin and the
  Engine's own arrival checks stay. When the predicate flips,
  `Nav.Reapply()` brings each surface back or sends it away again.
- **The stop.** One stop through `NavigateRoute("Polestar", { stop })`
  (`Navigate` with title and kind when only that exists): the target's live
  map point (`Nav.LiveCoords`, as 0-1), its label as the title, and a kind:
  the hand-set target's `stop` (Dungeons' entrances, Nearby's trainers, inns
  and flight masters, the trainer banner), else the goal's verb (`accept`
  pickup, `turnin` turnin, `kill`/`collect`/`use`/`interact`/`complete`
  objective, `train` trainer, `sethome` innkeeper, `getfp`/`fly`
  flightmaster), else the place it stands at from the travel data (a
  transport landing within 30 yd: its boat, zeppelin, lift or tram; a portal,
  flight master or inn within 15 yd). A `kill`, `collect`, `use` or `interact`
  waypoint with a spawn `area` is held: `hold = true`, `radius = area + r`,
  `shapes` = every spot of the goal as a circle (spot radius + `r`, live
  frame), `questID` the goal's quest and `questIDs` too when other open
  objectives of the step (`GetStepView`) have spawn spots overlapping it, so
  the stop never arrives and directions pause inside the area.
- **When it is sent.** On each target change and at the first
  `PLAYER_ENTERING_WORLD`, only when the stop differs from the last one taken
  (every field compared), so re-announced targets, ticks and settings never
  churn. In combat, without a position or in an instance nothing is called and
  the stop waits (`PLAYER_REGEN_ENABLED`, `PLAYER_ENTERING_WORLD`,
  `ZONE_CHANGED_NEW_AREA`); a call refused because combat began waits the
  same way. No target: `Cancel("Polestar")` while its journey runs. Dead or a
  ghost (`UnitIsDeadOrGhost`): no call at all, as it guides corpse runs
  itself; alive again the target goes as it is (the same stop is not resent).
- **Not fighting.** `Subscribe` (else Nav's once-a-second tick) reads
  `Ended("Polestar")` and `CurrentStop`: once the journey arrived or was
  cleared it is left ended, nothing is resent and no `Cancel` is called,
  until Polestar's target changes. One another journey replaced (the
  player's own, or another addon's: `Ended` says `"replaced"`) goes back
  once no journey runs there (`Active()` false and `Journey()` nil, not
  `"loading"`) and the target is the same, as Polestar guides again in
  yield; never in combat or dead (combat's end looks again).
- **Map clicks.** With it installed, Polestar's Shift- and Alt-clicks on the
  world map and its minimap click defer a frame and plan only if Shortest
  Path Forever planned nothing of its own for that click
  (`Handoff.ClickTaken()`: `Active()` with no `CurrentStop("Polestar")`; in
  combat always taken): its own click planning (Journeys on) is the player's
  journey, Polestar yields and keeps the guide's target for after it.
- **The game's pin.** Stepping aside never clears the game's user waypoint,
  and Polestar clears it only while it is still the pin Polestar set
  (`Nav/Bridges.lua`): its guide keeps the pin it found to put back and
  reads a pin cleared under it as the player taking over, and a pin someone
  else set over Polestar's is theirs.
- **Refused.** A stop refused out of combat (its Journeys off, or a point it
  cannot place) and a target with no live point: Polestar guides that target
  itself (`Nav.HandedOff()` false) and cancels its earlier journey; the next
  target, or a zone change, offers a stop again, and the first one taken hands
  back.
- **No way there.** A stop it took that it then guides nothing to (its
  `CurrentStop("Polestar")` set but `Active()` false: its search found no
  way, `StopGuide` in its `Journey.lua`, the tracker saying "No way there
  from here."; or its guidance turned off in its tracker): Polestar guides
  that target itself (`Nav.HandedOff()` false), leaving its journey in place
  and sending nothing. It is read on `Subscribe`'s news (else Nav's tick) and
  at death and coming back; it is never set while dead or a ghost (its corpse
  run). Polestar goes on guiding after that journey ends, and steps aside as
  soon as it guides anything again (that journey, the player's own, another
  addon's, its corpse run); the next stop taken hands back.
- **Off.** Turning `nav.spfHandoff` off cancels the journey and Polestar
  guides again (`Polestar_Nav` loads then), unless a journey not Polestar's
  runs (yield, above); on again sends the stop anew.
- **Options and commands.** `Nav.HandoffOption(control)` wraps every option
  that has no effect while handing off: its `disabled` also answers
  `Nav.HandedOff()` and its help ends "Greyed out while Shortest Path Forever
  guides: it does this itself." (the arrow, its arrival time, chime, look and
  position; travel routes, walking paths, route lines, class teleports, trail
  dots, journey steps, the travel button, transport alerts; map clicks, other
  addons' waypoints, the Blizzard and TomTom mirrors and TomTom's arrow).
  Distances, boat-time sharing, map pins, following TomTom and the nearby
  menu still act and stay. `Nav.SayHandedOff()` prints one line ("Shortest
  Path Forever is guiding. Turn off "Hand guiding to Shortest Path Forever"
  ...", or the yield's line above) instead of `/polestar arrow show`
  (or the bare toggle turning it on), `/polestar route` and
  `/polestar skipleg`. Polestar's arrival chime is silent meanwhile.

Tested by `rust/crates/forge-addontest/tests/addontest/nav-handoff.rs` against a fake API written to its
`docs/api.md` (v1.33.0: version 1, minor 3; and 1.34.0's version 2).

### MapCanvas — drawing on Blizzard's map frames

```lua
local view = Polestar.MapCanvas.Watch(map, fn)  -- map: WorldMapFrame or BattlefieldMapFrame; one view per map frame
-- fn(view, what, elapsed): what = "show" | "map" | "size" | "scale" | "alpha" | "hide" | "tick"
-- view.map, view.canvas, view.frame, view.shown, view.mapID, view.width, view.height, view.scale, view.zoom, view.pinScale, view.alpha,
-- view.clip (the frame the canvas shows through, when not its parent), view.covered (OpenMap's own view covers this map)
view:Level(levelType)              -- the frame level the map gives its pins of that level type
view:PinScale(startScale, endScale) -- a map pin's scale under SetScalingLimits(1, startScale, endScale)
Polestar.MapCanvas.Get(map) -> view | nil
Polestar.MapCanvas.Add(map)        -- another addon's map canvas (a MapCanvasMixin frame): every module draws on it too
Polestar.MapCanvas.Add(map, true)  -- a map standing in for the world map over another addon's art: only modules that ask
Polestar.MapCanvas.OnAdd(fn, covers) -- fn(map) for every map added, now and later (the modules that draw); covers: the stand-ins too
```

`MapCanvas.Add` is for an addon that shows the world map in a canvas of its
own, such as Polestar: UI's `PolestarUIWorldMapCanvas`: it calls it once,
after making the frame, and Polestar's pins, trail, route lines, zone levels,
info bar, unexplored areas, dungeon, rare and service pins and alt-click
planning show there as on `WorldMapFrame`, each module with frames of its own
under that map's view. The map is only read, as the world map is; OpenMap's
stitched view stays the world map's. Polestar: UI's call:
[`Modules/WorldMap.lua`](https://github.com/rohkin/polestar-ui/blob/9c4bf908bdf264881366def2b079a2b716cc1668/Modules/WorldMap.lua#L62).

OpenMap's own views are the stand-ins (#4206). Its controller view ("OpenMap's
map with the Gamepad UI", with the game's Gamepad UI on) and its view in a
fight draw its map on frames of its own over the world map and make the map's
canvas see-through, so nothing Polestar draws on that canvas shows there, and
`OpenMapAPI` (v4) says nothing about either. `Nav/MapCanvas.lua` recognises
each by its shape, only read (a shown frame on the scroll frame whose first
child, the view's canvas, is anchored by its top left on that frame's centre
in the controller view, on its top left in a fight), puts a frame of its own
on that canvas over the map the view shows (in the controller view the one at
its centre, or the zone or continent around it that spans half the view,
placed with `OpenMapAPI.MapAt` and `WorldFromMap`; in a fight the world map's
own, over all of the canvas) and adds a stand-in map whose canvas is that
frame with `MapCanvas.Add(map, true)`. The modules that draw over any map's
art ask for stand-ins (`OnAdd(fn, true)`: Nav's pins, areas, regions and
trail, the route lines) and draw there as on the world map; the ones that
belong to Blizzard's art (zone levels, the info bar, unexplored areas) and
alt-click planning don't. Meanwhile the world map's view is `covered`: its
pins take no gamepad cursor and its route line doesn't redraw.

The world map and the battlefield map are Lua (`Blizzard_MapCanvas`,
`Blizzard_WorldMap`), and Forever's gamepad interface reads them from secure
code as they open and close (`MapCanvasMixin:OnHide` walks the pins its gamepad
cursor hovered, then `FrameControlsManager` refreshes its focus and
`Blizzard_GamepadActionBars` calls the protected
`SetPreferredGamepadInteractTarget`). A value an addon wrote into the map's
tables taints that code and the game blocks the call ("An action was blocked
because of taint from Polestar"). So every module draws on the maps through
`Nav/MapCanvas.lua` and never writes into them: no data provider, no pin
pool, no `AcquirePin`, no map method that writes, no hook on the map. Its
frames are under `map:GetCanvas()` (parenting is the client's, in C:
the scroll frame clips them, they show and hide with the map): the view's
own frame (`view.frame`) is the canvas's child and every drawing is made
under it, so hiding Polestar hides them all at once (see "Hiding
Polestar"). Each is made
with no parent and then set under its parent (`CreateFrameUnder`, Core,
"Frames under the game's UI"), positioned
from map percent times the canvas size, and the map is only read through
`GetMapID`, `GetCanvas`, `GetCanvasScale`, `HasZoomLevels`,
`GetCanvasZoomPercent`, `GetGlobalPinScale`, `GetGlobalAlpha`,
`GetPinFrameLevelsManager():GetValidFrameLevel(levelType)` (each returns a
field or works one out, writing nothing; not `GetViewRect`, which caches) and
the canvas's `GetWidth` / `GetHeight`; Maps' info bar also reads
`GetNormalizedCursorPosition`, `IsCanvasMouseFocus` and `ScrollContainer`
(to sit at its foot) and `GetChildren` (the size, place and visibility of
the map's own buttons in the view's bottom corners, the game's quest log
toggle among them, to keep its text clear of them: listed as the map opens
or changes size, never hooked), and Pins the canvas's `GetLeft`, `GetTop` and
`GetEffectiveScale` and the gamepad cursor's place (`SoftCursor:IsShown`,
`GetCenter`, `GetEffectiveScale`). Frames on the canvas carry no field the client's code
reads on the frames it finds there (`owningMap` on the mouse focus,
`smartNavigation*` and the other SmartNavigation keys on the buttons it
scans), and none is a button to the gamepad's navigation: as the gamepad
interface focuses the map, `SmartNavigation_CanFocusFrame` takes a Button,
an EditBox or a frame with an OnMouseDown or OnMouseUp script for one and
reads that script back (`GetScript`), which put Polestar's function in its
secure code (seen in game: the map's `FocusGamepad` registered its callbacks
tainted). Polestar's world map pins take the mouse with OnEnter and OnLeave
only; a click is a `GLOBAL_MOUSE_DOWN` and a `GLOBAL_MOUSE_UP` of one button
(not the right one, which passes through to the map) on the pin. A view is a frame of Polestar's on the canvas whose OnUpdate runs
only while the map is shown; each frame it compares the map ID, the canvas
size, scale and zoom, the pin scale and the alpha, and tells its listeners
what changed ("show" with fresh values on the map's first frame open).
`rust/crates/forge-addontest/tests/addontest/nav-mapcanvas.rs` runs every drawing with the maps' tables
guarded (`stub.guardMap`: any write of addon code fails), pins the list
of what is read and checks that no frame was made with a parent on the maps
or the minimap.

### Pins — map and minimap icons for every module

```lua
Polestar.Pins.SetLayer(layer, pins, opts)   -- replace a layer; opts = { world = true, minimap = true, edge = false, scale = 1,
                                            --   minimapAreas = false, minMapType = nil, dense = false, worldLayout = nil, summary = nil }
Polestar.Pins.ClearLayer(layer)
Polestar.Pins.SetLayerVisible(layer, visible)
-- pin = { map, x, y, f, icon (Theme.Media name, texture path, or "map:<name>": a map mark), size, minimapSize,
--         color = { r, g, b, a }, tooltip = string | function(tooltip), onClick = function(button, owner), priority,
--         glow (soft halo), ring = { r, g, b } (ring round the disc), backdrop (scrim disc), area (yards),
--         hull = { wx1, wy1, ... } (a convex region in world yards on the pin's continent `c`),
--         areaOnly (only the area or hull draws, no pin), text (a few characters on the pin, outlined),
--         map marks only: ring2 = { r, g, b } (dashed ring further out), badge = n | "?" (accent capsule,
--         top right), state = "focus" | "dim", medal = false (the glyph alone), medalSize (px),
--         ping = n (a number new for each event: plays once on the minimap, Pins.StartPing) }
```

Map marks (`icon = "map:<name>"`) are the map's own glyph family: white masks
in `Media/Map/icon-<name>` (`tools/media/map.js`, 64 px over 27 units of a
24-unit grid, a relief and a black contour baked in, so the tint keeps both),
drawn at 27/24 of the mark's size, tinted with the pin's colour. Each sits in
a medallion 1.4 times the mark (rounded to even), the one untinted piece: the
icon pack's (`nav.mapIcons`; `Pins.IconPack()`: "skin", the default, takes
Polestar's, Halo's, or Hearth's for Hearth and the game's looks; "bare"
draws no medallion). The kit is tinted too: `ring` 5 px and `ring2` 11 px
wider than the medallion, the glow 2.3 times it (only where a pin asks:
the guide's target, a focused quest turn-in), the badge 14 px high. A mark
clamped to the minimap's rim keeps medallion and glyph, its medallion at the
rim, the edge pointer on its side toward the target. A city group of services
(`Maps/ServiceClusters.lua`) is one 30 px medallion with up to three glyphs at
0.4 of it and a badge with its count.

A pin with `ping` plays once on the minimap frame that shows it, the first
time that number is drawn (`Pins.PING.played`): three rings in its colour
expand to 3.4 times the mark, 0.22 s apart, each over 0.7 s with a strong
ease-out, fading as they grow (`Pins.PING_SECONDS`, 1.14 s), behind the
mark; clamped to the rim, they ring the edge pointer there. One `ns.Anim`
"value" tween drives them, so nothing runs once it ends; a released frame
stops its ping. Under `ui.reduceMotion` one ring 1.8 times the mark flashes
and fades over 0.5 s instead (no movement).

A pin's size (`size`, `minimapSize`, times the layer's `scale`) is its own;
the surfaces draw it smaller as the view widens, so a mark matches the game's
own at the default zoom (`PIN_ZOOM` in `Nav/Pins.lua`).
On the world map the frame's scale is `view:PinScale(0.7, 0.9)`, a map pin
under `SetScalingLimits(1, 0.7, 0.9)` (a 16 px mark's 22 px medallion at 15.4
on screen zoomed out, the game's 16 px POI icons; 19.8 zoomed in); on the
minimap the size is 0.7 of it at zoom 0 (the widest, the default: a 14 px
mark's medallion at 14) up to all of it at the closest zoom
(`Minimap:GetZoom()` of `GetZoomLevels()`), the look laid out again when the
zoom changes. The player's `nav.minimapIconSize` (default 1, Settings ›
Map pins › Icons) scales minimap sizes and their cap, `nav.worldIconSize`
(default 1, the same section) world map sizes and their cap. A medallion is held to
28 (times `nav.worldIconSize`) on the world map's screen and 24 px (times
`nav.minimapIconSize`) on the minimap, both times a pin's own `grow` (a size
the player set: the numbered pins', the target's),
and a pin takes the mouse over its medallion and at least 20 (world map, on
screen) or 14 px (minimap), through `SetHitRectInsets`. `Pins.WorldPinSize`,
`Pins.WorldScale` and `Pins.MinimapPinSize` work these out for both surfaces
and the settings' preview.

The game draws the player's arrow as part of the Minimap itself, under every
frame parented to it, so no pin can go under the arrow. A minimap pin fades
instead (frame alpha), the more of the arrow (a disc of `ARROW_R` = 9 px at
the centre) its footprint covers: in full while clear, 0.3 (`ARROW_FADE`)
once one of the two lies inside the other (`nav.minimapArrowFade`, on by
default; times `nav.minimapPinAlpha`).

The player's look for every mark (Settings › Map pins, `Nav/PinsOptions.lua`)
is read into Pins' `look` table (`Pins.ReadLook`) and a change restyles every
layer and the trail (`Pins.Restyle`, also on theme changes):
`nav.worldPinAlpha` / `nav.minimapPinAlpha` (each surface's opacity),
`nav.areaAlpha` (areas, default 0.32; hulls in proportion) and `nav.areaColor`
(every area in one colour), `nav.medalColor` (a tint over the medallions and
the numbered pins' rims), `nav.pinBacking` (the icon pins' dark disc),
`nav.badgeSize`, `nav.trailDotSize` / `nav.trailDotAlpha`, `nav.pulseSeconds`.
Pin fields for a pin's own look: `pulse` (with `glow`: the glow breathes, a
looping alpha animation the client runs, off under `ui.reduceMotion`), `grow`,
`rimColor`, `textScale`, `textColor`, `textOutline`. The target's
(`Nav/Layers.lua`, `Layers.TargetLook`): `nav.targetPinSize`,
`nav.targetGlow`, `nav.targetPulse`. The settings page's preview paints
sandbox frames with `Pins.BuildLook` and `Pins.ApplyLook`, never the live pins.

Pins are drawn on the world map for the map being viewed (converted through Compat
for other maps). Optional `worldLayout(projected, view)` receives this layer's
`{ pin, x, y }` entries in viewed-map percentages and returns its world-map
layout; map and canvas-size changes run it again. It never changes minimap
pins. `minMapType` hides world pins on broader views. `dense` marks a layer of
many pins (rare and treasure spawns, a target's spawn spots): it is a
`minMapType` of Zone, so it shows on zone maps, narrower views and the
minimap and never on a continent or the world map, where its pins buried the
zone names and levels; the route, the target and the zone levels stay there.
`summary` (what the
layer's pins are, as the player reads them: the quest layers' "Hand-ins",
"Objectives", "Available quests") gathers the pins of every such layer into
one pin per zone on a continent or world map: a medallion with a glyph per
layer and their count on a badge, each layer's count in its tooltip, a click
opening the zone's map; their areas and hulls show on the zone's map only
(#2973). A pin's zone is its own map's (a cave's or a city quarter's counts
for the zone around it), else the one the viewed map shows at its point.

The steps ahead (`Nav/Upcoming.lua`, layer `nav.upcoming`, `nav.upcomingPins`
off by default, Map > Guide & quests and Settings › Map pins): `Nav.upcoming.Build()` takes the steps
after the live one that are for the character and not done or skipped, as
many as `nav.upcomingCount`, else `ui.upcoming` (else five), each at its first open goal with a place:
one small pin with the step's number as its `text`, its look from
`Upcoming.Look` (the player's: `nav.stepPinSize`, `nav.stepNumbers`,
`nav.stepNumberSize`, `nav.stepNumberColor`, `nav.stepNumberOutline`,
`nav.stepColorMode` = accent, a colour per step or `nav.stepColor`,
`nav.stepRingColor`), its alpha falling from `nav.stepAlpha` (1) to
`nav.stepFadeTo` (0.35) with how far ahead the step is; on the minimap too
unless `nav.upcomingMinimap` is off, at `nav.stepMinimapSize` of their size
(`minimapSize`, its cap with it: `minimapGrow`). A step whose place is
within 0.6 map percent of an earlier pin's joins it ("4+", every step in the
tooltip). Rebuilt on step, guide, tab and theme changes and its settings.

Pins are projected on the minimap; `edge = true` clamps that layer's
out-of-range pins to the minimap rim. On the world map they are Polestar's own
frames on the canvas, at the frame levels the map gives its own pins (MapCanvas,
below): pins at `PIN_FRAME_LEVEL_SUPER_TRACKED_QUEST`, scaled as a map pin
with `SetScalingLimits(1, 0.7, 0.9)` is (above), tooltip and click, the right button
passed through to the map (`SetPassThroughButtons`, restricted in combat: set
once per frame, for frames made in combat once it ends). The gamepad
interface's map cursor (`SoftCursor`, no mouse) hovers them as the map hovers
its own pins: every 0.05 s while it shows, the nearest pin with a tooltip or a
click within 12 UI units (its place from its map percent and the canvas's
`GetLeft`, `GetTop` and `GetEffectiveScale`) shows its tooltip, and a press of
A (`GAMEPAD_FACE_BOTTOM`, polled with `IsKeyDown` so the press still reaches
the map) clicks it; a redraw hands every
frame back the pin it showed, higher priorities on top; layer changes while the
map is open are drawn once, on its next frame (`GetWorldFrames(kind)` runs a
pending draw first). Pooled frames, distance-filtered, minimap
updates throttled; layers with hundreds of pins must cost nothing per frame when
the player stands still. Each layer indexes its pins by continent and 500-yard
grid square when it is set, so a minimap redraw visits only the pins around the
player; layer changes made in one frame share one minimap redraw on the next
(`GetMinimapFrames` runs a pending one first). Nav's own target pins are one layer. A pin's `area`
draws a soft disc of that radius (`Media/Nav/area`, the pin's colour at 0.32
alpha) under every pin on the world map (`PIN_FRAME_LEVEL_QUEST_BLOB`, frames
of their own, no mouse, sized in canvas units so it scales with the terrain). On the
minimap only a layer with `minimapAreas` draws its areas (Nav's target and
`nav.areas`; quest objective areas stay on the world map): textures on one
no-mouse frame under the trail and the pins, every area whose disc reaches
into the view (the layer's grid is searched out to the view plus its widest
area), sized 2 × area × the minimap's pixels per yard, and masked to the
minimap's shape (a round minimap: `Media/Nav/pin-fill`'s disc over the
minimap's width; a square one: a plain square), so a disc is cut at the rim.
A client without mask textures draws only the discs that fit inside.
`GetMinimapAreas(layer)` lists the drawn discs (tests).

A pin's `hull` is a region: a convex polygon cut from solid textures
(`WHITE8X8`) whose quads `SetVertexOffset` bends into place, with pixel
snapping off, so pieces that share an edge are rasterised without a seam or
an overlap. The polygon inset by the rim is filled with quads fanned from its
first point (the pin's colour at 0.2 alpha), the rim is one quad per side
(0.7), 1.5 UI units wide on screen. Every piece shares the polygon's box
around its centre. On the world map a hull is a frame of its own
(`PIN_FRAME_LEVEL_QUEST_BLOB`, no mouse, the box in canvas units), drawn when
any of it lies on the viewed map (the view's world-to-percent transform, the
trail's) inside a window around what the map's scroll frame shows: the view
and half its size again on every side. A pan or zoom out past the window, a
zoom in to a quarter of its width, or a zoom that changes the rim's width by a
quarter draws the hulls again for the view as it is then, so a zoomed-in map,
or OpenMap's stitched map over a whole continent, holds only the hulls near
the screen (#1622).
On the minimap a `minimapAreas` layer's hulls sit with the discs, masked the
same way; a hull is laid out again only when its pin, the zoom, the minimap's
size or (rotating) the facing changed, and walking moves only the first
piece, which the others are anchored to. `GetMinimapHulls(layer)` lists the
drawn hulls with their outlines (tests); `AreaStats()` counts hulls, pieces
and discs per surface (in game: `/dump Polestar.Pins.AreaStats()`).

```lua
Polestar.Pins.SetTrail(runs, opts)   -- runs = { { live = true?, { c, wx, wy }, ... }, ... }; opts = { world, minimap, color }
Polestar.Pins.ClearTrail()
Polestar.Pins.TrailDots(points, spacing, phase, rect, cap) -> count, positions   -- pure placement (tests)
```

The trail: animated dots along straight lines between consecutive points
(Nav publishes the travel route: the player, then each leg's start where the
mode changes and its end, a new run after a Hearthstone; without a route,
player -> target). A live run starts at the player's current position. Runs
break where the continent changes. Dots are anchored to each run's end, so
they stay put as the player walks and crawl toward the destination (one
spacing per 1.5 s; still with `ui.reduceMotion`). Minimap: every 40 yd, only
inside the visible disc or square, 5 px, at most 40. World map: every max(15,
map width / 60) yd, clipped to the map, 6 px (counter-scaled like the pins)
under the pins, textures on one no-mouse frame, at most 300. One 20 Hz driver runs only while dots show.
`nav.trailDots` (default on) with `nav.worldPins` / `nav.minimapPins` per surface.
On OpenMap's stitched world map (`OpenMapAPI`, OpenMap's `docs/api.md`; an
optional dependency), the world map frame shows only the map under the view's
centre while OpenMap draws the rest, so the trail goes through OpenMap's own
placement instead: each run's continent yards to the shown map's percent through
a reference map on that continent (the shown map, or on the world map its
children), placed by `OpenMapAPI.WorldFromMap` / `MapFromWorld`; clipped to what
the map's scroll frame shows (and 4% past it), not to the map; every max(15,
view width / 60) yd rounded up to 15 yd times a power of two, so dots keep their
places through a zoom within a step; redrawn when a pan or zoom moves the view
(the canvas's and its scroll frame's place, read each frame) and when OpenMap
switches its map on or off (`OpenMap_StitchedChanged`). `nav.openmapDots`
(default on) is a switch of Polestar's in OpenMap's menu; it hides the dots on
OpenMap's map only. Only OpenMap's table is called; the map frame is only read.
The trail stands in only while route lines draw nothing (`nav.routeLines` off):
`Nav/Layers.lua` clears it while `Polestar.RouteLines.Active()`.

### Route lines (`Maps/RouteStrokes.lua`, `Maps/RouteLines.lua`)

The way to the target on the world map and the minimap, from
`Nav.GetRouteGeometry()` (legs from the current one: `{ kind, pts = { { c, wx, wy }, ... }, current }`,
`NAV_ROUTE_GEOMETRY` on change). The geometry and the painters are ported
from Shortest Path Forever's `UI/Strokes.lua`, `UI/FlightLines.lua` and
`UI/Route.lua` (v1.15.0, Cillian Berragan, GPL-3.0-or-later, with his
permission; `addon/Polestar_Nav/CREDITS.md`).

- `RouteStrokes.lua` is pure: draw paths and a view in, strokes out, into a
  buffer of parallel arrays rewritten in place (no allocation per draw).
  Walks are breadcrumbs (`Media/Nav/pin-fill` on a line one dot long over a
  dark one): 4 px every 9 px on zone maps, 3 px every 7 px on continent maps,
  the spacing carried across bends, none within 2 px of a stop's pin (the
  route's stops and the target). Flights follow their tracks
  (`Maps/FlightPaths.lua`, `travel build`: TaxiPathNode simplified to 10 yd),
  corners cut three times, flight masters kept as the ends; a flight leg's
  points are matched to taxi nodes by position. Boats and zeppelins between
  two docks bow gently off the straight line; the tram, lifts and the rest
  are straight 2 px strokes over a 4 px outline. Hearthstone, teleport and
  portal legs draw nothing (their pins mark them). Legs after the current one
  are at 40%. Lines are clipped to the map (segments, not points) and to the
  minimap's disc or square. On OpenMap's stitched world map
  (`OpenMapAPI.IsStitched`) the world map frame's map is only the zone under
  the view's centre, so every style is placed with
  `OpenMapAPI.CanvasFromWorldPos` and clipped from -1 to 2 of that map
  (what the view shows around it), the frame lifted above
  `OpenMapAPI.ArtTopLevel()`. Every buffer is bounded (4096 strokes; the
  minimap's 600), so the pools of lines, which the client cannot destroy,
  are too.
- `RouteLines.lua` builds the draw paths once per `NAV_ROUTE_GEOMETRY` and
  paints: one frame of Polestar's on the world map's canvas (MapCanvas, Nav),
  the canvas's size, at `PIN_FRAME_LEVEL_QUEST_BLOB`, no mouse, redrawn on
  map, zoom, size, route, setting and
  theme changes, and one frame over the minimap under Pins' frames, redrawn
  on each frame the minimap's view changes (`Pins.WatchMinimapView`) and on
  route, setting and theme changes; its driver runs only while the line
  moves on its own (flowing dots 20 Hz, sparkles and the draw-in 30 Hz).
  A flowing-dots tick reads and projects nothing: the layout keeps the
  walk's segments on the minimap's face (`Strokes.Flow`), and the tick lays
  the dots along them at the new phase, the other strokes copied, setting a
  line's ends only where they moved; the sparkles' ticks draw from the view
  Pins last handed over.
  The walk being walked starts at the
  player (the nearest point ahead within 60 yd; progress only moves on).
  Colours are Theme tokens per kind, as the travel pins': walk `arrow`,
  flight `success`, boat `npc`, zeppelin `place`, tram and lift `object`;
  outlines `scrim` at 50%.
- `nav.routeLines` (default on) with `nav.worldPins` / `nav.minimapPins` per
  surface; `nav.minimapRoute` (default on, Options > Map > Guide & quests,
  "Route line on the minimap") takes the line, and the trail that stands in
  for it, off the minimap and keeps the guide pin (`surfaces()` here,
  `updateTrail` in `Nav/Layers.lua`).
- `nav.dotColor` (default `"route"`, the colours above) paints the walks one
  of `RouteLines.DOT_COLORS` (cyan, magenta, white: apart from the minimap's
  yellow herb and ore blips and gold quest marks) on both maps; flights,
  boats and the rest keep their own colours, so a walk and a flight never
  read as one line. `nav.minimapRouteAlpha` (20-100%) fades the minimap's line, either
  style; each style's own size (`RouteLines.SIZE_KEYS`: `nav.minimapLineSize`
  50 %, `nav.minimapDotsSize` 80 %, `nav.minimapSparkleSize` 150 %, Fitz's
  tuning for 0.3.6; 50-150 %) scales it, dots, spacing and the gap at the pin
  together (the strokes are laid out at the frame's scale divided by it).
  The Route lines page's "Minimap size" is a row per style, each that
  style's key and shown while that style is drawn (the dots' under Reduce
  motion with sparkles picked); a size saved under the old single key
  (`nav.minimapRouteSize`) before the sizes were per style became each
  style's own (`splitSize`). Both on the Route
  lines page, the world map keeping its own (`nav.worldRouteAlpha`). The
  minimap frame sits at the minimap's level + 3, under Polestar's trail and
  pins: the client draws its tracking blips and quest marks into the
  minimap's own picture, under every frame on it, so no frame level puts the
  line beneath them. The player's arrow is drawn there too, so nothing is
  drawn within 9 px of the minimap's centre (`Strokes.PLAYER_GAP`: lines and
  strokes are cut there, the dots keep clear of it as of a stop's pin). On
  the minimap the dots keep their size, rim and 9 px spacing (screen pixels,
  so the same at every zoom, scaled by the minimap size) and flow: counted
  back from the walk's end and moved toward the goal at the sparkles' default
  pace (`view.phase`, the painter's 20 Hz driver; still under
  `ui.reduceMotion`); the world map's dots are 0.3.5's (tested against their
  recorded strokes). Dots and the line join the walk at the player while the player is on it (within 15
  yd, Follow.lua's BODY); only beside it do they run straight from the player
  to the point the arrow holds in sight (`joinPoint`). Sparkles always start
  abreast of the player.
- Line style (`nav.lineStyle`, `RouteLines.STYLE_CHOICES`): `"line"`,
  `"dots"` (the above) or `"sparkle"`, chosen on Install's Your route page
  (`UI/Welcome.lua`, three cards each previewing its style), in Options
  (Guide, Arrow & routes, under "Route lines") and on the settings window's
  Route lines page, which the gear beside "Route lines" opens
  (`UI.ShowOptions("routelines")`; the gear is `W.Toggle`'s `opts.gear`).
  The default is the line; an account Polestar knew before the
  line (`ns.IsNewAccount` false: a saved `PolestarDB` at load) with no style
  of its own gets `"dots"` written once (`PolestarDB.lineStyleKept`), so
  nobody's map changes unasked. Under `ui.reduceMotion` sparkles are drawn as
  dots (`RouteLines.Style()` is the style drawn).
- The line (`RouteStrokes`, `view.style "line"`): the walk's path in pieces
  at least 8 px long (points nearer the last one kept are passed over), each
  one line `nav.lineWidth` px thick (2-12, default 4; one less on continent maps)
  over a soft shadow 3 px wider on each side (`Media/Nav/line-soft`, even
  along x and feathered across y, as a client Line stretches its texture;
  the scrim at 75%); a bend sharper than about 14 degrees gets a round joint
  (the dot texture, the line's width across, no outline); a piece joined at a
  bend starts half the width back along its way, so the outer side of the
  bend has no notch. Chevrons every 90 px (`view.chevrons`) on the world map
  are off by default (`nav.routeChevrons`): on a 4 px line they read as notches.
  The walk being walked fades out behind the player over 120 px (12 px
  pieces from 45% down). Flights are dashed (7 px on, 5 off, 2 px, carried
  across their bends), rides stay solid, and a walk drawn straight with no
  walking path known (the geometry's `straight`, set by `Nav/Walk.lua` for
  its straight fallback; display only) is dashed as thick as the line at
  55%. A route to a new goal draws in from the player over 0.6 s (each
  paint shows that share of the strokes, both surfaces repainting 30 times
  a second meanwhile; not under `ui.reduceMotion`, not for sparkles, not for
  the same goal drawn again). Drawing only: no style, thickness or switch
  changes the route, the target or the arrow (tested).
- The Route lines page (`Maps/RouteOptions.lua`, settings window, Look,
  key `routelines`): one tab, Route, with sections Route lines (on/off in its
  header, the style cards, world map and minimap opacity each with its on/off
  switch, minimap size), the drawn style's own section only (Line, Dots or
  Sparkles, with the sparkle presets as picture cards: section `shown`) and
  Flights & rides, under a pinned
  preview drawn by the maps' own code (`RouteLines.NewCanvas`, `Paint`,
  `Look`, `MapSparkles`, `MinimapSparkles`, and `Strokes.Map`/`Minimap`)
  for a fixed route (a walk with two bends from the player, a flight, a
  later boat) over the player's zone painting, and the same route on a
  minimap disc. Its settings, each applied by `look()` to both live
  surfaces: `nav.worldRoute` (the lines on the world map at all),
  `nav.walkColor` … `nav.tramColor` (`RouteLines.COLOR_KEYS`, `false` = the
  token above; the walk's own wins over `nav.dotColor`), `nav.worldRouteAlpha`
  (20-100%), `nav.laterAlpha` (0-100%, default 40%; 0 draws the leg in hand
  only), `nav.lineOutline` (0-200% of the outline/shadow strength),
  `nav.walkedFade`, `nav.routeChevrons`, `nav.flightDash` (off: flights a
  solid line as the walk's), `nav.dotSize` (2-10 px) and `nav.dotSpacing`
  (5-24 px; continent maps scale both as 3/4 and 7/9), `nav.drawIn`, plus the
  sparkle presets. The preview repaints on those settings only while shown
  and runs an OnUpdate only while it shows sparkles.
- Sparkles (`Maps/RouteSparkle.lua`, `nav.lineStyle "sparkle"`), set in the
  same page. Sparkles (ported from Forever Sparkle Trail)
  sit along the same draw paths, measured in yards and split by continent:
  evenly spaced on screen at any zoom (`nav.sparkleDensity`, 36 px at 1 to
  9 px at 10), each a `Media/Nav/sparkle` star over `Media/Nav/glow`,
  additive and tinted (`nav.sparkleColor`: loot gold and four others, or
  each leg's dot colour), twinkling on its own hash and drifting toward the
  goal (`nav.sparkleFlow`); `nav.sparkleIntensity`, `nav.sparkleSubtlety`,
  `nav.sparkleSize`, `nav.sparkleMax` (per surface) and `nav.sparkleLater`
  (the legs after this one, at 40%), with three presets
  (`RouteLines.ApplySparklePreset`). They are painted on the same two frames
  from their own pools, redrawn 30 times a second while shown; the leg being
  travelled starts at the player (within 60 yd, checked every 0.25 s). A
  draw emits only along the stretches of each run whose segments reach the
  minimap's face (within radius × √2 of the player, plus a sparkle's jitter)
  or the map's canvas (`Sparkle.Spans`, over the run projected once per
  route, map, canvas size or OpenMap change), at most 4000 places per
  surface, and sets a texture's colour or shows it only when that changes:
  its cost follows the sparkles shown, not the route's length. On OpenMap's
  stitched world map they are placed as the lines are (above).
- Chokepoints: a Travel leg ending at one carries `choke = { kind, name }`;
  `Nav/Layers.lua` gives its route stop (`nav.route`) the kind's glyph on a
  scrim disc in the accent (`icon-lift`; `icon-gate` for gates and building
  doors; `icon-bridge`; `icon-cave` for caves and tunnels; `icon-pass`) and
  the name in its tooltip. Hand-made stops (chain nodes, guide gotos) carry
  no `choke` and keep the plain disc. The route lines' dots leave their gap
  round every stop alike.

### Travel planner and zone crossings

```lua
Polestar.Nav.PlanRoute(p) -> legs | nil, reason   -- pure; Nav/Travel.lua
Polestar.Nav.GetRoute() -> legs, ci               -- the live route and its current leg
Polestar.Nav.EstimateTravel(from, to, budgeted, noHearth) -> seconds | nil[, "busy"] -- same planner, cached; budgeted (the API's): no new plan past 25 ms a frame; noHearth: the way without the Hearthstone (the Engine's `hearth` goal weighs the two)
Polestar.Nav.RegisterTravelData(d, replace)        -- TravelData.lua: flight masters, flights, transports, portals, inns
Polestar.Nav.AddTravelPaths(chunk)                 -- learned walking paths (nodes: c, wx, wy, gateway, uiMap)
Polestar.Nav.RegisterCrossings(d)                  -- zone crossings (merges; ids seen before are skipped)
Polestar.Nav.travel.SkipLeg() -> bool              -- leave this hearth/teleport/flight/ride out for the target; else the next leg
Polestar.Nav.travel.SkipReplans(leg) -> bool      -- skipping it replans (the prompts' "Skip this leg"), else "Mark this leg done"
Polestar.Nav.travel.RestoreWalk(c, x, y) -> bool  -- the path to (c, x, y) failed or was cleared: the walk's straight estimate again
Polestar.Nav.travel.WalkUnreachable(c, x, y) -> bool -- no walk joins the player to (c, x, y): a portal taken there is left out (#568)
Polestar.Nav.travel.Remeasured() -> bool          -- Walk.Measure landed: plan again, take it only if it goes another way
Polestar.Nav.travel.PricePaths() -> bool          -- a later walk's path landed (Walk.LegPath): its legs take its yards and hubs
Polestar.Nav.travel.WalkCostHook(fn)              -- fn(walk, cost) -> cost: a planner rule scaling walk costs, never times
Polestar.Nav.travel.HubText(leg) -> text | nil     -- "Hostile town: <names>" for a walk with leg.hubs
Polestar.Nav.travel.TakeWarning() -> text | nil    -- the current walk's hostile towns, once per walk (the arrow says it)
Polestar.Nav.walk.Measure(c, x, y, water, places) -- one reversed Path.FindMany from the target to the plan's places
Polestar.Nav.walk.Measured(c, x, y, water) -> walkCost | nil -- the planner's p.walkCost for that target: walkCost(c, wx, wy, start) -> cost, yards
Polestar.Nav.walk.LegPath(from, to) -> yards, hubs | nil -- a later walk's searched path: Find's job.yards and job.hubs
Polestar.Nav.travel.Progress() -> seconds, yards   -- the current leg's rest (allocation-free, always finite; rides count down)
Polestar.Nav.GetRouteGeometry() -> { legs = { { kind, pts = { { c, wx, wy }, ... }, current, choke }, ... } } | nil
-- leg = { kind = "walk"|"fly"|"boat"|"zeppelin"|"tram"|"portal"|"hearth"|"teleport"|"lift", from, to, label,
--         seconds, rest, yards, radius (arrival yards at `to`), waypoint (true: `to` is a crossing or chain node),
--         via (true: a walk to a path node on the way, nothing to do there; API.Target's next skips it),
--         handmade (a walk the crossing data lays out), crossing, side (a crossing walked from end a|b),
--         step ("crossing"|"chain"|"goto", or a chokepoint kind), choke = { kind, name } (ends at a chokepoint),
--         stops (fly: every taxi node hopped), transport, side (the ride or portal and the end boarded),
--         lift, side (a lift ride: Transit's lift id, "top"|"bottom" boarded),
--         item (hearth: 6948), spell (teleport), parent, seg, tail (pieces of a split walk),
--         engine ("cost": a walk into the target priced by the engine's measure; "path": by its own path),
--         hubs = { { id, name, areaId }, ... } (a walk whose engine path enters the other faction's towns) }
```

The planner is Dijkstra over the player, the target, known flight masters,
docks, walk-in portals (one way, `portals` in TravelData), the bound inn,
class teleports, learned path nodes and crossing waypoints. A flight master
of the player's faction not learnt yet, on the start's or the target's
continent, is a vertex too: walked to, learnt there (10 s: talking to it, its
"New flight path discovered") and flown from to known ones, never flown to
and never walked on from (no walk measure from it; otherwise Rut'theran's
would beat the Darnassus portal, #989) (#1174: Ironforge's, beside a player
who knows Menethil Harbor); its flight leg reads "Learn the flight path at X,
then fly to Y". Each vertex keeps two arrivals (#2812): the cheapest on foot,
whose walk on is limited (a walk from ground with no walk to the target walks
into it no more, #1564; a walk that stops at a place only to walk on is the same
walk past it, #1694), and the cheapest by a flight, ride, the Hearthstone or a
teleport, which may go on in every way; the second is kept while it is cheaper,
or while its way does not pass the vertex already (a boat out and back sheds
nothing, #1890). So a flight master first reached on foot from a cliff top
still lands the flight that walks on to the target. The known flight
masters (`flags.taxi`) come from the flight map when one opens and the game's
"New flight path discovered" (the world map's flight points can't add any:
on Forever they mark every node discovered, #1795). A continent counts
as seen (`flags.taxiSeen`, `{ [continent] = true }`, per character;
`Nav.GetTaxiSeen`) once a flight map opened there listed a discovered node of
it: that map lists every flight path the character has there. On a seen
continent a node missing from `flags.taxi` is one the character lacks; on
another Polestar can't tell, so While-here's "Learn the flight path" lines
(`Nav.UnknownTaxiOn`) and the map pins' "not discovered" wording
(`Maps.BuildTravelPins`, `o.seen`) stay away there (#1795). The set is made
once from the continents of the nodes `flags.taxi` already holds (each came
from a flight map there), so a character that opened one keeps its lines; it
waits for the travel data. On a continent not seen (the start's or the
target's), a flight master the
character may have (`maybeTaxi`, `Nav.TaxiMaybe`: its faction's or neutral,
its class's, in a zone whose level range starts at most 5 levels above the
character's, a capital's having none) is a vertex like a known one, each
landing there costing 60 s more (a cost, never a time); a flight leg through
one carries `maybe`, and a `fly` step landing there keeps "Fly to", led to
and arrived at like a known landing (`Own.maybeLanding`, not
`Own.unknownLanding`). The first flight map on that continent settles it:
`recordTaxiMap` reports a continent newly seen as a change, so the plan is
made again. Until then, once the route flies from, through or to such a
flight master on the player's continent, the guide window's banner asks for
any flight master's map there, once (`UI/GuideFrameBanner.lua`'s
`taxiMap`: gone when a flight map opens there; closed, for good on that
continent, `flags.taxiMapAsked`, `{ [continent] = true }`, per character;
#2189). It orders by
a cost (the Hearthstone carries a `HEARTH_MARGIN` of 120 s on top of its
time, a teleport a `TELEPORT_MARGIN` of 60 s) and keeps the real seconds of every leg apart, so
`seconds`/`rest` (the arrow's ETA) stay honest. Caps: 20000 pops, 40 ms,
1500 path nodes. With `Nav/Transit.lua` loaded, a ride's wait is the
timetable's (`Transit.NextDeparture(kind, id, now, side)`) for the moment
the player reaches the dock (plan time plus the seconds walked and flown to
it; timetabled rides are first-in first-out, so Dijkstra stays exact), else
the data's average. The call is wrapped in `pcall` and its answer checked
(finite, not negative): a broken timetable only falls back to the average
wait, never stops planning. `Transit.Teleports(now)` lists the castable teleports,
planned like the Hearthstone from the start. While a ride waits, the leg's
caption gains `Transit.Caption` ("Next boat in 1:20"), refreshed every
second; a crossing at a lift (`Transit.LiftNear`) the same.
The Hearthstone's hour-long cooldown is spent once a trip is long enough for
it to clearly pay (#1096, Fitz; 0.3.3's 8 and 5 minutes walked where a
hearth was better): a route `Nav.PlanRoute` chose with a
hearth leg is planned again without it (`noHearth`) and kept only while the
way without it takes at least `HEARTH_MIN_TRIP` (180 s) and the hearth saves
at least `HEARTH_MARGIN` (120 s) after its cast and loading screen
(`HEARTH_SECONDS`, 15 s); its label then says what it saves ("Hearth to
Sentinel Hill: saves 6 min"). It plans from wherever the Hearthstone is
bound (`bindInn`), for any target. `Nav.EstimateTravel` and the Engine's
`hearth` goal (`Own.hearthPlan`, via `Nav.HEARTH_*`) weigh it the same way.
A Hearthstone still cooling down counts with its wait (`p.hearthWait`, from
`hearthWait`: #1915), as a teleport's `ready` does: the wait plus its 15 s
against the other ways, with the same margin and minimum trip, and the hearth
leg's `seconds` hold the wait (the travel button shows the cooldown). Once the
live route hearths for a target (`legsFor`), a new plan for it passes
`hearthHeld`: the hearth stays while it saves any time at all, so a saving
near `HEARTH_MARGIN` does not flip the route between the hearth and the way
without it at each plan. A teleport to the bind point (`bind` in
`Transit.Teleports`: a Shaman's Astral Recall, spell 556) lands where the
Hearthstone does (`p.hearth`, resolved with no Hearthstone in the bags too:
`p.noStone`) and is weighed by the Hearthstone's rules, not a class
teleport's (`bindV`: its own `ready` and cast, `HEARTH_MARGIN`, the long-haul
hold, `hearthHeld`), its leg a teleport ("Cast Astral Recall", `leg.bind`).
With both at hand the one whose full cooldown the client says is shorter is
spent (`p.hearthLength`, the Hearthstone's use spell's, against the spell's
`length`, both `Compat.GetSpellBaseCooldown`; a cost under a second), the
Hearthstone when the client tells either not. A `hearth` goal takes it too:
`Own.hearthWait` reads nothing to wait for while it is ready (`Own.bindRecall`),
and `hearthText` then says "Cast Astral Recall".
A class teleport is cast only when it clearly pays (#1823: Teleport:
Stormwind won by a few seconds over a flight to Darkshire): it must save at
least `TELEPORT_MARGIN` (60 s) over the best way without teleports, and
`TELEPORT_SHARE` (a fifth) of that way when that is more, in the search's
cost. Each teleport edge carries `TELEPORT_MARGIN`, so a way the search takes
through one saves the minute already; only a teleport's way costing over four
minutes can fall short of the fifth, and then the same graph is searched once
more without teleports, only up to the cost at which the teleport pays
(`planRoute`'s `fifth`): reaching the target below it, that way is taken.
While a quest timer runs (`Compat.QuestTimerRunning`: a log quest with
`C_QuestLog.GetTimeAllowed`, not ready and not failed), the route and the
player's own estimates leave out the Hearthstone and the class teleports: a
player's teleport reset Trial of the Lake (#1327), and a hearth leaves an
escort behind. `QUEST_LOG_UPDATE` marks the state to read again on the next
`Refresh`, which plans again when it changed.
A class teleport whose landing lies in the zone the player stands in
(its point's `map` equals the plan's `map`, the player's zone) is never
planned: a Mage in Stormwind is not sent to Teleport: Stormwind to cross the
city (#1515).
A target that is one of a field goal's spawn areas (the Engine's waypoint
`spots`) is walked to while the player stands in one of those areas or
within 100 yd of its edge (`Travel.AtField`): no class teleport, no
Hearthstone, no flight (`noFlights`): the goal's mobs are where the player
is. A Gnome Mage among Pygmy Venom Web Spiders by the Darkened Bank, the
arrow on another of their spots, was sent to cast Teleport: Stormwind
(#1823).
A transport end is its ship's stop; where the ship lies in the water off
its pier, the end carries a board point on the deck (TravelData's `board`,
below), and the dock vertex is there: the walk to the boat ends on the
deck, with its height, and the boarding (60 yd), leaving (90 yd) and
arrival (120 yd) checks measure from it. The ride, its caption and its
timetable stay the transport's (`Nav.GetTravelData()` ends keep the stop,
`end.board` the deck).
`NAV_TRANSIT(changed, own)` plans again at once for the player's own rides
and teleport changes (`own`, or `changed` nil); a shared time from another
player only when a leg from the current one on uses a changed service
(`changed[leg.transport.id]` or `changed[leg.lift]`), at most every 20 s
(a held-back one runs on the next Refresh after that). A ghost
(`UnitIsGhost`) plans walking only. `SkipLeg` leaves the current hearth,
teleport spell, flight (its departure flight master), ride or portal out of
every plan for this target (another target may use it again) and plans
again; a walk or lift step just moves on. Where the trip has been is left
out of the plans for this target the same way once it is behind the player
(`Travel.Behind`): a flight's departure flight master once the flight has
landed away from it (`Travel.TakeOff` names it: the route's flight leg's,
else the flight master within 60 yd of where the flight left;
`Travel.Landed` leaves it out, but not after a flight that came down within
60 yd of it, one that never got away), a boat's, zeppelin's, tram's or
portal's transport once it has arrived. So a plan made later on the way
never goes back: from Stormwind the route flew to Sentinel Hill and on
landing planned the flight back, over and over (#1890). A flight master left
behind counts again once the player is back at it: landed there, or standing
within 60 yd of it (from Southshore a flight to Menethil Harbor and back left
Southshore out, and the route rode round into the Hinterlands instead of
flying to Aerie Peak, #4227); a flight leg the player skipped stays out. A crossing's near
end reached (the walk to it, or the far end on the crossing's own walk or on
the walk on to it from a start on it) is passed the same way a skipped one is
(`passCrossing`): a plan from within the ends' distance of the far end walks on
to it and from there, whatever zone the walking maps put the player in (0.4.0,
the border sweep: reaching an end plans again, and by then the player was a few
steps on; just past the near end's reach the plan sent them back to it, and at
the far end, in a zone the winding zone line put them in, back through the
crossing, 68 times in 4 minutes between the Swamp of Sorrows and the Blasted
Lands). Its far end reached, the crossing is walked through: within that
distance the plan starts on the far end's side, so where the zone line winds
past the far end (a patch of Durotar beside Orgrimmar's end of its gate to the
Barrens) it goes on from where the player stands, never back to the far end.
The walk on to the far end from a start on the crossing makes no step of a pass
along it, as the crossing's own walk makes none (a lift it rides still is one).
`Progress` counts a
ride, flight, hearth or teleport down from when it became current (a flight
from take-off, when the player is first on the taxi); `Remaining`, the
arrow's ETA on those legs, counts down the same way. `EstimateTravel`
evicts its oldest cached answer when 64 are held. A budgeted call (only
`API.Estimate`'s) starts no new plan once the frame has spent 25 ms planning
estimates (`debugprofilestop`) and answers `nil, "busy"` until the next
frame; the plan it does start may still run to its 40 ms cap. Polestar's own
callers (`ns.TravelCost`, `Nearby.Rank`, the item sources, the dungeon
pickup order) are never refused, so a ranking compares full plans only; their
own caps and the cache bound them. The arrow's ETA adds the 1.25 detour only to straight distances
(`Nav.Sample`'s sixth value `measured` is true along a path).

**Walking paths.** `Nav/Walk.lua` lets the arrow follow real paths on the
ground with Shortest Path Forever's walking engine ("In-game walking routes
(Polestar_Nav)" below). The planner above stays synchronous; its walks into
the target are priced by the engine's measure (below), its other walks by
straight lines until their paths are searched. The walk the arrow is
on is searched first: player to the current walk leg's end, or to the target,
with `Path.Find` on the player's continent (from the player's height,
`Compat.GetPlayerUnitPosition`; a ghost with `waterWalking`). Until the answer, and
whenever there is none, the arrow points straight as before. With a path,
`Nav.Sample` follows it with `Nav/Follow.lua`, which knows nothing of where
the path came from (the walking engine today, a guide leg's polyline later):
`Follow.Step(xs, ys, zs, left, n, state, px, py, stop, join, sight, hill)`. The player's place
on the path is their projection onto it: the nearest point on a segment
from the current one to 60 yd further along, so a point passed to one side
counts as passed, and coming at the path at an angle or walking beside a
road never holds the arrow on a node. The projection only moves forward;
a later segment that is not the next one takes over only when 4 yd nearer
(the far side of a hairpin), and it never moves past a blocking point the
player has not come within 5 yd of: a point on another floor than the one
before it (stairs, a ramp, a lift's landing; outdoors one come within 5 yd of
stays passed for the path, 0.4.0: a player who walked by a dip at its edge was
held behind it for good), and,
on a piece of a split walk, every point past its chokepoint's spot on the path
(`Travel.Aim` passes `leg.stop` as `stop`: the point before the spot plus the
share of the way to the next). The aim slides on to the spot, never past it,
once the player is past that point before it or within 1 yd of it (held at
the point, the arrow pointed at the feet of a player standing there when the
chokepoint lay far along a sparse path's piece, 0.3.8, and of one standing a
hair short of it, 0.4.0); from further back it stops at the point, as at any
stop (0.4.0, the border sweep: let on sooner it cut the corner there, off the
ramp down into Un'Goro Crater). Nor does the aim pass a floor change that ends
the player's own segment before they come within 5 yd of it (0.4.0: measured
from that point's floor, the path beyond lay on the aim's floor, and a walk to
a Thunder Bluff lift that dropped into a hollow first stopped at the drop with
the arrow at the player's feet). Once the player comes within 5 yd of the
arrow's last aim along the path, the segments up to the aim's own take over at
once (0.4.0: in a switchback of points 4 yd apart the arrow kept aiming at the
spot the player stood on).
Another floor is more
than 6 yd (`FLOOR_STEP`) above or below; outdoors (`Walk.Aim` passes `hill`)
it must also be steeper than 45° (`FLOOR_GRADE`, 1 yd up or down per yard
across from the point it is measured against). 0.3.7 (Fitz in Desolace: "it
gets stuck on a point and fixates on it"): the paths are corners joined by
long straight pieces, so the 6 yd rule alone took a hillside between two
corners for a floor (14,244 of its 14,588 floors on the baked legs, in 70% of
them), held the arrow on the first until the player came within 5 yd, and
left it pointing back at it when they cut it. Indoors the same 45° holds
(0.3.8, the arrow replay: 772 of the 803 gentle indoor steps on the baked legs
held it, in tunnels, mines and the cities' ramps) except where the path
doubles back over itself: `Follow.Mark`, run by `Walk` on each path as it
comes in (a router path, a baked leg), marks a point when another part of the
path within 80 yd along it lies within 15 yd across and more than 6 yd above
or below, further along than across (along less across over 15 yd: a spiral
stair, a switchback, the Undercity's rings over rings), and indoors a marked
point keeps the 6 yd rule (`state.dbl`, `state.marked`); the player's place
is found across, and there only the floor rule keeps it from jumping to the
part above or below. A drop, a lift, a climb and a floor straight overhead
are steeper than 45°.
A path that lands late (a search asked when the player strayed, from where
they stood then) is followed from the player's place on it (`Follow.Catch`,
called by `Walk.Aim` with the yards walked since the ask): the nearest point
within those yards plus 60 along and 25 yd of the player, never past `stop`,
and within 10 yd of their floor when it is known. 0.3.7 (Fitz walking down a
steep slope: the arrow pointed back until he stopped): each late path started
behind him with steep corners between, the follower held at the first, he
strayed again, and the next late path did the same. The arrow's own search is
urgent (`job.urgent`, Routing/PathJobs.lua): it is sliced before every other
search but a finished one's answer, never sharing the frame budget with the
later legs'. From the projection the
arrow aims at the furthest point along the path within 35 yd of the player
(`RADIUS`) and 45 yd along it (`AHEAD`), between points, so it slides along
the path as the player moves. Every path point on the way lies within
12 yd (`PAD`) of the line from the projection to it, so a road's wiggles stay
inside; a real corner stops the aim where the line cuts inside it by 6 yd
(`CORNER_PAD`), and it comes round as the player does. Where points are 8 yd
or less apart on both sides, the aim slides along the path smoothed over each
point's neighbours, so a zigzag either side of the road cancels out. It never
aims onto another floor, past the path's end (the leg's goal: crossings,
approach chains and guide gotos are legs of their own) or past `stop`. When
no path ahead lies within 35 yd (the player has wandered off), it points back
to the path 10 yd ahead of their place on it. Beside the path in open ground
(0.3.5; Fitz, 0.3.4, running parallel to the path up a Tirisfal hillside: the
arrow pointed 90° back to it while the target lay ahead) the corridor is
wider: outdoors, with the floor under the player known, `Walk.Aim` passes
`sight`, and a player more than 15 yd (`BODY`) and at most 100 yd (`OPEN`)
off the path, or within 50 yd (`join`) of a fresh path's start (a search from
where they stand runs straight across to a road first), aims at the furthest
point along it, up to 150 yd past their place on it, that they can walk to in
a straight line: `Path.Sight` (Routing/PathGrid.lua) walks the grid cells
of the line as the drawn line's straightening does, following the surface
from the one under the player, and refuses a closed step (a wall, a cliff
edge), another floor, water, indoor or indoor city ground and a town hostile
to the player's faction; it reads decoded clusters only (unknown otherwise),
decodes nothing, puts back the use stamps it moved and allocates nothing.
The candidates run from the furthest in, ever closer together, so a look
costs one line in open ground and about ten at most, and it is made again
only after the player moves 2 yd. Where nothing ahead is in sight (beside a
cliff, a river crossed by a bridge, a building's walls) the aim is the
corridor's above: tight. The aim never runs back along the path: a point
found in sight stays the aim until the player passes it, a further one is
found, or they have moved 12 yd (`SIGHT_HOLD`) without seeing it again (on
the real maps the grid closes a step at a lamp post or a fence post between
two looks), and within 15 yd of the path (the road's join) the corridor's aim
wins whenever it lies further along. A point held ahead keeps the arrow on it
until the player comes within 10 yd of the path (`SIGHT_NEAR`), not 15, and
nearer still it stays the aim, not looked for again, while it lies further
along than the corridor's (0.3.6: a player following it back toward the path
wobbled across 15 yd, and the arrow flipped 37-57° between the two aims at
every crossing). While a point ahead is in sight
(`state.sighted`) the player has not strayed: no new search. The route line's walk then starts
from the player toward that point (`Walk.SightAim`, Maps/RouteLines.lua), not
straight across to the nearest one. More than 60 yd off the walk
(`LIVE_REACH`), where no point of it is in reach, the line starts from the
player toward the arrow's aim whatever it is (`Walk.LastAim`: the point in
sight, the corridor's, or the point 10 yd past the player's place); before
0.3.8 it kept the start it last had in reach, so line and arrow disagreed on
every stray (12.5% of the moving time on a stray-heavy replay sample). The yards it reports are
the yards left along the path (straight to the end of the segment the player
is on, then along it); with the arrow on a point in sight beside the path,
straight to that point, then along the path from it (0.3.6: beside the path
the segment's end could lie behind the player, and the yards counted up while
they closed on the target). `Travel.Aim` returns those
yards as a fifth value, and `Walk.Progress(c, x, y)` gives the yards along
the path to the player's place on it and the yards between them. The arrow
eases into each new direction on the target's bearing on the map (turning
the camera moves it at once): a critically damped spring (`Nav/Arrow.lua`'s
`TURN`: 24/s, or 48 or 12 with `nav.arrowTurn` "snappy" or "gentle"), solved
exactly over each frame so it moves the same at any frame rate, swinging at
most `MAX_TURN`, about 200 degrees a second. Its speed carries over (0.4.0):
when the aim moves, 20 times a second while walking, the arrow gathers speed
into the new direction and slows into it, never past it from rest, where the
first-order ease before it (12/s, 24, 6) jumped to full speed at every move.
Each rate is twice the old one, so the arrow trails a turning aim as closely
(1/12 s with "smooth") and takes a new direction sooner (90% of the way in
0.16 s, against 0.19). On six test walks along real routes (Goldshire to the
Fargodeep Mine, Thelsamar to the Stonewrought Dam, Elwynn to Sentinel Hill;
each on foot swaying 2 yd and mounted on the line, the aim replayed through
each turn), at 60 frames a second, the swing's angular acceleration fell 40%
(RMS) and its jerk 65% with "smooth" (24% and 37% with "snappy", 59% and 83%
with "gentle"), the arrow ran as close behind the aim (0.42° on average,
against 0.41°), and a frame's step costs 0.05 µs more. The 3D arrow, a sheet
of 100 frames 3.6 degrees apart, is drawn between frames (`Nav.ArrowBlend`):
the nearest whole and the one on the heading's other side over it at its
share, half at most, so where both are solid the arrow is their blend and
never shows through; the highlights, added light, cross-fade exactly. It
turns without 3.6° steps, and its textures change only while it turns.
A path is straightened once as it is taken (0.3.8; Fitz: "that first
waypoint shouldn't make 90° bends"), a searched one when it lands and a
baked leg when it is picked (`Follow.Smooth`, called by `Walk.lua`): from
each point kept, the furthest later point within 150 yd that `Path.Sight`
says is a straight walk from it, from that point's height, never past a
point on another floor than its neighbour, nor either end of a leg's jump,
drop, climb or lift. The router's own straightening keeps to ground no
costlier than the path's (a road's bends stay) and stops at its first
blocked candidate; this one asks only for a walkable line and tries the
candidates from the furthest in. On the 0.3.7 recordings it drops a third of
the corners (2.28 to 1.56 per 100 yd) and 37% of the turns over 45° (41%
without the read cap). A line the grid cannot answer (a
cluster not decoded) keeps its corner, and one path costs 64 line reads at
most, once. A search asked without a height (the floor not known yet) starts
from every surface at its spot; its first point carries the height of the
start node the search kept (`Path.Find`), so its start is straightened too:
paths whose first corner turns over 45° fell from 18.1% to 15.4%, the rest
being real (a town's buildings, a camp's tents). On the path in open ground,
with the floor known, the beside-the-path look also runs, up to 40 yd along
(`LOOK_AHEAD`; Fitz: "set the arrow's point further away"): its point wins
when it lies further along than the corridor's, past 35 yd on a straight, and
it is a point the line check cleared; a point held further along (found
beside the path) stays until it is passed or a further one is found. With
both, on the recordings, the arrow turned 1% less per second, swung over 30°
in a second 3% less often, and aimed across a wall 0.6 points less often;
where it points against where players walked did not change (31.9° off on
average, -0.3° within noise).
A new goal (more than 1 yd away from the searched one) cancels the search
in flight and drops the path; more than 25 yd off the path asks again, unless
the aim is in sight as above (at
most every 2 s, every 10 s while more than 2,000 yd of the walk are left:
each ask searches the whole walk; the old path kept meanwhile; walking on away from the goal, each stray
that finds the player farther along the walk than its start doubles the wait, up to 10 s, and turning back 5 yd
along it, or a new goal, brings back the 2 s, #4873); a failed search (`nodata`,
`outside`, `offmesh`, `unreachable`, `no safe walking route`, `error`, `Path.Available(map)` false,
or `Find` raising) is asked again after 15 s once the player stands 5 yd (the router's arrival distance) from
where it was asked; a `no safe walking route` that no policy gave (no `blockedReason`: the router's departure
rule, a line it could not check) is asked again once 2 s later, moved or not (#3448). Meanwhile, as before 0.4.2 (#3409, Fitz's ruling), the arrow points straight at the goal
(`Nav.noWalk`: a start off the walking map, no maps there, a capital's floor out of reach, a corpse run's checked
detour without its walk) and says why under its label ("The last steps here aren't mapped"); its line is drawn
straight (`Nav.CanDrawGroundApproach`). 0.4.2 drew nothing and asked again only 25 yd away. While its answer is still to
come it gives neither. Nothing is asked for in combat (the engine's own queue waits out combat as well).
The walk to the target's own point carries the target's height: the Engine
waypoint's `z` (a guide goal at an NPC or object, Guide data), which
`Nav.GetTargetWorld()` returns fourth (a target set with `Nav.SetTarget` has
none). It goes to `Path.Find` as `to.z` with `to.reach` (10 yd), so the path
ends on that floor, or at the nearest surface on its level within 10 yd that a
walk reaches; its answer stands, one whose last engine point lies more than 30
yd above or below it too (the arrow says "The last steps here aren't mapped":
before WorldFloor, 2026-11-18, such a walk was asked again without the height
and ended on whichever floor was cheapest at the spot). A search with it that
finds no walk at all is asked once more without it (not in a capital: "The
capitals' floors" below), said too, and that answer stands for the goal (later
searches for it, after straying, go without it too). A walk to a leg's end with a height of its own (a dock's
board point, a tram, zeppelin or portal end's floor: "End heights" below)
carries that one the same way; walks to other leg ends go
without a height (docs/NAV_QA.md Z1-Z3). A later walk from a board point
(off the boat) starts at the deck's height (`from.z`; asked once more with
neither height when that fails), and the measure into the target gives each
dock place its deck height (`FindMany`'s per-target `z`). An end without a
height (a map-click waypoint, a hand-set target) whose walk finds nothing is
walked again from each other surface of its cell, lowest first, the start's
then the goal's, six tries at most (`Routing/Path.lua` `runAny`, for `Find`
and `FindCost`): the surface a search without a height picks can be a pocket
no walk leaves (William MacGregor's house in Westfall: the ground's surface
4 yd over the house floor).
An end without a height starts from each surface within a cell of it at a
distinct height (within 10 yd counts as one; `Routing/Path.lua`
`surfaces`). In its own cell, indoor ground (indoor or indoor city) up to
10 yd over a surface that is not takes that surface's place: under a city's
streets lies the terrain the city was built over, joined to the world only
far away. In Stormwind's Dwarven District it lies 2 yd under the street: a
start without a height there started from a roof and the buried ground,
never the street, and walked 19,225 yd to Westfall for a 3,465-yd walk
(#1890).
**The player's floor (#234, Ruling 36).** Forever's `UnitPosition` gives no
height (Compat reads its 0 as none), and `Path.Find` from a point without one
starts from the cheapest surface within a cell of it: a roof, rock top,
bridge or upper floor above the player (at the Den's camp in the Valley of
Trials, the rock top over the Den, whence Fastest crossed the hill to
Hana'zua). So `Walk.lua` follows the height of the surface under the player:
`Walk.Aim` checks at most every 0.25 s and reads the cell's surfaces
(`Path.SurfacesAt`, into one reused table) only after moving 1 yd. A water
surface is read only while `Compat.IsSwimming()` says so (or for a ghost), a
dry one only while not, when the cell has both (#2215: Booty Bay's docks lie 8
yd over the bay, and the lowest was the water). The NPC whose window the
player opens (`NpcFloor.Talked`: its spawn within 10 yd) puts a followed floor
more than 6 yd off its height right, once per window, standing still too (a
ramp walked up over a deck that runs on under it kept the follow on the deck,
20 yd under Fleet Master Seahorn). Unknown,
it seeds where the cell's surfaces lie within 10 yd (the router's `ZTOL`:
the lowest), or, when `Compat.IsIndoors()` says indoors and the surfaces
differ in indoor-ness (class indoor or indoor city against the rest), on the
indoor ones when they lie within 10 yd (off the Undercity's lifts: the city
under Tirisfal's outdoor ground). Outdoors says nothing: a city's streets and
gates are of the indoor city class under the open sky (Stormwind's Trade
District over its canal level, Ironforge's gate under the mountain), so the
one outdoor surface there is the ground below or above; it never overrides a followed floor with
the indoor state. Where seed cannot tell (the Undercity: every cell has indoor
layers more than 10 yd apart), each surface read (indoors: the indoor ones) is
a candidate floor that follows the surface within 10 yd of it at each read; one
with none there two reads in a row is gone, and while any are followed they
decide instead of seed; the last one left is the floor (a few dozen yards on
the Trade Quarter's ring rule out the entrance hall above it). Some never come
down to one (the canal ring: canal and walkway under every step); while the
client says indoors, a search from the player with the floor unknown starts
only on the candidate floors (`Path.Find`'s `from.floors`, the player's place
in `Walk.Measure` too): the canals and streets, never the roofs or the Ruins'
ground over them. On a map whose surfaces carry their area (`Path.AreaFormat`:
each WMO group's WMOAreaTable row, `Path.SurfacesAt`'s fifth argument), the
surfaces the client's subzone names (the Undercity's "The Canals", its
quarters, the hall's "Ruins of Lordaeron"; each row's name in the client's
language: the language folder's `Subzones.lua`, else its English name,
`Path.AreaName`) are the floor at once when they lie within 10 yd; on
several levels (the hall and its gallery; the Trade Quarter's ring, walkway
and canal) they keep the candidate floors to those levels (`Walk.Floors`: a
chain node then holds the start when one of them is on its floor and none
lies more than 20 yd below it; the plan is made again once the floor or the
floors are known). They come before the seed and the candidates, and a single
named level corrects a followed floor on another level. `Walk.Floor`
gives the planner that floor (the client's height first): a crossing end with
a height (`z`) is reached, and a leading walk to it dropped, only with the
floor within 20 yd of it, or with the floor unknown within 5 yd; a crossing's
walk begun near its end with the floor then found off it plans again. Known, it follows the surface nearest it, never more than
4 yd above (a ramp or stairs at mount speed, plus a jump); any drop is a
fall; none is unknown. It is unknown again on another continent, after more
than 30 yd from where it was last read (a hearth, teleport, landing, loading
screen), after moving with no check for 2 s, on a taxi or a transport
(`Transit.Riding`), within 8 yd of a lift (`Transit.LiftNear`: it changes
level without moving), on a ghost state change, and on a read that raises.
The read never decodes: a cell whose cluster is not decoded reads nil and
queues `Path.Prefetch`, which decodes it under the router's frame budget as a
search's clusters are (not in combat); meanwhile the floor is kept, checked
but not read, and followed from there once the cluster is in. The arrow's
search starts from the client's height when it gives one, else from the
floor when known, checked within 2 s and read within 5 yd of the player
(`from.z`); a search with it that finds nothing is asked once more without it,
keeping the goal's height (one that ends off the goal's floor drops the
goal's height, Z2, keeping the start), and that answer stands. The player's
place in `Walk.Measure` takes the same height. Unknown, every search is as
before; when the floor then becomes known within 5 s of a search sent
without a start height (an arrival: login, hearth, a landing; ambiguous
ground walked off), it is asked once more from the floor (Ruling 36b), once
per such search and never in combat. The router keeps the one cluster the
floor reads decoded, through `Idle` too: the one the player stands in (a read
of another decoded cluster takes the slot at once; a `Path.Prefetch` that
lands after the player walked back keeps out of it). `Path.ReleaseSurfaces()`
cancels a pending prefetch and drops it: the target cleared or no `Walk.Aim`
for 2 s (`Walk:Refresh`), never a style change, a level-up or a hand-made
walk, which only clear the walk.
**The capitals' floors (2026-11-18).** In the six capitals (Stormwind,
Ironforge, Orgrimmar, the Undercity, Thunder Bluff, Darnassus: the point's
zone by `Travel.ZoneOf`) a walk is never planned without a height and never
asked again without its goal's. Their streets float 11-38 yd over the
terrain they were built on, or run under Ironforge's mountain, and searched
without a height 33-66% of recorded city walks started or ended on another
floor or walked the ground under the streets (CityPaths' held-out gate). The
floor unknown, a read seeds on the surface (within 10 yd) nearest the floor
the capital says, before the seed and the candidates: right after a flight
lands (30 s, within 20 yd) the flight point's height (TravelData's `taxiZ`,
TaxiNodes); else the NPC the player talked to or targeted, else the newest
moused over or in a nameplate, within 15 s and its spawn within 30 yd
(`Nav/NpcFloor.lua`, the Codex's spawn heights; an NPC with spawns on two
levels there says nothing); on that height's level, or alone, the trail floor
(`Path.TrailFloor`, the surface most walked within 4 yd by 3+ recorded
players). A search from the player with no floor read starts from the same.
These only seed an unknown floor: a floor followed in through a gate keeps
(but for the NPC whose window opens, anywhere: above). Outside the capitals
(no trail layer there) a flight's landing's height, else the NPC whose window
the player just opened, seeds an unknown floor the same way.
A goal there without a height ends on the trail floor at it. A goal there
with a height is searched with `to.reach` (10 yd): when no walk reaches its
own floor, or the walk ends more than 10 yd off its level, the router walks
to the nearest surface on that level within 10 yd that a walk reaches
(`Routing/Path.lua` `nearby`, six tries, `job.reached`); the arrow then says
"The last steps here aren't mapped" under its label, as it does when none is
found (the straight arrow, never marked unreachable for the planner). #2860:
Daryl Riknussun's platform in the Great Forge, which the maps reach only at
its foot, was walked to without his height out of the gate and over the
mountain, 3,515 yd for a 356 yd walk. The measure into such a target and the
later walks to it take the same reach (`FindMany`'s `from.reach` for the
reversed batch); a measure that finds nothing keeps the straight estimates.
Hand-made walks win: a crossing's own walk from end to end (but one between
ends whose heights, `z`, lie 20 yd or more apart: a lift, which the engine
rides), a walk between chain neighbours, to a chain node past its mouth, or
from inside a chain (`leg.handmade`: the data's own links), and a
guide goal whose last located goal before it, across steps, is a `goto`
(the author's way in: a cave's mouth, a building's door; the goto itself is
walked; goals within 3 yd of the target, another quest of the same NPC,
are looked past) keep the straight arrow, so a target underground is never
routed over the hill above it, nor one upstairs onto a ledge outside its
floor (#1338). `nav.navRouting` (default on, Guide > Arrow & routes) off, the
engine missing, or Polestar_Nav not loaded: the straight arrow everywhere.
`GetRouteGeometry` (rebuilt on `NAV_ROUTE_GEOMETRY`, which fires on every
plan, leg change, target change and path arrival) gives the map lines the
legs from the current one on: the current walk as the engine's points once
in, else its search's sketch (below) until then, else player (or leg start)
to leg end; a later walk as its own searched path once in, else its sketch
(below), else straight; a crossing the arrow walks straight, current or
later, as its own searched path or sketch when that is at most twice the
straight line's length, else straight; a flight as its hop nodes; a ride or
portal as its two ends; a hearth or teleport as from and to.

**Route style.** `nav.routeStyle` (Guide > Arrow & routes > Routes, "Route
style"; `"fastest"`, `"balanced"` (the default) or `"roads"`) goes as
`opts.style` with every search Walk.lua makes: the arrow's own walk, the
planner's measure (`FindMany`) and every later walk. It is sent as saved;
the router (`Costs.Style`) reads anything else (an older build's value, a
typo, nil) as Balanced. A change (`Walk:OnSettings`, which notes the style
at the first settings pass) drops every walk priced in the old style: the
arrow's path (`Walk.Clear`, straight until the new one is in), the
measure in flight and the kept measures, the later walk in flight and the
kept later paths; then `Travel.Replan` plans at once, its plan measures the
walks into the target again and the arrow and the later walks are searched
again, all in the new style. No line drawn in the old style stays.

**Zone danger.** Every search Walk.lua makes also goes with `opts.danger`,
`Nav.danger.Table(level, startZone, goalZone)` (`Nav/Danger.lua`): every zone
with a level range (`Maps.EachZoneLevels`) whose lowest level is at least the
player's + 4 (x3) or more than + 10 (x20, the other faction's towns' strength), `Nav.danger.Mult`; a zone without a
range (a city, an unknown one) never counts, and nil when none does. The
idea and its 4-level threshold come from Ding! (Yendi, `ding-travel`
2bccf01). The zones a walk starts and ends in are left out (`Path.ZoneAt` at
its two ends: the player and the arrow's goal, a later walk's from and to),
so a quest inside a dangerous zone is still walked to; the planner's measure
(`FindMany`, one opts for all its places) leaves out the target's zone only,
so a place inside a dangerous zone is priced through it. A table is built
once per level and zone pair (the router keys its caches by its signature).
The level is `Nav.danger.Level()`: `Compat.GetPlayerInfo().level`, or
`PLAYER_LEVEL_UP`'s when higher (the client's can lag the event; Danger.lua's
own handler keeps it, registered before Walk.lua's). A level-up drops every
walk priced at the old level and re-plans at once, as a style change does.

The journey planner's straight estimates take the same rule
(`Nav.danger.Along(danger, map, x1, y1, x2, y2)`, `p.walkDanger`): a straight
walk's cost (never its time) is multiplied by the mean, over the middle of
each 100 yd piece of the line, of `danger[Path.ZoneAt(...)]` (1 elsewhere);
the table is the plan's level's without the player's and the target's zones,
and a line's own ends count like any other ground (a walk between two zone
crossings inside Western Plaguelands is a walk through it, #566) (`Travel.Replan` and
`Nav.EstimateTravel` alike; the latter's 5 s cache is keyed by the level
too). A walk half through a far-above zone costs x10.5, half through a
dangerous one x2. The zones read are kept per chunk (16 to a tile) for the
session's `Path.ZoneAt`, so later plans between the same places ask the
router nothing; a chunk not seen yet is read with its whole tile in one pass
(`Path.ZoneTile`: 512 bytes a tile, kept beside the chunks; 0.4.0, D18: a
plan's first lines across a continent read up to 4,569 chunks one pass each,
up to 22 ms; by tile under 13 ms, the same answers). With `nav.navRouting` off or the guiding handed to Shortest
Path Forever (`Nav.HandedOff()`), the next plan's estimates are today's at
once, even though the loaded engine stays; likewise without `Path.ZoneAt` (no
maps), its zone field or a dangerous zone. A measured walk (`p.walkCost`)
already carries the router's pricing.

A zone's road through (0.4.0, #1972): a straight walk from one of a zone's
crossings to another, or over one (both ends crossing ends of the crossing
data, in the same zone or the two ends of one crossing), is the zone's road
through, and there a zone far above by at most 20 levels counts as
dangerous, x3, never x20 (`Nav.danger.Along`'s `road`; the Table's zones
within the gap, `roadOf`). A zone's lowest level comes from all its
creatures, and the road through can run well clear of them: Deadwind Pass
(55) lies between Duskwood and the Swamp of Sorrows, players' recordings show
12 people walking or riding its pass at levels 36 to 46 with no death and no
fight on it, and its level-55 creatures live 64 yd and more off the pass. At
x20 a level 37 bound for Watcher Biggs was sent by flight to Lakeshire and
round the Riverglades coast, three times as far; at x3 the plan walks the
pass, and a way about as short elsewhere still wins. More than 20 levels
above (no recording shows such a road walked), off the road (a walk that
cuts across the zone elsewhere) and in the engine's own walks, x20 as
before: the arrow's legs along the road start or end in the zone, so its
walks there never count it.

**Walks priced by the engine.** A straight line x1.25 cannot tell a walk
round a ridge from one over it, so the planner would land at a flight master
whose straight walk crosses a mountain. On a continent the engine covers
(`Path.Available`), each plan hands Walk.lua the places a walk to the target
can start from (`p.places`: the player, known flight masters, docks and
portal ends, the bound inn, teleport landings, crossing ends and chain
mouths), and `Walk.Measure` runs one `Path.FindMany` from the target (at the
target's height, `Nav.GetTargetWorld`'s fourth value, so a walk into an
Undercity quarter is measured to its floor; a batch with it that finds
nothing is asked once more without it) to the nearest 16 of them within
3000 yd, reversed (`reverse = true`), so each cost is that place's walk to
the target (after Shortest Path Forever's goal batch,
`Journey/JourneySearch.lua`, v1.16.0), with its yards beside it
(`job.yards[i]`). The next plans take `p.walkCost` (`Walk.Measured`: cost,
yards) and order those walks by the cost and time them by the yards, at run
speed, with no detour;
their legs carry `engine = "cost"` (a target inside an approach chain is
reached by the chain's straight link and keeps its straight price). Rules: a
place the engine finds no walk from (`false`: Thunder Bluff's flight
master, on a tower it cannot snap from) and every place when none has a walk
(the target snapped off the ground) or the batch failed keep the straight
estimate, except a portal's end: it walks to the target by no route (#989),
and neither does any place walked to from it (Rut'theran's boat pier beside
the portal's landing, #1564) until a ride, a flight or the Hearthstone takes
the player off that ground; a place farther or beyond the nearest 16 keeps it too; a target
within 400 yd of the player is not measured at all (its plan keeps the
straight estimates, the arrow its own search: a batch is about a second of
router work, and a guide sets such a waypoint at every turn-in). A new target
that cuts a measure short (Next clicked again and again, hand-ins one after
another) is owed, as in a fight, until the targets have held still
`Walk.measureQuiet` (0.5 s): only the last one is measured, and the plans keep
their estimates meanwhile; a target that cuts nothing short is measured at
once (the arrow's own walk, `Walk.Aim`, is never held). The
player's measure holds within 50 yd of where it was taken. Farther, the
player's walk counts as missing from the measure, so the next plan (at most
once per replan) measures it again: alone (a batch of one from the target,
at the height and with the opts the measure found its walks with, the other
places' walks kept, as a batch prices each place's walk on its own) when
every other place is in the measure, else in a whole batch; meanwhile it is that measure less the
yards moved (its cost scaled alike), never less than the straight distance (x1.0), so a walk never
gets dearer for coming closer. Within 400 yd of the target, where it is not measured again, the
player's walk keeps the straight estimate (#1053: a winding walk measured from the Barrens, less
the yards moved, still counted thousands of yards beside Hamuul Runetotem on Thunder Bluff's Elder
Rise, and the route went to the north lift's top and back). A walk on from a crossing's far end or a
chain's mouth is no hand-made walk: the arrow and the route lines follow the
engine's path on it like any other. Measures
are fixed per target (the last 4 targets are kept), so plans never
flip-flop on them; a target is measured again only when a plan has a place
its measure lacks (a flight master learned, a new bind, the player come
within reach or walked away). When a measure lands, `Travel.Remeasured`
plans once more and takes the new plan only if it goes another way (other
flights, rides, portals, hearth, teleports, crossings or chain waypoints);
the same way keeps the route and its progress, and its later walks take the
fresh plan's prices (a walk already priced by its own path keeps that). On a
flight it waits for the landing (which plans again), on a boat for the next
Refresh after the ride. One batch runs at a time; a new target cancels the
old one's; none starts in combat (owed until it ends; the engine's queue
pauses a running one), with `nav.navRouting` off, or while handed off to
Shortest Path Forever (`Walk:Refresh` cancels one in flight). The planner
itself never waits: the first plan is straight, the measured one follows a
few frames later.

**Walks the engine's paths measured after the plan (#3920).** The measure
prices the 16 places nearest the target within 3,000 yd; a player farther
out, or past those 16, keeps the straight estimate. Every path the engine
searches into the target later is remembered for that target
(`Travel.NoteWalk`): the arrow's path from where the player stands
(`Travel.SplitWalk`'s total, `Travel.WalkMeasured`) and a later walk's path
(`Travel.PricePaths`, `Travel.WalkPriced`). Each plan for the target prices
an unmeasured start by the arrow's path (`p.walkLeft`: the live walk's yards
left, else the remembered yards less the ground covered since, summed each
second by `Travel.WalkedMoved` so a flight or a teleport uses it up; never
under the straight distance) and an unmeasured place by its path
(`p.walked`, matched by its point). A path that takes over 20 s more than
the plan priced the walk plans once more on the next tick, as walking on
does (`Travel.Replan`'s soft replan, once per walk: the live walk stays
unless another way saves `keep.SAVES`, a way it left costing at least what it
had left then, so the border sweep's back and forth stays fixed): from Moonglade, 2,999 yd
straight from Mourning's Rest and 10,090 along the path, the walk was priced
at 9 minutes and stayed the route over Faustron's flight to the Tainted
Foothills.

**Walk speed (#3913).** The live route and the player's estimates time and
weigh every walk at the character's ground speed (`Travel.GroundSpeed`):
run speed (7 yd/s) for a ghost, an escort or a character without riding,
else the mount's from the riding skill (skill 150 or more: x2, else x1.6),
read from the skill, not from whether the player is mounted now
(`Travel.walkSpeed`, kept for the live route's later path measures). Priced
as if run, a mounted player's way with more riding lost to one with less
(Stormwind to Gadgetzan by Booty Bay and Ratchet instead of Farholde Keep and
the Powderfuse Port boat).

**Every walk's shape at once.** A search from a cold start is mostly its
endpoint and lift-landing grid searches and the clusters it decodes (Mulgore
below Thunder Bluff to the Barrens: about 0.5 s of CPU, 2-3 s at a 60 fps
frame budget), and the later walks wait for the planner's measure besides.
So as soon as a route is planned (`ROUTE_CHANGED`, `ROUTE_ADVANCED`) every
later walk leg that will be searched (below), and a crossing the arrow walks
straight, is sketched with `Path.FindCoarse`, one at a time, ahead of the
measure (a drawn job) and whatever else runs: an A* over the entrance graph
alone (Routing/Path.lua `sketch`: no grid decoded or searched, the ends and
lift landings joined to their cluster's entrances at straight yards), a few
milliseconds a walk, whose line is the start, each border crossing and lift
landing on the way, and the goal. Sketches go first; then, once the arrow's
own search is in, the walks inside one cluster, which have no entrance route,
are searched whole (their path
is then kept as the walk's own, priced like a searched one). The arrow's own
search sends a sketch beside it, drawn until its path is in. A sketch
prices nothing (`Walk.LegPath` reads only searched paths) and is replaced by
the walk's path when that lands; on the shipped maps its stretches stay
within about 150 yd of that path.

**Every later walk's path.** Once the plan has settled (no measure running)
and the arrow's own search for the walk it is on has answered (checked on
every `ROUTE_CHANGED` and `ROUTE_ADVANCED`: the current walk's goal must be
the one searched, with a path or a failure; a flight, a ride or a hand-made
walk has none to wait for), each later walk leg that is not hand-made (a
crossing is searched, for its line only: never priced by it), not
a piece of a split walk and not the walk on from a guide `goto` (the arrow
goes straight from the mouth) is searched once with `Path.Find`, one at a
time, the last walk to the target's height (once more without it, as Z2),
kept by its ends and water mode (the last 32; a failure is kept too and
stays straight). When it lands the route lines draw that leg along it and
`Travel.PricePaths` gives it the path's yards (`Find`'s `job.yards`), run-speed seconds and hostile towns (`leg.hubs`)
(`engine = "path"`), so the journey panel's times follow the ground; the
boats, zeppelins and trams after it are timed again by their timetables from
the new arrival (the current leg counts whole). A fresh plan through the
same walk takes the kept path at once. A search whose leg leaves the route
is cancelled; none starts in combat, with `nav.navRouting` off, or while
handed off (`Walk:Refresh` cancels one in flight).

**Chokepoint steps.** When the path arrives, the walk the arrow is on is
split into legs where the path passes a chokepoint. It splits at the
lifts `Transit.Lifts()` knows when Polestar_Nav has no chokepoints, plus the crossings, approach chains and guide
`goto`s the planner already makes legs of, and Polestar_Nav's
`PolestarNavChokepoints[map]` table (`Nav/Chokepoints.lua`, generated by `nav
pack`: lifts, gates, bridges, tunnels, passes, cave and building mouths, each
with a radius), read instead of the Transit lifts. A chokepoint counts within its radius of the path, snapped to the
nearest point on the path (the step ends there, so no leg runs out and back:
K5); ones within 20 yd of the player, the walk's end or the step before are
dropped (K7; one dropped as near or behind, or a piece already walked, stays out
of the goal's walk until it lies 100 yd ahead again: 0.4.0, a search a few steps
on made it a step again and the route went to it and back as it was reached at
once), and ones within 30 yd of a crossing, chain node or a guide
`goto` end leave the hand-made caption alone (K8), but a lift the path rides
(its height changes 20 yd or more there) is always a step, whatever its
floor guard or the ends near it. Captions: a passage names
the area on the side the path reaches 25 yd past it ("Cross the bridge to
Lakeshire", "Through the gate into Orgrimmar"); a cave or building its
name ("Walk to the Frostmane Hold cave mouth"; "Ride to ..." for a character
with the riding skill, `ns.CanRide`, but not a ghost or on an escort);
without a name, the kind and
the zone ("Through the gate in Durotar"); never empty or "Unknown" (K1). A
lift is a walk to the landing the path reaches first ("Walk to The Great
Lift, Bottom": the side comes from the path's direction, K4) and a `lift`
leg to its paired landing ("Ride the elevator up" boarded at the bottom,
"Ride the elevator down" at the top), timed and captioned by
`Transit.NextDeparture`/`Caption("lift", ...)` (30 s without); within 30 yd
of the landing the walk's label already reads as the ride; other steps
carry no wait (K3). With the client's height, the ride is shown only on the
boarding deck and is over once that height is seen off the receiving deck
30 yd from it; with none (Forever's `UnitPosition` gives 0, read as none:
every 0.4.2 report says "height zero"), the deck can't be observed, so the
ride is shown within 30 yd of the boarding landing on the map and is over 30
yd from it, as in 0.4.1.1 (Main, 2026-11-21). The names in the captions are
the client's, in its
language: each chokepoint carries the AreaTable ids of its name, zone and
sides (`area`, `zoneArea`, read with `Names.Area`) and a lift its
GameObject (`liftObject`, the names pack's object name, else the Transit
lift's area name); the English names are kept for enUS and as the fallback.
The pieces' seconds are whole seconds of the path at run
speed that add up exactly to the walk (K6), and every piece keeps `parent`
(the whole walk), `seg` (the path segment its end lies on) and `tail` (path
yards after it): the arrow keeps following the one path to the whole walk's
end and moves to the next piece within its radius or once past its segment;
standing within 5 yd of the whole walk's end on its floor (arrived another
way: a login or a teleport there), every piece is passed, so the goto there
completes (Brill's inn cellar).
The split runs once per path (`Travel.SplitWalk`, `ROUTE_CHANGED`) and again
after a fresh plan of the same walk from the path already in, so the steps
stay the same as the player walks (K2). A walk with no stops on its path
stays one leg and takes the path's measure: `yards` the path from the
player to its end, `seconds` that at the walk speed (the planner's pace), its
straight estimate kept in `straightYards`/`straightSeconds`; `ROUTE_CHANGED`
fires as for a split, so the journey's legs, `Progress`, `Remaining` and the
panel header agree. When that path's search fails or the path is cleared
(`Walk.Clear`: no target, `nav.navRouting` off, a hand-made leg),
`Travel.RestoreWalk(c, x, y)` puts the straight estimate back. Split pieces
keep their path times. A search that fails as `unreachable` (the player and
the walk's end lie on parts of the maps no walk joins) also goes to
`Travel.WalkUnreachable(c, x, y)`: when a portal is taken at that end, the
portal is noted for the target and the way planned again, and the plan leaves
it out while the engine's measure has a walk from the player to the target
(the top of Teldrassil and the Rut'theran portal, #568). A boat, zeppelin or
tram keeps its walk: a deck need not join its pier on the maps.

**Zone crossings.** Without crossing data a continent walks as it always
did: straight lines between any two points on it (x1.25 detour) plus learned
paths. With full crossing data for a continent (`complete = true`), a straight
walk stays inside one zone; between zones it goes only through

- a crossing: two waypoints, one in each zone, at a tunnel, pass, bridge, gate
  or lift, each with an arrival radius and optionally the height of its floor
  (`z`: a walk to that end ends there, the Undercity's entrance hall rather
  than the city under it), joined by an explicit walk link, with a
  caption per direction (`ab`, `ba`; else "Walk to <zone>", "Ride to <zone>" for a rider outside a walk-only plan (a ghost, an escort), "Go to <zone>" before 0.3.7), optionally one way;
- an open-ground pair: two zones whose shared border is walkable anywhere
  (optionally one way);
- an approach chain: ordered nodes with radius and caption (a cave, a climb, a
  dungeon approach). Only the mouth (and with `open = "both"` the last node)
  links to its zone; the other nodes link only to their chain neighbours. A
  start or target within max(2 x radius, 30) yd of such a node is inside the
  chain and attaches only to the nearest node and its neighbours (and to the
  same node of each chain sharing it: branches that share their way in, so a
  walk to a sibling branch goes on down, never out and in again, #3449), so routes
  enter at the mouth and leave the way they came ("Follow the path out", or the
  node's `back` caption). A node may carry its floor's height (`z`): a start
  (with the player's floor, `Walk.Floor`, known and within 20 yd of it) or a
  target (or one with no height at all) is then inside only on that floor; a
  node marked `alone` (nothing walkable above or below it within its reach:
  the Undercity's courtyard inside the Ruins' mouth) also holds a start whose
  height is unknown, as with real paths off, where no floor is known (#2224). A
  hop between neighbouring nodes whose floors lie 20 yd or more apart within
  15 yd on the map is a lift: a `lift` leg ("Ride the elevator up/down",
  Transit's lift id and timetable), the walk to it "Walk to the lift" (a
  rider too: lift captions never say ride). The
  Undercity's way in and out is one such chain, `undercity-south-lift` (from
  Fitz's own walk): Tirisfal's front door, the corridor and the entrance hall
  to the south lift's top and bottom landings, both ends mouths; the other
  lifts serve walks inside the city. A boat, zeppelin, tram or portal end
  inside a chain is reached the same way, through its nearest node: the
  Deeprun Tram's Stormwind end lies down its building, under the Keep's Royal
  Gallery, and `deeprun-tram-stormwind` (from players' recorded walks in)
  takes the walk to the building's door first, not across from the street to
  the point under the Keep (#1242). A den the walking maps join to the world
  nowhere is led out the same way: the Stormrage Barrow Dens
  (`stormrage-barrow-dens`, `-west`, #1919) and the Ban'ethil Barrow Den
  (`banethil-barrow-den`, `-east`, `-lower`, #1341), one chain per branch
  sharing the way in, each node with its floor's height, so a player at a
  relic or at Oben Rageclaw is routed back to the mouth, never through the
  rock, and one on the hill above is not held by them. The tunnels under the
  Zoram Strand that lead to the Blackfathom Deeps portal
  (`blackfathom-sunken-ruins`: the walking maps join the sunken ruins' pit to
  the strand by its stairs but not the pit to the tunnels, which players
  reach by a swim under a wall) take the walk to the top of the stairs first,
  for the Sapphires of Aku'Mai. A start inside a
  chain on the arrow's live walk to the target (`Walk.LiveLeft`) walks on by
  it alone; otherwise it is also measured by the walking engine (keeping the
  player's last measure until the next) and that walk to the target (where
  the walking maps do join the inside, as Ban'ethil's do now) is offered
  beside the chain's way: a chest off every chain is walked to through the
  den, not out by the chain and back in by the walk (#3449). With no height
  from the client (Forever's `UnitPosition` gives 0, read as none) a chain
  node is reached within 5 yd on the map, whatever floor is followed, and
  its floor becomes the followed one (`Walk.AtNode`): the chains lie where
  the walking maps fail, and at Ban'ethil's mouth the followed floor fell to
  the hall 26 yd under it, so the mouth never counted and the arrow circled
  it (#3449);
- an area: a box of a zone's map no walk joins to the rest of the zone. It is
  a zone of its own, reached by no crossing, only by portals, ships and
  flights. Rut'theran Village, `rutheran-village`, lies on Teldrassil's map at
  the foot of the tree: the walking grid joins neither part to the other, and
  the fall from the rim kills, so a walk from the top down to its flight master
  or dock goes through Darnassus and the portal (#1761), and one up takes the
  portal back (#989). An area with a height range (`z`: min, max; TravelData's
  `zmin`, `zmax`) holds only the points with a height in it: a place only the
  portals that land in it reach, under or over other ground on the same map,
  which the walking maps have no floor in (`Travel.places`). The mage
  trainers' chamber under the Wizard's Sanctum, `wizards-sanctum-chamber`
  (heights 10 to 50), is one: no walking map (nor Polestar's walking grid) has
  its floor, so a goal there landed on the terrain buried under the Mage
  Quarter, which the maps join to the inn's buried ground (225 yd) and to
  Elwynn only by a way round of 26 km: the plan hearthed ("saves 62 min"), or
  walked over it (#1970). In the place a target, a portal end or the player
  (below) is in no other zone, so the zone rules leave only its portals: the
  walk up the tower (the chain `wizards-sanctum-tower`, from the stairs' top,
  where the walking maps end, to the portal in the top room), the portal down
  and a walk to the goal. The place's walks are drawn straight and never
  measured. Forever's client gives no height and the place has no floor to
  follow, so the player is in it only after the portal's own step was seen:
  `Travel.Placed` takes a jump of 3 yd or more between two of the arrow's
  samples, faster than 40 yd/s, onto a portal's landing (within 2 yd) as the
  way in (or, for a portal out of the place, out); walking out of its box
  ends it. The ride into or out of such a place ends only so, never by the
  yards to its landing (the Sanctum's lies 6 yd from its entrance on the map),
  so the arrow stays on the portal ("Take the portal") until the player is
  through; the player's floor is not read there (`Nav.Sample`'s floor hint,
  `offFloor`). A reload inside leaves the player outside until the next portal.

One exception, the near walk: the live route walks the start straight to a
target within 400 yd over a closed zone border (#1543) once the walking engine
has found that walk short. The engine measures no walk that near (`Walk.lua`
`MEASURE_NEAR`), so the border's crossing is only a guess: on the Barrens' side
of the Great Lift, Lakota Windsong on Darkcloud Pinnacle is a walk along the
plateau, and the crossing sent players down the lift and its foot's walk up it
again. The route is planned without the near walk first; when the planner says
it would offer one (`nearProbe`), the engine is asked for that walk once per
target, apart from the arrow's own search (`Walk.Probe`, `Travel.NearWalk`). A
path of at most 1.5 x the straight yards + 100 plans it, and it then holds within
700 yd; a longer one or none changes nothing, so the route stays exactly the one
planned without it (a detour round a ridge led players out past 400 yd, where
the zone rule sent them back to the crossing, round and round; with no path the
arrow pointed straight over the cliffs). Asked only while the engine searches
the continent (`Walk.Searches`), never for the walk after a guide `goto`;
estimates and plans without the engine keep the crossing. Never into or out of
an area (no walk joins it to its zone), not when the engine found no walk from
the player (`noDirect`), not from or to a chain's inside, and not when a chain
joins the two zones (its hand-made way stays the way: the Undercity's south
lift).

A point's zone is its uiMap when the crossing data knows that zone (the area
whose box holds it, if the map has one); a zone
the data lists as `wild` (no crossing data, e.g. the zones only Forever has)
walks as before. The player on a continent's map (the client puts them on no
zone's in some caves and instance entrances: the cave before Blackfathom
Deeps, #1359) is placed by the zone under that spot of the continent map
(`Journey.ZonePoint`, as the world map places it). Any other map (a
continent map, an instance) takes the walking maps' zone at the point
(`Nav.danger.ZoneAt`: the zone field of Polestar_Nav's maps, the client's
area chunk by chunk) when the data knows it, else the smallest known zone
frame holding the point (Forever's frame where Forever redrew the map,
Stormwind City with its harbour, else Era's). The frames are rectangles that
overlap widely, so they are the last resort: the Blackfathom Deeps entrance
lies in Ashenvale's and in Felwood's, and Felwood's is the smaller. Walk
legs end at every crossing
or chain waypoint and carry its caption and radius; the arrow shows the
current leg's caption and points at its waypoint ("Enter Orgrimmar" at the
gate, then the target's own label).

**Re-planning.** On target, zone and subzone changes, landing, the
Hearthstone coming off cooldown, binding, the flight map opening, a flight
path learned (`UI_INFO_MESSAGE` `ERR_NEWTAXIPATH`: the flight master within
60 yd is marked known), and, with crossing data, on arriving at a crossing or
chain waypoint and on moving more than 50 yd from where a plan at least 30 s
old was made (checked at most once a second). A subzone or indoor change on
the map the plan was made on, within 50 yd of where it was made, plans nothing
(`Travel.SameSpot`: a doorway or a building's stairs send both events with each
step in or out, #5019). A plan made again for a zone or
subzone change or for walking on keeps the live route while its current leg is
a walk the player follows (not a crossing's own walk; within 25 yd of the
arrow's path to it and 50 yd or more from its end) unless the fresh plan goes
another way that saves 20 s or more (`keepLive`). A way the live route left like that is remembered with what
its walk had left along its path, and within 100 yd a fresh plan going that way
again costs at least that, not its straight-line estimate (0.4.0, the border
sweep: planned from each side of a zone border the player's walk crosses, two
ways that differed only in the zone the plan started in, each priced by its
straight line against the other's path, turned the arrow back at every step
across it, up to 118 times in 4 minutes). `ROUTE_CHANGED` (legs) fires on every
plan, `ROUTE_ADVANCED` (legs, ci) when the current leg moves on. While a
hearth or teleport leg still ahead waits on its cooldown (`Travel.LegWait`: the
wait the planner counted in, `p.hearthWait` or a teleport's `ready`),
`ROUTE_WAIT` (true) fires once a second and once more (false) as it comes
ready (`Travel.WatchWait`): the Journey, the live step's travel line (the guide
window re-reads it each second; `STEP_UPDATED` only at the end) and the
arrow count it down (`Travel.LegLabel`: "Wait 4:12 for your Hearthstone, then
hearth to Razor Hill"; `Travel.WaitText`: "Hearthstone ready in 4:12"). A
hearth or teleport leg shows the Hearthstone's or the spell's own icon in the
Journey and the arrow (`Travel.LegIcon`), and the Hearthstone button's slot
offers its cast (QoL/Buttons.lua `Buttons.RouteCast`; a guide's `hearth`
goal first). The arrow's icon casts it too: the travel button
(`Nav/Prompts.lua`, #4975) is a see-through secure button over the dial's
icon while the arrow is in its "instruction" mode, castable by the same rule as
the slot (`Transit.Teleports`: known, with the reagent or a talent that does
away with it), and stays when the slot offers the same cast. While the dial
doesn't show the leg's icon (another addon's arrow guiding, an instance, the
arrow not shown) it is a tile of its own just under the arrow's spot, so the
button and its "Use the travel button" binding work on every cast leg.

**Data.** `node tools/polestar.js travel build` writes TravelData.lua
(committed: flight masters and flight times, boats, zeppelins, the tram and
inns from the client tables, learned paths, the shipped zone crossings, and
crossings learned from zone changes in recordings,
`tools/lib/travel/crossings.js` `recordedCrossings`, registered with
`complete = false`: they refine a continent that has full crossing data and
change nothing elsewhere). Names the player reads come from the client in
its language: a flight master by its TaxiNodes id (`Travel.TaxiName`, the
names pack's `taxi`), a dock, portal end, teleport landing or inn by the
AreaTable area each carries (`Travel.PlaceName`, `Names.Area`), a boat's
route from its two ends' areas, the tram and the lifts by their area
(`L["%s, east lift"]` and its kin), a class teleport by its spell; the
English names stay for enUS, logs and matching. The shipped crossings are the full crossing data
of both continents (`complete = true`): `data/crossings.json`,
committed, written by `node tools/polestar.js travel import --carbonite
<ZoneConnections.lua> --source <text>` from Carbonite's Classic Era zone
connections (GPL-3.0; `tools/lib/travel/carbonite.js`): its walks between
two zones of one continent, both ways unless Carbonite marks one way, every
end with a 30 yd arrival radius (Carbonite gives none); its boats, zeppelins,
tram and portals are TravelData's own transports and are left out. Its
`open` pairs are not Carbonite's: borders the navigation grid finds walkable
along their length (`nav aids` open pairs; Elwynn Forest and Duskwood,
Duskwood and Westfall, whose river the walking engine swims), so a walk
across them is not sent round to a road crossing (#371, #421); a re-import
keeps them and its `source` says so. `travel
build --shipped none` builds without them (the test fixtures). An optional
local crossings file, `data/local/crossings.json` (gitignored), adds to them:
the build validates it and writes it into the local data addon
`addon/Polestar_Travel` (gitignored; `## Dependencies: Polestar`, registers
with `RegisterCrossings` at load, which merges; installed when built, never
packaged). Without the file nothing is written and TravelData.lua never holds
it.

**Flight points.** The flight network is the Classic Era client's (its
TaxiNodes, TaxiPath and TaxiPathNode, left as they are) plus the flight
points the Forever client adds: its TaxiNodes rows the Era table lacks, kept
by the same rule (a faction's flight map and a character bit; no row the
client retired, named `zzOLD…`), with their flights from its TaxiPath and
TaxiPathNode (Rog'mar and Farholde Keep on the Riverglades, the Summit of
Eternity and the Tainted Foothills on Mount Hyjal). A flight point on a map
Forever added has no Era frame: its x, y are on the live frame and its
TaxiNodes row ends in `"l"` (after the class, or `nil`), which
`RegisterTravelData` turns into a node with no `f`, as live goals have. A
Forever build whose TaxiNodes and TaxiPath are not cached leaves them out,
with a warning (`forge data sources --only builders` fetches them).

**Board points.** A boat's stop (its TaxiPathNode stop) is where the ship
lies, 12-14 yd off its pier in open water at most docks. `travel build`
reads the navigation grid (`--grid <dir>`, default `data/local/nav4`;
`--grid none` or no grid: no board points, one warning) and gives every end
whose point is not on dry walkable ground (a grid column with a surface
that is not swum, not blocked and above the water there) a board point
`{ wx, wy, z }` (`tools/lib/travel/transports.js` `boardPoint`): the
nearest such surface within 30 yd, in a region of at least `SNAP_REGION`
surfaces and open both ways (path.js's snap rules: not a piling or a pocket
under a floor), at equal distance the larger region (the one the town is
in), then the lower surface; an end with none warns. travel.json carries it
as the end's `board`, TravelData.lua as the end's tenth field (after its
AreaTable area). Zeppelin and tram ends stand on their platforms and get
none.

**End heights.** An end on dry ground gets a height instead
(`transports.js` `endHeight`; with no grid, none): the surface of its
column nearest the height of what stands there, within 10 yd, by the same
region and open rules. That height is the Deeprun Tram's AreaTrigger in
Stormwind and Ironforge, a portal's AreaTrigger and its classic-db
destination, or the spawn of the dock NPC an end is placed at (the zeppelin
masters on their towers, the airships' dock NPCs on their platforms:
`data/forever/spawnz.json`, within 15 yd of the end); never a ship's stop
(the ship's origin: a zeppelin's lies about 17 yd above its tower). A boat's
wharfmaster stands on the quay, away from where the boat lies (the
Riverglades boat's two 68 and 83 yd, #4344), so a boat's end stays at its
stop and the wharfmaster only checks it. Without a height the walk ended on
the cheapest surface of the cell: the roof above the tram's entrance, 417
yd round by the Keep where
the entrance is 131 yd away (#338), or the foot of Orgrimmar's zeppelin
tower. travel.json carries it as the end's `z`, TravelData.lua as the
end's tenth field (a number, where a board point is a table); an end with
a source height and no surface near it warns (the Undercity tower's top
under Hin Denburg is not open both ways on the grid).

The crossings file (schema 1, Era map percent):

```json
{ "schema": 1, "frame": "e",
  "crossings": [ { "id": "durotar--orgrimmar",
                   "a": { "map": 1411, "x": 45.5, "y": 12.1, "radius": 15 },
                   "b": { "map": 1454, "x": 52.5, "y": 84.8, "radius": 15 },
                   "ab": "Enter Orgrimmar", "ba": "Leave Orgrimmar", "oneWay": false } ],
  "open": [ { "a": 1429, "b": 1431, "oneWay": false } ],
  "chains": [ { "id": "a-cave", "name": "A Cave", "open": "mouth",
                "nodes": [ { "map": 1413, "x": 45.9, "y": 36.2, "radius": 20, "caption": "Enter the cave" },
                           { "map": 1413, "x": 46.2, "y": 34.9, "radius": 15, "caption": "Follow the path", "back": "Climb out" } ] } ],
  "areas": [ { "id": "rutheran-village", "name": "Rut'theran Village", "map": 1438,
               "box": { "x1": 45, "y1": 81.5, "x2": 68, "y2": 100 } },
             { "id": "wizards-sanctum-chamber", "name": "Wizard's Sanctum", "map": 1453,
               "box": { "x1": 35.78, "y1": 77.67, "x2": 40.24, "y2": 83.8 }, "z": { "min": 10, "max": 50 } } ] }
```

Validation (every error names its entry, e.g. `crossings[3] (id).a: radius
500 outside 3-100 yd`): no unknown keys; ids lower-case, unique across
crossings, chains and areas; maps with an Era frame; x, y in 0-100 unless the point
says `"offMap": true` (then -50-150); radius 3-100 yd; a crossing's ends on one
continent, in different zones, at most 1000 yd apart; open pairs distinct,
on one continent, not repeated; chains of 2+ nodes on one continent with hops
of at most 600 yd; an area's box x1 < x2 and y1 < y2 in 0-100, its height range (when given) min < max; captions plain text of at most 160 characters (no `|`
escape codes). `travel route` runs the addon planner and includes
Polestar_Travel when it is built (`--crossings-lua none` leaves it out).

**Chains from recordings.** `travel chain --to <map,x,y> [--name <place>]`
drafts an approach chain from the recorded walks that pass within 30 yd of a
target, for a person to check in game before it goes into the crossings
file (`--session <id>`, repeatable, keeps only those sessions' walks). Each
pass by the target is an approach on the way in and, with `--reverse`, on the
way out reversed (a way out is not always a way in), followed back `--within`
yd (300); a shorter one does not count. It leaves the straight line where it has walked 20 yd more than a straight walk
to the target would have, and its path from there to the target, simplified
into nodes (Douglas-Peucker, `--tolerance` 8 yd), is its chain. Walks from
different sides meet at the real mouth, so the shortest chain is printed,
with every approach's departure point beside it. An approach that keeps to
the straight line is reported with a warning but does not stop the draft:
recordings have no height, so a walk that followed the arrow onto the hill
above a cave looks straight too; only when every approach is straight is
there no chain. Radii are at most 15 yd at
the mouth and 10 inside, and under half the shortest hop; captions are
left unset, so the addon's translated "Follow the path" applies (the mouth's
is "Go to <place>" with `--name`). A single
walk from the side away from the mouth starts the chain where it turned off
the straight line, around the mountain: a walk from the open side, or the
reviewer, moves the mouth. The walks are `tools/lib/travel/paths.js`
`recordedWalks`, the ones learned paths are built from; the chain is
`crossings.js` `recordedChain`.

**Aids from the navigation grid.** `node tools/polestar.js nav aids`
(`tools/lib/nav/aids.js`; the grid is described under "Navigation grid")
generates a file in this schema from the grid (`nav build`) with
no per-place rule: a surface's zone is its chunk's area id walked up
ParentAreaID to a zone map with an Era frame (Ironforge and Undercity, whose
chunks belong to the zones around them, stay `wild`); a zone's open ground
is its largest component over gentle links (up to 35°, jumps, swims, lift
rides) inside the zone; a zone pair is `open` when at least 60% of its land
border joins the two open grounds, no blocked stretch passes 400 yd and most
probes across route easily (no steep ground or climbs, at most x1.6 the
straight line's time); otherwise every walkable passage (border links and
falls between the open grounds, joined within 40 yd, cut at 200 yd) that an
easy route crosses is a crossing (ends 25-60 yd inside each zone along that
route, radius half the passage's width, one way when only falls cross it;
captions for tunnels, model bridges over liquid or air, and lifts). Every
place the guides, quest givers and enders, flight masters, inns, trainers and
dungeon entrances use is tested for a pocket: when most straight lines from
up to 12 open-ground points around it are not walkable and 75% of the routes
from them share their last 40 yd or more, through a cave (indoor under
terrain), a building, a lift, a climb or a narrow way, that stretch becomes
an approach chain (targets on one chain's way join it). It writes
`aids.json` in the grid's folder (`data/local/nav/aids.json` by default,
`--out` another file; `source` and `build`, the grid's client build,
on top) and with `--report` `aids-report.{json,md}`: every consecutive pair
of located goals in the guides planned by `tools/lib/nav/arrow.js` (many
PlanRoute calls in one Lua process) without and with the aids, and how many
walk legs cross ground the grid cannot walk (`nav.los`), plus a comparison
with the local crossings file (never changed). `--lua <file>` writes the
aids as a Crossings.lua; `node tools/polestar.js travel build --offline
--crossings data/local/nav/aids.json --travel-addon <test folder> --json
<test folder>/travel.json --lua <test folder>/TravelData.lua` builds a test
copy of the data addon from them without touching `addon/Polestar_Travel` or
the committed travel files. Shipping them is the owner's call.
**Timetables, portals and teleports (`Nav/Transit.lua`).** Ported from
Shortest Path Forever by Cillian Berragan (GPL-3.0-or-later, used with
permission: his `Transport/Model.lua`, `Timetable.lua`, `Observer.lua`,
`Sync.lua`, `Teleports.lua` and `tools/gen_routes.py`, `gen_transit.py`).

```lua
Polestar.Transit.Now() -> server seconds with a fraction
Polestar.Transit.NextDeparture(kind, id, now, side) -> wait, ride, timed | nil
    -- id: TravelData transport id (or the entry), or a lift id; side "a"|"b", "top"|"bottom", nil = soonest;
    -- now: when you reach the dock. wait until it leaves with you aboard (its `board` seconds early
    -- enough), ride until you are off; untimed: the expected values, timed = false
Polestar.Transit.NextArrival(kind, id, now, side) -> arriveIn (0 = there), departIn | nil while untimed
Polestar.Transit.Caption(kind, id, now, side) -> "Next boat in 1:20" | "Boat docked, leaves in 0:40"
    | untimed "Boat: average wait 2:55"
Polestar.Transit.Riding(now) -> { kind, route, dock, arriveIn } | nil   -- the ride the observer identified
Polestar.Transit.Lifts() -> { { id, name, c, wx, wy, top, bottom }, ... };  LiftNear(c, wx, wy [, yards]) -> id, name
Polestar.Transit.Teleports(now) -> { { spell, name, cast, ready, to = point | nil, bind }, ... }
-- NAV_TRANSIT fires when a sighting changes a timing or the usable teleports change.
```

Every transport runs a fixed loop, but where in it the loop is depends on
the server's uptime, which no API tells. The data gives each loop (`routes`)
its period, stops (arrive and depart, ms into the loop) and track frames;
each `services` entry (a TravelData transport, the tram, a lift) the loops
serving its two ends, its boarding margin (boats and zeppelins 10 s, the
tram 5 s, lifts 2 s), the tram's loading screen and walk in and out
(`pre`, `post`: 15 s each) and its expected wait and ride while untimed.
A *sighting* dates a loop (`epoch`: server ms at phase 0, kept modulo the
period; phase = (now - epoch) % period). The observer samples the player's
`UnitPosition` (through Compat) once a second; moving at least the loop's
fit speed (12 yd/s for boats, 6-8 for lifts) within 40 yd of a moving leg
(10 yd for lifts) gives the phases there; the phase offset most samples of
one ride agree on (within 8 s, 2 s for lifts), spanning at least the fit
span (30 s, lifts 2-4 s; a bystander's offsets drift a second per second),
dates the loop, once the ride clearly fits one loop (1.25x the runner-up:
loops sharing a lane both fit). It fits every 10 samples and when 30 s pass
without one or the player leaves the world; a new sighting prints "Timed the
<route> from your ride" unless one of yours is under 10 minutes old.
Sightings are kept per realm in `PolestarDB.transit[realm][route] = { epoch,
seen, source }` (realm `"?"` while the client does not give it, "Unknown
realm") and dropped after 6 hours (a restart resets the loops).
Sharing is opt-in: with `nav.shareTransit` (off by default; Options, Arrow &
routes, "Share boat times") a new sighting of yours goes to the guild and
group as an addon message (`PolestarT1`: `S<route>:<seen s>:<phase ms at
seen>;...`; never to a raid in a battleground or arena). A guild query (`Q`,
sent 15 s after login) is answered after a random 2-12 s, at most every 30 s
per channel, with your own fresh sightings no other reply on that channel
has carried as new meanwhile. Incoming ones count only from guild, party
and raid (never whispers, instance chat or a battleground raid), from a
sender on this realm (a name with another realm is dropped), when valid (a
known loop, phase inside it, at most 5 s in the future, then dated now,
under 6 hours old) and newer than the one held. Your own ride always
replaces another player's sighting; another player's never replaces your
own under an hour old. Your own rides fire `NAV_TRANSIT(changed, true)` at
once; shared sightings are gathered and fire `NAV_TRANSIT(changed)` at most
every 20 s, `changed` naming the transports and lifts retimed, so the
planner replans only when its legs use one. A departure counts only if it leaves at least `board` seconds
after you reach the dock; a docked visit leaving sooner gives way to the
next. The ride is to the next arrival at the other end. A service whose
loops are untimed costs its expected wait: over a uniform phase (and
independent phases for its several loops, Thunder Bluff's two cars and the
tram's two trains), board + the integral of the chance every loop is still
to leave, about half a loop for a single departure; its ride is the
gap-weighted mean. The planner (`Nav/Travel.lua`) costs a ride with
`NextDeparture` at the time it reaches the dock and captions the current
unboarded ride with `Caption`. `Teleports` lists the class teleports
(`nav.teleports`, default on) the character knows (`Compat.IsSpellKnown`)
with their reagents in the bags (a Rune of Teleportation for a mage's city),
`ready` the seconds of cooldown left (`Compat.GetSpellCooldown`; the global
cooldown does not count); Astral Recall is a `bind` teleport to the bound
inn. Walk-in portals (TravelData `portals`: Darnassus <-> Rut'theran
Village, area triggers; Zephras Isle's shrine portal up to the Rohashi
Spires and the Portal to Valanaar back down, game objects whose teleport
targets are server-side, so their landings come from players' recordings,
#1674; 5 s each) are one-way links a -> b for the planner. A portal may be
for one faction (`faction`, 1 Alliance, 2 Horde) and one race (`race`, as
UnitRace names it): Dalaran's Skyborne Portal to Stormwind, which sets a
player down in the Wizard's Sanctum's chamber (#4382; 6.5 s, the click and
the loading screen), is for High Order Skyborne only, the one race recorded
using it. The chamber's Skyborne Portal to Dalaran is left out: no one is
recorded using it, and a player sent there found none (#4933).

`travel build` makes this data (`tools/lib/travel/timetable.js`, after
Shortest Path Forever's generators). Boats and zeppelins: the CMaNGOS
mangos-classic transport model (`TransportMgr::GenerateWaypoints`:
Catmull-Rom spline lengths sampled three times a segment, 30 yd/s with
1 yd/s² acceleration and braking, each stop's TaxiPathNode `Delay` docked)
over the loop's client TaxiPathNode points, stretched onto the period CMaNGOS
classic-db sniffed from the original servers (TaxiPaths 241, 285, 292, 293,
295, 301, 302, 303; the Forever-added loops by the mean of those
corrections, about 0.05%). A sniffed loop the model misses by more than
0.5%, or one too short to model, keeps the distance estimate with a
warning; otherwise its expected wait and ride replace the transport's
`ab`/`ba`/`waitA`/`waitB`. Lifts and the tram: the Forever client's
`TransportAnimation` (offset from the spawn by time index, Y reversed as
CMaNGOS `ElevatorTransport::Update` reads it), placed at the classic-db
`gameobject` spawn of each car (seven lifts, by entry and spawn guid; cars
sharing a period share one loop) and of the trams' two lead trains, whose
stations split at y = 1200 in the tram instance. Portals: the Era client's
`AreaTrigger` 527 and 542 to their classic-db `areatrigger_teleport`
destinations. Teleports: `SpellEffect` teleport effects (5 or 252) to a
`spell_target_position` (implicit target 17) or the bind point (9), learned
by a class (`SkillLineAbility.ClassMask`), named by `SpellName`, cast time
from `SpellMisc` + `SpellCastTimes`, reagents from `SpellReagents`; the
Hearthstone stays the planner's own leg, and a destination on no mapped
zone (Teleport: Dalaran) is skipped. The classic-db dump (pinned commit
22b5146, ~13 MB) is fetched once to `data/sources/cmangos/<rev>/`, and only
the rows used are kept beside it in `transit.json`; the client tables are
cached with the others. Without those sources the boats and zeppelins are
still timetabled and the rest is skipped with a warning.

### In-game walking routes (Polestar_Nav)

The arrow's walks follow real paths thanks to Shortest Path Forever by
Cillian Berragan (https://github.com/cjber/shortest-path-forever,
GPL-3.0-or-later, used with his permission). Polestar's walking router
started from Shortest Path Forever v1.16.0 by Cillian Berragan, with thanks;
Polestar maintains it since 2026-10-16. `addon/Polestar_Nav` holds that
router, running on Polestar's own walking maps of Eastern Kingdoms,
Kalimdor and Zephras Isle (packed from our navigation grid in maps format 2,
grown from his map format, `forge nav pack`; format 3 adds each floor's WMO group
area, the WMOAreaTable row whose name is the client's subzone there, from the
grid's `<tile>.area.gz` sidecars and `areas.json`: `Path.SurfacesAt`'s areas,
`Path.AreaName`, for telling a city's levels apart); Polestar's travel planner (above) keeps choosing
flights, rides and the Hearthstone, and the walking is the router's: the
arrow's walk, every later walk's path, and the measure of the walks into the
target the planner prices (`Path.Find` and one reversed `Path.FindMany` per
target, "Walks priced by the engine" above). On a map of format 2 (a ground
class byte per node: road, gentle or steep slope, indoor, indoor city, and the
Alliance and Horde hub bits) a grid step costs its length times
`Costs.Mult(class, profile, style)` (`Routing/Costs.lua`), times the swim
factor in water. The route style (`Costs.Style`: `"fastest"`, `"balanced"`
or `"roads"`; nil or any other value is Balanced) picks the multipliers by
base class, and a hub hostile to the profile multiplies its ground x20 in
every style:

| style | normal | road | gentle | steep | indoor | indoor city | smallest |
|---|---|---|---|---|---|---|---|
| Fastest | 1.0 | 1.0 | 1.0 | 1.2 | 2.0 | 1.0 | 1.0 |
| Balanced (default) | 1.0 | 0.8 | 1.3 | 2.5 | 2.0 | 1.0 | 0.8 |
| Roads | 1.0 | 0.5 | 1.6 | 4.0 | 2.0 | 1.0 | 0.5 |

Fastest walks the shortest way (steep ground at 1.2 breaks near ties);
Balanced takes a road up to 1.25 times the straight way; Roads up to 2
times, and climbs less. Each graph edge carries one cost per profile
(`costAlliance`, `costHorde`, `costNone`), baked by the packer at Balanced's
numbers (`Costs.MULT`, `Costs.HUB`, mirrored in `tools/lib/nav/costs.js`),
and its yards (the record layout is at `PathGrid.lua`'s `adjacent`): the
walking maps are the same for every style. The style prices every grid step
(the searches inside a cluster, the connections of the ends to the graph,
the refinement of each crossed cluster) and the straightening; the graph
edges keep Balanced's costs in every style, so which tiles a very long walk
crosses follows Balanced, and the style shapes the walk inside them. The A*
heuristics scale by the smallest multiplier they may meet: a search on the
grid alone by the style's, one that crosses graph edges (and
`Path.LowerBound(map, from, to, style)`) by the smaller of the style's and
`Costs.MIN` (0.8), so they stay admissible; Balanced searches exactly as
before styles. The drawn line straightens the found path
(`PathGrid.lua`'s `smooth`) only over ground no costlier for the profile in
the style than the path stretch it replaces, and into a hostile hub only
where that stretch already entered one, so it never cuts a road's bend or a
hostile hub's rim. A walk that starts or ends in a hostile town (`Path.HubAt`
at its start, its goal, or the player's place in a measure; `opts.homeHub`,
set by `Nav/Walk.lua`) is priced as for no profile (`costNone`, no hub
multiplier), so it leaves or enters by the town's streets and gate: priced
as hostile, the shortest way off the town's ground won (a Tauren at
Stormwind's Deeprun Tram walked 3,700 yd over the walls and round the
mountains instead of 750 to the gate). Its drawn line still names the towns
it enters for the profile (`job.hubs`); other towns on such a walk are not
kept out of. A map of format 1 (0.2.4's, no class field) is class 0
everywhere, has one edge cost for every profile and keeps the 1.0
heuristic, so it routes and straightens exactly as before classes, for any
profile and style.

**Zone danger.** Each map tile of the walking maps carries the zone of its
16 x 16 chunks (the metadata's `zone` field, `forge nav pack`: the grid's chunk
area up its AreaTable parents to a zone of `zones.json`, as its uiMapID; the
layout in `pack.js`'s HEADER). A search's `opts.danger`, a table
`{ [uiMapID] = multiplier }` its caller builds, multiplies a grid step into a
node by its chunk's zone's multiplier, on top of its class, profile and
style; a graph edge costs its baked cost times the larger of its two ends'
multipliers; straightening compares the same products, so the drawn line
never cuts back into a zone the path went round. No zone is closed: when the
only way crosses one, the walk takes it at that price. Multipliers are at
least 1, so the heuristics and `Path.LowerBound` stay admissible; entries of
1 or less are dropped. The searches' cache tags carry the table's signature
(`uiMap=mult` by uiMapID), so two tables never share a cached connection or
path, and `Path.ReuseMany` reuses a batch only for the same signature.
Without `danger` (nil, `{}`, or on a map without the field) every search is
byte-identical to before (tested against the router before it, from git).
`Path.ZoneAt(map, x, y)` reads a point's zone from the same field (nil
outside it), without decoding any cluster. The field is 29 KB of `Nav0.lua`
(675 tiles), 40 KB of `Nav1.lua` (928) and 3 KB of `Nav2991.lua` (72); the
packer needs no map frame for it, so Forever's own zones (Riverglades, Mount
Hyjal, Shen'dralas, Zephras Isle) are there too; loaded, about 0.1 MB.

```
Polestar_Nav.toc        LoadOnDemand, Dependencies: Polestar
  Nav\Nav.xml           the walking maps -> PolestarPathData[map], then the chokepoints
    Nav0*.lua, Nav1*.lua, Nav2991*.lua  ours: `forge nav pack` from the grid (128 cells a tile, 4.17 yd), listed in PACK.json
    Chokepoints.lua       ours: PolestarNavChokepoints[map] for the walk's named steps
  Routing\Costs.lua     ours: Polestar_NavCosts, the ground classes' multipliers and the faction profiles
  Routing\PathGrid.lua  ours from his: decoded clusters and ground classes, memory ceilings, frame slicing, string-pulling
  Routing\Path.lua      ours from his: HPA* between clusters, the grid inside them priced by class, FindMany's Dijkstra;
                        lifts: Chokepoints.lua's lift landings (bottom, pair = its top) as abstract vertices, the ride
                        175 (25 s at run speed) either way, joined to their cluster's entrances and to a start or goal
                        there by grid searches (a few numbers a landing kept, 64 at most)
  Routing\PathJobs.lua  ours from his: the coroutine queue sharing Path.budget (3 ms) a frame
  API.lua               Polestar_NavEngine = the Path table, plus Available(map); the memory ceilings
```

**Memory.** The packed maps (format 2, all three) are 33.9 MB of files; loaded,
the Lua heap holds about 34 MB (0.2.4's format 1 maps 28 MB; his own three maps were about 12 MB). On Leffe's
maps (maps format 5) Polestar_Nav holds 1.4 MB and a continent's part 17 / 21 MB (Eastern Kingdoms / Kalimdor);
only the player's continent's part loads (below). A search decodes the clusters (ADT tiles) it crosses into a
few byte strings each (`PathGrid.lua` decodeGrid: kind = walkable value and class, moves, heights, each cell's
floors, step masks and one list of the other moves and arcs, read with `string.byte`; nothing per node in a
table): 0.2-0.45 MB a cluster on Leffe's maps, where four tables a node field took 2-10 MB. The decoder's
scratch arrays are reused until `Idle`; an endpoint tree a connection gives up goes to a pool for the next one,
and at most 4 trees and 65,536 nodes between them stay (`Path.lua` connect); a decoded graph keeps only its
entrance lists and graph strings (`metadata` reads an entrance's cell, layer and component from the string).
`API.lua` sets `Path.cacheKB` 8 MB of grids and `Path.graphKB` 16 MB of graph while a search runs, and
`Path.graphRestKB` 1 MB at rest. Measured by `nav-memory.rs` (Lua 5.1, the walks and the 16-place batch there,
2026-10-25), Eastern Kingdoms / Kalimdor: 18.3 / 22.4 MB loaded, 39.8 / 29.2 MB at most while searching, 91.4 /
7.9 MB allocated in all, 19.8 / 22.5 MB at rest (the grid's maps, both continents: 35.3, 84.5, 163.6 and 40.7).
Since the walking floor (#234) the cluster `Path.SurfacesAt` reads (the player's) stays decoded at rest while
the arrow runs: one cluster; none without a target or 2 s after the arrow's last update. Its surfaces' areas
(maps format 3) are read from the cluster's area string from a checkpoint every 256 nodes (`PathGrid.lua`
`areaMarks`, built under the frame budget by the `Path.Prefetch` that decodes the cluster, dropped with it), not
from the string's start: a city cluster's floor nodes lie tens of thousands of nodes in, and the scan from the start
cost 2-15 ms a read in Orgrimmar and the Undercity (up to 40 ms), every quarter second while the player walked
indoors (#1682).

**A walk inside one cluster** (`Path.lua` run) skips the start's endpoint tree when it can. Each end's tree is a
Dijkstra over its whole cluster to the entrances; the goal's is kept (`connect`), but the arrow asks again from a
new start every few steps, and a moving start never reused its own: each ask flooded the cluster again, 15,000 to
60,000 expansions for a quest objective a few yards off (measured in game, 0.3.5). Any walk that leaves the cluster
comes back through an entrance e, so it costs at least the straight yards from a start surface's own cell to e at
the cheapest yard (the abstract search's lower bound) plus the goal tree's exact cost from e. With no lift in the
cluster, each start surface's A* to the goal runs first with the least of those as its limit (`search`'s `limit`:
it stops once past it); when every surface reaches the goal under it, that walk's cost is the cheapest there is and
the full search is skipped. A surface that cannot (a rock top the grid cannot leave, which its tree would move:
`settle`) sends the search the full way. The cost is always the full search's; a tie between the direct walk and
one through an entrance on it may draw the other line (`Path.direct = false` runs the full search always:
`nav-maps.rs`, eleven asks walking in from 60 yards, 236,359 expansions down to about 20,500 from cold caches).

A short walk across a cluster border (up to `BOUNDED_YARDS`, 400: most round the Crossroads, where four clusters
meet) keeps the goal's full tree but grows the start's only as far as it must: each surface's Dijkstra stops past a
cost R (`connectWithin`, `search`'s `limit` without a goal), the abstract search runs on the entrances it met, and a
walk it finds for at most R stands (any other leaves through an entrance beyond R, so costs more). R starts at 1.25
times the straight yards plus 25; a walk dearer than R gets one more try with R that cost, and none found or a second
miss takes the full tree, so a far or unreachable goal never pays a growing tree. A surface whose tree is complete
and met no entrance goes through `connect` (settle) as in `connectPoint`. The trees are the job's own (`trees.B`, in
the scratch `pump` swaps): searches take turns, and one job's tree is never rewritten under another's. Measured with
`Path.direct = false` as the reference: 80 random walks of 150-1,650 yd on both continents in every style cost the
same, at 1 % fewer expansions (2 of 80 over 5 % more, the worst 38,715 to 59,379); the arrow's re-asks round
objectives take a few hundred to a few thousand instead of 20,000-60,000 (`nav-maps.rs`: three asks across the
Crossroads border under 25,000 against 78,944; walks queued together taking turns; starts without a height).

**A map is used whole.** `API.lua` drops a map whose packed tables hold
fewer entries than its `counts` (a part file missing from the folder, or one
that failed to load), and every map when the client lacks
`C_EncodingUtil.DecodeBase64` or `DecompressString`: the engine then has no
data for it and the arrow points straight, where it would otherwise raise a
Lua error the first time a search reads a missing cluster's graph
(`rust/crates/forge-addontest/tests/addontest/nav-load.rs`). A grid block that fails to decode is the
engine's own case: that cluster counts as empty. The bytes of the shipped
blocks are not checked at load; `forge nav check` pins them by sha256.

**The handoff.** Polestar loads the addon with `Data.Pack("Polestar_Nav")`
at login or later, never at its own `ADDON_LOADED` (decoding nothing, it
still builds about 34 MB of packed strings) and never in combat; with
`nav.navRouting` off it is not loaded. `API.lua` sets the global
`Polestar_NavEngine` to the router's Path table; `Nav/Walk.lua` keeps it as
`Nav.Path`. The calls are Shortest Path Forever's, with the fifth argument
widened:

```lua
Path.Find(map, from, to, callback, opts) -> job      -- callback(points, cost, job) or (nil, reason, job); job.yards, job.hubs
Path.FindCost(map, from, to, callback, opts) -> job  -- callback(cost, reason, job), no drawing points; job.yards
Path.FindCoarse(map, from, to, callback, opts, whole) -> job  -- callback(points, cost, job): the entrance-graph sketch (points.coarse); inside one cluster the drawn path with whole, else (nil, "cluster", job)
Path.FindMany(map, from, targets, callback, opts, reverse, progress) -> job  -- costs[i] or false; job.yards[i]
Path.ReuseMany(job, point, profile, style, danger) -> bool  -- may a batch from job's source serve one from point for profile in style with danger
Path.ZoneAt(map, x, y) -> uiMapID | nil  -- a point's zone (the maps' zone field)
Path.HubAt(map, x, y, profile) -> id, name | nil  -- the town hostile to profile whose ground (a hubs disk) holds the point
Path.SurfacesAt(map, x, y, out) -> n | nil  -- the cell's walkable surfaces: out[i] height, out[-i] marks (1 water, 2 indoor); nil: its cluster not decoded (a Prefetch is queued)
Path.Prefetch(map, x, y) -> job | nil  -- decode that cluster under the frame budget for SurfacesAt (one job at a time)
Path.ReleaseSurfaces()  -- cancel a pending Prefetch; the cluster SurfacesAt reads may go at rest
Path.Sight(map, x1, y1, z1, x2, y2, z2, profile) -> bool | nil  -- a straight walk from one point to the other over decoded clusters (no closed step, floor change, water, indoor ground or town hostile to profile); nil: a cluster not decoded or off the data (decodes nothing, allocates nothing)
Path.Cancel(job) ; Path.Busy() -> bool ; Path.Available(map) -> bool
-- opts: a boolean is waterWalking (as every caller passed it before profiles), or
-- { waterWalking = boolean, profile = "Alliance" | "Horde" | nil (Costs.Profile(UnitFactionGroup)),
--   style = "fastest" | "balanced" | "roads" | nil (Costs.Style: anything else is Balanced),
--   danger = { [uiMapID] = multiplier >= 1 } | nil (Zone danger, above) }
```

`map` is the instance map ID (`UnitPosition`'s fourth value: 0 Eastern
Kingdoms, 1 Kalimdor, 2991 Zephras Isle); points are `{ x, y, z }` in
`UnitPosition`'s frame (x north, y west, z optional: it picks the floor).
Results are `{ map, x, y, z }` from start to goal, `points.wet` the yards over
water; cost is running yards with a swum yard counting the map's `swim`
(3) unless `waterWalking`, and on a map with classes each yard times its
class's multiplier for `profile` in `style` (graph edges at Balanced's). Beside the cost every result carries
yards: `Find`'s `job.yards` is the drawn line's flat length; `FindCost`'s
and `FindMany`'s are a second label along the cost-best path (grid step
lengths and the edges' yards), on a format 1 map the cost itself (its edges
carry no yards). `Find`'s `job.hubs` = `{ { id, name, areaId }, ... }` lists the hubs
of the map's `hubs` metadata (`{ id, side, name, areaId, disks = { { x, y, r }, ...
} }`) hostile to `profile` that the drawn line enters, each once, in path
order (`{}` without a profile or hubs). Reasons: `nodata`, `outside`, `offmesh`,
`unreachable`, `error`. Searches run as coroutines in `C_Timer.After(0)`
slices of `Path.budget` ms (3 ms at 60 fps and up; 0.3.1 grew it to 8 ms at
100 fps, halving the frame rate while a search ran; below 60 fps the same share
of each frame, at most `Path.slowScale` (2) times it and never past
`Path.sliceMax` (6 ms), so a 30 fps client searches as fast a second) and wait
out combat; for `Path.calmSeconds` (1) after a fight they take
`Path.calmBudget` (1 ms) a frame, as the kill that ends it updates the game,
the guide and the quest log at once. A new goal the arrow has no walk for
(`Path.Rush`) takes `Path.rushBudget` (6 ms) a frame, before the calm, for
`Path.rushSeconds` (2) from the first frame a search can run (after the fight
for a goal set in one) or until its walk is in. An urgent sketch (the arrow's
`FindCoarse`) is sliced before the urgent walk, so its shape is drawn a frame
after the ask. A decode yields at its slice points to its very end. Once the queue
is empty the router rests: `Rest` trims the decoded graph to
`Path.graphRestKB` and keeps `Path.restTrees` (2) endpoint trees (up to four
while a search runs): the newest start's goes to the spare pool (emptied first;
it also takes trees a run gives up), for the next search's first connection
to fill instead of growing a new tree (0.4.1 emptied the pool at every rest),
the newest of the others stay, and decoded clusters, the
decoder's scratch and the kept endpoint trees stay for the
next search (a walk from nearby reads the same clusters: 0.3.1 decoded them
again for every search); after `Path.restSeconds` (300: five minutes) with no search `Idle`
drops them, except the one `Path.SurfacesAt` reads (the player's floor, until
`Path.ReleaseSurfaces`). The search scratch (the abstract A*'s tables, keyed
by entrance ids, the heap and the grid trees: a finished search's or
batch's is the next one's) stays `Path.spareSeconds` (15): until 0.3.4 every
emptied queue dropped it, so a walk re-asked every few seconds grew those
tables again every time. `Path.cacheKB` and `Path.graphKB` cap them
meanwhile, all set in `API.lua`.
A grid search tree is three tables keyed by node: its costs, its yards (maps
with classes) and its parent and mark in one number (`stamp * 2^20 + parent +
1`; 0.4.1, #2531: they were two tables, and a tree's tables sit in the hash
part at 40 bytes a key, a city cluster's tree up to 5 MB).
The maps are base64 zlib blocks decoded per cluster with `C_EncodingUtil`.
`forge nav check` holds the maps to `PACK.json` (grid build, cells, date, sizes,
the sha256 of every file), and `Nav.xml` to it.

**Polestar's side: the faction, cost and yards, hostile towns**
(`Nav/Walk.lua`, `Nav/Travel.lua`). Every search goes with opts
`{ waterWalking, profile, style, danger }`, `profile` the player's faction from
`Compat.GetPlayerFaction()` (none when neutral or unread: the router then
prices no hub hostile and still routes), `style` the Route style option
(`nav.routeStyle`, above), `danger` the zones far above the player (Zone
danger, above), so roads are preferred (x0.8 in Balanced), the other
faction's towns avoided (x20) and dangerous zones x3 or x20. On format 2 maps a walk's cost is no
longer its yards, so the two are kept apart: the cost chooses, yards are
what is shown and timed.

- The planner's `p.walkCost(c, wx, wy, start)` (`Walk.Measured`) returns the
  measured walk's cost and its yards (`FindMany`'s `job.yards[i]`): the
  Dijkstra orders by the cost (at the walk speed), the leg's `seconds` and `yards`
  come from the yards. Those are the no-profile path's yards per graph edge,
  so a measured walk that goes round a hostile town inside one cluster reads
  a little short until its own path is searched (one yards value per edge,
  for every profile); the reversed batch reads outbound edge costs, off by
  at most one entered step at each end.
- The arrow's walk is measured along its path's points (the drawn line,
  whose length is `Find`'s `job.yards`); every later walk takes `Find`'s
  `job.yards` (`Walk.LegPath`, `Travel.PricePaths`). An engine `cost` is
  never shown as a distance.
- `Travel.WalkCostHook(fn(walk, cost) -> cost)` registers a planner rule
  (zone danger is built in, `p.walkDanger`, above; a hook sees its cost): every
  walk the planner weighs is handed to each hook with `walk = { from = { c,
  wx, wy }, to = { c, wx, wy }, seconds }` (one reused table) and its cost in
  the planner's seconds; a number >= 0 back replaces the cost, the time stays.
- Hostile towns: `Find`'s `job.hubs` goes on the walk's leg as `leg.hubs`
  (`Travel.SplitWalk` for the arrow's walk: the unsplit leg, or
  on every piece of a split one; `Travel.PricePaths` for later walks; a fresh search with the same towns, by id, changes nothing). The journey panel shows
  "Hostile town: <name>" (names joined by commas, each name once: two towns
  can share one) under the step in the warning colour, and the arrow says it
  once under its label for 8 s when the walk starts (`Travel.TakeWarning`:
  once per walk end and towns, until the target changes): under the step's
  instruction on a route, under the target's label when the walk is the whole
  route (no journey panel then). A walk whose target is inside a hostile town
  warns too: the router enters it because it must, and the player is told.
  `Travel.HubText` names each town in the client's language by its area:
  `Compat.GetAreaName(areaId)` (`C_Map.GetAreaInfo`; the hub record's
  AreaTable id), else the packed English name, as goto labels and
  `Compat.MapName` do; the "each name once" rule works on the shown name.
- Enemy ground walks and warns, as before 0.4.2 (0.4.2.1; Main, 2026-11-21,
  Fitz: "go back to our original danger pathing"). Nothing refuses a walk for
  the ground it crosses: the router prices the other faction's towns
  (`Costs.Mult`, hostile hubs) so a way round one is taken where there is one,
  walks into one where the goal is there or there is no other way, and the
  arrow says so ("Hostile town: <names>", above). `Nav.danger.Blocked`
  (`Nav/GroundSafety.lua`) answers nil for every segment: the router's strict
  searches (`Path.lua`'s `Safe`) still ask it of each one. The ownership cells
  (`Nav/DangerAreas.lua`) and guard disks (`Nav/DangerHubs.lua`), imported by
  `forge nav layers ground` (`ground_policy.rs`), keep the arrow's bearing from
  easing across a town's edge (`Nav.danger.NearEnemyGround`); a build newer
  than 70959 adds one line to the debug log at load. 0.4.2 vetoed every
  segment touching them: quest goals in Hillsbrad Fields and Shen'dar Village
  and a pin in Dalaran got a straight bearing with "No safe walking route",
  and 150 yd from Coriella Calmbreeze the plan went round by a portal
  1,600 yd away; that state and caption are gone.

**Our own maps, always.** The engine reads only `PolestarPathData`, never an
installed Shortest Path Forever's `ShortestPathForeverPathData`, even when it
holds the same bake: his engine evicts and resets the decoded entries of its
tables (`PathGrid.lua` trimming, eviction, `Idle`, `Reset`) while ours may be
in the middle of a search that already counts a cluster as decoded, which
would end in a Lua error (docs/NAV_QA.md H1). With both
addons installed and not handing off, each holds its own maps in memory
(handing off, `Polestar_Nav` is not loaded: "Hand-off to Shortest
Path Forever"); `rust/crates/forge-addontest/tests/addontest/nav-maps.rs`
trims a stand-in for his tables after every frame of one of our searches and
checks the route is unchanged.

**Updating.** The router (`Routing/`) is Polestar's code: it is edited here,
tested by `rust/crates/forge-addontest/tests/addontest/nav-router.rs` (synthetic maps with and without the
class field; format 1 against the router before classes, from git) and the
real-map tests, and no tool copies it from upstream any more; its three
files that began as his keep his copyright and the GPL notice under a header
line saying where it started. The maps are Polestar's too (Zephras Isle's
since 2026-10-16, no longer copied from his repository): `forge nav pack`
writes all three from the grid, and `forge nav check` and
`rust/crates/forge-addontest/tests/addontest/nav-maps.rs` hold them to `PACK.json`; the test also loads the
addon with the real maps (`tests/lua/stub_encoding.lua` decodes them in
plain Lua), walks Goldshire to the Fargodeep Mine mouth and holds the engine
to NAV_QA C2 (a cancelled search never calls back), C6 (Stormwind's flight
master to the Mage Quarter never doubles back) and C17 (searches sliced over
frames). Never edit a map by hand: change the grid, the layers or the packer
and re-pack.

**Measuring the maps.** `node tools/polestar.js nav eval`
(`tools/lib/nav/eval/`) runs the engine outside the client: `harness.lua`
(LuaJIT, else Lua 5.1) loads a folder's maps and router in the client's
order (`tests/lua/stub_encoding.lua` decodes them), drives `Path.Find` and
`Path.FindMany` with the frame pump in hand, and answers one JSON line per
query (cost, the router's yards and hubs when it gives them, points, the
drawn line's yards per zone by `Path.ZoneAt`, cold and warm milliseconds, Lua
memory; an error reported through the client's error handler during a query
fails that query, and the next starts clean). A route with a `level` is
priced with zone danger as the addon prices it: the harness builds the
danger table from each zone's lowest level (`tools/lib/maps/zonelevels.js`),
the start's and the goal's zones (`Path.ZoneAt`) exempt.
`run.js` resolves the route corpus
(`routes.json`: 0.2.4's measured routes, the #98 and #195 reports,
hostile-hub, road, building and slope routes; zone-map ends through
`map-frames.json`, live frame or Era) and, with `--sweep`, one FindMany per
zone with located guide goals and
per side, from the zone's flight master; `metrics.js` measures each drawn
line (the share our grid at `data/local/nav3` cannot walk straight, as
0.2.4's maps were measured; the steepest climb; off-road share and yards in
hostile hubs from `data/local/nav-layers` once built; indoor yards, and
whether an end lies indoors, from the `FLAG.INDOOR` surfaces of the grid at
`data/local/nav4`, the capitals apart as the packer's indoor city class);
`compare.js` judges a candidate folder against `--baseline` (a folder, or
an earlier `--out` report, its indoor yards measured again) on the acceptance
checks A1-A8, A10 and A11. A5 holds the building routes (Stormwind's streets, a line
through Goldshire's inn) and every route found with both ends outdoors to no
indoor yards; like A4's climbs, each route with some is listed beside the
baseline's yards, and the baseline's own, for a person to judge the only-way
ones (a tunnel 0.2.4 walks too).

**Lines through walls, and the floor while walking (#4953).** The route line
and the arrow draw straight segments between the router's kept points, which
are straightened over 4.17 yd cells; at the grid's own 2.08 yd such a segment
can clip a door frame, a corner or a stair edge. `nav eval --walls`
(`walls.js`) cuts every drawn segment into 2 yd samples, each on its column's
surface nearest the line (one step from the previous sample's), and counts
the segments where two consecutive samples stand on surfaces the grid does
not join within 2 x their distance + 2 yd: through a wall, or onto another
floor with no stair, door, lift or fall (`drawnWalls`; `modelWalls` where a
side is a building, cave or city surface). Every place the line passes
between indoor and outdoor ground is checked the same way 4 yd either side
(`doorMisses`: in or out through a wall, not an opening). A10 and A11 hold a
candidate to no more of either than its baseline on the routes found in
both. `pathing.json` is 0.4.5's corpus for them: slopes and long walks from
players' reports, walks between NPCs on different floors of inns, keeps,
towers and cities (in, out, up and down; ends at the NPCs' spawns), and walks
from where players stood when they reported a line through a wall or past an
entrance. Its `walk` routes are walked in the addon too
(`nav-e2e.rs`'s floorwalk test): the player steps along the engine's line
every 2 yd with no height from the game, as on Forever, and each step's
floor from `Walk.Floor` is held to the floor walked on (within 4 yd, RISE);
the test fails when a walk has fewer steps on the right floor, more on a
wrong one, or no longer arrives than `floorwalk-known.json` records.
`floorwalk.js` judges the steps it writes (`POLESTAR_FLOORWALK_OUT`), the
arrow's legs too (player to aim, as a drawn segment). `judge-pr.sh` runs
both on a pull request against today's maps.

**Licence.** The folder is GPL-3.0-or-later with his copyright (`LICENSE`,
`CREDITS.md`). It is code and data of a GPL program, not reference data:
Polestar's guide-pack exception does not cover it, and nothing from it goes
into a pack.

**Quality.** Every problem reported against Shortest Path Forever that
touches what Polestar uses from it (the router, the maps, route lines,
timetables, map clicks, TomTom, the travel prompts) is listed in
[docs/NAV_QA.md](NAV_QA.md) with the check Polestar holds itself to; test
names cite its ids (rows 1-16, C1-C17, H1-H6, K1-K8, Z1-Z3).

## Quests — quest database, markers, tooltips, quest levels

`addon/Polestar/Quests/` loads the load-on-demand data addon
`Polestar_QuestDB` through `Data.Pack` (≈ 1.3 MB of Lua, ≈ 6.4 MB resident)
at login, and only while `qol.questDB` is on and at least one feature that
needs it is (`QuestDB.IsWanted()`: map/minimap objectives, available quests,
turn-ins, tooltips, nameplates); turning the first one on later loads it then,
and a load refused in combat is retried when combat ends. It fires
`QUESTDB_LOADED`, then `QUESTDB_STARTED`; `QUESTDB_UPDATED` follows every
change to the tracked quest log; `QUESTDB_ITEM_QUESTS` once the item-to-quests
index the bags' leftover borders read (`QuestDB.ItemQuests`, built over frames,
`QuestDB.ITEM_SLICE` quests a frame) is in. Record layouts: `rust/crates/forge-data/src/questdb.rs`;
the records stay LuaChunks text (`Core/LuaChunks.lua`) and are decoded when read, so the
loaded database costs about 1.2 MiB, not the 6.6 MiB of tables it took (#693).
An entity's spawn clusters (70 yd) cover every known spawn on each map (the
reference data's `pts` and `more`), with no cap on how many.

```lua
Polestar.QuestDB.IsLoaded() / IsEnabled() / IsRunning() / IsWanted()
Polestar.QuestDB.GetQuest(id)  -> { id, title, level, minLevel, races, classes, faction, start = { npc, object, item },
                                    finish = { npc, object }, pre (any-of), preAll, excl, zone, skill, holiday,
                                    objectives = { { kind = "kill"|"item"|"object"|"event"|"talk", id, count, map, x, y, f } } } | nil
Polestar.QuestDB.GetNpc(id) / GetObject(id) -> { id, name, spawns = { { map, x, y, r (yd), f } } } | nil
Polestar.QuestDB.GetItem(id)   -> { id, name, droppers = { { id, name, chance } }, objects = { ... }, vendors = { { id, name } } } | nil
Polestar.QuestDB.GetItemDroppers(itemID) -> { { id, name, chance }, ... } | nil   -- best chance first
Polestar.QuestDB.GetDropChance(itemID, npcID) -> percent | nil                   -- one dropper's chance, no table made
Polestar.QuestDB.GetObjectDropChance(itemID, objectID) -> percent | nil          -- the same for an object it comes out of
Polestar.QuestDB.GetObjectiveMobs(questID, oi) -> { name, ... }, { { id, chance }, ... } | nil  -- kill target or item droppers;
                                    -- the second list runs beside the names (chance only for droppers)
Polestar.QuestDB.ObjectivesForTalk(npcID) -> { objective, ... } | nil                -- the log's talk objectives on that NPC
                                    (its tooltip's "Talk to" lines; kept out of ObjectivesForNpc, so no nameplate skull)
Polestar.QuestDB.CheckAvailable(id, ctx, isDone, isOn, opts) -> ok, reason      -- opts: lowLevel, levelAbove, skillRank
Polestar.QuestDB.EachAvailabilityRef(id, fn) -> needsSkill                       -- fn(q) per quest whose done/in-log state CheckAvailable reads
Polestar.QuestDB.GetAvailableQuests() -> { questID, ... } ; IsAvailable(q) ; WhyUnavailable(q) -> reason | nil
Polestar.QuestDB.StartedByNpc(npcID) -> { questID, ... } | nil                   -- every quest the NPC starts
Polestar.QuestDB.AvailableFrom(npcID) -> { questID, ... } | nil                  -- those this character can take now, checked on the ask (no scan)
Polestar.QuestDB.TurnInsAt(npcID) -> { entry, ... } | nil                        -- the log's quests the NPC takes (entry.ready: finished)
   -- reasons: "eligibility" (faction, race incl. Skyborne high bits, class, holiday), "done", "active", "level"
   -- (minLevel), "grey", "high" (beyond qol.questLevelWindow), "prerequisite", "exclusive", "skill"
Polestar.QuestDB.ObjectivesForNpc(id) / ObjectivesForItem(id) / ObjectivesForObject(id)
                               -> { { q, kind, id, name, cur, max, done, entry = { q, title, ready } }, ... } | nil  -- quests in the log
Polestar.QuestDB.GetMarkers(map [, "objectives"|"turnin"|"available"]) -> { pin, ... }
Polestar.QuestDB.IsGuideQuest(q) -> bool                                         -- in the active guide's current step
```

"Done" comes from `C_QuestLog.GetAllCompletedQuestIDs` (one call per available
scan), else `C_QuestLog.IsQuestFlaggedCompleted` per quest. A scan rechecks every
candidate only after a level-up, a skill change, a filter setting or without the
bulk call; otherwise only the candidates that read a quest whose done or in-log
state moved since the last scan (`EachAvailabilityRef`), plus those needing a
profession skill.

Pins layers: `quests.objectives`, `quests.turnin`, `quests.available`, one pin
per entity spawn cluster and layer (a mob two objectives need carries both
under the higher-ranked glyph: kill > interact > collect > vendor). Spread
objective clusters (kill, loot, object) carry their spawns' spread as `radius`.
Objective spots (#1085): each objective's spread pins are grouped by
`Polestar.Regions.Of` (as the guide's spawn regions; up to 250,000 pair
checks, which Salve via Mining's 3,136 ore spots need, about 198,000; past it
the objective keeps its markers), and two objectives on the same spots share
one region. A marker rebuild only marks the regions stale: they are gathered
when the objective layer is next published on a map with areas to draw, so
with the objective markers off they cost nothing. A grouping is kept per
objective with the pin keys it was made from, so a quest log change groups
only the objectives that came; a region's area and centre pin are kept by its
spots' keys and reused. A step change or a setting only restyles.
`qol.objectiveSpots` picks the look:
`groups` (default) draws a region of `Q.GROUP_MIN` (3) or more spots as one
`hull` pin (`areaOnly`) in the accent at `qol.objectiveAreaAlpha` (0.2–1,
default 0.6; times the dim 0.6 when its marker is dimmed) and one marker at
its centre (`spots` = its spot count, the members' names as header, every
objective they serve in its tooltip) in place of its members; `icons` draws
every spot's marker and no area; `areas` draws every region as an area and no
objective marker (vendors and event points stay markers). The layer is set
with `minimapAreas` unless `icons`, so the areas follow it onto the minimap.
Over the shipped database `groups` cuts every quest's objective markers from
about 122,000 to 41,000. `qol.questMarkerSize` (0.6–1.6) scales every quest
marker on both surfaces. Markers
and the tooltip/nameplate indexes are rebuilt only when what they show
changed (a quest came or went, got ready or changed title, an objective was
done or undone); a progress count alone only fires `QUESTDB_UPDATED`, since
tooltips and nameplates read counts live. A rebuild reuses the pin tables
the last one kept for the same cluster, with their world position (`c`,
`wx`, `wy`) worked out once, so `Pins.SetLayer` converts only new pins. Look is
applied at publish: while a Polestar guide runs, pins of quests in its current
step (`Engine.GetGuide().steps[Engine.GetStepIndex()].goals[*].quest`, re-read on
`STEP_CHANGED`/`GUIDE_CHANGED`) are 1.3× inside an accent ring and on top;
with `qol.guideDim` every other quest pin drops to 0.6 alpha (`Q.DIM_ALPHA`).

Tooltips go through `Polestar.Hooks` (owner `"quests"`: UnitLines, ItemLines,
ObjectLines, registered only while running) with the suite's quest line,
`Hooks.AddLine(tt, "<Quest>:", "<what> cur/max", quest, textDim | success)`:
"Kill Kobold Vermin 3/10" on the target, "Large Candle 3/8" on a dropper, "3/8"
on the item; quest-starting items get "Starts a quest: <title>".
`Quests/QuestLevels.lua` prefixes "[12]" (and "+" for elite) to quest titles
the client lists without one (gossip, greeting, details; camelot's own log and
tracker already show it, so it adds there only when missing).
`Quests/KeptFor.lua` adds " · kept for <guide>" (dimmed) after the title of a quest
in the log that a later guide of the route hands in (`RoutePlan.KeptFor`, #3390),
in the quest log and the objective tracker, " · kept" where the whole would wrap
the laid-out title, nothing where that would too; a quest log row's tooltip says
it whole. While-you're-here lines say it after their step (`UI.HereStep`).
(camelot is Forever's game type in Blizzard's UI source: the files the Forever client loads carry `AllowLoadGameType camelot`, and its own overrides sit in `Camelot/` folders.)

Nameplate icons (`qol.nameplateIcons`): a mob an open objective still needs
gets a 16px objective icon (14–20) 3px from the health bar the player
sees: EllesmereUI Nameplates' unit frame, Plater/ElvUI/oUF, KuiNameplates or
Threat Plates when present, else the shown child of the base plate holding
the largest status bar, else Blizzard's health bar, else the plate itself;
parented to that frame so it follows its fading and scaling. Which side is
`qol.nameplateIconSide` (#995, for another addon's icon at the bar's left
end): `left` (default) left of the bar; `right` right of it, past Blizzard's
level badge (`PlayerLevelDiffFrame` or `LevelFrame`) when shown; `above` over
the unit's `.name` when shown, else over the bar. A change re-anchors the
icons already shown. Beside the icon, on the side away from the bar (left
for `left`, right otherwise), a font string of the icon frame (`.count`)
shows the progress of the open objectives with a count above 1
(`Q.ProgressText`, by quest, joined with " · "), re-read on every
`QUESTDB_UPDATED`; hidden when none has one. Every access is guarded;
`Quests.NameplateIcon(unit)` returns the icon and `Quests.NameplateCount(unit)`
the progress shown (tests).

Settings (`qol.*`, Questing → Quests; the markers under Map → Guide & quests →
Quest markers): `questDB`, `availableQuests`,
`questLevelWindow` (0–10, 10 = any; default 5), `lowLevelQuests`,
`mapObjectives`, `objectiveSpots` (`groups` | `icons` | `areas`),
`objectiveAreaAlpha`, `turnInMarkers`, `minimapObjectives`, `questMarkerSize`,
`guideHighlight`, `guideDim`, `questTooltips`, `questDropChance`, `questTooltipsReplace`,
`questTooltipsNpc`, `nameplateIcons`,
`nameplateIconSide` (`left` | `right` | `above`), `questLevels`.
The four marker layers (`availableQuests`, `mapObjectives`, `turnInMarkers`,
`minimapObjectives`) default to off (Map → Guide & quests → Quest markers);
`guideHighlight` only restyles markers those layers draw.

### Auction house buys (Quests/AuctionBuys.lua, UI/AuctionBuys.lua)

The quest items the character can buy at an auction house instead of
farming them (`qol.auctionBuys`, on by default; Questing → Quests → Quest log
and tooltips). The data side reads the running guide, the quest log, the
quest database and the client; the screen side shows three things.

```lua
Polestar.AuctionBuys.On()
Polestar.AuctionBuys.List(scope) -> list, pending   -- scope "guide" | "all" (and the rest of the quest log)
    -- { { item, name, need, have, count, quests = { { id, title } }, why, kills, skill } }, guide order then log order;
    -- why "farm" (kills) | "gather" (skill: Herbalism 182 or Mining 186, not known) | "made" | "ah"
Polestar.AuctionBuys.Judge(itemID, count, goal, buys) -> why, kills, skill | false | nil (not known yet)
Polestar.UI.AuctionBuys.Show() / Hide() / Layout() ; CardModel(kind, list, town) ; CheckGuide(id) ; CheckTown()
Polestar.UI.AuctionBuys.MenuItem() -> the guide window's menu entry | nil
Polestar.Nav.nearby.Near(kind, yards) -> place, yards | nil, reason   -- the nearest one in the player's zone
Polestar.Compat.ItemKind(itemID) -> classID, subclassID ; ItemBinding(itemID) -> bindType | nil (not cached)
```

What is asked for: applicable `collect`, `complete` and `turnin` goals
of the running guide, from the live step on and before it while their quest
is in the log. Complete and turn-in goals use the quest's item objectives
from the quest database. Self-Found characters have no auction buys.
The quest is the goal's own, else the first quest within 40 steps whose
objectives ask for the item. Optional goals and steps, goals naming the NPC
who hands the item over, quests done or skipped, and quests that hand the item over
themselves are left out. Scope `all` adds the item objectives of the other
quests in the log, but not of a quest whose every goal in the running guide
is optional (an `optional` goal or step, #2553: the guide takes it only when
the player already has the item). Per item: the most each quest asks for,
summed over the quests, less what the character holds (`Materials.Have`: the
bags, the bank, the mail and what was bought and is on its way;
`GetItemCount` with the bank without it); only items still short are listed.

The rule. An item is an auction house buy when it is all of:

1. **Tradeable**: the client says it is no Quest item (class 12) and binds
   only on equip or use, if at all. An item the client has not cached is
   asked for (`GET_ITEM_INFO_RECEIVED`) and judged when it arrives.
2. **Sold by no merchant**: the guide has no `buy` goal for it (the route
   buys it there, `QoL/Buy.lua`; Restock tops up the rest), and the quest
   database names no vendor for it, whatever the vendor's side or stock.
3. **Not obtained on the way**: the whole count takes 20 kills or loots or
   more on average (count / drop chance; `LONG_FARM`), or nothing drops it. The
   chance is the best of the goal's own sources (`fromNpcs`, else `fromId`)
   in the quest database's drop table, which keeps an item's 8 best
   droppers: a creature past them drops it at most at the 8th's chance. A
   goal naming no source counts every source the data knows: the droppers,
   and objects yielding the item half the time or more (`NODE_CHANCE`), herb
   and ore nodes (trade goods subclasses 9 and 7) only for a character with
   Herbalism or Mining; without the skill an item only nodes give is listed
   (`gather`). Chests and crates below that chance do not count. A chance
   the data does not know (0) is left out. An item the quest database knows no
   source for is judged by the Codex (loaded for it, never
   in combat): listed when a profession makes it (`made`) or when the guide's
   goal for it stands within 40 yards of an auctioneer (`ah`: the guide
   already sends the player there); left out otherwise (a container, a quest
   or a gift the guide knows a way to).

Cached auction prices only supply estimates and totals; they never make
an item eligible.

The quest database loads for it (`QuestDB.IsWanted` counts
`qol.auctionBuys`). The lists are built when asked, in two layers: the
judgement (what the quests want and which of it the rule lists) is kept
until a step, the guide, the log, a skill, the Codex, an item the client
sent, the setting changes, or a price cache updates; the counts are taken again when only the bags
change (`BAG_UPDATE_DELAYED`, `MATERIALS_COUNTS`), so a merchant's or a
mailbox's run of bag updates costs a count, never the rule. A pass decodes
each quest's objectives once. `AUCTION_BUYS_CHANGED(arrived)` fires once
after a burst of those; `arrived` is true when something a judgement waited
for came (an item, the quest database, the Codex).

On screen (`UI/AuctionBuys.lua`), both cards on the heads-up card
(`UI/ClassToast.lua`; its icon row carries items: the game's tooltip, the
count over the corner, Shift-click links one), waiting for another heads-up
to be dismissed:

- **The guide's card**: 4 seconds after a guide opens or the window switches
  to it, "Auction house buys for this guide" with up to 4 lines ("15 Silk
  Cloth for Caught!", then "+N more"), See the list, Got it, Turn these off.
  Once per guide per character, once shown (`CharState().auctionGuides`);
  it follows its list while shown and goes when another guide runs. With
  nothing listed while an item is still loading, it asks again when an
  item arrives (`arrived`), not on every change of the bags or the step.
- **The reminder**: on a zone or subzone change, an auctioneer of the
  character's side (`Nearby.Near("auction", 450)`: the Codex's auctioneer
  role, on the player's map or its zone) within 450 yards while the
  character rests (the town's rest area), or within 100 yards, means a town
  with an auction house; the card lists what scope `all` still needs, "N quest
  items to buy in <town>", with Show me the auctioneer (`Nearby.Go`) and See
  the list. Once per visit: `CharState().auctionVisit` holds the town's map
  until a zone change finds no auctioneer in reach. Never in combat (it waits
  for `PLAYER_REGEN_ENABLED`), in an instance, while the step's escort runs
  (`Engine.EscortRunning`), while Polestar or the guide window is hidden.
  The Codex is loaded for it only in a rest area with something to buy.
- **The list** (`PolestarAuctionBuys`, built on first use, registered with
  the gamepad, Escape closes it): a scrolling row per item with its icon, remaining count, quests, and cached
  quote. The quest total flags incomplete quotes or quantities. Open guide
  rows for eligible item objectives offer the list as an optional purchase. Show
  me the auction house. Under them, headed "MATERIALS FOR TAILORING 1-300",
  the running profession guide's materials to buy (`Materials.BuyRows`: their
  way is Buy and some is still to get), "47 Wool Cloth", "Tailoring 75-150 ·
  ≈ 87s · 140 held" (the price's sign is `Theme.Approx`'s, "~" in a face
  without "≈"). Opened by the cards, the guide window's menu ("Auction
  house buys (N)" while there are any) and `/polestar ah`. At the Auction
  House (`AUCTION_HOUSE_SHOW`) it opens beside the game's window while either
  group has something to buy, and goes with it (`AUCTION_HOUSE_CLOSED`); each
  row offers a search when supported. `Materials.Search` opens the native
  buy view or an exact Auctionator search with the missing quantity. While
  `Materials.SearchWait`, every Search reads "Wait…" and is disabled; a click
  over one is still taken and waits its turn (an invisible button over it).
  A row whose search was dropped twice adds "Auction House busy, try again".
  Show me the auction house goes while the Auction House is open.

The heads-up card itself is registered with the gamepad as a window that
showed on its own: it waits for the focus binding, then the D-pad walks its
buttons and icons and B is Later.

### Party: where each member is on the guide, and group play — Quests/Party.lua

```lua
Polestar.Party.EncodeHello(reply) / DecodeHello(text)  -- "1H|<version>" hello, "1Y|<version>" its bare answer -> "H"|"Y", version
Polestar.Party.Spoke(key) -> bool                  -- the member has spoken Polestar
Polestar.Party.EncodePos(pos) / DecodePos(text)  -- "1P|<live step>|<Polestar version>|<pack id>|<pack version>|<guide id>"
Polestar.Party.EncodeUnit(u) / DecodeUnit(text)  -- "2U|<level>|<XP %>|<class id>|<race id>|<Polestar version>" (0.3.6 and older: no version); later fields ignored
Polestar.Party.EncodeDone(ids) / DecodeDone(text)  -- "2D|<quest>,<quest>,...": quests handed in around the live step -> { [q] = true }
Polestar.Party.EncodeRest(left) / DecodeRest(text)  -- "2B|<seconds left>", "2B|*" (on, no end), "2B|0" (ended) -> seconds | true | false; later fields ignored
Polestar.Party.EncodeAt(pos, request) / DecodeAt(text)  -- "2P|<step key>|<guide id>" (where you are), "2G|" (sync request) -> at, request
Polestar.Party.EncodeAnswer(code) / DecodeAnswer(text)  -- "2A|<y|n|x|=>": accepted, declined, cannot, already there
Polestar.Party.StepKey(g, i) / StepAt(g, key)      -- a step's identity: the hash of its goals' kinds and ids, ".<n>" for the nth alike
Polestar.Party.SharedSteps(g, a, b, who) -> n       -- b's place minus a's, counting steps both you and `who` have (Engine.StepHiddenFor)
Polestar.Party.MyPos() -> { step, key, addon, pack, packVersion, guide } | nil
Polestar.Party.MyUnit() -> { level, xp, class, race, version }
Polestar.Party.MyDone() -> { q, ... }              -- quests of the steps from 20 before the live step to 5 after it you handed in, nearest first
Polestar.Party.Newer(a, b) -> bool                 -- dotted versions; a dev build compares as neither
Polestar.Party.StepLine() -> text, holding | nil   -- the guide window's party row; holding: the group waits on the step
Polestar.Party.RequestSync() -> bool               -- "Sync to my guide": the party panel's button, /polestar party sync
Polestar.Party.SyncOffer(at) -> offer | nil; SyncPrompt(name, offer) -> text  -- what accepting would do here
Polestar.Party.AcceptSync(req) / DeclineSync(req) -> bool  -- the prompt's buttons
Polestar.Party.Waiting(goal) -> { { name, cur, max }, ... } | nil  -- members the group waits for short of goal's line
Polestar.Party.HoldsQuest(q) -> bool                -- a member the group waits for has q unfinished
Polestar.Party.StepWait() -> names, ready | nil     -- the live step's wait
Polestar.Party.GoOn()                              -- "Go on without them": the live step's quests stop waiting
Polestar.Party.Lacking(q) -> { { name, unit, key, why, blocked }, ... }  -- Missing(q) gives the names
Polestar.Party.ShareFor(goal) -> names | nil        -- who a row's Share reaches; Share(q) shares
Polestar.Party.UnitInfo(unit, key) -> { level, xp, class, race }
Polestar.Party.Roster() -> rows                      -- the party panel's (UI/PartyPanel.lua)
Polestar.Party.PointAt(unit) -> bool                 -- a trip to a member (Nav.StartTrip, label "Party"), moved with them every 3 s (Nav.MoveTarget);
                                                     -- ends on arrival, "Back to the guide", or once they leave, go offline or have no place
Polestar.Party.ItemNeeds(itemID) -> { { name, unit, need }, ... }; NeedText(e)  -- UI/PartyLoot.lua
Polestar.Party.IsLive() -> bool                     -- PARTY_LIVE (on) fires when it changes
Polestar.Party.Debug() -> lines                      -- /polestar party debug: prefix, last send and result, messages heard, roster keys
Polestar.Compat.UnitFullName(unit) -> full, first | nil | false  -- "Ana Smith" on Forever, "Ana"/"Ana-OtherRealm" elsewhere
Polestar.Compat.SenderName(sender) / SenderIsUnit(sender, unit) / SenderIsMe(sender)
```

- The handshake: group play runs only with party members who also run
  Polestar. A roster read that finds someone who has not spoken Polestar
  (joining a party, login or reload in one, a new member, the settings back
  on) sends one "1H|" hello, 3-6 s later; a refused one is tried again
  10 s later (up to 5 times) and when a member's quest log changes. A member is `spoken`
  once any valid message of theirs arrives (hello, "1Y|", a snapshot, a
  position, a unit). Nothing of ours (snapshot, changes, position, unit)
  goes out before one has (`sharing()`); a hello is answered by a sharer
  with its snapshot asking theirs ("1R|"), by anyone else with "1Y|"; a
  member first heard otherwise gets our snapshot. Everything shown (party
  line, holds, arrow, lacking and Share, panel rows, loot lines, the
  one-time notice) is of spoken members only; one who leaves is forgotten at
  once, holds and all. Older versions drop "1H|"/"1Y|" as malformed.
- Names (#1018): Forever's characters carry a surname. Its UnitName gives a
  party member's as the second return (where other clients give the realm),
  the player's whole or split (UnitNameUnmodified splits it), and senders
  read "Ana Smith" with "-Realm" from another realm. The roster is keyed by
  `Compat.UnitFullName` and a sender matched by `Compat.SenderName`; one not
  found re-reads the roster, then asks the client (`Compat.SenderIsUnit`,
  UnitIsUnit with the sender as a unit id). Secret values are dropped. The
  same full name keys the Characters page (`Alts.Key`, an entry under the
  first name alone moves to it) and the instance log, and the Recorder
  scrubs it.
- Settings (Questing → Quests → Group): `party.share`, `party.show`,
  `party.waitForGroup`, `party.lootNeeds`, `party.chat` and `party.chatLoot`
  (Quests/PartyChat.lua, below, with its `party.chatEcho`,
  `party.chatHideOthers` and `party.chatOnlyNeeded`, off by default) and
  `party.panel` on by default (the panel opens by itself once a
  member is heard; closing it stores `false`),
  `party.panelPos`. A player who turned one off has `false` stored (Set
  stores what differs from the default), so it stays off. Solo, only
  `GROUP_ROSTER_UPDATE` and `GROUP_LEFT` are registered; in a party
  (`wantLive`) the addon channel, the quest log, XP and level, connections
  and zone changes, and a 5 s look at who holds the wait (sends nothing). The
  first time a member's progress is kept to show (`memberFor`: counts, a
  position, a unit) with `party.share` and `party.show` both on, chat says
  once per account (`PolestarDB.partySyncTold`) that you and your party see
  each other's progress and that Options turns it off; a player who turned
  either off is not told. The options carry `search`, more words the
  settings search reads.
- With `party.share`, the position goes out with every snapshot and, two
  seconds after `STEP_CHANGED`/`STEP_UPDATED`/`GUIDE_CHANGED`, only when it
  changed: "1P|", then "2P|" with the live step's key (`Party.StepKey`: a
  hash of its goals' kinds and ids, never text, so every client language
  agrees; a goto by its map and whole coordinates), then "2D|" (`MyDone`:
  the quests of the steps from 20 before the live step to 5 after it that
  `Compat.IsQuestCompleted`, nearest first, as many as fit 255 bytes and 40
  at most) when it changed; a snapshot makes the receiver drop the last
  "2D|", so an empty one goes out only to clear a list the party holds.
  Older clients drop "1P|" as malformed, 0.3.5 every "2P|"/"2G|"/"2A|", and
  0.3.6 "2D|". "2U|" goes out with every snapshot and, two seconds after
  `PLAYER_XP_UPDATE`/`PLAYER_LEVEL_UP`, when its text changed (a whole
  percent); version 1 decoders drop it. From 0.3.7 it ends in the sender's
  Polestar version, a field 0.3.6's DecodeUnit ignores (it reads nothing
  past the race). "2B|" (Boosted Rest, QoL/Rest) goes out two seconds after
  `QOL_REST_UPDATED` with a real change and with every snapshot while it is
  on, an end only to a party told it was on, never with `qol.boostedRest`
  off; a message of its own, so every older decoder (versions 1 and 2, and
  0.3.6) drops it. The member's row (`Party.Roster().rest`) counts it down
  from when it arrived.
- Versions: a member's Polestar version comes with their hello ("1H|",
  "1Y|"), "1P|" and "2U|". With `party.show`, one on another release than
  yours (both dotted numbers; a dev build counts as unknown) prints once
  per member and version a session "Ana is on Polestar 0.3.6: your guides
  can differ." (`noticeVersion`), ending in "A newer version is out." when
  theirs is newer; a member with a newer version of a guide pack you have
  prints once a session per pack (`noticePack`).
- With `party.show`, a member's position and unit are kept beside their
  counts. The guide window's party row (`GF.party`, over the XP row, not in
  compact mode) reads `StepLine`: first "With Ana, Cy" for members on your
  step, or on another step or guide whose live step (by its "2P|" key, in
  any guide you have) holds quest work your live step still has open: two
  players on one quest read different step numbers, since classes and races
  have steps of their own (#2897). Then "Ana: 3 steps ahead", "Ben: 1 step
  behind" for members on your guide whose step key is in
  your copy of it (any pack version) or, from a member who sends no "2P|"
  (0.3.5), whose step number is on the same pack version; the count takes
  only steps both of you have (`Party.SharedSteps`: neither a class, race or
  hearth-only step of one of you, `Engine.StepHiddenFor` with the member's
  class and race), so a Warrior on his Warrior-only step and a Mage on the
  next step are on the same step. "Dee: other guide" on another; then the
  wait ("Waiting on Ana",
  "Everyone's ready"), or with nobody holding the step "Still at it: Ana" (a
  hint). A click toggles the party panel; while the step is held, "Go on
  without them" sits at its end.
- Sync to my guide (`Party.RequestSync`: the party panel's header button,
  `/polestar party sync`): "2G|<step key>|<guide id>" to the party, once per
  30 s; answers ("2A|") from the members asked count for 5 minutes and are
  said in chat. A member's request, once per 30 s per member and never
  accepted for the player, opens a StaticPopup (`POLESTAR_PARTY_SYNC`) from
  `Party.SyncOffer`: the guide to switch to when it is not the active one,
  their step, the turn-ins the move passes that you have not done ("Ana is
  past these"), and those you did already that the guide passes there. One
  you cannot follow (no such guide, not for your character, a copy without
  the step) answers "x" and says so in chat; one you are on already answers
  "=" with no prompt. Accept (`Party.AcceptSync`) opens the guide
  (`Engine.OpenTab`) and calls `Engine.SkipUpTo(step)`: every open,
  applicable, unskipped step from the live step up to it skipped, ticks and
  earlier skips untouched, stored with the first one's skip so the window's
  undo (`PLAYER_SKIPPED_STEP`) takes the whole sync back; nothing moves
  back when you are past their step. Decline answers "n" and changes
  nothing.
- The wait (`party.waitForGroup`): the members the group waits for are
  those in your zone (`Compat.GetUnitZone`; unknown counts as here) and
  those offline under 2 minutes (kept apart from `Members`). The Engine asks
  `Party.Waiting` for the live step only (`computeCurrent`: a done step that
  `Own.partyHold` holds stays live), refuses a held quest's turn-in to
  Automation (`Own.wantsFrom`), and with every goal of the step done but held
  turn-ins aims at the nearest objective a member still needs
  (`Own.partyAim`, `Own.nearestField`, label "For Ana: ..."). It
  re-evaluates on `PARTY_PROGRESS`.
- Goal rows (`Party.Line`): "Ana 5/8", "Ben done", on a collect "Ana still
  needs 2 Boar Ribs", done for you "Waiting on Ana: 3/8 Boar Ribs"; on a
  turn-in ready for you "Waiting on Ana" or "Everyone's ready"; on a quest
  you have, "Not on this quest: Ben (level 8, needs 10)" with the reason
  when known: the game's answer to a share (`ERR_QUEST_PUSH_*_S` on
  `CHAT_MSG_SYSTEM`, read 10 s after `Party.Share`), else the member's
  "2D|" ("already done"), else the quest database's class and race masks
  and minimum level against the member's (`UnitClass`/`UnitRace`/`UnitLevel`,
  else "2U|"). A member whose class or race rules the quest out (either
  source) is left off the line: their guide never has it. The row's Share button
  (`r.Share`, once per card) shows for members with no reason against
  (`Party.ShareFor`), through `Compat.ShareQuest` (`C_QuestLog.SetSelectedQuest`,
  `QuestLogPushQuest`, after `IsPushableQuest` when the client has it).
- The party panel (UI/PartyPanel.lua, `Maps.CompactFrame` at
  `party.panelPos`): a row per party member who has spoken Polestar, from
  `Party.Roster`; opens by itself with `party.panel` (on by default) while
  `Party.IsLive()` and there is such a member, hidden with the guide and in
  combat under `ui.combat` "hide". The party line's click and `/polestar
  party` close an open panel (`party.panel` false, kept) or open a closed
  one, and say in chat why it cannot show yet (sync off, no party, guide
  hidden, nobody heard); `/polestar party debug` prints `Party.Debug()`.
  It repaints on `PARTY_PROGRESS` and on `PARTY_PANEL`, which a "2U|" that
  moves only the member's XP percent fires instead (the same 0.5 s delay):
  the XP shows only here, so the guide window and the engine skip that
  update; a "2U|" that changes nothing fires neither.
  The guide window's party line (`Party.StepLine`, drawn by
  `GF.UpdateParty`) leaves the window while the panel is open, in every
  layout: the panel shows who is on which step, and `StepLine(true)` keeps
  only "Waiting on Ana", with "Go on without them", which the panel doesn't
  say. `PARTY_PANEL_TOGGLED` (the panel shown or hidden) repaints it. Under
  the Atlas layout the line is a card: closed with its ×, it stays closed
  (kept for the session) until the group's members change or the line gains
  a state it didn't hold then: a wait, or a member ahead, behind or on
  another guide (`StepLine`'s third value, `{ who, marks }`); "With" and
  "Everyone's ready" never bring it back.
- Loot (UI/PartyLoot.lua, `party.lootNeeds`): on `LOOT_OPENED` and
  `START_LOOT_ROLL`, a line per item a member's counts are short of while
  yours are not (the item's log line from the active guide's collect goals,
  else the quest database's objectives when they number as the member's
  counts), under the loot window.
- A member on a newer Polestar, or a newer version of a guide pack you have,
  is said once a session each in chat; the Polestar line is left out when
  the update card has said that version is out, or will this session
  (`Update.Covers`). Every member's Polestar version (the hello's, `1P|`'s)
  goes to `Update.NotePeer` ("Update notices", under UI).

### Party chat: quest progress said in the party — Quests/PartyChat.lua

The one part of group play every party member sees, Polestar or not: plain
chat lines. Nothing of Party.lua's addon messages reaches chat; this file
asks Party.lua only whether every member runs Polestar.

- Lines, each starting with the marker `L["{rt1} Polestar: "]` (frFR
  `"{rt1} Polestar : "`, ruRU `"{звезда} Polestar: "`: Forever's ruRU
  GlobalStrings list `RAID_TARGET_1` "Звезда" among the chat's star tags):
  `{rt1}` is the chat token every client draws as the Star raid icon.
  - `LC("party chat", "%s %s")` with the quest's link and its objectives
    finished within 3 s, each as "Plagued Hide 5/5" (`Compat.ObjectiveLabel`
    of the log's text, then the counts), joined by `LC("party chat", ", ")`:
    `[Plagued Lands] Plagued Hide 5/5, Rabid Wolves 8/8`.
  - `L["%s is ready to turn in"]` with the quest's link.
  - `L["looted %s, which starts %s"]` with the item's link from the client's
    `CHAT_MSG_LOOT` line for your loot (`LOOT_ITEM_SELF_MULTIPLE`,
    `LOOT_ITEM_SELF` made into patterns) and the quest's link: the first
    quest `QuestDB.StartedBy(itemID)` names (the start items of the quest
    database, as the item tooltip's "Starts a quest" line) that is neither
    done nor in the log, once a session per quest. Nothing while the quest
    database is not loaded.
  The quest link is the client's `GetQuestLink(questID)` (what a shift-click
  on the quest puts in chat, Mainline QuestMapFrame; for the loot line asked
  0.5 s after `Compat.RequestQuest`), else the title as plain text. Square
  brackets go out only inside links (the server turns plain ones into
  parentheses), so titles and objective texts lose theirs. Nothing goes out
  when no title can be read, nor for an objective whose text is a secret
  value. A line stays within 255 bytes: the objective list keeps the whole
  objectives that fit and ends in ", …" (a single objective too long is cut
  on a UTF-8 boundary, then "…"); a ready or loot line that would not fit is
  dropped. Sent with `C_ChatInfo.SendChatMessage` (the bare
  `SendChatMessage` is only Blizzard_DeprecatedChatInfo's fallback) as
  `INSTANCE_CHAT` in an instance group
  (`IsInGroup(LE_PARTY_CATEGORY_INSTANCE)`), else `PARTY`; never solo or in
  a raid.
- Settings `party.chat` (objectives and ready quests) and `party.chatLoot`
  (the loot line), on by default. With either on, `GROUP_ROSTER_UPDATE` and
  `GROUP_LEFT` are registered; in a party also, for `party.chat`,
  `QUEST_LOG_UPDATE` (one read 0.5 s after a burst) and
  `PLAYER_ENTERING_WORLD`, and for `party.chatLoot` `CHAT_MSG_LOOT`. Leaving
  the party drops what it knew and any line waiting. `party.chatOnlyNeeded`
  (off): while `Party.AllRunPolestar()` (every member online has spoken
  Polestar; never with sharing and showing both off, which hear nobody) the
  lines waiting are dropped instead of sent.
- A read walks the log (`C_QuestLog.GetInfo`, `Compat.GetQuestObjectives`)
  and keeps per quest which objectives are `finished` (the client's verdict:
  Forever can report 1/1 on one not done yet) and whether
  `Compat.IsQuestReadyForTurnIn`. A quest first seen is learned, never said
  (taken with the items already in the bags, or seen at login). Both are
  sticky while the quest stays in the log, so a count that drops and comes
  back says nothing; a quest gone from the log (`IsOnQuest` false) is
  forgotten and starts over if taken again. Objectives newly finished wait
  3 s from the first for more of the same quest, then go out as one line;
  the read in which the quest becomes ready gives the ready line alone and
  drops the objectives still waiting.
- For 5 s after it starts listening (login, reload, joining a party, the
  setting turned on) and after every `PLAYER_ENTERING_WORLD`, reads only
  learn: the client fills counts in after login, and a loading screen can
  read them as 0 for a moment.
- Lines go out 1.5 s apart, at most 5 waiting. While
  `C_ChatInfo.InChatMessagingLockdown()` (the client's chat restrictions in
  encounters) a line waits, looked at every 2 s, and one older than 120 s is
  dropped. The first line sent prints once per account
  (`PolestarDB.partyChatTold`) where to change it.
- A message filter (`ChatFrameUtil.AddMessageEventFilter`, else
  `ChatFrame_AddMessageEventFilter`) on `CHAT_MSG_PARTY`,
  `CHAT_MSG_PARTY_LEADER`, `CHAT_MSG_INSTANCE_CHAT` and
  `CHAT_MSG_INSTANCE_CHAT_LEADER` knows a Polestar line by any language's
  marker (`PartyChat.MarkerToken`: `{rt1}` or `{звезда}`, then
  " Polestar: " or " Polestar : ") and shows it with Polestar's logo
  (`Media/UI/logo`, `|T…:0|t`) in place of the token. Your own lines are
  dropped unless `party.chatEcho` is on; with `party.chatHideOthers` on,
  other players' are dropped too. Every other line passes untouched.

## Gear — item stats, stat weights, upgrade tooltips, reward picks

Gear's part in quest reward choices: QoL, "Quest reward marks".

### Automatic stat weights: the spec from the talents — Gear/Gear.lua

```lua
Polestar.Gear.GetSpec() -> key, label, source        -- "setting" | "talents" | "default" | "custom" | "flbis"
Polestar.Gear.DetectSpec(class, classID, all) -> key, source, report   -- Automatic's pick and what each reader said
Polestar.Gear.ScoredFor(short) -> text | nil          -- "Scored for Arcane, from your talents" (#2035)
Polestar.Gear.ShowWeightsSetting()                   -- Settings > Questing > Rewards & gear, Gear advice lit
```

- **Which config.** Forever's talent frame (Blizzard_PlayerSpells Camelot)
  shows the active spec group's combat config
  (`C_SpecializationInfo.GetCombatConfigIDForSpecGroup(GetActiveSpecGroup())`)
  and treats `C_ClassTalents.GetActiveConfigID` as optional (its
  `RefreshConfigID` falls back past nil). `Compat.TalentConfigs()` lists the
  spec group's config first, then the active config's when it differs; Gear
  and the talent plans read the first.
- **The readers, most trusted first; the most points pick.** The ranks bought
  on each config's nodes (`C_Traits.GetTreeNodes`, `GetNodeInfo`'s
  `ranksPurchased`), counted for the column whose node group it is in (the
  groups `GetGroupDisplayInfoByTreeID` heads, sorted by `orderIndex`), else
  for the column its `posX` falls in (the widest gaps part the columns); the
  column points the frame heads each column with (`GetGroupCurrencyInfo`'s
  `currencyInfos[1].spent`; a row without its group ID or currency reads 0);
  the talent tabs (`GetSpecializationInfo`'s points, 0 on Forever); the primary
  tree with spec selection. A column matches a spec by its enUS name, else by
  position. No point read anywhere: the class's levelling default,
  `report.pending` when the client says its talent data has not loaded
  (`C_SpecializationInfo.IsInitialized` false) or gives no config from level
  10.
- **Fresh.** `PLAYER_TALENT_UPDATE`, `ACTIVE_TALENT_GROUP_CHANGED`,
  `CHARACTER_POINTS_CHANGED`, `TRAIT_CONFIG_UPDATED` and level-ups redo the
  pick. `TRAIT_CONFIG_LIST_UPDATED`, `ACTIVE_COMBAT_CONFIG_CHANGED`,
  `TRAIT_TREE_CURRENCY_INFO_UPDATED`, `TRAIT_NODE_CHANGED`,
  `PLAYER_ENTERING_WORLD`, and 3 s and 15 s after login, read the talents again
  (once a frame) and redo the advice only when the pick, or `pending`, changed.
- **Talents in the weights** (`Gear.TALENT_STATS`): talents that turn one
  stat into another, which the weights' sources (Classic formulas, sims) know
  nothing of. On Polestar's built-in weights in use, never a custom scale or
  Forever Leveling BiS's weights, the ranks bought add their share of the
  target stat's weight to the source stat; the ranks are read by the talent's
  spell on the config the talent frame shows (`Client.TalentSpellRanks`: each
  node's entry and definition, read once per node). Mental Dexterity (Shaman,
  3 ranks, spell 415140): 33, 66 and 100% of the attack power weight to
  Intellect, as Forever's 12 November 2026 hotfix set it (the client's hotfix
  data, talent curve 85272; #2090). `/polestar gear spec` prints what each
  added.
- **Said.** Under the tooltip's upgrade line (and the reward pick line) Gear
  says what it scored with (`Gear.ScoredFor`); the guide window's reward pick
  and the reward panel's line open Stat weights on a click.
  `/polestar gear` prints the weights and their source, and where to choose
  them; `/polestar gear spec` prints every reader's answer (the spec group and
  configs, each config's ranks and column points, the tabs, the primary tree)
  and why Automatic picks what it picks.

### Bag upgrade arrows — Gear/Bags.lua

```lua
Polestar.Gear.Bags.IsUpgrade(link) -> bool   -- what an arrow shows: Gear.IsUpgrade (or Forever Leveling BiS's IsUpgrade, below), with gear advice and gear.bagArrows on
Polestar.Gear.Bags.Redraw()                  -- repaint the shown bags; GEAR_UPDATED schedules it, at most every 0.2 s
```

- **The client's bags.** Core/BagSlots.lua post-hooks each container frame's `UpdateItems` (Mainline
  `ContainerFrame.lua`, which Forever loads) on the frame
  itself: `ContainerFrameContainer.ContainerFrames` and
  `ContainerFrameCombinedBags`. The mixin's functions are copied onto each
  frame as it is made, so a hook on `ContainerFrameMixin` would miss them.
  The arrow (`qol-upgrade`, success, 20px) is a texture on the item button,
  top-left where the client's own unused `UpgradeIcon` sits, at OVERLAY
  sublevel 3: over the icon overlays, under the search overlay, so a bag
  search dims it with the icon. Textures only (the gamepad interface hooks
  `CreateFrame`, not `CreateTexture`), and nothing is written into the
  button's table: Bags.lua keeps the arrows by button. A closed bag is
  repainted by the client's own update as it opens.
- **Baganator.** A corner widget (`Baganator.API.RegisterCornerWidget`, id
  `polestar_upgrade`, top-left at priority 1, the way Baganator shows Pawn's
  arrow), registered through Core/BagSlots.lua as Bags.lua loads or on Baganator's `ADDON_LOADED`. New
  verdicts ask it for an item-widget refresh (`RequestItemButtonsRefresh`).
  Baganator also shows other characters' bags; the arrow there is this
  character's verdict, as the tooltip line is.
- **BagSmith.** The same corner widgets use `BagSmith.API.RegisterCornerWidget`
  with `{ listRows = true }`, so upgrade arrows, quest marks, step-item glows
  and keep locks appear in Icons and List views. BagSmith supplies an icon-sized
  slot for list rows and owns placement and visibility. Core/BagSlots.lua registers
  each module's widgets on load or `ADDON_LOADED` and requests a refresh when its state changes.
  Players arrange the marks in Settings > Item Icons > Icon Corners; only
  the first applicable mark in each corner is shown. The step-item glow
  defaults to bottom-left, leaving the protected bottom-right stack count
  visible. Other characters' items
  use the current character's gear, quest and guide decisions.
- Other bag addons without an integration draw their own buttons and get no arrow; the tooltip line
  still shows on them.

### Weights and Forever's ratings — Gear/Weights.lua, Gear.lua

- **Weights by level band.** `Gear.WeightsFor` gives the spec's band for
  the level (`Gear.WEIGHT_BANDS`, generated SpecData.lua: Classic and
  Season of Discovery simulations blended with Polestar's own), else its
  table in Weights.lua. No simulation has Forever's own ratings, so a band
  takes `haste`, `expertise` and `armorPen` from Weights.lua (#1529).
- **Formula weights.** On that band, at the player's level, `Gear.WeightsFor`
  works out health (Stamina / 10), mana (Intellect less its spell crit, over
  15), haste and expertise (the band's crit and hit at the spec's own ratios in
  Weights.lua) and armor penetration (the band's crit times a same-level
  mob's armor share, `Gear.ArmorShare`); a formula whose input the spec does
  not weigh leaves the value. Cached per band and level. Every rule, the
  game numbers behind them (`Gear.HEALTH_PER_STA`, `Gear.MANA_PER_INT`,
  `Gear.IntPerSpellCrit`, the creature armor table) and every spec's weights
  at levels 10 to 60: docs/gear-weights.md; addon tests `gear_weights::*`.
- **The off hand.** A one-hander in the off hand counts at the weights'
  `ohDps` where they have one (Pawn's OffHandDps, Forever Leveling BiS's
  weights), else at half of `dps`.
  Weights.lua's header records what was checked against Forever's client tables
  (`ChrClasses`, `PlayerExpectedStat`, `gametables/combatratings.txt`, read
  with `forge gamedata export` and `forge gamedata file`) and how the weights
  of Forever's own ratings were set.
- **Ratings at the client's rate.** `C_Item.GetItemStats` reports an item's
  rating points. `Gear.RATINGS` divides each by the points per 1% of the
  client's `combatratings` table (crit 14, hit 10, haste 10, expertise 10,
  armor penetration 10, dodge 12, parry 15, block 5; the same at every level),
  so the weights stay per 1%. A plain crit or hit rating counts for spells too
  (`crit` and `spellCrit`, `hit` and `spellHit`): Forever unifies them. Defense
  rating is defense skill, one for one. New stat keys: `haste`, `expertise`,
  `armorPen` (Gear.STAT_KEYS, PawnStats.lua's HasteRating, ExpertiseRating and
  ArmorPenetration).
- **Pawn scales in Pawn's unit.** A Pawn string weighs a rating per rating
  point; Polestar per 1%. `Gear.Pawn.Weights` multiplies a rating stat's
  weight by its rate (`Gear.RATING_RATE`, from `Gear.RATINGS`; to the
  thousandth) and `Gear.Pawn.Build` divides it back (to five decimals, so
  every thousandth comes back as it was at every rate), so a scale's weights
  are per 1% and its string per point: CritRating=1 is crit 14. Scales kept before (no `PolestarDB.gearScaleUnits`) held rating
  weights per point, when items counted rating points; they are converted
  once, so each scores items as it did, and `gearScaleUnits` is 2 after.

### Forever Leveling BiS's API — Gear/FLB.lua

```lua
Polestar.Gear.FLB.Installed() -> bool        -- ForeverLevelingBiS_API is there
Polestar.Gear.FLB.Version() -> n | nil       -- its version while gear advice and gear.useFlbis are on
Polestar.Gear.UsesFLB(min) -> bool           -- and Stat weights is Automatic (Gear.lua)
```

Gear scores from Forever Leveling BiS by Timearc when it is installed, through
its public API (`## OptionalDeps: ForeverLevelingBiS` loads it first; its
reference: https://github.com/thunder426/ForeverLevelingBiS-API). Nothing of
it is copied; every answer is asked of the player's copy, each call under
`pcall` with a type check (a finite number; a spec, weapon setup or stat it
adds later is left aside, as its terms ask), so an API that changes, errors or
answers otherwise leaves Polestar's own answer. `version` missing is 1;
version 2's functions are called only at 2 or more.

- **Version 1** (its `IsUpgrade`, `OnChanged`): `Bags.IsUpgrade` takes its
  `IsUpgrade(link)` while `Gear.UsesFLB(1)` and not `Gear.UsesFLB(2)`, its
  false included (it says no while its Bag upgrades switch is off); only for
  the bag arrows, never the reward picks or Wear, which its bag switch is not
  about. One listener per API table on `OnChanged` invalidates gear advice
  (`"flbis"`), once a frame.
- **Version 2** (`GetSpec`, `GetWeights`, `ScoreItem`, `GetGain`), while
  Automatic:
  - `GetSpec()` -> spec, setup, classFile is Automatic's spec (source
    `"flbis"`): the one picked in it, else its class's first. Its `bear` is
    `"feral"` labelled "Bear", its `survivalmelee` `"survival"` labelled
    "Survival (melee)" (`Gear.GetSpec`'s label; the forge-i18n data keys list
    them); another class's answer, or a spec Polestar does not know, leaves
    `Gear.DetectSpec`'s pick.
  - `GetWeights(classFile, spec, level, setup)` -> weights, info, for its spec
    and weapon setup (an unknown setup: nil, its default), read from its short
    stat names (a missing one 0; crit and hit per 1% to spell crit and hit for
    casters and healers; spell power split into damage and healing; expertise
    per rating point to per 1% by `Gear.RATING_RATE`), are `Gear.GetWeights()`
    (no talents or Adjust weights on them); `GetWeightsInfo()` is `{ source =
    "flbis", from, upTo, profile, note }` (note: the player's profile name).
  - `compare` (`flbCompare`): `GetGain(link)`, in its score points, is the
    result's `delta` (`r.flbis`). The places an item can go (`flbPlaces`:
    each ring or trinket slot; the main hand and, with Dual Wield, the off
    hand for a one-hander; both hands for a two-hander; a worn two-hander for
    a piece for either hand) are scored by its `ScoreItem` (`flbAt`: the
    item there, as an off hand where it goes in one, less the worn pieces it
    takes the place of); the place whose scores give the gain (within
    0.01; Polestar's slot first among equals) is the worn piece the gain
    measures against: its slot, `old`, `new`, `score`, `empty`, and `pct`
    the gain's share of `old`. No such place, an empty slot or an `old` of
    0 leave no `pct` ("+6.1 upgrade"). Its nil gain (cannot be worn now,
    not gear, lighter armor while its Armor type is Class type) makes the
    result unusable with no reason (no line, no arrow), except for a later
    level: the place it gains most at. Any answer's second result true
    (loading) makes it `pending`: no `delta` or `score`, not cached, and
    `Gear.RankChoices` gives no pick (`Gear.QuestPick` caches none);
    `OnChanged` or `GET_ITEM_INFO_RECEIVED` redo gear advice. A `GetGain`
    that errors or answers another kind of value keeps Polestar's numbers
    for that item. `Gear.IsUpgrade` needs a gain of `Gear.FLB_GAIN` (0.05:
    it reads 0.0 at one decimal), the bag arrows and auto-equip's slot follow
    it, and the tooltip shows `Gear.PointsText` ("+6.1 (+8%) upgrade", "+3.0
    upgrade (empty slot)"); the guide's reward pick shows the points too.
  - `ScoreItem(link, offHand)` is `Gear.ScoreItem` (nil while it loads).
  - An item link is passed as it is (its random suffix counts); a bare
    `item:<id>` (reward lists, `Gear.QuestPick`) as the ID.
  - `Gear.ScoredFor` says "Scored by Forever Leveling BiS (Fury)" (short:
    "Scored by Forever Leveling BiS") while it answers with gains or weights.
- A spec or custom scale chosen in Stat weights, or gear.useFlbis off, keeps
  Polestar's own advice. `/polestar gear spec` says what of it is used. Tests:
  `gear_flbis::*`, on a stub in the shapes of its reference (none, version 1
  and no version, version 2, an answer still loading, Bear, answers that error
  or make no sense).

### Adjusted weights — Gear/Adjust.lua, UI/GearAdjust.lua

```lua
Polestar.Gear.Adjust.Set(class, spec, key, value[, level]) -> true | false, err   -- "class" | "stat" | "number"
Polestar.Gear.Adjust.Clear(class, spec, key) -> bool       -- one stat back to its default
Polestar.Gear.Adjust.Revert(class, spec) -> n               -- every change of the spec
Polestar.Gear.Adjust.Count(class, spec) -> n
Polestar.Gear.Adjust.Apply(weights, class, spec) -> weights -- the built-in weights with the changes on top
Polestar.Gear.Adjust.Rows(class, spec[, level]) -> { { key, value, default, edited }, ... }
Polestar.UI.ShowAdjust([spec])                              -- the window; /polestar gear adjust
```

- **What it is.** The player's own changes to a built-in spec's weights
  (#1529), for someone who weighs one stat differently and wants to keep the
  rest. A custom Pawn scale (`Gear.Scales`, Pawn.lua) replaces the whole
  table at every level; an adjustment changes only the stats it names.
- **Kept as a share of the default.** `PolestarDB.gearAdjust[CLASS][spec][stat]`
  is `{ x = value / default }`, so it follows any later update to the defaults
  (`Gear.WeightsFor`). A stat the spec does not weigh (default 0) is kept as the
  value typed, `{ v = value }`. Typing the default clears the change. Like the
  Pawn scales it lives outside the settings, so a settings reset leaves it;
  Revert to default clears it.
- **Where it applies.** `resolveSpec` (Gear.lua) applies it on top of the
  band in use, for a chosen or detected spec, never to a custom scale.
  `GetWeightsInfo().adjusted` is how many stats are changed, and
  `GetSpec()`'s label reads "Arms (adjusted)", which the tooltip line shows.
  The Stat weights dropdown marks the adjusted specs the same way.
- **The window.** Options > Questing > Rewards & gear > **Adjust weights**
  (`UI.ShowAdjust`) opens on the spec in use (with a custom scale in use, the
  one the talents point to; a note says the changes wait for a built-in spec).
  A menu switches spec. Each stat the spec weighs, or the player added, is a
  line with a box. A changed line carries the Row Rule's 6px accent dot
  before its name (docs/DESIGN.md; the name keeps the text colour and its
  room) and a reset button whose tooltip gives the default. A box remembers
  the stat it was focused on: when the lines change while it is being typed
  in (another spec, a stat added above it), its number goes to that stat
  first. Revert's first click stays armed through a relist of the same spec
  (a `GEAR_UPDATED`).
  **Add a stat** weighs one the spec leaves out (at 1). **Revert to default**
  shows only when something is changed and asks for a second click
  (`W.Confirm`).

## Maps — the world map

Each feature is a setting on the Map page (Rares, travel & zones), and none of
them makes a frame or loads data until it's on. The icon layers (dungeon
entrances, flight masters `maps.taxiPins`, docks `maps.dockPins`, inns
`maps.innPins`, NPC services `maps.servicePins`, and `maps.travelMinimap` for
the minimap) default to off. The
flight timer and the instance tracker are set under Quality of Life.

- Spawn markers for your quests (`mobMarkers.*`, on for a new install and off
  for a profile from before them, migration `mobMarkersOff`;
  `Maps/MobMarkers.lua`, rohkin's Mob Markers, #1129; settings on the Map pins
  page's Pins tab): a skull on its medallion at every spawn of the mobs and
  objects the quests shown need (the quest log's open quests, only the guide
  step's with `mobMarkers.stepOnly`), on the world map's zone views and the minimap (never on a continent or the world: `Compat.IsWideMap`); skull
  colour per quest, a ring per mob (`Media/Map/mob-ring16/32/64`, from
  `tools/media/map.js`), the pickup bag for an object. Data: the Codex's quest
  objectives, an item's drops and giving objects, and their spawns (world yards
  by `Compat.MapToWorld`); finished objectives from the quest log, matched by
  name. A legend on the world map lists the quests and mobs there (clicks from
  `GLOBAL_MOUSE_DOWN/UP`, registered only while it shows; hidden rows per
  character in `PolestarCharDB.mobMarkersHidden`, pruned on hand-in). Size and
  opacity follow the Icons tab. Off, nothing is built and no driver runs;
  `/polestar spawns` reports what was found, `/polestar spawns preview` marks
  20 of the shown zone's quests (a test view).

- NPC services (`maps.servicePins`, off; `Maps/Services.lua`): one pin per
  friendly NPC spawn, with all its services in the tooltip and click-to-navigate.
  The layer's `minMapType = UIMapType.Zone` hides it on world and continent
  maps, while keeping zone, city and minimap icons. Vendors use the native
  Banker tracking bag; bankers use the native treasure chest icon.
  `Maps/ServiceClusters.lua` groups service points belonging to the same
  detail map, only while an outdoor region in the existing zone-level catalog
  is viewed. Map parentage and the native click lookup `GetMapInfoAtPosition`,
  rather than `IsCityMap`, cover cities and other areas with a detail map,
  including cities registered as siblings of their region. The catalog keeps
  detail views individual even when opened directly, without visiting a region.
  Groups use up to three native icons; totals stay in the tooltip, with no map badge. The area's own map,
  services outside detail areas and minimap pins stay individual. Clicking a
  group opens the existing widget menu: category, then NPCs with their original
  coordinates (ten per page). Choosing an NPC sets a waypoint at its exact
  spawn; it does not change the viewed map. Native clicks on the city/area
  still open its detail map. Map/zoom/filter changes close the menu, while
  unrelated layer updates leave it open. The map's right click passes through.
  `maps.serviceFilters` selects the 11 categories (class trainers and mailboxes
  on, the rest opt-in); flight masters and inns are not among them, and an NPC
  with either role is left to the travel layers (`maps.taxiPins`,
  `maps.innPins`) so nothing is drawn twice. `maps.serviceMinimap` opts
  into minimap icons. Both tracking menus have a Polestar service submenu;
  the same settings live under Map > Rares, travel & zones > NPC services. Class trainers
  are restricted to the character's class. A repair vendor has one icon, using
  the first enabled category it offers, and remains a vendor when repair is off.
  `Maps/ServiceData.lua` reads the bundled Codex role index and mailbox objects,
  separately from NPC IDs. QuestieDB facts are imported only at build time;
  no external database addon is needed during play. The data importer keeps
  mailbox roles and friendly sides from faction templates; faction ID zero
  means both sides, matching Questie's mailbox lists. Unknown nonzero templates
  and templates hostile to both sides are omitted. The Codex retains the
  titles of service NPCs only (no other NPC carries one, to keep the pack
  small) and every service/mailbox spawn (`pts` and `more`), without
  clustering or caps. English trainer titles supplement class roles; displayed
  names remain localized. Repeated mailbox
  observations within 10 world yards share one icon at an original point;
  the other physical mailboxes keep their own pins. Codex spawn frame tags
  are retained for coordinate projection and navigation. Optional escaped
  `t<title>` NPC, `m<faction>` mailbox and `i<instance>` object tails (the
  instance an object lies in: the pick-up guides leave out a prerequisite that
  uses one) extend the packed records; older readers skip these comma-free
  fields, and older packs stay readable.
  Reads run in batches of 100 outside combat, the first time the world map
  opens with the layer on (at once when its minimap icons are on), never at
  login, so the Codex stays unloaded until then; filters reuse the records
  (slim copies of the friendly ones: id, name, title, side, roles, spawns),
  and a Codex/name-pack load invalidates them. Missing data
  produces an explanatory message and is retried when the dependency loads.

- Unexplored areas (`maps.reveal`: `off` | `on` | `tint`, `Maps/Reveal.lua`):
  textures on one frame of Polestar's on each map frame's canvas (the world
  map, and the battlefield map once Blizzard loads it), watched through
  MapCanvas (Nav) once the setting is first on, faded with the map's global
  alpha (the battlefield map's opacity).
  `ZoneArt.FullOverlays` returns the overlay table only when it was built for
  the art the client shows (art ID and tile size). `Maps.UnexploredOverlays`
  subtracts the client's explored list (`GetExploredMapTextures`, matched on
  offset and size, since it returns no overlay IDs). An explored overlay is
  always left to Blizzard, so `isShownByMouseOver` overlays stay hover-only.
  The tiles are split by `ZoneArt.EachOverlayTile`, as
  `MapExplorationDataProvider` splits them, onto one frame at the exploration
  pin frame level. `tint` multiplies them by the Theme token `mapUnexplored`.
  The tiles are painted again as the map opens or changes, on
  `MAP_EXPLORATION_UPDATED` and on theme changes.
- Coordinates: the world map's info bar shows the player and the cursor
  (`maps.coords`, `Maps/WorldMap.lua`). `maps.minimapCoords` adds a readout at
  the bottom of the minimap (`Maps/Coords.lua`, 5 Hz, repainted only when the
  tenth changes; standing still (`Compat.PlayerSpot`), not read again). Both use `Maps.FormatCoords`.
- Minimap button (`maps.minimapButton`, on by default for every account;
  turning it off stores `false`, so it stays off; `undoMinimapButtonKept` in
  `Maps/Maps.lua` clears, once, the `false` the 0.3.6 test builds stored with
  `PolestarDB.minimapButtonKept`; `Maps/MinimapButton.lua`):
  click hides or shows all of Polestar (`Polestar.ToggleHidden`, see "Hiding
  Polestar"; while hidden its icon is dimmed, `Maps.PaintHidden`, and its
  tooltip, `Maps.ButtonTip`, says a click shows it), right-click opens
  `Maps.ShowMenu` (Guide window, ticked while the window shows, `GuideShown()`,
  fires `TOGGLE_FRAME`; Hide arrow or Show arrow, `nav.arrow`; Hide Polestar
  or Show Polestar; Keep the arrow when hidden, ticked when on; then Guides, Lookup,
  Options, Report a problem, which bring a hidden Polestar back and fire the
  existing event), a drag moves it
  around the minimap's edge and saves `maps.minimapButtonAngle` (degrees, 0 =
  east). A square minimap (`GetMinimapShape`) puts it on the square's edge,
  and a resized one (`OnSizeChanged`) moves it to the new edge.
  Minimap button collectors gather it like any addon's (a `Button` named
  `PolestarMinimapButton`, a `Minimap` child, its icon at `.Icon`). Once one
  has reparented it or anchored it elsewhere (`ours()`: parent and last
  anchor no longer what `place()` set), neither a drag nor a resize moves
  it back to the edge; clicks work as before.
  Its look (Settings > Buttons): `maps.minimapButtonSize` (32px) and
  `maps.minimapButtonIcon` (`logo`, or the `emblem` glyph in the accent or
  white), painted by `Maps.PaintMinimapButton` on the face
  `Maps.MinimapButtonFace` builds (the preview draws one of its own).
  No frame exists until the setting is first on. The addon
  compartment (clients with `AddonCompartmentFrame`) gets the same through
  the .toc's `AddonCompartmentFunc*` globals (`Polestar_OnAddonCompartment*`):
  click hides or shows Polestar, right-click opens the menu, hover the tooltip.
- Zone level ranges (`maps.zoneLevels`): labels on continent maps, and the
  hovered zone's range in the info bar. The ranges come from `forge data maps build`
  (`tools/lib/maps/zonelevels.js`). Forever-only zones (maps with Forever
  frames and no Era frames in `map-frames.json`) are held to the sparse
  thresholds, because every source records them thinly.
- Dungeon entrances (`maps.dungeonPins`, `Maps/Dungeons.lua`): a Pins layer
  `maps.dungeons` built from the Codex pack's instances, since `dungeons.json`
  isn't licence-clean and the core ships no entrances. The Codex is loaded the
  first time the world map opens with the setting on, or the layer is built
  on `CODEX_LOADED`. A click opens the dungeon's page in the hub
  (`Polestar.Dungeons.Open(key)`); with the Dungeons module off, or on
  Shift-click, it sets a Nav waypoint.

## QoL — quality-of-life helpers

### Targeting fallbacks

The Target button, the step key and a folded target list can try NPC goals and
While you're here mobs in one press. `Buttons.MarkedMacro(list, first, kindOf,
ping)` builds their macro: one block of names (`Buttons.TargetMacro`) with the
ping (`ping` is `Buttons.PingLine()` for a right click's macro; for the left
click's `Buttons.QuestPingLine()`: the ping with "Ping what they target",
`qol.pingTarget`, off by default, and never from a raid member without lead or
assist; else nil), then the mark of the first name's kind, or, when the names the macro holds
are of both kinds, both kinds' lines (`Buttons.MixedMarkLines`):
`/tm [@target,harm,nodead]` with the mob's icon, then `/tm [@target,noharm,nodead]`
with the NPC's. They never both match, so a fallback mob gets the mob's icon and
a friendly fallback NPC the NPC's (#2152); a neutral NPC that can be attacked
gets the mob's. Both kinds are pinged on a right click, as on a single name. Keeping one block
keeps a mixed list within the macro's 255 bytes as often as a list of one kind.

The target button, its rows and the step key set both macros as secure
attributes (`Buttons.SetMacros`: `type`/`macrotext` for the left click,
`type2`/`macrotext2` for the right, which is the same names and mark with the
ping line between them), so both work in a fight; a right-click binding exists
for the two keys (`CLICK PolestarTargetButton:RightButton`, `CLICK
PolestarStepButton:RightButton`; "Target and ping" and "Step button and ping",
rows of Questing > Buttons > Targeting under Ping what they target). `Buttons.WireCycle` cycles a living target's
name for either button (`macrotext2` on a right click). Every secure button of
Polestar's registers for the left and the right button only: the game's ping
key can be a mouse button, and any other button pressed over one used to fire
its click, its PreClick/PostClick hooks and their calls (#4252).

After a press, the icon cycle (`Buttons.AdvanceMark`) uses the kind of the name
the press acquired (`Buttons.AcquiredIndex`: the target's readable name against
the button's applied list), so a fallback advances its own kind's cycle; a step
change queued in combat while the old secure macro still runs does not change
it. A missing, secret or unmatched name falls back to the applied first name's
kind.

In a fight the macro leaves a living target alone (clearing it cuts melee
swings and Auto Shot), so a press that finds none of its names keeps the unit
the player had, and the `/tm` line marks it (#2968: the skull on a Harvest
Sentry); the skull stays. The mark is the secure macro's own `/tm` line: no
Polestar code calls `SetRaidTarget`, which the game forbids to addon code in
more cases than combat lockdown (#4201, #4449: `InCombatLockdown()` was false
on a press that still drew ADDON_ACTION_FORBIDDEN). The put-back that did
(`Buttons.NoteMark`, `Buttons.UndoStrayMark`) is gone. The addon-test stub
counts every `SetRaidTarget` call from addon Lua in `q.forbidden`.

### Pressing again moves on

Every target macro opens with `/cleartarget [nocombat][dead]`, so a
hand-clicked mob, the quest giver just turned in to or a corpse in a fight
cannot stop the chain. The client's
`/targetexact` moves on to the next unit of a name only while the target
already has that name, so the clear alone made every press out of combat take
the nearest one again, tagged or not. The Target button, the step key, the
target list's rows and the guide's clickable names keep the macro they applied
(`Buttons.SetPress`), and `Buttons.WireCycle` hooks their `PreClick`: out of
combat, when the target is a living unit whose readable name is one of theirs
(`Buttons.CycleIndex`), the press runs the same macro from that name without
the clear (`TargetMacro`'s `keep`), so it takes the next one of that name;
the corpse lines, the other names, the ping and the mark stay. A corpse, a
unit of another name or no target keeps the clear. `PostClick` puts the
applied macro back. In a fight nothing changes: the attribute cannot, and the
clear is `[nocombat][dead]` anyway (a living target stays). A row's mark kind
for that press comes from the macro it ran (`pressedKind`, `pressedMixed`).

### Clickable objectives

`qol.guideNameTarget` is off by default. Enabling it adds targeting to clicks
on objective rows, NPC headings and While you're here lines. Marking uses
the existing `qol.markTarget`, `qol.markMob` and `qol.markNpc` settings,
including their shared icon cycle. Opt-in is a product decision:
existing navigation clicks should not unexpectedly replace the player's
target. The default can be changed independently of the targeting code.
`QoL.Buttons.GuideNameMacro` resolves one NPC belonging to that
goal, never a collect item's name or another objective, then delegates to
`Buttons.TargetMacro({ name }, 1, Buttons.MarkLine(kind))`. Kill and collect
goals use the mob icon; NPC verbs and headings use the NPC icon. The shared
name validation and literal macro commands are the same as the Target
button's, and the result must fit within 255 bytes. It clears the previous
target and dead matches before optional marking. For a collect with two
named sources, it uses the primary source; the hover tooltip identifies
that NPC. The client determines
targeting range and marker permission. An exact-name search can select a
nearer corpse instead of a living namesake; clearing that corpse does not
make the macro search farther.

The command sequence is checked against Forever 1.60.1 (70450):
[exact targeting and clearing](https://github.com/Gethe/wow-ui-source/blob/172a387e3ab85b26e6640d3058d5ec1e6ccd4c63/Interface/AddOns/Blizzard_ChatFrameBase/Shared/SlashCommands.lua#L489),
and [marker commands](https://github.com/Gethe/wow-ui-source/blob/172a387e3ab85b26e6640d3058d5ec1e6ccd4c63/Interface/AddOns/Blizzard_ChatFrameBase/Shared/SlashCommands.lua#L1451).

`UI/NameTargets.lua` pools secure buttons over objective rows, NPC heading
text and targetable While you're here lines, independently of the guide's
frame tree. Absolute UIParent positions follow the guide's layout,
animation and dragging. A secure visibility driver hides the buttons
in combat; no protected attributes or geometry change under lockdown, and a
combat reload defers button creation. The normal guide remains interactive.
After combat the buttons use the latest displayed goals. Left clicks retain
arrow navigation. The quest's right-click menu, middle-click to show it in
the quest log, non-quest completion and adjacent controls keep working.
A left-click that finds no living target reports the NPC name through
`UIErrorsFrame` (chat fallback), before navigation can reuse the button.
The overlay sets `type1`, so a Shift-, Ctrl- or Alt-click runs no macro: it
is only the ordinary row click, with no report and no mark-cycle advance.

### Items on guide rows (`UI/RowItems.lua`)

A goal row that names an item (#4991) wears the item's own icon in place of
its verb's glyph (`GF.GoalIcon` asks `RowItems.Art`), in every guide: a Use
row the item it uses, a collect row the item it collects (the collect
standing for an item-started quest, `starterOf`, included), and the accept
of a quest an item starts (`starter`) that item. The icon is desaturated and
at 45% alpha while `Compat.GetItemCount` finds none in the bags, and an open
Use row says "Not in your bags" first on its line under it
(`RowItems.Missing`); a bag change that brings or takes a Use row's item
repaints the card (`BAG_UPDATE_DELAYED`). `RowItems.Dress(row, goal, live)` puts a plain
hit area (`row.ItemHit`, a child of the row) over `row.Icon`: hovering it
shows the game's item tooltip (`W.ItemTip`) with "Not in your bags", "Click
to use it." or the Shift-click line; a modified click is the bags' own
(`W.ItemClick`: Shift links it); the right and middle buttons and any click
with nothing to use are the row's own `OnClick`; a left click on a Use or
accept icon whose item is missing does nothing. A Shift-click on the row's
text links the item instead of the quest when the row's subject is the item
(`RowItems.NameClick`, before `ns.QuestRowClick`). The guide window's goal
rows (compact mode included) and Atlas's Optional card rows dress
themselves; the name targets' row overlay lists the hit area among the
row's controls, so it wins hit testing.

Using the item is a click on a secure item button (`type1` `item`, `item1`
`item:<id>`, so only an unmodified left click acts; `PolestarRowItem<n>`,
pooled) made, changed and placed only out of combat, in UIParent's own
coordinates, never anchored to the guide's frames, as the name targets' are.
Out of combat a button covers an icon only while the pointer is on it: the
hit area's `OnEnter` places one, the button's own `OnLeave` lets it go, so nothing runs
while the window merely shows. `PLAYER_REGEN_DISABLED` (before the lockdown)
covers every usable icon in sight of the live window, unless `ui.combat` is
`hide`; those stay through the fight. The guide repaints and moves freely
meanwhile, so a watch (every 0.1 s, only in a fight with a button up)
compares each button's icon with what it was placed for: one whose row now
names another goal, or whose icon moved or hid, is covered by a plain frame
that hands its clicks and hover to the row under the pointer, so a stale
button never uses the old item. `PLAYER_REGEN_ENABLED` lets every button go.
A row that appears in a fight gets its button after it. The gamepad's focus
mode redirects A on such a row to `PolestarRowItemPad`, a button of its own
that is never shown (`RowItems.PadButton`; not with the game's gamepad
interface).

### Target list

The target button (`QoL/Buttons.lua`) shows its names (`Buttons.TargetNames`)
as rows beside it: up to `TL.MAX` (8) secure buttons,
`PolestarTargetRow1..8`, made in the button's secure apply as a list first
needs them (out of combat, so a player in Simple mode or with short lists
never carries the rest), of which `qol.targetRows` (default 5) show. The list
has no on/off of its own: it goes with `qol.targetButton` (Fitz on #1704), so
a player with the target button on gets it and one with it off has neither
until turning it on (the Install's Targeting page or Settings > Questing >
Buttons > Targeting). The list's sizes and state live on one table (`TL`) and
its rows and mark in a `do` block of their own, as `Buttons.lua` is at Lua's
limit of 200 locals.
Where they stand follows the Buttons page (`TL.side`): in a column
(`buttons.layout`) beside the target button on its name's side
(`qol.buttonTextSide`, left or else right), the first row level with its top;
in a row under it, reaching away from the quest item button; the gap is the
set's spacing (`buttons.spacing`). With `buttons.listUp` (Target list upward,
off by default, #2590: `TL.up`) the rows go up instead: beside the button the
first row level with its bottom, in a row over it; the rare button then keeps
its slot. `Buttons.ListRect(n)` gives the rows' box
from the target button's centre, `Buttons.Offsets(n)` moves the rare button
along the set to clear it, `place()` adds it to the holder's clamp and
Unlock mode to the quest buttons' box (`Buttons.ListRows`), and
`Buttons.PlaceList` anchors the mark and the rows to the target button.
While they show, the button itself is hidden (its `CLICK PolestarTargetButton`
binding still runs its macro, like the step key's) and `PolestarTargetAnchor`,
a small insecure Polestar mark in its slot (at most the target button's size),
is the set's drag handle and on a right-click opens Settings > Questing >
Buttons, where Targeting is (`SHOW_OPTIONS "targeting"`, also `/polestar
options targeting`). The rows are the button's names, so on a step
with no mob they are its NPC goals' NPCs, and the While you're here rows' mobs
follow the step's own (before a far NPC, after a near one, #1623). Each row's
macro is `Buttons.TargetMacro({ name }, 1, Buttons.MarkLine(kind))` with its
own name's kind (`targetKind`), as the button's: a skull on a mob and a star on
an NPC with `qol.markTarget` (on by default, #2036), the ping with
`qol.pingTarget` (off by default, `Buttons.QuestPingLine`); its right click runs the
same with the ping always (`macrotext2`); a
release advances that kind's mark (`r.kind`).
A row's name wears its kind's colour as the simple button's plate has it
(`Buttons.TargetLook`: success for an NPC, quest for an elite, rare or boss,
danger for a mob; `r.looks`, set with the macro and read at each paint, so a
mob seen to be elite turns gold at once), and its count turns success once
complete (`paintTones`). With the list on, `qol.targetPlate` has nothing to
paint (the button is hidden), so Questing > Buttons > Targeting greys it out
unless `qol.targetSimple`.
The rows and the mark take the Buttons page's look as the buttons do
(`paintLook`, on every `buttons.*` change and as a fight starts or ends): the
ground (`buttons.backing`, `backingColor`), the edge through `paintBorder`
(`buttons.border`, `borderColor`, `borderSize`, `hoverColor`), the hover
wash, the opacity (`buttons.idleAlpha`, `alpha`), then the skin's
`actionButton` hook with kinds `targetRow` (parts `ground`, `icon` the
portrait, `highlight`, `label` the name, `count`, `note`, `crosshair`, `wash`,
`flash`, and a tile's `bar` and `badge`) and `targetMark` (`ground`, `icon`,
`highlight`, `label`). A row
with one close keeps a green edge (at least 2 px, the border's thickness when
thicker) with the border off too. The settings' previews (the Buttons page's
set, Install's Targeting page) draw the list with the same code on plain
frames: `Buttons.NewListFaces(parent, n)` and
`Buttons.PaintListFaces(faces, targetFace, entries[, side])`, never a secure
template.
The list's look is `qol.targetListStyle` (`TL.STYLES`): `full` (the rows
above), `slim` (150 by 20, an 18 px face, name and count, the item line only
in the tooltip), `names` (slim with no face: `noFace` hides the face,
crosshair and model; the green wash and edge still mark one close), and two
portrait looks, `column` and `strip` (32 px tiles, stacked or side by side;
`ListRect` and `PlaceList` lay a strip out across, so in a column layout it
does not push the rare button down). A tile shows the face alone with how many
are left (`leftText`: none once done or for a goal of one) on a badge, a bar
along its foot in its kind's colour (green while close), the green wash and
flash over the face, and a finished goal's face and crosshair greyed, with no
green while its mob is close (`TL.tileDone`; the model is dimmed by a dark
texture, as a `PlayerModel` cannot be desaturated). The count, bar, badge,
dimming and a tile's wash and flash sit on `r.Over`, a plain child frame two
levels above the row, since the model (a child frame) draws above the row's
own regions. A tile's name and full count are in its tooltip; with
`qol.targetCloseName` (on by default) the close one's name stands beside a
column's tile, away from the button, or under a strip's (over it when the
strip stands over a row of buttons with `buttons.listUp`, from `r.psUp`; not
for a finished goal, which needs no finding). A row's size is secure, so
`PlaceList` stamps the style on each row with its size (`r.psStyle`,
`r.psSide`, `r.psUp`) and `TL.layout` lays out the regions for that stamped
style, not the setting: a style changed in a fight waits for its end as a
whole, while counts and the close name, plain regions, keep following.
`qol.targetPortraits` chooses the faces in every style but `names`: `model`
(default: the creature's model once the client has it, `paintModel`) or
`flat`, which never draws a model: the game's flat portrait
(`SetPortraitTexture`) of a unit of that name once one is close (the target or
a nameplate), drawn once per name onto a texture of its own (`r.Flat`) and
kept while the row names it (`r.flatOf`), through switches to 3D or names
only; before that the verb's glyph (`Buttons.TargetLook`, `r.face == "icon"`)
with no crosshair behind it, in the kind's colour or green while close. A
change of either setting, or of a whole profile, repaints the faces
(`TL.paintFacesSoon`).
Names, macros and visibility change only with the button's own secure apply,
so in combat the rows keep the last list until `PLAYER_REGEN_ENABLED`.
`Buttons.TargetInfo` gives each name's creature id, the collect item and its
drop chance (`QuestDB.GetObjectiveMobs`'s second value, `GetItemDroppers`);
a full row shows the item, its tooltip (in every style) the chance too. A
row's count ("3/8") is
its first goal's `progress` of kind `count`; it is plain text, repainted on
every refresh outside the signature, so it follows kills and loot in combat.
The face is plain textures and a `PlayerModel`, so it changes in combat: the
creature's model by id (`SetCreature`, portrait zoom) over a crosshair. `SetCreature`
draws only a creature in the client's cache and is not retried by the client,
so the row calls it once `Compat.CreatureCached` says the client has it; until
then (the faces repaint each second while one waits, for 30 s; after that only
when one is close) the model stays hidden and a close mob's own portrait
(`SetPortraitTexture`) shows, else the crosshair alone; the same without an
id. The model is kept while hidden (`SetKeepModelOnHide`), as a hidden model
otherwise drops what it drew. The crosshair is green, and
the row gets a faint green wash, while a living mob of that name is close (the
target or a nameplate unit; secret values are passed over; `UNIT_HEALTH`
catches one dying), else danger for a mob and textDim for an NPC. A left-click
on the mark folds the list
(`QoL.State().targetFolded`, per character; applied with the rows, so in a
fight it waits, and the mark's tooltip says so while `target.rowsFolded`
differs): row 1 then runs the whole list's macro, like the button,
keeps the names that macro holds (`r.names`) and shows the first of them that
is close, else the first, repainting its text and face in combat. A macro
holds only about four names, so the first of the whole list that comes close
(`target.foldFirst`) is put first in a new macro: out of combat a frame later
(`QoL.Coalesce`, never from inside a secure run), in a fight once it ends. The
button itself keeps the list's order; `qol.targetSimple` (off by default)
hides the rows and brings back the cycle on each click. In Quick Keybind Mode
the mark stands in for the hidden button: it joins the mode (`QuickBind.Add`
with `command = "CLICK PolestarTargetButton:LeftButton"`), so hovering it
binds the button's key; with no names it shows dimmed with the binding's name
on its `Label` until the window closes. Hiding Polestar hides the rows and the
mark with the button (`Buttons.Shown`): the mark at once, the rows out of
combat. A row's model takes the id the list holds for its name (the arrow's
goal's, when two goals share the name). The button joins only with
`qol.targetSimple`. The rows do not join: their clicks are not bindings. A
drag on the mark or a row moves the set (`holder`), never the bag button's own
spot. In a fight only the mark drags, and it drags a plain outline of the
set's clamp box (`holder.psDragInsets`), since the secure buttons anchored to
the holder make it protected; the release saves `buttonPos`, and `placeNow`
runs through `QoL.Secure` once the fight ends.

### Quest reward marks — QoL, reads Gear

One system marks the client's reward choices: `QoL/Rewards.lua`. Gear only
judges items (`Gear.IsUpgrade(link) -> upgrade, delta, pct`) and ranks
choices for the guide's own reward pick (`Gear.RankChoices`, used by
`Gear/Picks.lua`); it draws nothing on the reward panel.

```lua
Polestar.QoL.Rewards.ReadChoices(fromLog) -> { { index, link, itemID, count, value, upgrade, delta } }, complete, priced
Polestar.QoL.Rewards.Rank(choices) -> { index, ... } (best first), "upgrade" | "value"
Polestar.QoL.Rewards.Mark() -> true | false | nil   -- draw the marks; whether the best was marked (nil: no best)
Polestar.QoL.Rewards.best, .reason                -- auto-pick's settled answer on QUEST_COMPLETE
```

- **Best** = the largest Gear upgrade (delta > 0, Gear enabled); with none,
  the highest vendor value (sell price × stack). Auto-pick
  (`qol.rewardAutoPick`, Shift suppresses, never when the quest costs money)
  takes it; the marks frame it.
- **Marks** (`qol.rewardHighlight`), on each `type == "choice"` button of
  `QuestInfoFrame.rewardsFrame.RewardButtons`, anchored to its `Icon`:
  `qol-upgrade` (success) on every upgrade in the icon's top-left corner,
  `qol-coin` (accent) in its top-right corner on the most valuable of two or
  more choices (every price known; ties all), a 2px accent frame with a shade keyline around
  the best of two or more. Drawn after `QuestInfo_Display` (detail, reward and
  quest-log pages), and redrawn on `GET_ITEM_INFO_RECEIVED`, `GEAR_UPDATED`
  and the setting; cleared on `QUEST_FINISHED`. An uncached choice is judged
  from its item ID; the best waits for complete data (or auto-pick's answer).
- **Tooltips**: the client's `SetQuestItem` / `SetQuestLogItem` run the item
  post-calls, so Gear's comparison line ("+12% upgrade · Head") shows on a
  hovered choice through `Polestar.Hooks`. Gear's "Best pick" line
  (`gear.pickTooltip`) appears only when its pick is an upgrade, so it never
  contradicts the coin. `gear.rewards` is the guide window's pick line only.
- **What the arrows were scored for** (#2035): with an upgrade arrow drawn, a
  line at the right of the panel's Rewards heading (`rewardsFrame.Header`):
  the arrow (success) and `Gear.ScoredFor(true)` ("Scored for Arcane") in the
  look's small font and the panel's own text colour (its `ItemChooseText`'s,
  the quest material's), cut to the room the heading leaves. Its tooltip is
  the full `Gear.ScoredFor()` and what a click does; a click runs
  `Gear.ShowWeightsSetting`. A panel without the heading (the map's quest
  details) has none.
- **Another addon's quest dialog** (Polestar: UI's) draws its own marks from
  `ReadChoices(false)` and `Rank` while `QuestFrame` stays hidden: `Mark`
  draws only on the stock panel, and auto-pick runs on `QUEST_COMPLETE`
  whichever window shows the choices. `Rank`'s best is only to be trusted
  when `ReadChoices` says `complete`. With `qol.rewardHighlight` on (the
  default) and the stock panel hidden, `Mark()` returns nil, so every
  `QUEST_COMPLETE` with two or more choices also prints "Best reward: …"
  to chat. `ReadChoices` and `Rank` don't check `Polestar.Hidden()`; only
  the marks (`Mark`) and that chat line do, so that window checks it
  itself and redraws on `POLESTAR_HIDDEN`.

### Gossip the step asks for — QoL/Gossip

`qol.stepGossip` (on; Questing → Quests → Faster questing), on `GOSSIP_SHOW` after the flight and bind
helpers, not with Shift held nor while the NPC has quest business (`QoL.HasQuestBusiness`). At the NPC
(`Compat.GetNpcID("npc")`, the goal's `npc` or a candidate's) of an open goal of the live step
(`Engine.GetLiveStep`, never a step looked at): a goal's `gossip` (`talk`, `vendor`, `train`) picks the
option with that `gossipOptionID`; else a `buy` or `vendor` goal picks the option whose icon is 132060
(VendorGossipIcon), a `train` goal 132058 (TrainerGossipIcon), never by text (`QoL.SelectGossip`). One
pick per gossip window (until `GOSSIP_CLOSED`). The talk goal then counts from the pick (`Own.talkAct`).
`Gossip.Wanted(options, npc)` is the pure choice.

### Binding at the guide's inn — QoL, asks the Engine

`QoL/Bind.lua`, behind `qol.autoBind` (Quality of Life → Travel →
Hearthstone; off by default, as it binds for the player). It does one thing:
while the active tab's current step has an open `sethome` goal, it binds the
Hearthstone at the innkeeper that goal names, and nowhere else.

```lua
Polestar.QoL.Bind.Wanted(npc) -> bool        -- an open sethome goal of the current step binds at npc (Engine.IsSethomeInnkeeper), and the character is not bound at that innkeeper's inn (Nav.BoundInn)
Polestar.QoL.Bind.BinderOption(options) -> option | nil  -- the gossip's bind option: icon or overrideIconID 132052 (BinderGossipIcon)
Polestar.QoL.Bind.OnGossip() -> bool         -- GOSSIP_SHOW (Toggles.lua: after the flight helper, before skipGossip): picked the bind option
```

- **Gossip.** At such an innkeeper, the bind option is picked by its icon,
  never its text (`QoL.SelectGossip`: by `gossipOptionID`, else
  `orderIndex`). Not with Shift held, and not while the gossip has a quest to
  pick up or hand in (`QoL.HasQuestBusiness`, which the flight helper shares):
  the quest automation goes first and the gossip shows again after it.
- **Confirmation.** Picking the option fires `CONFIRM_BINDER(areaName)`,
  registered only while the setting is on (`QoL.WhileOn`). While the
  innkeeper (`"npc"`, else the last gossip's NPC: the client may have closed
  the gossip) is still `Wanted`, whether the helper or the player picked the
  option, and Shift was held neither at that gossip nor now, it answers on
  the next frame (unless the interaction ended meanwhile:
  `IsValidNPCInteraction(Binder)`, the popup's own test) as the popup's
  Accept does
  (`C_PlayerInteractionManager.ConfirmationInteraction(Enum.PlayerInteractionType.Binder)`,
  then `ClearInteraction(Binder)`; Blizzard_StaticPopup_Game
  GameDialogDefs.lua) and closes the "CONFIRM_BINDER" popup one frame later
  (`QoL.ClosePopup`, as for summons; left to the player under the gamepad
  interface style). Answered inside the event, Forever's client drops the
  first bind at an innkeeper: the popup goes, the Hearthstone stays, and only
  a second visit binds. "Bound your Hearthstone to <area>." waits for the
  game's `HEARTHSTONE_BOUND` within 5 seconds of the answer. The Engine
  completes the goal from the bind as it does for one by hand
  (`HEARTHSTONE_BOUND`).

### The step key on the flight map — QoL/Flight, QoL/Buttons

```lua
Polestar.QoL.Flight.TakeSlot() -> slot, cost | nil   -- the marked node the step key flies to: map open, the window on the live step, the node reachable (TaxiNodeGetType), cost from TaxiNodeCost
Polestar.QoL.Flight.Take() -> bool                   -- the press: TakeTaxiNode(slot) when GetMoney covers the cost, else prints what it costs
Polestar.QoL.Flight.AutoTake() -> bool               -- qol.flightAutoTake: Take() as the map opens, once per open
Polestar.QoL.Flight.PauseHolds(option) -> bool       -- the taxi gossip option while the pause holds the automation (pause.automation): left to the player
```

- By default the flight is only taken by a press of the player's: while the
  flight map is open and its node is marked (`qol.flightHighlight`), the
  step key (`PolestarStepButton`) has no secure action and its PostClick
  takes the marked flight. Looking at another step than the live one, an
  unreachable node or no mark leaves the key to the step's own action.
- The one exception is `qol.flightAutoTake` (Travel → Flight masters, off
  by default, #1621, a child of `qol.flightHighlight`): on `TAXIMAP_OPENED`,
  after the mark, `Flight.AutoTake` presses for the player once per open
  (`Flight.Take`: the marked node, the live step, reachable, the cost
  covered, else the price printed). Shift held now or when a flight
  master's gossip opened leaves the map to the player; a replan while it is
  open never flies. Paused with `pause.automation` on, neither this nor
  `qol.flightAutoOpen` acts (see "Pause").
- `Flight.Highlight` fires `FLIGHT_MARK_CHANGED(slot | nil)` after every
  mark (the map opening, a replan while it is open) and on
  `TAXIMAP_CLOSED`; the buttons refresh on it.

### The step key's interact stage — QoL/Buttons

```lua
Polestar.QoL.Buttons.InteractStage(view?, raw?) -> "interact" | "accept" | "continue" | "complete" | nil
```

Behind `qol.stepInteract` (Questing → Buttons, off by default) and the
client's interact binding (`BINDING_NAME_INTERACTTARGET`), never with the
gamepad interface, and only while the window shows the live step. In a quest
window (`QUEST_DETAIL`, `QUEST_PROGRESS`, `QUEST_COMPLETE` until
`QUEST_FINISHED`, the quest by `GetQuestID`) of the live step's open accept
or turn-in, the stage is that window's button: accept, continue, or complete
(not while several rewards are on offer: the player picks). Else, while the
target is the live step's NPC (an open accept, turn-in, talk, train, vendor,
buy, sethome, getfp or learn goal's, by NPC id or name, not attackable, not a
player), "interact"; on the corpse of one of the step's mobs (a name the
target button would use), "interact" too, which loots. The keys bound to the
step key (`GetBindingKey("CLICK PolestarStepButton:LeftButton")`) are bound
over, owned by the step button: `SetOverrideBinding(..., "INTERACTTARGET")`
or `SetOverrideBindingClick` on `QuestFrameAcceptButton`,
`QuestFrameCompleteButton` or `QuestFrameCompleteQuestButton`; with no stage
`ClearOverrideBindings` gives the keys back. Every change goes through
`QoL.Secure`, so in a fight the keys keep what they did until it ends
(`PLAYER_REGEN_ENABLED` re-reads the stage: a mob killed in a fight is looted
by the press after it). Re-read on target, quest-window, binding and step
changes and `LOOT_CLOSED`.

### Quick Keybind Mode — QoL/QuickBind, QoL/Buttons, Nav/Prompts

```lua
Polestar.QoL.QuickBind.Add(button, { force?, enabled?, wanted?, icon?, command? })
Polestar.QoL.QuickBind.Hover(button) -> true when the mode took the hover
Polestar.QoL.QuickBind.Active() -> bool
```

The game's Quick Keybind Mode (`QuickKeybindFrame`, Blizzard_QuickKeybind;
opened from Options > Keybindings or an action bar addon's `/kb`) binds a key
to the button under the cursor. The game's own action buttons join it through
`QuickKeybindButtonTemplateMixin`, called from secure code; addon code calling
that mixin starts the window's `KeybindListener` tainted (its `ProcessInput`
runs `RunBinding("SCREENSHOT")`, protected). So Polestar's buttons join the
mode with code of their own, on the same signals and the same binding rules:
`EventRegistry` callbacks `QuickKeybindFrame.QuickKeybindModeEnabled` /
`...Disabled` open and close it; each registered button wears the mode's
highlight (atlas `UI-HUD-ActionBar-IconFrame-Mouseover`, 0.5 idle, 1
hovered, as `DoModeChange` and `QuickKeybindButtonOnEnter` set it; an accent
wash without the atlas). Hovering one (`Hover`, first thing in the button's
`OnEnter`, which then skips its own tooltip) lays a plain frame
(FULLSCREEN_DIALOG, above the window's DIALOG) over it that reads the
keyboard, mouse buttons and wheel, and shows `QuickKeybindTooltip` as the
mixin does (`GetBindingName`, `GetBindingKeyForAction`, `ESCAPE_TO_UNBIND` /
`NOT_BOUND` + `PRESS_KEY_TO_BIND`). A key there follows `ProcessInput`:
`GetConvertedKeyOrButton`, `IsKeyPressIgnoredForBinding` (a bare modifier),
`CreateKeyChordStringUsingMetaKeyState`, the action's keys cleared, the key
taken from what it ran (`KEY_UNBOUND_ERROR` / `PRIMARY_KEY_UNBOUND_ERROR`
in the window's line when that action is left without it), the new key bound
first and the old second key after it (`KEY_BOUND`); all in the action's
`C_KeyBindings.GetBindingContextForAction` context. Escape clears the first
key (`ClearActionPrimaryBinding`); left and right clicks bind nothing
(`QuickKeybindButtonOnClick`); the screenshot key takes one (`Screenshot()`).
Nothing saves: the window's Okay runs `SaveBindings(GetCurrentBindingSet())`
(its character-specific box picks the set), Cancel `LoadBindings`. The frame
consumes what it reads and never runs in a fight: `PLAYER_REGEN_DISABLED`
hides it.

`force` buttons (the quest item, Hearthstone, Target, rare and bag buttons;
each only while its option is on, `enabled`, and never while Polestar is
hidden, see "Hiding Polestar") show while the window is open
even when the guide hides them (`wanted`: a secure `type` attribute, the bag
button's `junk`), at 0.45 alpha, with `icon()` standing in for an item icon
and the binding's name as the label. A 0.2 s check while the window is open
re-shows one the guide hides and gives one the guide shows its own look
back (the label only while it is still the binding's name). Closing restores
the labels and hides those buttons through `QoL.Secure` (a fight holds
them, dimmed, until it ends). The travel button joins unforced (it is made
for a cast leg and bindable while it shows). The step key has no button on
screen; Options > Keybindings binds it.

### Breath warning — QoL/Breath

`qol.breathWarning` is off by default (Quality of Life → Travel → Death).
`QoL.WhileOn` registers the events while the setting is on. A draining
`MIRROR_TIMER_START` for `"BREATH"` supplies the current value in milliseconds
and a negative drain rate. A 0.25 s ticker checks the time to empty using
that value, the drain rate and elapsed time on the client clock.
`MIRROR_TIMER_PAUSE` freezes or resumes the countdown. With 10 seconds left,
and again with 4, the addon plays `SOUNDKIT.RAID_WARNING`, flashes the taskbar
(`FlashClientIcon`) and shows a pulsing red screen edge. The edge stays still
under `ui.reduceMotion`. Refill, `MIRROR_TIMER_STOP`, leaving the world or
turning the setting off clears the warning.

### A death in a dungeon — QoL/Death

At `PLAYER_DEAD` inside a dungeon or raid (`Compat.IsInInstance` "party" or
"raid"), the instance's map ID (`Compat.GetInstanceMapID`, GetInstanceInfo's
eighth value) is kept per character (`QoL.State().diedIn`) until the
character is alive again. Released outside it, the client answers for the
corpse on no map, so the death helper stands the instance's entrance in for
the corpse (`Death.EntranceOf(map)`: the Codex instance record with that
`map`, read while the Codex is loaded or Lookup is on, found once per
instance): the run is weighed against the Spirit Healer as for a corpse, the
arrow and the pin read "<dungeon> (your corpse is inside)" and the note "Run
back to <dungeon>, your corpse is inside: …".

### Quest-starting loot on the item button — QoL/QuestLoot

```lua
Polestar.QoL.QuestLoot.Current() -> itemID, questID | nil   -- the oldest starter waiting; nil with qol.questLoot off
Polestar.QoL.QuestLoot.Used(itemID)                        -- clicked on the button: passed over while it stays in the bags
Polestar.QoL.QuestLoot.Scan()                              -- read the bags now; fires QUEST_LOOT_CHANGED(itemID | nil) on a change
```

Behind `qol.questLoot` (on by default; Questing → Buttons → Action buttons,
under the quest item button, and on Quality of Life). A bag slot holds a
starter when the client says its item begins a quest that is not in the log
(`C_Container.GetContainerItemQuestInfo`: `questID`, `isActive`;
`QoL.Client.SlotStartsQuest`), or else the quest database names the quests
the item starts (`QuestDB.StartedBy`), and `QuestDB.CheckAvailable` (with
`lowLevel`) says this character can take that quest now: faction, race,
class, level, not done, not in the log, prerequisites. Race and class are
only known there, so `questLoot` is one of the settings that load the quest
database (`QuestDB.IsWanted`), and with it not loaded nothing is offered. An
item whose minimum level (`GetItemInfo`) is above the character's is passed
over. Scans run on the next frame after `BAG_UPDATE_DELAYED`,
`QUEST_ACCEPTED`, `QUEST_REMOVED`, `QUEST_TURNED_IN`, `PLAYER_LEVEL_UP`
(registered only while on, `QoL.WhileOn`) and `QUESTDB_LOADED`. Per
character (`QoL.State().questLoot`): `seen` numbers each starter the first
time a scan finds it, in bag order, and the lowest unread number is
`Current`; `used` holds the ones clicked on the button. Both drop an item once
it leaves the bags (`seen` also once its quest can no longer be taken).

The quest item button (QoL/Buttons `refresh`) shows the step's item
(`ChooseQuestItem`) first and `QuestLoot.Current()` only when that gives
none. A starter on the button glows: the theme's soft glow in the accent
behind it, pulsing unless `ui.reduceMotion`. The glow follows the item the
button holds (a texture, so it may change in combat), while the item itself
changes through `QoL.Secure` as before. A release on the button with a
starter on it (`PostClick`, not mid-drag) marks it used, so the next one
takes its place; the tooltip adds "You can take the quest this item starts.
Click to read it."

On an Enchanting guide's disenchanting step ("Disenchant green items until
20", QoL/DisenchantBag): with no step item, the button takes the first green
item in the bags while the step's way is Disenchant greens you have, before a
quest starter. It is a macro, `/cast Disenchant` then `/use <bag> <slot>`
(Disenchant's name in the client's language): the client's `/use` with a bag
and slot runs `C_Container.UseContainerItem`, which puts a spell waiting for
an item on that slot, as SecureActionButtonTemplate's own `target-bag` /
`target-slot` do after a spell. The icon is the item's; the tooltip is the bag
slot's with "Click to disenchant it.". The attributes change through
`QoL.Secure` like the item's; a loot or bag change picks again
(BAG_UPDATE_DELAYED, DISENCHANT_BAG_CHANGED), and the button's and the step
key's PreClick, out of combat only, check the slot still holds the item
(`DisenchantBag.Holds`) and take the next one otherwise. The step key casts the
same macro after the step's goals and the quest item.

```lua
DisenchantBag.Scan() -> { { bag, slot, item, link, name, icon, quality, level }, ... }  -- greens only, by item level
DisenchantBag.Eligible(bag, slot, rank) -> entry | nil, why   -- "quality" | "kind" | "level" | "quest" | "skill" |
                                                              -- "upgrade" | "better" | "pending"
DisenchantBag.Step(guide, s) -> { skill, auction, skip } | nil  -- `skill <Enchanting> N "<words>" either` + either tasks
DisenchantBag.Way(guideId, count) / SetWay(guideId, way)       -- "disenchant" | "auction" | "skip"; per character
DisenchantBag.Offer(view) -> entry | nil                       -- what the item button and the step key cast on
DisenchantBag.Macro(entry), DisenchantBag.Holds(entry)
```

An item counts when it is in the bags (worn slots are never read), uncommon
(green: never a blue or an epic), a weapon or armour, item level 5 or more, not a quest's and not
bound to a quest, within the Enchanting skill (Classic's per-item
requirement), and not rated an upgrade by the gear advice (`Gear.IsUpgrade`,
`Gear.FillsEmptySlot`); a soulbound one also not when it is better than what
is worn at all.

### Dungeon quests only — QoL/InstanceTrack

```lua
Polestar.QoL.InstanceTrack.Update()   -- read where the character is and apply (next frame after the events)
Polestar.QoL.InstanceTrack.Saved()    -- { key, watched = { questID, ... } } kept from before the instance, or nil
Polestar.Dungeons.ForMap(mapID) -> key | nil
Polestar.QuestDB.SetTracked(set | nil) ; Polestar.QuestDB.Tracked()
```

Behind `qol.instanceTrack` (on by default; Questing → Quests → Tooltips and
quest log, and on Quality of Life). Inside a dungeon or raid
(`Compat.IsInInstance` "party" or "raid") whose instance map
(`Compat.GetInstanceMapID`) a Dungeons summary carries (`Dungeons.ForMap`),
the instance's quests are its journal page's (`Dungeons.Quests(key)`). On
the way in, the game's watch list (`C_QuestLog.GetNumQuestWatches`,
`GetQuestIDForQuestWatchIndex`) is kept per character
(`QoL.State().instanceTrack`), every other quest's watch goes
(`C_QuestLog.RemoveQuestWatch`) and the instance's quests in the log are
watched (`C_QuestLog.AddQuestWatch`), once per instance and session: a
quest watched by hand inside stays. Polestar's quest markers follow
(`QuestDB.SetTracked(set)`: Quests/Tracker.lua builds objective and turn-in
markers for those quests only; available-quest markers, tooltips and
nameplates are untouched). Outside an instance, in a battleground, or with
the setting turned off, the kept list comes back exactly: every watch goes,
then the kept quests still in the log are watched again in their order, and
the record is cleared. The record is SavedVariables, so a /reload inside
keeps it and leaving still restores it; the restore waits until the quest
log has loaded (`C_QuestLog.GetNumQuestLogEntries` above 0) when the list
isn't empty. Inside an instance not named yet (the Codex refused in combat,
a hidden map) nothing changes; `PLAYER_REGEN_ENABLED` and `QUEST_LOG_UPDATE`
retry. An instance whose page lists no quests is left alone too. Events:
`PLAYER_ENTERING_WORLD`, `ZONE_CHANGED_NEW_AREA` (while on),
login, and the `qol.instanceTrack` and `dungeons.enabled` settings.

### Guide level on the XP bar — QoL/XPMark

```lua
Polestar.QoL.XPMark.Label(level, target, frac?) -> text | nil   -- pure: "Guide: 11" (the next level), "Guide: 14 (4 levels)", "Guide: 40% of this level", "Guide: 12 (40%)"; nil when target < level, or target = level without frac
Polestar.QoL.XPMark.Refresh()                            -- show, move or hide the mark now
Polestar.QoL.XPMark.frame                                -- the mark, once made
```

- **Target** (`qol.xpTargetMark`, on by default; Quality of Life >
  Trackers > Experience): `Engine.LevelTarget(level)`, the level the guide
  holds you to before it moves on. A whole level, or a point inside a later
  level, is the end of this level's bar: a 2px accent tick at the bar's
  right edge, standing 2px above and below it, with the label left of it in
  the accent colour (outlined `small` text). A point inside this level
  (`level 12.4` while level 12) moves the tick to that share of the bar,
  and again when the bar resizes. Nothing when the option is off, no guide
  is open, no `level` goal lies ahead, or you are at the maximum level.
- **The game's bar is only read.** The experience bar is the one of
  `StatusTrackingBarManager.barContainers` whose
  `bars[StatusTrackingBarInfo.BarsEnum.Experience]` is shown
  (Blizzard_StatusTrackingBar). The mark is Polestar's own frame made under
  that bar through `CreateFrameUnder`, spanning its `StatusBar` one level
  above its `OverlayFrame` (MEDIUM strata, like the bar's own text), so it
  fades, hides and resizes with the bar and its gamepad width. It takes no
  mouse: the bar's tooltip stays. No scripts, methods or hooks on the bar;
  no bar shown (another addon replaced or hid it, the maximum level): no
  mark, and no error. A bar that is shown but not visible (a whole-UI addon
  parents the game's bars to a hidden frame) counts as none: the refresh
  stops before `Engine.LevelTarget`, so an XP gain scans nothing for it.
- **Updates**, coalesced to the next frame (after the game's bar and the
  engine took the same event): `PLAYER_XP_UPDATE` and
  `PLAYER_ENTERING_WORLD` while the option is on (`QoL.WhileOn`),
  `PLAYER_LEVEL_UP` (its level: `UnitLevel` can lag the event), step
  changes (`QoL.OnStep`), the setting, and the theme's accent.
- **Pace against the route** (`Levels.Pace`, Core/Levels.lua): where the
  character stands, from the live step, against the guide's next level
  target (`Engine.LevelTarget`: level N, its step, and the fraction of a
  `level N.f` goal; the guide holds you at that step until you have it) or,
  with no `level` goal ahead in a leveling guide, its own end level (the
  `levels` top, where the next guide starts, at its last step shown), and
  what the steps up to there give (`Levels.ForGuide(id, p, live, step)`:
  their turn-ins' XP from the Codex, their kills and loot at the mobs'
  levels, from where the character is). A span's entries are kept, by the
  guide's table, the span and who the character is (level, class, race,
  faction), until a turn-in, a level or a guide change (`Levels.Invalidate`):
  the line is asked on every `PLAYER_XP_UPDATE`, and a kill's XP only reruns
  `Levels.Run` over them. Each step's own rows (its turn-ins' records, its
  kills' and loot's mobs, from the Codex) are kept per guide and class, race
  and faction until a guide, pack or Codex change, for the last 8 of them: a
  step change moves every span's start, and a new span only sums those rows
  (whether a quest is done is asked then). The guide
  window's XP row (`GF.PaceText(stats)`) always says one of: "On pace for
  level 14 by step 32" (on pace, ahead, or up to `GF.PACE_SLACK`, one
  level, short: Fitz, 0.3.6, players read a few bars short as being behind);
  "Behind by 1.2 levels: step 32 grinds to level 14 (~12m)" (a `level` goal
  ahead makes up the gap, said plainly); in the warning colour, "Behind by
  2.4 levels for level 24 by step 21: grind ~1h 10m before then" ("and no
  grind step ahead" without a rate). It never names a quest or a quest's
  level, and no step says what level its quest is (Fitz, #3438: players read
  "Level 38 quest: you're 35.7" as a warning on normal steps). Grinding time
  is the XP short over the QoL tracker's XP an hour. Nothing without the
  Codex (Lookup), at 60, or with no target (a guide that is not a leveling
  one with no `level` goal ahead), or with the Pace line switch off
  (`guideWindow.pace`, Guide window > Parts > Progress & pace; #2371,
  #2379: the row keeps the XP an hour), or the XP line's (`guideWindow.xpLine`,
  the same section, #3304: XP an hour, time to level and the pace all go,
  and under Atlas the level and percent; Boosted Rest keeps its line).
  Re-read with the XP row, on those switches and on `STEP_CHANGED`.

### Boosted Rest status — QoL/Rest

```lua
Polestar.QoL.Rest.Left() -> seconds | true | nil      -- Boosted Rest left; true: on without an end given; nil: off
Polestar.QoL.Rest.BagLeft() -> nil | 0 | seconds      -- Cozy Sleeping Bag: not carried, ready, cooldown left
Polestar.QoL.Rest.Parts() -> { text, ... }            -- its line under the XP row; one reused table; empty with the option off or nothing to say
Polestar.QoL.Rest.Refresh(force)                      -- read the aura and the bag again
-- message QOL_REST_UPDATED(changed): changed false for the minute redraws
```

- **What** (`qol.boostedRest`, on by default; Quality of Life > Trackers >
  Experience): the campfire's Boosted Rest (spell 1229451, the buff the
  Great Outdoors quests ask you to /sit for) and the Cozy Sleeping Bag
  (item 211527), on a short line of their own under the guide window's XP
  line (`GF.xp.Rest`; the row grows by `GF.XPROW.restH`), so the pace note
  that almost always shows never pushes them out of sight:
  "Boosted Rest: 42m" (minutes rounded up; "Boosted Rest: on" when the
  aura gives no end), then "Sleeping bag ready" or "Sleeping bag: 12m" when
  the bag is in your bags. "Boosted Rest: off" only beside the bag, so the
  line never shows just to say it; with no XP line it takes that line's
  place; the row's hover repeats it; nothing at the maximum level.
- **Reads**: `C_UnitAuras.GetPlayerAuraBySpellID` (`expirationTime`) on
  `UNIT_AURA` for the player, the bag's count and cooldown (Compat) on
  `BAG_UPDATE_COOLDOWN` and `BAG_UPDATE_DELAYED`, registered only while the
  option is on (`QoL.WhileOn`), and at login and on the setting. A cooldown
  of 1.5 s or less is the global cooldown: ready.
- **Redraws**: while a minute count shows, one `C_Timer.After` to the next
  whole minute fires `QOL_REST_UPDATED(false)` from the times already read
  (no client call); a newer read replaces it.
- **The party**: party sync sends it as "2B|" (Quests/Party.lua), and the
  party panel adds "Boosted Rest 42m" to a member's level line.

### Disenchanting result on the tooltip — QoL/Disenchant

```lua
Polestar.QoL.DisenchantLoot(classID, quality, itemLevel) -> { { item, chance, min, max }, ... } | nil   -- best first
Polestar.QoL.DisenchantText(classID, quality, itemLevel) -> text | nil
Polestar.QoL.DisenchantLine(itemID, link?) -> text | nil                                                 -- for this character
```

- **What** (Hooks.ItemLines owner "disenchant"): an uncommon or rare weapon
  or armour's tooltip says what an Enchanter gets, "Disenchants into: 1–2
  Strange Dust (or 1–2 Lesser Magic Essence)", for a character with
  Enchanting (`Compat.GetSkillRank(333)`): the likeliest result with its
  count range, and the next when it has `QoL.DISENCHANT_ALSO` (15) percent
  or more.
- **The table** is the client's ItemDisenchantLoot (item class, quality and
  item level band) with each band's loot from the server's templates
  (`data/disenchant.json`; the Lua copy in QoL/Disenchant.lua is kept equal
  by a test). No Enchanting, another class or quality, or an item level no
  band covers: no line.

### Items kept for later — QoL/Keep, asks the Engine

```lua
Polestar.QoL.Kept(itemID) -> stepIndex | nil                 -- Engine.KeptItems()[itemID]
Polestar.QoL.KeptLines(itemID) -> { header, lines } | nil     -- its tooltip block: the guides that use it
Polestar.QoL.MaterialCounts(itemID) -> { { held, need, title }, ... } | nil  -- the running guide's ranges that need it
Polestar.QoL.KeptToSell() -> { { item, link }, ... }          -- kept items in the bags a merchant buys, once each
```

- **What is kept** (`Engine.KeptItems`, rebuilt once per evaluation for the
  active tab's guide): from the live step on, the item of a `use`,
  `collect` or `buy` goal, a `craft`'s reagents and the item an `accept`
  starts from; before the live step, a quest `collect` whose quest is still
  in the log, kept for the first later step that hands it in. Steps and
  goals for another character, and those the player skipped, keep nothing.
- **Never sold:** QoL/Vendor.lua's grey selling passes over a kept item.
- **Marked:** any item's tooltip (Hooks.ItemLines, owner "keep") lists the
  guides whose steps use it (`Engine.ItemGuides`): "Used in guides:" in the
  accent colour (while a merchant is open: "Don't sell, used in guides:" in
  the warning colour), then one line per guide, "12-13 Elwynn Forest: step 4
  (<step title>)" for the active guide (no title: "...: step 4") and "13-15
  Westfall" for each of up to three guides ahead (`Engine.NextGuide` chain;
  scanned once per guide change, items of steps for this character by
  `Engine.StepHiddenFor`). An item only a guide ahead uses is listed but not
  Kept: it can still be sold. A material the profession guides track
  (`Materials.Tracked`) that the running guide's ranges still ahead need
  gets, under the running guide's line, one line per range: "12 / 40 for
  Tailoring 75-100", what the character holds toward the range of what it
  needs, from `Engine.MaterialRows()`, the same rows the shopping list at
  the Auction House reads (held from `Materials.Have`: bags, bank, mail,
  purchases coming, other characters when counted; the earliest range
  first). A range that needs it before the live step adds the running
  guide's line when `Engine.ItemGuides` has none;
  in the bags (QoL/BagGlow.lua, under `qol.bagGlow`) a kept item a merchant
  would buy gets a small lock in its bottom-left corner (Baganator and
  BagSmith: a bottom-left corner widget), unless it is the glowing step item.
  The step item's glow rings the whole slot in every bag view; in Baganator
  and BagSmith it is a bottom-left corner widget (shared with the lock, which
  never shows on the step item), so the stack count keeps its bottom-right
  corner (#4207). EllesmereUI Bags shows the glow on its text overlay
  and the keep lock in the top-right corner, moved just left of the quest
  icon on a slot that shows one (`QuestDB.BagMarkShown`). Both follow
  `qol.bagGlow`; client and EllesmereUI glows stop pulsing with `ui.reduceMotion` on.
- **Warned:** opening a merchant with kept items that sell in the bags
  prints them in chat first ("Keep <items>: later steps of the guide need
  them.").

### Bag space, junk and keep marks — QoL/Space, QoL/Marks

```lua
Polestar.QoL.Marks.Get(itemID) -> "junk" | "keep" | nil   -- the player's own mark (QoL.State().marks)
Polestar.QoL.Marks.Set(itemID, mark)                      -- "junk", "keep" or nil; fires ITEM_MARKS(itemID, mark)
Polestar.QoL.Marks.Protected(itemID) -> bool              -- marked keep, or QoL.Kept(itemID) (a later step needs it)
Polestar.QoL.Marks.Junk(itemID) -> bool                   -- marked junk and not protected
Polestar.QoL.Space.Count() -> free, total                 -- slots of bags whose family is 0 (no quivers, soul or profession bags)
Polestar.QoL.Space.Cheapest() -> { bag, slot, id, count, value, link } | nil
Polestar.QoL.Space.SpareBag() -> { bag, slot, id, link, into } | nil -- a bag that takes any item, with a bag slot empty
Polestar.QoL.Space.Spare() -> SpareBag()'s answer while the bags are low and `qol.spareBag` is on | nil
Polestar.QoL.Space.Low() -> bool                          -- qol.bagSpace on and free <= qol.bagsLow (2)
Polestar.QoL.Space.Press() -> "equipped" | "armed" | "deleted" | "none" | "busy" | "off"
Polestar.QoL.Space.Banner() -> { free, spare, junk, armed } | nil -- while low and the live step has an open collect goal
Polestar.QoL.Space.Dismiss()                              -- the banner, until the bags have room again
```

- **Marks** (`qol.itemMarks`, on): Ctrl+Alt (no Shift) on a modified item
  click (`Hooks.ItemClick`: bag slots, loot slots, chat links) cycles none →
  junk → keep → none and says it in chat, while `qol.itemMarksClick` (on,
  "Ctrl+Alt-click cycles") is on. Two key bindings, Mark as junk and
  Mark to keep (`POLESTAR_MARK_JUNK`/`_KEEP`, unbound by default), act on the
  item under the cursor (`Hooks.HoveredItem`: the item GameTooltip shows,
  only from an Item tooltip where tooltips carry their type): that mark, or
  none when the item has it already (`Marks.Press`); pressed over no item
  they say to point at one. Key or click, `Hooks.RefreshItem` rebuilds the
  tooltip when it shows the marked item (`RefreshData`). The tooltip line
  comes from `Hooks.ItemLines` and names the bound key that clears the mark.
  Per character, by item ID.
- **Selling** (`QoL/Vendor.lua`): a slot sells when it is grey or marked
  junk, has a vendor price, and is not protected, needed by a quest, or a
  quest's item or quest starter (`Client.SlotQuest`, from
  `C_Container.GetContainerItemQuestInfo`; #1557). The slot is re-read right
  before it sells, as before.
- **Junk to delete**: a grey item, or a junk-marked one of common quality or
  below (an uncommon one sells instead), never a protected one nor a quest's
  item or quest starter (`Client.SlotQuest`). Cheapest by
  vendor price × stack; no value is 0, an uncached price goes last.
- **A spare bag first** (#2369; `qol.spareBag`, off by default: Quality of
  Life > Vendors > Bags, Equip a spare bag first): while the bags are low, a bag that takes
  any item (`Enum.ItemClass.Container`, subclass 0; never a soul,
  profession or ammo bag, nor a quiver) sitting in the bags while a regular
  bag slot is empty (`Client.BagSlotEmpty`: no container slots and nothing
  worn there) is offered before any junk. One `Press` equips it
  (`Client.EquipBag`: `PickupContainerItem`, then `PutItemInBag` on the
  slot's `ContainerIDToInventoryID`; the cursor cleared when it does not go
  in), since nothing is lost. The slot is read again first; nothing on the
  cursor beforehand. The button says "Press to equip" and the banner "Equip
  it"; the junk comes back once every bag slot is taken.
- **Two presses.** `Press` arms the cheapest junk for 5 s; a second `Press`
  while that same slot still holds that same item (read again) picks it up
  and calls `DeleteCursorItem` (restricted: only from a press, as the
  client's own delete dialog does). Nothing on the cursor beforehand, or the
  pickup would swap it in. A changed slot or a late second press arms again.
  The bag button (`PolestarBagButton`, bindable as
  `CLICK PolestarBagButton:LeftButton`) and the banner's "Delete it" link
  both call it; the button's action runs in its `PostClick`, with no secure
  attribute.
- **Bag button position.** Apart from the quest item, Hearthstone, target
  and rare buttons (one holder, `QoL.State().buttonPos`), the bag button has
  its own spot, `QoL.State().bagButtonPos` (per character; unset: two slots
  above the quest item's default spot, `CENTER` 260, -52, where it sat in the
  set), at the same `qol.buttonScale`. A drag on it moves only it, with the
  set's rules (out of combat; with `ui.lockHud` only a Shift-drag,
  `ns.DragLocked`), and a drag on the set leaves it. Reset button positions
  clears both. Once per character (`bagButtonOwn`), a set moved before the
  bag button had its own spot hands it that old slot (the set's position
  plus 88), so it stays where it was on screen.
- **Updates**: `BAG_UPDATE_DELAYED` and `ITEM_MARKS`, coalesced; the free
  count always, the cheapest junk only while the bags are low. `BAG_SPACE`
  goes out when the count, the junk or the armed state changes (the button
  and the guide window listen).

### Gear from loot and merchants — QoL/Wear

```lua
Polestar.QoL.Wear.Offer() -> { id, link, slot, pct } | nil   -- the oldest standing offer
Polestar.QoL.Wear.Take()                                     -- EquipItemByName(link, slot), through QoL.Secure
Polestar.QoL.Wear.Decline()                                  -- QoL.State().wearDeclined[id] = true
Polestar.QoL.Wear.Dismiss()                                  -- drop this copy only
Polestar.QoL.Equip.Placement(Gear, link) -> slot, pct | nil  -- shared with the quest rewards (QoL/Equip.lua)
```

- **What counts** (`qol.wearOffer`, on; nothing with Gear advice off): a
  bag scan on `BAG_UPDATE_DELAYED` compares item counts with the last scan
  (the first, at login or after the option or Gear advice was off, only
  records them; the two count tables are reused in turn). A new copy of an
  item with an equip location (not a bag) that was not worn at the last
  scan is placed as a quest reward is; an upgrade becomes an offer. Left
  alone: declined items, `QoL.Kept` items, junk-marked items, and a turn-in
  item `Equip.Pending` says QoL/Equip.lua is putting on.
- **Offers** stand until taken, declined or dismissed, or until the item
  leaves the bags or stops being an upgrade (each scan re-places them).
  `WEAR_OFFER` fires when the first one changes. The guide window shows it
  as a banner after the Class guide offer: "Wear it", "Not this one", close.
  An item that binds when worn still shows the client's own confirmation.

### Restock — QoL/Restock

```lua
Polestar.QoL.Restock.Get(kind) / Set(kind, n)        -- "drink", "food", "ammo"; QoL.State().restock
Polestar.QoL.Restock.GetItem(id) / SetItem(id, n)    -- any item (reagents): restock.items[id]
Polestar.QoL.Restock.KindOf(itemID, shoots) -> "drink" | "food" | "ammo" | nil
Polestar.QoL.Restock.Plan() -> buy, left             -- { i, id, name, need, items, cost, price, perStack }, { name, need, cost, why }
Polestar.QoL.Restock.Run()                           -- the button's press: Buy.Purchase each, print what is left
```

- **Kinds.** A consumable is a drink or food when its use spell's name
  (`C_Item.GetItemSpell`) equals the client's name of spell 430 or 433,
  the use spells of Refreshing Spring Water (159) and Tough Hunk of Bread
  (4540) in cmangos classicdb's `item_template`. Ammunition is item class
  6, subclass 2 (arrows) for a worn bow or crossbow, 3 (shot) for a gun.
  Everything of a kind in the bags counts towards its amount; the
  merchant's best of that kind (highest usable level, then dearest) is
  bought. Items set by hand count by their own ID.
- **Buying** reuses `QoL/Buy.lua`: `Buy.Plan` (whole purchases, stock,
  money), `Buy.OnTheWay` (bought, not landed), `Buy.Purchase` (stack-limit
  splits, landing reports) and `Buy.MAX_SPEND` per press. Goods for other
  currencies, unusable goods and unpriced goods are skipped.
- **The button** (`qol.restock`, on) is a text button under `MerchantFrame`
  (top-right to its bottom-right), shown while the plan buys something,
  with the total on it and the items in its tooltip; updated on
  `MERCHANT_SHOW`, `MERCHANT_UPDATE`, `BAG_UPDATE_DELAYED` and
  `RESTOCK_CHANGED` while the merchant is open. The options page's sliders
  hold per-character state through `get`/`set` (no settings key), which
  `W.Slider` and the options registry accept as they do for toggles;
  `/polestar restock [drink|food|ammo|<item>] <amount>` sets any of them.
- **Another addon's merchant window** (Polestar: UI's) shows `Plan()`'s
  total on a button of its own and calls `Run()` on its press: both work
  between `MERCHANT_SHOW` and `MERCHANT_CLOSED` whichever window is shown,
  and `Plan()` is empty while `qol.restock` is off. `Plan()` and `Run()`
  don't check `Polestar.Hidden()`; only Polestar's button
  (`Restock.Update`) does, so that window checks it itself and redraws on
  `POLESTAR_HIDDEN`.

## Lookup — Codex, sources, generated guides, mount spotting

`addon/Polestar/Lookup/` (`Lookup.xml`: Codex, Sources, Guide, Spotter,
Options). Everything is off with `lookup.enabled`; `lookup.tooltip`,
`lookup.altClick` and `lookup.mounts` switch the parts (Discovery → Lookup).

```lua
Polestar.Codex.Load() / IsLoaded() / Meta()       -- the local Polestar_Codex pack through Data.Pack; CODEX_LOADED(meta)
Polestar.Codex.Item(id) / Npc(id) / Object(id) / Quest(id) / Instance(key) / Zone(id) / Faction(id) / Spell(spellId) / Profession(skillLine)
   -- a quest record's kind ("solo" | "class" | "profession" | "dungeon" | "raid" | "group-elite" | "pvp" | "event" | "repeatable"),
   -- logArea (the AreaTable id the quest log files it under) and logZone (that zone's uiMap; nil for a sort or an instance),
   -- seen (true: established players were offered it on Forever), money (copper) and rep = { { faction, value }, ... }
   -- (nil: not known; 0 or {}: none). See "Quest kinds and log zones" in the Codex data section.
Polestar.Codex.Name(kind, id) ; Codex.WithRole(role) ; Codex.Loot(kind, id) ; Codex.Each(kind, fn(id, name, quality, status))

Polestar.Lookup.Sources(kind, id, direct) -> rows, entity  -- ranked for this character; direct: straight-line travel, no route plan (tooltips)
   -- row = { type, src, label, detail, zone, map, x, y, f, travel, effort, cost, available, why, whyText,
   --         chance, price, standing, guideable }
Polestar.Lookup.CuratedGuide(kind, id) -> guideId | nil
Polestar.Lookup.BuildGuide(kind, id, ranked) -> def | nil, reason
Polestar.Lookup.Guide(kind, id, index) -> guideId | nil, reason   -- reason "mount": a mount without a curated guide
Polestar.Lookup.IsMount(record) -> bool              -- a Codex item or spell record of the Codex's "mount" kind
Polestar.Lookup.UnitMount(unit) -> { spell, item, name, icon, class } | nil
Polestar.Lookup.Show(query, kind, id)                 -- SHOW_LOOKUP(query, kind, id) for UI/Lookup.lua
Polestar.Lookup.RegisterPlanner(kind, build)          -- build(id) -> { title, steps, ... } | nil, reason: another module's guide kind
Polestar.Lookup.QuestChain(questId, player) -> { quest, ... }  -- every open prerequisite first, the quest last
Polestar.Lookup.ChainProgress(questId, player) -> { quests, step, total, done, skippedCount, branches } | nil  -- the quest's chain with each quest's state (#2554)
Polestar.Lookup.ChainTooltipText(questId) -> "Chain: 6 of 11" | nil  -- only with Lookup on and the Codex loaded; the guide window's quest tooltip
Polestar.Lookup.QuestStep(quest, from) -> step         -- accept, objectives, turn-in
Polestar.Lookup.AcceptPre(goal, quest) -> goal         -- the accept with the quest's pre (preAll), preAny (pre, the character's own) and preTitles
```

- **Chain progress** (`Lookup.ChainProgress`, #2554): the main line through
  a quest, back through its prerequisites (all of `pre`; of `preAny`, the one
  done, else the one `QuestChain` would pick) and forward through
  `Codex.FollowUps` while exactly one follow-up is this character's (a
  faction, race or class lock leaves one out); several end the line as
  `branches`. Unlike `QuestChain` it keeps done quests. Each quest's `state`
  is `done`, `log`, `open` or `later` with `why` (`Lookup.QuestBlock`'s text,
  or "After an earlier quest"); `skipped` marks one open or later that a
  later quest in the line needing it (its `pre`, or the `preAny` pick in the
  line) has passed over: that quest is done, in the log or skipped itself.
  `step` is the first quest neither done nor skipped (`total`, and `done`
  true, when there is none); `skippedCount` counts the skipped ones, and a
  chain done with some skipped says "Finished, 2 skipped" rather than "All 11
  done". nil for a quest with no prerequisite and no follow-up. A quest's
  Lookup page shows it as a "Chain" fact ("Step 6 of 11") and a Chain section
  under its sources, a click on another quest's row opening its page (its
  tooltip says so). The guide window's quest tooltip (a goal row) adds
  `ChainTooltipText`'s line while Lookup is on and the Codex is loaded; a
  hover never loads it. `Codex.FollowUps` builds one sorted prerequisite index
  on first use and discards it if another quest chunk registers. The walk
  itself is kept per quest until a quest is turned in or taken, a level is
  gained or the Codex loads (`Lookup.ResetChains`); states are read on every call.
- **Quest steps** (`Lookup.QuestStep`): a collect goal names who gives the
  item as a compiled goal does (`from`, `fromId`, `fromKind`, `fromRank`,
  `fromFaction`, `fromAlso`, `fromAlsoId`): of the Codex sources with a
  spawn, both when there are at most two, else one at 50% or more (and a
  second of its kind at 50%), so Hidden Enemies reads "Kill Burning Blade
  Fanatic or Burning Blade Apprentice for Lieutenant's Insignia" (#1589). The
  goal's place and names come from the sources that need no group (not an
  elite, rare elite or boss) when any of them gives the item 1% of the time or
  more, as compiled guides do: Indurium's flakes from the Badlands' Stonevault
  Bonesnappers and Shamans, not the elites in Uldaman's cave (#2236). A
  talk objective's step note says to click through the NPC's dialogue until
  the quest's line is done (#1590, Neeru Fireblade).
- **Codex records** use the field names of `data/forever/codex/*.json` (see
  Toolchain, "Codex"); the pack holds one compact string per record plus an
  id → name table per group, so search never decodes records, and decoded
  records are cached weakly. The pack writes each chunk's lines in id order,
  so a number id is found by halving the chunk (a string id, or a chunk not
  in that form, by a plain find), and an id a group lacks is remembered as
  absent until its chunks change.
- **Ranking.** A row is unavailable (kept, dimmed, `why` = `faction`, `race`,
  `class`, `level`, `profession`, `reputation`, `done` or `retired`) when the character
  cannot use it now; available rows come first, then by `cost` = travel
  (`ns.TravelCost` from the player to the nearest spawn, giver or dungeon
  entrance; Nav's planner when present) + effort (expected kills from the drop
  chance and the mob's level, a dungeon run per boss kill, a rare's respawn,
  quest objectives and prerequisites, reagents and missing skill, hours for
  reputation and PvP). Race and class masks are Era masks: a race without a
  bit is never excluded. Item tooltips call `Sources` with `direct`: travel is
  the straight-line estimate, never a route plan per spawn (a hover must not
  hitch), so the tooltip's "From …" can name another source than the Lookup
  window's or Alt-click's routed pick (boats and flights).
- **Obtainability.** An item's `status` is `retired` (no longer obtainable:
  shown for reference, its rows unavailable, never guided; its tooltip says so)
  or `nosource`. Search ranks, within a kind, items a curated guide `collects`
  first, then the rest, then retired and source-less ones, each by name match;
  results carry `status` and `curated`, and the UI shows a muted chip and no
  "Guide me" for the unobtainable.
- **Guides.** `Lookup.Guide` opens the curated guide whose `collects` holds the
  item (for a class mount's spell, a guide with the spell's name among its
  `keywords`). Otherwise `BuildGuide` writes the same guide table compiled
  guides use from the chosen source: vendor (goto, buy), drop (goto, kill,
  collect; a dungeon's entrance first), object (goto, interact, collect),
  quest reward (every blocking prerequisite, one of the any-of ones, then
  accept, objectives and turn-in, each with coordinates), craft (train, skill,
  learn, craft at the profession's trainer), reputation (rep, then buy from
  the quartermaster). It is registered in pack `lookup`, category `Lookup`, id
  `lookup/<kind>/<id>`, never saved, and opened in a new tab
  (`Engine.OpenTab`; with six tabs open nil, `"tabs"`, and the caller says
  "Six tabs is the limit": the active tab is never replaced); a saved tab
  holding one is rebuilt at `ADDON_LOADED`.
  A mount (`Lookup.IsMount`: the Codex's `mount` kind, items teaching a spell
  of the client's Mount table; the one test of "is it a mount") is never built
  from its best source (`Guide` without an index returns nil, `"mount"`): such
  a guide would leave out level 40, riding and the gold, and read a rare drop
  as a plain kill. Only a curated mount guide is offered; a source picked on
  the Lookup page (an index) still builds its guide there.
  A planner kind (`RegisterPlanner`, letters only; Dungeons' `pickup`, `handin` and `attune`) is
  built by its module's `build(id)` through the same `BuildGuide`/`Guide`
  path (no curated guide, not gated by `lookup.enabled`), registered and
  reopened the same way.
- **Tooltips and clicks.** Item tooltips get the best one or two sources and
  "Alt-click: guide me" when Alt-click would guide (for a mount, only with a
  curated guide); Alt-clicking an item link, bag item, loot item or a Rares
  loot row opens its guide (Lookup when there is none). The Codex loads
  on the first tooltip that needs it out of combat.
- **Mounts.** `Lookup.UnitMount` reads a player unit's helpful auras with
  `C_UnitAuras.GetAuraDataByIndex` (in `pcall`: `RequiresUnitAuraAccess`; any
  secret value stops the scan, as `SecretWhenUnitAuraRestricted` makes them in
  combat, encounters and PvP matches) and matches the spell against the
  Codex's mount spells (the client's `ItemEffect`: aura spell → item, class
  mounts with their class), else `C_MountJournal.GetMountFromSpell`. The unit
  tooltip gets "Mount: <name>" and its best source; `MOUNT_SPOTTED(unit, info)`
  fires on target change and mouseover; `/polestar mount` opens Lookup at the
  target's (else the mouseover's) mount, `/polestar lookup [text]` searches.

### Completed quests across the quest log

`addon/Polestar/Lookup/Handins.lua` registers the existing `carried` planner.
The guide window's **Hand in finished quests (N)** menu entry and the quest
room's **Guide me** both call `UI.GuideCarried()`, which opens the guide through
`Polestar.Handins.Start()`. Building or restoring the guide loads
`Polestar_FreeMode` (the quest-log modes' folder), which holds its route planner and quest-log listeners.
The menu counts ready quests even without a selected guide or cleanup
candidates. At zero it shows a disabled **None to hand in**. `/polestar questlog` opens
the quest room even when its cleanup list is empty; its finished-quest
button reaches this guide. It considers the
whole quest log, including quests outside the current zone and leveling
guide. `RoutePlan.Ready()` selects quests the client reports ready, and plain deliveries
whose client and Codex records both have no objectives. Failed quests are
excluded. It adds no follow-up accepts or unfinished objectives. The quest
room offers Guide me for every nonempty finished list, including one whose
hand-in locations are all unknown. The existing off-route reminder keeps
using `RoutePlan.Carried()`. Its second result counts quests waiting for a route
choice. The quest room's all-ready list includes those quests and identifies
finished quests the route keeps for a later guide. The player can open the
hand-in guide without selecting a leveling route.

Its turn-in goals set `currentLog = true`, a runtime guide-goal flag valid
only on `turnin`. Such a goal completes when the quest leaves the log,
independently of previous completion flags or check-offs. Quest history
used by prerequisites and `turnedin` predicates is unchanged; Core does
not recognize a particular generated guide's ID.

The generated guide keeps its existing ID, `lookup/carried/log`, and groups
quests at a shared ender from `RoutePlan.Ender`. `Polestar_FreeMode/Route.lua`
supplies a quick provisional order using
direct-distance estimates from the player's position. It refines a sparse
set of travel costs: the player to each stop, and each stop to its two
nearest neighbors and its provisional successor. Other pairs use the
direct-distance approximation. `Nav.EstimateTravelCooperative` runs the
real transport planner with a yielding CPU clock; suspended time does not
consume the search's CPU allowance. It does not consume the public API's
estimate budget or short-lived cache. The final stop-order search uses
`Dungeons.PlanStops` with the same cooperative clock in `opts.pause`,
alongside its existing capacity and seed options. Existing synchronous
callers keep their behavior. The job targets three milliseconds of work
per 50 ms slice, with a maximum of four new estimates per slice. These are
cooperative checkpoints, not a hard real-time bound on individual client
API calls or helpers. If registered travel data changes while work is
suspended, the job discards the old search and costs before resuming and
finishes with an approximate order that still includes every stop.

The refined estimates use the travel planner's available connections;
neither order guarantees the fastest route or establishes that every
location is reachable. If the cost checks have not finished after 30
seconds, the guide orders with the costs gathered so far and explains that
the estimates are incomplete. Every stop with a known destination keeps
its turn-in goal and waypoint, including when its incoming travel estimate
is missing; such a stop carries an explanatory note. Quests whose hand-in
location itself is unknown remain named in a separate step with ordinary
`currentLog` turn-in goals and no coordinates. They have no invented
waypoint, and a new attempt of the same repeatable cannot inherit a manual
task's check-off.

`Start()` opens the guide and shows the guide window; another call replans
in the same tab. It returns the guide id on success, or `nil, reason` and a
message when it cannot start. While the guide is open, changes to the set
of ready quests refresh its remaining hand-ins without switching away from
the player's active tab. Ordinary objective progress does not republish
an unchanged guide. This route uses the existing guide and navigation
controls and does not enable automatic quest actions.

### Free mode (`Lookup/Free.lua`, #3701)

Polestar without a guide: the character's own quest log as a guide, in a tab
of its own (planner kind `free`, guide id `lookup/free/log`), so the Engine
runs it as any guide and everything that works off a guide in a tab works on
it unchanged (the arrow, the target button, While you're here, auto accept
and hand-in, party, Make room). Built from ideas and tests of AreChen's
prototype (#4104).

Its code is the load-on-demand folder `Polestar_FreeMode` (`Order.lua`, the
pick rule; `Free.lua`), the quest-log modes' one folder, beside the
finished-quest guide's planner (`Route.lua`, `Handins.lua`, #2486); `Lookup/Free.lua` in the core is its
door (settings, `/polestar free`, the planner kind, the window's rows before
it loads), `Lookup/Handins.lua` the hand-in guide's. Either guide opening (or
its saved tab coming back) loads the folder. It ships in every release and the
install check wants it (`Data.CheckInstall`'s required folders), since the
hand-in guide behind the guide menu's "Hand in finished quests" is in it.

```lua
Polestar.Free.GUIDE                            -- "lookup/free/log"
Polestar.Free.Start() -> true | nil, reason     -- the Codex loads, the tab opens active; reason "combat" | "missing" | "login"
Polestar.Free.Stop()                            -- the tab closes; the way back (below) is active
Polestar.Free.Toggle() ; Polestar.Free.IsOn() -> bool ; Polestar.Free.IsGuide(id) -> bool
Polestar.Free.ReturnTitle() -> title | nil      -- the guide Stop hands back to
Polestar.Free.State() -> CharState().free ; Polestar.Free.IsBackTarget(guideId) -> bool
Polestar.Free.Pin(questID, on) ; Polestar.Free.Pinned() -> questID | nil
Polestar.Free.LeaveOut(questID, on) ; Polestar.Free.LeftOut() -> { questID, ... }
Polestar.Free.SetPick("balanced" | "near" | "xp") -- setting free.pick
Polestar.Free.Pick() -> rule ; Polestar.Free.NextPick(rule?) -> rule ; Polestar.Free.PickLabel(rule) -> text ; Polestar.Free.PickRule(rule) -> text
Polestar.Free.Why() -> text | nil              -- "Why <quest> first: <reasons>", the last plan's
Polestar.Free.Reasons(rows, i) -> text | nil   -- why rows[i] comes where it does ("ready to hand in · most XP for the trip")
Polestar.Free.Route() -> rows, info            -- the quests in Free mode's order: the last plan's while on, else the plan Start would make
Polestar.Free.HandinTrip() -> seconds, stops | nil  -- the finished quests' trip, the page's hand-in card
Polestar.Free.Quests() -> rows ; Polestar.Free.Zones()      -- the quests page's rows (quest, title, level, zone, zoneName, ready, group, out, pinned); the zones of those in the loop
Polestar.Free.LeaveOutZone(map) ; Polestar.Free.LeaveOutGroup() ; Polestar.Free.BringBack()  -- the quick actions
Polestar.Free.Steps(from?) -> steps, info       -- a plan as it stands (info.rows in order, info.hint, info.first, info.why)
Polestar.Free.Plan(force?)                      -- plan again when what it reads moved
Polestar.Free.MenuItems() ; Polestar.Free.RowItems(questID) -- the guide window's menu rows; a quest line's right-click rows
Polestar.FreeOrder.Sort(rows, rule, pin, last, dist) ; .Why(rows, rule, pin) ; .Effort(lines, ready, level) -- Order.lua, pure
/polestar free [on | off | back | balanced | nearest | xp]
```

- **Steps.** One per held quest (the log as listed, plus quests under a folded
  header the character is still on), not left out: `Lookup.QuestStep`'s
  objectives (placed at the spawn nearest the giver, with the spawn areas the
  arrow re-picks from the player) and hand-in, without the accept, titled with
  the client's quest title. A quest the data cannot place still has a step: its
  own `complete`. With `free.details` (on by default) the hand-in carries
  `rewards.xp` (the Codex's XP times `Levels.Share` at the player's level) and a
  collect whose best placed source gives the item under 20% says "Low drop
  rate: N%". An empty plan is one note step ("Pick up quests…"), and the
  window's finished card then reads "No quests to lead to", the guide turning
  it off goes back to on its line, with Turn off Free mode and Choose a guide.
- **The pick rule** (`free.pick`, `Order.lua`: its numbers in one table each,
  `Order.EFFORT`, `Order.NEAR`, `Order.HOLD`, `Order.BALANCED`). Each quest's
  next place: the hand-in when ready, else its open objective nearest in a
  straight line; its travel is the walking planner's (`Nav.EstimateTravel`,
  budgeted; else the straight line). Tiers first: at the player's level on
  this continent; then a quest 3+ levels above or with an elite target; then
  another continent or nowhere placed. The work left: 15 s, then each count
  left of an open line at the seconds players' recordings show one takes at
  the player's level (a kill 23 s at levels 1-9 up to 48 s at 50-60, an item
  36 s up to 67 s), 12 s anything else; 6 s a hand-in.
  **Balanced** (the default): the XP a stop pays a minute of the walk times 2
  and the work left, the XP raised by 0.35 for each other held quest with an
  open objective within 150 yd or the same mobs (at most 3), 0.15 for progress
  made and 0.25 for an NPC on the way that takes 2+ finished quests; a
  finished quest's stop counts every finished quest that NPC takes; while
  another open quest is within 45 s, a stop further than that also costs 4
  times its walk (the way back). Each stop scores the better of itself and
  itself with the best next stop from its place; after the first, each next
  quest scores from the last one's place, tier by tier.
  **Nearest first**: the travel less 10 s for each other quest's place within
  150 yd (at most 3) and 6 s for a hand-in; after the first, each next quest
  is the nearest to the last one's place, tier by tier. **Most XP a minute**:
  XP times 60 over the travel and the work left. The last plan's first quest
  stays first while it scores within 1.2 times the best and 6 s (nearest;
  balanced and most XP: a rate within a fifth), so a few yards never flip the
  arrow. A pinned quest (`CharState().free.pin`) comes first; quests left out
  (`CharState().free.out`) are not listed. Both go when the quest leaves the
  log. The straight lines a plan measures read each place's world position
  once a plan.
- **Why** (`Order.Why`, `Free.Why`, `Free.Reasons`). The 1-3 strongest reasons
  a quest comes where it does, against the quests after it: pinned; N
  hand-ins at one stop; ready to hand in; N of your quests here; hand-in on
  the way; started; nearest; most XP for the trip (the order's own score:
  Balanced's with its weights); kept while you walk (the hold, when nothing
  else says it). The first quest's step carries them as `chosen` ("Why first:
  …"), the Engine's view passes it on and the guide window shows it as one dim
  line under the step's header (in `person.Why`, after the Engine's own `why`).
- **The way back** (`CharState().free.from`, the door's `TABS_CHANGED`): the
  last guide of a pack the player had in front, whatever tab Free mode starts
  from; a tab Polestar builds (`lookup/<kind>/<id>`: the hand-in route, a
  dungeon's pick-up run, a Lookup "Guide me") is never one. Stop selects it if
  its tab is open, else the first open tab of a pack; with none, Stop just
  closes Free mode's tab. Every way to stop it reads "Turn off Free mode" and
  names the guide it goes back to beside it ("Takes you back to <guide>", or
  "Leaves you with no guide open: pick one under Guides."), never on the
  button.
- **Zone hints** (`free.hints`). With no quest placed, or the first more than
  300 s away, the first step is "Quests for your level": a `goto` to the hub of
  the zone with the most quests for the trip (its count over 1 + the straight
  walk's minutes / 5, zones on the player's continent first) the character can
  take now (side, race, class,
  profession, a level above grey and at most 3 above the player, prerequisites
  done, not done or held, a giver of its side with a spawn; scanned 300 Codex
  quests a frame, once per level), the hub the giver with the most others
  within 150 yd. None while the player stands within 150 yd of such a hub.
- **Plans.** A plan reads the held quests, each one's ready state and finished
  lines, the pin, the quests left out, the rule, the level and the map; it
  runs 0.3 s after a quest-log event, a level-up or a zone change when any of
  them moved (never per kill count), and at once on a pin, a leave-out or a
  `free.*` setting. It builds the guide again; a build that holds what the
  guide in the tab holds (the same quests in the same order, the same lines) is
  left there, and any other takes the tab in place (`Engine.ReloadTab`: one
  evaluation, the tab where it was and active as it was), as Lookup's
  generated guides reopen: placed from the quest log, the first open quest
  live. While no Free mode tab is open the quest log's
  events cost one flag test (`TABS_CHANGED` keeps it).
- **The window.** The guide menu's "Turn on Free mode" row starts it; while it
  is on the menu holds "Free mode page" (the page's Your quests), "Turn off
  Free mode" (its tooltip the guide it goes back to), the three orders
  ("Order: balanced", "Order: nearest first", "Order: most XP a minute first",
  the one in use checked) and "Bring back left-out quests (N)"; with no guide
  open, the empty card's "Or follow your own quests: Free mode".
  When Free mode starts (`FREE_MODE` true) the banner says once "You're in Free
  mode: your own quests, planned for you." with its × and no links; closed, it
  is gone until the next start (a saved tab coming back after /reload is no
  start). Free mode's tab and, in Atlas, the window's header glyph are the
  running figure (`icon-freemode`, `UI.GuideGlyph`); the hand-in route's tab
  wears the "?" (`icon-turnin`). A quest line's right-click has Pin to the top
  / Unpin and Leave out of Free mode in place of Skip this quest. Settings:
  Questing > Quests > Free mode (Open, which shows the section's Main page;
  `free.pick`, `free.hints`, `free.details`). Free mode is turned on and off on
  the Main page, from the guide window's menu and with `/polestar free`.
- **The section** (`Polestar_FreeMode/Page.lua`, door `UI/FreeMode.lua`, a hub
  section under Guides with the glyph `icon-freemode`; `Free.Page.Build(parent,
  hub)`, `Render()`, `Shown()`, `Nav()`, `Open(page)`, `SetPage(page)`,
  `Current()`; `UI.ShowFreeMode(page?)`). Loads with the folder, the first time
  the section shows (without it the section says why). Its header: "Free
  mode", "Your own quests, planned for you." Three pages, the sidebar's three
  entries whether Free mode is on or off, each a page of its own drawn from
  its top (the hub's section `nav`/`onNav` as Talents' and Rares' tabs): Main
  page (`main`), Your quests (`quests`, its count the route's), About Free mode
  (`about`). The page shown is kept while the hub is open elsewhere.
  **Main page** (`Polestar_FreeMode/Hero.lua`): "Quest your own way" over the
  lead, the sky (the first three quests in Free mode's order, `Free.Route()`,
  as stars on a dotted path the Polestar emblem leads, each named with why it
  comes there, "and N more"), one big button under it and a plain line under
  the button; how Free mode works is the About page's. Off, every time
  (whether or not Free mode was used before): "Activate Free mode" and "Turn
  it off any time, here or from the
  guide window's menu." On: "Free mode is on · following N quests" over "Turn
  off Free mode" (`Free.Stop`) and "Takes you back to <guide>"
  (`Free.ReturnTitle`). The dev switch `PolestarDB.devFreeHero` ("sky" by
  default, "polaris", "seal") picks the hero's composition. The hero's drawing
  kit (`Free.Hero.Kit(frame)`: a texture pool, stars, dotted and smoothed
  paths, hairlines, the emblem in its glow) is the About page's too.
  **Your quests**, on or off: "Free mode is on · following N quests", or off
  "Free mode is off · the order it would take" with Activate Free mode beside
  it; Which quest first (Balanced | Nearest first | Most XP a minute first,
  `free.pick`, one line under it on what the order does, `Free.PickRule`); the
  hand-in card while quests are finished ("Hand in finished quests (N)",
  "About 6 min, 2 stops" (`Free.HandinTrip`: the nearest NPC next, straight
  lines' running time, 6 s a quest), Route (`UI.GuideCarried`)); then "Your
  quests": every quest in the plan's order (on the plan the arrow follows,
  off the plan Start would make), numbered, the one the arrow leads to now
  (on, the first unless a zone hint leads) on the selection wash with the 2px
  accent bar; each row the title in the quest log's difficulty colour
  (`UI.QuestDifficulty`), the reasons that tell it from the rows shown
  (`Free.ReasonList`: one every shown row has is left out, the first row
  keeping its strongest; "ready to hand in" never beside Ready; two at most;
  the tooltip has them all), its progress (the objective counts summed, "3/8"
  and a slim bar; "Ready"; the count column is as wide as the widest of "Ready"
  and "888/888" in the look's number font, measured on every draw, so it is
  never cut), its walk ("4 min"), its XP and zone, then a quiet flag
  (`Free.Pin`) and tick (leaving it out, `Free.LeaveOut`); a click on the row
  pins it. Finished quests one after another for the same NPC stand under
  "Hand in to <NPC> · <zone>". Then "Left out (N)", folded, a row each with
  Bring back, and at its right the quick actions Leave out a zone (a menu of
  the zones of the quests in the loop, `Free.LeaveOutZone`), Leave out group
  quests (`Free.LeaveOutGroup`: a quest still to do with an elite, a boss or an
  instance objective), Bring back left-out quests (N). Hovering a row, or a
  gamepad's focus on it (`psOnPadFocus`), shows the game's quest tooltip
  (`W.QuestTip`: the quest's link) with Polestar's lines: its zone and walk,
  its reasons, its objectives with their counts.
  **About Free mode** (`Polestar_FreeMode/About.lua`, `Free.About.Lay(c)`,
  `Hide()`): "How Free mode works" and the lead, four beats drawn with the
  hero's kit along a dotted trail (pick up anything; Polestar orders it; the
  arrow leads; hand in on the way), each numbered with its title and line;
  When to use it (three cases); Back to your guide (how turning it off
  works), and off Activate Free mode under it.
  All of it is the saved state of Free mode (`CharState().free`, per
  character, kept over /reload and logout); nothing is stored by the pages.
  A change fires `FREE_CHANGED`, which draws an open page again. With a
  gamepad A on a row pins it, X leaves it out (`psPadX`, handed over by the
  guide menu's X); a row is one frame per quest, so the focus stays on its
  quest as the route reorders.
- **The world map.** While Free mode is on, a left click on a held quest's pin
  or objective area on Polestar's own map pins (the objective and hand-in
  layers of `Quests/Tracker.lua`; areas and hulls take it through
  `Nav/Pins.lua`'s release test, `world.areaAt`; not with Shift, Alt or Ctrl,
  not on the minimap) is Pin to the top for its first quest (or the one pinned
  when several meet), and again unpins it. The pin's tooltip says which. Off,
  the pins carry no such line and the click does nothing of Free mode's.
- **After /reload.** A saved Free mode tab is rebuilt by Lookup's planner tabs
  at ADDON_LOADED (the Codex loads then) and fills at the first quest-log event.

## Dungeons — dungeon quest journal, pick-up and hand-in guides

The dungeon pages come from the Codex's instances (Toolchain, "Codex"): in a
release build the Forever client's tables and `data/forever/*.json`; with
`--local-extras` also `dungeons.json` (DungeonJournal).

The Dungeons section of the hub reads them through the Codex: `codex build` always runs
`tools/lib/codex/journal.js`, which writes one page per Codex instance into the
pack as `Dungeons1.lua` (a summary table per dungeon for the list, and the page
as Lua source compiled only when opened): the quests QuestieDB files under the
instance's areas (the areas on the instance's map and the outdoor areas of its
name, as the solo filter's instance classification reads them,
`tools/lib/sim/solo.js`), whose objectives or starting item point into it,
that Forever's dungeon and raid quest lists place in it (`quests.json`'s
`web.zone`, counted only when QuestieDB's Forever store has the quest,
which keeps out `<UNUSED>`, `<NYI>` and retired quests), whose start item drops
or lies inside one instance (that page too, even when the quest has an area),
or that end its story (a follow-up with the same title, no objectives, taken
where the quest ends: Hidden Enemies, The Lord of Blackrock); plus, with
`--local-extras`, `dungeons.json`'s. An objective item that is sold, crafted,
or dropped or held outside every instance ties no quest to a dungeon (the
false-positive rule: Murloc Poachers, Craftsman's Writs), nor does a stray
drop, one only the web lists record and under 5% (The Ectoplasmic
Distiller's Greater Eternal Essence from Gri'lek and Maexxna); a quest of a
game event (pfQuest's `event`: the Darkmoon Faire, the holidays, the war
efforts) is on a page only where QuestieDB or Forever's quest data files it (Copper
Modulator, Rinling's Faire turn-in, is on none). What no rule can catch is
in the cited table `data/codex/journal-quests.json` (Shards of the
Felvine; The Drowned City's quests for items the data places on no mob or
object inside, from players' recordings of their objectives inside; Rituals
of Power's book, an object only in the Scarlet Monastery), each row cited by
a URL, Forever's quest data, or a source the way the corrections cite one
(`{ kind, ref }`). A row's `inside` (`start`, `finish` or both) says the quest
is picked up or handed in inside at someone the data has not placed (Alcaz
Prison's prisoner and Kor'kron, whom players' recordings meet only as a window
inside): the page's giver or ender is then an unnamed point inside, which the
card names "inside the dungeon", and a start inside makes the quest one
picked up inside. A row's `exclude: true` takes off the page a quest a rule
put there wrongly (A Taste of Home and two more Dalaran city quests, filed
under the city's area, which the client puts on the City of Dalaran
dungeon's map). Each quest has giver and ender and their positions, its objective
facts (`objectives`: kind, NPC, item or object id, count and the English
name; the escorts' and events' text), composed at run time into our own
objective line in the client's language (`Dungeons.ObjectiveText`:
`L["Kill %d %s"]`, `L["Collect %d %s"]`, `L["Use %s"]` with the names from
`Polestar.Names`; an event's line is the quest's own objective summary from
the names pack, kind `objective`), chain (every prerequisite and breadcrumb of the quest's side,
all of `pre` and `preAny`, oldest first, at most 20), rewards (items with
quality, count and choice from recordings, else
the quest list's rewards, choice versus fixed as the list files them; XP from
`forever-db/data/quest.jsonl`, else `quests.json`; money, else the list's; reputation from the list's rewards, its
"+1" placeholders left out, never the standing a quest asks for) and, with
`--local-extras`, DungeonJournal's audited shareability; bosses in kill order
with the quests tied to them (an encounter's boss carries its DungeonEncounter
id, `encounter`, for its name in every language); entrances from the Codex, else the client's Map
table (the corpse point, placed on its zone); the zone (`zone`, `zoneName`):
the entrance's map, else, with no entrance, the zone map of the open-world
areas the client's AreaTable names after the instance (Forever's Blackmaw
Hold: area 1216 under Azshara; The Shaper's Terrace: 16985 under Un'Goro
Crater), null when it names none (Alcaz Prison); and the page's `attunement`
list (below). A quest Forever hands in at one talk, never in the log
(`quests.json` `direct`: Pozzik's Indurium Ore), carries `direct` (#2241).
Each boss carries `loot`: its known item ids from release-safe drop facts,
leaving out the common world-drop pool and quest items (#2718); a pack built
before it has none, and the Bosses tab then shows no drops line at all. The page also carries the instance's Map id
(`map`): the list shows the dungeon's name in the client's language
(`Names.Instance`) and its zone's (`C_Map`); attunement notes are our prose,
read through `L[note]` (`forge i18n keys` lists them from
`data/codex/attunements.json`). `codex attune` writes the local comparison with
the Attune addon (`tools/lib/codex/questaudit.js`,
`tools/lib/consume/attune.js`; `data/local/dungeon-quests-audit.md` and
`.json`, then the attunements report). Runtime: `addon/Polestar/Dungeons/Dungeons.lua`
(`Polestar.Dungeons`: List, Get, Entrance, Quests, Quest, ObjectiveText, Bosses, Open,
GuideTo, GuideToPoint, ShowOnMap; `SHOW_DUNGEON`). `dungeons build` writes no
guides.

The pick-up guide is built in game (`addon/Polestar/Dungeons/Pickup.lua`):
`Dungeons.PickupPlan(key, offer)` takes the page's quests that apply to the character
(faction, race and class masks and a profession the character has not learned, through `Lookup.QuestBlock`, the page's class
list), not done, not in the log (those are `carried`), not handed in at one
talk (`direct`: the hand-in guide hands it in, #2241), not closed for good (a
quest of the page's `closedBy` done or in the log: a breadcrumb whose quest is
taken, such as Klockmort's Essentials once Essential Artificials is; each
accept carries `closedBy` too, so the Engine passes it once taken on the way,
and its quest's prerequisites (`Lookup.AcceptPre`: `preAll`, `pre`,
`preTitles`, as a compiled accept, and so do `Lookup.QuestStep`'s and the
hand-in guide's follow-up accepts): when the step that does one is skipped,
the accept reads "Requires ... first" and the guide moves on rather than
sending the player to a giver who does not offer it, #1406),
open by max(level, the dungeon's lowest level), picked up outside from an NPC or object
(not inside) or from an item that drops outside (`Dungeons.DropPoint`: a mob
or object with spawns outside the dungeon that gives it 25% of the time or
more, once the quest's own prerequisites are done; the step collects the item
at the nearest spawn, then takes the quest from it: the Damp Note from
Blackfathom Deeps' tunnel naga, #1380), and not a follow-up of another quest of the
page -- unless the quests before it here are errands (no objectives, any
standing they name held, given (not by an item, unless the item drops outside
as above) and turned in outside by an
NPC or object this character may use: Hamuul Runetotem and Nara Wildmane
before Leaders of the Fang; Allegiance to the Old Gods, the Damp Note handed to
Je'neu Sancrea, before her quest for Lorgus Jett), which are then done on the way as its prerequisites; a quest done on the way
to another is neither a take of its own nor carried; one with a prerequisite the
guide cannot start out here (not in the log, and started by an item neither in
the bags, nor given by a quest before it in the chain, nor dropped outside as
above, or with no placed giver or turn-in: The Unsent Letter, Edwin VanCleef's
drop, before Bazil Thredd; Finkle Einhorn inside Blackrock Spire) is not taken
before the run, nor counted as `later` (that is the level's); each with its open
prerequisites (`Lookup.QuestChain`: all of `pre`, one
of `preAny` this character can take, in the order they are done, the whole
chain however long: each quest once, so a cycle in the data ends the walk), and
the open breadcrumbs of the page's chain, each right before the prerequisite it
leads to (a chain quest no quest of the chain names as a prerequisite, an errand
this character can take now, turned in at that prerequisite's giver; The
Greenwarden from Menethil Harbor before Tramping Paws, #1226; its accept carries
`closedBy`, the quest it leads to, in `plan.closedBy`). A breadcrumb to a quest
the plan takes anyway (a quest of the plan with no objectives that none of its
quests names as a prerequisite, turned in where another quest of the plan is
given) is then left out of `take` and of `pre` when it is a detour: its giver on
a continent no other stop is on (where the player stands, the entrance, the
other givers and chain turn-ins), or its cheapest insertion on the way from any
of those stops to its target, min T(A, giver) + T(giver, target) - T(A, target),
over 300 seconds (Castpipe's Task in Stonetalon and Klockmort's Essentials in
Darnassus for a Stormwind player's Gnomeregan quests; the sweep's taken
breadcrumbs cost at most 185 s, its detours at least 479 s), or over 150
seconds when it is a delivery across the sea (its giver on another continent
than every one of its targets): from Stonetalon Peak, Castpipe's Task costs
200 s and is left out (#1402); Tabetha's Task at the Undercity's mage trainer,
100 s for a player in the Undercity, stays. `plan.breadcrumbs` says how each
was judged (`detour`, `far`, `sea`, `taken`). The giver
is `Dungeons.Giver(pq, from)`: the page keeps one (the Codex's first), so a
quest several NPCs give goes to the one of the character's side nearest the
player (`Lookup.QuestEnd`, which takes an NPC of the other side only when no
other is known and marks it `hostile`; Tabetha's Task: the mage trainers of
both sides), never to one of the other side; the quest card and the map's
giver markers show the same giver.
`Dungeons.PickupGuide(key)` orders them as the cheapest path by
`ns.TravelCost` from where the player stands, through every stop, to the
entrance (`Dungeons.PlanStops(stops, from, finish, travel) -> order, cost`:
the stops at hand first, those no more than `AT_HAND` (15 s) of travel from
the player, nearest-next, as a stop beside the player costs at most twice
that over the cheapest path (#1593: out of Ragefire Chasm beside Neeru
Fireblade, the hand-in guide went to Thunder Bluff first); then an exact
search over the stops done and the last one, up to 12 stops; above
that nearest-next, then single stops moved while the path gets shorter). A
nearest-next walk with the entrance only appended left a city and came back
to it (Thunder Bluff, Orgrimmar, the Undercity, back to Orgrimmar for
Ragefire Chasm); the planned path goes Thunder Bluff, the Undercity,
Orgrimmar and in. Stops: each prerequisite once, after the one before it in
its chain (a full quest step, `Lookup.QuestStep`, from its giver nearest the
player; the player then stands at its turn-in), and a giver once per set of
prerequisites its quests wait on (one step with an accept per quest; the
giver comes up again for a quest still waiting, and visits to the same giver,
or to givers within 60 yards of one another (the leveling stop's reach,
`SAME_STOP`), in a row are one step). The last step names the carried quests in one line,
its note (#1591: not a row each above the way in), goes to the entrance and
says where the hand-in guide is (a note naming
`/polestar dungeons <name>`). Nothing to take: nil, "nothing". The route is
kept per character (`CharState().dungeonPickup[key]`, the stop keys in
order) and used when the guide is rebuilt without a position
(`Dungeons.OrderStops(stops, from, finish, field, key)`, shared with the
hand-in guide). It is a Lookup planner kind
(`Lookup.RegisterPlanner("pickup", build)`): `Dungeons.PickUp(key)` ->
`Lookup.Guide("pickup", key)` registers it as `lookup/pickup/<key>` (pack
"lookup") and opens it in a new tab, and a saved tab of it is rebuilt at
ADDON_LOADED like Lookup's own; it is gated by `dungeons.enabled`, not
`lookup.enabled`.

The hand-in guide is the run's other half (`addon/Polestar/Dungeons/Handin.lua`,
planner kind `handin`, `lookup/handin/<key>`, `Dungeons.HandIn(key)`).
`Dungeons.HandinPlan(key)` sorts the page's quests in the log: `hand`
(objectives done, by `Compat.IsQuestReadyForTurnIn`, or a delivery with no
objectives, or only talk lines left: each open quest-log line a talk
objective of the Codex quest at a placed NPC of the character's side, kept
as `talks` with the line's `oi`, as The Glowing Shard's Sputtervalve in
Ratchet, #1326; turned in outside at the page's ender, else the Codex ender
nearest the player), `unfinished` (any other line open), `inside` (turned
in inside the dungeon) and `unplaced`, and a page quest handed in at one talk
(`direct`) joins `hand` once the bags hold every item it asks and its giver
would take it (`Lookup.QuestBlock`, `Dungeons.PreDone`), its turn-in goal
`direct` (#2241); it searches no follow-ups, so the
page can ask for it on every render. `Dungeons.HandinFollowUps(plan)` adds
the quests the `hand` quests open, then those that each follow-up handed in
on the way opens, level after level (Ragefire Chasm's Horde trip: Thrall's
quest to Neeru Fireblade, then Neeru's back to Thrall; the Ruins of
Lordaeron's Unending Torment chain) (`Codex.FollowUps(id)`: the quests whose
`pre` or `preAny` name
it, one scan of the quest records per id, kept until the quest chunks
change): every `pre` done or handed in here and one of `preAny` likewise,
takeable now (`Lookup.QuestBlock`: faction, race, class, level), not done or
in the log, from the NPC or object a quest it waits on is turned in to or
one within 60 seconds of it (`ns.TravelCost`). Its turn-in (and errand) is
routed only when it adds no more than `Dungeons.DETOUR` (300 s, the pick-up
guide's breadcrumb limit) to the trip: from its giver through the errand to
its ender (the first leg the planner's way, a Hearthstone bound there or a
class teleport included: `Nav.EstimateTravel`'s `later`) and on to the
nearest place the trip goes anyway, less the way there straight; or, for one
follow-up, its way alone as the trip's last stop (the trip has no fixed end).
A follow-up's talks and placed events are its errand too (Eitrigg's Wisdom's
council with Eitrigg in Orgrimmar). Over the limit (Uldaman's Horde trip:
Seeing What Happens to the Uldum Pedestal in Tanaris; Eitrigg's Wisdom from
Kargath to Thrall without a hearth in Orgrimmar; with one it is led there) it
is only accepted, and its accept says where it is handed in and what it leads
to: what of that is inside where, else its titles (under the accept of
Eitrigg's Wisdom: "Hand it in to Thrall, Orgrimmar. Next run: Head of Rend
Blackhand in Blackrock Spire."; "… Leads to “Uthel'nay's Reply”."). A follow-up that is one of
the dungeon's own page quests done outside it, whose objectives are all
errand items, gets an `errand` (#2173, Unending Torment's three Undercity
items). An errand item is one no instance's NPC or object gives (that is the
run's) and that an NPC or object spawned outside gives at least 25 % of the
time, or of no known chance (placed at its nearest spawn), or that a vendor
of the character's side sells (the nearest): a collect goal each ("Collect
Toxic Skullcap from Tawny Grisette"), then its turn-in at its ender. A quest
in the log of that kind whose earlier part on the page is done (`errands` in
the plan, a check that places nothing; a quest taken before the run is the
run's) gets the same errand and turn-in when the guide is built. Any other
unfinished quest turned in outside whose open objectives are all work out in
the world (`Dungeons.WorkLeft`, the pick-up guide's goals, placed from the
way in: Maraudon's Shadowshard Fragments and Vyletongue Corruption after the
run) gets that work as an errand too, its step's note the Codex's `how`; one
with an objective or part only an instance gives still open (The Pariah's
Instructions' fourth and fifth gems) gets "Not finished yet" with what is
left inside ("…: inside Maraudon."); any other unfinished quest, one turned
in inside the dungeon too, with what it still needs by name and count
("Not finished yet: “The Love Potion”. Still to do: 4 Gromsblood, …"). A
quest whose public mechanics have the `timed` kind (the Codex's `timed`, `w`
in the pack: Mother's Milk, whose "Milked" ticks at Ragged John only while
Mother Smolderweb's poison is on) and whose placed event is still open is led
first: every other stop but those its turn-in waits on comes after its
turn-in, and its `how` is the event step's note. A follow-up the trip accepts
whose objectives (or their parts) only an instance gives, or whose ender has
no place but inside one, needs another run: its accept's note says what and
where ("Next run: Emperor Dagran Thaurissan in Blackrock Depths."; Hearts of
Zeal on Razorfen Kraul's trip: "Next run: Heart of Zeal in Scarlet
Monastery."; Necklace Recovery, Take 2: "Next run: Remains of a Paladin in
Uldaman."), and the stop asks first what to do with its chain. The trip's
guide is the `handin` guide kind (`GF.REGIONS.handin = { "step", "nextrun" }`);
its step keeps `nextRun`, a chain each such accept (quest, title, the instance,
the chain's quests from it on and their XP, and the run of the instance it is
done in of how many, all from `Dungeons.ChainRun`, so the figures are
`Dungeons.RunPlan`'s whatever the run already did). The region
`nextrun` (`Engine.KindModels.nextrun`, Core/KindDungeon.lua) stands for the
accept while the chain is undecided ("This chain continues in another run",
"“The Fate of the Kingdom” is done inside Blackrock Depths.", "Run 2 of 3:" first
for a chain of three runs or more): Pick it up for my next run
(`CharState().nextRunPicks`) gives the accept its row back; I'm done with
this dungeon (this chain, for another dungeon's) is `Engine.SkipQuest` of the
quest, its accept read as skipped so the stop is done with its turn-in, the
region one "Left out: “…”" line with Unskip it. Nothing unfinished: the trip is
as before.
`Dungeons.HandinGuide(key)`
makes a stop per turn-in place (its turn-ins, then the follow-ups that same
NPC gives), per NPC a `talks` line is at (a talk goal on that line, before
the turn-in place of its quest), per other follow-up giver (after the
turn-ins it waits on) and per errand (a step titled with its quest, after the
stop that gives it, before its turn-in),
ordered by `Dungeons.OrderStops` with no fixed end (`CharState().dungeonHandin[key]`) from where the
player stands, or, inside the dungeon where the client gives no position, from its entrance (where the
run ends: the givers nearest the way out first);
the last step lists the rest as notes ("Not finished yet: …", "Turned in
inside the dungeon: …"). Nothing routable: nil, "nothing", and
`Dungeons.HandinText(plan)` says why in one line. `Dungeons.HandIn` puts the
guide in the tab of the dungeon's pick-up guide when that one is finished or
at its last step (its job ends at the entrance; with six tabs open that tab
is closed first to make room), else in a new tab. A
finished pick-up guide's "Guide complete" panel (UI/GuideFrame.lua) offers
"Hand in the quests" while the dungeon has quests in the log. Its way in (the
entrance `goto`, `run` = the dungeon's key) is done inside the dungeon however
the player got in, and while `Dungeons.Run.BackIn(key)` holds (out of the
dungeon before the run is over: its last encounter boss alive, a quest of its
page with objectives open, out less than `Run.RESUME`, the instance not reset,
no other guide opened since) it is live again whatever arrival or latch stood,
"Back into Shadowfang Keep" with the arrow to the entrance (#4869); the player's
own tick still counts.

Attunements and keys (`addon/Polestar/Dungeons/Attune.lua`, planner kind
`attune`, `lookup/attune/<key>:<id>`). A page's `attunement` list (Codex,
"Dungeons and raids": `tools/lib/codex/attunements.js`) is read by
`Dungeons.Attunements(key, faction)` (faction "A" | "H" | nil: the entries
of that side and the side-free ones). `Dungeons.AttunementState(a)` gives
this character's state per step: a quest `done`, `ready`, `log`, `open`,
`locked` (a step it waits on, `after` all, `afterAny` one, is not done),
`level`, `rep` (the quest's standing, `Compat.GetFactionStanding`), `na`
(faction, race or class through `Lookup.QuestBlock`) or `skip` (an
alternative not taken: of `any` goals the one whose standing fits best, the
highest first; a `preAny` sibling of a done one); a quest that ends the
chain at its accept (`accept`: Heart of Disruption, which hands over the
Dalaran Sewer Key) is `done` once in the log; a drop, chest, gift or use is
`done` once its item is owned (`Compat.GetItemCount(id, true)`, the bank
included) or the quest it starts is taken; a standing once reached. The
attunement is `done` when its item is owned (a key, the Drakefire Amulet,
Aqual Quintessence) or, item-less, when its goals are done (one of them with
`any`); `goalDone` with no item says the key was lost. `Dungeons.AttuneGuide(key, id)`
makes a stop per quest still to do (`Lookup.QuestStep`, with any open
prerequisite `Lookup.QuestChain` finds that the list lacks), each after the
stops it waits on, ordered by `Dungeons.OrderStops` from where the player
stands with no fixed end (`CharState().dungeonAttune["<key>:<id>"]`). Each
quest step is whole (accept, objectives, turn-in): `Lookup.QuestStep`'s
`opts.inside` places a giver, target, chest or turn-in without a spawn at
the entrance of the instance it is in (the Codex NPC's or object's
`instance`, else the attunement's `inside` from the cited table) and the
step's note says what is inside where, after the quest's `how` (our public
mechanics words: the Core Fragment by the Molten Core portal, Squire Rowe
before Reginald Windsor, the Amulet of Draconic Subversion for
Emberstrife); without it such a quest would be a lone "First do the quest"
note, which the Engine passes as done. An accept above the character's
level stays, the Engine's detail adding "from level N"; a quest whose
standing this character lacks starts with a rep goal for it (Agent of
Hydraxis, The Dread Citadel). An `accept` step is its accept alone, its
note saying to keep the quest in the log. A drop
or chest is a collect step at its NPC or object (inside an instance: at its
entrance, with a note naming it), a standing a rep step, a gift a talk step,
a use a use of the `from` item and a collect of the made item where the
named NPC stands (the Engine closes the use with that collect), each after
the quest before it in the list; the last step holds the note and
the entrance. Nothing left: nil, "done"; the other side's attunement: nil,
"nothing". `Dungeons.Attune(key, id)` opens it in a new tab.

## UI — guide window, hub and options

### Options registry

Any module adds settings to the settings window without touching UI files.
The rows are the settings window's alone, so none is built at login: every
page lives in the window's addon (`Polestar_Options`, load on demand) and
registers as it loads, a core module's rows included (`<Module>/Options.lua`
there, guarded on the module: `Nav`, `Maps`, `Quests` with the Group rows,
`Gear`, `QoL`, `Lookup`, `Dungeons`, `Rares`, `Talents`, `Alts`, and
`UI/GuideOptions.lua` for the Gamepad page, the journey and Questie; they load
in core's order, before the window and its pages). Reading
`Widgets.OptionsRegistry` loads that addon (out of combat), so it holds every
row.

```lua
Polestar.RegisterOptions({
  page = "Quests", icon = "icon-accept", order = 30,      -- sidebar page (created on first use), its title as shown
  key = "quests",                                           -- optional: the page's stable key (default: made from page)
  group = "guiding",                                        -- optional: guiding | look | setup | about (default: by order)
  general = true,                                           -- optional: a page for all of Polestar (Theme): its rows come before a module's of the same label in a search
  tab = "Map", section = "Markers",                         -- tab row entry and section (a card)
  toggle = { kind = "toggle", key = "qol.markers", label = "Markers", help = "One line." }, -- optional: the section's on/off, in its header
  shown = function() return Polestar.Get("nav.lineStyle") == "sparkle" end, -- optional: hide the section's card (a mode's settings)
  preview = function(host) return frame end,               -- optional: the tab's live preview, pinned over its rows (below)
  lead = true,                                              -- optional: this tab is the page's lead tab (Essentials, below)
  jump = { tab = "Markers", section = "Quest markers" },   -- optional: a More link in the section's header, to that tab and section
  columns = { "World map", "Minimap" },                    -- optional: a caption over each half of the section's rows
  move = "flightTimer",                                     -- optional: a Move in the header for that frame (a mover key, below)
  link = { text = "Lead:", page = "guidewindow", tab = "Window", to = "Look \226\128\186 Guide window" }, -- optional: a row over the tab's sections, `to` a link to that page's tab
  controls = {
    { kind = "toggle",   key = "qol.mapObjectives", label = "Objectives", help = "One line: the tooltip.",
      search = "map pins, icons, markers",                              -- optional: English words players may search with
      new = "0.3.7",                                                    -- optional: the release it came in (a ring in the row's gutter)
      info = true,                                                      -- optional: an (i) after the label (1-2 a page at most)
      move = "launcher" },                                              -- optional: a Move on the row for that frame (below)
    { kind = "slider",   key = "qol.markerScale", label = "Size", min = 0.5, max = 2, step = 0.05, format = "%.2f\195\151", -- example key
      release = true,                                                   -- optional: write when the drag ends
      extras = { { kind = "color", key = "qol.markerColor", label = "Colour", alpha = true },  -- inline after the control, left to right
                 { kind = "toggle", key = "qol.markerGlow", label = "Glow" } },               -- (a 20px chip; a small switch)
      more = { { kind = "toggle", key = "qol.markerOutline", label = "Outline" } } },        -- behind the row's cog, in its popup
    { kind = "dropdown", key = "gear.spec", label = "Weights", choices = { { value = "auto", label = "Automatic" }, ... } }, -- example key (the real one is gear.spec.<CLASS>)
      -- choices may be a function (choices that come and go); get()/set(v) may stand in for the path;
      -- a choice's preview(value) puts a speaker on its row in the list that plays it without picking it
      -- (a sound list), and resting the pointer on the row half a second plays it too
    { kind = "font",     key = "ui.font", label = "Font", choices = { { value = "inter", label = "Inter", font = path }, ... } },
      -- a dropdown whose names are drawn each in its face (`font`: the file; nil: the face in use)
    { kind = "cards",    key = "ui.skin", label = "Skin", choices = { { value = "halo", label = "Halo",
      draw = function(art, value) end, disabled = fn, note = "Not loaded" }, ... } },  -- or no key and get()/set(v): a preset
      -- picture cards, across the row: draw paints a card's picture once into `art` (W.CARD_W - 2 by W.CARD_ART)
    { kind = "color",    key = "qol.trailColor", label = "Trail", alpha = true, -- example key
      shown = function() return r, g, b end, source = function() return "Scheme" end, linked = { "other.key" } }, -- example key
      -- shown: the colour in effect while the key holds none; source: where it comes from (in the tooltip);
      -- linked: paths a cancelled pick restores too; alpha: with an opacity, stored { r, g, b, a }.
      -- The row takes a typed hex and opacity, and offers the colours picked last (PolestarDB.recentColors);
      -- a right-click on one keeps it as a favourite, shown first in an accent edge and out of the recents'
      -- turnover (PolestarDB.pinnedColors, W.PinColor), and after a change the colour the row held before
      -- stands nearest the chip, a click going back to it.
      -- Right-click resets (sliders too; a slider's value takes a typed number).
      -- A dragged slider lands on its default, zero inside its range and the value it shows as 100% when the
      -- thumb passes within 6 px of one (`W.SliderSnap`; no magnet where the steps are farther apart, never
      -- for the wheel, the gamepad or a typed value).
    { kind = "button",   label = "Reset lockouts", help = "One line.", onClick = function() end, wide = true },
    { kind = "binding",  action = "POLESTAR_NEXT", label = "Next step", help = "One line." }, -- a key binding row (UI/GamepadGuide.lua)
  },
})
```

**Layout** (DESIGN.md "The Row Rule"). A section is a card across the body:
a 36px header with its title (heading) and, at the right, its `toggle` (a switch), a
Reset link while one of its settings is off its default (more than three ask
first, `O.ResetSection`). A reset can be taken back once: a row's right-click (every kit row
resets through `W.ResetSetting(path, get?, set?)`, which hands what it held to
the listener `W.OnReset` installs), a section's Reset and Reset page keep what
the settings held as stored, and a chip in the footer says what was reset with an Undo (`O.Undo`) for 10 s; a new reset takes
its place. Reset page (`O.ResetPage`) puts back every setting a control of the
page writes, its row on screen or hidden by its `needs` (a section's Reset
only the rows on screen), and calls `set(nil)` on its rows of state that is no
setting. It reads that state before any setting changes, since a setting's
reset can move it (the guide window shown again ends a pause), and Undo puts
the state back first and the settings after, so preset cards (which write the
settings they name) never overwrite a setting put back. Its controls run as
halves of 36px rows, two to a row with a hairline
between (one a row below a 760px body); `wide = true`, picture cards and the
search results take a whole row. A half is the label and the control, no
description: `help` is the tooltip (`O.TipOf`: the help, where its colour
comes from, why it is off, "Right-click to reset." while off its default, and
on a search result its page path), shown 0.25s after the cursor arrives.
`extras` (at most one colour and one on/off) sit inline before the control in
fixed columns (right to left: swatch, switch, cog, left of a control zone as
wide as the widest control, an empty column keeping its place), each its
own setting with its own tooltip and right-click; `more` sits behind a cog
(`O.ShowMore`) that opens a popup of single-column 30px rows by it, with a
dot while one of them is off its default. The first change ever of a
setting whose row has a cog pulses that cog's dot and says in a callout by it
(`W.Callout`) that more of its settings are behind it, once on the account
(`PolestarDB.optionsCogHint`, also set by the first cog opened). While a section's toggle is off
every setting in it is stopped (its marks at 40%, its label and value in
textMuted, legible) and its tooltip says so; a section's `shown()` hides
its card, worked out again on every setting change; a `child`
(no longer indented) is the next half and keeps its own `disabled`; an
extra's `disabled` is its own (a row's does not reach its extras). The
gamepad reaches a row's extras and cog after the row; A on the cog opens its
popup, which holds the gamepad until B. `O.Controls(page, tab)` maps keys to
widgets, extras and header switches included; `O.MoreControls()` those of the
open popup. A custom page builds the same parts with `W.SectionCard`,
`W.CompactRow`, `W.HeaderSwitch`, `W.InlineSwatch`, `W.InlineToggle` and
`W.Cog` (all but `W.CompactRow`, which Quick settings shares, are the
settings' addon's own: `Polestar_Options/UI/Controls.lua`, with `W.Swatch`,
`W.Cards`, `W.ActionRow` and `W.ActionTile`). Search results stand in a card per page, tab and
section, the best first, the chevron to the row in a gutter inside the card;
a result its section's toggle stops comes after an equally good one that
works, its card carrying that toggle in the header. A setting that places a
frame on screen carries a Move (`move` = the frame's mover key in
`UI/Movers.lua`): on the row a move glyph in the extras' Move column (after
the cog's), or in its section's header after the toggle. `O.MoveFrame(key, lit)` hides the window,
opens Move frames with that frame's box picked and pulsing
(`Movers.Unlock(key, { pulse, back })`; an alert in the alerts' line picks the
line, the spec's `via`), and when the session ends brings the window back on
its page, search and scroll with the row or section lit. Move is off while the
frame has no box (`Movers.Movable(key)`) or its setting is.

The window's header carries a "New settings page" switch (`Polestar_Options/UI/Grouped.lua`,
`UI.Options.Grouped`; `PolestarDB.optionsLayout` = "grouped", account-wide, off by default): after Menu
scale on the current page, first of the icon buttons beside the search once on, narrower than 1000 px
the switch alone. A tool of the header with `psHeadAfterScale` stands between the scale and the close
button (`W.HeaderScale`). The switch only keeps the choice; `UI.Options.Kit` hands another layout the
window and the page it shows.

Switched on, the new page (`UI/Grouped.lua`, the same rows from the same registry) lays the window out in
fewer doors: a sidebar tree of groups (`G.TREE`: Guiding, Look, Quality of Life, Setup) with each page's
changed count, Expand all (`PolestarDB.optionsNavAll`), an icon rail with fly-outs (`optionsRail`), live pinned
settings, About and Guiding Stars, and the profile card at its foot; each page's own tabs as folder tabs; a search-first header (a "Group > Page"
crumb, the wide search, the switch, Peek, Fold, Reload UI and the ··· menu for Settings scale, Move frames and the
resets, Undo beside the crumb) with no footer; an All / Changed filter (Changed: one card per page with
changes); a jump index for tabs of more than 30 rows; Legend card headers with their changed count and Reset
and a pill for a module's switch; and the live preview of a page beside the rows (`optionsPreviewHidden`).
`UI/Kit.lua` holds the widgets only this window uses (`W.PinControl`, the sidebar's pin and profile rows
`W.NavParts`, `W.ShellNavRail`, `W.ShellFlyout`, `W.FolderTabs`, `W.LegendHeader`, `W.PillSwitch`,
`W.HeaderMenu`), so `Theme/Widgets.lua` stays small and nothing extra loads at login; `W.ShellNav` calls them
only for rows this window gives it (`part`, `W.NavRowAfter`, `W.NavRowEnter`). `UI.Options.Kit` hands the layout the registry and
the window's own builders; `O.Select`, the sidebar, the search, the relayout, LB / RB and a jump to a row ask
`UI.Options.Grouped` first while it is on.

On the new page Guide, Questing, Quality of Life, Guide window and Alerts & toasts open on an Essentials tab
(`UI/Essentials.lua`, `G.ESSENTIALS`: each page's picks by key), first in the tab band with the star. Each row is
a reference to its home row (`O.Ref`): the same setting, changed in either place; search, the counts, the
Changed view and the resets see the home alone. A row's `psAfter` frame (a muted link after the label, laid out
by `W.LayoutCompact`) names the home's tab and opens it. On Guide window and Alerts & toasts the page's Presets
and preview come first. The current page keeps its own tabs.

**Essentials, references and presets.** Each Look page opens on its lead
tab, Essentials: a spec with `lead = true` puts its tab first, whatever
registered before it, with a star before the label and a short upright
hairline after it. Essentials holds the page's presets or style cards, then
at most ten controls, each a **reference** to its home row on a deeper tab:
`Polestar.UI.Options.Ref(kind, key, fields)` makes one (`ref = true`, with the
kind and key the registry checks). A reference takes every other field from
the home control with that key (label, help, range, choices, extras,
disabled, needs), found on first use (`O.HomeOf`; on its own page first),
and keeps its own `page`, `tab`, `section`, `more`, `new`, `child` and every
`ps*` field; fields given beside `ref` win (a shorter label). A reference
with no home is not shown. Search, new rings and `O.AllControls()` count
homes only (`O.References()` lists the references); a reference's tooltip
ends with its home's path, and over a whole page `O.Controls` maps a key to
its home row. An Essentials section's `jump = { tab, section }` puts a
"More" link with a chevron in its header that opens that tab with that
section scrolled under the top and lit (`O.ShowSection`). `columns =
{ left, right }` lays a 24px caption row over a section's two halves, for
two places that take the same settings (world map | minimap).

**Presets** (`Polestar_Options/UI/Presets.lua`) are a picture-cards control
with no key of its own: `O.PresetCards{ label?, help?, presets = { { value,
label, set = { [key] = value }, draw = fn(art, preset, values), help }, ... } }`.
Picking a card puts every key any of the row's presets names back to its
default, then writes the card's own values (only what changes, so each
change paints once); keys no preset names stay as they are. A card is lit
while the settings are exactly its values, none while the look is the
player's own; the first preset is the defaults (`set = {}`), so it also
undoes the others. Its tooltip lists what it sets (`O.PresetSummary`: "Pin
size 150%, Numbers 120%"). Its picture is drawn by the element's own look
code with the preset's values (`O.WithSettings(values, fn)`: `Polestar.Get`
answers them while fn runs; `O.PresetValues` gives a card's values over the
row's defaults) and drawn again after every setting or theme change while
it shows. A control's `watch = { [key] = true }` refreshes its widget when
one of those settings changes. The tab last opened on each page is kept in
`PolestarDB.optionsTab[<page key>]` (account-wide, not a setting: profiles
and resets leave it) and the page opens there again; a first visit lands on
the lead tab.

**Preview hotspots and lights.** A preview may make its parts lead to their
settings: `f:Hot(region, key)` on its band (or `host:Hotspot(region, key)`,
`Polestar.UI.Options.PreviewHotspot(frame, region, key)`) lays a button over
`region`; under the cursor a 1px accent outline goes round it and the tooltip
names the setting; a click opens its row (`O.Jump`, the tab on screen first)
and lights it. The first preview with hotspots says "Click a part of the
preview to find its settings" in its hint line until the first click
(`PolestarDB.optionsPreviewHint`). The other way round, the pointer on a row
(or its extras or cog) lights every hotspot of that setting and every part a
page lights for it, `f:Light(key, region, ...)`, an accent outline and a soft
wash, until it leaves (`O.PreviewFocus` -> `P.Focus` -> `P.LightUp`); a light's
frame is made the first time it lights. `f:LightEdge` lights with the outline
alone: a big part, or one outside the band (the Theme page lights the
settings window's own sidebar, border, header band, haze and rim);
`f:LightRing` with an outline standing 3 px off a part drawn in the accent
itself, where an outline on it would not show; `f:LightEach(key, fn[, ring])`
lights the parts `fn()` returns as the row is hovered (what comes and goes
with the page on screen). A light whose part is not showing stays dark. A
setting that paints every surface lights every surface it paints: Theme >
Accent rings the band's accent parts (the guide window's open tab, the
current goal's bar and glyph, the progress bar, the heads-up card's stripe,
ring, headline and badge, the cards' primary buttons, the rare alert's time
bar) and every part of the settings window in the accent at that
moment (the emblem, the open page's row, the open tab's underline, the
sliders' fills, the switches that are on, the chips, a focused box's ring)
and the gamepad's focus ring. Every
setting on a Look page lights at least one part of its tab's preview (a test
walks them all; the game menu's button, drawn in the game's own menu, is the
one exemption). The pointer on a row also calls the preview frame's optional
`f:Focus(key)`, so a preview can show the part that setting draws (the Guide
window page scrolls its cropped window there).

Controls read and write `Polestar.Get/Set`; `disabled = function() return bool end` is optional;
registered labels and help are searchable (below, "Settings search"). A `label` may be a function, asked
when the control is drawn or searched (a name in the client's language that
is not loaded at registration, `Names.Instance`). A toggle with `get()` and
`set(on)` and no `key` holds state that is no setting (per character; a
slider, dropdown or picture cards the same, the cards' `get` naming the preset in use): it
reads and writes through them, right-click and Reset page call `set(nil)`.
Discovery → Dungeons → "Dungeons in leveling guides" is one: a dropdown per
dungeon the character's guides have steps for (`Dungeons.ROUTE`, Map id and
English name, the Codex's instances and Forever's new ones; `Engine.GuideDungeons`,
read at login and again on `GUIDES_REGISTERED`), As for all dungeons (none),
Run it or Skip it, writing `Engine.ChooseDungeon`; "As for all dungeons" is the
setting `behavior.dungeons` on Guide → Automation ("Dungeons in my route").
Neither shows while dungeons in the route are held back (`ns.dungeonRoute` false).
Quality of Life → Game → Game options leads with the other kind: the game's
own state. "Increase game image quality" (`QoL/Options.lua`) reads the client
CVar `ResampleAlwaysSharpen` and writes it only on a click (in combat, at
`PLAYER_REGEN_ENABLED`); its `set(nil)` does nothing, so no login, profile
switch, import, right-click or reset ever writes it, and the client keeps it.
`needs` hides it on a client without the CVar. The section's other rows are
second homes of the client options on Quests (Instant quest text, Hide combat
errors, Hide the game's quest tracker). Its effect check puts it back with
`restore` (`settings-effects.rs`). Pages sort by `order`; Recorder and
About always close the list. A page or tab with no available control is left
out of the sidebar and tab row. Every row resets to its default on right-click (but the game's own, above),
and a row off its default shows a reset arrow in its label's gutter, in the changed dot's place
(`row.ResetB`, made the first time it is needed by `markRow`, Theme/Widgets.lua): its tooltip names the
default (On or Off, the slider's text, the choice's or card's label, the colour's hex), a click resets that
one setting through `W.ResetSetting` (so the footer's Undo offers it back), and it goes once the setting is
at its default. It is no gamepad stop of its own (`psPadSkip`): the gamepad's reset (Y) on the row does
the same.

**New settings.** A setting's `new` puts a 6px accent ring in its row's
gutter while the row is at its default (off it, the reset stands there), and
its page's sidebar row carries one ring, no count, until the page is opened (a
page with nothing new carries the changed dot instead, while one of its
settings is off its default; never both):
`PolestarDB.optionsSeen[page key]` keeps the newest `new` release seen there
(account-wide, not a setting, so profiles and resets leave it). A fresh install
sees nothing new: core's `UI/OptionsLoader.lua` starts its record as
`{ ["*"] = true }`, and the window's first opening takes that as the newest
`new` release among its settings, seen on every page. The rows' rings keep
through the session the page is first opened in (they read the seen state as
it was when the window first opened), and go the next.

**The pinned preview** (`Polestar_Options/UI/Preview.lua`, `UI.Preview`). A
tab's `preview(host)` is called the first time the tab shows, with a host
frame in the shell's preview slot (`W.ShellPreview`, between the tab band and
the scrolling rows); it returns a frame `f`, laid out across the whole main
column and pinned there: the rows scroll under it, and the scroll area is
anchored anew when its height changes (`Layout` runs again after every
setting change while the window is shown, and on a new size or font). It
takes at most 55% of the body's height (`P.MAX`) and is never cut off. A
preview draws the real elements with the current values in a sandbox of its
own (the module's own builder or paint code, never the live instance) at
their true size, and repaints itself only while shown.

Every Look tab's preview is a band, `P.Band(parent, opts)`: the element the
tab sets and nothing else, at its real size (1:1 on the game's UI scale,
`f:TrueScale()`), centred on the element itself on the window's plain ground
(`bg`), the band only as tall as it: 20 over and under, the element, its
states' labels (12px Label, textMuted, 10 under its foot, `f:Label`), and at
most one hint line. The page sets `f:Content(width) -> w, h, place(left, top,
k), labels` (its natural size, what puts it there at scale k, its labels'
centres). `opts.picker` (`{ choices, get, set }`) puts a centred 220 x 28
dropdown 14 over the element (a tab that sets several elements: the one
shown, the window's shared popup menu); `opts.play` a small Play button
hanging right of the element, its foot on the element's (8 under its right
end on a band too narrow), so the element stays centred (`opts.playLabel`
names what it plays instead: a tracker's "In a fight"); `opts.watch` the
setting prefixes that lay it out again at once while it shows and on its
next show otherwise (a theme change too). An element wider than the band
less 24 a side, or taller than its room (55% of the body less the band's
parts), is placed at the k that fits, every part alike, never over 1, and
the hint line says so ("Shown at 86% to fit"); else the hint line is the
hotspots' one-time hint until the first click on a part; else there is
none. No chrome: no "Preview" label, no Live mark, no backdrop to pick (the
old pick, `PolestarDB.optionsBackdrop`, is cleared the first time the window
opens); the slot's own hairline under it. `P.Snap(f, v)` puts a point on a
whole physical pixel.

Map pins and Route lines draw on the map hero, `P.MapHero(f[, scene,
mapLabel])`: a sharp 1:1 crop of a zone's world map (`P.SharpArt`,
`UI.ZoneArt` at its tiles' own size, a hairline and a soft inner shade,
`P.InnerShade`) and the game's 140 px minimap (its ring over the client's own
minimap tiles by file id under a round mask, the player's arrow in the
middle), side by side, labelled; `P.HERO_SCENE` is Map pins' scene (Elwynn,
in the map's pixels), `P.HeroWorld` takes a scene's point to world yards.
Route lines' scene is the Barrens (up the road to the Crossroads, a flight to
Ratchet, the boat out), its rides' colours the line under the map
(`mapLabel`). The Guide window band crops: a window taller than its room is
cut there, faded into the band's ground over 28 px (`UI.GuideWindowScene`,
which also draws Theme's guide window, cut under its goals) and scrolled to
the part the hovered row edits (`f:Focus`; the parts' places from the
window's own `GF.Placed()`); a part the crop would cut through is left out
(no text cut in two at the foot or, scrolled, the top), its ground running on
under the fade. The window there is the guide window itself: a copy drawn by
its own code (`UI.GuideFrame.Copy`, below) and fed a sample step.

The Look pages' bands: Theme (Essentials, Colour, Text, Frames), its three
surfaces side by side (the guide window cut under its goals and
faded into the panel; the heads-up card; the rare alert), at 86% to fit in
the default window; its Names tab, a card of every subject's name in its
colour. Guide window, the window alone. Arrow, the dial on its way, closing
in and in combat (Look: arrived too; Text: on its way alone). Map pins
(Essentials, Pins), the map hero, its preset cards the same scene on a sharp
crop; Icons, the icon pack's marks on the same map. Route lines, the map
hero with the Barrens route. Buttons, Essentials' dropdown of the action
button set as laid out, the floating button and the minimap button; Action
buttons, the set out of combat and in combat (its dropdown or the travel
button's row picks the travel button, alone); Launcher & minimap, the two
side by side. Alerts & toasts, each alert alone with Play on its own tab,
Essentials' dropdown of them (the rare alert and the transport banner in
their line while alerts line up). Trackers, Essentials' dropdown of the
trackers, the journey and the level mark (a hovered row picks the one its
setting draws); Travel, the flight timer and the journey; Instances & XP,
the instance tracker and the level mark on an XP bar; Party panel, the
panel alone. A band shows a part's hotspot only while the part shows.

A registered page's own frame (`f:Layout(width) -> height`) keeps that
contract: laid out across the column, shown whole at the scale that fits past
55% (laid out again for the width that scale gives, so its parts keep their
proportions), and one 12px line under it: its `f.caption` (a string or a
function), with the fit note when it shrank; without a caption, the fit note,
else the hotspots' one-time hint.

One setting may show on two pages: a convenience on its home page and on
Quality of Life, where players look for it (the quest automation toggles,
Faster auto-loot, the quest item button, the minimap button, …). Each page
gets its own control table for the same key (a function that returns a
fresh one, `C.*` in QoL/Options.lua), as the registry keeps per-control
state; both read and write the one setting.

**Settings search** (`O.Search`, UI/Options.lua) finds a setting from a
vague or misspelled hint. Each control's words are worked out once and kept
on it (`psFind`, again only when a label function names it anew): its label;
its key's words (`autoAccept`: auto, accept); its `search` terms and, on a
translated client, its English label (the key of `L` it was looked up
with); its section, tab and page; its help. Words are folded (lower case,
Latin accents dropped, Cyrillic capitals lowered, a few American spellings
read as the labels' British ones), and each two neighbours are also kept
joined ("auto loot" gives "autoloot"). A query word matches a word whole,
as its start, a typo off (optimal string alignment distance 1 for 4-7
letters, 2 for 8 or more; not against help) or inside it (4 bytes or more,
so "lag" is not found in "flag"; a query word still holding non-ASCII text
after folding, such as one Chinese, Korean or Cyrillic letter, has no floor;
a query word that some control has whole or as a word's start, or through its
stem or synonyms, leaves out the controls that hold it only inside a word, so
"ping" never lists the settings that say "shopping", and with nothing better
the inside matches stay, as they always do for a non-ASCII word); filler words
only add to a match, the others must each match something. The filler is
what a question or a request carries, so a player can ask: "how do I hide
the arrow?", "where is the arrow size", "why does it close quest windows",
"can I turn off sounds" each put that setting first. English on every client
(a an the of to in on at and or for my me i is it how do can turn off enable
disable toggle set setting settings option options where want does did are
am be was what why when which who make get change find stop go there way
you your we us please would could should will need just this that its from
anymore, and a contraction's pieces: s t m d ll re ve don doesn didn won isn
aren cant dont doesnt wont isnt im ive), "show me" and "get rid of" (read
as "me" and "hide"), and the client's own language's question words
(`QUESTION` in UI/Options.lua, folded): German (wie wo warum wieso weshalb
was welche wann kann können ich mich mir mein man ist sind gibt es, the
articles, zu um mal bitte will möchte soll muss ändern einstellen finden
machen schalten aus an ab ausschalten abschalten einschalten aktivieren
deaktivieren und oder im in am auf für von), French (comment où pourquoi
quand quel quelle que qu' quoi est ce c' je j' me m' moi mon ma mes on peut
peux puis pouvoir il y t faire fait changer modifier régler trouver mettre
veux voudrais faut, the articles, au aux en pour sur dans et activer
désactiver), Spanish (cómo dónde por porque qué cuál cuándo puedo puede
puedes se yo me mi mis, the articles, de del al es está están hay hago hace
hacer quiero quisiera cambiar poner encontrar activar desactivar y o en con
para), Portuguese (como onde por porque que qual quando posso pode eu me
meu minha, the articles, de do da no na e está fica faço faz fazer quero
mudar alterar trocar achar encontrar ativar desativar ligar desligar em
com para), Russian (как где почему зачем что чтобы какой когда я мне меня
мой моя мои можно могу ли это сделать изменить поменять найти хочу
включить выключить отключить настроить и в на у с к по для а), Korean
(어떻게 어디 어디에 어디서 어디에서 왜 무엇 뭐 무슨 언제 내 나 제 저 수 있나요
있어요 있습니까 있을까요 하나요 해요 하려면 하는 방법 좀) and Chinese, written
without spaces, whose question words are taken out of the text before it
is cut into words, the longest first (Simplified 在哪里 在哪儿 为什么 能不能
怎么样 怎么办 怎么 怎样 如何 哪里 哪儿 在哪 为啥 什么 我的 可以 能否 请问 一下 吗
呢 我 把; Traditional the same in its own characters). Punctuation outside
ASCII (¿ ¡ « », curly quotes, dashes, the ellipsis, the CJK ？！，。、：；
and brackets) is a space. A word that matches nothing of a control's own
tries its **stem**, an English ending off ("accepting" accept, "stopping"
stop, "repairing" repair, "windows" window, "closed" clos), as a whole word
or a word's start at the word's own score, before its synonyms. Scores, highest first: the label's whole word 100 and start
80, the key 75/65, search terms and English label 70/60, section, tab and
page 50/45, help 40/35, typos 30 to 20, inside a word 12 to 5; two query
words that are one joined pair of the control's (neighbours within one
comma's part of its text) add up to 40. A filler word's match, and a pair
with one in it, count a tenth: they tell settings apart, never outrank the
words asked about ("the" in "Hide the arrow with the guide"), so results
are ordered by the score less that tenth first. A setting on a page for
all of Polestar (`general` in its spec: the Theme page) comes before a
module's setting of the same label that the words asked about match alike
(half a point), then the filler decides: "text size", or a German "Wo ist
die Textgröße?", finds Theme's Text size before a toast's or a tracker's. A control
named whole, every word of its label or of one of its search terms of two
words or more asked for (filler aside; whole or its start, or through a
word's other forms or synonyms, never a typo: "slow" is not "Glow"), adds 50: "where is the xp
tracker" puts XP tracker before the tracker's other rows, "arrow" Show
arrow before the rows that only hold the word. A question asking to switch something
(off, enable, disable, toggle, stop, show, hide) adds 30 to a toggle, before
a slider or a choice that matches as well. "Hide" reads Show and Shown at
its own weight (an on/off word is the toggle's own: "hide the arrow" asks
for Show arrow, off), and "turn in" is the one word "turnin". Results keep
their page and tab groups, the best first in each and the group with the
best match first; a setting on two pages comes once, under the first. What
a query word makes of each word is remembered while it is typed on
(64 words at most). With no match the page says so and offers up to three
labels nearest the query as links that search for them.

A query word that matches nothing of a control's own tries its **synonyms**
(`SYNONYMS` in UI/Options.lua): groups of the words players hint with and the
words settings use (bigger, size, scale, huge, tiny; colour, tint, hue;
transparent, opacity, alpha, see-through; font, text, letters; move,
position, drag, unlock, anchor; pin, marker, icon, numbered; border, edge,
frame; background, backing, ground; ping, callout, signal; …), a whole word or a word's start of
the control's (its help aside) at 60% of the score: "bigger pins" finds a pin
size. Each result has a chevron in its gutter: `O.Jump(control)` opens its
page and tab, scrolls its row to 40px under the top and lights it a moment
(`O.Flash`: the accent wash fades in, holds and fades out; shorter with
Reduce motion; nothing runs after).

Typing in the box opens the **search's dropdown** under it
(UI/SearchDropdown.lua, its rows from `O.Matches`); the page on screen stays
until a pick. First the places the words name: a page, a tab or a section
whose name holds every word that is not filler (whole, its start or a typo
off), a name said whole first, three at most; a tab named as its page, a
section named as its tab and a section of references (Essentials) are left
out. Then the best settings across the groups in the search's own order,
each as the setting that matched (an inline setting or a cog's, on its row,
when it matched better than the row's own: "how do I change the colour of
the arrow" is Arrow colour on the arrow's Size row), once, eight rows in all, each its label over "Page · Tab", the words it matches
lit (`O.MatchSpans`: the matcher's own test, word by word, two words run
together and a hint word's synonyms; the label in textDim, those words in
text); then "See all N results". Up and Down light a row (round from either
end) and Enter picks it, as a click does (`O.Go`: a setting through
`O.Jump`, a page at the tab last shown, a tab, a section's card scrolled
into view with its header lit); Enter with no row lit, or See all, opens the
results page (`O.SetQuery`). Escape (a second leaves the box), Tab, a click
outside the list and the box (GLOBAL_MOUSE_DOWN, registered only while it is
open), an emptied box, another page and the window closing close it; the
box keeps the keyboard throughout. With no match it says so and offers the
suggestions as rows that search for them, the box keeping the keyboard. The
list is the window's child (strata DIALOG) on the panel skin, marked as a
menu (`psMenu`: a game look draws a menu's art, Classic its tooltip, not the
box of a card inside the window), in the look's tokens, and opaque in every
look: under whatever the look draws (a translucent tile, the client's menu
art, a skin's paper), `list.Backing` is the look's `menuBg` at full
strength, 3 in from the edge, so the page never shows through it; with a gamepad it holds the D-pad while open (A picks, B
closes).

A query that **starts with a page's name** and goes on ("arrow size",
"quality of life loot"; the name's words in order, filler between them
aside, or run together; on a translated client its English name too) looks
on that page alone for the rest, in the dropdown and on the results page
(`O.Search`'s fourth result names the page), when its best result there is a
fair match by its words alone (without the 50 for a control named whole or
the 30 for a toggle): 50 a word on average, a word whole in its place or its
start in its own words. Otherwise the whole window is searched ("guide window lock"
finds the lock on Guide, not on the Guide window page).

The built-in pages are grouped by what the player is doing: **Guide** (10:
Window, Arrow & routes, Automation), **Map** (30: Guide & quests, Rares, travel & zones), **Questing**
(40: Quests, Rewards & gear, Buttons), **Discovery** (50: Lookup, Dungeons, Rares, Group quests; Dungeons
and Group quests while this character's guides have dungeon or group steps to choose), **Quality of Life** (60:
Quests, Vendors, Travel, Leveling, Social, Game), **Community guides** (70, a custom page:
`UI/Packs.lua`), **Gamepad** (75, registered by `UI/GamepadGuide.lua`:
Navigation, Key bindings), **Guiding Stars** (80, key `thanks`, a custom page:
`UI/Thanks.lua`: three columns, the top supporter, the top contributor and the
top bug reporter on podiums, each over its list (the contributors' merged pull
requests and the bug reporters' confirmed or fixed reports as bare counts, named
in the list's note), then two halves, the translators (each beside its
language, shown through L) and the ideas (each with its pull request or issue),
from `Core/Credits.lua`, generated by `forge release credits` from
`data/credits.json` (Ko-fi supporters in rank order, no amounts; the page
names them only, with no donation link or request, per Blizzard's add-on
policy rule 5; and the `ideas`), the merged pull requests on GitHub and its issues (the top 40
reporters; which reports count: docs/forge/release.md) and the locales' `translators`; `UI.Thanks.HeaderLink` puts "Special thanks
to: <name>", a name drawn anew at each open, at the top right of the hub's
header and in the settings window's footer, opening the page), Recorder, About.
How everything looks has a page per surface in the **Look** group (20-29:
Theme, Guide window, Arrow, Map pins, Route lines, Buttons, Alerts & toasts,
Trackers), registered by the modules that draw them, each tab with a pinned
preview of the real element. The options window
declares every tab and section of the module-filled pages, in order, and the
modules register their controls into them by name (`page = L["Questing"]`,
`tab = L["Rewards & gear"]`, `section = L["Gear advice"]`): Quests, QoL,
Gear and Talents fill Questing; Lookup, Alts, Dungeons and Rares fill Discovery (the switches of the hub's
Dungeons and Characters sections stand on Lookup, beside Lookup's own); QoL, Maps
(flight timer, instances, coordinates, minimap button), Nav (transport alerts, nearby
services) and the options window (trainer reminders) fill Quality of Life. The Hearthstone's two buttons, each
its own switch (`qol.hearthButton`, the one in the action set; `nav.castPrompt`, the travel button on the
arrow, which also goes with the arrow: off with `nav.arrow`, #2009), sit side by side wherever both show: the Buttons page, Questing > Buttons and Quality of Life > Travel
(QoL/Options.lua's pair, `QoL.HearthOptions` for the Buttons page); a settings search for "hearth", "HS" or
"hearthstone" finds the Buttons page's pair first. On the **Map** page (Guide &
quests: Guide, Quest markers; Rares, travel & zones: Rares and treasures, Dungeons and travel, NPC services,
Zones and coordinates) Nav, Quests, Rares and Maps place every map and minimap setting. Every page keeps the
window's layout rules: a section has two rows or more, two halves of a row pair related settings, a feature's
on/off stands in its section's header, and a tab nearly empty folds into a neighbour (checked at defaults by
`every_page_keeps_the_layout_rules_at_defaults`).

A page is opened by its key (`/polestar options <key>`, `UI.ShowOptions(key)`,
`Options.Select`), not its title: the built-in pages give English keys
(`guide`, `map`, `questing`, `discovery`, `qualityoflife`,
`guidepacks`, `recorder`, `about`) so a translated title does not move them;
a registered page without `key` takes one made from its title. Old page keys
(`guidewindow`, `navigation`, `automation`, `quests`, `gear`, `lookup`,
`dungeons`, `rares`; `characters` and `alts` for Discovery's Lookup tab;
`appearance` and `look` for the Theme page, …) reach the page and tab that now
hold their settings (`ALIASES` in UI/Options.lua; a tab not shown, as Dungeons
without dungeon steps to choose, gives the page's first); a page's own key wins
over an alias (`arrow` and `guidewindow` open the Look pages).

The sidebar's page list is its own scroll area (`f.NavScroll`, `W.ShellNav`)
from 12px under the search (or under the band, where the search is in the
header) to the footer bar's line, so the version and stage
chip below it are never crowded, whatever the page count, font or menu scale;
a new selection is scrolled into view, and a redraw with the same one (a
refresh, a guide picked in the list) keeps the place the player scrolled to.
The hub shares it. Its items are
`{ key, label, icon, count, dot, new, changed, indent }`: `dot` puts a warning dot at the row's
right edge instead of the count (a page spec's `dot = function() end`, the
Community guides page while a pack has problems), `new` an accent chip with
that number, `changed` a 6px accent dot before them; `{ heading = true, label }`
is a muted heading over the rows after it, not a choice (the menu's "Community
guides"), and `{ group = true, key, label, folded }` a tree group's 32px header
with its chevron, a choice that folds or opens it (rows with `indent` sit
under it).

The settings window's sidebar is that tree: **Guiding** (Guide, Map,
Questing, Discovery, Quality of Life), **Look**, **Setup** (Profiles,
Integrations, Community guides, Gamepad) and **About** (Guiding Stars,
Recorder, About); a page's `group` places it, else its order (20-29 Look,
63-79 Setup, 80 on About, the rest Guiding). A folded group
(`PolestarDB.optionsNav.folded`, per account) still shows the page on screen.
A page row carries the count of its settings new to the player and a dot
while one of its settings is off its default; the dots move as settings
change, the sidebar redrawn only when one did.

Its size at the default Menu scale is 1300 by 946 screen pixels whatever the
UI scale (`O.DefaultSize`: the pixels per UIParent unit from
`GetPhysicalScreenSize`), grown in 5% steps on a screen taller than 1440
pixels. The grip in its bottom-right corner sizes it
(`W.Shell` `resizable`; only the shell lays out during the drag, the page when
it ends) and stores `ui.optionsSize` (`{ w, h }`, false: the default);
right-click on the grip goes back to the default. It is never smaller than
860 by 560 or larger than the screen at its Menu scale, less 16px each side,
and is clamped anew when the scale changes. The header holds the search
(`W.Shell` `headerSearch`), Peek and Fold (a pair, `psHeadGap` 4), the Menu
scale and the close; a page title too long for the room left takes it from
the search first, down to 130px (`psSearchW`, its own width again for a
shorter title). The
navigation starts under the band. Peek (an eye, held down: `O.Peek`) fades
the whole window to 15% so what it covers shows, whole again on letting go;
Fold (`O.Fold`) leaves only the header, its top-left kept, every other part
hidden and the page kept, until Unfold, another page or a search (or the
window closing) brings it back. Shift and the wheel anywhere on the window
(its body, sidebar, header and footer, a slider) step the Menu scale as its
own control's wheel does and light that control (`O.WheelScales(frame)`);
the plain wheel still scrolls and steps. The body and the sidebar glide where
the wheel sends them (`W.Scroll`'s `psGlide`: an eased `Anim` "value" tween
on whole pixels, notches in a row adding up, a jump with Reduce motion, ended
by `W.ScrollTo` or a grab of the thumb; `W.GlideTo(sf, offset)`), and while
more of the sidebar lies below a chevron at its foot glides it to the bottom
(`sf.psOnScroll` hears each change). Sections are cards across the body, one under
another (above, "Layout"). The footer has
Reset page, Reload UI and Move frames (with `ns.Movers`: unlock mode) on the
left; Close, the profile in use (with `ns.Profiles`: a menu of the profiles
and Manage profiles) on the right; "Special thanks to" is on About, under
the credits. Nothing of the
window is built before it first opens, a page tab only when first shown, and
nothing runs while it is idle.

The settings window is a window of its own, not the hub's place: a shell
with no rail (`W.Shell` without `rail`, `tagline = "Settings"` under the
wordmark), its own category tree, the rail's width given to the page. It
opens beside the hub, which stays (`UI.ShowOptions` never hides it, and
`UI.ShowPicker` never hides the settings); its header and sidebar drag it,
kept on the screen, so the guide window, arrow and minimap behind it stay in
reach, and Move frames unlocks the frames with it open (the boxes on the
DIALOG strata over it). Ways in: the hub rail's Options, a right-click on the
game menu's Polestar button (a left click opens the hub), the minimap
button's right-click menu (Settings), `/polestar options` or `/ps options`,
the key binding, and the Blizzard Settings category. `/polestar ask
<question>` (`/ps ask` too; no slash commands with the gamepad interface)
opens it with the question in the header's box (`UI.ShowOptions(section,
ask)`, `O.Ask`): the box takes the keyboard and the dropdown opens on what
the words find, as if typed; asked in a fight, it waits with the window. The
box's placeholder invites a question ("Ask or search: how do I hide the
arrow?", "Ask or search settings" or "Search settings", the longest that
fits).

### Guide window, guide menu and zone art

Reading flow: `docs/DESIGN.md` ("Intent" and "The Guide Window").

- **Guide window files**: `UI/GuideFrame.lua` holds the window's state,
  its goal rows and goals area, the render and the build. Its other parts
  are files of their own, loaded right after it (`UI/UI.xml`):
  `GuideFrameTabs.lua` (the tab strip), `GuideFrameTabStyles.lua` (the
  style in use of `guideWindow.tabStyle`; the other styles, the title
  switcher, the top edge's and the left side's icon tabs, live in
  `UI/TabStyles/`, loaded after it, a part of the window,
  `GF.Part`, that joins the live window and every copy as it loads),
  `GuideFrameBanner.lua` (the
  banner's notices, the wheel and the overview over the step number),
  `GuideFrameHere.lua` ("While you're here"), `GuideFrameLayout.lua` (where
  each part goes, the window's height, the progress bar),
  `GuideFrameLook.lua` (the transparent style and the skins),
  `GuideFrameMenu.lua` (the menu and Nearby), `GuideFrameWindow.lua`
  (position, size, scale, opacity, the lock, moving and resizing, the
  combat and instance rules) and `GuideFrameStatus.lua` (the XP and party
  lines). Each file adds its part with `GF.Part(fn)` as it loads, and
  `fn(GF)` builds that part into a window's table: the live window's
  (`UI.GuideFrame`, `GF.live`) at once, then each copy's, part by part in the
  same order. `GF.Copy(parent, content)` makes a copy (the settings
  preview's, `UI/Looks/GuideWindow.lua`): unnamed, in `parent`, with no
  event, message, setting or hook of its own, taking no click, wheel or
  tooltip (its frame sees the pointer's hover, `GF.MouseOff`), without the
  frames other modules put in the live window (the class card, the journey,
  the step browser, name targets, gear picks) or what the session raises
  (the banner's notices, off-route timers, the party line); its host draws it
  (`copy.Draw()`: every setting applied anew, its content filled in and laid
  out) and places `copy.frame`. Within a window the core's helpers are
  fields on its table, and `GF.Bind(fn)` hands each file the window's parts
  and sizes as its own locals (when the file binds, once the window is built,
  and when a skin's sizes are read), so per-frame code reads upvalues as
  before. What a window draws is one interface (`GF.CONTENT`): the Engine's
  read API (GetGuide, GetTabs, GetStepIndex, GetLiveStep, GetStepCount,
  GetStepView, StepNumber, StepTotal, GetProgress, GetAlong,
  GetWhileHereList; a gate, notice or action it lacks is nothing to show or
  do) and four lines worked out from it: Pace
  (`Core/Levels.lua`), XPStats and RestParts (QoL), Target (Nav, else the
  Engine's waypoint). The live window reads the Engine and those modules
  straight (`GF.Engine()`, `GF.Derived()`), so its step change pays nothing
  for the interface; a copy reads its host's provider of all of it
  (`copy.content`; the settings preview's sample). `GF.UseContent(content)`
  hands the live window a provider too (a test drawing both windows from one
  sample), nil the Engine again. The skin hooks
  run for every guide window, each handed its own parts (`GF.SkinParts()`;
  `Theme.GuideParts()` is the live window's), and `psGuideWindow` marks a
  guide window itself apart from a card painted as one. What the window
  shows now comes through `GF.View()`, `GF.State()` and `GF.TipOpen()`.
- **Guide kinds** (`Core/Guides.lua`, `ns.GuideKinds`; docs/GUIDE_FORMAT.md,
  "Guide kind"): one small table, kind → the window parts it leaves out
  (`parts`: `xp`, `pace`, `skillBar` (off unless a kind turns it on),
  `whileHereQuests`, `stillToDo`, `shoppingList`; a part may be a function
  of the guide: the profession kind's `shoppingList` is off for a guide that
  levels one gathering profession, `GuideKinds.GatheringOnly`, whose tools
  and lures are steps), the menu entries it leaves
  out (`menu`: `free`, `handins`, `questLog`, `materials`) and the entries
  it puts first (`lead`: `materials`, `trainer`). `GuideKinds.Of(guide)`
  reads the guide's compiled `kind`, else its category's;
  `Engine.GuideKind()` is the guide in view's. The window asks
  `GF.KindHas(part, settingKey)`: the kind has the part and its setting
  (`guideWindow.xpLine`, `.pace`, `.stillToDo`) is on. The profession
  kind's skill line is `GF.SkillText()` over `Engine.SkillBar()` (the
  guide's skill line from its sections, the stretch ahead from the next
  `craft … until`, the first `level` goal above the character), in the XP
  row's place (`UI/GuideFrameStatus.lua`); the menu's kind entries are in
  `UI/GuideFrameMenu.lua`, the While you're here filter in
  `UI/GuideFrameHere.lua`. A layout that draws a kind its own way reads
  the same table.
- **Guide kind regions** (`UI/GuideFrameRegions.lua`; design in
  docs/DESIGN.md, "The Guide Window"): a kind with regions shows them where
  the card's header and goal rows sit, in order, after the banner and before
  Then:, Up next and the foot; a kind without (leveling, class, collectible,
  exploration, misc) keeps today's card. The contract every kind's files share:

  ```lua
  GF.REGIONS = {
    profession = { "meter", "stretch", "get", "areas", "disenchant", "choice", "step", "shopping" },
    reputation = { "meter", "turnin", "step", "more" },
    dungeon    = { "brief", "ready", "skipped", "step" },   -- outside its instance
    -- "step": the card's own header and goal rows there, the leveling view's (GF.LayoutRegionsAfter
    -- lays the regions after it out under the goals area and the step's tip). A profession guide's
    -- train, learn, buy and go-to steps read there; its craft, get, gathering-area skill, disenchanting and
    -- specialisation choice steps are goal rows of the "stretch", "get", "areas", "disenchant" and "choice" regions
    -- (GF.NewGoalRow,
    -- GF.PaintGoalRow), which cover the step's goals
  }
  GF.RegionOverride(view, kind) -> { id, ... } | nil   -- a part taking the card for any kind
                                                      -- (the docked dungeon tracker: { "tracker" })
  GF.RegionsFor(view, kind) = (GF.RegionOverride and GF.RegionOverride(view, kind)) or GF.REGIONS[kind]
  GF.REGIONS_TOP = { profession = { meter = true } }  -- regions that head the card, over the steps before
  GF.TitleRow() -> row | nil  -- the step's title row where its header steps aside: the first region's head
                              -- row, painted with GF.PaintGoalRow(r, goal, current, title); with no region
                              -- there, the step's one row its header folds into (a craft, a station, a tool)
                              -- (a skin's guideRow reads info.title; Atlas puts its rail node on it)
  GF.RegisterRegion(id, {
    build  = function(parent) -> frame,                -- once; frames per window (live + settings copy)
    model  = function(view, kind) -> model | nil,      -- nil: the region is left out (and its height)
    paint  = function(frame, model, mode),             -- optional: text and colours, on a render only
    layout = function(frame, model, width, mode) -> h, -- mode "standard" | "compact"; measures and anchors only
  })
  Engine.KindModel(region, view[, kind]) -> model     -- pure data, no frames: the window, tests, preview
  Engine.KindModels[region] = function(view, kind)    -- each kind's model makers (Core/KindCraft.lua,
                                                      -- Core/KindDungeon.lua)
  ```

  A model's `covers` (goal indexes of the step, a list or a set) takes those
  goals' rows off the card; with every open goal covered the step's header
  goes too. A region frame is a part in `Theme.GuideParts()` under its id and
  is offered to `guidePlace` by its id (Atlas places `turnin` in a card). `layout` never builds
  strings: `paint` does, on a render, not on a drag-resize. Model shapes:

  ```lua
  meter    = { kind = "skill"|"rep", name, nameKind, value, max, rank, frac, learned, seg = { a, b }, line }
             | { kind = "skill", pair = { meter, meter }, covers }   -- a paired guide: its gathering skill's, then its crafting one's
  stretch  = { item, recipe, name, quality, colour = "orange"|"yellow"|"green"|"grey", yellow, green, grey,
               made, left, moveOn, learned, spell, step, goalIndex, done }
               -- made: the recipe's casts counted (never guessed from the skill); left: the crafts the skill still takes
  get      = { items = { { item, name, quality, need, have, goalIndex, done,
               ways = { { way = "gather"|"buy"|"vendor", current, goalIndex, verb = "mine"|"herb"|"skin"|"fish"|
                          "disenchant"|"make"|"farm", npc, map, minutes, rate, levels, copper, areas } } } } }
               -- areas (a gathering area goal: KC.Areas over Engine.AreaChoices) = { verb, list = up to 3 of
               --   { i, name, count, levels, safeFrom, minutes, here, best, current }, safeFrom, safeZone (with none
               --   safe yet: "No safe veins yet  ·  Durotar from level 8"), out = { name, next, i }, what (the
               --   item), step, goalIndex }
  areas    = { goal (the skill goal's view), step, goalIndex, verb, areas }   -- a skill step that gathers in areas
  disenchant = { goal (the skill goal's view), step, goalIndex, title, where, skill, level, count, items = { bag entry, ... } (up to 3),
               -- title, where: the step's action and its " · " rest (KC.GatherTitle), the head row's words: the skill
               --   line above already says the skill
               more, current = "disenchant"|"auction"|"skip", ways = { { way, goalIndex, text, note, current } } }
               -- an Enchanting guide's disenchanting step (QoL/DisenchantBag.lua): Disenchant greens you have, the
               --   Auction House's task, the way out's task; the first way taken while the bags hold a green item, else the way out
  shopping = { rows = { { item, name, quality, have, need, toGet, way = "gather"|"buy"|"vendor" } }, met,
               buy = { { item, name, count } } }
  turnin   = { quest, title, repeatable, items = { { item, count } }, rep, npc, map, ready }
  more     = { { quest, title, rep, once, progress = { cur, max }, from, current, step, goalIndex }, covers = { goal index, ... } }
  brief    = { key, name, art }      ready = { level, floor }      -- ready: only below the dungeon's floor
  tracker  = { key, name, loot = { { item, boss, quest, how, until } },
               quests = { { id, title, done, objectives = { { text, cur, max, done, boss, pending } } } },
               use = { { item, quest } } }
  ```

  Skin API names the regions add (each behind its capability): parts in
  `Theme.GuideParts()` (`guideParts.kind`), hooks `guideKindRow(row, item,
  info)` and `guideMeter(meter, info)`, `guidePlace` names `meter`,
  `stretch`, `get`, `areas`, `shopping`, `turnin`, `more`, `brief`, `ready`, `skipped`, `guideSpace`
  names `bossRow`, tokens `craftOrange`, `craftYellow`, `craftGreen`,
  `craftGrey`; the dungeon tracker's `trackerPlace(name, frame, width, height)`.
- **The dungeon kind** (`Core/KindDungeon.lua` models, `UI/GuideFrameKindDungeon.lua`
  regions; design in docs/DESIGN.md, "The Guide Window"): a guide of kind `dungeon`
  names its dungeon by `dungeon` (the pick-up guide, `Dungeons.PickupGuide`, sets it and
  `kind = "dungeon"`), a pick-up or hand-in guide's id, else its title
  (`ns.KindDungeon.KeyOf`). Its regions are the picture and name (`brief`, with `art`:
  Dungeons.Art), a line only below the dungeon's floor (`ready`: nil, so no region, at or
  above it), a line only while the plan left a quest out because the player skipped it
  (`skipped`: `{ key, count, items = { { quest, title, by, byTitle } } }`, nil without one;
  `Dungeons.PickupPlan`'s `skipped` = `{ { quest, by } }`: the quest itself or a quest of its chain
  in `CharState().skippedQuests`, `Engine.SkipQuest`; the route's passed steps never count; kept
  30 seconds or until the log or a skip changes, and read only while a skip exists; Review opens
  the list, its Unskip it calls `Engine.SkipQuest(by, false)` and builds the pick-up guide again
  in its place) and the step. The Dungeons hub already says the level range, the group and the
  best level, and the step list holds the rest, so the window has no range chip, group row,
  list of the run's quests or way-in region: the way in is the pick-up guide's last step
  (`goto ... entrance`), a plain goal row with the arrow, and its sub-line carries the
  instance count (`UI.InstanceCapLine`, "instances this hour: 4 of 5", only at one short of
  the cap or more). A key or attunement the character still lacks is steps of its own before
  the way in (`Dungeons.PickupGuide` adds the attunement guide's steps, `Dungeons.AttuneGuide`
  less its closing step, else one step "Needs <key>", `Dungeons.KeySteps`); a dungeon with no quest to take and a key
  missing still gets the guide (the key steps, then the way in), and its Dungeons page offers Pick up the quests for it;
  with the key owned the page says nothing to pick up.
- **The dungeon run and its tracker** (`Dungeons/Run.lua`, `UI/DungeonTracker.lua`;
  design in docs/DESIGN.md, "The Dungeon Tracker"): inside a party or raid instance
  with a Dungeons page, `Dungeons.Run` notes the bosses that die (ENCOUNTER_END won, by
  `encounter`; UNIT_DIED for a boss without one, listened to only then, never the combat
  log, which Forever closes to addons), keeps them per character for the run (`CharState().dungeonRun`, a new run of
  Maps' instance tracker starts over; without its record, one entered more than `Run.RESUME` after the last was
  left; `left` and `gone` there answer `Run.BackIn`, the pick-up guide's way back in) and raises loot reminders for a dead boss's
  `item` ties to quests still short of the item (`starts` ties: a quest neither done
  nor held), gone at the item's count, after `Run.LOOT_SECONDS` (180) or at the next
  ENCOUNTER_START; `Run.Model()` is the `tracker` model (nil while no quest here is
  held and no loot reminder waits: no boss list, no tracker without quest information). The tracker floats
  (`PolestarDungeonTracker`, `Maps.CompactFrame`, `UI.Trackers` kind `dungeon`) unless
  the guide window is shown, which takes it as the region `tracker` through
  `GF.RegionOverride` for every guide kind. Its parts `loot` and `quests`
  are offered to `trackerPlace` (Atlas's cards: Polestar_Skins/Layouts/Atlas/AtlasDungeon.lua,
  handed Atlas's registry through `S.atlasParts`). A height change in a fight waits for
  its end. `UI.DungeonTracker.UseItem()` hands the run's quest item (a held quest's
  Codex `useItem` in the bags) to the quest item button (QoL/Buttons.lua), which then
  shows while the tracker does.
- **Guide window** (`UI/GuideFrame.lua`): tab strip (each tab's close button
  faint at rest, full under the pointer; right-click for Choose guide, Close
  tab, Move left/right; middle-click closes), a slim navigator (prev,
  step number, next, Skip, the bug that opens the report window, menu), one
  focus header from the step view's `groups`/`focus` (the person to talk to
  now, or a field step's place) over that group's open goals (#843), counters
  right after the goal text (in text, success once complete; the accent is
  kept for the current goal's glyph, the arrow's target mark, tabs, primary
  buttons and the progress fill). A `complete` goal reads as its quest's
  objectives, a line each with its own counter (the goal view's
  `objectiveLines`: the quest log's lines in the game's words, counts cut
  off by `Compat.ObjectiveLabel`; before the quest is in the log the
  compiled `objs`), "Use <item>:" first while the item its quest hands over
  (`startItem`) is in the bags and usable (`useItem`), and "Complete
  <quest>" only with neither (#942). Every other group of the step is a
  summary line in written order: a later person "Then: <name> · 1 hand-in, 2
  quests" (the name in the NPC or object colour, open goals that apply
  counted by verb in the order they come: quests, hand-ins, tasks), the
  field work "Then out here: 7 kills and items" (kills, items, else goals; a
  "Go to" counts only when nothing else is open), a later group already
  done "✓ <name>". With one or two goals open the line names them instead
  of counting ("Then: Marleth Barleybrew · Accept Bitter Rivals", "Then out
  here: Kill Snow Leopards"; `UI.GoalText`, the quest in its colour). A
  line too wide wraps to a second line, its row growing by it, and only
  past two lines ends in "…"; opened, it is only "Then: <name>" or "Then out
  here", since its goals are the rows under it (#1021). Along the way and
  Up next rows wrap the same way. Past the first three such lines, the rest
  share one "+ N more people · X quests, Y tasks" line (`CARD.ahead`,
  always counts). A person whose goals another person's goal splits
  (Auberdine's Thundris Windweaver, a vendor, Thundris again) is one line,
  at their first group after the focus, listing all their goals in written
  order, their groups done before the focus too. The groups done before the
  focus share one "✓ <name>, <name>" line, so a quest taken, handed in or
  not offered stays on the card when the focus moves on (#741/#739). The
  focus person's own groups on the same visit, with only persons between
  (Thundris the focus, a vendor, Thundris again; not a hand-in after field
  work), read with the focus, in written order (#942).
  Under the header, a step that depends on what the player does says in one
  line why it holds nothing for them now: the step view's `why`
  (`Own.stepWhy`: the `when` condition that fails, else the group quest it
  waits on, "Only if you do Book Return with a group"; #942). Steps that are
  not the character's (an along step, another class's or race's) are never
  shown, numbered or explained: the navigator's "N / M", the step list,
  Up next, the numbered pins, "Then:", "Back to step N", the XP pace line,
  the bug report ("Step 7 of 33 (guide step 9)"), the tabs and menus all use
  `Engine.StepNumber`/`StepTotal` (`UI.StepNo`, `UI.StepTotal`). An along
  step's goals read under "Along the way" of the steps after it, its heading
  "Along the way, until step N" when every row ends at the same labelled
  step (`GetAlong` entries' `untilStep`).
  A goal's tooltip lists its detail, then Quest, NPC, Item and Location; an
  accept's adds Level ("Requires level 29", in danger while the character
  is below it) and Needs (the prerequisites not handed in yet, "A or B" for
  any one of several, in danger), both from `Engine.AcceptGate` and left out
  when it knows nothing (#1247).
  The "While you're here" panel (`GF.FillHere`, `Engine.GetWhileHereList`)
  sits between the step's goals and "Then:": a ground of the accent dulled
  into the window ground (`Theme.AccentGround`, repainted on a look change)
  with a 2 px accent edge and a "While you're here" label in the accent, then
  one goal row per line (`GF.HereRow`): the verb's glyph, `UI.GoalLine` of
  the later step's goal (a hand-in its `hereText`), wrapping, "Step N" under
  it, the distance in textMuted and a close button. In the house look
  (`Theme.House("raised")`) the panel is a raised card instead: the control
  ground at 85% under a hairline (its frame made on the card's first
  showing), no accent edge, the rows in Body. The panel slides 8 px in
  from the left as it fades in (`Anim.BASE`, ease-out) and slides back and
  fades faster (`Anim.FAST`) when its last line goes, before the window
  closes the gap; rows coming and going inside it do not slide it; under
  `ui.reduceMotion` it only fades. A row's left-click:
  `Engine.AimWhileHere(i)`; right-click: a menu with "Show in quest log"
  (`ns.QuestLogMenuItem`, Quests/QuestLogLink.lua) and "Not now", or straight
  away "Not now" when its quest is not in the log or the client can't open the
  log there; "Not now" and its close button: `Engine.DismissWhileHere(i)`;
  `WHILE_HERE_MOVED(yards, i)` moves its
  distance. `WHILE_HERE_CHANGED` with the panel shown before and after at the
  same height lays out only the panel (`GF.LayoutHere`) and repaints the
  strings' shades; a panel that comes, goes or changes height lays out the
  window (`GF.Layout`). In the compact window the rows drop their "Step N" line; in the
  transparent style the ground is the accent alone at `GF.HERE_CLEAR` (0.18)
  (the house look: the scrim at `clearShade`, 0.32) under the outlined text.
  With the window hidden, the toast (UI/WhileHere.lua,
  `UI.WhileHereToast`) says a new line once, slides down into place as it
  fades in, and leaves after 8 s (`toasts.whilehere.seconds`, Stays for in
  the Guide page's Dynamic Questing section; held under the cursor) or with
  the line. It has no look of its own (0.3.8): the theme's and the shared
  toast style (`UI.Toasts.Attach(..., { shared = true })`); only its time and
  its place (`toasts.whilehere.point`, a mover) are the player's. In the
  house look (`Theme.House("toastBand")`) a band over the card says it in the
  alerts' anatomy (`W.Night`, the glyph in a ring, the rim): 360 wide,
  "While you're here · 15 yd" over the line, which wraps onto a second one;
  made on its first showing there and laid out again on a look change.
  `UI.WhileHereToast.Size()` gives the movers' box the look's size.
  An object named like one of its quests while it gives another too (one
  poster for two WANTED quests) is headed by the first goal note that names
  it, else "The object here" (`UI.GroupName`, #942). A click
  on a line lists what it stands for under it (goals,
  stepped back in textDim; the "more" line its persons' lines) and a second
  click folds them; a new focus or step closes every line and the new focus
  shows in full. Finished goals of the focus fold into a "✓ N done" line at
  the top of its goals (`model.folded`, per guide, step and focus): a goal
  already done when the focus came is counted at once; one that turns done
  while it shows pops its check, holds 0.75 s, then folds shut over 0.3 s
  (cubic ease-out; its text and glyph fade in the first 60 %), the rows
  below gliding up because each row is anchored under the one before, and
  the count goes up with its text glowing from the accent back to textDim
  over 0.6 s. Goals done together start 80 ms apart; the first fold of a
  focus grows the done line in as its row shuts. One driver frame
  (`fold.driver`) runs every fold and the glow and drops its OnUpdate when
  none is left; a frame only sets heights, alphas, colours and the points of
  the frames under the card (`fitGoals`), and a fold that lands refills the
  card once. Under `ui.reduceMotion` a fold is the hold, a 0.2 s fade and the
  count, with no height motion or glow. A click on the done line lists the
  finished goals, dimmed. "Show the whole step" (`ui.wholeStep`, off) lists
  every goal of the step instead, as before #843 (the other persons' named on
  their rows), with the "Then:" line and "Person n of N"; a done step (no
  focus) always lists its goals. Otherwise the "Then: <next person>" line
  shows only once no group of the step is open after the focus (it names the
  next step's first person). The goals sit in a scroll area (`W.Scroll`)
  between the header and the tip: the window never grows past `ui.maxHeight`
  of the screen's height (0.5; 0.3 to 1 in Options > Guide window > Window,
  read in pixels and typed in pixels there, in the window's own units, so
  its scale and the UI scale count), less the class quest card's room while
  it shows above or below the window (`ClassToast.Reserved`, #1066), the goals
  area giving up the difference (never below 72 px), the header, the tip
  and everything under the card staying whole. `ui.heightMode` (#1067):
  "fit" (Follows the step, the default) as above; "fixed" keeps the window
  at that height for a short step too (the progress bar under the last goal
  or, `ui.footAt` "edge", on the window's edge), resized by the grip; "auto"
  takes all the room on screen from the pinned edge, less a margin. Under
  "fixed" and "auto" the grip drags the height too and sits on the edge that
  moves (`GF.PlaceGrip`: just over the top right with Grow upward); under
  "fit" it sets the width alone and keeps the bottom-right corner. Past the
  cap the goals area ends on a whole goal or line, never inside one (a
  wrapped goal's second line was cut in half under the tip): the bottom of
  the last one that fits from which the wheel's last stop is a goal's top
  too, else the last that fits, or, where that is under the 72 px floor,
  the bottom of the one the cap cuts (unless that passes the cap by more
  than 72 px); the wheel stops on goal tops; while goals fold it keeps its
  height and settles once they are done. With Grow upward the cap is also
  the height from the pinned bottom edge to the top of the screen (the
  game would otherwise move the window down, bottom edge and all, #666),
  and there the window ends on the screen's top, not on a whole goal;
  when even the shortest goals area does not fit there, the body clips its
  lower lines at the bars (at least 40 px of it stays). Past the cap the wheel
  scrolls the goals (48 px a notch; without more to see the wheel stays the
  camera's), a thin bar shows and fades out 1.5 s after the last scroll or
  hover, and the current goal glides into sight when the focus or the
  current goal changes (from the top on a new focus). A row scrolled out of
  sight or folding has no name target. The resize grip and every width
  change keep to the cap. Tips fold to one line (an opened tip
  shows the step's `image` under it: the texture in its pack's addon folder,
  as wide as the text column, its aspect kept, at most 160 high; none for a
  pack without an addon folder, or a file the client cannot load), and the
  guide's progress bar with percent. Up next is off by default (`ui.upcoming = 0`).
  Transparent mode fades the whole navigator (step number with its chevrons)
  until hovered and keeps the progress track as a faint ink line.
  The step number scrubs: each wheel notch over it looks one step back (up)
  or on (down), ten with Shift (`GF.Scrub`, through `GF.LookAt`: Prev and
  Next, so a skipped step is never un-skipped), and four seconds after the
  last notch the window is back on the live step unless the player moved
  on from there or did some of that step's work meanwhile (a goal's status
  or count changed: then it stays, as after Next); in combat it waits for
  the fight to end. A click on it opens the step browser (Step browser,
  below) in place of the card; a second click closes it.
  The player's own look for the window (`guideWindow.*`, `GF.LOOK`; the
  settings window's Guide window page, `UI/Looks/GuideWindow.lua`): every
  default leaves the window as the skin draws it. `readMetrics` adds the
  inner padding and goal spacing to the skin's and scales the tab bar, step
  bar, goal glyphs, tick boxes and Up next rows; strings are sized by
  element (`GF.SizeAs` with a group of `GF.SIZE_KEYS`: person, goals,
  details, tips, Up next and Along the way, tabs and step bar) through
  `Theme.SetFontScale`, wrapped lines take `guideWindow.lineSpacing`; the
  tab strip, step number, guide title, Skip, the bug, the dividers and the
  progress bar and percent can each be turned off; the target bar
  (`GF.PaintMark`) and progress fill take their own colour and size; the
  window its own ground colour and opacity and no border (`psBgColor`,
  `psBgAlpha`, `psNoBorder` on the window skin); the transparent style its
  outline (thin, thick, shadow only) and backing strengths; the window
  fades to `guideWindow.idleAlpha` while the cursor is away (the hover
  watch runs only while the cursor is over it), to `combatAlpha` in a
  fight with Fade out, and hides on a flight with `hideTaxi`; the step
  change slide and the folding of finished goals can be turned off or
  sped up. `GF.ApplyLook(key)` redraws only what a key touches. The page's
  preview is a copy of the window drawn by its own code (`GF.Copy`, fed a
  sample step), never the live window; `GF.Metrics()` hands the sizes to its
  Essentials presets' pictures.
- **Quick settings** (`UI/QuickSettings.lua`, core): the guide window
  menu's first entry opens a 280 px popover by the menu button with the
  settings changed mid-play (`ui.locked`, `ui.opacity`, `nav.arrow`,
  `behavior.autoAccept`, `behavior.autoTurnin`, `nav.routeLines`; a key with
  no registered default is left out) as the settings window's compact rows
  (`W.CompactRow`, 32 px, help in the tooltip), then "All settings…"
  (`SHOW_OPTIONS`). Built on first open; Escape, a click outside and the
  gamepad's back close it. It never needs the settings window's addon.
- **Class-quest card** (`UI/ClassCard.lua`): over the person and goals of
  a step whose accept (else turn-in) is one of the character's class quests:
  `UI/ClassRewards.lua` limits the quest to a few classes, the character's
  among them. A step or goal `only <Class>` is a route choice and a Class
  guide carries open errands, so neither makes a class quest. No card for a
  chain whose reward the character already knows or owns
  (`ClassToast.RewardKnown`), nor, outside its own Class guide, for an
  optional chain (`ClassCard.OptionalChain`, #3925). In the class colour
  (`Theme.ClassColor`; text lifted with `Theme.Legible`): border, 4 px
  stripe, a left-to-right glow; the chain's reward icon in a ring
  (`GetSpellTexture` on the reward spell, else the first item's
  `GetItemIcon`, else the class icon); "<CLASS> · LEVEL <n>", the quest
  name, "Learn <spell>" or "Earn <item>" (a choice: "Earn the Whirlwind Axe,
  Sword or Warhammer"); hovering the ring or that line shows the game's
  tooltip of what the line names (`ClassCard.TipOf`: the spell taught, else
  the first item; `Widgets.SpellTip`/`ItemTip`, placed beside the guide
  window by `ClassToast.PlaceTip`, keeping the window's hover look);
  Shift-click links it; none on the slim line; the tooltip goes when the
  card hides, folds or changes reward under a still cursor; a NEW ABILITY /
  PET / MOUNT / WEAPON / ARMOR badge;
  the zones the chain's remaining steps cross and their count; "Only you see
  this". The step's quest names take the class colour (`UI.GoalLine`'s
  `questHex`). Compact keeps the head, name and reward line. The first time
  a chain's card shows on a character (`classCardSeen`) a band of the class
  colour crosses it once (under `ui.reduceMotion` the glow brightens and
  settles instead) and, with `ui.classCardSound` and the game's sound effects
  on, a chime plays on the SFX channel. `classrewards build` writes the data:
  each class quest's class mask, chain (the quest links' connected part; a
  class guide's unlinked quests join its giver's) and reward, the nearest
  quest from it on along the links that teaches a spell (TDB RewardSpell, a
  "teach" spell resolved through SpellEffect), else the nearest that gives a
  weapon, armour or totem; a class guide's first `reward` line goes on the
  guide quest that gives it; a spell no quest's data teaches, or an item no
  class quest's data pays (Benediction, Atiesh), on its last quest; an item
  another quest pays never on a guide quest that does not give it; a set
  (several `reward item` lines whose items are one ItemSparse item set, or
  all armour where ItemSparse has no row for them: Dungeon Set 2) and a quest
  shared with classes beyond the guide's take no guide reward, and a set's
  own quests show no reward at all: one piece is not the chain's (#4856).
  The step's class accept folds into the card ("Accept from <giver>, <zone>"
  with the step's tick box, `ClassCard.Fold`); GuideFrame lists no row for it.
  A step that also hands in another class quest still in the log (Brine in
  Call of Water: turn in 1530, accept 1535, every part named "Call of
  Water") has the card for that turn-in until it is handed in, the accept a
  row of its own: an open tick box for the next part read as though the
  quest in the log were not taken (#1372). A hand tick shows ticked and the
  card reads the accept's notice ("<quest> isn't in your quest log": a tick
  never stands for the quest; "This <quest> isn't in your quest log yet:
  the one you have is another quest of that name" while another quest of
  the guide by that name is in the log).
- **Class quest heads-up** (`UI/ClassToast.lua`, `PolestarClassToast`): a
  card that lives on the guide window: as wide as it, in its panel, border,
  fonts and buttons, the class colour only on the stripe, the icon ring and
  the small header. It slides up from behind the window's top edge (a fade
  under `ui.reduceMotion`), follows the window, flips below it when the
  screen has no room above (rechecked after a drag), or when above it would
  cover the quest buttons or their target list (`Buttons.Covers`, rechecked on
  `QUEST_BUTTONS_PLACED`, #2629: fired once a frame at most, the card placed
  again only when the covered boxes changed, #2772), and hides with it. It
  shows for a chain of the character's class whose start has a giver for
  its race and side (`starts[q].r`, "<race>:<A|H>"), not a level-1 one (learned
  at the start), opening at the new level (PLAYER_LEVEL_UP) or in the last
  two levels (login), its reward not known or owned (IsPlayerSpell /
  IsSpellKnown; GetItemCount with the bank), no quest of its chain done or in
  the log, not an optional chain (`ClassToast.Optional`: its Class guide is
  listed optional, #3925), once per chain per character (`classToastSeen`; the same reward
  from another giver counts as told). "<reward> ready" ("Voidwalker ready": a summon by what it summons), "Get it
  from <giver>, <zone>." and "Your route takes you there at <step>." when the
  loaded leveling guide has a step for the chain ahead. It always offers an
  action: "Open in a new tab" when a Class guide takes the chain
  (Engine.OpenTab, the guide menu's path, then `Engine.Goto` to the first
  step accepting the quest, else the first open goal of its chain; the tab
  it came from is kept in `classReturn`, and the finished guide offers
  "Close and return"), else "Show me" (Nav.SetTarget on the giver). "Later"
  and the close button dismiss. Chime with `ui.classCardSound`.
  `/polestar classtoast [quest]` shows it again. `classrewards build` writes
  `starts`: each rewarded chain's first quest with its givers, and for each
  race and side the start and giver it takes for the reward: a giver in the
  race's home (its starting zone or capital), else one in no race's home,
  else one in another race's (Skyborne use the Night Elves' and Tauren's).
- **Dungeon heads-up** (`UI/DungeonToast.lua`, #836): the class quest
  heads-up's card (`UI.ClassToast.ShowCard(model)`, a model with its own
  `act`, `more` and `off` buttons and no class: the accent's stripe, ring and
  header; on a window too narrow for them, the chip goes under the header,
  Later and the "stop" button take a row under the actions, and a button
  that still doesn't fit starts the next row) for a dungeon whose quests
  have opened to this character: in its ring the dungeon's own picture
  (`Dungeons.Art(key)`, `Dungeons/Art.lua`: the instance's loading screen
  from the client's Map and LoadingScreens tables, by Map id, a square crop
  as texture coordinates; the model's `art`, filling the ring inside a 2px
  rim of the accent; a dark one's `lift` adds the picture over itself at
  that alpha, `ADD` blend, so it reads at 36 px), or for a dungeon without one the dungeon glyph small
  on the ring's disc (an `icon` tinted `iconColor` is a glyph), "LEVEL
  20 · DUNGEON", "<name> is open to you", "<n> quests to pick up · Levels
  17–24 · <zone>", what they are worth in the accent chip (`LevelTip.Text`
  of `Dungeons.QuestXP`), **Pick up the quests** (`Dungeons.PickUp`: the
  pickup guide in a new tab), **Open in Dungeons** (`Dungeons.Open`: its
  page in the hub), **Later** and **Turn these off**
  (`dungeons.headsUp` off; also under Options > Discovery > Lookup). It
  tells a dungeon, not a raid, with quests for the character's faction, the
  character's level at or past the dungeon's best-at level
  (`Dungeons.BestAt`; the Dungeons window still picks its quests up from the
  range's start) and inside its range, whose pickup plan by the offer rule
  (`Dungeons.PickupPlan(key, true)`: a quest more than one level above the
  character waits for its level less one, `Dungeons.OfferLevel`; 0.3.7, the
  game gives many 3-5 levels early) has a quest to take now
  and none left for later levels or at least 3 to take, and whose quests to
  take now are worth at least a tenth of a level to the character
  (`MIN_WORTH`, `Levels.Run`; not judged when one's XP is unknown); once per dungeon per
  character (`CharState().dungeonToastSeen[key] = true`, set once the card is on screen
  or dismissed: a card waiting for the hidden guide window is told when the
  window shows it). A card dismissed with **Later** below best-at (one the
  command showed) is `"later"` and comes back once at best-at; on a
  character's first check with the Codex loaded, dungeons told before the
  best-at rule whose best-at it hasn't reached become `"later"` too
  (`CharState().dungeonToastBestAt` marks it done). Of several, the one that
  came due last (its best-at level or its first quest's offer level). Its **Pick up the quests** opens
  the guide by the same rule (`Dungeons.PickUp(key, true)`, kept in
  `CharState().pickupOffer` for the rebuild after /reload); the page's own
  button picks up everything the game gives. It checks 1.5 s after `PLAYER_LEVEL_UP`, so the class quest
  heads-up has the card first; 4 s after login, then only for a dungeon
  that came due within the last two levels; and 1.5 s after
  `QUEST_TURNED_IN` of a quest on a dungeon's page (a prerequisite whose
  follow-ups there may open), then only for that dungeon. Only the level-up
  check loads the Codex: the login one waits for `CODEX_LOADED` (a level-up
  in the meantime covers it) and a hand-in before the Codex is loaded is
  told at the next level-up. In combat (the Codex may
  have to load) or while another card is shown it waits for
  `PLAYER_REGEN_ENABLED` or `HEADS_UP_HIDDEN` (fired by `UI.ClassToast.Hide`);
  the waiting checks run in order until one shows a card.
  `/polestar dungeontoast [dungeon]` shows it again ("Nothing to pick up" for
  a dungeon with no quest to take now).
- **Class spells** (`QoL/Spells.lua`, the cards in `UI/SpellCards.lua` on
  `UI.ClassToast.ShowCard`; Options > Quality of Life > Leveling > Trainers,
  `qol.levelUpSpells` and `qol.oldRanks`, both on). `QoL/ClassSpells.lua`
  (generated by `forge data classspells` from the TDB extract's sniffed class
  training lists and the Forever client's SpellName, Spell and
  SkillLineAbility) packs, per class, one string of
  `<level>=<spell>:<cost>:<rank>[:<previous rank>[:<race mask>]]`, unpacked
  only for the character's class. **Level-up**: 2 s after
  `PLAYER_LEVEL_UP`, `Spells.NewAt(level)` keeps the spells at exactly that
  level for the character's race (`UnitRace`'s id against the mask), not
  known, and for a higher rank only when the rank below is known or trainable
  by then (a talent's higher ranks need the talent); any left fire
  `LEVELUP_SPELLS` { level, spells, cost, money }. In an instance it waits for
  `PLAYER_ENTERING_WORLD` outside one, then tells every level reached since in one
  notice (#2930); in combat it waits for `PLAYER_REGEN_ENABLED`. The card: "LEVEL 12 · PRIEST", "3 new
  spells to train", a row of up to 8 icons ("+N more") with the game's spell
  tooltip (`W.SpellTip` with `CT.PlaceTip`: beside the card, on its side
  facing the screen's middle, never over its lines) and the training cost, the
  total (`SpellCards.Money`: `GetMoneyString`, zero units left out) in the
  success colour when affordable, the warning colour with the balance when
  not; then where to train, from `Engine.TrainingAdvice()` as the training
  reminder banner says it (Class-training reminder above): the guide's own
  training stop when it is within 10 steps ("The guide trains you in 6
  steps (Orgrimmar).", no button: `m.noAct`, Later leads the row), else the
  planner's class trainer and **Show me** (`Nav.SetTarget`, as the banner's
  Show), and no
  trainer line at all while the guide window's training reminder banner is up;
  quiet (`m.quiet`: no chime), hidden after 30 s (`m.hideAfter`, not while
  the pointer is on it). The old-ranks card lists one spell per line in plain
  text ("Renew: rank 2 to 3"; the game's fonts have no arrow), 4 at most then
  "+N more" (`SpellCards.RANK_LINES`). **Old ranks**: `Spells.OldRanks()` reads action slots
  1-180 (every page, the stance and form bars, the side bars, and bar addons
  that use the game's slots); a `spell` action whose name has a higher
  "Rank N" in the player's spellbook (`C_SpellBook`, the pet's left out) is
  listed; macros, items and rankless spells never. Left alone: a spell kept
  from the card's right-click (`QoL.State().keptRanks`), and a slot the
  player filled with a lower rank while knowing a higher one
  (`ACTIONBAR_SLOT_CHANGED` to a spell other than the one last seen there, not
  one just picked up off another slot: `QoL.State().keptSlots`, kept even
  after a higher rank is learned). `OLD_RANKS` fires a second after the last
  `LEARNED_SPELL_IN_TAB` / `SPELLS_CHANGED` and 6 s after login, once per
  distinct list per session (nil when none is left: the card goes).
  **Upgrade** (`Spells.Upgrade`, through `QoL.Secure`, so in combat after
  `PLAYER_REGEN_ENABLED`): with nothing on the cursor, for each listed slot
  still holding that rank `PickupSpell(highest)`, `PlaceAction(slot)`,
  `ClearCursor()` (the old rank comes back on the cursor), the slot read back
  and counted. "Forget kept ranks" lists the kept ones again. Both cards wait
  for another heads-up on the card (`HEADS_UP_HIDDEN`).
- **Update notices** (`Core/Update.lua`, `UI/UpdateCard.lua`). What is known
  of a newer release, most trusted first: Polestar Client's
  `PolestarClientInfo` (the Polestar folder's `ClientInfo.lua`, shipped as
  `nil`; docs/RECORDING.md "Client info": `latest`, `released`, `checked`,
  `releases`); a party member's version (Party.lua's hello, `1P|` and `2U|`), a
  guild member's (the guild hello below) or a stranger's (the version probe
  below), counted when it parses as x.y.z,
  is newer than ours and at most one minor version ahead (`9.9.9`, `999.0`,
  `0.3.8-rc1` and `dev` never count), kept 7 days, overruled by a Client
  check made after it was heard. `Update.Latest()` gives the newest, how
  many releases behind (the Client's `releases` newer than ours; else from
  the numbers: 0.3.5 to 0.3.7 is 2, a new minor version its patch + 1) and
  its source. Our own dev build hears nothing. With nothing known and no
  Client check of the last 7 days vouching for this build, one first run 21
  days ago or more (`update.since`) is "old".
  The card is the class quest heads-up's (`UI.ClassToast.ShowCard`, the
  model's `later = { label, run }` renaming Later): "POLESTAR UPDATE",
  "Polestar 0.3.7 is out", "You're on 0.3.6." (two or more behind: "You're
  on 0.3.5, 2 updates behind: fixes for the quests and arrow issues players
  report are in the newer versions."), how to update (with `ClientInfo.lua`
  present: Polestar Client can do it), **What's new** (the release's GitHub
  page in the copy window; the game's own notes are this build's) and **Got
  it** (`update.snooze`, 24 h). It shows at every login, 10 s in, while a
  newer release is known, or once one becomes known later in the session
  (`UPDATE_KNOWN`); once a session; never in combat, in an instance, over
  another heads-up or in the first 120 s of a fresh install
  (`update.firstRun`): it waits for `PLAYER_REGEN_ENABLED`,
  `PLAYER_ENTERING_WORLD`, `HEADS_UP_HIDDEN` or the end of those seconds.
  `update.card` (Options > About, under Install; on by default) turns it off,
  except two or more behind: then it shows at most once a day
  (`update.shownAt`). The guide window's last banner (`update`, shown with
  no guide open too): "Polestar 0.3.7 is out: you're on 0.3.6." with
  **Update** (the card, at any time), closable for the session one behind,
  never two or more behind, when `update.card` is off hidden only one
  behind; the old build's "This Polestar is 3 weeks old: updates come often,
  check for a newer one." with **How to update** (the card's how-to),
  closable, off with `update.card`. The report window (UI/Report.lua) opens
  with "You're on an old Polestar (0.3.6): please update first, your problem
  may already be fixed." and its version line reads "0.3.6 Beta (outdated:
  latest 0.3.7)" while a newer release is known. `/polestar update` shows
  the card. The guild hello: in a guild, with `party.share` on, a release
  build sends `1H|<version>` on the GUILD addon channel (Party's prefix;
  Party.lua reads only PARTY) 20 s after login, at most every 30 min
  (`update.helloAt`); a member on a newer release answers `1Y|<version>`
  after 2-12 s unless an answer with that version or newer came first, at
  most every 5 min (`update.replyAt`). Only the version goes out.
  The version probe (no addon can tell another runs Polestar without
  asking): on `PLAYER_TARGET_CHANGED` and `UPDATE_MOUSEOVER_UNIT` (never
  nameplates, which flood in crowds), a player (`UnitIsPlayer`, not you) of
  your faction, not in your party, raid or guild, whose name and GUID are not
  secret, while you are out of combat, outside instances, outside cities,
  inns and other rest areas (`IsResting`) and outside the messaging lockdown
  (`C_ChatInfo.InChatMessagingLockdown`), is asked once:
  `C_ChatInfo.RequestCanLocalWhisperTarget(guid)` first where the client has
  it, and only on `CAN_LOCAL_WHISPER_TARGET_RESPONSE` status 0 (CanWhisper,
  so no "not found" line shows) the addon whisper `PSV1?<version>` on the
  `Polestar` prefix (unique among Forever's addons), to the unit's own name
  as the game's Whisper builds it (`Compat.UnitFullName`: "Ana Smith" with
  the client's `CHARACTERNAME_SURNAME_SEPARATOR`; `RegionalUniqueNamesEnabled()`
  is not read, as other addons found it off on Forever). Its own handler
  reads WHISPER only (Party.lua reads PARTY only), and only
  `^PSV1([%?=])(%d+)%.(%d+)%.(%d+)$` at most 24 bytes with major ≤ 99, minor
  and patch ≤ 999; anything else is dropped silently. A `?` is answered
  `PSV1=<version>` after 0.5-2.5 s, once per sender per 60 s and 20 times a
  session at most (by
  `Compat.SenderName`), to the `sender` string as it arrived, never our own
  echo; its version is not kept. A `=` counts only from a player probed in
  the last 60 s, once (the entry goes with the answer). A newer release
  heard this way is kept per player (`update.heard`) and told as a peer's
  version (`NotePeer`) only once two different players answered with newer
  releases: the lower of the two highest. Older Polestars don't answer
  whispers, so silence means nothing. Limits: one probe per player per 7 days
  (`update.probed`, 300 players, the oldest dropped), one per 30 s, 10 a
  session. Once those are spent or a newer release is known, the target and
  mouseover events are unregistered until the next login; while registered,
  a mouseover inside the 30 s returns at its first comparison (1,000 of them
  allocate nothing: `ui-update.rs`). Any result but Success (a throttle, the
  lockdown, an offline target, a trial account) is skipped quietly and not
  retried. Off, no probes and no answers: `party.share` off, `update.probe`
  off (on by default; Options > Questing > Quests > Group, under sharing), a
  build that isn't a release, or Polestar Client's kill switch
  (`PolestarClientInfo.probe = false`, written when the newest release's
  notes carry `<!-- polestar: probe off -->`). No SAY, YELL or CHANNEL addon
  messages: Forever's Mainline client refuses the first two and a custom
  channel shows in the channel list.
  `CHAT_MSG_ADDON` is registered for the guild in a guild and for whispers
  while probing is on (`PLAYER_GUILD_UPDATE`, `SETTING_CHANGED`); the prefix
  is registered with either. Solo with probing off, nothing listens.
- **Hub** (`UI/Picker.lua`, `UI.ShowPicker(opts)`; the window the guide menu
  grew into, `docs/SUITE.md` "UI"). A section rail (`W.Shell` with
  `rail = true`, `W.ShellRail`) at the window's left: the emblem, then one
  button per section from the 160 line (glyph over label, 56px rows; eight fit
  at 680 tall), Options at its foot. The sidebar holds the wordmark, the hub
  search and the active section's index (`W.ShellNav`). Guides is the built-in
  section; every other module registers:

  ```lua
  UI.RegisterSection({
    key = "Dungeons", label = L["Dungeons"], icon = "icon-dungeon", order = 30,
    build = function(parent, hub) end,  -- once; parent spans the list and details panes
    render = function() end,            -- every hub render while shown (W.ShellTitle/W.ShellTabs on hub)
    nav = function() return items, activeKey end, -- its index in the sidebar ({ key, label, icon, count })
    onNav = function(key) end,           -- set the state, then UI.Picker.Render()
    search = function(text) end, enter = function() end, step = function(delta) end, -- optional
    searchPlaceholder = "...",           -- optional; or a list of wordings, longest first: the first that fits the box shows
  })
  ```

  `UI.Picker.ShowSection(key)` shows one ("Guides" returns to the guide
  list), `P.Section()` names it, `P.Query()` is the search text. A section's
  top-level divisions go in `nav`, not in a tab row; `W.ShellTabs` on the hub
  is for views inside one division, and the section's frame starts under it.
  A section registered with `foot = true` sits at the rail's foot, above
  Options, instead of among the sections (`P.FootItems(onOptions)`: Options,
  then each foot section, from the bottom up).
- **Free mode** (`UI/FreeMode.lua` the door, `Polestar_FreeMode/Page.lua` the
  page; order 15, right under Guides). See "Free mode".
- **Import** is no section of the hub (it was a foot section until 0.4.4). Its
  code (`UI/Import.lua`, `UI.Import`) is built into Settings > Community guides
  (`UI/Packs.lua`: `UI.Import.Build(view)` once, `UI.Import.Layout(x, y,
  width)` with each layout of the page, `UI.Import.onChange` for the page to lay
  out again), as the section "Import a guide" between the installed community
  addons and the suggestions. `/polestar import`, `SHOW_IMPORT`, `UI.Import.Show()`,
  Home's "Import a guide" button and the guide list's last row, "+ Import a
  guide" (under the Community guides heading, which now always shows; not a
  category: `P.categories` leaves it out), open that page scrolled to it. The
  section is the way in for one small guide: what is pasted is read at once
  (`Import.Preview`) and shown before anything is saved ("Title · by Author · N
  steps · levels a–b · faction · licence"), with Import (Update when an older
  version is imported; nothing for the same or a newer one, with a line saying
  so) and Cancel, or the reason it is refused. Enter imports. Below, "Your
  imported guides" (title, "By author · version · licence", why a stored guide
  did not register, Delete with a second click to confirm). A community addon,
  for a route or a set, is the page's own "About community guides".
- **Guide menu** (the Guides section): three panes. Left: the categories with
  counts. Middle: Home (continue and suggested), Browse, Current (open tabs),
  Recent (the tabs closed, newest first, then the last guides loaded) tabs
  over one line per guide,
  `Title (min–max)`, in folders (a guide's `folder` when set, else leveling by
  faction and band, other guides by category; an optional Class guide in
  "<folder>: optional class quests" right after its class's folder, its row
  naming its reward, `P.OptionalReward`, #3925); search also matches `folder`
  and `keywords`. There is no faction filter (#2462): the menu lists only the
  guides this character can follow (`Guides.GuideMatches`: never the other
  faction's, nor another race's or class's), except the other races' starting
  zones of their own faction (`Guides.OtherStart`), which go in an "Other
  starting zones" folder right after the player's levels 1–30. Home's
  suggestions, Recent, Favourites, search (`Core/Search.lua`) and Lookup's
  curated guides keep to the character's side too (`Guides.OtherFaction`). A
  guide of the other faction opened anyway (an import, an old saved tab)
  shows the banner "This guide is for <faction> characters", never
  dismissed, and the arrow points nowhere in it (`Engine.OtherFaction`). Right: the
  selected guide's zone art, facts (led by a guide's `reward` tiles and
  `why`, "Guide data"), progress, pitch, pros and cons, a favourite
  star, "Load guide" and "Open in new tab". Selecting never loads; the buttons,
  a double-click or Enter do. The list's scroll area (and its bar) ends at
  the details' edge (the hidden footer marks the column); a redraw (a tab's
  progress, a selection, a guide registering) keeps the list where it is,
  and the details' pitch, pros and cons keep their place until another
  guide or quest search is shown.
  Home's Continue cards (one per open tab) show one row: as many as fit at
  220px (two at the default width), the active tab first, then the most
  recently used (`recentGuides`), then the rest in tab order; "Show all (N)"
  lays out every tab and "Show fewer" folds them again (kept for the
  session, not saved). A card closes its tab (`Engine.CloseTab`, which hands
  the active tab over) from the close button in its corner (under the
  pointer), its right-click menu (Close tab, Move left, Move right) or Y on
  a gamepad.
  `UI.Picker.ShowQuest(questID)` opens this search with the client's quest
  title, matching the exact ID in applicable guide goals. Its details put
  those steps and their tips before the pitch; selecting loads nothing.
  `UI/QuestLinks.lua` adds this action to the native quest log and objective
  tracker menus through `Menu.ModifyMenu`, only with the keyboard and mouse
  interface. It works without the Codex; only installed guides are searched.
  With Lookup enabled, Start quest guide opens and selects a new guide tab
  when possible and falls back to this search otherwise.
  Its search also lists Codex matches under the guides (`UI.LookupRows`,
  `UI.LookupCount`, `UI.LookupTotal` from `UI/Lookup.lua`): an "In the
  Codex" folder with up to three per kind and a "Look up everything" line;
  picking one opens the Lookup section at it. The round Polestar button
  in the quest details header opens the shared quest menu and follows
  Polestar's visibility setting.
- **Lookup** (`UI/Lookup.lua`, the hub section "Lookup", order 20;
  `UI.ShowLookup({ query, kind, id })` and `SHOW_LOOKUP(query, kind, id)` open
  the hub at it). Search only, never browsing: the hub's search box drives it
  (`Search.Query`, run when typing pauses for 0.15 s; the section's `search`,
  `enter`, `step` hooks); an empty search lists the recent lookups
  (`CharState().ui.recentLookups`, newest first, at most 10, kept when the
  player opens a page) and a hint. Sidebar (its `nav`): Everything and the
  kinds the search found, with counts; a kind filters the results only.
  Left: the results grouped by kind (five per kind under Everything with a
  "Show all" line; under one kind pages of 50, `opts.offset` for "Show more"),
  one line each (item icon or kind glyph in the gutter, the name in its
  quality colour lifted to 4.5:1 or its subject colour, a muted "No longer
  obtainable" / "No known source" chip for `status`, the subtitle right);
  only the rows in view are drawn, and only they get a subtitle
  (`Search.Subtitle`). Lookup has no tabs, so no tab row: it comes back only
  to say why the Codex is not there to search ("Loading the Codex…"
  re-queries on `CODEX_LOADED`); Enter is named in each row's tooltip. Right: the selection
  on a band (the zone art of its best located source), facts, the ranked
  sources of `Lookup.Sources` (asked once per selection; label, detail,
  travel, chance / price / standing; ones this character cannot use dimmed
  with `whyText`), a "Guide" button on the selected source, and pinned
  "Guide me" ("Open guide" when `Lookup.CuratedGuide` has one) calling
  `Lookup.Guide`; nothing guides to an unobtainable entity, and a mount
  without a curated guide has no "Guide me", only a note pointing at its
  sources and their "Guide". Guide results
  open in a new tab or among the guides; dungeons also open under Dungeons
  ("Open dungeon", `Dungeons.Open(key)`). Without the Codex pack
  (`Search.Status`) it says what is missing and still searches guides.
  Up/Down walk the results, Enter acts, Escape closes the hub.
- **Dungeons** (`UI/Dungeons.lua`, the hub section "Dungeons", order 30;
  `SHOW_DUNGEON(key)` from `Polestar.Dungeons.Open(key)` opens the hub at a
  page, nil at Home). A dungeon quest journal: dungeons grouped by level, a
  page per dungeon (`docs/DESIGN.md`, "Intent"). Sidebar (`nav`): For your
  level, All dungeons, 10–20 … 50–60, Raids, with counts; the faction filter
  (`CharState().ui.dungeonsFaction`, default this character's) as segments at
  the right of the tab row. Home: two cards per line in level order, the zone
  painting centred on the entrance (`List()` carries it; Home never decodes a
  page), name, levels, zone, quests for the filter, Forever and Your level
  chips; only the cards in view get their painting, the rest as they scroll
  in. The hub search filters the cards by name; Enter opens the first. A page:
  the painting in the header band with the title drawn on it (the hub's own
  Title, Subtitle and Band are faded/hidden while a page shows and restored
  on Home and when the section hides), a back chevron and the actions, right
  to left from the band's corner with the primary first, three at most (by
  priority; "Show on map" gives way first). The primary is "Hand in the
  quests" while `Dungeons.HandinPlan` holds a finished quest (`DS.HandIn` ->
  `Dungeons.HandIn`; the tooltip counts them and names what is not finished),
  then "Pick up the quests" while `Dungeons.PickupPlan` holds quests to take
  (`DS.PickUp` -> `Dungeons.PickUp`: the guide opens in a new tab and the hub
  steps aside; the tooltip counts the quests and those in the log), else
  "Guide me to the entrance" (`Dungeons.GuideTo`). After the primary: the
  other of the two guides ("Hand in the quests" is shown while any of the
  page's quests is in the log; with none finished its tooltip and, clicked,
  chat say what is open, `Dungeons.HandinText`), "Guide me to the entrance"
  and "Show on map" (`Dungeons.ShowOnMap`); with nothing to pick up or hand
  in, "Nothing to pick up" (shown while the page has quests for this side)
  says why in its tooltip and, clicked, in chat (`DS.NothingText`); no guide
  is built. Tabs Quests n, Attunement (Keys when each is a key; only on pages
  with one for the filter's side), Bosses n, Map. Quests: a card (panel ground,
  a rule under its head) per quest planned from the
  data (the objective measured on one shared string) so only the cards in
  view are drawn (`DS.PaintQuests` on scroll): the title in the client's
  difficulty colour (`GetQuestDifficultyColor`, else `QuestDifficultyColors`
  by level gap) lifted to 4.5:1, the state from `Compat.IsQuestCompleted`,
  `IsOnQuest`, `IsQuestReadyForTurnIn` and the level, level, requirement,
  classes, picked up inside (an item that starts it: when every known source
  of the item is inside, `Dungeons.StartDrops`; else the page's flag),
  shareable; Objective, Starts/Ends with pins
  (`Dungeons.GuideToPoint`); the Starts line names what drops a starting
  item (the boss, else the two likeliest mobs or objects, inside the dungeon
  or out) and is one link to
  `Dungeons.GiverTarget`: the giver of the first prerequisite still to do
  (its turn-in when that one is in the log), else the quest's giver (for an
  item start, the nearest mob or object outside that drops it), its
  tooltip saying which. An unavailable drop prerequisite sets the fifth
  result, `blocked`, so both Starts controls stay disabled instead of
  falling back to the quest's own giver or item location. A prerequisite
  item's page location is used only when its drop requirements are satisfied;
  the Chain (`Dungeons.Quest` per id, a pin each; the
  steps still to do numbered, the next one on an accent ground),
  Choose one / You get item tiles (border and name in the colour of the
  item's tooltip, else its quality, the client's then the page's, painted
  again when the item loads; hover `GameTooltip:
  SetHyperlink`, where Gear adds its upgrade line; modified clicks through
  `HandleModifiedItemClick`), XP, money and reputation chips. Bosses: kill
  order, name, level, each tied quest ("Kill it for", "Drops X for", "Drops X,
  which starts", "Part of"), a line opening the quest. Attunement
  (`Dungeons.Attunements`, `Dungeons.AttunementState`): per entry a head
  (state glyph, the name in quest or item colour, a chip: Done, "Not in your
  bags" for a key whose chain is done, "n of m done"; the facts: kind, who
  needs it, level, side; our note; the item tile with "You have it" or "Not
  in your bags or bank"; "Guide me through it" while something is left, which
  opens `Dungeons.Attune` in a new tab as the pick-up guide does) and a row per
  step of the filter's side (state glyph, the quest in its difficulty colour
  or what drops it, its state, giver and zone or chance and instance; a click
  sets the arrow there); the other side's entries carry no state. Map: the entrance and the quest givers on its zone painting. A dungeon whose entrance is not known
  paints its page's `zone` (the Codex takes it from the client's AreaTable: an
  open-world area of the instance's name, Forever's Blackmaw Hold in Azshara)
  whole on its card, header and Map tab, names it in the facts, and the Map tab
  says where it lies; one with no zone either wears its loading screen
  (`Dungeons.Art`, through `ZoneArt.Picture`). The list cards and the page header wear
  the dungeon's loading screen (`Dungeons.Art`'s crop, `paintBanner`) wherever it has one
  and the map's painting where it has none (the continent-shared instances); the Map tab
  is the map alone. Blocks, rows, tiles, chips and cards
  are pooled; quest states refresh on QUEST_ACCEPTED, QUEST_REMOVED,
  QUEST_TURNED_IN and PLAYER_LEVEL_UP, the Attunement tab also on
  BAG_UPDATE_DELAYED and UPDATE_FACTION. `UI.DungeonsSection` exposes
  `Open`, `Home`, `SetBand`, `SetTab`, `SetFaction`, `ShowQuest`, `Attune`, `Shown`
  (`shown.attune`: per entry its id, done, chip, guide, owned and step states)
  for tests and the preview.
- **Zone art** (`UI/ZoneArt.lua`): `UI.ZoneArt.Create(parent, width, height
  [, fadeColor])` and `UI.ZoneArt.Paint(art, uiMapID, focusX, focusY, index) ->
  painted, reveal`. The zone's world map painting from the player's own
  client, drawn the way the world map draws it: the base layer
  (`C_Map.GetMapArtLayers` / `GetMapArtLayerTextures`, layer 1, tiles
  row-major), then every overlay over it, so the zone shows whole, without
  fog of war. The client only lists the overlays this character has explored
  (`C_MapExplorationInfo.GetExploredMapTextures`), so the full list is
  generated: `UI/ZoneArtOverlays.lua` (`maps overlays`, below) registers
  `ZoneArt.RegisterOverlays(build, { [uiMapArtID] = { tileWidth, tileHeight,
  { textureWidth, textureHeight, offsetX, offsetY, fileDataID, ... }, ... } })`.
  It is drawn only when `C_Map.GetMapArtID(uiMapID)` is the art it was built
  for (and the tile size matches); otherwise the explored overlays are
  (`reveal` "explored", "full" with the table). Overlays split into tiles,
  the last column and row cropped from a power-of-two file, exactly as
  `MapExplorationDataProvider` places them, at the same desaturation, above
  the base. The place (`focusX/Y`, live-frame percent) lands mid-band
  horizontally and vertically mid-way between the top shade and the bottom
  fade (`art.psFocusY`), where nothing covers it; near an edge the painting
  zooms in up to `ZA.REFRAME` times so the place can stay there, and it never
  shows past the painting's edges. Only the base and overlay tiles the band
  shows get a texture, from per-band pools. Used by the route choice cards
  and the menu; the night band stands in without the art.
  `UI.ZoneArt.Picture(art, { file, l, r, t, b })` fills the band with a
  picture instead (a dungeon's loading screen, the crop square on screen, the
  band showing the picture's full width at its scale); the next `Paint`
  replaces it.
  `tests/zone-art-coverage.test.js` checks every shipped guide's
  zone, every recorded dungeon door's zone and the fixed paintings against
  the maps the client paints, and that every dungeon has a loading screen.
- **Community guides in the menu.** Our categories (Leveling, Professions, …)
  list only our guides; All, Favourites, Current, Recent and search cover every
  shown guide. A "Community guides" heading in the sidebar (a `W.ShellNav` heading
  row), present only while a shown pack has guides, lists one entry per such
  pack (`pack:<id>`, "<title> · <author>"), its guides grouped as ours are.
  Pack guides carry their pack's title in rows and results; the details pane
  has a credits line for every guide ("By <author> · <pack title> <version> ·
  <licence>", plus the pack's `source`; ours "By Polestar"). The empty states
  name both Polestar Guides and community addons.
- **Community guides page** (`UI/Packs.lua`, Options order 70, `/polestar
  packs`): one row per `Guides.Packs()` record: title, credits, guide count,
  website as a `W.Link` (the address without its scheme; the click opens
  `UI.ShowCopy("<title> website", <address>)`), source, and a `W.Switch` (`Guides.SetPackShown`) or
  the status text ("turned off in the AddOns list" with **Enable and reload**,
  "not loaded[: <reason>]", "needs Polestar <v> or newer" (or "needs a newer
  Polestar"), "broken: registered
  no guides", "refused: <reason>"); with problems a warning chip, **Show**
  (the list) and **Copy report** (`P.Report`: pack, versions, client build,
  every problem). Then **Suggest guides from** (`behavior.suggestFrom`,
  `Guides.SuggestSources()`), what a community addon is, and "Read more:" with a
  `W.Link` to docs/GUIDE_PACKS.md opening `UI.ShowCopy("Community guides,
  explained", <address>)` (`ns.DocsURL()` with `GUIDE_PACKS.md` for
  `PACKS.md`: the TOC's `X-Website` + `/blob/HEAD/docs/GUIDE_PACKS.md`, else
  "docs/GUIDE_PACKS.md in Polestar's source"). While `Guides.ProblemCount() > 0` the page's sidebar row carries
  the warning dot (a page spec's `dot`). Nothing goes to chat.
- **Install** (`UI/Welcome.lua`, frame `PolestarWelcome`, `SHOW_WELCOME`; the
  welcome it grew out of keeps its names in code and saved flags): centred,
  600 wide, up to six pages each under its own night hero, the gold rim
  (`W.Rim`) on top, with Skip install (Back on the last page), "Install ·
  Step 2 of 7" over the step dots (not buttons), Back and Next in the
  footer. Each choice writes its real setting the moment it is made, shown
  where it can be (the window re-skins, the previews redraw), so nothing
  waits for the last page and nothing needs a reload; each choice page ends
  on "Skip install keeps these as they are", and Skip install (the ✕,
  Escape) leaves every setting as it is. The pages: Hello, <name> (the
  suggested guide's zone painting engraved faintly into the night; what
  Polestar does, then three cards with miniatures built from frames: a goal
  row of the suggested guide, the gold dart going to its first walk's place,
  the library's Leveling, Professions and Reputation counts; a line on what
  the next pages do); Questing (quest automation as one switch for
  `behavior.autoAccept` and `autoTurnin`, `behavior.skipGrey`,
  `behavior.autoSelectGuide`, each with its description inline; then the
  stat weights gear advice uses, `gear.spec.<CLASS>`, as option cards:
  Automatic, the class's specs, a custom scale while one is in use);
  Targeting, with QoL (`qol.targetButton`, which brings its target list,
  under a preview of the list, `Buttons.NewListFaces`, or with
  `qol.targetSimple` of the single button's face and plate,
  `Buttons.NewFace`, faint while it is off; `qol.targetSimple` and
  `qol.targetPlate` as its children, greyed while the button is off, who it
  targets also while the single button is; `qol.markTarget`; `qol.pingTarget`; a line that the step key targets the same names without
  the button and that Move frames moves it); Groups and dungeons
  (`behavior.dungeons` as Skip them, Ask me and Run them once that setting
  exists, `ns.dungeonRoute` is on and `Engine.GuideDungeons()` has any; with
  it off the page is Groups, about group quests only; `behavior.groupQuests` as Ask
  me at each, Do them with a group and Skip them while `Engine.GroupQuests()`
  has any; shown while it holds one of them); Your route (polestar.guide's route demo, the same for everyone: the
  Elwynn Forest painting, Northshire Abbey to the Westfall bridge, the
  chosen style's illustrated walk as the site draws it; a switch leaves the
  last one as a faint dashed ghost and replays the trail, at once under
  reduced motion; `nav.routeStyle`, the setting Options' Route style dropdown
  writes, as three rows, Fastest, Balanced with its Recommended tag and
  Roads, each saying what it does: a click sets it live and Nav/Walk.lua
  searches again, right-click or the gamepad's Y puts Balanced back, and the
  pick follows the setting however it changes; a line on what every style
  keeps you away from; then `nav.lineStyle` as Line, Dots and Sparkles cards
  each previewing it); Your look (`ui.skin` from `Theme.SkinChoices()` as a
  list beside a large preview of the look under the pointer or the gamepad's
  focus, else the one in use, drawn by `Theme.DrawSkinCard`; that and the
  skin addons load when the page first shows, so a new character's login
  pays for neither; `ui.scheme` as preview cards in each scheme's colours
  while the house look is on; `gamepad.glyphs` while `Gamepad.IsActive()`);
  the last page (the guide `Guides.Suggest()` picks on its zone painting,
  with its level range and pitch; You're all set, with no reload, and what
  Start guide does or that the guide is open; Change it later, Settings and
  its search, `/polestar install`, with a Settings link; the beta note while
  `ns.routesBeta`; the Recorder pointed to with a link to its settings page,
  never switched on; the Discord invite as a link to the copy window;
  community guides with a Browse guides link to the guide menu; then Finish,
  and Start guide, or Choose a guide without one, while that guide is not
  the one open). Option cards: a radio ring, the name and what it does, the
  one in use on the selected wash in a 1px accent outline; a click sets it,
  right-click or the gamepad's Y puts the default back. The window takes its
  tallest page's height; a shorter page's body is centred in the room under
  its hero; taller than the screen less 24px all round, it scales itself
  down to fit. In the game's looks the title bar reads "Polestar Install"
  and the frame's own close button stands in for the ✕. Enter takes Next (Finish on the last page), Backspace goes
  back, every other key goes on to the game (Escape closes it through the
  game's close of special windows); LB / RB turn the pages. Once per new
  character (`PolestarCharDB.welcomeSeen`: 0 for a character with no saved
  `PolestarCharDB` as Polestar loaded, `ns.IsNewCharacter()`; set seen
  silently for one with saved data and no flag), 2 s after login, never in
  combat (a fight that starts with it up sends it aside, unmarked, until the
  fight is over), during a cinematic or over the route choice; a due
  Install that never opened stays due for the next login, and one that
  opened is marked on the character as it opens (a /reload or logout with
  it up does not repeat it); one the intro cinematic closes comes back on
  its page when the cinematic ends. Every page is in it only while the
  account has not had its Install (`PolestarDB.welcomeSeen`); a later
  character gets the welcome, the choices that are its own (the stat
  weights, kept per class) and the last page. The page set is fixed when a
  showing starts. Any close marks the account (and the character). About's
  Install tile, the settings search's Install result (About, "install", "setup", "wizard", "first
  run") and `/polestar install` (`/polestar welcome` too) open it with every
  page.
- **What's new** (`UI/WhatsNew.lua`, frame `PolestarWhatsNew`, `SHOW_WHATSNEW`):
  the welcome's look from its building blocks (`UI.Welcome.Kit`): 600 wide,
  centred, a compact night hero with "What's new in Polestar <version>", the
  newest entry of `NOTES` as note rows (glyph, heading, line under a
  hairline), and a footer with "Full notes: polestar.guide" (text), "Open the
  guide list" (the guide list's home view, with Suggested for you) and "Got
  it". Once per account on the first login after an update
  (`PolestarDB.whatsNewSeen` differs from the newest notes' version; missing
  on an account from before the window), 3 s after login, marked as it
  opens; never on a fresh install, in combat, during a cinematic, in an
  instance or battleground, over the route choice, or while the welcome is
  up or due (`UI.Welcome.Busy`, then `WELCOME_CLOSED`). A release with notes
  adds an entry at the top of `NOTES`; a note about a setting names it
  (`setting = "update.card"`): the whole note takes the hover wash and a
  chevron on its heading's line, and a click closes the window and opens the
  settings on that row, scrolled to and lit (`UI.ShowSetting(key)`, core's
  door in `UI/OptionsLoader.lua`: `O.JumpTo`, after the fight when asked in
  one before the settings have loaded). A note with no setting stays text.
  About's "What's new" and `/polestar whatsnew` open it again.
- **Copy window** (`UI/Copy.lua`, frame `PolestarCopy`, `UI.ShowCopy(title,
  text)` or `SHOW_COPY`): a small window with the band, a title, a read-only
  `W.CopyBox` holding the text, selected and focused, and how to copy it; ✕
  and Escape close it. `/polestar where` uses it. `opts` (`UI.ShowCopy(title,
  text, opts)`): `icon` and `iconColor` put a mark before the title, `hint`
  replaces the line above the box; the Polestar Discord's invite
  (`UI.ShowDiscord`) comes with Discord's mark.
- **Command box** (`UI/CommandBox.lua`, frame `PolestarCommandBox`,
  `UI.ShowCommandBox(text)` or `SHOW_COMMAND_BOX`): the window of the
  gamepad interface's "Run a command" (see [Gamepad interface](#gamepad-interface)): a
  small window on the copy window's look with a hint, an edit box in the
  look's edit-box skin, one line under it (the commands the first word
  begins, from `ns.CommandNames`, or an unknown command in the danger
  colour) and a Run button; ✕, Escape and B close it. `CommandBox.Parse`,
  `.Known` and `.Run` take a typed line (`next`, `/ps options`, `/way 52 40`,
  `/psrec on`) to `Polestar.RunCommand` or `PolestarRecorder_Command`.
- **Reporting a problem** (`UI/Report.lua`, frame `PolestarReport`,
  `UI.ShowReport()` or `SHOW_REPORT`): the guide window's bug (in the
  navigator while a guide is open), its menu's "Report a problem" and
  `/polestar report` open it on the step on screen. The player types what
  went wrong (`UI.Report.DESC_MAX`, 1000 letters, in a box that grows from
  three lines to seven, then scrolls); the report is `UI.Report.Text(description,
  details, spot)`: their words after "**What went wrong:**", then as bold
  lines under it the right spot when one is marked ("**Right spot:**") and
  the other addons that are loaded, names only, quest, map and guide addons
  first, then A to Z ("**Addons:**", left out when there are none), then
  `UI.Report.Details()` in a code block, one fact a line, taken when the
  window opens: Polestar's version and stage, the client build and locale;
  race, class, level (XP %) and faction (never the name or realm); the guide
  (title, id, pack and version); "Step n of N: title", with "the guide is at
  step m" while another step is looked at, or "skipped"; each goal (the first
  six, then "... k more goals") as `[>]` the window's current goal, `[→]` the
  arrow's when the player picked another (a row click, the waypoint keys),
  `[x]` done, `[-]` skipped, `[n/a]` not for this character or `[ ]` open, its line and count,
  `quest`, `npc`, `item`, `object` ids, `map <id> @x,y` as a guide writes it
  (`live` unless in the Era frame) and `spot i of n` for the arrow's spawn
  spot; the arrow's target and distance (and "your own waypoint" with its
  position when the player set it, the position alone while it is held on the
  way back to the corpse); where the player stands (zone, subzone,
  `map <id> @x,y live`); "Routes:" with the route style (`nav.routeStyle`:
  `fastest`, `balanced` or `roads`, in English) and only the routing settings
  away from their defaults (`real paths off`, `travel planner off`, `handed
  to Shortest Path Forever`), after Where so the bug bot still finds Arrow and
  Where by position and reads this line by its style word; "Travel:" with
  the travel plan's legs from the current one (`Nav.GetRoute`: each leg's
  caption and m:ss, "(maybe)" on a flight to a flight master the character
  may not have), none without a plan; "While here:"
  (`Engine.WhileHereState`, English words) with the line shown (its text,
  quest, step, yards) or "none", the radius, a hand-in's seconds out of the
  way ("hand-ins 20 s", or off) and the count of candidates, and
  without a line the nearest candidate's quest, step and yards (a hand-in's
  detour too) and why it does not show (out of radius, out of the way,
  turned away by the walk, quiet, in combat, an instance, a flight, an
  escort, no candidates, off); other packs that are on; the errors
  (`Polestar.Errors()`, plus with !BugGrabber its errors this session in
  Polestar's files, `BugGrabber:GetDB()`) by their path from the AddOns
  folder, and the calls the game blocked (`Polestar.Blocked()`) as "blocked
  in <addon>: <function> (<time>)": the newest three of both together, by
  `seq` (!BugGrabber's count as the newest), each counted; the quest log;
  and the Settings section, the settings changed from their defaults ("Caught
  errors and the Polestar Discord" above). Above the code
  block, under the player's words, bold lines for the right spot when one
  is marked and the other addons that are loaded (quest, map and guide
  addons first, then A to Z). Every line is cut at 100 bytes, and when the
  report is still longer than one Discord message (2000 characters) it
  gives up, in order, the log's oldest lines, the Addons line (shortened,
  then dropped), the packed settings, the goals other than the current
  one, the two after it and the arrow's (furthest first), the looks line,
  the settings list from its last line (counted into "+N more"), Packs, the
  quest log, the errors but the newest, then the planned and hidden lines,
  While here, Install, Routes, the Settings line and the newest error, and
  closes the block with "(trimmed to fit Discord)". The description is never cut, nor the versions, character,
  guide, step, current goal, Arrow, Where or Errors lines the bot reads. The
  Discord bot (`tools/discord-bot`) takes the code block for the details
  and everything above it, the bold lines included, as the description it
  quotes in the issue.
  "Mark the right spot" hides the window behind a bar (`PolestarMark`) while
  the player walks to where the step should have sent them; "Mark here"
  keeps `ns.WhereLines()` as the right spot, and "Clear mark" takes it out.
  Under it, the way to send the report: Discord's mark, "Report it on
  Discord", three numbered lines (press Copy report then Ctrl+C, open #bugs
  and press New Post, paste and post: the bot files it), "Copy report",
  which shows the report box under it selected, in the place of a note
  saying the report's settings are settings alone (a view of the report that
  scrolls, as tall as the window has room for inside a 720-unit screen,
  #1753), and "Get the invite", which
  opens the invite (`Polestar.DiscordURL`) in the copy window. Last, for a
  player with a GitHub account, "Open on GitHub" opens in the copy window a
  link to a new issue on Polestar's GitHub,
  `UI.Report.IssueURL(description, details, spot)`, whose query fills the
  issue form's fields by their ids: a "Wrong step" issue (`wrong-step.yml`:
  title, guide, step, character, the right spot, the report) when the
  player marked a spot, a "Bug report" (`bug-report.yml`) otherwise, both
  with the version and the addons. The report in the issue leaves out the
  Addons line and, in a Wrong step issue, the Right spot line: each has its
  own field. The whole link stays under `UI.Report.LINK_MAX` (GitHub
  refuses one much longer): the report gives up details in the same order,
  ending "(trimmed to fit the link)", then is cut from its end (the
  description only when it alone is longer than the link holds: a long
  Cyrillic or Chinese one, 6 or 9 characters a letter once encoded), and
  the addons field lists as many as fit after a line that
  counts them. Copy report and Open on GitHub wait until the description
  holds `UI.Report.DESC_MIN` characters. The game opens no links and has no
  clipboard for addons, so every text to take away is selected for Ctrl+C
  (`W.SelectCopy`: focused and selected, then again a frame later, once a
  box shown inside a scroll view is laid out); Ctrl+A (Cmd+A) or a click in
  a copy box selects it all again.
  A gamepad starts on "Copy report", or on "Mark the right spot" while it
  waits. The details, the issue's fields and the right spot are taken when
  the window opens or the spot is marked, so the guide moving on changes
  neither. What the player typed and the right spot stay while the window
  is reopened on the same step. The hub's and the settings' sidebars carry
  the Discord's mark at the end of the version line
  (`UI.Report.SidebarLink(shell)`), which opens the invite like
  `/polestar discord` (`UI.ShowDiscord`, `SHOW_DISCORD`).
- **Per-character UI state** in `CharState().ui`: `recentGuides` (ids, newest
  first, at most 10), `favoriteGuides` (id -> true), `pickerSelected` (id).

### Step browser

`UI/StepList.lua` (`UI.StepList`) lists every step of the guide in the
guide window, in place of the step card, the "Then:" lines and the journey,
in every look and in compact mode. A click on the step number opens it
(`StepList.Toggle`); a second click, a click on a card or Escape
(`PolestarStepList` in `UISpecialFrames`) closes it. A hide the layout did
not ask for (Escape) closes it; a hide of the whole window (Alt-Z, combat)
does not: the list hides its own frame too, so the next Escape is not spent
on it, and comes back with the window. Under the gamepad UI Escape does not
reach it (`ns.CloseOnEscape` adds nothing there); the step number closes it.
The guide finishing or another guide opening closes it, so the next guide
opens on its card. The open state is not saved. `GuideFrame.Layout` asks `StepList.Place(body, steps)` for its frame
and stacks it at `StepList.Layout(width, room)`, filling the space within
the window's height captured on opening (still limited by the screen's top
with Grow upward). Overflow scrolls; a short list leaves the spare space.
While the list is open the window's grip drags its height too (away from
the pinned edge: down, or up with Grow upward, 120 at least); letting go
saves it in `ui.stepListHeight`, which later openings use in place of the
window's height (0, the default: the window's height on opening).
In compact mode the window is too short to browse in: Layout passes
`StepList.Layout(width, room, least)` with the height cap as `room` and the
captured height as `least`, so the list grows the window to fit its cards up
to the cap and the window returns to its height on closing.
`StepList.Fill` reads `Engine.GetStepView` for each step not hidden for this
character (`UI.StepHidden`): all of them when the guide, the step on screen,
the live step, the progress, a step's gate (`Engine.StepGate`: whether it
applies, else which `when` predicate fails) or the names (`Names.revision`,
moved by each burst of names arriving) moved, else only the live and
the viewed step's cards. A step that is `na` with a `why` (it keeps its
number but its `when` does not hold now, #1940) joins a run with the `na`
steps around it; each run is one muted card, "N–M · Skipped for you", with
a line per distinct reason (the skip icon, six at most then "+N more"),
hovering it names the steps, and a click on it does nothing. An `na` step
without a `why` ends the run and has no card; the cards are measured again only when what one
says, the width, the style or the font changed. A card is a "N · title"
header, then a line per person and goal in written order as the step card
words them (`UI.GroupName`, `UI.GoalLine`, `UI.ReadingGoal`), a first goal the
title already says left out, six lines at most then "+N more". A finished step
other than the one on screen is its header alone. A click on a card looks at
that step (`GF.LookAt`, so nothing is un-skipped). On opening the step on
screen (else the live one) scrolls to the top. In a profession guide each
skill range (`section`, the view's `section` from `Engine.GetSection`) is a
heading over the first card under it, the range the player's skill is in
(`state` "current") in the accent colour, the others muted.
A card whose step has quests left out (`Engine.LeftOutHere(i, true)`) ends in
a muted "N left out here" line, each quest and why in its tooltip.

### What the guide leaves out

`Engine.LeftOutHere(i[, alone])` (#2634) lists the quests the route leaves
out at step i, each once, with the reason the engine's own marks give and a
fix: `{ quest, title, kind, text, fix, step }`. Kinds: `catchup` (the
catch-up's detour, its share from `Own.leftOutWhy`), `grey` (greyNeed),
`pre`, `closed`, `level`, `skipped` (unavailableFor's marks, with
unavailableText's wording), `when` (a step's `when` that fails,
`Own.whenText`) and the plan's quests left out with their steps for a
prerequisite from an earlier guide (`Own.hiddenAt`: at the step standing where
their accept was). Fixes: `{ kind = "chain", quest }` (`UI.LeftOutGuide`:
Lookup's guide to the quest through what it needs, else its Lookup page) and
`{ kind = "skipGrey" }` (the setting off; `SETTING_CHANGED` clears the
catch-up's quests at once). It takes the step's own hidden quests (Skip grey
quests, the catch-up, an accept waiting for a level) and the steps the route
passed over just before it, back to a step with anything done, one the
player skipped, or `Own.LEFT_OUT_STEPS`; `alone`: the step's own only. Never
a step or goal for another class or race, a dungeon run not taken, or a
quest done. Kept per evaluation (`generation`) and level.
The guide window's card (live window, `guideWindow.leftOut`, on by
default) shows a dim "N left out here" line that opens in place to a line per
quest ("title · why", "Guide me" on a `chain` fix) and "Turn off Skip grey
quests"; under an open `level` goal, `Engine.GrindHint(i)`'s "You're 31: the
quests after this are level 32–35" (the levels of the next
`Own.GRIND_NEXT` accepts) and "Worth doing near here" (this guide's quests the
character can take now with their giver within `Own.GRIND_NEAR_YD` of the player, a catch-up detour
included; a click shows the first one's step), then, in a guide that is no
leveling guide (a class, item or profession guide) waiting `LEVEL_BACK` (2)
levels or more ahead, "Level with <leveling guide> meanwhile: this guide picks
up at level N" (`GF.LevelBack`: the tab the class quest heads-up opened it
from, else an open leveling guide's tab, else `Engine.StartingGuide()` for a
new tab; a click shows that tab or opens it, the guide waiting keeps its own),
before the dungeon line; and
with `GF.OFF_ROUTE_NUDGE` (3) or more quests in the log off the route
(`RoutePlan.OffRoute`, worked out when the step changes) a line that opens
the quest room on them (`UI.ShowQuestRoom("offroute")`); off with
`guideWindow.questLogNotices` (Guide window > Parts > Quest log notices,
#4112), with the finished quests' row under the step and the end card's
"N quests aren't part of your route", the guide menu's Clean up quest log
and Hand in finished quests kept. The bug report adds
the reported step's list ("Left out here: title (quest) · why", five at most,
cut early when the report is too long).

### Journey panel

`UI/JourneyPanel.lua` (`UI.JourneyPanel`; adapted from Shortest Path
Forever's journey tracker with Cillian Berragan's permission) shows the
travel route's steps in the guide window, right under the focus they lead
to and above "Then:": a header ("Journey", the remaining time and distance,
a chevron; a click collapses it, `nav.journeyOpen`), "To <destination>"
(the target's label, in the place colour; a gathering area's is what to do
there and where, `Own.areaLabel`: "To Mine Copper Veins in Red Cloud Mesa",
and its last walk names the place, the target's `place`: "Walk to Red Cloud
Mesa", never the goal twice), then one row per leg from the
current one on (at most eight, then "3 more steps"): the leg's number in
the route, its glyph (by `leg.kind`, or `leg.step` for a walk's chokepoint:
lift, gate, bridge, cave, pass), its caption (`leg.label`; without one the
kind's words and where it ends, never "Unknown") and its time. Consecutive
walks with the same caption and the same hostile-town and detour lines are
one row, their times and yards added (0.3.7, `JP.Rows`; Fitz saw "Go to
Durotar" twice, the walk to a zone crossing and the walk across it): its
number is its place among the route's rows, a walk half done keeps its row,
and the arrow still walks each leg. Boats,
zeppelins, the tram and lifts add a line, "average wait 0:15 · ride 0:10"
("leaves in" once a ride timed the loop; "on board · 0:42" while riding).
A walk whose engine path enters the other faction's towns (`leg.hubs`) adds
"Hostile town: Southshore" (names joined by commas) in the warning colour.
The current row wears the accent glyph and the 2px selection bar; a click
on it opens the skip menu (`Nav.prompts.OpenMenu`), which also has "Back to
the guide" while the arrow is on a point of the player's own
(`Nav.IsOverride`). For that point the header carries an x as well, "Back
to the guide" (`Nav.BackToGuide`): the point lets go and the journey ends
(#1686). Marking a leg done is no way to end one: the route is planned from
where the player stands, so a leg not yet walked comes back.

Data: `Nav.GetRoute()` (legs, current index), `Nav.travel.Active()` (more
than one leg: a lone walk is the arrow's own distance and time, so the panel
stays away), `Nav.travel.Progress()` (a current walk's seconds and yards
left along its path; any other current leg, a flight, hearth or teleport,
counts its planned time down from when it became current, stamped on every
route event even while the window is closed), `leg.seconds`, `leg.yards` and
`ns.Transit.NextDeparture(kind, id, at, side)` asked at the time the route
reaches the dock; standing at the dock (60 yd), `Transit.NextArrival` too,
so a visit leaving within the boarding window shows its own wait rather than
the next loop. A departure line appears only where a departure is known.
Times are whole seconds rounded up, unreadable numbers count 0, and the
header adds up the rows. Steps are repainted on `ROUTE_CHANGED`,
`ROUTE_ADVANCED` and settings; a 1 s `C_Timer` ticker, running only while
the panel is on screen, changes the times alone (`SetFormattedText`), so the
window is laid out on a tick only when a departure line comes or goes.
`GuideFrame.Layout` places it (`JourneyPanel.Layout`
returns its height); never in compact mode. Off with `nav.journeySteps`
(Options, Arrow & routes, Routes, "Show the journey"); without Nav neither
setting exists. Non-secure frames only. Tests: `rust/crates/forge-addontest/tests/addontest/ui-journey.rs`;
render: `docs/preview/journey.svg`.

### Showing and hiding the window: rules, the floating button, the instance hint

`GuideFrame.ApplyVisibility` shows the window when `ui.shown` is on and its
own rules don't hide it now (`GuideFrame.RulesHide`): a fight with
`ui.combat` "hide", or a dungeon, raid, battleground or arena with
`ui.instance` "hide" (the default) until the player opens the window there
(`GuideFrame.ToggleInside`: Guide window in the minimap button's menu, the
key binding, `/polestar`).
Each call fires `GUIDE_VISIBILITY`.

- The floating button (`UI/Launcher.lua`, `ui.launcher`, off by default;
  Options, Guide, Window, Show and hide, beside the minimap button's own
  toggle; its look on Settings > Buttons): a `PolestarLauncher` on `UIParent` in the minimap button's
  look, and works as it does: click hides or shows all of Polestar
  (`Polestar.ToggleHidden`, dimmed while hidden), right-click opens `Maps.ShowMenu`, a drag
  (`ns.DragWindow`, Core/Init.lua, as every Polestar window and the HUD's
  frames: it follows the pointer from the first pixel, and the release's
  click after a move does nothing; with `ui.lockHud` only a Shift-drag,
  `ns.DragLocked`) saves
  its centre in `ui.launcherPos` (from the screen's bottom-left; unset: beside
  the window's default corner, `TOPRIGHT` -440, -256). It refreshes on
  `GUIDE_VISIBILITY` and its settings and hides while `RulesHide()` holds, so
  it goes in a fight or an instance as the window does and stays when the
  player hid the window. No frame exists until the setting is first on.
  Its look: `ui.launcherSize` (32px), `ui.launcherAlpha`, `ui.launcherIcon`
  (`logo`, or the `emblem` glyph in the accent or white) and `ui.launcherBack`
  (the disc), painted by `Launcher.Paint` on the face `Launcher.Face` builds,
  which the Buttons page's preview draws on a plain button of its own.
- Unlock mode (`Polestar_Options/UI/Movers.lua`, `ns.Movers`; `/polestar
  unlock`, again or `/polestar lock` to lock, Options, Guide, Window,
  Position, Move frames): a dim box with an accent hairline, the frame's name
  and its size over every registered frame whose feature is on, hidden ones
  at their default size. The mode is the settings' addon's: core keeps its
  door (`UI/Movers.lua`: the commands, `movers.*`'s defaults and `ns.Movers`,
  whose functions load the mode on their first call and which keeps the specs
  registered before it, `Movers.pending`; in a fight `Unlock` says no and
  nothing loads). `Movers.Register({ key, label, frame, size, get, set, reset,
  anchor?, enabled?, fixedSize?, keys?, save?, restore?, via?, settings? })`: `get` and `set`
  speak a point on `UIParent` in its units, and each frame keeps its own saved
  key and format
  (`ui.pos`, `nav.arrowPos`, `ui.launcherPos`, the character's `qol.buttonPos`,
  `maps.timerPos`, `maps.trackerPos`, `party.panelPos`, `rares.toastPoint`,
  `toasts.transport.point`, `toasts.whilehere.point`; UI/Toasts.lua adds the
  stacked alerts' line). A drag moves the live frame along and, on
  the drop, saves through `set` (`Movers.MoveTo`); it snaps (`Movers.Snap`,
  pure) to the screen's centre lines and the other boxes' edges and centres
  within 6 px with an accent guide (`movers.snap`), else to the grid out from
  the screen's centre (`movers.grid`, `movers.gridSize` 8, 16 or 32); Shift
  keeps a drag to one axis. A click selects (its centre's offset shown, and
  under the bar a panel with its name and that centre's X and Y to type:
  Enter moves it there on that axis, Tab goes on to the other field,
  `Movers.MoveCentre(key, x, y)`), the
  arrow keys nudge it 1 px (Shift 10), a right-click opens its menu by the
  cursor (Its settings: the spec's `settings` key through `O.JumpTo`, the
  boxes staying up; Reset position on a second click; Hide this box), and
  Shift-right-click hides the box for the session (`Movers.HideBox`; the
  bar's Show hidden (n), `Movers.ShowHidden()`, or a Move asking for it
  brings it back); the wheel over boxes on top of each other turns which is
  on top (`Movers.CycleStack(delta)`: down sends the top one to the bottom,
  up brings the bottom one up, until the boxes are laid out again), the top bar
  has its title with an (i) whose tooltip lists every mouse and key control,
  Grid, the size, Snap, Revert, Reset all positions (the shared dialog),
  Exit and Save and exit; holding Shift fades it (and the panel under it)
  away so a frame under it can be grabbed (`MODIFIER_STATE_CHANGED`, not
  while a field is typed in), and the first unlock on the account explains
  the mode in a callout under it (`W.Callout`, `PolestarDB.moversHint`). An unlock is a session: where each frame stood as
  it began is kept (`keys`: the settings `set` writes, as stored, nil at the
  default; else `save`/`restore`, the quest buttons' character spot; else
  `get`'s point). `Movers.Revert()` puts back what moved without leaving,
  `Movers.Changed()` counts it, `Movers.Save()`/`Lock()` end the session
  keeping it, and `Movers.Exit()` (Exit, Escape) asks in the shared dialog
  (Discard, Keep editing, Save and exit) when something moved, else locks. A
  move still lands at once, so a reload keeps it. A fight pauses the session
  (`PLAYER_REGEN_DISABLED`: the boxes go, `Movers.IsSuspended()`) and the
  fight's end brings it back as it was; it will not open in one. Nothing
  exists before the first unlock, and only a drag runs `OnUpdate`.
- The instance hint: the first time on the account (`PolestarDB.instanceHint`)
  the window hides itself on the way into an instance (not while Polestar is
  hidden, see "Hiding Polestar": the hint waits), `Nav.alerts.ShowNotice`
  puts "Polestar is hidden here" at the top of the screen for 12 s with
  `GuideFrame.HowToShow()`: the toggle's key (`GetBindingKey("POLESTAR_TOGGLE")`,
  named by `GetBindingText`) when bound, and Guide window in the minimap
  button's menu when the button is on, else `/polestar` (never with the
  gamepad interface). One chat line repeats
  it with where the setting is. `GUIDE_SHOWN` true takes the notice down.
  Accounts told by the older chat-only line (`instanceHideTold`, cleared now)
  see the notice once.
- `Nav/Alerts.lua`'s banner (`PolestarAlert`) carries both the transport
  countdown (`ShowBanner`) and these notices (`ShowNotice`, `HideNotice`): a
  notice wears the emblem in an accent ring, its line wraps to three lines
  and the banner grows by the extra lines; no linger after its time.

Tests: `ui.rs` (`in_dungeons_and_battlegrounds_*`, `floating_button_*`),
`nav-prompts.rs` (`alerts_a_notice_*`); render: `docs/preview/instance-hint.svg`.

### Alerts & toasts, Trackers (`UI/Looks/Toasts.lua`, `UI/Looks/Trackers.lua`)

Two Look pages (`alerts` 26, `trackers` 27). Each toast builds its frame
with its own builder and hands it to `UI.Toasts.Attach(kind, frame, { titles,
bodies, accents, relayout, hide, sandbox, shared })`: the rare alert
(`rare`), the transport banner and notices (`transport`), the class and
dungeon heads-up card (`headsup`, scaled over the guide window's scale) and
the class quest card in the guide window (`classcard`, inline: type, glow,
stripe, shine, note only). While you're here's toast (`whilehere`) is
`shared`: it lines up with the others and keeps its place, but wears the
theme's look and no `toasts.whilehere.*` but `seconds` and `point` (on the
Guide page since 0.3.8; the page has no tab for it). From then on
`toasts.<kind>.*` apply live: `scale`, `alpha`, `titleSize`/`bodySize`
(`Theme.SetFontScale`), `bgAlpha` (a share of `Theme.GroundAlpha`), `bg`,
`border`, `borderSize` (`UI.Toasts.PaintGround`), `enter` (slide, fade,
none) and `speed` (`UI.Toasts.Enter`/`Leave`), plus each one's time on
screen (`rares.toastSeconds`, `toasts.transport.linger`,
`toasts.headsup.seconds` 0 = until answered).
`toasts.stack` lines the three top-of-screen alerts up from the
`PolestarToastLine` anchor (`toasts.stackPoint`, a mover), `growth` down or
up, `spacing` apart, at most `max` (the oldest goes through its own hide).
The trackers do the same through `UI.Trackers.Attach` (`trackers.<kind>.*`:
`flight`, `instances`, `party` with `scale`, `width`, `alpha`, type sizes,
`outline`, ground, the flight bar's `bar`/`barHeight`/`barColor` and
`format`, and `combat` show/fade/hide and `instance` show/hide through
`UI.Trackers.Allowed`); the XP mark reads `trackers.xp.*` itself. The
previews (`UI.Toasts.Preview`, `UI.Trackers.Preview`) are sandbox frames from
the same builders (`Rares.Toast.NewCard`, `Nav.alerts.NewBanner`,
`ClassToast.NewCard`, `ClassCard.NewCard`,
`Maps.NewFlightTimer`, `Maps.NewInstanceTracker`, `PartyPanel.NewPanel`,
`XPMark.NewDemo`) with made-up content: no event, waypoint or sound until
Play, no `OnUpdate`, and a change while hidden waits for the next show.

Tests: `ui-look-toasts.rs`.

### Gamepad (`UI/Gamepad.lua`, `UI/GamepadGuide.lua`)

Ported from Ding! by Yendi (@moust4ki), GPL-3.0, and rebuilt on the Theme.
No Polestar window takes a button from the game while it is merely shown:
a window holds the gamepad only while it is the newest one open on screen
(a window shown under a hidden Polestar takes nothing until Polestar shows), out of
combat, with a gamepad active (the game's gamepad interface, or
`gamepad.withMouse` on with the keyboard and mouse) and `gamepad.navigate` on (focus mode needs
only a gamepad), through a frame that reads the buttons first
(`PolestarPadInput`, `OnGamePadButtonDown`), so neither the game's gamepad
interface nor another addon's overrides (Easy Controller, ConsolePort) go
before it; any other button goes on to the game. With the keyboard and
mouse interface, temporary override bindings (`SetOverrideBindingClick` on
the hidden buttons `PolestarPad<KEY>`) sit under the frame for a client where
the frame gets nothing. With Forever's gamepad interface on
(`Polestar.GamepadUI()`, see [Gamepad interface](#gamepad-interface)) none
is set: the game's own bindings on those buttons stay as its binding stack
left them, and the frame alone reads the window's buttons. Both are cleared
when the window closes. At `PLAYER_REGEN_DISABLED` (before the lockdown:
nothing is set in a fight) the window lets go first, then a binding row's
capture ends, each step in its own `pcall`, so an error in a row's callback
cannot leave the frame shown or a binding set for the fight; until
`PLAYER_REGEN_ENABLED` no window takes the gamepad, then the newest open one
takes it again. A button already down when a window takes the gamepad stays
the game's until released (`G.heldKeys`); a press that opened the window
stays Polestar's.

A window that shows by itself waits to be asked: the welcome at login (or
back after a fight or the route choice) and the route choice the engine
offers (`spec.unasked()`) take no button, unless a Polestar window held the
gamepad as they came. The focus binding (`POLESTAR_FOCUS`) gives the newest
waiting window the gamepad (`G.TakeWaiting`) before it starts focus mode,
and the waiting window's hint bar shows that binding's button when it has
one. Opened by the player (a binding, a chord, a click, A in another
window), every window takes the gamepad at once.

```lua
Polestar.Gamepad.Register(frame, spec)  -- navigation while `frame` is shown (the contract every window uses)
-- spec = { unasked = fn -> bool (this showing came by itself: wait for the focus binding),
--          rows = fn -> { widget, ... } (default G.Collect(frame): every shown, enabled, clickable
--          widget, the outermost one), initial = fn(rows) -> index, back = fn (B, Start; default Hide),
--          prevTab / nextTab = fn (LB / RB), reset = fn(w) -> handled (Y; default: a setting row's
--          right-click), x = fn(w) (X), activate = fn(w) -> handled (A; default w:Click()),
--          key = fn(key, w, isRepeat) -> handled, onFocus = fn(w),
--          close = button | false (where B's chip sits; default frame.Close),
--          actionLabel / xLabel / resetLabel = fn(w) -> text, backLabel, tabsLabel = text }
Polestar.Gamepad.IsActive() -> bool        -- Polestar.GamepadUI(); with the keyboard and mouse only with gamepad.withMouse on (off by default) and C_GamePad / GamePadEnable with a device plugged in
Polestar.Gamepad.Style() -> "xbox" | "playstation"  -- gamepad.glyphs, "auto" reads C_GamePad's labelStyle ("Shapes")
Polestar.Gamepad.ButtonName(button), KeyName(key) -> text   -- "A" / "Cross", "LT + A", "LB + D-pad up", "Ctrl + N"
Polestar.Gamepad.Glyph(parent[, name]) -> frame             -- frame:SetKeys(key or { button, ... }) -> width
Polestar.Gamepad.BindingKeys(action), ShownKeys(action[, pad]), KeyText(action), Bind(action, key), Unbind(action[, pad])
Polestar.Gamepad.WhoUses(action, key) -> { kind = "binding"|"addon"|"gamepad", name, action } | nil
Polestar.Gamepad.Capture(opts)                              -- a key, a button or a chord for a binding row
Polestar.Gamepad.StartFocus(), StopFocus(), ToggleFocus(), IsFocusing()   -- the guide window's focus mode
Polestar.Gamepad.TakeWaiting() -> bool                      -- the newest window waiting to be asked takes the gamepad
Polestar.Gamepad.HasWindow() -> bool                        -- a Polestar window holds the gamepad (for other gamepad addons)
```

- **Navigation.** Where widgets have places (a client; the test and preview
  stubs place none) the D-pad goes to the nearest widget that way (its
  distance plus twice how far it sits off the line), scrolling a list on at
  its edge; without, it walks `rows` in order. Left / right step a slider
  (`row.Slider`'s wheel handler) or a dropdown's choices instead. The D-pad
  repeats while held (0.4 s, then every 0.12 s). Until the player presses a
  button the focus follows `spec.initial` (a window fills its page after it
  shows); LB / RB start the new page on it again. Registered: the options
  (LB / RB: `Options.StepTab`, every page's tabs in order), the hub (LB / RB:
  `Picker.StepSection`, the rail's sections; X loads the focused guide), the
  shared menu (`PolestarMenu`, B closes it and the window under it has the
  gamepad back where it was), the welcome (LB / RB its pages), the route
  choice, the report and copy windows.
- **The look** (docs/DESIGN.md, "Gamepad"): one focus ring (`PolestarPadRing`,
  the focused widget's child: the hover wash under a 2px accent ring at 90%),
  one hint bar under the window holding the gamepad (`PolestarPadHints`, the
  panel skin, clamped to the screen, wrapping to the window's width, 300 at
  least) and one B chip left of its close button (`PolestarPadBadge`; the
  bar then leaves B out: each action shown once). The bar lists the D-pad,
  what A, X and Y do on the focused widget, LB / RB and B. `gamepad.hints`
  turns the bar and the chip off. Without a gamepad none of it exists.
- **Chips** (`G.Glyph`): a 20px circle per face button (Xbox's letter in
  Caption, PlayStation's shape: `pad-cross`, `pad-circle`, `pad-square`,
  `pad-triangle` in `Media/UI`) and D-pad direction (the chevrons), a capsule
  for the rest ("LB", "Ctrl"), "+" between the buttons of a combination; the
  chip wash, the name in text.
- **Focus mode** (`POLESTAR_FOCUS`, `TOGGLE_FOCUS`; a window waiting to be
  asked takes the gamepad first): `G.Open` of the guide
  window with its own spec: rows are its widgets (tabs, navigator, banner,
  person, goal lines, tip, up next), the first open goal first; A on a goal
  line aims the arrow (`rowClick`), or on the quest item's line (the item
  button `QoL.Buttons.item` shows the goal's `item`, or a `use` goal) is
  redirected to the secure binding `CLICK PolestarQuestItemButton`
  (`G.Redirect`, an override binding: not with the gamepad interface, where
  A clicks that line like any other); X runs the line's `OnEnter` (its
  tooltip) and again its `OnLeave`; LB / RB `Engine.Prev/Next`; Y sets
  `ui.compact` and ends the mode; B ends it; hiding the window or
  `GAMEPAD_COMBAT` ends it.
- **Bindings and chords.** Bindings.xml: `POLESTAR_TOGGLE`, `_NEXT`,
  `_PREV`, `_NEXT_WAYPOINT` and `_PREV_WAYPOINT` (`Engine.CycleWaypoint(1 |
  -1)`: a goal with spawn spots moves to its next or previous spot through
  `CycleSpot`, else the arrow moves to the step's next or previous open
  goal that has a place, round the step), `_FOCUS`, `_MENU`
  (`TOGGLE_PICKER`), `_OPTIONS` (`TOGGLE_OPTIONS`), `_REPORT`, and the quest
  buttons' `CLICK` bindings; `Polestar.Bindings` runs them, and every one but
  the `CLICK` bindings takes a chord. Every binding (the Recorder's too) has
  `category="Polestar"`: Options > Keybindings lists them in a section of
  their own after AddOns (the game shows a category that is no global string
  as itself; `_G.Polestar` is the addon's table), so their names are short
  (the column fits ~22 characters) and say no "Polestar". No binding has
  `searchTags`: after login the game builds the Options search's list of
  bindings and asks `C_KeyBindings.GetSearchTagsForAction` for each one's
  tags (each tag is a global's value) outside `securecallfunction`
  (Blizzard_SettingsDefinitions_Frame/Keybindings.lua,
  `CreateSearchableSettings`), so a global of ours there (0.3.7's
  `BINDING_TAG_POLESTAR`) tainted that list and every search after it, and
  the game blocked the Discord sign-in row's `C_Discord.IsUserOAuthed()` in
  the results, blaming Polestar or the Recorder (#1996, #2207;
  `tests/lua/stub_options_search.lua`). The search finds a binding by its
  name. Bindings are saved by name, so moving the
  section keeps every key. Nothing is bound unasked. A binding goes into the
  binding set in use (`SaveBindings(GetCurrentBindingSet())`: the account's
  or the character's). With the gamepad interface on, its own binding
  context is active (`Enum.BindingContext.GamepadModeInGameCore`, turned on
  by Blizzard_Gamepad's Core.lua) and what it binds on a button runs in
  place of the default context's binding: a gamepad button is bound, listed
  (`G.BindingKeys`: that context's buttons first, then the default
  context's keys it leaves free) and unbound there, and the default
  context's buttons (the keyboard and mouse interface's) stay as they are
  (#688). The quest buttons' key labels and the rare card read the same
  list (`Buttons.BindingKey`). A chord
  (`"PADLSHOULDER+PADDUP"`) is Polestar's own, in
  `PolestarDB.gamepad.chords[action]` (account-wide, outside the settings,
  so "Reset all settings" keeps it), never bound: while chords exist and a
  gamepad is active, the driver reads their first buttons (`IsKeyDown`,
  the chords parsed once per `GAMEPAD_BINDINGS_CHANGED`) every 0.05 s, and
  every frame while one is held; then, out of combat, `PolestarPadChords`
  reads the gamepad first and keeps the second button from the game; any
  other button goes on. A chord does nothing in a fight (`chordsFree`, and
  `runChord` itself: its window could not take the gamepad, and the button
  reached the game as well), while a Polestar window holds the gamepad, a
  binding row waits, the chat has the keyboard or a game window the
  gamepad's focus (`GamepadMode.FrameControlsManager.focusedFrame`, the
  field read, never a call), nor with another shoulder or trigger held
  (LB + RB + Up is not RB + Up). With the gamepad interface, LB and RB are
  its targeting modifiers (held, the D-pad and face buttons pick, mark and
  assist; both held, the D-pad pages the bars and opens the quest tracker
  or the chat): `G.WhoUses` names any chord on them as the game's. The
  quest buttons' secure clicks take no chord: a combination is the game's,
  with a button it makes a modifier (`GamePadEmulateShift` / `Ctrl` /
  `Alt`). Polestar never changes the game's gamepad settings.
- **Binding rows**: the registry's `binding` control (`G.BindingRow`). A (a
  click) captures (`G.Capture`): a gamepad button on its release, two
  buttons as a chord, a keyboard key with its modifiers; B tapped cancels, B
  held a second binds B, Escape cancels, so do a fight and 20 s idle. A key
  someone else has (`G.WhoUses`: another binding or chord, another addon's
  override, Easy Controller's own chord read from its saved settings, the
  game's gamepad interface) is named in danger and bound by a second A within
  5 s. Y (right-click) unbinds what the row shows: the gamepad's keys while a
  gamepad is active, else the keyboard's.
- Messages: `GAMEPAD_BINDINGS_CHANGED`, `GAMEPAD_CHANGED(active)`
  (`GAME_PAD_CONNECTED` / `DISCONNECTED` / `ACTIVE_CHANGED`),
  `GAMEPAD_COMBAT` (the gamepad went back at `PLAYER_REGEN_DISABLED`).

## Rares — rare NPCs and treasures

`addon/Polestar/Rares/` (`Rares\Rares.xml`, loaded after `UI\UI.xml`):
`Rares.lua` (settings `rares.*`, history, the decision), `Detect.lua` (client
events), `Pins.lua` (map layers), `Toast.lua` (the alert), `Options.lua`
(Discovery → Rares: When a rare shows up, How rares are noticed; Map
→ Rares, travel & zones → Rares and treasures), `View.lua` (the hub section).
Everything is off with `rares.enabled`; a detection path that is off has no
event registered.

```lua
Polestar.Rares.Decide(s, ctx) -> action, reason   -- pure; "alert" | "hold" | "record" | "skip"
Polestar.Rares.Sighting(s, where) -> action, reason -- decide, record, alert (RARE_SPOTTED)
Polestar.Rares.History() -> { [key] = { kind, id, name, level, t, first, n, map, x, y, src, alerted, dead } }
Polestar.Rares.Info(kind, id) -> { kind, id, name, level, levelMax, elite, instance, spawns, loot } | nil
Polestar.Rares.BuildPins(o) -> pins                 -- pure pin selection
Polestar.Rares.Show(kind, id)                       -- SHOW_RARES: the hub section at it
Polestar.Rares.FOUNDER                              -- "Fitz Polestar", the founder's character
Polestar.Rares.IsFounder(name) -> bool              -- that full name exactly ("-Realm" allowed)
Polestar.Rares.DecideFounder(ctx) -> action, reason -- pure; "alert" | "skip"
Polestar.Rares.FounderSighting(unit, source, guid)  -- a player unit from Detect
```

- **Detection** (APIs verified against `.ref/wow-ui-source-forever`, 1.60.1):
  vignettes (`VIGNETTE_MINIMAP_UPDATED`, `VIGNETTES_UPDATED`,
  `C_VignetteInfo.GetVignetteInfo` / `GetVignettePosition`; Forever's world
  map adds `VignetteDataProvider`): a creature behind a vignette is a rare, a
  game object a treasure, with its exact position; nameplates
  (`NAME_PLATE_UNIT_ADDED` + `UnitClassification` "rare" | "rareelite"),
  target (`PLAYER_TARGET_CHANGED`) and mouseover (`UPDATE_MOUSEOVER_UNIT`).
  A unit counts when the client calls it rare or the Codex (if loaded) knows
  its NPC as one. Secret values read as unknown, and a name that is empty or
  the client's "Unknown" placeholder (`UNKNOWNOBJECT`, a creature not cached
  yet) reads as no name (`Detect.NameOf`). Event payloads only: a GUID
  is looked at once per 3 s, except a confirmed alive-to-dead transition;
  unchanged dead observations remain throttled. The full vignette scan runs
  at most every 2 s and never in combat. Nothing is detected inside instances.
- **The decision**: off, instance, path off, players and pets, not a rare →
  skip; on the player's side → skip (a unit alive with `UnitCanAttack`
  false; a vignette whose NPC the loaded Codex gives the player's faction);
  the faction leaders the 0.4.1 Codex listed as rares (`Rares.NOT_RARE`) are
  never rares (no alert, pin or list row); muted (`rares.ignored`) → skip; dead, alerts off, treasure alerts
  off, or alerted within `rares.cooldown` minutes → recorded only; in combat
  without `rares.combatAlerts` → held until `PLAYER_REGEN_ENABLED` (dropped
  after a minute); otherwise the alert fires immediately (`RARE_SPOTTED(alert)`,
  sound `rares.soundKit` when `rares.sound`). Release rechecks the decision
  against current settings, instance and cooldown state before marking it
  alerted. An observed death cancels a held sighting only when both have the
  same known creature GUID; historical deaths and NPC ids alone never cancel it.
  A sighting without a name takes the Codex's, else the history's from an
  earlier sighting, else alerts as "Unknown rare" marked `unnamed`. A later
  sighting that alerts nothing (cooldown, combat hold) and carries the name
  sends `RARE_NAMED(key, name)`, and the card showing that rare unnamed takes it.
- **History**: account-wide per realm (`"?"` while the client does not give
  it, "Unknown realm"), `PolestarDB.rares.history[realm][key]`
  (`"rare:<npc>"`, `"treasure:<object>"`, `"name:<name>"` without an id), at
  most 400 entries; the cooldown reads `alerted` (epoch seconds), so it
  survives a reload. Losing it only resets cooldowns and the Seen list.
- **Toast** (`PolestarRareToast`): name, "Level n Rare · 85 yd · Zone"
  (vignettes: the distance; units: "in sight"; a vignette without a position:
  "known spawn 120 yd"), "Set waypoint" (the vignette's position, asked again
  on the click and on parent maps when the player's map lacks it; a unit:
  where it was seen; else the nearest known spawn on the player's continent,
  or no waypoint), "Show rare" (the section) and, for a rare, "Target": a
  secure button (`PolestarRareCardTarget`, on UIParent, registered for press
  and release with `useOnKeyDown` false so it acts once, on the release,
  whatever `ActionButtonUseKeyDown` says) over the card's own
  runs `QoL.Buttons.RareCardMacro` (`/targetexact` the name, `/ping
  [@target]` where the client has `SLASH_PING1`, always, as the rare button
  does; the Target button, its rows and the step key ping on a right
  click (`Buttons.SetMacros`: `type2`/`macrotext2` beside the left click's
  `type`/`macrotext`), and on the left click too only with `qol.pingTarget`,
  off by default, never for a raid member without lead or assist:
  `Buttons.QuestPingLine`; the mob's `/tm` with `qol.markTarget`); for the founder it runs `Buttons.FounderMacro`.
  An `unnamed` alert has no Target until `RARE_NAMED` names it (the card keeps
  its time left; no second sound). Its
  macro and its anchor to the card are set only out of combat;
  `PLAYER_REGEN_DISABLED` (before the lockdown) lets go of it, so the card
  can still move and close in a fight, where Target shows disabled with a
  tooltip naming the rare button and its key. `rares.toastSeconds` with a
  drain line, held under the cursor, draggable (`rares.toastPoint`).
- **The founder** (`rares.founder`, on; Discovery → Rares → When a rare
  shows up): a player unit on the nameplate, target or mouseover path goes
  to `FounderSighting`, which matches `Compat.UnitFullName(unit)` (Forever's
  names carry a surname: `UnitName` gives first name and surname, or the
  two in one string) against `Rares.FOUNDER` exactly; "Fitz Poletsar" or
  "Fitz" alone never match. `DecideFounder`: module or option off, the
  player is the founder (his own client), an instance (battlegrounds and
  arenas too) or combat → skip; after an alert, skip while he is still
  listed (`stillHere`) or within 24 hours (`cooldown`; account-wide,
  `PolestarDB.rares.founderAt` in `time()` seconds, so /reload and relog
  keep it; a saved time in the future is ignored; this session's `GetTime`
  alert counts too). The alert is `RARE_SPOTTED` with `kind = "founder"`
  (`enemy` when his faction differs; both factions get it): the toast shows
  his crest alone (`founder-emblem`, 40 px, untinted, no ring; the others keep their tinted glyph in the ring), "The Polestar founder is nearby!", his name and zone, a
  nudge to wave (another line for the other faction), the card's Target
  button (it waves) and no waypoint or section button. Nothing enters the
  history. He is listed in `Nearby()`
  for the rare button while shown (looked at every 45 s), and the button's
  macro for him is `Buttons.FounderMacro`: `/cleartarget [nocombat]`,
  `/targetexact Fitz Polestar`, `/targetexact [noexists] Fitz` (Forever's
  own unit menu targets a surnamed player by first name when regional
  unique names are off), `/wave`. Only the player's click runs it.
  One wave and done (#4987): the founder's macro is on `type1` (the card's
  secure button and the rare button; a rare's macro stays on `type`, and
  `applyRare` clears the other one as the name in front changes), so only a
  plain left click or the key runs it; a modified or right click finds no
  action. A key binding with a modifier as the rare button's left click
  (Shift-E, say) holds that modifier, so it doesn't wave either. The click
  that waved (out of combat, on the event the secure handler acted on) calls
  `Rares.FounderWaved`: his card stays up and closes on its own, its button a
  disabled "Waved" holding no macro (`Toast.Waved`); he leaves `Nearby()` and
  the rare button, whose release of that click doesn't move the cycle on (the
  first rare stays in front); and `CharState().founderWaved` (`time()`, per
  character, so a /reload keeps it) makes `DecideFounder` skip with `waved`
  while the wave is after the account's last alert and that alert's day isn't
  up, before `stillHere`, so no button offers him again until his next alert.
  In combat a click still waves (the macro is secure) but doesn't count: the
  card and the rare button keep him, as before.
- **Pins**: layers `rares.rare` and `rares.treasure` through `Polestar.Pins`,
  zone views of the world map and the minimap per kind (`rares.worldRares`, `worldTreasures`,
  `minimapRares`, `minimapTreasures`; all off by default, Map → Rares, travel & zones →
  Rares and treasures); one pin per distinct spawn (spawns of
  one rare within 1.5 map percent share it), rares at grey levels left out
  with `rares.hideGrey`, elites ringed, ones seen in the last two hours
  glowing. Click: the section; Shift-click: waypoint. The Codex loads when
  the world map opens with a world kind on, or after login with a minimap
  kind on. A layer is due once its minimap kind is on, or its world kind is
  on and the world map has opened; only then are its records decoded, 40 per
  frame, never inside `Codex.Load` (`CODEX_LOADED` only schedules a refresh
  for the next frame), so a search or tooltip that loads the Codex pays
  nothing for the pins.
- **Section** (hub, order 50): nav Rares / Treasures / Seen with counts, the
  hub search filters by name or zone; list by zone (the player's first) or,
  under Seen, newest first; the selection shows Drops (its signature drop
  from `Codex.Loot`: the best quality, then the highest item level; no loot
  table, no drop rates; click opens Lookup, Alt-click `Lookup.Guide`), Where (`Lookup.Sources(kind, id)`: spawns with travel; a
  click sets the waypoint) and Seen. "Look up" opens it in Lookup.

## Talents — talent plans

`addon/Polestar/Talents/` (`Talents\Talents.xml`, loaded after `Rares\Rares.xml`):
`Talents.lua` (settings `talents.*`, the plan per character in
`PolestarCharDB.talents.build`, progress, validation, the unspent-point reminder),
`Builds.lua` (generated by `forge data talents build`), `Overlay.lua` (the talent frame),
`Options.lua` (Questing → Talents → Talent plan), `View.lua` (the hub section,
order 40).

```
Polestar.Talents.Current() -> { data, build, live, valid, level, granted, state, staged } | nil, reason
Polestar.Talents.State(build, ranks, level, granted) -> { status, done, total, next, nodeNext, offPlan, spent, points, unspent, source }  -- pure
Polestar.Talents.Replay(data, build) -> errors              -- pure; the snapshot's rules
Polestar.Talents.Validate(data, live) -> { map, back, moved, missing, ok }
Polestar.Talents.Choose(key | "auto")                       -- per character; "auto" follows Gear's spec, else the column with most points
Polestar.Talents.Show()                                     -- SHOW_TALENTS; /pole talents
```

- **Client.** Forever's talents are one C_Traits tree per class (Paladin:
  TraitTree 1100), three spec columns, tier gates on points spent in a
  column, seven arrows. Every call goes through `Talents.Client`
  (`Compat.TalentConfigs`' first config: the active spec group's, as the talent frame shows it; `C_Traits.GetTreeNodes`,
  `GetNodeInfo`, `GetEntryInfo`, `GetDefinitionInfo`, `GetTreeCurrencyInfo`). Refreshes are queued
  to one per frame on `TRAIT_CONFIG_UPDATED`, `TRAIT_NODE_CHANGED`,
  `TRAIT_TREE_CURRENCY_INFO_UPDATED`, `ACTIVE_TALENT_GROUP_CHANGED`,
  `PLAYER_TALENT_UPDATE` and Gear's spec changes; `TALENTS_UPDATED` follows.
- **Classes.** One plan file per class (`talents/forever/<class>.json`);
  `forge data talents build` writes them all into `Builds.lua`, one `T.Register` per
  class, sorted by class. `T.Register` keeps only the player's class
  (`UnitClass("player")`): the other classes' plans are dropped unexpanded,
  so a character holds one class's plans, not all nine. The tool finds each class's tree by its class skill
  line (`CLASSES` in `rust/crates/forge-data/src/talents.rs`) and leaves out a stray
  copy of a talent far off the grid (1.60.1.70374 and 1.60.1.70450: Hunter node 104982,
  Lightning Reflexes again; Priest node 105865, Holy Specialization again).
- **Validation.** `Builds.lua` carries the tree the plans were replayed on.
  At run time each node is matched by ID (same rank count and name), else by
  name and rank count (a moved ID); a planned talent not found makes the plan
  out of date: the section says so and the frame gets no marks.
- **Points.** A plan is an ordered sequence of picks, not a schedule: the
  addon never assumes when a point arrives (a Legacy talent such as
  Talented (Adventure) grants them from level 5). Granted points (spent plus
  unspent) come from the tree's currency (`C_Traits.GetTreeCurrencyInfo`, as
  the Recorder reads it); one point a level from 10 is the fallback only when
  the client gives none. Whenever a point is unspent the next pick is marked
  and the reminder names it; nothing is muted for the level cap. Levels in a
  plan's notes are shown as approximate ("Around level N").
- **Rules.** The source plans are written one point a level from 10 (the
  replay's order); a pick is the next rank of its
  talent; gates and arrows as the tree has them. Of several arrows into one
  talent any one opens it (the client's SufficientForAvailability edges: the
  Hunter's Intimidation, from Bestial Swiftness or Bestial Wrath); a line
  the client only draws (TraitEdge type 0) is no arrow. Whether an arrow needs its
  source at full rank or one rank is `PREREQ_RULE` in
  `rust/crates/forge-data/src/talents.rs` (`PREREQ_RULE`, default `"full"`, unconfirmed in game);
  `Builds.lua` carries it as `prereq` and `Talents.Replay` follows it.
- **Overlay.** Post-hooks only: the frame's `OnShow` and EventRegistry's
  `TalentFrameBase.ButtonsUpdated` / `ConfigUpdated`, and each button's
  `OnEnter` (`HookScript`) for the tooltip line. Marks are our own child
  frames: a ring on the next pick while a point is unspent, the pick number
  of each talent's next planned rank (an order, never a level), a flag on
  ranks off the plan; the tooltip line says "pick #N". Staged ranks count. Nothing is drawn while inspecting or for a
  loadout that is not the active one; in combat the redraw waits for
  `PLAYER_REGEN_ENABLED`.

## Alts — the Characters page

`addon/Polestar/Alts/` (`Alts\Alts.xml`, loaded after `Talents\Talents.xml`):
`Snapshot.lua` (`Polestar.Alts`: the saved snapshots, the events that write
them, the `alts` command), `Options.lua` (Discovery → Lookup),
`View.lua` (the hub section, order 60).

```
Polestar.Alts.Key() -> "Name-Realm" | "Name"                -- as Maps/Instances.lua files its entries; "Name" with the realm unknown
Polestar.Alts.Unclaimed() -> entries                        -- this name's "Name-<realm>" entries left apart with the realm unknown
Polestar.Alts.List(sortBy) -> entries                       -- the playing character first, then "seen" (default) | "rested" | "level"
Polestar.Alts.Forget(key) -> boolean                        -- never the playing character
Polestar.Alts.Write(silent, touch) -> boolean               -- the playing character's entry (touch: only `seen`); false with alts.enabled off
Polestar.Alts.ProjectRested(entry, now) -> xp | nil         -- no saved state; nil at the level cap (now defaults to the server time)
Polestar.Alts.Rested(entry, now) -> xp | nil                -- live for the playing character, else projected
Polestar.Alts.IsCurrent(entry), Polestar.Alts.MaxLevel(), Polestar.Alts.Enabled()
```

- **Store.** `PolestarDB.alts.chars["Name-Realm"]`, one small entry per
  character: name, realm, class, race, faction, level, xp, xpMax, rested,
  resting, zone, bind, money, profs (skill line to rank), tabs (up to six
  `{ id, title, step, count, complete }` from `Engine.GetTabs`) with `active`,
  mats (item to count: the profession guides' materials in its bags, bank and
  mail, `Materials.OwnCounts`), `seen`
  (server time), `key`. Values that equal nothing are left out. An alt's
  entry is as of its last write, normally its logout. While the client does
  not give the realm the key is the name alone and the character's one
  "Name-<realm>" entry moves there at login; with several, none moves and the
  page says so under the list ("Unknown realm").
- **Writes.** All in the world: at login (after five seconds, once the tabs
  exist), on resting changes at once, on level-ups, XP, zone, money, skill and
  tab changes and new bank and mail counts (`MATERIALS_COUNTS`) coalesced into
  one write every ten seconds (a single pending
  timer) while not resting, and at once while `IsResting()` reads true, and at
  once when the player asks to leave (`PLAYER_CAMPING` / `PLAYER_QUITING`
  where the client has them). `Logout` and `Quit` are protected functions and
  are not hooked; writing at once while resting (an inn or city, where an
  instant logout is possible) is what leaves the saved entry current when
  they are used. Also when the Characters page is drawn (so the playing
  character is current there) and when `alts.enabled` is turned on. A write merges into the entry: a field that does not
  read keeps its saved value; the zone is the zone-type map above the player's
  map, not an indoor area's name. `PLAYER_LEAVING_WORLD` and `PLAYER_LOGOUT`
  read nothing and only move `seen`: the client answers wrongly while the
  world goes (resting false, no gold, no map, the indoor area for the zone),
  plausibly enough that nothing could tell, so those reads would overwrite
  good values. `ALTS_UPDATED` follows a write. `alts.enabled` (default on)
  off: no events registered, no writes; saved entries are still listed, and
  can be forgotten.
- **Rested XP.** `ProjectRested` uses Classic's rules as named constants
  (`REST_PER_8H`, `AWAY_FACTOR`, `REST_CAP`); Forever's rates are unverified,
  so an alt's figure is an estimate.
- **Section.** One `Button` row per character (so the gamepad can focus it),
  sorted by `alts.sort` (the hub tabs: Last played, Most rested, Level); the
  sidebar has an entry per character, which selects and scrolls to its row; the instance count, in the subtitle, is `Maps.GetInstanceStatus()`.
  Forget uses `W.Confirm`. `SHOW_ALTS` opens it (`/pole alts`).

## Toolchain (Node ≥ 24, zero npm dependencies)

`node tools/polestar.js <command> [args]`. Each command is a module
`tools/commands/<name>.js` exporting:

```js
module.exports = { name, summary, usage, async run(argv) { return 0 /* exit code */ } }
```

The dispatcher discovers them; adding a command never edits a shared file.
Shared helpers: `tools/lib/paths.js` (the repository's folders), `tools/lib/cli.js`
(argument parsing, diagnostics), `tools/lib/game/` (XP rules, races and
classes), `tools/lib/lua.js` (run Lua 5.1, convert Lua data to JSON),
`tools/lib/tga.js` (anti-aliased TGA textures).

Every command, every generated file and the rebuild order: [tools/README.md](../tools/README.md).

### Packs (pack mode)

The guide commands work on a pack: the folder given as their one argument
or in `--pack <dir>` (one of the two; it must hold `pack.json`), else the
nearest folder holding a `pack.json` (this one or a parent), else our
`guides/` (`tools/lib/pack/locate.js`). `tools/lib/pack/manifest.js` reads and
checks `pack.json`; `tools/lib/pack/format.js` holds the contract constants
(`FORMAT`, `NEEDS`, the id rule, reserved ids, the generated-folder marker);
`tools/lib/pack/build.js` builds a pack's files; `tools/lib/dsl/project.js`
loads a pack with our guides as context (their `next` targets and chains seen,
their own diagnostics not reported).

What `compile` writes into a pack's folder: Core, "Guide data (compiled Lua)".

| Command | In a pack |
|---|---|
| `new [dir]` | writes a pack from `tools/templates/pack/` (the CI workflow and devcontainer only when the clone has an `origin`) |
| `lint`, `compile` | checks with our guides as context; writes `<pack>/dist/<folder>/`; `--format text\|json\|github` |
| `export <file.guide>` | lints the file's pack (the nearest `pack.json` above it) and prints its one guide as an import string (`tools/lib/pack/importstring.js`; PACK_FORMAT.md, "Import strings"); refuses a file with errors, of several guides, of Polestar's own, over 60 steps or 50,000 characters. `play` and `dev --play` give the same string (`POST /api/import`, the page's Copy import string) |
| `doctor` | Node, Lua, reference data, AddOns folder, `pack.json` |
| `find` | quests, NPCs, objects, items, inns, flight points and our guides as guide lines (`--json`); `--kind inn\|flight` without a text lists every inn or flight point (from `travel.json`) |
| `playtest` | every guide to the end per class (`tools/lib/playtest.js`, also behind `tests/guides.test.js`); a guide starts with the prerequisites of its accepts that the guides chaining into it turn in already done, and those they leave for it only to hand in in the log, as for a player arriving on the route. Plays run with the arrow's journey off (`nav.travel`): the simulated player is set down at each goal, never riding the journey's boats or portals, in a world without walking maps or floors, so a live route would still be on its first leg at a goto with a height (`Nav.AllowGuideArrival`); journey prices (`Nav.EstimateTravel`, which route choices weigh) still work. Plays run on a pool of long-lived lua5.1 processes (`tools/lib/luapool.js`, `tests/lua/pool.lua`; `POLESTAR_PLAY_WORKERS`, default 8): each play in a fresh environment, the addon's and the pack's files parsed once per process. `--honest` (`tools/lib/playtest-honest.js`, no Lua) plays each `next` chain (the main route; a catch-up alone; each side's own option out of a guide both sides play) from the compiled lines and the data only, carrying the log, bags, flight paths and hearth, with nothing free: R1 travel (continent and zone changes, flight paths, hearth), R2 accept (giver at the place, item starts), R3 items (a source near the goal, quest-only drops), R4 NPCs (giver or ender, step titles, several givers), R5 turn-in (objectives credited, the required steps of `data/local/kb/forever-kb.sqlite` when present); `--format json` for agents; exit 1 on any fail |
| `forge guide check <dir>` (was `guidecheck`) | every chain of `.guide` files under `<dir>` (one folder, in file-name order; catch-ups left out) read as the player does, line by line, against the reference data (`rust/crates/forge-guide/src/guidecheck.rs`). It reads the parsed and resolved lines and the data they touch into facts, derives the failures from them by the rules once written as answer set programming (they are stratified, so plain Rust), and gives each failure the cheapest of the repairs it may take (equally cheap ones: a fixed choice). Rules: `itemStart` (an item-started accept before anything gives its item), `useBefore`, `unsourced` (no source in the data or the guide), `bagBefore` (a quest-only drop bagged before its quest is held), `giver`/`ender` (an NPC who does not give or take the quest, or none named when several do), `objective` (a turn-in with a part never worked since the accept), `noAccept`, `travel` (a new zone with no line that moves the player; a capital and its zone are one place), `continent` (no boat, zeppelin, portal or hearth). `--fix` runs the repairs (`guidecheck_repair.rs`; `travel` and `continent` are left to the writer's travel pass in `forge build`): names the NPC, adds the item's source (its best dropper's or object's spawn nearest the route's point, or a vendor), gates a rare start on `when has`, adds a missing goal or accept, copies a later collect before a use, and an order pass (a stable topological sort: every line after the nearest line that gives what it needs, moving no more than 150 lines; a step caught in a cycle is split per goal; a step whose sticky `zone` changed says it again). `--json` |
| `play`, `dev` | the playground with the pack built into a temp folder; `dev` watches and builds into AddOns |
| `install`, `pack` | builds and installs the pack; writes `<pack>/dist/<folder>-<version>.zip` |
| `record draft`, `sim compare` | drafts into `<pack>/drafts/` under `<id>/draft/`; scores the pack's chain beside ours |

`lint`, `compile`, `dev`, `play`, `install` and `pack` build a pack through
`buildPack` (`tools/lib/pack/build.js`). When the data folder is missing or holds none of
the core files, it reads no guide and returns one error (`noReferenceData`)
with `noData` set; the command prints that error and exits 1, and `dev`
checks this once at start instead of watching. `--no-data` (`lint`, `compile`,
`dev`, and `install` and `pack` on a pack) builds with empty data instead and
cannot be combined with `--data`, `--context-data` or `--sim`.

The folder rule (PACK_FORMAT.md, "TOC fields") is `packDirRefusal` in
`tools/lib/dsl/project.js`. Lint's pack rules mirror the runtime's
(`rust/crates/forge-addontest/tests/addontest/packs-parity.rs`); our house rules (elites in Leveling guides)
are warnings in other packs.

### Zone art overlays (`maps overlays`)

`forge data maps overlays [--build <ver>] [--offline]` writes
`addon/Polestar/UI/ZoneArtOverlays.lua` (`tools/lib/maps/overlays.js`) from
the client's DB2 tables, as wago.tools CSV cached under
`data/sources/wago/<build>/`: `UiMapXMapArt` (every art a map shows, any
phase), `UiMapArt` → `UiMapArtStyleLayer` (layer 0's tile size), then each
`WorldMapOverlay` of those arts (texture size, offset) with its
`WorldMapOverlayTile` files (layer 0) in row-major order; `UiMap` names
the comments. Keyed by UiMapArtID so the addon can tell whether the client
shows the art it was built for. Empty (0 x 0) rows are dropped; a row whose
tiles do not fill its grid is dropped with a warning. The default build is
the Forever client's (1.60.1.70338, product `wow_classic_beta`). It lives in
the core addon, loaded right after `UI/ZoneArt.lua`, because the core is what
draws it (the menu and the route cards work without any pack), and it
registers through `ZoneArt.RegisterOverlays` the way `MapFrames.lua` and
`Maps/ZoneLevels.lua` register their generated tables.

### Dungeon loading screens (`maps art`)

`forge data maps art [--build <ver>] [--offline]` writes
`addon/Polestar/Dungeons/ArtFiles.lua` (`rust/crates/forge-data/src/dungeon_art.rs`) from the
client's `Map` and `LoadingScreens` tables (wago.tools CSV cached under
`data/sources/wago/<build>/`; `LoadingScreens` is also saved with the client tables in
`data/sources/client-tables/<build>/`). A map of `InstanceType` 1 (dungeon) or 2 (raid)
names its screen in `LoadingScreenID`; `LoadingScreens` holds the files: `MainImageFileDataID`
(Forever's own 2992x1684 screens, "wide") or `NarrowScreenFileDataID` (Classic's, a 4:3 picture
in a square texture, "narrow"; the `WideScreen` columns are 0 on every instance screen of the
build). An instance on the screen of an open-world map (the continents') or on none is left out,
with the client's test and unused maps: The Searing Basin, Shadow Hold, Starfall Barrow Den,
Deadwind Pass, Manor Mistmantle, Caverns of Time, The Scarab Dais and Emerald Dream have no
picture of their own. Forever's own dungeons whose rows the client keeps encrypted (The Drowned
City, Blackmaw Hold, Alcaz Prison, The Shaper's Terrace, Krol'dok Stronghold) are pinned in
`dungeon_art.rs` by map id and file; a pin whose map the table holds is reported and dropped.
The default build is 1.60.1.70532. The file registers through `Dungeons.ArtFiles`
(`{ wide = { [map] = file }, narrow = { [map] = file } }`) and is loaded before
`Dungeons/Art.lua`, whose crops for the cards and the heads-up ring read their files from it.
forge-data's `dungeon_art` tests check that every Classic dungeon and raid has a screen and that
the continents' have none, and (with the cached tables) that the file is up to date.

### Codex (`codex build`)

`forge data codex [--build <version>] [--out <dir>] [--pack <dir>] [--recordings <dir> [--verdicts <file>]]` (the release build;
`--local-extras [--addons <dir>]` adds the local extras)
merges `data/forever/*.json` (pfQuest, QuestieDB facts, recordings,
corrections, web quest list and web XP facts), the Forever client's tables
(wago.tools, cached under `data/sources/wago/<build>/`: the newest 1.60+
`wow_classic_beta` build wago.tools lists, as `data build` picks its
`--forever-build` (`pickBuild` in `tools/lib/data/wago.js`); `--build`
names one; offline or with wago.tools unreachable, the newest cached build
holding every table the Codex reads; `meta.json` records it), the item
sources players' recordings show (`data/codex/recorded.json`) and Polestar's
own guides into
`data/forever/codex/*.json`, then emits the load-on-demand pack
`addon/Polestar_Codex/` (`tools/lib/codex/pack.js`) with its
`LICENSE-DATA.txt`, which lists every source with its version and licence.
Both are build products (gitignored); the pack is part of the release:
`pack` puts it in the zip and fails without it, `install` copies it when
built. A release build reads no installed addon: ForeverLevelingBiS, once an
input, went when its author relicensed it (2026-11); the shipped 0.3.2 Codex
was already built without it.

- Recorded item sources (`codex/recorded.rs`): `data/codex/recorded.json` is a
  committed snapshot of what players' Recorder sessions saw, so every machine
  builds the same Codex; `--recordings <dir>` (the maintainer's local archive,
  or `data/recordings`) rewrites it before the build. It reads the folder
  one session at a time, twice (who counts, then what they saw), by the
  trusted-recordings rule `forge record learn` follows (docs/forge/learn.md,
  "Who counts"): an Ingest contributor counts once established (3 days of
  history and uploads on 3 days; the maintainer's own and vouched-for files
  always; `config.json`'s `minBuild`, `minVoters` and thresholds), never when
  `config.json`'s `exclude` or the recordings audit's verdicts (`--verdicts`, default
  the maintainer's `ingest-audit/verdict.json` when present) set it aside, and
  a player is a person: the server's cohort merged with every contributor the
  verdicts call the same person, one vote per fact. Only facts go in, without
  who saw them: per NPC or object the items its loot windows held (NPC loot
  from a gathering skill left out), with the people who saw each, a chance
  (the median of each person's own share of their loot windows of the
  source; for a quest drop, of the windows its objective was open for) only
  when `minVoters` people (or a vouched one) with 10 of their own back it, and
  `trusted` when `minVoters` people saw it, a vouched one did, or such a
  chance backs it; per NPC each item its merchant window listed, with its
  people and `trusted`; per quest the reward list its quest frames showed (a
  turn-in over an accept per person, decided by `Ballot`, `trusted` when
  `minVoters` agree or a vouched person recorded it). Provenance
  `recordings`, ranked first. One rule for the merge: a recorded fact changes
  what the Codex says only when it is `trusted`; otherwise it only confirms
  another input's. An untrusted drop or object source stays only beside
  another input's of the same NPC or object; an untrusted merchant item only
  where the quest data or a curated guide names that vendor (and only then
  gives the NPC its `vendor` and `sells:*` roles); a trusted reward list
  stands in for the web quest lists' for that quest, an untrusted one adds
  nothing.
- Curated vendors (`curated_vendors`): in a guide that `collects` an item,
  each `buy <item> ... npc <id>` step is a vendor source (provenance
  `guides`), whatever races the step is for: the Forever-only racial mounts
  (the Reins of the Striped Dawnsaber, the White Kodo, the Black Skeletal
  Horse) have no vendor in the quest data.
- Release-safe by default. `--local-extras` also merges three inputs that
  may not be redistributed: AtlasLoot (GPL-2.0, incompatible with
  Polestar's GPL-3.0-only), RareScanner (All Rights Reserved) and
  `data/forever/dungeons.json` (DungeonJournal, no licence). That build's
  `meta.json` and `Meta.lua` carry `localExtras = true`, its
  `LICENSE-DATA.txt` says not to share it, and `pack` refuses it, as it
  refuses a pack whose sources name any of the three
  (`releaseRefusal` in `tools/lib/codex/pack.js`). It exists for comparison
  on the developer's machine.
- Importers for `--local-extras`, one per installed addon, all reading through
  `rust/crates/forge-data/src/gear/addonlua.rs` (`read_addon_lua`,
  `addon_version_in`: the installed addon's files run sandboxed in Lua 5.1
  with the namespace the client passes them): `codex/atlasloot.rs`
  (DungeonsAndRaids incl. `forever.lua` and `droprate.lua`, Collections,
  Crafting, Factions, PvP) and `codex/rarescanner.rs` (rares, their loot,
  treasures, mount and pet items). Each returns plain JSON with a `meta`
  naming its source, version and licence.
- Client tables: `Item`, `ItemSparse` (names, quality, levels, prices, the
  reputation and PvP rank an item requires: rep and pvp sources), `ItemEffect`,
  `ItemXItemEffect`, `SpellEffect`, `SpellName`, `SkillLine`,
  `SkillLineAbility`, `Mount` and `BattlePetSpecies` (the summon spells that
  make an item a mount or a companion), and for the dungeons `Map`,
  `AreaTable`, `DungeonEncounter`, `LFGDungeons`, `MapDifficulty`,
  `ContentTuning`, `GroupFinderActivity`; the Classic Era `Item`, `ItemSparse`,
  `ItemEffect` and `Map` fill items Forever's tables lack and tell Forever's
  own instances apart.
- Dungeons and raids (`tools/lib/codex/instances.js`, release build): every
  `Map` instance that Forever's dungeon finder (`LFGDungeons`) names, or that
  belongs to the original game (map id below 1000) and has `DungeonEncounter`
  rows; Season of Discovery maps the client also carries stay out. `forever`
  = absent from the Era client's `Map`. Levels `[entry, min, max]`: the
  `MapDifficulty` "at least level N" message, the `ContentTuning` minimum of
  its dungeon-finder entries, the highest boss level (at most 60). A dungeon's
  journal page (`codex/journal.rs` `levels_of`) takes its range from the
  in-game Group Finder (`GroupFinderActivity`, category Dungeons, the span of
  its wings), never under that minimum, and its group size from it too
  (`players`; `playersMax` 10 for Upper Blackrock Spire; raids keep the `Map`
  table's, whose 10 for the old dungeons was their instance cap). Its `floor`,
  the level the guides' dungeon steps and the hub's "For your level" start
  at, is the highest of the Group Finder's minimum, the client's minimum and
  players' 25th percentile entry level where 5 or more people with a boss
  kill were recorded (`data/codex/recorded.json` `dungeons`), to a tenth of a
  level. The named exceptions are the cited rows of `data/codex/levels.json`
  (The Hall of Thanes' top of 18, Krol'dok Stronghold's floor of 43). Bosses:
  the `DungeonEncounter` rows of the normal difficulty in `OrderIndex` order,
  each matched to `npcs.json` (a recorded encounter's NPCs, else the same name
  among NPCs placed in the instance, else the same name preferring elites
  without open-world spawns at the instance's level, else one spawnless NPC
  whose name starts with it or is within two letters of it, of several the
  one placed inside (Kirtonos the Herald, not its spell visual); "A and B"
  encounters name both; an encounter naming no NPC takes the chest placed
  inside whose name ends with its name, The Seven: Chest of The Seven). A
  boss's loot (at most 30 items) is its own table first: its `items.json`
  drops at 1% or more or at an unknown rate, and its web database drops outside
  the world-drop pool at any rate (Thermaplugg's schematics, Dextren Ward's
  plans); then the web database's `commondrop` rows (world books, world blues) at 1%
  or more, so those no longer crowd out a boss's own loot (Onyxia's Sacks
  of Gems); each part best chance first. The entrance (`chooseEntrance`): a curated
  entry read from players' recordings (`source.kind` `recording`: where their walks
  end before the loading screen; the Recorder's own entry point is the last one it
  noted outside, which can lie far from the way in: Blackmaw Hold's, 530 yd from the
  end of the cave players walk into, #4032), else a recorded one
  (Recorder `enter`, `data/forever/instances.json`; its world position must fall
  inside the dungeon's known entrance zone, even when recorded on another map), else the curated table
  `data/codex/entrances.json` (per instance key: the point on the zone
  map where one walks in, `{ key, instance, map, x, y, z?, source, note }`, each
  with its source, checked against the corpse point and our guides'
  gotos; every dungeon and raid in the Codex, Forever's own included, from
  QuestieDB's Forever dungeon table, warcraft.wiki.gg, Forever's quest data
  and, cited the way the corrections cite them, players' recorded entries:
  The Drowned City at Sunken Hollow),
  else a guide's `goto x,y "<instance name> ..."`, else the `Map` Corpse
  point (where a ghost comes back: near the way in, not at it; the
  Deadmines' is the portal deep in the Moonbrook mine, 200 yd from the
  Defias Hideout one walks in at) on the zone holding it, marked
  `approx: true` (packed as a fifth entrance field `a`, read as
  `Codex.Instance(key).entrance.approx`). `AreaTrigger` rows name no instance
  and the trigger nearest a Corpse point is as often an inn or city trigger,
  so they are not used. A table entry's `z` (the door's floor where floors
  stack: the Excavation Site's door 100 yd over Thelgen Rock) rides along as
  `entrance.z` when the chosen point lies within 30 yd of the entry's; the
  journal's page carries it (Dungeons1.lua), and `Dungeons.GuideToPoint`
  gives it to the arrow, so the walk ends at the door. Every
  NPC placed in an instance (`npcs.json` `instances`, from QuestieDB and
  recordings, or the web database's `location` naming an `AreaTable` area of the
  instance's map) belongs to it: its drops carry the instance. An instance's
  boss or mob the data ranks rare is not a rare unless RareScanner lists it.
  `--local-extras` takes the instances from AtlasLoot and `dungeons.json`
  instead.
- Forever's web data per entity (`tools/lib/codex/web.js`, release build
  only, lowest precedence). `codex build` reads the Forever web facts
  cached under `data/sources/web/codex/`, and builds without them when
  there are none. The cache holds the NPC, object
  and item list rows by id range (`lists/<type>.json`: id, name, levels,
  classification, boss flag, `location` and `envChange`, how Forever differs
  from Classic) and each fetched entity's facts
  (`<npc|object|item|spell>/<id>.json`). `codex build` reads the NPC rows
  for one fact only: the level of an NPC neither our data nor a page gives
  one (286 NPCs); a row's rank, boss flag and place are no page's, so rares,
  bosses and parity's verdicts read only pages. From the pages: an NPC's
  level, rare rank and spawns where ours lack them (and the rares only
  the web data places), drops and object contents with chance = looted count /
  looted kills, an NPC's or object's `location` (the areas its page entry
  names) and the web data's boss flag, and the reputation ("Requires <Faction> -
  <Standing>") and PvP rank ("(Rank N)") an item's Forever tooltip asks for.
  An instance also lists, after
  its encounters and by level, the NPCs placed inside that the data or
  the web data ranks rare or boss (or flags boss), or that alone drop an item of
  quality 2 or better at 5% or more, each with a `role`: `rare` (ranked
  rare), `event` (pfQuest and QuestieDB know no static spawn: summoned or
  scripted, the Ring of Law's fighters, the Tier 0.5 summons), else
  `optional`; then the chests placed inside (no gathering node) that hold
  more than one item (one is a quest object) and alone an item of
  quality 2 or better (at 5% or more, or an unknown rate), as bosses with an
  `object` and no `npc` (role `optional`). A boss is `{ name, npc, items }`,
  plus `object` and `role` when set; the pack writes its ref as the npc id,
  or `o<object>`, then `r`/`e`/`x` for the role (an old pack's bare npc id
  still reads), and the Dungeons Bosses tab says Chest and the role beside
  the level.
- Attunements and keys (`tools/lib/codex/attunements.js`, release-safe):
  the cited table `data/codex/attunements.json` names per Codex instance
  each attunement's goal only (the quests that end it, one of them with
  `any`, or the key item), whether everyone entering needs it or one in the
  group, and our one-line note, each entry with its public sources (Forever's
  quest data, warcraft.wiki.gg). The steps come from the Codex: every
  prerequisite of a goal (all of `pre`, the `preAny` of the entry's side),
  oldest first, each with `after`/`afterAny`; a quest only an item starts
  gets that item's drops before it (Blackhand's Command from the Scarshield
  Quartermaster); an item goal adds the item's own sources (a dropped key's
  drops and chests, best chance first, three at most, each with the
  instance it is in; Aqual Quintessence's standing and the NPC handing it
  out). `via` adds the drops and chests of the item a goal item is made
  from, and `useAt` (the NPC or object standing where it is used) a use step
  there: `{ kind: 'use', from, item, at }` (the Black Tome, from Shadowfang
  Keep, used at the Ambermill Leyline Focus beside Archmage Ataeric, becomes
  the Tome of Dalaran). `onAccept` marks the goal steps `accept`: the quest
  hands the item over as it is taken and takes it back if it is dropped
  (Heart of Disruption's Dalaran Sewer Key, Forever's provided item), so the
  chain ends at that accept. `links` add a prerequisite our quest
  data lacks, with its source. `inside` places an NPC or object of a chain that has no
  open-world spawn and no Codex instance in the instance it is in, each with
  its Forever quest data entry (the Core Fragment in Blackrock Depths; the
  Codex places Marshal Windsor, Franclorn's monument, the Inconspicuous
  Documents, Drakkisath's Brand and Doan's Strongbox itself); each attunement carries the entries its steps meet as
  `inside: [{ kind, id, instance }]`. `removed` lists what Forever took out,
  with its evidence (the Seal of Ascension: 4743 no longer rewards it, no
  Forever `ItemSparse` row), read only by the local comparison. Covered: Molten Core (Attunement
  to the Core; Aqual Quintessence), Onyxia's Lair (the Drakefire Amulet,
  each side's chain), Blackwing Lair (Blackhand's Command), Naxxramas (one
  of the three Dread Citadel quests), Scholomance (the Skeleton Key, each
  side), Blackrock Depths (the Shadowforge and Prison Cell keys), Stratholme
  (Key to the City), Dire Maul (Crescent Key), Gnomeregan (Workshop Key),
  Scarlet Monastery (The Scarlet Key), the City of Dalaran (the Horde's
  Dalaran Sewer Key; the Tome of Dalaran, which calls up Lyn the Ignored),
  Maraudon (the Scepter of Celebras), Krol'dok Stronghold (the Krol'dok
  Compound Key, each side) and Zul'Farrak (the Mallet of Zul'Farrak). The
  addontest `dungeons-attune` pins every chain the local Codex builds to the
  reviewed list in `tests/fixtures/codex/attunements-golden.json`. A goal the Codex lacks drops its entry with a warning
  (`codex build` prints it); an instance the build lacks has none. The
  journal puts each list on its page as `attunement` and counts them
  (`meta.counts.attunements`, the summary's `attune = { A, H }`).
  `auditReport(journal, attune, codex)` writes the local comparison with
  Attune (`codex attune`, `data/local/attunements-audit.md`): per Attune
  entry the attunement of ours sharing most quests, the quests only one side
  lists and why ours has or lacks them (in our chain, a follow-up of our
  goal, not a prerequisite in our data, not in our Codex), then our verdicts
  on which source is right, kept in `data/local/attunements-verdicts.md` so
  a rerun keeps them.
- Rares and treasures: NPCs ranked rare (4) or rare elite (2) in `npcs.json`
  (pfQuest, QuestieDB, recordings), with their spawns and loot; treasures are
  objects with the `chest` role, with their loot. Loot (`Codex.Loot`, where
  the Rares view picks a signature drop) is every drop or object candidate
  naming it, its own first (items no other NPC or object drops or holds:
  Bayne's Bite, Serrated Shadowclaw), then best chance first, at most 150 (a
  rare's candidates run to hundreds, median 286; 150 keeps every drop the
  internal build names that Forever's web data confirms, for about 215 KB of
  pack). An item keeps its 10 likeliest droppers (6 objects, 10 vendors) plus
  the drops of its instances' bosses.
- Precedence for a fact found in several places follows `docs/SUITE.md`;
  sources are deduplicated by type and id, keep their `from` provenance and the
  best-known drop chance.
- Output: `meta.json` (`sources`, `localExtras`, `counts` by kind, `coverage`
  = items with at least one source, `pack` = files, bytes and measured
  memory), `items.json`
  (`{ id, name, quality, kind: item|mount|pet|recipe|tabard, spell, reqLevel,
  repFaction, repStanding, reqSkill, reqSkillRank, status, sources }`; a source
  is `{ type: vendor|drop|object|quest|craft|rep|pvp|
  container|world, from, ... }`), `npcs.json`, `objects.json`, `quests.json`
  (with `pre` = every blocking prerequisite, `preAny` (both keep a prerequisite no NPC gives, one that starts
  inside a dungeon: Somber News before Shaw Needs To Know, #4492), rewards from recordings,
  the curated tables and the web quest lists, `xp` = the full XP reward from `data/forever/quests.json`
  where known (what a guide or dungeon is worth in levels: Core/Levels.lua),
  `skill`/`skillLevel` = the profession the quest needs and its rank (#1913;
  the pack's quest record carries them as `l<line>,<rank>`), `parent` = a
  child quest's parent, which must be in the log for its giver to offer it
  (`u<quest>` in the pack; Lookup's pick-up accepts carry it as `parent`),
  and `web` on each quest Forever's zone,
  dungeon and raid lists carry: `{ zone, type, side, choices, items, money,
  rep }`, the zone or instance category and the list's rewards, read by the
  journal), `instances.json`, `zones.json`, `factions.json`,
  `spells.json` (mount and pet aura spell → item, class), `frames.json` (Era
  bounds for the pack's maps), `journal.json` (the Dungeons pages).
  An item's `status` is `nosource` without a source, and `retired` for a mount
  or pet whose every source is an Era vendor row (pfQuest provenance) and,
  in a release build, whose summon spell's `Mount` row the Forever client
  flags hidden until known (`Flags` 0x40: kept only for those who already
  have it; the still-sold Black Stallion is not flagged), or, with
  `--local-extras`, that AtlasLoot Forever's collection lists do not name: the
  stock the pre-1.4 epic mounts were retired from. A curated guide's
  `collects` keeps an item obtainable, and Forever-only rows are trusted.
  Companions have no such client flag: a release build retires none.
- Quest kinds and log zones (`rust/crates/forge-data/src/codex/questlog.rs`):
  each quest's `kind`, `logArea`, `logZone`, `seen`, `money` and `rep`, for
  Free mode (leaving dungeon and group quests out), a zone's quests and the
  planners. `logArea` is the AreaTable id the quest log files the quest under
  (its ZoneOrSort when positive): players' Forever clients' quest caches (EG
  Link's `zoneAreaId`) first, then QuestieDB's `area`, then the web list's
  zone page (which folds subzones into their zone); a correction's `area`
  beats them all, and a quest the client files under a QuestSort (a class, a
  profession, a holiday) has none. `logZone` is the uiMap of the zone that
  area lies in (its own map in `zones.json`, else its parent area's:
  Northshire Valley's quests are Elwynn Forest's), none for an instance's
  area. It is not the giver's map (`zone`): Thunder Bluff's quests (area
  1638, uiMap 1456) have their givers on Mulgore's map (1412), and Cairne's
  Rites of the Earthmother is filed under Mulgore. `kind` is the first of: a
  correction's `kind`; the QuestInfo (the clients' `questInfoId`, else the web
  list's `type`: 1 Elite `group-elite`, 41 `pvp`, 62 and 83 `raid`, 81
  `dungeon`, 82 `event`); the QuestSort (the clients' `categoryId`, else a
  negative web zone: the classes `class`, the professions and Camping
  `profession`, Seasonal, Darkmoon Faire, Ahn'Qiraj War, Lunar Festival,
  Invasion, Midsummer, Nightmare Incursions and Blackrock Eruption `event`,
  Legendary `raid`); a holiday (`event`); the log area's instance (the
  client's Map `InstanceType` of the area's continent, or of the Map row
  naming it its own: party `dungeon`, raid `raid`, battleground or arena
  `pvp`); a profession skill; a single class bit; offered again
  (`repeatable`, or the clients' daily or weekly flag); else `solo`. So
  Mother's Milk is a dungeon quest filed under Blackrock Spire, Drakefire
  Amulet a raid quest, Proving Grounds (Alterac Valley) and Concerted Efforts
  PvP quests, The Lunar Festival an event quest. `seen`: established players
  were offered it (`data/recorded/seen.json` `trusted`, docs/forge/learn.md);
  the data's `unseen` mark is kept only while no counted player was. `money`
  and `rep` (`[[faction, value], ...]`) come from the web lists only (4,137 of
  6,196 quests), absent when the lists lack the quest. The pack writes them
  as upper-case fields an older reader skips: `K<c|p|d|r|g|v|e|y>` (none for
  solo), `Z<area>,<uiMap>`, `S`, `M<copper>`, `R<faction>,<value>,...`.

- Parity (`tools/lib/codex/parity.js`): a release build compares itself,
  entity by entity, with the last `--local-extras` build in
  `data/local/codex-extras` (when there is one), writes
  `data/local/codex-parity.json` and `.md` (per kind: total, matching,
  missing and different rows; a difference whose value comes from a
  better-evidenced input says so and counts as a match; a corpse point is
  never taken for an entrance) and records the match per kind in its
  `meta.parity`; without the internal build it claims none. A confirmed
  missing drop or loot row that the build knows but a cap left out (the
  merge's `evidence.cut`, not shipped) says so ("cut by a cap") and is
  counted on its own line. A chest boss matches the internal row named after
  its object (Chest of The Seven); a confirmed missing boss that Forever's
  sources place outside every instance (the web data's `location` or spawns off the
  instance maps' areas: Techbot, Maraudon's Desolace caves) or rank an
  ordinary NPC (no web boss flag, not rare, no green or better item
  only it drops at 5% or more) says so, counted as "no boss of it in
  Forever's sources". `codex parity
  [--ours <dir>] [--against <dir>]` reruns the comparison. The report also
  lists what only play can fill and the Recorder event that fills it
  (Forever instances and their entrances: `enter`, `encounter`; Forever
  rares: `rare`, `slain` + `drop`; quest givers, enders, rewards: `accept`,
  `turnin`). On 2026-10-15 (Forever client 1.60.1.70374, the same
  `data/forever`):

  | Kind | Internal | Release matching | Match |
  |---|---:|---:|---:|
  | instances | 44 | 37 | 84.1% |
  | instance levels | 29 | 29 | 100.0% |
  | instance entrances | 14 | 13 | 92.9% |
  | bosses | 373 | 333 | 89.3% |
  | bosses with loot | 326 | 324 | 99.4% |
  | boss loot items | 2306 | 1977 | 85.7% |
  | drop chances | 20707 | 17533 | 84.7% |
  | rares | 413 | 411 | 99.5% |
  | rare positions | 387 | 384 | 99.2% |
  | rare levels | 406 | 406 | 100.0% |
  | rare loot | 51604 | 50787 | 98.4% |
  | treasures | 65 | 60 | 92.3% |
  | treasure positions | 31 | 31 | 100.0% |
  | treasure loot | 4502 | 4498 | 99.9% |
  | items with a source | 16205 | 16187 | 99.9% |
  | items: drop | 8806 | 8743 | 99.3% |
  | items: quest | 2429 | 2429 | 100.0% |
  | items: vendor | 2248 | 2248 | 100.0% |
  | items: object | 3288 | 3287 | 100.0% |
  | items: world | 4152 | 4150 | 100.0% |
  | items: craft | 1797 | 1797 | 100.0% |
  | items: container | 2095 | 2095 | 100.0% |
  | tabards | 40 | 40 | 100.0% |
  | mounts | 136 | 136 | 100.0% |
  | items: rep | 980 | 975 | 99.5% |
  | pets | 90 | 90 | 100.0% |
  | items: pvp | 763 | 763 | 100.0% |
  | journal quests | 833 | 823 | 98.8% |
  | quest givers | 582 | 568 | 97.6% |
  | quest enders | 618 | 608 | 98.4% |
  | quest XP | 698 | 689 | 98.7% |
  | quest chains | 481 | 474 | 98.5% |
  | quest rewards | 582 | 577 | 99.1% |

  The gaps: seven Forever instances AtlasLoot lists ahead of release are not
  in the client (no `Map` row); the Hall of Thanes' entrance stays
  different (QuestieDB's Ironforge 27.6,47.8, where players'
  reports put the quest givers near the entrance, against 43.5,52) until
  a recording settles it; AtlasLoot's extra bosses (the Ring of
  Law's fighters, rare spawns, chests) are not `DungeonEncounter` rows;
  reputation standings that vendors gate in gossip, and battleground rewards
  AtlasLoot files as PvP, are in no client table (`ItemSparse` carries no
  `MinFactionID` or `RequiredPVPRank` for them, and Forever's web data Sells
  standing is that same `MinReputation`). A vendor's, giver's or quest's gate
  comes from the cited table `data/codex/repgates.json`
  (`loadRepGateTable`, provenance `curated`: rows `{ item, name, faction,
  standing, npcs: [vendors or givers] | quest (+ choice), source, note? }`,
  one per item and faction, each citing warcraft.wiki.gg, else classic
  reputation guides or QuestieDB; the Alterac Valley and Warsong
  Gulch supply officers, Argent Dawn quartermasters, Timbermaw Hold, Duke
  Hydraxis, Rin'wosho the Trader's barter quests, which the row also makes
  the item's quest source since QuestieDB lists no rewards for them), from a
  curated guide that collects the item and reaches the standing before its
  `buy` (`curatedRepGates`, provenance `guides`: the Winterspring
  Frostsaber, the Stormpike Battle Charger, the Frostwolf Howler), and a
  quest's from QuestieDB (`minRep` or a reputation objective, the higher: a
  `rep` source naming no vendor, and the quest's `repFaction`/`repStanding`,
  which blocks its reward row in Lookup; a table row's standing replaces it,
  with a warning when they differ). Precedence: client, then the table, then
  a guide. A rep source at an item's vendor or giver sets its
  `repFaction`/`repStanding`; Lookup gates each vendor or giver row by the
  rep source standing at that npc, else (a purchase) by the item's own,
  unless that is the other side's faction and a gate of the npc's side exists
  (`Lookup.PurchaseRep`: Alterac Valley wares both sides' supply officers
  sell). A table row whose item, vendor or quest the Codex lacks is a build
  warning. What stays missing: the Insignia of the Dawn and of the Crusade
  (quest rewards and turn-ins, no standing), the Bloodsail Shirt, Sash and
  Pants (in the Buccaneer's Uniform, whose quest, Dressing the Part, carries
  the Neutral gate) and the world-drop Warbear patterns 15742 and 15754
  (Timbermaw Hold sells 20253 and 20254, gated in `ItemSparse`). An NPC that
  casts a spell creating an item (client `SpellEffect` 24; who casts it,
  Forever's spell data in the cache) hands it out: a `gift { npc,
  spell }` source (Duke
  Hydraxis's Aqual and Eternal Quintessence). 26 Forever rares no
  database ranks yet. The 251 confirmed drop chances the release lacks are
  all cut by an item's 10-dropper cap (the internal build keeps AtlasLoot's
  instance trash past it; every dropper of every item would be 1.6 million
  sources against 74 thousand).

### Reference data (`data/forever/`, built by `forge data build`, gitignored)

```
quests.json   { "<id>": { id, title, level, minLevel, races, classes, start: { npc: [], object: [], item: [] },
                          end: { npc: [], object: [] }, pre: [ids], excl: [ids], next, objectives: [
                          { type: "kill"|"item"|"object"|"event"|"talk", id, count, text, useItem? } ], objectiveText, zone, xp,
                          rewards?: { items: [ids], choices: [ids], money }, source: [] } }   (rewards: recorded only;
              count: the objective text's, else pfQuest's, else CMaNGOS classic-db quest_template's for the same id or the
              quest's one objective of that kind, else null; rust/crates/forge-data/src/merge.rs)
npcs.json     { "<id>": { id, name, level, levelMax?, rank?, faction, roles?, spawns: { "<uiMapID>": { f: "e"|"l", pts: [[x, y], ...],
                          more?: [[x, y], ...] } }, instances?: [instance map ids], encounter?: DungeonEncounter id, source: [] } }
objects.json  { "<id>": { id, name, roles?, spawns: { ... same ... }, instances?: [instance map ids], source: [] } }
items.json    { "<id>": { id, name, drops: { npc: { "<id>": chance }, object: { "<id>": chance } }, vendors: [ids], source: [],
                          seen?: { npc|object: { "<id>": { n, of } } } } }   (chance in percent; seen: recorded loot counts)
zones.json    { "<uiMapID>": { id, name, areaId, parent, type } }
map-frames.json { era: { "<uiMapID>": { c, left, right, top, bottom } }, forever: { ... same, Forever client bounds ... } }
professions.json { "<skillLineID>": { id, name, kind: "primary"|"gathering"|"secondary", ranks: [ { name, max, minLevel } ],
                  trainers: { Alliance: [npcIds], Horde: [npcIds] }, recipes: [ { spell, name, item, itemCount, reagents: [ { item, count } ],
                  learnedAt, yellow, green, grey, source: "trainer"|"vendor"|"drop"|"quest"|"item", recipeItem, cost } ] } }
factions.json { "<factionID>": { id, name, side: "Alliance"|"Horde"|null, parent, source: [] } }   (Forever Faction table wins by id, Era fills)
races.json    { "<raceFile>": { "<Alliance|Horde>": { id, bit, classes: [classFiles] } } }   (Forever client ChrRaces, ChrClasses,
              CharBaseInfo; written only when those tables are cached; see rust/crates/forge-data/src/factions.rs)
spawnz.json   { npc: { "<id>": [[instanceMap, x, y, z], ...] }, object: { ... } }   (CMaNGOS classic-db creature and
              gameobject spawns on maps 0 and 1, UnitPosition's frame (x north, y west), 0.1 yd, each id's spawns sorted;
              one id per line; the compiler's goal `z`, tools/lib/dsl/heights.js; left out, with one warning, when
              --offline has no cached dump; tools/lib/travel/cmangos.js loadSpawnHeights; an NPC whose rows give no height
              within 15 yd of where players talk to it gets a row [c, x, y, z, 0] from data/npc-floors.json, the floor
              players stand on there: `nav city npc-floors`, forge-data cmangos.rs add_recorded_heights)
moves.json    { npc: { "<id>": [[instanceMap, x, y, cx, cy, r], ...] } }   (CMaNGOS classic-db: each creature spawn on maps
              0 and 1 that walks, its random movement within `spawndist` or its waypoint path, by spawn (`creature_movement`)
              else by creature (`creature_movement_template` path 0): the spawn's x, y, then the centre and radius in
              yards of the ground the walk covers; walks under 20 yd left out; one id per line; a goal at an NPC
              whose spawn walks there gets the walk as its spawn spot, forge-guide walks.rs, and the writer's
              "walks around" note)
meta.json     { builtAt, sources: [ { name, url, revision, license } ], counts: { ... }, liveFrameMaps: [uiMapIDs],
                questie: { notInStore: [quest ids], changedFields: { field: count } } }
dungeons.json { source: { name, addon, title, version, author, license }, dungeons: [ { key, name, levels: { min, max },
                zone, zoneName, entrance: { map, x, y, f }, abbreviations, factions, bosses: [ { name, npc, level, rare,
                loot: [ { item, name, slot, quality } ] } ], quests: [ quest ], chainQuests: { "<id>": quest } } ] }
                quest = { id, title, faction, level, minLevel, classes, xp, xpSource, money, rewards: { items, choices },
                start, end: { map, x, y, f, source: "data"|"data-npc"|"dj"|"web"|"entrance", kind, id?, item?, name, inDungeon? },
                chain, followUps, startItem, startBoss, startNear, bosses, hidden?, inData }
```

Spawn points per entity per map: `pts` holds at most 24 (`data build --cap`),
spread evenly over the entity's spawns (farthest-point sampling); `more` the
distinct points the cap left out, sorted by x then y, only when there are any.
Every consumer reads the evenly spread `pts` (the simulator, zone levels,
Codex), except the ones that mark where an entity spawns, which read `pts` and
`more`, every known spawn: the guide compiler's spawn areas and near-spawn lint,
QuestDB's marker clusters and the profession generators' node and farm routes.

Gathering nodes (objects with the `herb`, `mine` or `fishing` role) also take the
Forever TrinityCore world DB's sniffed spawns (VerifiedBuild >= 70000) that no
other source has, in every `data build`, not only the knowledge-base stage: the
nodes of Forever's new zones (Zephras Isle's Copper Veins and herbs) and nodes
Forever moved. Add-only (a sniff covers a few maps, so a node it does not show is
not gone); a sniffed spawn within 10 yd of one we have is that one; placement as
the knowledge base places sniffed spawns, never on a system map
(`rust/crates/forge-data/src/place.rs`). The TDB is read through its cached extract
`<sources>/forever-tdb/extract.json` (re-extracted from
`data/local/forever-tdb/world.sqlite` or `$FOREVER_TDB` when that changed); without
either, the build goes on without it, and meta.json credits it only when it added
something.

`dungeons.json` is built by `forge data dungeons` (`rust/crates/forge-data/src/dungeons.rs`)
from the installed DungeonJournal addon (no licence: local only, see
THIRD_PARTY.md). Bosses are in kill order; `entrance` and DungeonJournal
positions are live frame (`f: "l"`). Quest positions take our data first (the
quest's giver/ender with spawns, DungeonJournal's map picking the spawn; else a
spawning NPC of the named giver), then DungeonJournal's maps, then positions
researched by hand (`WEB_POSITIONS`, with a reference); a giver inside the
instance gets the entrance and `inDungeon`. `chain` is DungeonJournal's
prerequisite list with our data's `pre` added in doing order; `xp` is our
data's, else DungeonJournal's observed Forever XP. The guide compiler reads
nothing from `dungeons.json` (its facts stay local, THIRD_PARTY.md): a quest
only it knows needs its title (and level) written in the guide.

The hub's Dungeons section and the pick-up guide built from it: "Dungeons" above.

`professions.json` is built by `forge data professions` from the Forever client's
DB2 (`wow_classic_beta` 1.60+ via wago.tools: SkillLine, SkillLineAbility,
SpellName, SpellEffect, SpellReagents, ItemSparse, Item, ItemEffect,
ItemXItemEffect, ...; `tools/lib/professions/tables.js`). Forever changed
recipe thresholds, reagents and names from Classic (issue #109), so Classic
Era only fills gaps: a table wago.tools has no Forever export of (SpellTotems,
SpellCastingRequirements, SpellFocusObject) comes whole from the newest Era
build, and the spells and items the Forever tables lack come from Era's rows.
Each profession also carries `mainTrainer { Alliance,
Horde }`, `trainerSkill { npcId: skill }` (the skill a trainer's "Train me." option asks for, from
the world DB's conditions on its trainer menu option, the extract's `professionTrainerSkill`: Doctor
Herbert Halsey trains Alchemy from 125, a city trainer such as Yelmak from 50; the guide compiler's
`train` and `learn` goals leave out a trainer whose skill is above the rank's `minSkill` or the
recipe's `learnedAt`, #1708) and `materials { itemId: { name, buy, buyCount, sell, quality,
vendors { A, H }, limitedVendors { A, H }, currencyVendors { A, H }, bop, madeBy, gather { herb, mine, fishing },
drops, dropCount } }` (`bop`: the client's ItemSparse binds it when picked
up, so the Auction House never has it; `currencyVendors`: the world DB's sniffed vendor rows with an
extended cost, which sell for a currency such as Merchant's Favor rather than gold, and a recipe
whose item only they sell has `source: "currency"` and no `cost`); ranks carry `minSkill`, `spell`, `trainers { A, H }`, `cost`
(copper, the sniffed trainer lists' price of the spell that teaches the rank; the rank's
`trainers` also gain every spawned creature whose sniffed list teaches it, such as Zephras Isle's) and,
for secondary skills, `book`/`quest`. `recipes[].trainers` lists the NPC IDs for each faction
(`Alliance`, `Horde`) known to teach that spell. Each NPC's sniffed list takes precedence over its
other lists; the field is omitted if no eligible teacher is known. Recipes may carry `enchant`,
`learnedAtEstimated`, `learnedAtFrom`, `requires` (specialisation), `reputation { faction,
standing }`, `tools`, `focus`, `races`, `classes`, `skillUps`. A trainer recipe's
`learnedAt` and `cost` come from the Forever TrinityCore world DB's sniffed
profession trainer lists (the extract's `professionSpells`: the lowest skill and
price any sniffed list asks), when one teaches it (a sniffed list beats a recipe item for the
same spell: Elixir of Minor Fortitude) and the client does not give it
with the skill (`AcquireMethod` 1); else the skill seen on Forever, for the few recipes in
forge-data's `CHECKED_LEARN` (`learnedAtFrom`: `"in-game"` a player's trainer window, Thick Leather,
Cured Thick Hide and Thick Armor Kit at 175, #1553; `"recordings"` the skill players learned it at,
Forever's leather armor and pants patterns 5 below their yellow, Magenta Dye 120, Black Mageweave
Headband 200; `"classic"` Classic's list where Forever kept the colours and no world DB list has it,
Goldthorn Tea 175); else,
when an older (Classic) list in the same DB teaches it (`professionSpellsClassic`: the highest skill
any Classic list asks, as CMaNGOS's; a stray low list put Thick Leather at 155, #1553), Classic's
learn skill moved by as much as Forever moved the recipe's yellow rank from Era's
(`learnedAtEstimated`, `learnedAtFrom: "classic"`, no `cost`: the sniffed lists keep Classic's
learn-to-yellow distance on 126 of the 129 recipes they share, but not its prices); else
`learnedAtEstimated` (the yellow rank). `HOTFIXES` carries what an official hotfix changed after the
client tables (`learnedAtFrom: "hotfix"`: the Tanning Rack at 125, yellow 125, grey 130).
Season of
Discovery recipes (spell id ≥ 400000 that the Era client's SkillLineAbility
lists too; Forever's own recipes, past 1,000,000, it does not) and the ones Forever
retired (`AcquireMethod` 3, such as Alchemy's healing potions, which Forever
teaches in First Aid) are excluded. A crafting profession whose last points no
trainer or vendor recipe reaches (Forever Tailoring past 295: Spinning Wheel,
Loom) is drafted as far as they go, with a last step naming what is left.

`races`/`classes` are Blizzard bitmasks (Human 1, Orc 2, Dwarf 4, NightElf 8,
Undead 16, Tauren 32, Gnome 64, Troll 128; Warrior 1, Paladin 2, Hunter 4,
Rogue 8, Priest 16, Shaman 64, Mage 128, Warlock 256, Druid 1024), `null`
means unrestricted. pfQuest masks are **Era** masks: Skyborne has no bit there,
so never read an Era-only mask as excluding Skyborne. QuestieDB masks add
Forever's Skyborne bits 2^32 (High Order, Alliance) and 2^33 (Windshapers,
Horde), past 32-bit `bit.band`: split them arithmetically (`races % 2^32`,
`floor(races / 2^32)`). `Polestar_QuestDB` keeps the low 32 bits. Spawn `f` is the frame of
those points (`"e"` Era, `"l"` live Forever). A frame's `c` is the instance map id (0 Eastern
instances.json { "<instance map id>": { id, name, type: "party"|"raid", entrances: [ { map, x, y, n } ],
                 encounters: { "<DungeonEncounter id>": { name, npcs: [ids], kills } }, source: ["recorder"] } }   (recorded only; {} without)
Kingdoms, 1 Kalimdor; 2991, 2997 for Forever's new islands): the `continentID`
`C_Map.GetWorldPosFromMapPos` returns.

Optional extras: quests `skill` (profession requirement), `event` (holiday),
`escort` (true or false, only from corrections.json: whether it is an escort
where its own text does not say so right; tools/lib/dsl/escort.js),
`xpSamples` (how many recorded observations back `xp`); event objectives `map`,
`f`, `x`, `y`; npcs `levelMax`, `rank`, `roles` (flightmaster, innkeeper,
vendor, trainer, ...), `subName`; objects `roles` (herb, mine, chest, ...); items
`containers` (items that contain it), `questItem: true` (QuestieDB item class 12:
drops only while on the quest), `duration` (seconds the item lasts once the
player has it: the Forever client's ItemSparse DurationInInventory, when that
table is cached; the timed-item lint reads it). An NPC a client spell summons (the Forever
client's SpellEffect SUMMON rows: the camp Reagent Bot and Repair Bot, Field Repair Bot 74A) is
no vendor: it has no `vendor` or `repair` role and is in no item's `vendors`, since its sniffed
spawns are camps long gone. A drop chance is `null` when QuestieDB lists the
dropper but no source has a rate. From QuestieDB, each only when it has a
value: quests `preAll` (all must be done; preQuestGroup), `preAny` (any one
suffices; preQuestSingle), `breadcrumbFor` (the quest this optional breadcrumb
leads to), `breadcrumbs` (breadcrumbs leading here), `parent` (must be active;
parentQuest), `children` (childQuests), `requiredItems` (needed, not
objectives), `sourceItem` (handed over at accept), `maxLevel`, `skillLevel`,
`repeatable`, `reputation { faction, value }` (an objective), `minRep { faction,
value }` (requiredMinRep: the reputation value, 3000 Friendly, a character needs
to take it), `area` (AreaTable id
of the quest's zone or dungeon, QuestieDB zoneOrSort > 0); kill objectives
`credit` (every npc id that gives the kill credit). `pre` keeps pfQuest's
meaning (any one suffices, optional breadcrumbs included) for every quest
pfQuest has; Forever-only quests take `preAny`, else `preAll`. `excl` is the
exclusive group: pfQuest `close` united with QuestieDB `exclusiveTo`.

#### Validation (`rust/crates/forge-data/src/stats.rs`)

A data build can go wrong silently. Without `data/sources` beside `data/forever`, for example,
the compiler has no AreaTable: every `{area:N}` name token becomes an object (Sentinel Hill,
`{area:108}`, became `{object:81}` in every Westfall guide), and nothing failed. So each build
is checked against the last good one's field statistics before it replaces the data:

- the counts of quests, NPCs, objects, items and zones; the share of quests with a giver and
  with an ender, whose giver and ender ids and objective ids the data has, whose NPC giver
  spawns on the quest's zone map; race- and class-limited quests and the quests per race mask;
  NPCs and objects with spawns;
- the AreaTable rows the compiler gets from `data/sources`;
- what the sim's leveling reads: quests with a reward spell, quests with XP and their XP added
  up, the quest XP values the knowledge base changed, our corrections applied, class training
  rows, riding trainers and mount vendors;
- our guides compiled on the build: name tokens per kind (`{area:N}`, `{object:N}`...),
  errors and warnings, and the share of the tokens the deDE names addon names.

`forge data build` writes the build to `<out>.staging/` (the new files over links to `<out>`'s other
entries), computes these, and compares them with `<out>/stats-good.json`. A shift past a field's
limit (counts ±2%, shares ±0.02, tokens per kind ±5%, AreaTable rows ±1%, the XP sum ±0.5%,
KB XP changes ±5%, any new compile error, any change in corrections or riding) stops the build:
`<out>` is left as it was, the report names the fields, and the new
build stays in `<out>.staging/` to look at; `--accept` takes it when the change is intended.
A good build replaces `<out>`, and its statistics become the last good ones (`stats.json`,
`stats-good.json`; neither is a world input). `data check` compares the data as it is, read as
the compiler reads it, against its last good statistics (exit 1 on a shift; `--accept`
blesses them). Run in a copy without `data/sources`, it names `sources.areas` 1375 → 0,
`tokens.area` 4385 → 0 and `tokens.object` 790 → 1518.

Guide compiles do not wait for those statistics: data read from a Forever client build
(`meta.json` names it) is not compiled without that build's SpellName, SkillLineAbility and
AreaTable in `data/sources/wago/<build>`. `forge guide compile` and `lint`, `forge i18n guides`
and every node tool or test that loads the data (`loadData`) stop with the build and the
folder named (forge-guide `tokens.rs` `check_pinned_tables`, `tools/lib/data/pinned.js`).
`data build` and `data check` compile with the sources they are given and report shifts as
above.

#### Sources and precedence

`data build` reads, lowest precedence first:

1. **pfQuest** (MIT, git clone cached in `data/sources/pfQuest`): Classic Era
   quests, npcs, objects, items, drop chances, Era-frame coordinates.
2. **QuestieDB's Forever store** (`questie-forever`): the `QuestieDB_Forever.toc`
   that Questie for Forever installs. `--questie <dir>`, else auto-detected in
   the Forever client the way `install` finds it (client detection lives in
   `tools/lib/addons.js`: `detectAddonsDirs`, `foreverKind`). It's read in place
   (`rust/crates/forge-data/src/questie.rs` ports QuestieDB's `src/meta/codec.lua`,
   `src/read/baked.lua` and `normalize.default`). Field layouts come from the
   installed `src/meta/*Meta.lua`, and support data from `support/Forever/*`:
   QuestXP, DropTables (chance = manual correction, else cmangos, else
   the web database, as `DropDB.GetItemDroprate`), Zones (AreaID → UiMapID). It adds
   Forever-only quests, npcs, objects and items. On shared ones QuestieDB wins
   on every scalar field it has a value for (titles, levels, masks, objectives,
   spawns), and pfQuest-only fields stay. **Source lists are unions**: item
   droppers, drop objects and vendors, npc `roles`, and quest givers and enders
   list QuestieDB's entries first. Its values win on conflicts (a drop chance), and
   pfQuest's extra entries are kept. A missing QuestieDB entry is not evidence
   that Forever removed something. Real removals, or wrong pfQuest sources, go in
   corrections.json. Exceptions: npc `faction` stays pfQuest's, because QuestieDB's
   friendlyToFaction means "not hostile", so wildlife reads "AH". `pre` also
   stays pfQuest's (see above). pfQuest lists a spawn under every map whose
   rectangle holds it. Its copy of a QuestieDB spawn (within 30 yards, a
   gathering node's within 10) joins on another map only when the two maps are
   of one kind and the copy's is no continent's (told by its size, as one
   zone's box can lie inside another's): two zones whose rectangles overlap
   keep both copies, but a copy stays off when one of the maps is a city's and
   the other a zone's (QuestieDB places a spawn by its area, and a city's
   rectangle reaches past its walls) and off a continent's map. A gathering
   node's other maps also keep the nodes QuestieDB lacks. A zone's copy stays
   alone (`spawns::drop_map_copies`) beside a continent's QuestieDB
   spawn. QuestieDB's Static Corrections are folded into the store. Its Dynamic
   (per-character) Corrections are not applied. Questie and QuestieDB ship no
   licence file (CurseForge says GPL-3.0; the maintainers say to treat them as
   all rights reserved, Questie issue #4447). The data stays in `data/`, and
   only the importer is in this repository.
3. **Forever's change notes** (`rust/crates/forge-data/src/extras.rs`,
   `--no-web-zones` skips them, as does a build without QuestieDB): the quest
   list of every zone and city page and of the nine class pages (class
   quests are filed there, not under a zone) of Forever's quest data, read from
   `data/sources/web/zones.json`; without that cache this step adds
   nothing. A quest the list marks updated with "Experience
   X instead of Y", "Level X instead of Y" or "Requires level X instead of Y"
   gets X where its value is still the old Y (for XP, also where it has none),
   and one marked "Renamed from Y" gets Forever's name where its title
   is still Y (Chastise, formerly A Lack of Fear); any other value is left
   alone, and the quest's `source` gains `web:xp`, `web:level`,
   `web:minLevel` or `web:title`. Only rows whose category is the
   zone's area count: the web database answers an unknown zone path with a generic list.
   Its Forever database also lists datamined quests that are not live (`<NYI>`
   placeholders, Season of Discovery leftovers), so presence there is not
   evidence that a quest is in the game.
4. **Polestar corrections** (`forever-db/corrections/<section>.json`, committed):
   facts QuestieDB or pfQuest get wrong or lack, each with the independent
   evidence for it in `source` (`{ kind, ref }` or a list; kind `recording`,
   `in-game-check`, `client`, `eg`, `cmangos`, `tdb`, `questie`, `pfquest` or
   `factoruide`, `SOURCE_KINDS` in `forge-data`'s `corrections.rs`) and what it
   fixes in a `note`:
   quest fields (`set`, including `sourceItem`, the item a quest hands over),
   item sources to drop (`removeDrops`, `removeVendors`) or add (`addDrops`,
   droppers every source missed, with no rate),
   npc/object fields (`set`: the Forever elite and rare ranks QuestieDB's
   Forever store lacks, since it gives every Forever npc rank 0, and renamed
   Era records) and npc/object spawn maps (`addSpawns`). A fix whose only
   support is a source we don't publish lives in the private overlay
   `data/local/corrections-private.json` (same shape, not in the repository),
   which `data build` merges over the public file entry by entry when it is
   there (`--corrections-private <file>`, `--no-corrections-private`). The
   build prints `private corrections: N applied from <path>` or `private
   corrections: none found (public corrections only)`, the latter as a
   warning when the web quest-list cache or `data/local/kb` or
   `data/local/factcheck` is present, and records N in `meta.json` counts
   `correctionsPrivate`. They are
   applied after the merge, only in a build that reads QuestieDB, and the
   record's `source` gains `polestar-correction`. One
   cleanup is general rather than per quest: `pre`, `preAll` and `preAny`
   never contain the quest itself or an id from its `excl`. QuestieDB
   preQuestSingle sometimes lists the whole exclusive group.
5. **Recordings** (`data/recordings`), which win over all of the above;
   finds (rares, kills, loot, treasures, instances; "Recordings" below) follow
   the rules of their own paragraph there.

`source` on every quest, npc, object and item lists its contributors in
that order: `pfquest`, `questie-forever`, `web:*` (change notes), `polestar-correction`, the web XP tag, `recorder` (a record only recordings have), then the recordings' per-field tags: `recorder:<field>` (a field trusted recorded evidence set or confirmed; `recorder:xp-*` for XP) or `recorder-gap:<field>` (a gap one counted player filled). The knowledge base labels a field `recorder` (tier 0) only by its own `recorder:<field>` tag or the whole-record `recorder`; `recorder-gap:<field>` is `recorder.gap`, which backs nothing in the public tier.

#### Knowledge base (`rust/crates/forge-data/src/kb.rs`, `data/local/kb/forever-kb.sqlite`)

After the merge above, `forge data build --kb` runs the knowledge base (without
`--kb` the stage is skipped). It reads every source's value of each
fact, picks one by a single precedence, writes the winners back into the
tables, and only then are the files serialized. So data/forever is the
KB's choice, and a fact no source changes stays byte-identical. The KB
itself is a local SQLite file: `facts` (kind, id, field, value, source,
confidence), `alternatives` (the other sources' values, `agrees`), typed
tables `quests`, `objectives`, `givers`, `npcs`, `objects`, `items`,
`spawns`, `drops`, `vendors`, `trainers`, `training`, `mechanics`, `steps`,
plus `verify_in_game` and `changes` (every field it changed in data/forever,
old and new value, deciding source).

Precedence, lowest tier wins, one order for every fact kind:

| Tier | Source |
|---|---|
| 0 | Polestar recordings and corrections (`corrections.json`, hand-verified) |
| 1 | Forever TrinityCore world DB, sniffed rows (VerifiedBuild >= 70000: advocaite/TrinityCore `forever` plus the Sakhwoow/WoWForever 2026-10-20 sniffs; `rust/crates/forge-data/src/tdb.rs` reads `data/local/forever-tdb/world.sqlite`) |
| 1 | `client`: the installed Forever client's tables with the server's hotfix rows (DBCache.bin) applied, for what the game draws from them only: quest map areas (`start_place`, `end_place`, `objective_place:<n>`), area triggers of event objectives (`objective_trigger:<i>`), QuestV2 (`in_client`: the quest exists; never a removal), item names, durations, start quests and the quest-item class, placed game objects (`placement`) |
| 1.4 | EG Link output: observed turn-in XP |
| 1.5 | EG Link output (JIVESCORP/eg-link-output-wowf, CC BY 4.0): players' game caches, the server's quest answers (`rust/crates/forge-data/src/players.rs`); captured in-game XP (ForeverDB, Factoruide's collector) ranks here for XP only |
| 1.5 | `client.cache`: the installed client's own WDB caches, the same server answers (quest title, levels, XP from QuestXP x the multiplier, races, objectives; NPC name, subtitle, rank; object name), read like an EG record |
| 2 | the web quest-database pages (givers and enders: it wins over QuestieDB and Factoruide) |
| 3 | ForeverDB: seen data, game cache, vendors, captures; forever-vo dialog captures (`rust/crates/forge-data/src/players.rs`) |
| 4 | QuestieDB (Questie-Forever) |
| 6 | Factoruide |
| 6.5 | web verdicts (`data/local/mechanics/web-verdicts.json`) |
| 7 | CMaNGOS, VMaNGOS, the TDB's inherited rows, ForeverDB's Classic reference |
| 8 | pfQuest |

The web quest-database pages, ForeverDB and Factoruide come from the fact check's
`data/local/factcheck/facts.sqlite` when it is present; every local source is
optional. Rules on top of the order:

- A missing value is filled from the best source that has one, whatever its tier.
- Classes and races change only by tier <= 1.5 (the server's own answers),
  positions and NPC sides only by tier 1. Every other disagreement on class,
  race, side, position or visibility (Factoruide's "removed") goes to
  `data/local/kb/verify-in-game.json`, grouped by entity and ranked:
  quest-relevant entities of the sim's v2 worlds first.
- What players saw (EG, forever-vo, ForeverDB's seen data, the collector)
  adds givers and enders but never removes one; the sniffs, the page and
  corrections replace a list. A quest both factions share never loses the
  other faction's NPC. A giver without spawns is not applied (verify list).
- XP within max(5 XP, 3 %) of a capture or game cache is the same value. The
  page's XP (and Factoruide's, which copies it) lowers ours only when an
  independent source agrees: its dungeon, battleground and repeatable XP is
  often the pre-change or level-capped value.
- Placeholder text (`<NYI>`, `[UNUSED]`, "Reuse Me") never wins; titles change
  only by tier <= 3; levels and XP of 0 count as missing.
- Confidence: high = tier <= 1, or two sources agree; medium = one source of
  tier 2-4; low otherwise.

The TDB also gives (gap fills only, unless sniffed): objective counts, `next`,
`pre` (sniffed PrevQuestID where a quest has no prerequisite data), quest
`limit` (TimeAllowed, seconds), quest `rewardSpell` (the spell the turn-in grants:
RewardSpell, else RewardDisplaySpell1), sniffed spawns of Forever-only NPCs and objects
(ours replaced when none lies within 300 yd of a sniffed spawn, else the
sniffed spawns without a point of ours within 40 yd added; `spawnz.json` gets
their heights), sniffed drop rates (a sniff's k of n kills shrunk towards the
default with 2 kills at it; placeholder rows never), the TDB row's own rate for a
dropper an item's server-scale table leaves unrated (`dropScale` server or none:
Red Leather Bandana's Defias Trappers), new spawned droppers of
quest items, class trainers our list lacks (`trainers.json`) and the sniffed
class lists' cost per level (`training.json`). EG and the client's caches give
`next`, objectives for quests with none and quest-tied drop rates (EG) the same way.
`forge data build --kb` reads the client found (`--wow`, `--product`) unless
`--no-client`; `--client-cache DIR` and `--client-tables DIR` (table CSVs) name
other folders. The release build never reads it.

`data/forever/mechanics.json` ({ schema, sources, quests: { id: { kinds,
params, server, steps, gotchas } } }) holds the quest mechanics
(data/local/mechanics, checked against the TDB layer and the web verdicts).
A kind, parameter or step `drives` routing only when it is of high confidence
or two independent source groups agree (page reading, CMaNGOS chain, our data,
TDB, web); a step drives when it is high and structured, or its kind is
confirmed by two groups. The rest, and every gotcha, are tips. The sim world
reads the driving ones (`limit`, `mech`, summon and use-at-place work points).
Tier 0 applies last: `data/mechanics-public.json` `corrections`, by quest id, replaces or
adds `params` (same kind and item) and sets fields of `steps` by number; both
then drive. One kind exists only there so far: `delayed-offer` { after, npc,
sec }, a giver who offers the quest about `sec` seconds after `after` is
handed in (a scripted scene), so a route can fill the wait elsewhere.

Blizzard map tables come from wago.tools: Classic Era (`wow_classic_era`) for
the Era frames pfQuest's coordinates use, and the Forever client
(`wow_classic_beta` builds 1.60+, `--forever-build`, `--no-forever`) for
Forever zones and `map-frames.json` `forever`. Forever zone names win.

**Coordinate frames.** QuestieDB's store holds **Forever-frame** percentages.
For the evidence, compare its points with pfQuest's Era points for the same
entity. On Mulgore, Eastern Plaguelands, Redridge and Stormwind, QuestieDB's
points match pfQuest only after inverting QuestieDB's own `EraToForever`
transform (`src/support/eraToForever.lua`). Median distance to the nearest
pfQuest point, in map percent, raw vs inverted:

| Map | npcs | objects |
|---|---|---|
| Mulgore | 2.57 vs 0.61 | 5.10 vs 1.28 |
| EPL | 7.93 vs 0.08 | 8.52 vs 2.58 |
| Redridge | 4.25 vs 0.07 | 5.09 vs 1.40 |
| Stormwind | 14.02 vs 0.05 | 11.14 vs 0.05 |

Per entity on those four maps, 1244 were clearly closer inverted, 0 closer raw
and 114 ambiguous. On unchanged maps (Elwynn, Durotar) raw and inverted agree
(0.1-0.2 median for npcs), as they must when the frames are equal.
So QuestieDB points are tagged `"l"` on maps whose Forever bounds differ from
the Era bounds by more than 1 yard (with Forever tables; otherwise the maps
eraToForever lists) and on maps without Era bounds (Forever-only: Zephras Isle
2521, Darkspear Islands 2524, Riverglades 2548, Shen'dralas 2652, Mount Hyjal
2482). Everywhere else they are `"e"`, the same point in both frames.
`meta.liveFrameMaps` lists the changed maps.

Quest `xp`: recordings first (`rewardXpBase` wins; otherwise the largest
`rewardXp` or turn-in `xpReward` observed while the player was at most 5 levels
above the quest, since Classic reduces XP beyond that, so an over-levelled
observation never overwrites a full one; `source` names `recorder:xp-base`,
`recorder:xp-log` or `recorder:xp-turnin`). Then QuestieDB's QuestXP, with
Forever's "Experience X instead of Y" notes applied where it still has the old
value (above). corrections.json `xp` replaces both: Forever about doubled the
XP of many dungeon quests, and QuestXP still has the Classic value for some
(issue #394), so those take the XP shown by in-game evidence dated after the
1 October 2026 change that halved dungeon quests' extra XP (build 70170; a
client's quest cache gives difficulty and multiplier, its XP is QuestXP ×
multiplier, while web databases built from the DB2s give only the Classic
base), or an undated capture at the dated post-change rate (XP / base) of a
quest in the same dungeon: the extra XP was twice as much before the change,
so such a value can't be a pre-change one. Then, for quests
still without XP, the Forever web databases
(`--no-web-xp` skips them; results are cached in
`data/sources/webxp/quest-xp.json`): the Forever client's quest cache (tag
`webcache:xp`), else Forever's quest chain data (the quest's reward,
`webdb:xp`, or its quest-chain list, `webdb:xp-chain`), else
the XP on Forever's zone quest list
(`web:xp`). `meta.counts` gives `questXpFromWeb`, `questXpFromWebZones` and
`webZonesChanged` ({ xp, level, minLevel, title }).

### Recordings (`data/recordings/<session>.json`)

What the Recorder collects, its SavedVariables, chunk and record format, the
upload API and the trust rules are the contract in
[docs/RECORDING.md](RECORDING.md) (schema 2). The library that reads it is
`rust/crates/polestar-recording` (shared by the Polestar Client, the ingest server and
forge; `forge record import` (this PC's game: every account of every Forever
install, or `--wtf <path>`) and `forge record pull` (the server's
`GET /v1/export`, after the last line in `data/recordings/.pull-state.json`)
archive every chunk per contributor as
`data/recordings/raw/<contributor>/<install>/<seq>.txt` (with `install.json`
beside it: the contributor owning the folder and the install's map table; a
pulled line whose folder names another contributor is skipped), then normalise
every (contributor, install) that got a chunk again from its whole archive
(`normalize::sessions`), one archive at a time per worker (`--jobs`, at most 12):
an archive's sessions depend on its own chunks only, so memory holds a few
archives, never all of them. One contributor claiming another's install id lands in
its own folder and its own sessions. A session is the consecutive chunks of one
(contributor, install, character id) with gaps under 30 minutes; a session file
the new normalisation no longer has (a late chunk joined two sessions) is
removed. Imported text has the account's character names replaced with `$N`.
A `Polestar_Recorder.lua` outside this PC's own game folders (a file a player
sent in) needs `--vouch <name>` (contributor `sent-<name>`, the name the
maintainer's choice) or `--anonymize` (contributor `anon-<16 hex digits of the
install id's SHA-256>`). Pull reads export pages until one comes back empty
(the server ends a page at 1,000 lines or 8 MiB). `.pull-state.json` keeps the
export's `instance` (the server database's id): when it changes (a restored
or recreated database) pull says so and starts again from the first id
(archived chunks are deduplicated). Pull then fetches `GET /v1/export/tombstones` since the
last one purged and moves those contributors' archives to
`raw/.purged/<UTC date>/<contributor>/` (deleted after 30 days) and removes their
sessions. Server contributors first seen more than `expireDays` (config.json,
default 30) days ago that are still not established are quarantined the same
way; a chunk that would take one contributor's archive past `maxContributorMB`
(default 200) is skipped and reported. Last,
with everything on disk, pull sends `POST /v1/export/ack` with the last id it
pulled; the server deletes chunks up to there once they are past its retention
(the server is a buffer, `data/recordings` the archive). Pull refuses an
`http://` server other than localhost, times its requests out and caps answer
bodies (16 MiB an export page). `.pull-state.json`, `raw/contributors.json`,
`install.json` and chunk files are written whole (a temporary file renamed);
one that exists but doesn't parse stops the pull. A
folder of the older layout (`raw/<install>/`) is moved under its contributor
(an old `sent-<16 hex>` becomes `anon-<16 hex>`) and its sessions rewritten.

```
{ schema: 2, session: "<YYYYMMDDTHHMMSSZ>-[<contributor>-]<install>-<charId>",
  contributor, install, charId, [cohort, received, contributorSince, contributorChunks, uploadDays,]
  build, interface, locale, region, ruleset, versions: { recorder, polestar },
  packs: [ { id, version } ], guide, char: { id, race, class, faction, sex, level },
  started, ended, chunks: [seq], events: [ { t, e, ...fields } ],
  maps: { "<uiMapID>": { type, parent, c, left, right, top, bottom } } }
```

No names, realms or account names: `char.id` is the addon's random character
id. `contributor` is `local` for the maintainer's own imports (the session id
then leaves it out), `sent-<name>` or `anon-<16 hex>` for files sent in, else
the server's contributor id, with its registration `cohort` when the server
exported one (the data build counts players by cohort). `t` = seconds since
`started` (one decimal); `map`, `x`, `y` = uiMapID and percent (two decimals).
The kinds and fields keep schema
1's names where the meaning is unchanged, so the data build, the travel build,
the trainer list, `forge sim calibrate` and `record report|draft` read both
schemas (records -> events):

- `accept {q, title, npc|object|item, map, x, y, lvl, rewardXp, rewardMoney,
  items: [id], choices: [id], itemCounts, choiceCounts}` (`title` from the
  character's `text` record of the quest), `turnin {q, npc|object, map, x, y,
  lvl, xpReward, money, chosen}`, `progress {q, oi, cur, max, map, x, y, type,
  text}` (`type` and `text` = "<objective>: cur/max" from the `objectives`
  record), `complete {q}`, `abandon {q}`, `level {lvl, map, x, y, played}`,
  `zone {map, x, y, zone, subzone}`, `pos {map, x, y, flags, speed (yd/s),
  mounted, swimming, indoors, flying, falling, dead, trail}`, `death {map, x, y,
  killer, killerLvl}`, `revive {map, x, y, how}`, `combat {on, map, x, y}`,
  `afk {on}`, `mark {text, map, x, y}`, `taxi {fromNode, toNode}` (node ids
  now), `fp {npc, map, x, y, node, known: [node]}` (the `flightmaster` record),
  `bind {npc, map, x, y}`, `trainer {npc, map, x, y, services: [{ spell, cost,
  reqLevel, state, name }]}`, `vendor {npc, map, x, y, items: [{ item, price,
  stack, qty }]}`, `gossip {npc|object, map, x, y, option, optionText}` (an
  option chosen; schema 1's gossip window is `offer` now), `rep {faction,
  standing, value, delta}`, `skill {skillLine, rank, max}`, `explore {areaID,
  xp, map, x, y}`, `learn {spell}`, `craft {spell, item, count}`,
  `achieve {id}`.
- Finds: every creature killed is a `kill {npc, npcLvl, cls, map, x, y, xp,
  rested, denied, q, oi, inst}` (schema 1's `slain` and quest `kill` in one;
  `cls` normal, elite, rare, rareelite, worldboss), every loot window a
  `drop {npc|object|item, gather (herb, mine, skin, fish), items: [{ item,
  count, q, oi }], wanted: [{ q, oi }], map, x, y, inst}` (an item's `q`/`oi`
  when an item objective ticked within 3 s, which also adds a schema 1 style
  `loot {item, count, q, oi, map, x, y}`), `unit {npc, npcLvl, cls, react, src,
  map, x, y, inst}`, `rare {npc, npcLvl, cls, src, map, x, y, inst}`,
  `treasure {object, map, x, y, inst}`, `enter {inst, instType, difficulty, map,
  x, y}`, `encounter {enc, ok, difficulty, size, inst}` (`inst`: the instance
  entered last, until a record has a position again).
- New: `session {lvl}` (login, reload, each chunk), `xp {xp, xpMax, rested}`,
  `dropped {count}`, `ride {on, map, x, y}`, `land {node, seconds, map, x, y}`,
  `rest {kind, seconds}`, `offer {npc|object|item, map, x, y, available, active,
  log, done, notOffered}`, `detail {q, npc|object|item, map, x, y, startItem}`,
  `text {q, title, objectiveText, detailText}`, `objectives {q, objectives:
  [{ type, max, text }]}`, `cast {spell, item, map, x, y, targetNpc|...}`,
  `escort {q, on, map, x, y}`.
- Route telemetry: `step {guide, step, reason, how, map, x, y, lvl, xp, xpMax,
  rested, combat}`: `how` is the record's reason, `reason` what `record report`
  reads (`done` -> `complete`, `pick` -> `guide`, else `step`); `lvl`, `xp`,
  `xpMax`, `rested` and `combat` are the latest `session`/`level`/`xp`/`combat`
  records'.

The data build's overlay (`forge-data/src/recordings.rs`) leaves out sessions
whose `build` is older than `data/recordings/config.json`'s `minBuild`, and
every session whose player doesn't count. A player (voter) is the server's
cohort, resolved per contributor from its latest session, else the
contributor. `local` and `sent-*` always count, `anon-*` never does, and
neither do the contributors `config.json`'s `exclude` lists (the maintainer's
audit of manipulated or suspect uploads; they also never make their cohort
count). A server
contributor counts once established: first seen at least `minContributorDays`
(3) days before its newest session arrived, `minContributorChunks` (20) chunks
on `minContributorUploadDays` (3) distinct upload days as the server counted
them (`uploadDays`; the client's own session times count for nothing), and at
least `minContributorPos` (10) positions and `minContributorKills` (5) kills.
Every value a recording writes goes through one rule. A quest's title, level,
givers, enders, objectives (count and order), rewards and XP, an NPC's name,
level, rank, roles, instances and encounter, a spawn, a drop chance, a
trainer's class or a learned walking path (`travel/paths.rs`) changes another
source's value only on trusted evidence: `minVoters` (config.json, default 3)
distinct counted players, or `local` or `sent-*` recordings (for a drop
chance, each with 10 kills of their own). A gap no source fills is filled by
any counted player. Where players disagree, the value most of them back wins;
a number is the lower median of each player's own value (an objective's
count: the highest each saw). New quests, NPCs, objects, items, factions and
zones come only from `local` or `sent-*` recordings. Names from a session
whose locale is not enUS only fill a missing name. Recorded map bounds are
used only from `local` recordings and only for maps `map-frames.json` lacks
(`travel/paths.rs` `live_frames_of`); walks are placed by those frames, never
by a recording's own. Schema 1 sessions (no contributor, no locale) count as
`local` and enUS. Our corrections stay the last word: the overlay puts every
corrected value back when it is done (`corrections::reassert`), whatever the
recordings' evidence, and the build warns with each value the recordings
disagreed with; the knowledge base ranks `correction` (0) above `recorder`
(0.5). `forge record resession` normalises the archives in `raw/` again, for
record kinds an older forge skipped. Each archive's `install.json` carries a
stamp of what its sessions were made from (`sessioned`: a hash of
polestar-recording and `record.rs` built into forge, the chunk count, a digest
of the chunks, the map table, the receive times and the contributor's figures,
and the session files written); resession leaves an archive whose stamp
matches and whose session files are all there as it is, so a rerun with the
same forge is quick and a forge with changed recording code sessions every
archive again (`--all` does every archive whatever the stamps say).

`record draft <session|file> [--data dir]` resolves schema 2 flight-point and
flight-destination node IDs, and hearth-bind innkeeper NPC IDs, through
`<data>/travel.json` (default `data/forever`). Schema 1's recorded place names
still take precedence. Missing or ambiguous travel references leave author
comments naming the recorded IDs; an unresolved flight still ends its step.
The author must resolve those comments before using the draft. A session with
only unresolved travel events cannot produce a guide. The draft library accepts
the same optional reference data as `draftGuide(session, { travel })`.

`record trail <session|file> [--out file.json]` writes a session's `/psrec
trail` runs as `[{ label, start, end, reason, points: [{ t, map, x, y, speed,
mounted, swimming, falling, indoors, flying }] }]`: the `pos` events with
`trail` (flag 64) between a `mark` "trail on: <label>" and its "trail off:
<label> (<n> points, <yd> yd, <reason>)".

Schema 1 (the Recorder before the recording program) wrote whole sessions with
the character's name and realm; its JSON (`{ schema: 1, build, session, char:
{ name, realm, race, class, faction }, started, ended, events, maps }`) is still
read by the data build and `record report|draft`; nothing writes it any more.

The Recorder window (`Panel.lua`; `/psrec ui`, Polestar's Options > Recorder
and its guide menu; drawn with Polestar's Theme and Widgets when Polestar is
loaded, else the game's templates) turns recording on and off, starts and
stops a trail (also the key binding "Recorder: trail on/off", `/psrec trail
toggle`), marks a point, lists this session's trails
and has Save now (a /reload). Its spot list is `Spots.lua`, generated once
from the maintainers' trail list (spots up to level 30, in each faction's tour
order); the label box offers the first spot not done that the player's level
allows, and a trail whose label is a spot's label, or starts with `#<id>`,
ticks it in `PolestarRecorderDB.spots` (`{ [id] = epochSeconds }`) when it
stops with at least one point. The window's place is `PolestarRecorderDB.panel`.

#### Measuring routes

Recording is off until turned on (`PolestarRecorderDB.enabled == true`, set
by `/psrec on`, Options > Recorder, or Polestar Client's share flag, which is
on by default in the client unless the player stops sharing or typed
`/psrec off`, docs/RECORDING.md "Ack file"); while it is off the Recorder writes nothing, not even a
session. Testers turn it on, play with Polestar, run `forge record import`
(or `forge record pull` for the server's), then `record report [--guide <text>]
[--json] [--top n]`. The report rebuilds step passes from every session and
character:

- Play time between consecutive events counts up to 5 minutes; time flagged
  AFK counts zero; time between sessions counts nothing. A `/reload` costs its
  few seconds and continues the step.
- Movement ending at a positioned step snapshot belongs to the segment that
  was active before that snapshot, just like elapsed time. A step or tab
  change closes the previous segment's walk; the first positioned guide
  snapshot does not inherit movement made before it opened.
- Per character and guide, a frontier step: a later step closes its pass and
**Instances.** npcs and objects inside a dungeon or raid get `instances`
(instance map ids). QuestieDB gives them no coordinates, only their areas
(`{ [areaId] = { { -1, -1 } } }`): an area's instance is its Forever
`AreaTable` ContinentID when that `Map` row is InstanceType 1 (party) or 2
(raid); without the `Map` table (an optional Forever table), an area no UiMap
shows on a continent other than 0 and 1. Recorded `inst` fields add to them.

  opens the next; returning to it (tab switch, reload, new session) continues
  the pass; an earlier step (Prev, Goto back, a step un-done) is a revisit,
  reported apart. Completion closes the last pass; passes still open are
  shown as `open` and kept out of the statistics.
  A completed guide's time and XP stop at its completion snapshot. Play
  until the next snapshot is unattributed, including when the finished
  tab's step-less snapshot is missing. Later snapshots of that finished
  tab remain unattributed; opening an actual step again starts a new pass.
  Completing a background guide does not interrupt the active guide's
  measurements.
- XP from the snapshots, as cumulative XP (recorded `xpMax` per level, else
  the 1.12 table), so level-ups inside a step count in full.

Per step: passes, median/p75 time, XP, XP/hr, combat share (the rest is
mostly travel), deaths, turn-ins, estimated travel yards (completed taxi trips,
transport-only samples, and jumps faster than 40 yd/s, excluded), revisits. Transport samples
do not bridge the walking positions before and after a trip. A ride ends
after five still ticks, which can follow a walk ashore: inside a completed
ride, consecutive readable `pos` samples with positive own speed retain a
leg if its displacement fits the larger observed speed over that interval,
allowing the recorder's coordinate, time and speed rounding. A zero or
unreadable speed/position, or a step snapshot without own-speed evidence,
breaks that trail. Taxi samples remain excluded,
including inside an overlapping ride. This is an estimate, not a detected
disembark: sparse samples cannot distinguish walking ashore from all walking
aboard. Speed changes, independently rounded chunk clocks and the first/last
unsampled leg can undercount.
A missing end event does not hide later movement. A known chunk gap without
enough session headers to locate its boundary disables transport matching
for that session, preserving its earlier estimate. Ride time and XP still
count normally.
Per guide: time (completed runs), levels gained,
XP/hr. Then three lists: slowest steps by XP/hr; steps at least twice and
2 minutes over the guide's median step time (compiled packs carry no time
estimate to compare against); detours, steps with 600+ yd of median travel and
no XP or a third of the guide's XP per yard.

Travel uses player positions: quest map points (`poi`), treasure vignettes,
and rare vignettes (`src: v`, or `vignette` in schema 1) neither add distance
nor replace the last player position. Their timestamps still count toward
play time. Creature sightings from nameplates, targets and mouseovers carry
the player's position and remain travel samples.

Accept/turn-in coordinates and item-giver detail coordinates can be cached
from when a quest dialog opened. They remain quest location facts, but the
report does not use them as timestamped player movement samples or replace
the previous movement position with them. Time, XP and quest counts still
include those events. The recording has no marker distinguishing cached
coordinates from fresh fallback coordinates, so fresh samples of these kinds
are omitted too; ordinary NPC/object detail and offer positions still count.

Instance-entry (`enter`) coordinates are excluded from travel distance: they
are the recorder's cached last outdoor position, which may precede newer
player samples when the loading screen has no usable position. The event's
timestamp still counts for play time, but it clears the last player-position
anchor. The first outdoor sample after the stay starts a new trail: a different
exit, a hearthstone or a ghost run must not become a walk merely because the
time spent inside makes its speed seem plausible. Fresh and stale entrance
coordinates are indistinguishable, so travel to the portal and back to the
first outdoor sample is conservatively omitted; walking after that sample
counts normally.

### Route planner (`planner`)

`node tools/polestar.js planner [<pack dir>...] [--port 8078] [--nav <dir>] [--guides <dir>]` serves a local
page (127.0.0.1 only) that plays a guide route on the game's map and edits its
`.guide` sources. Inspired by Nivek_Gaming (@Nivek_Gaming on X), whose idea
the planner and the navigation grid both come from. `--guides` plays and
edits another guide set in place of our `guides/` (a route writer's output,
`scratch/Routes/c12w/guides/Undead`). A link opens a place in a route:
`/?start=<guide id>&race=<race file>&cls=<CLASS>&step=<n>&marks=1` (`step`
as the steps list numbers it, `marks=1` turns the Quest marks layer on).

- **Coordinates** (`tools/lib/planner/geo.js`): world `{ c, wx, wy }` (the
  client's yards, `c` the instance map), map percent per frame (`f = "e"` Era,
  else live), and the renderer's plane `X = -wy`, `Y = -wx`.
- **Map art** (`planner art`, `tools/lib/planner/art/`): the Forever client's
  minimap blocks (WDT `MAID`, 8th field; ADT tile `(col, row)` =
  `map<col>_<row>.blp` = WDT entry `row * 64 + col`) and zone map art (UiMapArtTile plus
  every WorldMapOverlay), fetched by fileDataID from wago.tools into
  `data/sources/casc/<product>/<build>/`, built into `data/local/planner/art/`:
  `index.json`, a BC1 pyramid of 512 px tiles with 8 mips each (level 0 one
  ADT block, level 6 the whole grid; missing blocks in the map's sea colour),
  and one unfogged PNG per zone over its live frame. Local only, never shipped.
- **Playback** (`tools/lib/planner/timeline.js`): plays compiled guides goal
  by goal for one character with the simulator's priors (walk x detour, kill
  time by level gap and class, talk and use times, drop rates, flights over
  `travel.json` legs at 30 yd/s, boats with their waits, hearth with its
  cooldown, `levelOverhead` per level) and `tools/lib/game/xp.js`. The
  Timeline holds per step its times, split (travel, combat, interact, wait),
  levels, XP, goal places and spawn areas, the character's state at its start,
  plus a position track and events.
- **Edits** (`tools/lib/planner/source.js`, `goalfmt.js`): the parser records
  each goal's token spans (`goal.spans`, non-enumerable, so nothing compiled
  changes); edit operations rewrite only the tokens they change, regenerate a
  goal line from its fields when a form changes it, move steps and goals with
  their comments, and add an explicit `zone` line wherever a move would
  change the zone a goal's coordinates are read in. A result that parses worse
  than its input is refused.
- **Commands** (`tools/planner/commands.js`): one registry served as
  `POST /api/cmd`, as MCP tools (`planner mcp`: stdio JSON-RPC that proxies to
  a running planner or starts one) and, where the browser has it, WebMCP.
  Edits name the file's hash and are refused when it changed; they write the
  file at once, keep an undo history and are pushed to the page over
  `GET /api/events` (SSE), as are external changes (fs.watch). A full lint
  runs in a worker thread 600 ms after changes; `pack_compile` writes the
  addon folder as `compile` does. The server answers only requests naming it
  in Host, runs only JSON POSTs from no Origin or its own, refuses an icon
  GET (which may fetch from wago.tools) that the browser marks as another
  site's, and forbids framing (`X-Frame-Options: DENY`,
  `frame-ancestors 'none'`).
- **Navigation** (`tools/planner/navpool.js`; the grid itself: "Navigation
  grid" below): with a navigation grid (`data/local/nav`, `nav build`) every
  walk of the playback is routed on it with the character's movement profile
  (`tools/lib/nav/move.js` `profileFor`: mount from `mountLevel`, Ghost Wolf,
  Travel and Aquatic Form, Cheetah, indoor rules): the legs (to a goal's
  place, a boat, a flight master, a spawn pool away from the character) and
  the hops between spawn points inside a kill, collect or interact area
  (picked nearest first as before; kill and loot time stay the priors').
  `buildTimeline({ routes })` takes a synchronous route provider: a routed
  walk takes the route's seconds, its track follows the route's points (a
  leg with a mode per segment: swim, fall, climb, lift, indoor; a hop in
  fight mode), and the goal records `route { yards, byClass, falls }`; a
  walk the grid cannot route, or one not computed yet, keeps the
  straight-line estimate (a hop the spacing model's walk) and marks the goal
  (`estimate`, `routeReason`) and its step. Totals count `legs`, `routed`,
  `hops`, `hopsRouted`, `routeSeconds` and `estimateSeconds`. Flights keep
  their time and, with `flightPaths` (the Era client's TaxiPathNode points of
  each travel.json taxi leg, read from the cached
  `data/sources/wago/<build>/TaxiPathNode.csv`), their track follows the
  points the flight takes. The workspace builds a
  timeline with the cache as provider; the legs it misses (ends quantised to
  1 yd, plus the profile's speeds) are computed in a `worker_threads` pool
  (one Nav per worker; CPUs - 1, at most one per 4 GiB) while `timeline_get`
  answers at once with the straight legs and `routing { pending, done }`
  (SSE `routing` each second); when they are all in, the cached timeline is
  dropped and SSE `changed { timeline: true }` makes a page whose timeline is
  still being routed ask again (as does an SSE reconnect, and, when no
  `routing` event for its timeline arrives within 10 s, the page itself).
  Routes are appended to `data/local/nav/routes-<build>.jsonl`, `build`
  being a hash of the grid's `index.json`, `lifts.json` and the route code,
  so restarts are warm and a rebuilt grid (or edited costs) starts afresh;
  the timeline cache key holds the build. The choice between walking and a
  boat or a flight master still compares straight-line times.
  `nav_route` routes one walk for an agent; `GET /nav/index.json` lists the
  grid's tiles, `GET /nav/tile/<c>/<col>_<row>.png` draws an ADT tile's
  Walkable layer (per column: nothing walkable, steep, climb, swim only,
  indoor only; plain ground clear), and `GET /nav/aids.json` serves the
  arrow aids (`nav aids`, crossings schema) as world points.
- **Quest marks** (`tools/planner/hubview.js`, command `hub_view`, the
  page's Quest marks layer and panel, `ui/hubview.js`): at the selected step,
  the marks the game shows the character at every quest giver and ender
  within 320 yd of the hub (yellow `!` takeable now: level, prerequisites
  (`tools/lib/data/prereqs.js`), not taken or done, nothing closing it taken,
  side, race and class; grey `!` up to 2 levels away; yellow `?` a hand-in
  with its work done, grey `?` one not done), read from the timeline's
  events (which carry the goal they happen in, `g`), and the walk through
  the hub with the rules of forge-sim `hubs.rs` and forge-judge
  `check/hub.rs`: a hub is the route's NPC places linked within 120 yd, a
  visit a run of goals at it, left at 200 yd from every place; a walked
  track segment within 50 yd of a mark due then (an accept also at its
  quest level - 5) is walked past when the route does it only after leaving
  it 200 yd behind (or never); marks due at the hub's NPCs when a visit ends
  are left ready. The panel lists them with the hub's visits, our numbered
  stops and the ideal loop: the shortest straight walk from where the walk
  enters the area through the visit's stops and the marks it left ready to
  where it leaves, each quest's own order kept (Held-Karp up to 12 stops),
  a step against the clock costing 12% more. Givers are friendly NPCs and
  objects; unused, seasonal, profession, repeatable and reputation quests
  get no mark. A quest that would show but for a prerequisite not handed
  in yet is a faint `!` (`locked`, `after` naming it), never a problem. The
  map draws the game's own textures (`icons.js` ui keys: the minimap's
  `interface/minimap/objecticons` cells for yellow `!`, yellow `?` and the
  dimmed `!`, the gossip window's grey `?`), outlined, sized by zoom, ready
  ones over everything and problem ones in a red ring; a mark's tooltip
  lists its quests. Playback starts a level 1 route at the race's
  playercreateinfo spawn (`playtest.js` HOME).
- **Review mode** (`/?review=1&start=…&race=…&cls=…&visit=N`, `ui/review.js`,
  commands `review_screens`, `review_screen`, `review_note_add`,
  `review_note_delete`; notes in `tools/planner/review.js`): the route a
  screen at a time without the editing UI: one per visit to a town
  (consecutive route hubs of one name joined, and so are visits the walk
  never left 200 yd from in between, errands included) and one per run of
  field work in a zone between them; by default only the screens with a
  problem (a ready mark walked past or left, or the walk over 15% longer
  than the ideal loop) are paged. The map shows only the marks, our numbered
  path and the ideal loop faint; the panel lists the stops in plain words,
  the walked-past and left-ready counts and the share over the ideal loop,
  and the problems. A click on a mark, a stop or the path saves a sentence as a
  note in `data/local/route-feedback/review-notes.jsonl` (start, character,
  screen, step, guide file:line, target quest and NPC, map point, text,
  time) and, when the local dashboard is there, a needs-you
  `feedback-route-<id>` item with Fitz's comment on its thread. "Advanced"
  shows the normal planner at the screen.

### Navigation grid (`nav build`)

`node tools/polestar.js nav build [--continents 0,1] [--force] [--offline]`
builds `data/local/nav` from the Forever client's own files, fetched by
fileDataID from wago.tools into `data/sources/casc` (local, never shipped):

- **Geometry** (`tools/lib/nav/geom`): per map tile, the root ADT's terrain
  (heights, low- and high-res holes, area ids) and MH2O liquids, and the obj0
  ADT's WMO and M2 placements, each model's collision (WMO faces by the
  collision and render flags, indoor groups; M2 collision triangles) and WMO
  liquids, placed with the client's transform (checked against MODF extents).
- **Grid** (`tools/lib/nav/grid`, constants and file layout in `format.js`):
  2.0833 yd columns (256 per tile), walkable surfaces with 1.6 yd clearance,
  walls (model faces of 80° and steeper) stored per column side; links for
  steps, slopes (terrain to 35° plain, 35-50° and 50-60° slow, 60-80° climbed
  upward only; models to 50°), WMO staircases (treads under the upper
  column's top rising at most 1 yd walk as a slope to 45°; steps whose top
  rise is up to 1.6 yd over treads rising at most 1 yd, 2.6 yd in all, are
  a jump: the Ruins of Lordaeron's throne room into the Undercity's lift
  halls), jumps to 1.6 yd, falls (free under 14.57 yd,
  then the servers' damage share `0.018 h - 0.2426`; at most 30 yd onto
  ground and 60 yd into water; landing only on stable ground), swims and
  lifts (elevator objects of `data/forever` at their car's travel from the
  client's TransportAnimation); regions; a per-tile graph per movement class.
  Reviewed openings (`geom/openings.json`): a WMO door narrower than about
  three yards can lose to the columns when a jamb's moulding or reveal lies
  on its column centre lines, so each listed portal (by WMO and MOPT index,
  in every placement of that WMO) is cut out after rasterising: the columns
  whose centre lies within its span and `depth` yards of its plane lose
  their spans and walls from just above its bottom to its top (Brill's town
  hall, whose only way in is a 2.9 yd door into its tower room, #366).
  Reviewed walkways (`geom/walkways.json`): a model face between WALK_MAX
  and WALL_MIN is a span where it crosses a column's centre line, so on a
  narrow model deck the rails' leaning faces can cover the deck's own
  columns and cut it in two; every placement of a listed M2 keeps its faces
  steeper than WALK_MAX as walls instead (Darkcloud Pinnacle's rope bridge,
  whose two placements at 0.71 and 0.74 scale were closed, #374).
  Fatigue water is never swum: MH2O's deep quads (the server's fatigue; a
  chunk of ocean without attributes is deep throughout, `geom/mh2o.js`)
  give a blocked swim surface (`SWIM | BLOCKED`), so no route crosses open
  sea while swims along a coast and across shallow water stay.
- **Routes** (`tools/lib/nav/path.js`, API in its header; `move.js` the
  profiles): `snap` picks the surface for a map point (without a height, a
  point over an indoor floor takes that floor or one level with it beside
  it: an innkeeper behind a counter gets the inn's floor, not its roof or
  the terrain under the city, never the storey below; then indoor floors
  before terrain, never a ledge one only falls onto), `route` minimises time for a
  character (run, swim, mounts, Travel Form, Ghost Wolf, Cheetah, indoor
  rules, slope, fall and lift costs) with a direct search for near ends and
  the per-tile graph otherwise, then smooths the path; `los` tests a
  straight walkable line. `nav path` prints one route.
- **Packing for the in-game engine** (`forge nav pack`, `rust/crates/forge-nav/src/pack` (first `tools/lib/nav/pack.js`),
  rules in its header): the grid as Polestar's walking maps (format 2,
  grown from Shortest Path Forever's walking-map format: his baker's HPA*
  and encodings, ported), which the router in `Polestar_Nav` (started from
  his engine) routes on. Each SPF cell (128 per tile by default, 4.17
  yd) holds the connected pieces of our surfaces in its columns (base plus
  floors; a wall inside a cell keeps its sides apart); a step between cells
  is open only where one of our links crosses it, so walls and cliffs close
  it; falls and lifts stay out (lifts are his transports), and so do
  climbs (60-80°, one way up). Faces are held back: steep links (50-60°)
  and terrain links inside a run of triangles over 50° (Forever's client
  slides off them) rising more than a jump, or on ground steeper than 50°
  measured 8 yd across. His steps are two-way and cost
  their flat length, so a face packed as steps was a straight line up it
  (Fitz's report: the Raptor Horns slope in the Barrens, 61.66,35.46 to
  61.00,33.70, where the columns and cells averaged 51-56° triangles to
  under 50°). A face link is opened again only when it is the only way
  between two parts of the map (union-find over every other join, then the
  face links gentlest first), so nothing reachable before is lost and a
  face with a way round is walked round; closing them all cut off 84 guide
  goals. A cluster (one tile) border gets his entrances, one in every run
  of crossings between the same two regions (~38 crossings at 128 cells, a
  cell crossing straight and both ways diagonally, so about every 54 yd on
  open ground), and one more on every road crossing it with none of his
  within 8 yd: every walk across a border goes through an entrance, and
  where the border crossed Ratchet's north-east road 35 yd from the main
  road with the one entrance on the main road, walks left the road along
  the border (Fitz's report, 2026-10-16). A run of dry crossings (ground
  on both sides, no swim surface) that no entrance crosses dry gets one
  too: land and the water it wades into are one region, so his entrance
  can fall in the water beside a beach or a pier's root, and walks from
  Auberdine to its boats swam 200 yd across the bay to the pier because
  the beach crossed the tile border x = 6400 with no dry entrance
  (Fitz's report, 2026-10-17). An intra-cluster edge is pruned only for a two-hop path whose
  hops are both shorter (gen_nav.py's 2% rule let two entrances a few yards
  apart at the end of a long walk prune each other's edge, cutting a region
  in two; it cut 14 guide goals off with faces held back, Thunder Bluff's
  among them). A route down a face goes round as well. Every surface
  carries a ground class byte (normal, road, gentle slope, steep slope,
  indoor, indoor city, plus an Alliance and a Horde hub bit): the steepest
  terrain triangle under it (grid format 4's tslope) against the slope
  bands, the indoor flag (indoor city where the chunk's area or the zone
  map around it is a capital, AreaTable `Flags_0 & 0x100`), the roads layer
  and the hubs layer (`forge nav layers`, a hub bit on every cell a hub disk
  touches); `Routing/Costs.lua` (mirrored in `tools/lib/nav/costs.js`)
  prices a step by it, per faction, and every graph edge carries its cost
  for Alliance, Horde and no profile and its yards. `chokepoints.js` adds `Chokepoints.lua`
  (`PolestarNavChokepoints[map]`: lift landings, bridges, gates at passages,
  tunnels, cave and building mouths, passes, each named by its AreaTable
  area) for the journey's named walk steps; a passage whose gate is the ground
  under a bridge's deck over water is named a bridge (`pack/chokepoints.rs`
  under_bridge: the Southfury River's road crossing).
- **Leffe's navigation maps in game** (`forge nav pack --leffe <dir>`, `pack/leffe.rs`, maps format 5): the
  walking maps taken from Leffe's navigation maps (format 4, private, never shipped as files) instead of our grid.
  His grid, height, floor and class fields already are the in-game encodings and pass through (the steps his flags
  leave open past the walkable slope, which his reader closes, are closed), but for the class's two hub bits, which are
  ours (#3830: every cell a disk of the ground layers' `hubs.json` touches, as our grid's maps mark them, so the walk
  keeps out of the towns `hubs.json` lists, Forever's own among them, and of no other; the entrance edges inside a
  cluster whose bits change are priced again for the Alliance and Horde profiles by what the change adds to or takes
  off their walk; PACK.json's `hubBits`); his zones too. His entrance graph is
  re-encoded as the graph field (an entrance on one of his refined ports becomes the surface owning it; an entrance
  keeps its 63 cheapest edges; an edge may be one way: an entrance lists only the edges it can walk; an edge's yards
  are his profile-free way's, as our grid's maps take theirs: he keeps a cost and a yards for each profile, and the
  walk search stops a way past 8 times the straight line plus 2,000 yd of these yards). His motion
  stream reduces, at 4.17 yd cells, to steps inside one surface, steps his cells make, and his jumps, drops and
  climbs, each to the same or a neighbouring cell: those inside a cluster are the new `arc` field (one-way moves
  between the surfaces owning their ends, once per pair), those across a border are already his graph's. Each of his
  surfaces takes the named WMOAreaTable row of our grid's surface in its cell nearest in height (within 6 yd), so the
  Undercity's floor names carry over; the chokepoints stay ours. The router steps along an arc like a grid step of its
  length, and a search out of a goal steps along them backwards (`Routing/Path.lua` search, `PathGrid.lua`
  decodeArcs). `--leffe-maps` picks the maps taken from his; the rest stay the grid's, byte for byte.
  About a fifth of his floors no walk can use (no step or link out, none in, no jump or entrance at them, not on a
  cluster border): they are dropped and the nodes after them renumbered (floor, class, area, arc and graph
  fields alike). Each continent of his ships its map parts in a load-on-demand addon beside Polestar_Nav
  (`Polestar_Nav_EK`, `Polestar_Nav_Kalimdor`; its metadata, with `part = "<addon>"`, stays in Polestar_Nav), which
  `PathGrid.lua` loads the first time a search needs that map, never in combat (`EnsurePart`; a part that fails
  to load drops its map: the straight arrow there). Its blocks are the zlib bytes themselves in the string
  literals (`blocks = "zlib"`; only `\0 \n \r ^Z " \` escaped), a quarter less than base64 on disk and in memory;
  `--literals base64` keeps base64. A session on one continent holds Polestar_Nav and that continent's part:
  Polestar searches and measures walks only on the player's continent and on continents already in memory
  (`Nav/Walk.lua` canSearch, `Path.Resident`), so a journey to the other continent keeps the planner's straight
  estimate for the walks there (their danger unweighed, `Nav/Danger.lua`) until the player arrives and that part loads
  with the first search there.
  The 70532 maps are imported in regions (`tools/lib/nav/import-regions.js`; `addon/Polestar_Nav/CREDITS.md`,
  "Reproducing the regional 70532 import"): the continent keeps its routing graph and a directory of pages, and
  each eight-by-four-tile sector's coarse floors and fine local geometry are regions of their own. A region is one
  string in its continent's part (`Region<map>_<row>_<col>.lua` in `Polestar_Nav_EK`/`_Kalimdor`, Zephras Isle's
  in `Polestar_Nav/Nav`), loaded with the part and not decoded: `d.regions[id] = "<fields>:<pages>"`. The first
  page a walk needs from a region unpacks all of it into the map's page tables and drops the string (`PathGrid.lua`
  loadRegion/unpackRegion: the same page strings and block lists, byte for byte; never in combat; 0.2 ms a region
  at the median, 3 ms the largest, in Lua 5.1). 0.4.2 shipped each region as an addon of its own (127
  `Polestar_Nav_R*` folders, loaded on demand one by one); 0.4.2.1 put them back in the three folders (#3396). The
  cost is every region's compressed string held from the part's load: Polestar_Nav and the part read 29,583 KiB
  (Eastern Kingdoms) and 38,285 KiB (Kalimdor) in Lua 5.1 after loading, against 10,983 and 13,078 with the regions
  in their own addons, and the part's one load takes about 0.1 s more. A walk over the whole continent holds what
  0.4.2 held (about 30 and 39 MB): each region's string goes once its pages are out.
  Where our grid joins two places players walk between and his maps do not (`pack/joins.rs`, the pairs of
  `pack/joins.json`: caves and mines his maps cut off from their mouths, Felwood's road, the top of Brill's zeppelin
  tower, Darkcloud Pinnacle's rope bridges), our grid's way goes in: his surface where he has one near the way's
  height, else a floor of ours after the cell's floors, an arc for each step he lacks inside a cluster, an entrance
  each side and an edge across a cluster border, edges from each entrance of a changed cluster to those it then
  reaches for less where the cluster's edges do not already lead there for no more (an entrance's edges across a
  border always stay), and one component for the components joined (docs/forge/nav.md, "Grid joins"). A way with a
  fall that hurts (over 14.57 yd) that his maps lack goes in only where his maps make no other way between its ends.
  The router gives up on a walk past 8 times the straight line plus 2000 yd (`Path.lua` DETOUR): a start on
  ground his maps join to the world only far away no longer searches most of a continent.
  Three rules ported from Shortest Path Forever v1.33.0: the ground rule on in the capitals only (the default,
  `--ground cities`; everywhere with `--ground reached`), the other two off until measured on the walking-map judges
  (`forge nav pack --ledges on --spawns on`). Only ground a player can reach stays (`pack/reach.rs`): a walk
  from every fixed place (flight masters, inns, boat, zeppelin, tram and lift landings, portal ends, the travel
  chains' nodes, each on its surface nearest its height within 5 yd) over steps, links, arcs, ledge drops and the
  graph's kept edges, one way where they are; every surface it never reaches is dropped (a floor), left without a
  surface (a base cell) or loses its entrance, so a start or goal without a height never stands on a statue's top
  or a sealed room (Stormwind's Valley of Heroes: its statue bases were all a start between the street's cells
  could stand on; to be checked on the regenerated maps). Our grid's ledge drops come in as one-way arcs (`pack/drops.rs`, Shortest Path Forever v1.31's
  rule on our grid's falls): 2 to 14.57 yd down into the cell beside a ledge, where his maps lack the walk.
  The maps also carry the heights of the NPC and quest object spawns that stand where floors overlap
  (`pack/spawns.rs`, his v1.30 rule: the `spawn` field), and a goal without a height within 8 yd of one is walked
  to on that spawn's floor first (`Path.lua` spawnHeight): the NPC in the cellar, not the street over it.

## Tests

Layers, stubs, helpers and the tests that need local data: [tests/README.md](../tests/README.md).

`npm test` = `node --test "tests/**/*.test.js"`. Lua runs under real `lua5.1` through
`tests/helpers/lua.js`, which loads `tests/lua/wow_stub.lua` and then the
addon files listed by the TOC/XML manifests. Extend the stub per module in
`tests/lua/stub_<module>.lua`; `wow_stub.lua` holds only the generic client
pieces every module shares. Keep tests deterministic and behavioural.

Performance is tested, not assumed. `tests/perf.test.js` loads the whole addon
with every module on and the local data packs, and holds these budgets of addon
CPU time (event handlers, message listeners, OnUpdate scripts, timers): a
`accept`/`turnin` also carry the quest frame's rewards when it shows any:
`items` and `choices` (item ids, `GetQuestItemInfo`) and `rewardMoney`.

Finds (`Finds.lua`), for what the client tables cannot give the Codex:

- `rare {npc, npcName, cls, npcLvl, src, map, x, y, inst}`: a unit whose
  `UnitClassification` is `rare`, `rareelite` or `worldboss` (`src`
  `nameplate`, `target` or `mouseover`, the player's position), or the
  creature behind a vignette (`src` `vignette`, the vignette's position, `cls`
  only when the unit was seen). Once per npc per 50 yards per session.
- `treasure {object, objName, src, map, x, y}`: the game object behind a
  vignette, de-duplicated the same way.
- `slain {npc, npcName, cls, npcLvl, map, x, y, inst, diff, denied?}`: a
  creature the player or pet killed (`PARTY_KILL`), or whose corpse the
  player looted; `denied` when `CanLootUnit` a second later says it has loot
  the player may not take (tapped, round-robin).
- `drop {npc|object, npcName, items: [ { item, n, q? } ], gather?, inst,
  diff, map, x, y}`: one loot window per source (`GetLootSourceInfo`, else
  the dead target), each corpse or object once per session; `q` marks quest
  items, `gather` (`herb`, `mine`, `skin`) a window a gathering cast opened.
  Fishing is left out.
- `enter {inst, instName, instType, diff, map, x, y}`: zoning into a dungeon
  or raid (`GetInstanceInfo`), with the last outdoor position (taken at
  `PLAYER_LEAVING_WORLD`) as the entrance.
- `encounter {enc, encName, diff, size, ok, inst, npcs, map, x, y}`:
  `ENCOUNTER_END`; `npcs` are the bosses its `encounterUnitStatus` lists,
  else the creatures that died since `ENCOUNTER_START`.

`data build` reads every session's finds together, so counts merge across
sessions (`tools/lib/data/recordings.js`, `createFinds`):

- npc `rank` from the latest classification (`rare` 4, `rareelite` 2,
  `elite` 1, `worldboss` 3, `normal` 0); levels widen `level`/`levelMax` to
  what was seen; rares and vignette creatures get the `rare` role.
- Drop chance (items `drops`, percent, two decimals) = windows holding the
  item / kills of the npc (`slain` without `denied`, never fewer than its
  windows); for objects, windows holding it / windows opened. From 10 kills
  or opens up it replaces pfQuest's or QuestieDB's chance, below that it only
  fills a missing or unknown (`null`) one; `seen` keeps `{ n, of }` either way. Skinning windows
  are no drops.
- An object whose window held a non-quest item, or seen behind a vignette,
  gets the `chest` role; gathering windows give `herb` or `mine`.
- Sighting and opening positions join the entity's spawns: a map without
  spawns gets them as `"l"`, a live-frame map takes them in, and so does an
  Era map whose frame Forever kept (`meta.liveFrameMaps`). Kill positions
  only fill a map without spawns.
- `inst` adds to `instances`; encounter bosses get `encounter`; entries and
  encounters fill `instances.json` (entrances clustered within 1.5 map
  percent, the most used first; encounters with their bosses and wins).
- Quest `rewards` from the frames, a turn-in's over an accept's.

`meta.counts` gives `recordedKills`, `recordedLoots`, `recordedSightings`,
`recordedDropChances`, `recordedTreasures`, `recordedInstances` and
`recordedEncounters`.
burst of 50 `QUEST_LOG_UPDATE` and 50 `BAG_UPDATE` in one frame under 4 ms, a
walking frame under 1 ms, `SetGuide` and every step change of a leveling
guide under 8 ms (with what they schedule), and a gathering guide played to
the end in under 15 s. When one fails, `node tests/helpers/profile.js
<guide> [race] [class] --packs [--sample=1000]` plays a guide with every
handler timed by module (`tests/lua/profile.lua`) and, with `--sample`, a
stack sampler for the functions and lines that cost the time.
