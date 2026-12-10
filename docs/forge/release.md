# Releasing the addon

`forge release` builds and releases the addon itself; `forge changelog` keeps the changelog fragments.
Both are the `forge-release` crate (`rust/crates/forge-release`). [RELEASING.md](../RELEASING.md) has
the whole release, step by step; this page has the commands.

| Command | What it does |
|---|---|
| `forge release version [<x.y.z>]` | prints the version, or sets it in `package.json`, `guides/pack.json` and every addon TOC |
| `forge release pack [<dir>]` | the release zips and `SHA256SUMS`; given another pack, that pack's zip |
| `forge release notes <x.y.z>` | the release notes (GitHub, CurseForge, Discord) from the version's CHANGELOG.md section |
| `forge release credits` | rewrites `addon/Polestar/Core/Credits.lua` (the Guiding Stars page) |
| `forge changelog add\|check\|show\|build` | the fragments in `changes/`: write one, check them, preview the release, build CHANGELOG.md |

Every command reads the checkout above the working directory (or above the forge binary); `--root
<dir>` names another one. `--help` on each shows its options.

<!-- ci -->
```sh
forge release --help
forge release pack --help
forge release version --help
forge release notes --help
forge release credits --help
forge changelog --help
```

## The version

The version lives in `package.json`, in `guides/pack.json` (the compiler writes it into
`Polestar_Guides.toc`), in `experimental/pack.json` (into `Polestar/Experimental/Pack.lua`) and in the
`## Version` line of every addon TOC.

```sh
forge release version            # print it; exit 1 if a pack.json or a TOC disagrees
forge release version 0.2.0      # set it everywhere; nothing is written when a file has no version to set
```

Versions are `x.y.z`, `x.y.z.hotfix` for an urgent hotfix, or `x.y.z-rc.1` for a release candidate.

## The zips

