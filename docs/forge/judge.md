# The judge

The judge checks a set of guides the way a player would meet them. It
answers three questions about a leveling chain:

- Can a player actually do every line as written, with nothing given for free?
- Where does the route waste time: quests walked past, trips back to a place
  the player just left, long detours to a trainer?
- Did a change make things worse than v1 (the shipped guides) somewhere?

It lives in the `forge-judge` crate (`rust/crates/forge-judge`) and runs as
`forge judge`. `forge build` runs it as its last stage (`report`) on every
written start. See [FORGE.md](../FORGE.md) for the whole pipeline,
[writer.md](writer.md) for how the guides it judges are written, and
[model.md](model.md) for the simulator that supplies the levels and hours.

All hours in this page are **model hours**: time as the simulator prices it,
not a stopwatch on a real character.

## The pieces

| Piece | Module | What it does | Command |
|---|---|---|---|
| Engine replay | `engine` | A headless copy of the addon's step selection and done rules | none (library, seed tests, tests) |
| Honest playtest | `honest` | Plays compiled guides from their lines and the data only; rules R1-R10 | `forge judge` |
| Walk | `walk`, `levels` | The chain's goals in the order played, with level and time per goal | `forge judge` |
| Passed by | `passedby` | Quests the walk goes past while they are open, and does not take | `forge judge` |
| Avoidable returns | `returns` | Trips back to an area for work that could have been done last time | `forge judge` |
| Guide-text metrics | `guidetext` | Route-quality numbers read off the guide text | none (library, tests) |
| Seed tests | `seed` | Checks written from player reports, run on any guides folder | `forge judge seed-tests` |
| Report | `report` | v1 against the written guides, per start | `forge judge report` |
| Route check | `check` | The route gate: every broken rule of the written guides, one line each | `forge judge check` |
| Sim cases | `cases` | Reported route problems as properties of a route's action list | none (library, tests) |

The library builds without the file system too (`--no-default-features`, for
the browser planner); the `native` feature adds the folder readers and the CLI.

## Engine replay

`engine` is a line-by-line copy of the addon's `Core/Engine.lua` rules for
which step is current and when a goal is done:

- `only` (class, race, faction; `!x` excludes) and `when` decide which steps apply.
- Each verb has its done rule. `optional` and `note` goals never hold a step.
- Unavailable quests are marked (closed, prerequisite never coming, level gates),
  `along` steps are passed over and listed under later steps, `skipto` jumps.
- When a guide ends, `next` hands over: the one option, else the recommended one.

`Replay` plays a character through the guides against a lenient stub world:
any quest can be taken, objectives finish when acted on, items come from
nowhere. Each loop it completes the first open goal that is not optional. A goal
that stays open after the act is ticked if it is manual; otherwise the play is
stuck there, and either stops or skips the step (`OnStuck::Stop` / `Skip`).
The clock runs like the addon's test stub (0.6 s per act), so goals finish in
the same order as in a real Lua play.

The replay finds guides the addon cannot play at all (stuck goals, goals with
no location). Because the world is lenient, it does **not** find guides that are
merely wrong: that is what the honest playtest is for.

There is no command for the replay by itself. It runs inside the seed tests,
and its parity test against the real addon is `tests/engine_parity.rs`.

## Honest playtest

The honest playtest plays the compiled guides from their lines and the game's
data, with **nothing free**. The character gains a quest, an item, a flight path
or a place only through a line that gives it. Each rule a line breaks is a
finding. The line is then played as if it had worked, so one cause gives one
finding, not a cascade.

### Who plays

A chain starts at each guide that no `next` leads into and follows each guide's
first `next` option without a `when`. Each chain is played by a set of
*personas* (one race, faction and class): every race the first guide is for,
each playable class named by a `class` header or an `only` anywhere in the
chain, and one class the chain never names. Races named by guide headers
throughout the chain are sampled too, on each eligible faction for races
that can play both sides. The first guide's faction, race and class
restrictions still apply. With `--class` you pick from its eligible
classes instead. This includes class-specific work introduced by a later
guide, even when `--filter` reports only that later guide. A named or explicitly
requested class is sampled with a race and faction compatible with each guide
that admits it, within the first guide's restrictions.

Each guide's faction, race and class headers also apply when it is reached.
A character skips an incompatible guide completely: its lines supply no
quest state, travel or findings. This applies to fixed-persona playback too.

A run that dispatches no eligible character to any selected guide fails with
`nothing played`; playing only a compatible context guide does not count.
An empty pack or an unmatched guide filter reports that
no guides were selected. These errors apply in default and legacy mode;
valid runs keep reporting the number of selected guides and their findings.

### The rules

