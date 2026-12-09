# Pathing quality checks

Polestar's in-game walking routes, route lines, transport timetables and
travel prompts build on [Shortest Path Forever](https://github.com/cjber/shortest-path-forever)
by Cillian Berragan (GPL-3.0-or-later, used with his permission; see
`addon/Polestar_Nav/CREDITS.md`). Before integrating it, every problem
reported against it was gathered (its CurseForge comments, its GitHub issues
and pull requests #1 to #143, and its changelog up to v1.15.0, the version
`addon/Polestar_Nav` carries) so that Polestar does not inherit them. This
file lists the ones that touch what Polestar uses, the check Polestar holds
itself to, and where that check lives. Test names cite these ids ("C5",
"K3", "row 7"); keep them stable.

"Upstream" is the problem's state in Shortest Path Forever. "Polestar" says
where the check is enforced: a test file, an in-game check (see the end), or
why it does not apply.

## Reported problems (rows 1-16)

| # | Problem | Upstream | Polestar |
|---|---|---|---|
| 1 | Replanning a walk measured at zero cost raised "Division by zero" | Fixed 1.15.0 (#139) | Zero-length legs keep every time finite (K7): `rust/crates/forge-addontest/tests/addontest/ui-journey.rs`, `rust/crates/forge-addontest/tests/addontest/nav-spf.rs` |
| 2 | Flights planned through flight points the character does not know (Everlook, Bloodvenom Post from Moonglade) | Fixed 1.15.0 | No flight leg lands at or connects through an unknown node; walking to one is fine: `rust/crates/forge-addontest/tests/addontest/travel-transit.rs` |
| 3 | A learned flight point (Camp Taurajo) not counted as known | Manual toggle added 1.14.0; detection unclear | The known set is read again for every plan, and the world map's flight points add the ones learnt while Polestar was not running on every loading screen (#1308): `rust/crates/forge-addontest/tests/addontest/travel-transit.rs`; in game, see below |
| 4 | The journey tracker overlapped the quest tracker | Fixed 1.15.0 (#142) | Not taken: Polestar's journey lives in its own guide window |
| 5 | The tracker's title stayed on screen with nothing tracked | Fixed 1.15.0 | The journey panel leaves nothing on screen without a route: `rust/crates/forge-addontest/tests/addontest/ui-journey.rs` |
| 6 | Crashes or blocked actions with a game controller (`SetPreferredGamepadInteractTarget()`), also with other addons | **Open** upstream, cause unknown | No protected calls or secure frame changes in combat (`rust/crates/forge-addontest/tests/addontest/nav-prompts.rs`); in game, see below |
| 7 | TomTom waypoints ignored; `/way` missing; then Remove all not hooked, the corpse arrow replacing the journey, `/reload` out of step, a disabled TomTom counted as installed | Fixed 1.15.0 | `rust/crates/forge-addontest/tests/addontest/nav-journey.rs` |
| 8 | Shift-click on a map pin planned a journey instead of linking it into an open chat box | Fixed 1.14.1 (#136) | `rust/crates/forge-addontest/tests/addontest/nav-journey.rs` |
| 9 | Map icons swallowed the click, so nothing could be planned onto one | Fixed 1.14.0 (Alt-click) | Alt-click plans over icons and leaves their own clicks alone: `rust/crates/forge-addontest/tests/addontest/nav-journey.rs` |
| 10 | A flight point that does not exist (Powderfuse Port) | Fixed 1.7.0 (data) | Not taken: Polestar's flight network comes from its own `travel build` |
| 11 | The Hearthstone used too eagerly; skipping it did not stick | Fixed 1.7.0, 1.14.0 | A skipped hearth, teleport, flight or ride stays out of the plans for that target: `rust/crates/forge-addontest/tests/addontest/travel-transit.rs`, `rust/crates/forge-addontest/tests/addontest/nav-prompts.rs` |
| 12 | A long walk chosen over new boats | Changed 1.8.0 (#86) | Polestar's planner costs every leg in seconds, the timetabled waits included, and takes the fastest: `rust/crates/forge-addontest/tests/addontest/travel.rs` ("crosses continents by boat"), `rust/crates/forge-addontest/tests/addontest/travel-transit.rs` |
| 13 | Moving the tracker and compass | Done 1.8.0 | Not taken (no compass; the guide window already moves) |
| 14 | The compass hard to read over bright ground | Background added 1.15.0 | Not taken |
| 15 | A stop pin without its step text | Added 1.15.0 | Polestar's route stops carry their caption in the tooltip |
| 16 | Requests: UI scale, metres, hide the journey or the arrow | Added 1.12-1.14 | Metres follow Polestar's distance option: `rust/crates/forge-addontest/tests/addontest/ui-journey.rs`; the journey and the route lines each have a switch |

## Bugs from his changelog (C1-C17)

| # | Bug | Upstream | Polestar |
|---|---|---|---|
| C1 | An arrow update queued before a cancel read a cleared path | Fixed 1.4.7 (#73) | Cancelling or replacing guidance between queued updates revives nothing: `rust/crates/forge-addontest/tests/addontest/nav-prompts.rs`, `rust/crates/forge-addontest/tests/addontest/nav-spf.rs` |
| C2 | A cancelled search read cleared walking batches | Fixed 1.12.1 (#125) | A cancelled search never calls back: `rust/crates/forge-addontest/tests/addontest/nav-spf.rs`, `rust/crates/forge-addontest/tests/addontest/nav-maps.rs` |
| C3 | Opening the world map from addon code tainted it: no map in combat, quest pins lost until a reload | Fixed 1.8.0 (#92) | `Compat.OpenWorldMap` only, never in combat, and a lint rejecting any other opener: `rust/crates/forge-addontest/tests/addontest/compat.rs` |
| C4 | Map and minimap pins refreshed in combat | Fixed 1.4.6 (#71) | The route lines are Polestar's own frame on the map's canvas (nothing is acquired from the map), so they redraw and turn off in combat as out of it: `rust/crates/forge-addontest/tests/addontest/nav-route-lines.rs` |
| C5 | Errors when the position or facing could not be read | Fixed 1.2.0 (#21), 1.15.0 | `Compat.GetPlayerUnitPosition()` is the one reader; unreadable values hide or skip with no error: `rust/crates/forge-addontest/tests/addontest/nav-prompts.rs`, `rust/crates/forge-addontest/tests/addontest/nav-route-lines.rs`, `tests/nav-transit.test.js` |
| C6 | Stormwind walks started on the canal bed below the street and doubled back | Fixed 1.2.0 (#29, #41) | Stormwind's flight master to the Mage Quarter never reverses on a level street: `rust/crates/forge-addontest/tests/addontest/nav-maps.rs` |
| C7 | Walks to a boat crossed the water at Auberdine | Fixed 1.11.1 (#120) | Polestar walks to its own dock points (`travel build`); in game, see below |
| C8 | Walks to a zeppelin ended on the ground below the tower | Fixed 1.2.0 | Polestar walks to its own dock points; in game, see below |
| C9 | Tram steps said "Walk to Unknown"; flight steps showed a wait; untimed boats said nothing useful | Fixed 1.2.0, #43 | The walk to the tram reads "Walk to the Deeprun Tram" ("Ride to the Deeprun Tram" with the riding skill); flights carry no wait; an untimed loop shows the expected wait as "about": `tests/nav-transit.test.js`, `rust/crates/forge-addontest/tests/addontest/travel-transit.rs`, `rust/crates/forge-addontest/tests/addontest/ui-journey.rs` |
| C10 | A dock tooltip errored on an empty departure group | Fixed 1.5.0 | Not taken (no dock tooltips) |
| C11 | A route asked for while a ghost errored | Fixed 1.3.0 | Ghost routes walk only, with no error: `rust/crates/forge-addontest/tests/addontest/nav-journey.rs`, `rust/crates/forge-addontest/tests/addontest/travel-transit.rs` |
| C12 | A pooled texture kept another icon's texture coordinates | Fixed 1.10.0 | Pooled lines reset theirs: `rust/crates/forge-addontest/tests/addontest/nav-route-lines.rs` |
| C13 | Clicks on the sea, a continent or the minimap's corner planned to nowhere, silently | Fixed 1.8.1, 1.8.2 | No zone under the click prints a message and plans nothing: `rust/crates/forge-addontest/tests/addontest/nav-journey.rs` |
| C14 | Nearby services: a missing or unreadable database looked like "nothing here" | Fixed 1.8.2 (#96) | Each Codex failure has its own message: `rust/crates/forge-addontest/tests/addontest/nav-journey.rs` |
| C15 | The other faction's boats and zeppelins still planned | Fixed 1.6.0 | Never planned: `rust/crates/forge-addontest/tests/addontest/travel-transit.rs` |
| C16 | A speed change rebuilt the whole route graph in one frame | Fixed (#102) | Polestar's planner costs legs during each search, with the speed read for that plan, so a speed change rebuilds nothing; a plan is capped at 40 ms and 20,000 steps (`Nav/Travel.lua`, `MAX_MS`, `MAX_POPS`) |
| C17 | The walking maps loaded at once, at startup (~11 MB, ~64 ms of work) | Fixed 1.9.0, 1.10.0 (#110) | `Polestar_Nav` loads on demand, out of combat; searches are sliced over frames within `Path.budget` (3 ms at any frame rate, decodes included): `rust/crates/forge-addontest/tests/addontest/nav-maps.rs`; a missing or unloadable map file drops that map whole (no data: the straight arrow, never a Lua error), and without the client's decoder every map: `rust/crates/forge-addontest/tests/addontest/nav-load.rs`, `rust/crates/forge-addontest/tests/addontest/nav-e2e.rs`; load time and memory in game, see below |

Also noted while reading v1.15.0, none reported by players:

- His search queue waits out combat, so the arrow keeps its last path during
  a fight (`Nav/Walk.lua` keeps it; nothing is searched in combat).
- His TomTom stand-in has four methods only; Polestar's answers any other
  method harmlessly (`rust/crates/forge-addontest/tests/addontest/nav-journey.rs`).
- His route-stroke bridging could wrap to the wrong point on a boat with more
  than two points (`UI/Strokes.lua:298`); Polestar's never does
  (`rust/crates/forge-addontest/tests/addontest/nav-route-lines.rs`).

## Found while integrating (H1-H6)

| # | Hazard | Polestar |
|---|---|---|
| H1 | Sharing an installed Shortest Path Forever's map tables: his engine trims and resets them while ours may be searching, which ends in a Lua error | Polestar always reads its own `PolestarPathData`: `rust/crates/forge-addontest/tests/addontest/nav-maps.rs` |
| H2 | Polestar's own "Show on map" (Dungeons) used the global world map opener that C3 describes | Fixed through `Compat.OpenWorldMap`: `rust/crates/forge-addontest/tests/addontest/compat.rs`, `rust/crates/forge-addontest/tests/addontest/ui-dungeons.rs` |
| H3 | Both addons installed, both guide at once: two arrows, two route lines, two journeys, two `/way` and TomTom answers, and its corpse run fought over | Polestar hands its target to Shortest Path Forever (`Nav/Handoff.lua`, `Nav.HandedOff()`): its own arrow, trail, route lines, journey steps, travel button, alerts, map clicks, TomTom stand-in, `/way`, mirrors and walking searches step aside, nothing is sent in combat or while dead, and a journey the player cleared or replaced is not sent again: `rust/crates/forge-addontest/tests/addontest/nav-handoff.rs`; in game, see below |
| H4 | The planner priced every walk but the one the arrow is on as a straight line x1.25, so it could land at a flight point whose walk crossed a ridge, and drew that walk straight over it (Fitz: a marker near Astranaar, the route via Sun Rock Retreat) | The walks into the target are measured by one reversed `Path.FindMany` per target (from the target's height) and priced by it; the route is planned once more when it lands and changes only if it goes another way (crossings and chain waypoints included); every later walk is searched once after the arrow's own and drawn and priced along its path; hand-made walks and the walk on from a guide `goto` stay straight: `rust/crates/forge-addontest/tests/addontest/nav-spf.rs` ("terrain", "crossings", "later walks", "review 1-10", "test gap"), `rust/crates/forge-addontest/tests/addontest/nav-e2e.rs` (Ashenvale 40,70; Ashenvale 35,75, where the ridge makes Splintertree Post's walk 1.38 x straight) |
| H5 | Handing off by default meant a player with both addons installed never saw Polestar guide; and with the hand-off off, a journey the player started in Shortest Path Forever ran beside Polestar's arrow, both guiding at once | The hand-off is an option, off by default ("Hand guiding to Shortest Path Forever"): Polestar guides, and steps aside exactly as when handing off while Shortest Path Forever runs a journey that is not Polestar's (`Active()` and no `CurrentStop("Polestar")`), guiding again when it ends; its API is never called in combat (the news waits for its end), and without `Subscribe` Nav's tick asks: `rust/crates/forge-addontest/tests/addontest/nav-handoff.rs` ("a fresh profile", "a journey the player starts", "without Subscribe (minor 0) his journey"); in game, see below |
| H6 | A walk that must cross or end inside the other faction's town (a quest target in Southshore for a Horde character) gave no word of it | The router prices those towns x20 for the player's faction (`Compat.GetPlayerFaction`, opts.profile), so walks go round them; a walk whose path still enters one (`Find`'s `job.hubs`, each town with its area id) reads "Hostile town: <name>" under its journey step, the name in the client's language, and the arrow says it once as that walk starts: `rust/crates/forge-addontest/tests/addontest/nav-spf.rs` ("profile", "hostile towns"), `rust/crates/forge-addontest/tests/addontest/nav-maps.rs` ("Southshore"), `rust/crates/forge-addontest/tests/addontest/ui-journey.rs` ("hostile town"); in game, see below |

## Chokepoint steps (K1-K8)

A walk is split into named, timed steps at the places it passes (lifts,
crossings, approach chains, guide gotos; gates, bridges, caves, passes and
lift landings from Polestar_Nav's `Chokepoints.lua`).

| # | Check | Polestar |
|---|---|---|
| K1 | Every step has a name; without a subzone, the kind and the zone ("the bridge in Loch Modan"), never "Unknown" | `rust/crates/forge-addontest/tests/addontest/nav-spf.rs`, `rust/crates/forge-addontest/tests/addontest/ui-journey.rs`, `rust/crates/forge-addontest/tests/addontest/nav-e2e.rs` (a cave step from the shipped `Chokepoints.lua`), `rust/crates/forge-nav/tests/pack` (the nav-pack golden) |
| K2 | The walk is split once per plan, never per frame: ten position updates along a leg change only the times | `rust/crates/forge-addontest/tests/addontest/nav-spf.rs`, `rust/crates/forge-addontest/tests/addontest/ui-journey.rs` |
| K3 | A lift says "average wait M:SS" until a ride has timed it, then "leaves in M:SS"; walks, gates, bridges, caves and passes carry no wait | `rust/crates/forge-addontest/tests/addontest/nav-spf.rs`, `tests/nav-transit.test.js`, `rust/crates/forge-addontest/tests/addontest/ui-journey.rs` |
| K4 | A lift's top or bottom comes from the path's direction, not the player's height | `rust/crates/forge-addontest/tests/addontest/nav-spf.rs` |
| K5 | A chokepoint snaps to the nearest point on the path and splits only there, so no leg runs out and back | `rust/crates/forge-addontest/tests/addontest/nav-spf.rs` |
| K6 | The steps of a split walk add up exactly to the walk's time | `rust/crates/forge-addontest/tests/addontest/nav-spf.rs` |
| K7 | Legs under a few yards are merged or dropped; every time stays finite | `rust/crates/forge-addontest/tests/addontest/nav-spf.rs`, `rust/crates/forge-addontest/tests/addontest/nav-route-lines.rs`, `rust/crates/forge-addontest/tests/addontest/ui-journey.rs` |
| K8 | A hand-made chain node or guide goto at the same spot keeps its own caption | `rust/crates/forge-addontest/tests/addontest/nav-spf.rs`, `rust/crates/forge-addontest/tests/addontest/nav-route-lines.rs` |

## Floors (Z1-Z6)

A walk searched without a height ends on whichever floor the engine picks
under the target: measured over our guides, 435 of 2,325 NPC and object
goals in stacked places (18%) ended on the wrong floor, Andron Gant in the
Undercity's Rogues' Quarter on the street 100 yards above him. Guide goals
now carry their NPC's or object's spawn height (CMaNGOS classic-db, which
matches the walking maps' floors for 99.1% of them).

| # | Check | Polestar |
|---|---|---|
| Z1 | A guide goal at an NPC or object is searched with its height and ends on its floor; a point set by hand has no height | `rust/crates/forge-addontest/tests/addontest/engine-heights.rs`, `rust/crates/forge-addontest/tests/addontest/nav-spf.rs`, `rust/crates/forge-addontest/tests/addontest/nav-e2e.rs` |
| Z2 | A search with the height that fails, or whose path ends more than 30 yards above or below it, is asked once more without it, and that answer stands | `rust/crates/forge-addontest/tests/addontest/nav-spf.rs` |
| Z3 | Only a goal whose point stands for an NPC or object gets a height, from a spawn of that NPC or object on the same map within 15 yards; gotos, collect spots, exploration, smart targets and spawn places elsewhere get none | `rust/crates/forge-guide/tests/guide/dsl_heights.rs`, `rust/crates/forge-addontest/tests/addontest/engine-heights.rs` |
| Z4 | A floor the walking maps cannot reach from its own door gets a guide `goto` at that door before every goal there (the arrow is straight from a reached goto, past goals at the target's own spot): the druids' building of the Cenarion Enclave (#1338). The straight line holds only while the player is no more than 100 yards farther from the target than the goto is: one who left the way in after reaching it is walked there again, by the approach chain where there is one (the Sapphires of Aku'Mai in the Blackfathom tunnels, `blackfathom-sunken-ruins`) | `tests/guides-floors.test.js`, `rust/crates/forge-addontest/tests/addontest/nav-spf.rs`, `rust/crates/forge-addontest/tests/addontest/nav-e2e.rs` |
| Z5 | A goal (or start) with a height whose own cell holds only surfaces joined to nothing (a bar, a counter, a stair's piece a few yards above the floor) settles on the surface nearest its height within a few cells that walks to the rest of the map, before its tries run out: Gwenna Firebrew in the Stonefire Tavern, Nissa Firestone, Connor Rivers (0.4.1, the city sweep) | `rust/crates/forge-addontest/tests/addontest/nav-reported.rs` |
| Z6 | Every guide goal with a height in the six capitals is walked to on its floor from its city's flight master (or Darnassus' portal from Rut'theran): a walk that fails, ends on another floor, or whose goal stands on a node more than 9 yards across or 4 yards above or below it fails the check, unless the test lists it as known (that list only shrinks). Zilzibin Drumlore's house in Orgrimmar's Drag (#4146) and Gretta Finespindle's shop in Ironforge's Great Forge (#4133) are grid joins now (steps along the way players walk in), with six more NPCs the check found in Stormwind and Orgrimmar (Ol' Emma, Elling Trias, Karolek, Thuwd, Nogg, Rilli Greasygob) | `tests/nav-goal-floors.test.js` (`tools/lib/nav/eval/goalfloors.js`), `rust/crates/forge-addontest/tests/addontest/nav-reported.rs` |

Known gaps in the walking maps (for the next grid build; until then the
goto of Z4 stands in):

- **Darnassus, the Cenarion Enclave's druids' building (#1338).** The
  ground floor (about z 1326) is reached through the door on its south side
  (35.8,11.6), but no link climbs from it to Mathrengyl Bearwalker's floor
  (z 1340), and Arch Druid Fandral Staghelm's floor at the top (z 1367) is
  not on the maps at all. Mathrengyl's floor is joined only to a ledge
  outside its east wall (37.68,8.09, z 1338), through the wall, so every walk
  to him, even from the door or from Fandral, went round past the hunters'
  building to that ledge (152 yards from the door, 28 in a straight line).
  Found with the walking router run standalone (`nav eval`'s harness) from
  the doors players' recordings walk through, for every guide target in the
  six capitals.
- **Ironforge, Thom Filch (32.18,44.50, z 399.1).** Grid-joined from the
  flight master in 0.4.1, one way: our grid walks down to his floor but not
  back up, so a walk out from him is not found. In game: how do players
  leave his floor?
- **Orgrimmar, the Darkbriar Lodge's upper floor (z 59.1).** Neither map
  has a floor at that height that joins the city. Its lower floor (Ur'kyo,
  Vehena, Uthel'nay, z 43-44) is joined since 0.4.5, by the step players
  take up from the Valley of Spirits (`sweep-orgrimmar-zayus-5`).
- **Wetlands, Hervdana Saegrund (#2331).** Grid-joined in 0.4.1; the way
  down from her ledge is our grid's, a 15-yard drop. In game: is that the
  way players come down?

## In game

What tests cannot prove, checked in the client before a release:

1. **Controller and taint (row 6):** Gamepad interface style and
   `/console taintLog 1`; follow a route through the arrow, the travel
   button, map clicks and a fight; no `ADDON_ACTION_BLOCKED` naming
   Polestar, with the Blizzard waypoint option on and off.
2. **Flight points (row 3):** learn a new one (Camp Taurajo), `/reload`, and
   the next route may use it.
3. **Docks (C7, C8):** the walk to Auberdine's boats stays on land; the walks
   to Grom'gol's, Tirisfal's and Orgrimmar's zeppelins end on the tower's
   platform.
4. **Loading (C17):** `Polestar_Nav` loads after login without a hitch;
   note its memory with `/run UpdateAddOnMemoryUsage() print(GetAddOnMemoryUsage("Polestar_Nav"))`
   (about 34,000 KB, in Stormwind and in Teldrassil alike).
5. **Hand-off and yield (H3, H5):** with Shortest Path Forever installed and
   a fresh profile, Polestar's arrow guides. Start a journey in Shortest Path
   Forever (its map click): Polestar's arrow, lines and journey step aside
   until it arrives or is cleared, then come back; a fight meanwhile calls
   nothing. Turn on "Hand guiding to Shortest Path Forever" and follow a few
   guide steps (a pick-up, a kill area, a hand-in across a boat): only its
   arrow, line and journey show; the kill area stays held while you work it;
   clearing its journey sticks until the step changes; a fight and a death
   send nothing; a goal it finds no way to (its tracker: "No way there from
   here.") brings Polestar's arrow back; the option off brings Polestar's
   arrow back.
6. **Hostile towns (H6):** a Horde character guided to a goal inside
   Southshore (or an Alliance one to Tarren Mill): the journey's walk reads
   "Hostile town: Southshore", the arrow says it once as the walk starts, and
   walks elsewhere go round the other faction's towns. On a non-English
   client (German: "Süderstade") the warning names the town in that
   language, the client's own name for its area.
