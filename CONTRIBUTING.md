# Contributing to Polestar

Polestar is a guide addon for WoW: Forever: a Lua 5.1 addon in `addon/`, the
guides in `guides/`, and Node tools in `tools/` that check, compile, play and
package them. You can help without touching any code.

## Before you build a feature

Read this before you write code for something Polestar doesn't do yet. A fix
for something broken (a bug, a wrong step, a translation) doesn't need it: go
straight to [Before you start](#before-you-start).

> **What Polestar is.** Polestar is a leveling guide and its arrow. That's
> the job: get you from 1 to 60 on Forever on a route that makes sense, with
> an arrow that gets you there. If your feature makes the guide, the route or
> the arrow better, it goes in. New windows, games, data sets and
> integrations with other addons are later by default. That isn't a no, but
> they need my yes before you build them, because every one of them is
> something I keep working for every player long after it's merged. *Fitz*

1. **Fit first.** Every feature pull request gets the maintainer's answer,
   yes, no or later, within three days of opening, before any technical
   review. Nobody asks you for changes until the answer is yes, so you
   don't spend rounds of work on something that may not go in; hold off on
   more work yourself until then too.
2. **What fits is written down:** the paragraph above. Anything outside it
   is later by default, and only the maintainer turns that into a yes.
3. **Ideas go to issues.** A design, a proposal or an idea is an issue (the
   "Feature request" form) or a post in the #suggestions forum on the
   [Polestar Discord](https://discord.gg/polestar): post the idea first,
   pull request after the yes. It is talked through there until the
   maintainer says build it. Pull requests are for code that is already
   agreed. One that comes first is still welcome and gets its fit answer
   like any other.
4. **No open-ended "later".** A later names the release it is for ("later:
   0.5"), or it is a no. Nothing waits in review for a month.
5. **Only the maintainer declines people's work.** Reviewers and the
   maintainer's agents read the code, merge work that has its yes, and
   prepare the maintainer's list of fit decisions
   ([docs/process/fit-list.md](docs/process/fit-list.md)); they never
   decline, close or mark "not planned" a contribution or an idea. A no
   comes from the maintainer, in his own words.

Why these rules: [docs/process/README.md](docs/process/README.md).

## Ways to help

- **Report a wrong step.** A quest that is not where the guide says, a step
  that never checks off, an order that wastes a trip. In the game, click the
  bug in the guide window (or type `/polestar report`), say what is wrong and
  paste the report on the [Polestar Discord](https://discord.gg/polestar);
  or open an issue with the "Wrong step" form.
- **Fix a guide.** Guides are plain text files; a fix is often one line. See
  [Fixing a guide](#fixing-a-guide). New here? Start with an issue labelled
  [good first issue](https://github.com/fitzforge/polestar/labels/good%20first%20issue)
  or `confirmed`: small issues to start on, and confirmed guide-only fixes with
  the evidence on the issue.
- **Record a session.** The Polestar Recorder addon (its own download beside
  Polestar on the GitHub release; it runs with or without Polestar) logs your
  play: quests, routes, rares you see, what creatures and chests drop, the
  dungeons you enter. Turn it on with `/psrec on` and play. No tools needed to
  share it: after logging out, send the file
  `WTF/Account/<your account>/SavedVariables/Polestar_Recorder.lua` on Discord
  or attach it to an issue. We import it with
  `forge record import --wtf <file> --anonymize`, which counts it as its own
  contributor. With the tools set up you can measure a route
  yourself: `forge record import`, then
  `node tools/polestar.js record report` gives per step times, XP per hour,
  deaths and detours.
- **Code.** Bugs in the addon or the tools; see [Code changes](#code-changes).
  For a Lua error, use the "Bug report" form.
- **Translate.** Polestar's interface is in German, Latin American Spanish
  and French, and AI-made languages need native speakers to check them.
  [docs/TRANSLATING.md](docs/TRANSLATING.md) shows the file to edit: a text
  editor is enough.
- **Suggest a feature.** Open an issue with the "Feature request" form, or
  post in #suggestions on the Discord, so the idea and the date it was asked
  stay in one place. Once the maintainer says yes, anyone can pick it up
  ([Before you build a feature](#before-you-build-a-feature)).

## A good wrong-step report

The in-game report (the bug in the guide window) fills in most of this for
you: the guide, the step and its goals, your position, your race, class and
level, the versions, the settings you changed from their defaults and any
errors Polestar caught. Add what is wrong.

- The guide and the step as the guide window shows them (the guide's title
  and the step's number and text).
- What is wrong: what the step says, and what you found in the game.
- The right spot: stand there and type `/polestar where`. It prints your map
  and position as guide lines (`zone map <id>` and `goto <x>,<y> live`) and
  opens them in a box you can copy from.
- Your race, class and level.
- Your Polestar version (shown at the foot of the Options sidebar and in the
  game's AddOns list).

## How a report is handled

A report is a lead, not a verdict: players are sometimes on an old version,
have an incomplete install, misread a step or meet another addon's lines. Each
report goes through the same steps before anything changes:

1. **Check the version and install.** The report's first line names the
   Polestar version. Is the step still the same on the coming release?
2. **Rule out a setting they changed.** The report's Settings section, at
   the end of its details, lists every setting that differs from its
   default in the profile the player uses (and whether that profile is the
   character's own, its class's or the account's), the ones that change
   what Polestar does first, the looks summed up in one line. "Settings:
   all defaults" rules settings out. A long list ends with "+N more" and a
   packed line; on an issue filed from Discord the bot unfolds every
   setting, with its default, under "Settings". Try the step with the
   settings that could explain it before calling it a bug.
3. **Reproduce it.** In the data (`data/forever/*.json`, the compiled guide),
   in the test client (`tests/`, see tests/README.md) or in the game. A
   report that can't be reproduced gets an answer saying so, and why.
4. **Check it against the sources.** The game's own data, Forever's quest
   data, recordings. A player's memory of Classic is not a source: Forever
   changed many quests.
5. **Fix it only if it is real,** with a test that fails before the fix and
   passes after it (or, for a guide, lint and `playtest`).
6. **Credit the reporter** in the fix's changelog entry, "(thanks <name>)",
   and tell them which release carries the fix.

A report of something an earlier release already fixed is closed as
completed with that release's label, `released:<tag>`, added first (`gh
issue edit <N> --add-label released:v0.4.2.2`, then `gh issue close <N>
--reason completed`): the Discord thread is told which release has the
fix, and the release gates' pin coverage guard (`tools/pin-coverage.js`)
counts it as that release's fix, not one the coming release has to pin.

## Before you start

Many people, and their agents, work on the same reports at once. These
steps keep two of you from fixing the same thing without knowing:

1. **Look for work already open.** An issue with the label `has-pr` has a
   comment, "Pull requests for this issue", listing who is on it. Not every
   pull request names its issue, so search too:
   `gh pr list --state open --search "<issue number>"`, then the quest id
   and the guide's name. When an open pull request covers it, help there
   instead of opening another: review it, try it in the game, or offer the
   part it is missing.
2. **Start from a checked report.** Issues labelled `confirmed` have the
   evidence on them. Any other report is a lead: check it first
   ([How a report is handled](#how-a-report-is-handled)).
3. **Say you are on it.** Leave a short comment on the issue, and open your
   pull request early, as a draft while it is unfinished. Link the issue so
   it shows: the issue's number in the title (`(#302)`), or "closes #302"
   in the description, once for each issue it fixes. A plain mention
   ("see #302") is a link, not a claim, and does not list your pull request
   on the issue.
4. **If your pull request gets the label `overlap`,** another open pull
   request addresses the same issue (its comment names it). Compare the two
   and say on both what each covers. One is merged: the correct and complete
   one first, then the earlier. Useful parts of the other are carried over
   with credit to its author.
5. **One issue, one pull request.** The same bug in several guides is one
   pull request that fixes the pattern and lists every issue it closes.
6. **A claim that went quiet** (no commit or reply for a week) is free:
   say on the issue that you are taking it over, and go ahead.
7. **A new guide is a community guide.** Polestar's own guide list holds the
   guides the maintainer plans and keeps. A guide you wrote yourself (a new
   route, a dungeon walkthrough, a collection) is published as your own
   community guide on [polestar.guide](https://polestar.guide/community),
   where it stays yours to update and is credited to you
   (README, "Writing a community addon"). A pull request that adds a new
   guide to `guides/` is merged only when the maintainer asked for that guide
   in an issue first. Fixes to existing guides are always welcome here.
8. **You answer for your pull request,** whoever or whatever wrote it: read
   every line, understand it, and be ready to explain it. If an AI agent
   wrote it or helped, tick the box in the pull request template and name
   the model and tool.
9. **Say where game facts come from.** A count, coordinate, quest or item id,
   drop source or level in a guide or data fix needs its source in the pull
   request (the game's own window, a recording, a data file and line). Guide
   and route fixes are checked against players' recordings and the
   maintainers' own data before they merge, so they take longer to review
   than code or interface fixes.
10. **Issues labelled `maintainer-data` need data only the maintainers
    have** (players' recordings, route measurements): leave the fix to us.
    What you saw in the game is still welcome as a comment.

An issue filed from the Discord #bugs forum tells its reporter in their
thread when the first pull request for it opens, so link only what you are
really fixing.

## Fixing a guide

Each guide's title leads to its file: the leveling guides live under
`guides/forever/<faction>/...` (for example
`guides/forever/alliance/02-westfall.guide` is "Westfall"), and the first
line of every file names the guide's id. To find the step for a quest, search
for the quest id:

```sh
git grep "accept 184"
```

**Is the guide generated?** Before the Forge cutover there is no
`guides/GENERATED.json` and no guide starts with `# Generated by forge
build`: every guide is edited by hand on `next`, and the cutover seeds Forge
from `next`, so those edits are kept. After the cutover the leveling guides
under `guides/forever/alliance/` and `guides/forever/horde/` carry that
header and are listed in `GENERATED.json`; they are never edited by hand (the
next build would undo it, and CI refuses it). Their fix goes into a record
every build applies:

| The fix | Where |
|---|---|
| a quest fact: giver, turn-in, prerequisite, breadcrumb, objective, XP, races; an NPC's or object's place or rank; a wrong drop | `forever-db/corrections/{quests,npcs,objects,items}.json` |
| how a quest is done: an item from a chest, a delayed offer, an object to click | `forever-db/corrections/mechanics.json` |
| whether the route takes a quest; an order players asked for | `data/route-fixes.json` |
| a step's tip, or a `level` gate before a goal | `data/guide-fixes.json` (anchored on the quest's goal); a wording change: describe it on the issue, the maintainer applies it |
| an arrow point: where an objective is done, where a giver or ender stands, a road the target walks | `data/places.json` (anchored on the quest's goal) |

Each correction has a `source` (`{ "kind": "in-game-check", "ref": "#647" }`,
kinds in the file's `_about`) and a `note` in your own words; check the files
with `forge data check-corrections`. The test below pins it either way.
[docs/FORGE.md](docs/FORGE.md#fixing-a-generated-guide) has the details.
Every other guide (class, professions, reputation, dungeons, ...), the
translations, and before the cutover the leveling guides, are edited as
below.

- The format is in [docs/GUIDE_FORMAT.md](docs/GUIDE_FORMAT.md), and on one
  page in [docs/GUIDE_CHEATSHEET.md](docs/GUIDE_CHEATSHEET.md).
- The comments at the top of a leveling guide explain the route's choices
  (where it comes from, the flow through the zone, what it leaves out). Read
  them before moving steps around, and update them when a fix changes the
  route: a later route refresh keeps every fix they document (Forge starts
  each route from the guides' own order and keeps their deliberate orders:
  [docs/forge/routes.md](docs/forge/routes.md)).
- A fix for a player's report gets a case in the matching
  `tests/guides-reported-<area>.test.js` file (alliance/horde 1-30 or 30-60,
  forever-zones, dungeons, professions-class, misc, or routes; or
  `tests/guides-caves.test.js` for a cave mouth) that checks what the
  player sees, the goal order or where the arrow leads, not the guide's
  wording, so a refresh that undoes it fails the suite. A quest item that
  vanishes after a while is checked by lint itself (`item ... lasts ...`).
- When the guide is wrong because the data is (a giver, a spawn, a drop),
  fix the data in `forever-db/corrections/` too (`quests.json`, `npcs.json`,
  `objects.json`, `items.json`), so the simulator and the next route refresh
  see it. Give the entry a `source` (an in-game check or issue, a recording,
  the client, CMaNGOS, the Forever TrinityCore DB, QuestieDB or pfQuest;
  `forever-db/README.md` lists the kinds) and a `note` in your own words.
- **Commit the recompiled guides and their translation files in the same
  pull request when you have the reference data.** CI checks guide
  translations (`forge i18n guides check`) but does not compile guides for a
  pull request, so a guide change merged without compiled packs and synced
  translations leaves `next` stale for every pull request after it. After
  your last guide edit (and after merging `next` into your branch), run

  ```sh
  forge i18n guides sync    # guides/locales/<locale>/: the texts your change added, changed or removed
                            # (--only forever/alliance/02-westfall: just the guides you changed)
  forge guide compile       # addon/Polestar_Guides*/ and each language's Texts.lua
  ```

  (`forge guide compile experimental` too for a guide in `experimental/`)
  and commit everything they write. Never hand-edit the compiled files or
  splice in a hunk from a partial compile: a spliced hunk can still be
  valid Lua while the game never sees the goals it contains. Both need the
  reference data; without it, say so in the pull request and a maintainer
  pushes the compile to your branch before merging (or runs
  `node tools/polestar.js regen` after merge).
- Check your change:

  ```sh
  forge guide lint                        # every compile check, writes nothing
  node tools/polestar.js playtest --filter westfall  # play the matching guides to the end for every class
  node --test "tests/guides-reported-*.test.js"      # or one matching area file, or tests/guides-caves.test.js for a cave mouth
  ```

  `--filter` plays only the guides whose file or id contains its text;
  `--class Warrior` narrows it to one class. You don't need the full test
  suite; CI runs it on your pull request.
- A pull request that moves a quest (to a later step, into another guide,
  into a new step) shows its flow diff:
  `node tools/polestar.js flow-diff --base origin/next --guides <guide> --md flow.md`
  plays the route before and after your change and lists, per guide that
  plays differently, the zones in order, any new trip back into a zone the
  route had left, steps that send the player far for one quest (or to a
  place with nothing to do), quests carried for more guides, the walking
  and flying time, and where each moved quest went. Paste the table into the
  pull request. It fails on a new revisit or trip unless
  `data/flow-diff-allow.json` names it with a reason
  ([docs/ROUTE-FEEL.md](docs/ROUTE-FEEL.md#flow-diff-what-one-change-does-to-the-route)).

Both need the reference data (below). If you cannot build it, send the fix
anyway: describe what you changed and why, say that you could not run the
checks, and they are run before it is merged.

## Setup

- `forge`, Polestar's Rust tool (`cargo build --release -p forge` in
  `rust/`, or a prebuilt one from the Releases page): compiling and linting
  guides (`forge guide compile|lint|check`), the data (`forge data ...`), the
  walking maps (`forge nav pack|check`), releases (`forge release ...`) and
  the changelog (`forge changelog`). The old `node tools/polestar.js`
  versions of these only print the forge command.
- Node 24 or newer: the tests and the tools that have not moved to forge
  yet (`playtest`, `find`, `record`, `new`, `dev`, `install`, `play`,
  `preview`).
- Without a local client, `forge data fetch` downloads the public data pack
  (the reference data's sources) for `forge data build`.
- Lua 5.1 or LuaJIT: `play`, `playtest`, `travel route` and
  the addon tests.
  `$LUA` picks one when you have several.
- The reference data, `data/forever/`: quest titles, givers and coordinates,
  used by every guide command. `forge data build --kb` assembles
  it from pfQuest, Blizzard client tables and recordings, and reads QuestieDB's
  Forever store from addons installed with your game (`--no-questie` builds
  without it). `forge data build --help` lists the options;
  [docs/PACKS.md](docs/PACKS.md) has the install commands per system.

`node tools/polestar.js doctor` checks Node, Lua, the reference data, the
AddOns folder and `pack.json`; `forge doctor` checks what Forge finds (the
game, the data, Leffe's maps, the walking grid). `node tools/polestar.js
help` and `forge --help` list their commands.

**Generating routes and guides with `forge build`.** Leffe's navigation maps
are private; the data pack carries the walks they answered, so your build runs
the same hybrid as the maintainers' wherever those walks reach, and our own
grid for the rest and for the baked legs. Your build is a check, not the
release: send the change to the sources (guides, corrections,
`data/route-fixes.json`), not the generated guides, and compare against your
own build of the same commit without your change. The maintainers rebuild the
shipped guides with his maps after merging
([docs/FORGE.md](docs/FORGE.md#building-as-a-contributor)).

## Data you won't have

A few inputs stay with the maintainers. Tests that need one skip when it is
missing (the message says "maintainer-only input, skipped"), and a skip is not
a failure:

- **Players' recordings.** They hold players' play sessions, so they stay
  private; guides and data are checked against them by the maintainers.
- **Leffe's navigation maps.** They are his, shared with us privately. The
  data pack carries the walks they answered, so your builds still get those
  walks.
- **Cached web pages and the private corrections overlay.** Facts we may use
  but not republish.

Never recreate these, and never add data from other addons or scraped sites to
get a skipped test running: a change that rests on data like that is not
accepted. What you can run is the public data: `forge data fetch` downloads the
public pack and `forge data build` builds the reference data from it; `forge
doctor` says what it finds and what is missing. Everything that does not need
a maintainer-only input runs from there.

## Checks

Run only the checks for what you changed. CI runs the full suite on every
pull request that changes more than documentation and tells you if anything
else broke ([docs/CI.md](docs/CI.md#lanes), "Lanes").

| What you changed | What you run |
|---|---|
| A guide step (`.guide` file, existing guide) | `forge guide lint` and `playtest --filter <guide>` (need reference data; say so in the PR if unavailable); for a fix to a reported bug, also `node --test "tests/guides-reported-*.test.js"` (or the matching area file, or `tests/guides-caves.test.js` for a cave mouth); then `forge i18n guides sync` and `forge guide compile`, committed with the change when you have reference data ([Fixing a guide](#fixing-a-guide)) |
| A new or renamed guide file | The same lint, playtest, sync and compile, committed with the change |
| The addon's Lua (`addon/Polestar/`) | The test file(s) for the area you changed: `node --test tests/<area>.test.js`. Find it with `grep -rl <module-name> tests/*.test.js`; for example, a change to `Theme/` → `node --test tests/theme.test.js`. For a UI change, optionally run `node tools/polestar.js preview` to review the renders |
| A tool or its library (`tools/`) | That tool's tests: `node --test "tests/<tool>*.test.js"` (e.g. `node --test tests/compile.test.js`) |
| `tools/media/` (texture generators) | `node tools/polestar.js media` to see the textures locally; CI verifies the generators work |
| Player-facing English strings (`L["..."]`) | The area's tests (see addon Lua row above); translations are handled by the maintainer after merge — nothing extra from you |
| `forever-db/corrections/` | `forge data check-corrections` and `node --test tests/data-corrections.test.js` |
| A changelog fragment in `changes/` | `forge changelog check` |
| Anything else | `node --test tests/<area>.test.js` for what you touched |

A few tests skip automatically when the reference data (`data/forever`) or
Lua 5.1 is missing. [tests/README.md](tests/README.md) describes the suite;
[docs/SUITE.md](docs/SUITE.md) what is in and out of scope.

**A guide change commits its compiled guides and guide translation files when
you have reference data** (`addon/Polestar_Guides*/`,
`addon/Polestar/Experimental/`, the languages' `Texts.lua`,
`guides/locales/`; without reference data, say so in the PR and a maintainer
runs the compile for you — see [Fixing a guide](#fixing-a-guide)).
**You do not commit** the interface translation files
(`Interface.lua` in `addon/Polestar_<locale>/`),
`addon/Polestar/Media/*.tga`, or the two doc-embedded preview SVGs
(`docs/preview/picker-packs.svg`, `docs/preview/options-packs.svg`; the other
`docs/preview/*.svg` renders are gitignored) unless your change is to the
generator itself (a texture generator in `tools/media/`, the preview renderer in
`tools/preview/`, or the English string set). The maintainer regenerates
those after merging your PR (`node tools/polestar.js regen`).

## Code changes

- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) explains how the addon and the
  tools fit together; [docs/README.md](docs/README.md) maps every document.
- Behaviour changes come with tests that show the behaviour. Run the tests
  for what you changed (see [Checks](#checks) above); CI runs the full suite
  on every PR that changes code, data or guides and tells you if anything
  else broke.
- For UI changes, `node tools/polestar.js preview` renders the guide window,
  menu and options to `docs/preview/*.svg`. Run it to review your change
  visually; CI runs it on every PR to verify the renderer still works.
  [docs/DESIGN.md](docs/DESIGN.md) describes the visual system. The renders
  use frozen sample guides, not the shipped ones, so a guide edit never
  changes them.
- Player-facing text is a literal `L["..."]`. Adding, changing or removing
  a string does not require any extra step from you: CI checks the existing
  locale files and the maintainer runs `i18n sync` after merge to propagate
  new strings to the locale files.
- Memory budgets (the core at login, the guide pack, the quest database, the
  walking maps and the others in [docs/CI.md](docs/CI.md#memory-budgets))
  carry 3 % over the figure measured at each release's code freeze and move
  only then. A pull request never raises one: if yours crosses a budget,
  find what grew and trim it, or say so in the pull request and it waits
  for the freeze.
- **Polestar Forge** (`rust/`, the Rust pipeline that makes the routes):
  start at [docs/FORGE.md](docs/FORGE.md) and
  [docs/forge/internals.md](docs/forge/internals.md). Run `cargo fmt --all`,
  `cargo clippy --workspace --all-targets --release -- -D warnings` and
  `cargo test --release --workspace` in `rust/`; a change to what a stage
  writes bumps that stage's version in `rust/crates/forge/src/lib.rs`.


## Branches

| Branch | Holds |
|---|---|
| `main` | The latest release, what players have. It moves only when a release is made. |
| `next` | Everything for coming releases (the repository's default branch). **Every pull request goes here.** |
| `release/<version>` | A feature release being tested, cut from `next` when it freezes (for example `release/0.4.1`). Only fixes for that release go in. |
| `hotfix/<version>` | An urgent fix to what players have, cut from the latest release's tag (for example `hotfix/0.4.0.2` from `v0.4.0.1`). |
| `feature/<name>` | A large feature not ready for `next` yet, built up by the maintainers over several pull requests (now `feature/dungeons-in-route`). It goes to `next` as a whole when it's ready. |

Pull requests go to **`next`**: guide fixes, the addon, the tools, the data
builds, translations, new guides, new features and route refreshes. Never to
`main`; the `Base branch` check fails those. `next` keeps taking pull requests
while a release is tested: the freeze happens on its `release/` branch, not on
`next`.

The `release/` and `hotfix/` branches are the maintainers'. A fix found while
a release is tested goes to its `release/` branch, and an urgent fix for
players goes to a `hotfix/` branch; a maintainer asks you on your pull request
when that applies. When a release or a hotfix ships, `main` moves to it, it is
tagged, and the branch is merged back into `next`, so nothing is lost.
docs/RELEASING.md has the release side.

**Once your pull request is merged, don't push to it again,** not even a
rebase: GitHub shows it as merged because your exact commits are in the base
branch. A fix or a follow-up is a new pull request.

## Merge conflicts

Many pull requests land on `next` at once, so a few shared files often
conflict when you bring your branch up to date (`git merge origin/next`).
None of them needs a hand merge:

| Files | How |
|---|---|
| The interface translations, `addon/Polestar_<locale>/Interface.lua` | Merged for you: `.gitattributes` gives them `merge=union`, which keeps both sides' lines. Each translation is one `L["..."] = "..."` line in no meaningful order, so that is safe: a key both sides changed (set twice) or one side retired fails `forge i18n check` (CI); keep the right line and run `forge i18n sync`. GitHub's merge button ignores the attribute, so a conflict shown there goes away when you merge `next` into your branch locally and push. |
| `guides/GENERATED.json`, `forge/seed/SEED.json` (the maintainers' hand edits to generated guides) | Resolve the guides themselves first, then take either side of the manifests and recompute them from the files: `git checkout --theirs guides/GENERATED.json forge/seed/SEED.json && forge guide rehash && git add guides/GENERATED.json forge/seed/SEED.json` |
| Compiled guides (`addon/Polestar_Guides*/`, the locales' `Texts.lua`) | Compile again from the merged guides, which rewrites them whole: `forge guide compile`, then `git add` what it wrote. It needs the reference data; without it, take either side (`git checkout --theirs <file>`) and say so in the pull request. |
| Changelog fragments (`changes/`) | They never conflict: each change has its own file. Give yours a name no one else will pick (`forge changelog add ... --name <issue>-<slug>`). |

`merge=union` is only for files where every entry is one self-contained
line and the order does not matter; never for JSON, the compiled
`Texts.lua` (nested tables) or the fragments (an entry spans lines).
`tests/merge-union.test.js` holds every file that has it to that.

## Using an AI agent

Agents are welcome. [AGENTS.md](AGENTS.md), which most coding agents read
on their own, sends them to the skill for their task in `skills/`:
`polestar-contributing` for any change or pull request, `polestar-triage`
for checking a report, `polestar-guide-fix` for fixing a guide step and
`polestar-guide-pack` for writing a community addon. Your own agent settings and
notes stay yours: keep them out of commits. Claude Code reads AGENTS.md only
while you have no `CLAUDE.md` or `CLAUDE.local.md` of your own; if you write
one, start it with `@AGENTS.md`. The rules that matter most:

- A bug report is a lead, not a verdict, from a player or from their agent.
  Check it against the guide, the data and Forever's own sources before
  changing anything; Classic knowledge is not a source (see
  [How a report is handled](#how-a-report-is-handled)).
- Never claim a check ran when it did not, and never invent quest ids,
  coordinates or names.
- You answer for what your agent opens, pushes or posts. Read its comments
  before they go up, and say in the pull request that an agent helped — tick
  the checkbox and fill in the exact model name and version and the app or
  CLI (for example "Claude Sonnet 4.6 via Claude Code", or "GPT-4o via
  Codex"). The maintainer uses that to decide how carefully to re-verify the
  work.

### Installing the skills

Install the skills to have them in your agent outside a clone too, for
example to start on an issue. The `--sparse` paths fetch only the skills,
not the whole repository:

| Agent | Install | Update |
|---|---|---|
| Claude Code | `claude plugin marketplace add fitzforge/polestar --sparse .claude-plugin skills`, then `claude plugin install polestar@polestar` | `claude plugin update polestar@polestar` |
| Codex | `codex plugin marketplace add fitzforge/polestar --sparse .agents/plugins --sparse skills`, then `codex plugin add polestar@polestar` | `codex plugin marketplace upgrade polestar` |
| Any other (Cursor, Hermes Agent, OpenCode, Gemini CLI and more) | `npx skills add fitzforge/polestar -g` (`-a hermes-agent` for one agent) | `npx skills update` |

Run `npx skills` with `-g`: without it, it writes the skills into the folder
you are in. Start a new session after installing. An agent picks a skill when
your request matches it; to be sure, name it: "use polestar-triage on #123".

## Commits and pull requests

- Base branch: see [Branches](#branches).
- One change per commit.
- Plain messages that describe the change for the players or authors it
  affects (for example "Westfall: turn in at Sentinel Hill before the farms"), not
  how it was made.
- Commit messages, branch names, pull request titles and descriptions are
  public for good: a pushed commit stays readable by its SHA even after a
  force-push. Like every file in the repository (`tests/wording.test.js`),
  they name no other guide product and never say a route was compared with,
  follows or matches another guide; a route's reasons are our own (walking,
  levels, quest data, players' recordings). Drop such a clause rather than
  swap in another word for it. The words are in `tools/lib/public-text.json`;
  guides and the fix records' own words (a route fix's `why`, a correction's
  `note`) are held to the full list, like messages.
  The *Public text* check reads every pull request's title, description,
  branch name and commits. To check each message before the commit is made,
  turn on the repository's hooks once per clone:

  ```sh
  git config core.hooksPath tools/hooks
  ```

  `tools/hooks/commit-msg` then refuses a message that breaks the rule and
  names the line and rule; `tools/hooks/pre-push` checks the branch name and
  every commit a push would publish that isn't on `origin` yet (commits a
  rebase or merge brings in from `origin` are public already and aren't
  checked again). `node tools/public-text.js <file>` checks any text the same
  way. The maintainers post on issues and pull requests through
  `node tools/issue-comment.js <N> <comment.md> --seen <time>`: it holds the
  comment to the comment rules as well (no local paths, private sources or
  anything personal), stops when someone commented after the newest comment
  read, and applies labels, milestone and close in the same run.
- Behaviour changes come with tests that show the behaviour.
- Each change brings its changelog entry as a file of its own in
  `changes/` (a fragment), not an edit to CHANGELOG.md: with many pull
  requests open at once, they would all edit the same lines. The release
  assembles them into CHANGELOG.md. Write it with

  ```sh
  forge changelog add players --name westfall-sentinel-hill --text "Westfall turns in at Sentinel Hill before the farms (thanks Tom)."
  ```

  (`players`, `authors` or `contributors`: the "For players", "For guide
  authors" and "For contributors" headings), or by hand as in
  [changes/README.md](changes/README.md). `changelog check` (run in CI)
  checks every fragment and `changelog show` prints them as the release will.
  A fix for a reported bug (Discord, an issue, the in-game report) credits
  the person who reported it at the end of its entry, by the name they
  reported under: "(thanks Tom)". A contribution credits its author the
  same way.

## How a pull request is reviewed

A feature pull request first gets its fit answer
([Before you build a feature](#before-you-build-a-feature)); the review
below starts after the yes. Fixes go straight to it.

Every pull request is read for safety **before any of its code is run**:
its tests run Node tools on the maintainer's machine and Lua in the test
client, so running them is already trusting them. The diff is read in full,
generated files included, and the pull request waits while anything below is
unexplained.

- **Money and items leaving the player.** Any use of the mailbox
  (`SendMail`, `SetSendMailMoney`, `SetSendMailCOD`, items attached to a
  mail), trade (`SetTradeMoney`, `AcceptTrade`), the auction house, the guild
  bank, or buying, learning and repairing beyond what the pull request says
  it does, and any hard-coded character or realm name. The known scam is an
  addon that mails gold to someone when the mailbox opens.
- **Code that acts on its own or hides what it does.** `loadstring`,
  `RunScript` or other dynamic code, obfuscated or encoded text, addon
  messages and chat sent without the player asking, hooks on secure
  functions, slash commands that do something other than what they say.
- **The toolchain.** New dependencies or install scripts, `child_process`,
  network access to hosts the project does not already use (wago.tools),
  reading or writing outside the repository (the home folder, tokens, other
  addons' saved data), changes to `.github/workflows`.
- **Data and guides.** Executable code or links hidden in data, guide or
  locale files.

Then the change is reviewed for correctness (tests, the game's limits,
Options toggles off by default for anything that spends, equips or acts for
the player) and merged into its base branch.

**Changes asked in review happen on your pull request,** where you can see
them: as review comments, or, for small fit-ups (a conflict, a format
number, a test), as commits a maintainer pushes to your branch. Keep "Allow
edits by maintainers" ticked. Your commits keep your name either way.

**AI-assisted pull requests:** the model named in the "Model and tool" line
sets how carefully the work is re-verified. Pull requests from smaller or
unnamed models have their claims, generated files and tests re-run before
merge; pull requests that leave the line blank are treated the same way.

## Licence

Contributions to Polestar are under GPL-3.0 ([LICENSE](LICENSE)). Community
addons written by others are separate works; see
[LICENSE-EXCEPTION.md](LICENSE-EXCEPTION.md).