| Rule | Checks | Severity |
|---|---|---|
| R1 travel | A continent change needs a travel line (hearth, `die`, a boat/zeppelin `goto`). A zone change farther than 600 yd needs one too. `fly` needs both flight paths learnt and a flight master within 200 yd. `hearth` needs the inn you are bound at. Goals of an `along` step do not move the player. An `interact` with a portal ("Portal to ...", the Skyborne Portal to Stormwind) is travel: the next place is no walk from it. | fail |
| R2 accept | An item-started quest needs the item in the bags. The giver stands within 80 yd. | fail |
| R3 items | `collect` needs a source in the data within 400 yd (of any of its spots, for a goal searched over spots: a `loop` circuit's). Quest items drop only while a quest needs them. `use` needs the item in the bags. A turn-in gives the quest's reward items. | fail / warn |
| R4 NPCs | Givers and enders come from the data. A step titled with an NPC's name has a goal at that NPC. With several givers and no `npc`, none is 500 yd nearer. | fail |
| R5 turn-in | The quest is held, every objective is credited, and every extra step the quest needs (use an item, escort, buy, ...) has a line since the accept. | fail / warn |
| R6 gating | The data closes the quest to this race or class and no `only` gates the line (fail). An `only` on a quest the data opens to everyone (warn). | fail / warn |
| R7 numbers | Counts and quest levels in a goal or its tip match the data (`x10` for an objective of 8; "Kill 6" for 8). | fail / warn |
| R8 grinds | Two `level` gates in a row with no quest work between them. | fail |
| R9 quest log | The log holds at most 40 quests at every point (`LOG_MAX`: Forever's quest log, the addon's `Compat.GetLogCap` when the client does not say); the peak is reported. | fail |
| R10 loose ends | Every accept is turned in or abandoned later on the chain. | fail |

Default mode runs R1-R10. It merges equal findings across personas and chains,
plays each start's chain through the shared guides, and lets `buy` lines cover
buy steps. It also adds a far-walk check to R1: a plain `goto` into another zone
more than 4,000 yd away is a walk across zones, not a way in. A quest the chain
hands in on the spot (`turnin <id> direct`) never enters the log: R3 takes its
objective items as obtainable without it (from the guide's line when the data
names no source), and the hand-in gives its reward items.

`--legacy` uses the Node playtest's R1-R5 rules (`polestar playtest --honest`):
one row per persona, with the old rule quirks. The report uses legacy mode.
Both modes sample classes and header races from the whole chain and respect
each guide's headers, so finding counts can differ from earlier runs.

R5's extra steps come from a quest knowledge base when the checkout has one
(`data/local/kb/forever-kb.sqlite`). Without it, R5 checks objectives only.

### Reading a finding

```
<rule> <severity> <file>:<line> (<race> <class>) step <n> "<step title>": <reason>
  repair: <what to change>
```

That is the rule, severity, file and line, the persona, the step number and
title, why the line fails, and a suggested fix. With `--json`, each finding also
carries every persona that met it and, for R1, where the player stood, the
flight paths they knew and where they were bound. The writer's travel repair
reads those fields (see [writer.md](writer.md)).

## The walk, passed by and avoidable returns

The walk lists the chain's goals in the order a player meets them. The chain is
the race's first leveling guide, then each `next`. Each goal gets a level and a
time from the simulator's evaluator (`levels::SimLevels`), using the sim
folder's world and `params.json`. `--levels FILE` replays the levels from a
saved judge dump instead. With neither, the walk is skipped.

Both level sources honor `--to N`: stop before the first goal whose starting
level is at least N. The goal that reaches or crosses N remains in the walk.
A saved recording can cover more levels than requested; its end also limits
the walk if it runs out first. This cutoff applies to walk statistics and
findings, while the honest playtest still checks the whole selected chain.

`forge judge report`, `forge judge check` and `forge build`'s report price the
walk as the routes stage prices an order (`SimLevels::route`): the average route
profile on the sim folder's walk store, so a quest with no kill or escort work is
taken without first grinding to its level, items that drop from more than 20
kinds of mob come from the bags, and every placed line with no quest (a `goto`,
`getfp`, `sethome`, a vendor) is travelled to, so a written detour costs its
travel. The judge's own walk (`forge judge`) and the JS-parity tests keep the
gate's model (`SimLevels::new`).

A `level` line grinds to its fraction or XP as written: `level 18.6` is 60% of
the way through 18, `level 12+2500` is 2,500 XP into 12. The walk read them as
the level's start until c15, which shortened the clock on the routes' fractional
grinds (Horde Silverpine: the Sepulcher hearths at 54 minutes apart, a `hearth`
blocker, where the route had 79). The guides' order the routes are cut from
reads them the same way.

An `optional` goal the model would have to grind for (an optional accept above
the walk's level) is skipped, with the rest of its quest after a skipped accept:
the player takes an optional line when they can and walks on when they cannot.
c17's walk ground 12 hours in Orgrimmar at 52.9 to take Vehena's optional cloth
donations (quest level 60), which read as a Horde regression of about 0.7 h.

An `along` goal is done the way the addon plays it: when a later goal works the
same objective, or at the step its `until` label names. `forge judge report
--along-walked` walks to it where the step stands instead, as the old judge did.

**Passed by.** The walk is replayed on foot. Every straight leg between two
located goals on one continent is sampled every 50 yd. Flights, hearths, boats
and deaths are not walked. At each sample, every quest giver within 500 yd is
checked: can this character take the quest solo, right now, at this level, for
XP? A quest found that way is listed once, at the first pass, as either **never
done** or **done later at level N**. "Later" means the walk took it only after
going more than 1,000 yd away from that giver, or to another continent.

**Avoidable returns.** Areas come from the quest atlas: each quest goal sits in
the area of its giver, ender or objective camp. A visit to an area lasts until
the walk goes more than 400 yd from the area's camps. Each quest goal on a later
visit is judged against the state when the player last left: could it have been
done then? A hand-in is not avoidable when its objective was worked, or an item
it asks for bought (the Arcane Quickener at Chillwind Camp for the cauldrons),
elsewhere since. The counts:

- **avoidable returns**: later visits with at least one goal that could have
  been done on the last visit;
- **wasted trips**: returns where every quest goal could have been done before,
  and there is no service (trainer, vendor, inn, flight master) to justify the trip;
- **left behind**: quests open at a departure and never taken;
- **same mob**: the same mob camp worked on two visits when one would do.

## Guide-text metrics

`guidetext::score` reads a chain as a player follows it and gives the numbers
the old quality gate tracked. The key names are kept exactly, so old and new
results can be compared:

- **pingpong**: zone visits (`rawTransitions`, `substantialVisits`), short
  A→B→A hops (`shortABA`), returns to a zone within 3 levels
  (`returnsWithin3Levels`), `continentChanges`;
- **log**: quest-log size along the route, quests still in the log at the end;
- **missed**: quests not taken whose giver stands within 150 or 300 yd of a hub
  goal at a fitting level (`le150.eligible`, `le300.eligible`);
- **overlap**: quest pairs that share a mob or site but are worked on separate
  visits (`mergeableNow`);
- **bandSplit**: how the simulator's level bands split pairs that share a hub or mob.

It needs the simulator's run and its exported routes as input, so it has no
command of its own. It runs in the seeded-defect test and in
`tests/guidetext_parity.rs`.

## Seed tests

The seed tests are checks written from **player reports** against v1's guides:
"the arrow sent me onto the hill above the mine", "no guide sends you to the
refugees for Stop the Spread". Each pins the fix: a quest taken on the walk
that passes its giver, a turn-in before a follow-up, a cave mouth before a
target inside a cave, and so on. They are the old Node tests
(`tests/guides-reported-*.test.js`, `tests/guides-caves.test.js`) ported to Rust,
with the same names. That way a written guide tree reports pass or fail for
each test, exactly as the Node run would.

Tests that play a guide run on the engine replay above. Each test compiles the
guides it needs with the game's data, and records failed assertions instead of
stopping. One failure does not hide the others.

A failing seed test on a written tree means the route broke a fix a player asked
for, or moved it to a place the test does not expect. Read the test's name and
its failure lines, then the guide lines it names.

```sh
forge judge seed-tests --guides out/guides/Orc --root out/.forge/root --lint
forge judge seed-tests --guides guides --filter caves
```

`--guides` is a folder holding `forever/`. `--data` defaults to
`<root>/data/forever`. `--filter TEXT` runs only tests whose name contains
TEXT. `--lint` adds the compiler's error and warning counts and the first
errors. `--json` prints `{ tests: [...], lint }`. The command exits 1 when a
test fails.

## Running the judge

<!-- ci -->
```sh
forge judge --help
forge judge report --help
forge judge check --help
forge judge seed-tests --help
forge judge route-status --help
forge judge feedback --help
forge judge doors --help
```

### One pack: `forge judge`

```sh
forge judge guides --faction Horde --race Orc --class Warrior
forge judge out/guides/Orc --faction Horde --race Orc --root out/.forge/root --sim out/.forge/sim --to 30 --json
```

The first argument is a guides folder (holding `forever/`). `--faction` and
`--race` are required. Names are case-insensitive: `--faction alliance --race
human` selects the same character as `Alliance` and `Human`. Factions also
accept `a` and `h`; races accept labels such as `Night Elf` and `Scourge`
(an alias for `Undead`). JSON reports use the canonical names. Unknown
factions and races are usage errors, even when the walk is skipped.

Other flags:

| Flag | Meaning |
|---|---|
| `--class C` | Play only this class (`Warrior`); default: classes sampled across each chain |
| `--to N` | Cut the walk at level N (default 61, i.e. all of 1-60) |
| `--sim DIR` | Folder with `world-<faction>.json` and `params.json` (default `<root>/data/sim`) |
| `--levels FILE` | Levels from a saved judge dump instead of the simulator |
| `--root DIR` | Checkout with `data/forever` (default: the nearest folder above the pack, then above here) |
| `--data DIR` | The game data (default `<root>/data/forever`) |
| `--legacy` | Honest R1-R5 only, as the old playtest printed them |
| `--json` | One JSON document: `honest { played, findings }`, `walk { chain, goals, endLevel, hours, background, passedBy, returns }`, timings |

Text output is every finding (two lines each), then a count per rule and
severity, then one walk line:

```
walk: <guides> guides, <goals> goals, level <end level>, <hours> h; passed by <n> (<never> never, <later> later); avoidable returns <n>, left behind <n>, same mob <n> (<ms> ms)
```

### v1 against the written guides: `forge judge report`

```sh
forge judge report --routes out/routes --guides out/guides --root out/.forge/root --sim out/.forge/sim --out out/review
forge judge report --route out/routes/Orc.json --guides out/guides --root out/.forge/root --sim out/.forge/sim --json
```

| Flag | Meaning |
|---|---|
| `--route FILE` (repeatable) / `--routes DIR` | The routes (the simulator's `<start>.json`; in a folder, files like `.skips.json` are ignored) |
| `--guides DIR` | The written guides; `<DIR>/<start>` is used when it holds `forever/` |
| `--stream FILE` | The route's goal stream (default `<route>.judge-improved.json` when it exists; only with one route) |
| `--base DIR` | The current guides to compare against (default `<root>/guides`) |
| `--root`, `--data`, `--sim` | As above; `--sim` must hold a world built on `--data` |
| `--out DIR` | Write `report.md` and `report.json` there (else print the markdown, or the JSON with `--json`) |
| `--along-walked` | Walk to `along` goals where their steps stand |
| `--no-checks` | Skip the seed tests and lint |

`forge build` writes the same two files to the top of its `--out` folder.
After a build, `<out>/.forge/root` and `<out>/.forge/sim` are a consistent root
and sim folder for these commands.

### The route gate: `forge judge check`

```sh
forge judge check out/guides
forge judge check out/guides --start Orc --json
```

The fast check of a build's written guides, independent of the search and the
writer. It reads the build's files beside the guides folder (`../routes`,
`../.forge/root`, `../.forge/sim`, `../fixes.json`) and the deliberate orders
in the route fixes (`--route-fixes`, else `$POLESTAR_ROUTE_FIXES`, else this
checkout's `data/route-fixes.json`). It prints one line per broken rule:

```
<start> <file>:<line> <rule> blocker|warn: <message> [<classes>]
```

The classes in brackets are the ones that meet it; none means every class.
Rules read off the build's own files (the ledger, the route) name that file
with line 0. The command exits 1 when there is a blocker; `--json` prints
`{ starts, violations }`, and `--out DIR` also writes `check.md` and `check.json`
there. All ten starts take about 25 s on 12 threads (each start on its own
thread, the base guides' playtest and the player view beside the written one).

| Rule | Level | Breaks when |
|---|---|---|
| `R1` `R2` `R3` `R5` `R6` `R10` | blocker | The honest playtest (default mode) fails the line, the base guides do not have the same failure (the report's key: rule and reason less distances), and the guide is on the start's chain |
| `lock-key` | blocker | An item that only comes from locked objects (`lock.item` in the data) is collected before any line gets the key (collects it, or kills the NPC it drops from): the Aged Envelope before Lieutenant Benedict |
| `not-ready` | blocker | On a class's walk, an accept before the hand-in of a prerequisite the walk hands in later (The Binding before Creature of the Void), with its parent (the data's `parent`, the TDB's negative PrevQuestID) not in the log while the walk takes the parent (Chapter I-IV with The Green Hills of Stranglethorn open), or at any level under the quest's minimum (the routes model's level on the walk; c19r's Lazy Peons at the Den at 2.6, minimum 3, held a level-2 player at the giver; it was more than one level under before). A breadcrumb is no prerequisite (Taking Back Silithus for Securing the Supply Lines), nor is a parent one to hand in (Stranglethorn Fever 349 inside 348). `forge sim route --audit` checks the routes' own `order` for the same (routes.md) |
| `class-lost` | blocker | A class quest the faction's seed guides accept (required, the data names its classes) is accepted in no written guide of the start, though the start's race plays a class it is for and its races allow the race: the Dwarf Paladins' Tome of Divinity. The line is the seed guide's |
| `item-use` | blocker | A `use` comes before the only line that gets the item (no collect, buy or accept hands it over first) |
| `deliberate` | blocker | A route fixes `deliberate` `pairs` or `after`, or `overrides` `pairs`, order is broken on the walk: some step of `a` after the first step of `b` (a task index is the sim's, read through the world's objectives) |
| `fixes` | blocker | The fixes ledger (`fixes.json`) has a blocking row this start does not pass |
| `rare` | blocker | A required collect or accept waits on a rare drop: a quest-starting item whose drops are all under 5 %, or of unknown chance from several NPCs (the Nibbled-On Book); an objective item whose drops are all known and under 5 %; a quest the route fixes keep `optional` |
| `hearth` | blocker | A hearth less than the cooldown (`hearthCooldown`, 60 min) after the last one on the walk's modelled time, or the route's own `improved.planHearthsOnCooldown` above 0 |
| `bounce` | blocker | A `goto` more than 500 yd from where the player stands leads where nothing is done for the class (no work within 400 yd, none in its own step) before the walk goes back: to the continent it came from, or to another zone much nearer where it came from than to this place (A1c's Thunder Bluff, the Silverpine "To Orgrimmar", Searing Gorge before Thelsamar) |
| `slow-way` | warn | A travel stretch (the moves, `goto` `fly` `hearth` `die` `enter`, between two goals that do something: work at its written place, a line with no quest and no place where the moves left the player, a `level` that grinds) takes the route model more than 5 min and 1.5 times its best way between the same two points: from the written place of the goal before to the next goal's, with the flights, boats and trams the character knows where the stretch starts (not a flight path the model learns by passing its master on the way), grinding left out. Work the model has no step for (a class quest of no profile) is a stop too; work with no place is done where the player stands. Legal walks over the zone crossings can be such (c15w: Stormwind to Menethil through Redridge, Riverglades and Loch Modan, 41 min where the flight takes 10; Felwood to Felwood by Booty Bay, Ironforge and Auberdine). The message leads with the minutes lost |
| `round-trip` | warn | Per class, the written walk against the model route (`routes/<start>.judge-improved.json`, as `stream_diff`): quests only in one, out of order, hours to 60 |
| `under-level` `grey` | warn | Quest work begun more than 3 levels under the quest's level; a turn-in at a level where the quest is grey |
| `dup-trip` | blocker | The walk stops at a place, goes on to another place more than 300 yd away, and comes straight back, where nothing done on the return needed that trip: no quest of the return stop was taken, worked or handed in at the other place, opened by a hand-in there (any of its prerequisites, the data's `preAny` too: the Writhing Haunt Cauldron after Return to Chillwind Camp), out of level before, or a training a level later. One stop could do both (train, Regthar, back to train, Regthar). A trip that flies out and flies back comes back to the town it left, not only the spot: the return stop counts within 300 yd of the first, a goal with no place of its own after a flight at the flight's landing (Orgrimmar off the zeppelin, the flight to the Crossroads for Korran, the flight back to train at Orgrimmar's flight master at the same level, c19p) |
| `next-to` | warn | A quest taken at its giver on a later visit, though the walk stood within 50 yd of that giver before (then left more than 300 yd) while it was open: on level (its minimum, and its level less 5), a prerequisite handed in. Also, with no trip away, an earlier step with a goal within 40 yd of the giver where it was open (Venya's imp quest beside Sarvis); class lines too, on each class's walk |
| `split` | warn | An objective worked after a hand-in trip away, though its quest was in the log when the walk worked another objective within 150 yd of it before the trip (their spawns overlap: one visit could do both) |
| `merge` | warn | Field objectives (kill, collect, interact with a quest) whose spawn spots lie within 150 yd of each other are written apart in one visit: in separate steps though the later one's quest was in the log at the earlier one and the walk did not leave the ground between them; or in one step without `loop` whose written order sends the arrow from one area to another more than 300 yd away and back. The addon's arrow leads to a step's first open goal in written order; a `loop` step searches one circuit for all its field goals |
| `along` | warn | A travel leg of more than 300 yd passes within 60 yd of the spawns of an objective in the log that is worked later (not at the leg's end), and no `along` line covers the leg; or an `along` line's objective has no spawn within 300 yd of any leg walked while it is listed (the Doom Weed case) |
| `arrow-order` | warn | In a step of two or more field goals (not a `loop`), the first, where the arrow leads, is more than 200 yd farther from where the step is entered than another of its field goals |
| `hub-order` | warn | A hub visit with three NPC stops or more walks them more than 1.3 times (and 20 yd more than) the best order from where the walk came in to where it goes next, each NPC once, the quests' own order kept (exact up to 12 stops). A hub is the walk's NPC lines (accept, turn-in, train, bind, flight path, vendor, buy, talk, a collect from an NPC) linked within 120 yd; a visit is the goals done there in a row (other goals within 120 yd and a `goto` inside the hub stay in it). Brill as c12w wrote it: Holland, Zygand, back west to Dillinger, east to the inn (#740) |
| `walked-past` | warn | A hand-in made after the walk passed within 50 yd of its ender (straight walking legs between the goals where the walk is; a leg with a flight or a hearth between its two goals walks from where that lands, the flight master its `fly` names or the inn of the last `sethome`, and one with a death passes no one: Theramore's flight master to Nijel's Point is no walk past Morgan Stern, Gadgetzan's flight master to the Steamwheedle dock is a walk past Stoley) while it was ready, then went on more than 200 yd from the ender: Aramis' A Light in the Darkness, ready at the cave, handed in after the Scarlet farm (#736). Ready: accepted, its tagged work done, and each of its objectives in the data worked by a line after the accept (its own tagged work, or a `collect` or `buy` of that objective's item for any quest: Jarl's Soothing Spices bought in Theramore, the untagged Encrypted Twilight Texts). A quest with an objective no line works (the cloth donations, Bartolo's crafted cloak) is never known to be ready; one given and ended by the same NPC with no objective in the data is ready after the first untagged `talk` (Coming to Terms) |
| `left-ready` | warn | A line at a hub's NPC, written after the walk left the hub (more than 200 yd from all its NPCs), that was ready when an earlier visit there ended: an accept open there (on level, a prerequisite handed in), a hand-in ready as `walked-past` reads it. One violation per line, naming the visit |
| `finished-near` | blocker / warn / info | A hand-in made on a trip back: its quest was finished (ready as `walked-past` reads it) within 160 yd of its ender, and the walk then went 300 yd or more from the ender (or to another continent) before handing it in (c19r Orc and Troll: Sarkoth killed 150 yd from Hana'zua, handed in after the Burning Blade Coven). A blocker where the quest was finished under level 31 (routes 1-30), a warning above. Info, not gating, when waiting is right: a follow-up taken with the hand-in at the same NPC needs a level the walk has not reached there, or the walk returns to the ender anyway (another line within 120 yd of the ender around the hand-in that is not itself such a hand-in or its follow-up) and handing in now is a detour. Straight yards between the goals; the routes stage reads the walk store's reach too ([routes.md](routes.md), "Hand in while there"). The routes stage feeds it back like `walked-past`: the hand-in and its follow-up accepts as one block after the line the quest was finished at |
| `feel` | info | The player view is worse than the base guides': avoidable returns, wasted trips, zone changes, quests passed by, quests passed by and never done, or area visits above the base guides' by more than 2 (or 2 % of theirs, if more). One line per metric, on `guides/<start>`. A count is no verdict: a return or a zone change that saves time is fine |
| `feel-return` | info | A return the base guides do not make (per area, beyond their count there), at its first avoidable goal: in the model order when the model order (`routes/<start>.judge-improved.json`) adds one to that area over v1's chain (`.judge-v1.json`), with the route edits on its quests; else the writer's |
| `feel-zone` | info | A zone change (from, to) the written walk makes more often than the base guides, at the goal arriving; in the model order or the writer's, the same way |

The walk rules run on each class's walk, with a step's `zone` placing goals
that have no point of their own (`train class`). The player view walks the
base guides and the written ones as `forge judge report` does (any class, to
60), so its numbers are the report's, except that **chain returns** are left
out of returns, wasted trips and zone changes (and of `feel`, `feel-return` and
`feel-zone`). A chain return is a return where one of the quests done there has a
prerequisite (the data's or the rules', the quest whose `next` it is, or a
breadcrumb) handed in somewhere else since the last visit: the five quests at
the camp north of Brill, hand them in at Brill, back to the camp for the leaders
that hand-in opened. A zone change is a chain the same way. `check.md` opens with
a table of the player view per start: hours, grind minutes (all the level model's
grinding, with the part on `level` steps and the unwritten rest beside it, so a
route that drops its `level` lines does not read as grinding less), returns (wasted),
zone changes, passed by (never), area visits, chain returns (zone changes),
base -> written, how many added returns and zone changes are the model
order's and the writer's, and the `merge`, `along` and `arrow-order` counts.
The rules `merge`, `along` and `arrow-order` read the walk as written, with
`along` goals at their own steps. `forge build` runs the check
after the fixes ledger on every run and writes `check.md` and `check.json`
beside `report.md`, with a `Route check:` summary line at the end of
`report.md`. A blocker fails the build only with `--strict`.

### The dashboard's route status: `forge judge route-status`

```sh
forge judge route-status --report out/report.json --out data/local/dashboard/routes.json
```

Reads a judge report and writes, per start, the base and new hours to 30 and
60, passed-by quests and avoidable returns to 60, honest fails, the seed tests
and lint, and the routes stage's skips (`<start>.skips.json` beside the route:
those for missing information, and all). The file is written whole and then
renamed, so the dashboard never reads half of it. Without `--out` it prints
to stdout.

### Player reports into the route: `forge judge feedback`

```sh
forge judge feedback --out out/route-fixes.json --report out/feedback.json
forge judge feedback --out out/route-fixes.json --offline
```

Turns `data/local/research/RouteFeedback.json` (insert, drop and constraint
inputs mined from player reports) and the GitHub issues labelled `guide`
into route-fixes override lines: `include`, `skip` and `pairs`, each with its
source (`F01`, `#647`) and whether the sim already honours it. The issues come
from `gh api` and are cached in `data/local/research/guide-issues.json`;
`--offline` reads only the cache, so the output is the same for the same
inputs. An issue can carry a fenced `route-override` JSON block, read as
given. Specs the reader does not understand are listed as manual, and issues
no feedback row cites as untriaged; neither is guessed. `--out` is
`data/route-fixes.json` with those overrides added; point the sim at it with
`POLESTAR_ROUTE_FIXES`.

### Dungeon runs against their floors: `forge judge doors`

```sh
forge judge doors --sim data/sim
forge judge doors --sim data/sim --levels levels/Alliance.json,levels/Horde.json
```

Reads every leveling guide's dungeon runs (a `when dungeon "<Name>"` step,
not negated, with an `enter` goal) and checks them against their floors in
the Codex (`data/forever/codex/journal.json`: the client's Group Finder
minimum, its fixed minimum or where players who killed a boss there
entered, whichever is highest; `forge guide lint` already errors on a run
gated under it). For each run it follows the guide from the stop before it
(the last goal that does something where it stands) through its walks and
flights to the door. A **blocker** (`door-danger`) is a zone the walk crosses
or ends in, or a flight lands in, whose danger level (the world's: its
lowest level, or its danger floor) is 4 or more over the run's `when
level>=` gate: a player at the gate would walk among mobs 4 levels over
them, the in-game planner's mark. The stop's own zone isn't counted, and a
flight crosses nothing.

With `--levels` (the calibrated level model's output per faction, the files
the danger gate reads) it also warns of each run the model reaches under its
floor (`under-floor`: the gate would hide the run for most players) and each
pick-up whose gate isn't the floor less the levels the model plans between it
and the run (`pickup-gate`, more than half a level off). These are warnings:
a borderline run would flap with each model update. The command exits 1 when
there is a blocker.

## Reading report.md and report.json

`report.md` begins with a **Sources** line: the current guides' folder, the data folder and
when it was built, the sim folder, the root, and each faction world's
`dataHash` (the data it was built from). If two runs differ, compare this line
first.

Then one table with four rows per start: `guides` and `written`, each cut at 30 and
at 60. The `to` column shows `30` and `61`; 61 means "everything below 61", the
whole 1-60 walk.

| Column (report.json key) | Meaning | Better |
|---|---|---|
| hours (`hours`) | Model hours to reach the cut | lower |
| level (`endLevel`) | Level at the end of the walk | — |
| quests (`questsDone`) | Quests turned in | — |
| zone changes (`zoneChanges`) | Times the walk enters another zone | lower |
| passed by (never/later) (`passedBy`, `pbNever`, `pbLater`) | Quests walked past while open | lower |
| returns (wasted) (`returns`, `wastedTrips`) | Avoidable returns; trips that were all waste | lower |
| left behind (`leftBehind`) | Quests open at a departure, never taken | lower |
| same mob (`sameMob`) | A mob camp worked on two visits when one would do | lower |
| area visits (`areaVisits`) | Visits to quest areas (`qPerVisit` = quests per visit) | fewer, fuller |
| deaths (`deaths`) | `die` goals (deliberate deaths for travel) | — |
| trains (trips) (`trains`, `trainTrips`) | Training goals; trips whose only purpose is training, going back on yourself | fewer trips |
| grind min (`grindMin`) | Minutes spent on `level` goals (their time, travel to the camp included) | lower |
| grind all, shown (`grindAllMin`, `grindShownMin`) | The level model's grinding on every goal (its evaluator's grind time), and the part on `level` goals; the rest is grind no step writes. A recorded JS walk has no model grind: both are `grindMin` | lower |
| log peak (`logPeak`) | Most quests held at once | ≤ 40 |

Then, per start:

- **Checks** (`checks`; v1's are in `v1_checks`): seed tests passed and failed
  (failing test names listed), lint errors and warnings, and the first lint
  errors. A written tree should have no more failures than v1.
- **Honest** (`honest_v1`, `honest_written`: fail counts by rule, legacy R1-R5,
  all classes of the race, on the chain's guides only). `honest_new` lists the
  distinct failures v1 does not have, matched by rule and reason with distances
  removed, so a "1,210 yd" against a "1,190 yd" counts as the same.
  `honest_new_warrior_r1` is the new R1 travel failures of the Warrior, printed
  in full. These are the first things to fix.
- **Stream vs written** (`stream`, when the route has a goal stream): the
  simulator's own order and the written guides' walk, priced by the same
  evaluator. `orderH30`/`orderH60` against `writtenH30`/`writtenH60` show how
  much of the route's gain survived the writing. `inBoth`, `outOfOrder`,
  `onlyInOrder`, `onlyWritten` compare their quest events (`accept Q`,
  `turnin Q`, `work Q`); out of order is what falls outside the longest common
  order. `losses` is the written walk's extra minutes before each common event,
  biggest first: where the written guides lose time against the plan.
- **Per guide** (`minutesByGuide`: `["v1", [...]]` and `["written", [...]]`, as
  `rows`, each list in the order the walk to 60 enters the guides): each guide's model minutes (its goals'
  time, the travel to each included, so the rows add up to the chain's hours),
  the quests it hands in and the level at its first goal and after its last.
  report.md puts every guide of the written chain beside the same guide of the
  base chain (`change` is written less base), then the base chain's guides the
  written chain does not have. A guide the two chains name differently (the
  shipped `orc/` and `troll/` start guides against the seed's `orc-troll/`)
  shows as two rows. It is where a route change's minutes land, guide by guide.
- **Timed quests** (`timed`: `["v1", [...]]` and `["written", [...]]`): every
  quest with a time limit the walk to 60 accepts, from its first accept to the
  first hand-in after it, in model minutes (`gapMin`, empty when the walk does
  not hand it in) against the limit (`limitMin`), with the guide of the accept.
  report.md shows each gap's share of the limit for both chains: the model's
  times are a fast player's, so a hand-in that uses most of the limit leaves
  a slower player little room.

A healthy written start: hours lower than v1 at 30 and 60, passed by and
returns no worse, no new honest failures, no new seed-test failures, lint 0
errors, and written hours close to the stream's.

## What the judge cannot see

We test the checks by seeding one defect at a time into the shipped Orc and
Human chains (`tests/seeded.rs`). About 7 in 10 seeded defects are caught,
almost always by the rule written for them. These still pass every check:

- back-and-forth inside one zone (R1 only looks at zone and continent changes):
  a `talk` to an escort NPC after the escort, a hearth followed by a walk back;
- a trainer or flight master that is not the nearest one on the route;
- required kills of rare or wandering mobs (only lint knows elites);
- a dropped class quest chain (the passed-by list only covers quests any class can do);
- a tip copied from another step (R7 reads only numbers);
- a repeated `buy`, `collect` or `train class`;
- the cost of deliberate deaths (no check models resurrection sickness).

A player review is still the final check for these.

## When something goes wrong

- **`walk: skipped (no sim world …)`**: there is no `world-<faction>.json` under
  `<root>/data/sim`. Pass `--sim` (after a build: `out/.forge/sim`).
- **Hours or levels that make no sense**: the sim world was built on other data
  than `--data`. The report reads the world as given; check the `dataHash` values
  in the Sources line against the data you meant.
- **`no data/forever above the pack or here; pass --root`**: run from a checkout,
  or pass `--root`.
- **Many R5 findings that look wrong**: check whether the knowledge base is
  present. Its extra steps are what R5 asks for beyond the objectives.
- **Honest findings on lines you did not touch**: a moved goal cascades. A
  later turn-in now misses its objective, a new walk leg passes other givers.
  Fix the first finding in the chain, then run again.
- **A seed test fails on v1 itself**: the data changed under the guides (a
  quest id, a spawn). Run `forge judge seed-tests --guides guides` and fix v1 first.
- **Changing a rule**: rules live in `src/honest/play.rs` (R1-R5) and
  `src/honest/rules.rs` (R6-R10), and their distances are the constants at the
  top of `src/honest.rs`. Legacy output must stay row-for-row equal to the old
  JavaScript, so new behaviour goes behind `!opts.legacy`. Add a small test
  guide in `src/honest/tests.rs` that fails before your change and passes after.

### Tests

```sh
cd rust && cargo test --release -p forge-judge -- --test-threads=2
```

Parity tests compare against saved JavaScript references and skip, with a note,
when their inputs are absent. The seeded-defect test accepts
`POLESTAR_SEEDED_N=<sites per class>` and `POLESTAR_SEEDED_ONLY=<class,...>`.