`forge release pack` in the checkout compiles our guides into `addon/Polestar_Guides` (with its faction
parts, which carry each race's guides and walks, and its texts in the language folders `Polestar_<locale>`)
and Polestar's experimental pack (`experimental/`, with our guides as context) into
`addon/Polestar/Experimental`, then writes to `dist/`:

| File | Contents |
|---|---|
| `Polestar-<version>.zip` | `Polestar` (with `LICENSE` and the players' `README.txt`; inside it, `Experimental/`, Polestar's experimental pack, which `Polestar.toc` lists: off in game only when a player switches it off; left out without `experimental/pack.json`), `Polestar_Guides` and its faction parts, `Polestar_Nav` and its continent parts, `Polestar_FreeMode`, `Polestar_Options`, `Polestar_Skins` (our skins and the Atlas layout), `Polestar_GroundTrail`, `Polestar_GroupFinder`, `Polestar_QuestDB` and `Polestar_ItemDB` when built, `Polestar_Codex`, the language folders `Polestar_<locale>` (guide texts and names). The old `Polestar_Guides_<locale>` and `Polestar_Names_<locale>`, and the folders 0.4.3 folded into others (`FOLDED_ADDONS` in forge-release's `addons.rs`: `Polestar_Looks`, `Polestar_SkinAPI`, `Polestar_TabStyles`, `Polestar_Experimental`, `Polestar_Layout_Atlas`, our `Polestar_Skin_*`, the race parts `Polestar_Guides_<Race>`), are never shipped: `pack` names any left in `addon/` so they get deleted |
| `Polestar_Arcade-<version>.zip` | `Polestar_Arcade` (optional flight arcade games, when `addon/Polestar_Arcade` is present, with its own licences; without its `tools/` scripts, its `curseforge/` images and the standalone addon's `src/FreedoomArcade.toc`: `NOT_SHIPPED` in forge-release's `addons.rs`) |
| `Polestar_Recorder-<version>.zip` | `Polestar_Recorder` with `LICENSE` |
| `SHA256SUMS` | checksums of every written zip, as `sha256sum -c` reads them |

It stops before writing anything when the Codex is not built (`forge data codex`), was built with local
extras, names a local-only source, or names ForeverLevelingBiS (a Codex built before it left, 2026-11);
when an addon's TOC is missing; when our guides or the experimental guides have errors (its
`pack.json` is checked as a community pack's: no `Polestar_` folder, and it must give the id
`polestar-experimental` and the author Polestar); when a leveling guide changed since its
legs were baked, or `guides/legs.json` has no legs for it (either way it would ship without legs; each
such guide is named); or
without reference data (`forge data build`). A TOC or pack.json whose version is not `package.json`'s
is a warning.

`--bake` bakes those guides instead of stopping: only their legs are routed, on the maps
`legs.json` names (`--grid` and `--leffe` must give those maps; a bake on other maps writes nothing),
put into `legs.json` in place (every other guide's legs and the file's order untouched), its hash
updated in `guides/GENERATED.json`, and the guides built again before packing.

The zips are reproducible on every machine: entries in a fixed order (each folder, then its files by
name; hidden files left out), one fixed timestamp (2026-01-01 00:00), and deflate at level 9 through
zlib-rs, whose output is zlib-ng's byte for byte. The earlier Node tool gave the same bytes where Node
used zlib-ng; Node's bundled zlib gives other bytes for the same files.

Given another pack (a folder holding `pack.json`: `<dir>`, `--pack`, or the nearest one above the
working directory), `forge release pack` builds it with our guides as context and writes
`<pack>/dist/<folder>-<version>.zip`, the version taken from its `pack.json`. `--no-data` builds it
without reference data, as `forge guide compile --no-data` does. `experimental/` is refused there:
it ships inside our zip.

## The changelog fragments

Each change's entry is its own file in `changes/` ([changes/README.md](../../changes/README.md)), so
pull requests never touch the same lines of CHANGELOG.md:

```sh
forge changelog add players --text "Walks between zones go through the real tunnels."
forge changelog check            # CI runs this on every pull request
forge changelog show             # what the next release gathers, as a ## Unreleased section
forge changelog build 0.2.0      # writes ## 0.2.0 (<today>) into CHANGELOG.md, deletes the fragments
```

`add` takes the section (`players`, `authors`, `contributors`, `forge`) and the entry from `--text` or
stdin; plain text becomes one list item wrapped at 78 columns, and the file is named after its first
words (`--name` names it). `build` takes `--date YYYY-MM-DD` (default today, UTC) and refuses a version
CHANGELOG.md has already, an empty `changes/` or a faulty fragment.

## The release notes

`forge release notes 0.2.0` writes `dist/notes-0.2.0.md` (GitHub: players' and guide authors'
entries), `dist/notes-curseforge-0.2.0.md` (players') and `dist/notes-discord-0.2.0.txt` (posts of at
most 2,000 characters, Discord's limit without Nitro; `--discord-limit 3900` for a Nitro account, up to
4,000). Each paragraph and list item is joined onto one line, since GitHub shows every line break of a
release's notes, and each file starts with a `[[REPLACE ...]]` line for the intro. The Discord posts
are filled in order: a post ends only where the next block (an entry, or the thanks) would not fit.

Each form's "Thank you" line names the people the entries thank (the names in "(thanks Ann and Bo,
#12)"; issue numbers and words around a name such as "for the report" or "tests by" are left out) and
the release's contributors (the pull request authors and co-authors below), as `data/credits.json`
`names` shows them, once each, never anyone in `exclude` (the maintainer) or a bot.

The GitHub notes end with a `## Contributors` section, "Thanks to everyone who made 0.2.0: @a, @b, @c.",
every GitHub login that contributed to THIS release, alphabetical ignoring case: GitHub lists everyone
@mentioned in a release's notes as a contributor on it (and notifies them when it is published).
`forge release notes` needs `gh` logged in for it, builds the list for the range from the previous
release tag to the release ref (`--since <tag>`, default the newest `vX.Y.Z[.N]` tag below the version;
`--release-ref <ref>`, default the tag `v<version>` when it exists, else `HEAD`), and prints each login
with why. What the previous release already carried under another id is not in the range: a commit
whose change a commit only the previous tag has also makes (a hotfix branch not merged back), and, when
the previous release is a hotfix (`vX.Y.Z.N`) merged back, a commit with the same author, author date
and subject as one of its picks (`git cherry-pick` keeps all three). The release after a hotfix does
not thank it again for what the hotfix fixed either: an issue a pick names, or that only a pull request
shared with the picks (a maintainer's batch pull request gives the hotfix some commits and the next
release the rest) closes, is the hotfix's. The rules are the Guiding Stars page's
([The credits](#the-credits)), cut down to the range:

- the author of a pull request merged into the range: GitHub ties a commit of the range that carries
  work (not a merge commit), or the commit a hotfix pick was cherry-picked from (`git cherry-pick -x`),
  to its pull request, or a merge commit of the range is its "Merge pull request #N from ..." (through
  either parent, so a pull request merged into a rollup branch that then merged into next counts, when
  one of its own commits is in the range); the author of a closed pull request folded into the range
  with its authorship kept, and of an open one whose head commit is in the range;
- the accounts GitHub resolves for the `Co-authored-by` trailers of a range commit (a tool's no-reply
  trailer, such as an assistant's, is no one; the git author is the pull request's author);
- the reporter of an issue the release closes whose report counts (`useful_report`, as for the page):
  closed by a pull request of the range, named by a range commit (`(#123)` in its subject, or
  `Fixes #123` in its body), or open and closed by an open pull request folded into the range. A report
  the Discord bot relayed (filed under the maintainer's account) counts only when
  `data/credits.json` `github` maps its Discord name to a login (`"github": { "Pip": "PipGH" }`,
  names matched ignoring case, for a player who told us their login); otherwise it stays on the
  Guiding Stars page only;
- the people whose `ideas` entry's pull request or issue is in the range, when their name is a login
  GitHub knows from the repository's pull requests and issues (a name that merely looks like a login is
  never tagged). A translator is tagged like any author, through their pull request or co-authored
  commit; a locale file that changed without them (new keys synced by the maintainer) tags no one;
- never the maintainer, bots, or anyone in `exclude` (or shown under a name `exclude` lists).

A hotfix gets the same section from its picks. The CurseForge and Discord notes have no such section.

## The credits

`forge release credits` rewrites `addon/Polestar/Core/Credits.lua` from `data/credits.json` (the
supporters, highest total first; amounts are never stored) and the pull requests and issues on GitHub,
fetched with the GitHub CLI (`gh`, logged in):

- contributors by merged or folded pull requests, most first. Folded means on the release ref:
  `--release-ref <git ref>`, as git in the checkout names it, default `HEAD` (run it on the release's
  integration branch, or name that branch, e.g. `--release-ref origin/dev-040`). A closed pull request
  counts as folded when one of its commits is on the ref with its authorship kept: the same author
  email, and a subject that starts with the pull request commit's headline (a contributor's work
  cherry-picked into a maintainer's branch, as the 0.3.6 hotfix did). An open pull request, a draft
  too, counts as folded when its current head commit is on the ref: a batch merged it at its exact head,
  and the release's push to `next` will mark it merged. One whose author pushed again after the batch
  doesn't count until the batch takes the new head. A folded pull request counts at its closing time
  (closed) or its head commit's date (open), and each pull request counts once, so one that GitHub
  marks merged while the command runs isn't counted twice;
- the top 40 bug reporters by useful reports, most first, ties to whoever reported first. The reporter
  is the Discord name in the bot's first line ("**Reported by <name> on [Discord](...)**", unescaped
  and folded to NFKC so styled letters show in the game's fonts), else the GitHub login that opened
  the issue. A report counts when it is labelled `confirmed` or `fix-merged`, or was closed as
  completed by a fix: a pull request that closed it, a `released:*` label, or a comment by the
  repository's owner, a member or a collaborator saying it is fixed ("not fixed" and "isn't fixed
  yet" don't count). An issue still open counts when an open pull request folded into the release ref
  closes it (GitHub closes it when the release reaches `next`, after the page is written). It never counts when closed as a duplicate or not planned, labelled
  `duplicate`, `invalid`, `wontfix` or `resolution:*`, still labelled `needs-info` or `stale`, or a
  feature request (`enhancement` without `bug`).

Without GitHub it adds:

- the translators: every locale's `translators` in `rust/crates/forge-guide/src/locales.rs` (kept
  equal to `tools/lib/i18n/locales.js`), in the locales' order, each with its locale and its
  `language` (English), which the page shows through the interface strings (`forge i18n sync` adds
  the languages as keys), so a translator added there shows on the next run;
- the ideas: `data/credits.json` `ideas`, people whose idea shipped though someone else built it,
  `{ "name": "<login or name>", "ref": <pull request or issue number> }`, in the order they shipped;
  the page shows each name with `#<ref>`.

Bots, names with no letter or digit, and the logins and names in `exclude` are left out (the
maintainer's login and Discord name, and anyone who asked not to be listed); `names` maps a login or
Discord name to the name shown, and two names that differ only in case are one person. `exclude` and
`names` apply to the translators and the ideas too.
