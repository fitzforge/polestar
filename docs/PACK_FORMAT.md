# Community addon format

The contract between a community addon and Polestar, for anyone building
tools of their own. Authors who use Polestar's tools never write any of this
by hand: they write `pack.json` and `.guide` files
([GUIDE_FORMAT.md](GUIDE_FORMAT.md)) and `forge guide compile` writes the rest.
The handbook is [PACKS.md](PACKS.md).

> [!TIP]
> Building a tool that generates guides? The simplest path is to write a
> pack (`pack.json` and `.guide` files) and let `forge guide lint`,
> `polestar playtest` and `forge release pack` check and build it. Write the
> addon described below yourself only when that is not an option.

**On this page:** [`pack.json`](#packjson) ·
[The addon](#the-addon) · [TOC fields](#toc-fields) ·
[Rules Polestar enforces](#rules-polestar-enforces) ·
[Polestar's own extra packs](#polestars-own-extra-packs) ·
[Format 3](#format-3) · [Format 4](#format-4) · [Format 5](#format-5) · [Format 6](#format-6) · [Format 7](#format-7) · [Format 8](#format-8) · [Format 10](#format-10) · [Format 11](#format-11) · [Format 12](#format-12) · [Format 13](#format-13) · [Format 14](#format-14) · [Import strings](#import-strings) · [Versioning](#versioning)

A community addon is an addon for World of Warcraft: Forever that depends
on Polestar and registers guides with it. It is built from a pack: a folder
with a `pack.json` and `.guide` files. In the format, every such addon is a
pack; Polestar's own guides are a pack too (`Polestar_Guides`, pack id
`guides`), and so are its experimental guides (inside `Polestar`,
`Polestar/Experimental`, [below](#polestars-own-extra-packs)).

## `pack.json`

The pack's manifest, in the root of the pack's folder. Every tool works on
the pack folder given as its one argument (`forge guide lint ../joe-routes`) or
with `--pack <dir>`, else on the nearest `pack.json` in the current folder or
a parent.

```json
{
	"id": "joe-routes",
	"title": "Joe's Routes",
	"author": "Joe",
	"version": "1.2.0",
	"license": "CC-BY-4.0",
	"website": "https://github.com/joe/joe-routes",
	"source": "Written from my own play",
	"folder": "PolestarPack_JoesRoutes"
}
```

| Key | Required | Value |
|---|---|---|
| `id` | yes | the pack id: `^[a-z0-9][a-z0-9-]{1,31}$` (2 to 32 lower-case letters, digits and hyphens, starting with a letter or digit), not reserved (below) |
| `title` | yes | shown to players; at most 64 characters |
| `author` | yes | shown to players; at most 64 characters |
| `version` | yes | one word of letters, digits, `.`, `+` and `-`, starting with a letter or digit, at most 32 characters (`1.2.0`) |
| `license` | yes | the licence of the pack's guides, as an SPDX id where one exists (`CC-BY-4.0`, `CC0-1.0`, `MIT`, `GPL-3.0-only`); at most 64 characters |
| `website` | no | `https://` or `http://` address; at most 200 characters |
| `source` | no | where the guides come from, in the author's words; at most 200 characters |
| `notes` | no | one line for the AddOns list, shown when the player points at the pack there; at most 200 characters (default "Community addon for Polestar by <author>") |
| `folder` | no | the addon's folder name: 1 to 64 letters, digits, `_` and `-`, not `Polestar` and not starting with `Polestar_` (in any case: those are Polestar's own, [below](#polestars-own-extra-packs)); default `PolestarPack_` and the title in CamelCase (`Joe's Routes` → `PolestarPack_JoesRoutes`), or the id when the title has no letters or digits |
| `load` | no | `on-demand`, for a large pack: each faction's guides are written into a part of their own (`<folder>_Alliance`, `<folder>_Horde`) that Polestar loads for a character of that faction, and every guide's steps as source, read when the guide is opened and given back when no tab shows it (as our pack's side shelves, [Format 8](#format-8)). The pack is then written in format 8 at least. A guide with a `class` header that goes into a race part registers only for that class, as in any pack; elsewhere it registers for every character. Without `load` the pack is one addon loaded whole. |

Every value is a string on one line. A missing required field, or a value
that breaks these rules, is a lint error; an unknown key is a warning; a `|`
in a displayed value is a warning (it prints literally in game).

The pack folder holds `pack.json`, the `.guide` files in any layout,
`drafts/` (Recorder drafts, compiled only with `--include-drafts`), `dist/`
(build output) and the picture files its `image` lines name (`.tga` or
`.blp`, at any path inside the folder, such as `media/`). The compiler reads
every `.guide` file under the folder except in `dist/`, `drafts/`,
`node_modules/` and folders whose name starts with a dot.

## The addon

`forge guide compile` writes `dist/<folder>/` (ours: `addon/Polestar_Guides/`):

```
PolestarPack_JoesRoutes/
  PolestarPack_JoesRoutes.toc
  Pack.lua           Polestar.RegisterPack({ ... })
  MapFrames.lua      Polestar.RegisterMapFrames({ ... }, "joe-routes")
  Guides.lua         one Polestar.RegisterGuide({ ... }) per guide
  LICENSE-DATA.txt   the reference data sources the guides draw on
  LICENSE.txt        the pack folder's LICENSE, copied as is (only when it has one)
  media/cave.tga     each picture an `image` line names, at its path in the pack folder
PolestarPack_JoesRoutes_deDE/   one texts addon per language the pack translates
  PolestarPack_JoesRoutes_deDE.toc
  Texts.lua          Polestar.RegisterGuideTexts("deDE", "joe-routes", { ... })
  LICENSE.txt        as above
PolestarPack_JoesRoutes_Orc/    one race part per race the pack's class chains or baked legs are for
  PolestarPack_JoesRoutes_Orc.toc
  Guides.lua         those guides' Polestar.RegisterGuide({ ... }) calls (a race with class chains)
  Legs.lua           Polestar.RegisterLegs("joe-routes", "<grid>", { ... }) (format 7: baked legs)
  LICENSE.txt        as above
```

**Race parts.** A leveling guide (category `Leveling` or none) with both a
`class` and a `race` header, one class's chain through the game, ships in
`<folder>_<race file>` for each race it names (`Orc`, `Scourge`, `NightElf`,
...), not in the pack's own `Guides.lua`: one chain per race and class adds
up to tens of megabytes, and a character only needs its own race's. Polestar
loads the player's race part once the pack's own files are in, and no other;
its guides register into the pack. Its TOC carries `## LoadOnDemand: 1`,
`## Dependencies: Polestar, <folder>`, `## X-Polestar-Part: <pack id>` and
`## X-Polestar-Race: <race file>` with the generated-folder marker. A
part is written for memory: each guide registers only for a character of
one of its classes (`if Polestar.PartWants({ "WARRIOR" }) then register()
end`), and carries its steps as one Lua source string, `stepsSrc = "return
{ ... }"`, with `stepCount` (and `groupQuests`, the quests its steps ask
about with `when group`). The first read of the guide's `steps` runs the
string, checks the steps and writes their texts in the client's language as
at registration; a guide no tab shows any more gives its steps back
(`Polestar.Guides.Release`), so a character holds its own route's headers
and the guides it has open, about 2 MiB, not every route of its race. The
pack's `MapFrames.lua` and format cover the parts' guides too. `compile`,
`install` and `dev` write and replace a race part by the same rule as a
texts addon (its marker and `X-Polestar-Part`) and remove the one of a race
the pack no longer has a chain or baked legs for. A race part also carries
the baked legs of the leveling guides that race may follow, in `Legs.lua`
([Format 7](#format-7)); a race with legs and no class chain gets a part
with `Legs.lua` only. Polestar's own pack also splits its other guides by
faction ([Format 8](#format-8)), and since 0.4.3 writes no race parts: each
race's guides and legs go into its faction's part (Skyborne's into both) as
`Guides_<race file>.lua` and `Legs_<race file>.lua`, listed in that part's
TOC, each starting with `if not Polestar.IsPlayerRace("<race file>") then
return end`, so a character still reads only its own race's (#3507: two
folders where there were eleven).

**Retired guides.** A pack folder's `retired.json`, a list of guide ids
(`["forever/horde/02-the-barrens", ...]`), names the guides a new route set
replaced. `Guides.lua` ends with `Polestar.RetireGuides("<pack id>", { ...
})`, and a character whose saved tab holds one of them opens, at login, the
pack's leveling guide for it now (the one the guide menu would suggest at
its level), whose progress is read from the quest log. An entry may name
the guide an old id became instead, `{ "id": "<old id>", "to": "<new id>" }`
(a guide moved to another folder): its saved tab opens that guide when the
character's faction has it (`["<old id>"] = "<new id>"` in the call's table;
a Polestar from before reads past it). A retired id that is still one of the
pack's guides warns; a `to` that is none of them is an error. Polestar's own
packs keep every id they have shipped in `guides/ids.json`: one that is no
longer a guide must be retired (forge-guide's `retired_ids` test, #3924).

**Faction part index.** Polestar's own pack's `Guides.lua` also lists the
guide ids each faction part registers, `Polestar.PartGuides("guides", {
["Alliance"] = "\n<id>\n...", ["Alliance_Human"] = "...", ... })` (a key per
faction, and per faction and race for guides of one race), so a saved tab
loads the other faction's part only for a guide that part has for the
character; a tab of a guide no part has loads nothing (#3924).

**Texts addons.** A pack whose `locales/<locale>/` folder holds translations
(docs/TRANSLATING.md, "Guide texts") gets, beside its folder, one
load-on-demand addon per language, `<folder>_<locale>`. Polestar loads the
client's own once the pack's files are in, and no other: a German client
never reads the French texts. Its TOC carries `## LoadOnDemand: 1`,
`## Dependencies: Polestar`, `## X-Polestar-Texts: <pack id>` and
`## X-Polestar-Locale: <locale>` with the generated-folder marker, and
`Texts.lua` makes one call:

```lua
Polestar.RegisterGuideTexts("deDE", "joe-routes", {
	pack = { ["Joe's Routes"] = "Joes Routen" },   -- the pack's title and notes, its guides' folders
	guides = { ["joe-routes/elwynn"] = { ["{npc:240} stands outside the inn."] = "{npc:240} steht vor dem Gasthaus." } },
})
```

Each table maps a text's English, name tokens and all, to its translation;
a text without one shows in English. `compile`, `install` and `dev` write
and replace a texts addon folder by the same rule as the pack folder (its
marker and `X-Polestar-Texts`), and remove the one of a language the pack no
longer translates; `pack` puts each into the zip as a folder of its own.

The file set is fixed: a new guide changes `Guides.lua`, never the file list,
so `/reload` shows every change and only a pack's first install needs a
restart of the game (`LICENSE.txt` is a text file the game never loads); so
does the first texts addon of a language, below.
Each guide's table is built inside its own function in `Guides.lua`, so Lua
5.1's constant limit applies per guide.

### TOC fields

```
## Interface: 16001
## Title: Polestar Community: Joe's Routes
## Notes: Community addon for Polestar by Joe
## Author: Joe
## Version: 1.2.0
## Category: Polestar
## Group: Polestar
## Dependencies: Polestar
## X-Polestar-Pack: joe-routes
## X-Polestar-Format: 3
## X-Polestar-Needs: 0.2.5
## X-License: CC-BY-4.0
## X-Website: https://github.com/joe/joe-routes
# Generated by `forge guide compile` from pack.json and the .guide files. Do not edit: rebuild with that command.

Pack.lua
MapFrames.lua
Guides.lua
```

| Field | Value |
|---|---|
| `Interface` | copied from `addon/Polestar/Polestar.toc` at build time |
| `Title` | "Polestar Community: " and `pack.json` `title` (the title alone when it already starts so), so the AddOns list reads the addon as a community addon. Community addons built before this prefix carry "Polestar Pack: " until rebuilt; Polestar recognises both. Polestar's own menus show the title without it. Polestar's own pack (`guides`) gets no prefix |
| `Author`, `Version` | from `pack.json` |
| `Notes` | `pack.json` `notes`, else "Community addon for Polestar by <author>" |
| `Category` | `Quests`, Polestar's category in the AddOns list |
| `Group` | `Polestar`: the AddOns list shows the pack under Polestar's own entry, beside Polestar's own addons. Not written for Polestar's own pack |
| `Dependencies` | `Polestar`: the client loads Polestar first |
| `X-Polestar-Pack` | the pack id. Polestar lists every addon carrying it on the Community guides page, loaded or not |
| `X-Polestar-Format` | the pack format (below) |
| `X-Polestar-Needs` | the first Polestar version that reads that format, so an older Polestar can say which version the pack needs |
| `X-License` | `pack.json` `license` |
| `X-Website` | `pack.json` `website`, only when given |

The comment line is the **generated-folder marker**, and with
`X-Polestar-Pack` it makes the folder rule: `compile` (its output folder),
`install` (`dist/<folder>/` and the folder in AddOns, where a symlink is
replaced without the check) and `dev` (the folder
in AddOns) write a pack folder only when it is absent, empty, or carrying
the generated marker and no other pack's id. Anything else is refused: a
folder without the marker as "not a generated community addon", one generated
for another pack as holding that pack, with the hint to set `folder` in
`pack.json`. `pack` builds a community addon's zip in memory, and `play` writes
into a new temporary folder, so neither touches an existing pack folder.

## Rules Polestar enforces

`Core/Guides.lua` applies these at registration; lint reports the same ones
before a pack is built (`rust/crates/forge-addontest/tests/addontest/packs-parity.rs` holds the two together).

1. **Ids.** Pack ids match `^[a-z0-9][a-z0-9-]{1,31}$`; `guides`, `forever`,
   `lookup`, `draft`, `polestar`, `imported` and `polestar-experimental` are
   reserved: lint refuses them in a `pack.json`, and Polestar a pack or an
   imported guide that uses one. Only `guides` (from the addon
   `Polestar_Guides`) and `polestar-experimental` (from `Polestar`, its
   `Experimental/` files, [below](#polestars-own-extra-packs)) belong to an addon, and only that one
   may register it. Every guide id starts with `<pack id>/`, except in
   Polestar's own packs: `guides` owns `forever/` and `draft/`, Polestar's
   internal `lookup` pack owns `lookup/`, and `imported` (the guides pasted as
   import strings, below) owns every `<author>/` that is a valid pack id
   nobody reserves.
2. **No overrides.** A guide id outside its pack's prefix is refused. A pack
   may register one of its own ids again, which replaces that guide. An id a
   guide of another pack already holds is refused too ("Guide <id> was
   refused: <pack> already holds that id."): only an imported guide can
   share a prefix with a pack.
3. **Clashes.** A pack whose id is already registered is refused whole, and
   the problem names both addons; a pack with a reserved id is refused whole
   with "Pack id <id> is reserved for Polestar.". Either way the guides and
   map frames its files register for that id while it loads are dropped,
   never given to the holder, and the dropped guides are counted in the
   problem. A pack with a malformed id, no `format` or a required field
   missing is refused too ("Pack id <id> is not valid: …", "The pack is
   missing <field>."), and its guides are dropped without a problem each.
   A guide registered before its pack is refused (listed once the pack
   registers); one for a pack that never registers is ignored, since there
   is no row to list it on.
4. **Map frames.** A pack may add Era map frames for maps Polestar's lack; for
   a map both cover, Polestar's win whatever the load order (lint warns when
   the bounds differ). Frames for a pack that is not registered, or was
   refused, are dropped.
5. **Format.** A pack declaring a format Polestar does not read is refused
   whole, with the status `too-new` and "Needs Polestar <X-Polestar-Needs> or
   newer." ("Needs a newer Polestar." when its TOC has no
   `X-Polestar-Needs`). An unknown verb or a malformed field inside a known
   format refuses only that guide.
6. **Visible problems.** Every refusal is recorded against its pack with a
   kind: `pack-refused` (the pack), `guide-refused` (one guide, with its id),
   `no-guides` (the addon loaded but registered no guides, usually a Lua error
   in its files). The Community guides page shows them.
7. **Text prints literally.** Every string a pack registers is escaped once,
   at registration (`|` doubled), so colour and link codes do not work. A
   guide's ids (`id`, `pack`, `next`, `nextChoices`) are left as written.
8. **Missing guides keep their place.** Saved tabs of a guide whose pack is
   missing or switched off reopen in their old place when it comes back.
9. **Packs on disk.** At login Polestar lists every addon whose TOC carries
   `X-Polestar-Pack`, loaded or not, with a status. A registered pack is
   `on`, `off` (switched off on the Community guides page), `refused`, `too-new`
   (a newer format) or `broken` (registered no guides). One that never
   registered is, in this order of precedence, `too-new`, `disabled` (turned
   off in the AddOns list), `off` or `on` (it loads on demand, below),
   `not-loaded` (the client did not load it: out of date, a dependency
   missing) or `broken`.
10. **Packs that load on demand.** A pack whose addon the client loads only
    on demand (`## LoadOnDemand: 1`; `forge guide compile` writes it for no
    community addon), and Polestar's own experimental pack, whose
    `Guides.lua` hands its guides to `Polestar.DeferGuides` (below; until
    0.4.3 it was such an addon, `Polestar_Experimental`), are `off` until the
    player switches them on on the Community guides page (or, for
    Polestar's experimental pack, chooses one of its guides at a route
    choice, below; it is on by default). Switching one on loads the addon,
    or runs the experimental pack's guides (never in combat: then once the
    fight ends), and its guides come in without a reload; while it stays on
    it loads at every login, before the saved tabs reopen. Switched off, its
    guides hide; from the next login it no longer loads. Left off, it costs a
    login its row and nothing more. Its row shows no guide count until it has
    loaded, and one whose addon the client could not load is `not-loaded`,
    with the reason. The switch is kept per account (`PolestarDB.packs[id].on`).

Only guides of packs that are on are shown, searched and suggested.
Suggestions come from Polestar's guides unless the player picks a pack under
**Suggest guides from** on the Community guides page; only packs with Leveling
guides are offered there, never Polestar's experimental pack, and Polestar's
guides fill in where the chosen pack has nothing for the character.

## Polestar's own extra packs

Besides `Polestar_Guides`, the release zip carries one more pack of
Polestar's own: **Polestar Experimental** (`Polestar/Experimental` inside
`Polestar`, pack id `polestar-experimental`; its own folder
`Polestar_Experimental` until 0.4.3), guides for Forever's new zones while
they are in testing (alpha). It is built from `experimental/` in the
checkout (`pack.json` and `.guide` files) by `forge release pack`, and by
`forge guide compile experimental` (`polestar regen` runs it) into
`addon/Polestar/Experimental/`, which is committed like `Polestar_Guides`.
It has no TOC: `Polestar.toc` lists its `Pack.lua`, `MapFrames.lua` and
`Guides.lua`, whose guides are wrapped in
`Polestar.DeferGuides("polestar-experimental", function() ... end)` and
come in the first time the pack is shown (at login while it is on, or when
the player switches it on), never in combat.

- Its `pack.json` is checked as a community pack's: the folder rule still
  refuses `Polestar_` for it as for every pack, so it leaves `folder` out;
  it gives the id `polestar-experimental` and `"author": "Polestar"`, and
  the build names the folder. That id is reserved (rule 1): only this
  `pack.json` may give it, read from `experimental/` beside `guides/` in the
  checkout (`forge guide lint`, `polestar playtest` and the other pack
  commands know it), and in game only `Polestar` may register
  it. Its `version` follows the release: `forge release version` sets it as
  it sets `guides/pack.json`'s.
- Its guides are linted and compiled as another pack's
  (`forge guide lint experimental`), with our guides as context, so `next`
  may hand over to one of ours. `forge release pack` stops on an error in
  them, and leaves the folder out when `experimental/pack.json` is missing.
  `forge release pack experimental` is refused: it ships inside our zip.
- Its TOC is Polestar's: the title as written ("Polestar Experimental",
  without "Polestar Community: "), the AddOns list in every client language,
  `## Author: Polestar` (the Polestar Client updates it with Polestar's
  other folders), and `## LoadOnDemand: 1`, so rule 10 applies: off until
  the player switches it on, or chooses one of its guides at a route choice.
- Its guides are never suggested and never part of the route by themselves:
  **Suggest guides from** never offers the pack, a saved choice of it counts
  as Polestar's own guides, and its guides' route choices are never offered.
  The player opens one from the guide menu, under Community guides, or
  chooses it where one of our guides offers it.
- **Offered by our route choices.** One of our guides may offer one of its
  guides as one more route option: a second `next` line (GUIDE_FORMAT,
  "Route choices"), never the first, which stays the default. `forge guide
  compile` (and `lint`) reads `experimental/` beside our guides, checks each
  such id (known, the guide's faction, not the default line) and writes the
  **experimental index** after Polestar_Guides' guides in its `Guides.lua`:
  one `Polestar.RegisterExperimental({ ... })` call (Core/Guides.lua), an
  entry per offered guide, in id order, with its header as its guide
  registers it (`id`, `pack`, `title`, `faction`, `races`, `classes`,
  `minLevel`, `maxLevel`, `factionLevels`, `zone`, `zoneName`, `pitch`, `pros`, `cons` and the
  `names`/`written` those texts use) and its route until it hands back to one
  of ours: `topLevel` (the highest `maxLevel` on the way), `questIds` (its
  accepts, each once; another faction's lines and a dungeon run's steps,
  `when dungeon`, left out), `joins` (our guides its route hands back to),
  `start` (its first located goal: travel time), `focus` (its first goal on
  its zone's map: the card's art), and `viaMap` / `via` (the zone its way in
  goes through first, when not its own: a detour's). The Era frames of those
  points' maps join `MapFrames.lua`.
  While the pack is off, the route choice shows the option from the index;
  it is never recommended, never the one option taken without asking, and
  the hand-off, the catch-up and the hand-in plan leave it out until the
  player chose it and its guides are in. Choosing it switches the pack on
  (rule 10), with nothing to install.

## Format 3

The format the compiler writes for a pack whose guides have no `when` (on a
step or a `next` option), `along` or `label`, and whose `level` goals have no
`frac` (format 4, below). Format 2 is format 1 with the two `group`
keys (a guide's and a goal's) and a guide's `reward` and `why`, marked
"format 2" below; Polestar 0.2.4 and later read it. Format 3 is format 2
with **name tokens** in the texts and a guide's `names`, marked "format 3"
below; Polestar 0.2.5 and later read it. A format 1 or 2 pack is the same
without them and keeps loading.

**Name tokens** (format 3). The game's names inside the texts a player reads
(a guide's `title`, `why`, `pitch`, `pros`, `cons` and reward `text`; a
step's `title` and `note`; a goal's `note` and `text`) are written
`{kind:id}`: `{npc:240}`, `{object:68}`, `{item:1528}`, `{quest:176}`,
`{zone:1429}` (a uiMapID), `{area:87}` (an AreaTable ID), `{spell:5487}`,
`{faction:72}`, `{skill:182}` (a profession's skill line). Polestar shows
each as the game names it in the client's language (Polestar.Names, the
client's map and area names, the profession's translation), else as the
guide's `names` give it, so an English client reads the text as its author
wrote it (a text that spells a name otherwise, "Dendrite" for Dendrite
Starblaze, is in the guide's `written` with the author's words). The
compiler writes the tokens (GUIDE_FORMAT.md, "Names in
texts"); an older Polestar would show them as written, hence the format.

## Format 4

Format 3 with a step's **`when`**: the conditions checked during play
(GUIDE_FORMAT.md, "Conditions checked during play"), a step's **`along`** and
**`label`** (GUIDE_FORMAT.md, "Along the way"), a `level` goal's **`frac`**:
a point inside the level, and a guide's **`nextWhen`**: conditional
hand-offs (GUIDE_FORMAT.md, "Conditional hand-offs"). Polestar 0.2.6 and
later read it.
The compiler writes a pack in format 4 only when its guides use one of them;
any other pack stays in format 3, so the Polestar it needs does not change. An
older Polestar would show every conditional step to every character, stop the
route at every along step, count `level 12.5` done at level 12 and offer every
`next` option (it ignores keys it does not know), hence the format.

`when` is a list of predicates, each a table with its kind `k`, `neg = true`
to turn it around, and the kind's keys; a step applies while all of them
hold:

| `k` | Keys | Holds when |
|---|---|---|
| `"level"` | `op` (`"<"`, `"<="`, `">"`, `">="`), `n`; optional `frac` (0 < frac < 1) | the character's level compares so with `n`; with `frac`, the level plus the share of it done (XP / XPMax) compares so with `n + frac` |
| `"onquest"` | `q`: a list of quest ids | any of them is in the log |
| `"complete"` | `q` | the quest is in the log, ready to turn in |
| `"turnedin"` | `q` | the quest is handed in |
| `"available"` | `q`; optional `minLevel`, `pre`, `preAll`, `closedBy`, `parent` (as on an `accept`) | the quest is not in the log or done, the level is reached, one of `pre` and every one of `preAll` is done, `parent` is in the log, and none of `closedBy` is in the log or done |
| `"has"` | `item`; optional `n` (default 1) | the bags hold `n` or more |
| `"upgrade"` | `item` | Polestar's gear advice rates the item an upgrade for the character now (`Gear.IsUpgrade`); an item it cannot judge, or gear advice turned off, counts as one |
| `"zone"`, `"subzone"` | `name`; optional `area` | the zone (subzone) text reads as the area's name in the client's language, or as `name` |
| `"bound"` | `name`; optional `area` | the bind location reads so |
| `"dungeon"` | `name`; optional `map` (the instance's Map.csv id) | the character runs the dungeon with that `map` in leveling guides (its answer for that dungeon, else its answer for every dungeon, Skip at first; unanswered with Ask me, a step with work now holds and asks); without `map` it never holds |
| `"done"` | `label`: a step label of the same guide (format 5) | the step so labelled applies, its goals are done and it was not skipped (by the player, a failed `when` or a `skipto` jump); refused in `nextWhen` |
| `"skill"` | `name`, `n`; optional `skillLine` (format 5) | the character's rank in that profession is `n` or more; one not learned is rank 0 |
| `"cooldown"` | `item` or `spell` (format 5) | the item or spell is on cooldown for more than the global cooldown (1.5 s) |
| `"knows"` | `spell` (format 5) | the character knows the spell (`Compat.IsSpellKnown`, else `Compat.IsPlayerSpell`) |
| `"taxi"` | `name`; optional `node` (format 10) | the character knows that flight path ([Format 10](#format-10)) |
| `"rep"` | `faction` (the faction's id), `standing` (1 Hated .. 8 Exalted); optional `name`, `points` (format 11) | the standing with the faction is `standing` or higher (`Compat.GetFactionStanding`); with `points`, that many points into `standing`, or any higher standing. A faction the character has not met is below every standing |
| `"buff"` | `spell` (format 11) | the player has the aura of that spell id, a buff or a debuff (`Compat.PlayerHasAura`); while the client refuses to say, neither `buff` nor `!buff` holds |
| `"equipped"` | `item` (format 11) | the player wears the item (`Compat.IsItemEquipped`); while the client cannot say, neither `equipped` nor `!equipped` holds |
| `"indoors"` | nothing more (format 11) | the player is indoors (`Compat.IsIndoors`); while the client cannot say, neither holds |
| `"party"` | nothing more, or `n` (format 14) | the player is in a party of `n` or more players, 2 without `n` (`Compat.PartySize`: the players of the group, the player among them; 0 alone or in a raid) |
| `"group"` | `q` (format 5) | the player answered "do it" for that group quest (`CharState().groupQuests[q] == "do"`); unanswered, the step applies and is not done, so the route waits there; refused in `nextWhen` and `skipto` |

```lua
{ title = "Back to Gornek", when = { { k = "onquest", q = { 788 } }, { k = "level", op = "<", n = 6 } }, goals = { ... } }
```

A `when` that is not a non-empty list, or a predicate of another kind or
without its keys, refuses the guide. Polestar 0.2.6 reads every kind above
but `"money"`, `"dungeon"`, `"upgrade"`, `"done"`, `"skill"`, `"cooldown"`, `"group"` and `"knows"`, which came after it: a guide with one, on a
step or a `next` option, is written in format 5, so 0.2.6 says the pack needs
Polestar 0.3.0 instead of refusing the guide ("bad when"). `"taxi"` came with
Polestar 0.4.0 the same way (format 10), `"party"` with 0.5.0 (format 14).
Once the route has moved past a step,
Polestar stores whether its `when` held (per character, guide and step) and
reads that from then on.

`label` is a string, the step's name, unique in the guide. `along` is
`true`, or the `label` of a later step: the route passes over the step, and
its open goals are listed under the steps after it until they are done or
the route reaches that labelled step.

```lua
{ title = "Boars on the way", along = "camp", goals = { ... } },
{ title = "Goldshire", goals = { ... } },
{ title = "Back at the camp", label = "camp", goals = { ... } },
```

A `label` that is not a string or names a second step, or an `along` that
is neither `true` nor the label of a later step, refuses the guide ("step N:
bad label", "step N: duplicate label <name>", "step N: bad along").

`frac` on a `level` goal (format 4) is the share of the level's XP the goal
asks for, a number with 0 < frac < 1: `{ t = "level", level = 12, frac = 0.5 }`
is done at level 12 with XP / XPMax >= 0.5, or at any later level. A goal's
`frac` outside that refuses the guide ("bad frac"); a `level` predicate's,
"bad when".

`nextWhen` maps a `next` option to its predicates, the same tables as a
step's `when`: `{ ["joe-routes/barrens-early"] = { { k = "level", op = "<", n = 12 } } }`.
Every key must be one of `nextChoices`, which the compiler writes whenever
`nextWhen` is there, even for one option. Polestar offers an option only
while its predicates hold, checked on the character's live state each time
it lists the options; with one option offered it goes on to it without
asking, with none the guide ends there. Nothing is stored. A `nextWhen` that
is not a table, a key that is not in `nextChoices` or a malformed predicate
list refuses the guide.

## Format 5

Format 4 with the **`money`**, **`task`**, **`enter`**, **`cast`**, **`abandon`** and **`destroy`** goals, the **`money`**,
**`dungeon`**, **`upgrade`**, **`done`**, **`skill`**, **`cooldown`**, **`group`** and **`knows`**
`when` predicates (on a step or a `next` option; `done` on a step only) and a step's
**`skipto`** jumps. Polestar 0.3.0 and later read it.
The compiler writes a pack in format 5 only when its guides use one of them;
any other pack stays in format 3 or 4. A 0.2.6 client accepts a format-4 pack
and then refuses a guide with an unknown verb or predicate, so these features
need their own format rather than joining format 4.

`money` goal: `{ t = "money", money = <copper> }`. Done once the character
holds at least that many copper; stays done for the rest of its step even if
spent. The guide window reads "Have at least 1s 50c".

`task` goal: `{ t = "task", text = "<text>" }`. Done only by the player's
tick; holds its step until then (with `optional = true` it never holds). May
have coordinates (`map`, `x`, `y`). A goal whose `text` is not a string
refuses the guide.

`enter` goal: `{ t = "enter", location = "<Place>", area = <AreaTable id> }`.
Done while the zone or subzone text is the client's name of `area` (without
one, `location`), and latched once its live step had it. May have
coordinates, which only point the arrow. A goal whose `location` is not a
string refuses the guide.

`cast` goal: `{ t = "cast", spell = <spellId>, spellName = "<Name>" }`. Done
when the player's own cast of that spell succeeds (`UNIT_SPELLCAST_SUCCEEDED`)
while the goal is open: its step is the one the guide is at or in view, or an
along step listed under it. The tick is kept like the player's own. A goal
without a numeric `spell` or a string `spellName` refuses the guide.

`money` when predicate: `{ k = "money", op = "<" | "<=" | ">" | ">=", n = <copper> }`.
Like the `level` predicate but compares the character's money in copper.

`done` when predicate: `{ k = "done", label = "<label>" }`, the label of a
step of the same guide (GUIDE_FORMAT.md, "Jumps"). A label no step carries
refuses the guide ("step N: bad when"), as does `done` in `nextWhen` ("bad
nextWhen").

`skill` when predicate: `{ k = "skill", name = "<Profession>", skillLine = <id>, n = <rank> }`.
Holds while the character's rank in the profession is `n` or more (one not
learned is rank 0). `skillLine` is the profession's SkillLine id, set when the
compiler knew the name; without it the engine finds the skill by its English
name (`Compat.GetSkillRank`).

`cooldown` when predicate: `{ k = "cooldown", item = <id> }` or
`{ k = "cooldown", spell = <id> }`, one of the two. Holds while the item
(`Compat.GetItemCooldown`) or spell (`Compat.GetSpellCooldown`) has a cooldown
longer than the global cooldown that has not run out; Polestar evaluates the
guide again when it does.

`knows` when predicate: `{ k = "knows", spell = <id> }`. Holds while the
character knows the spell: `Compat.IsSpellKnown` (the spellbook, or a learned
profession recipe), else `Compat.IsPlayerSpell` (Forever's spellbook check
says no for weapon skills). Learning a spell (`SPELLS_CHANGED`) evaluates the
guide again.

`group` when predicate: `{ k = "group", q = <quest> }`. The player's answer for
that group quest, per character: "do" holds, "skip" fails. Unanswered, the
predicate holds and the step is not done (an along step aside), so the route
waits there while the guide window asks. A `group` predicate in `nextWhen`
refuses the guide ("bad nextWhen"), and in a `skipto` ("step N: bad skipto").

`skipto` on a step: a non-empty list of jumps, each `{ to = "<label>", when =
<predicate> }`, `to` the label of a later step and `when` one predicate as in
a `when` list. When the route reaches the step, the first jump whose predicate
holds skips the step and every step before the labelled one for the
character: they are saved as the value `"jump"` in the skipped table, next to
the player's own skips, so the jump does not undo itself, and the player can
bring them back with Unskip. Anything else refuses the guide ("step N: bad
skipto").

```lua
{ title = "Ask about the letter", skipto = { { to = "camp", when = { k = "turnedin", q = 1235 } } }, goals = { ... } },
{ title = "Fetch the letter", goals = { ... } },
{ title = "The camp", label = "camp", goals = { ... } },
```

`via = true` on a step (a leveling guide's step of places only, written by the
compiler: docs/GUIDE_FORMAT.md, "Steps of places only"): no step of its own.
Polestar 0.4.4 and later never stop at it, number it or show it, and lead the
step after it by its place only while it is on the player's way; an older
Polestar ignores the key and shows the step as written, so no format change is
needed. `keep = "<kind>"` (`door`, `instance`, `boarding`, `phasing`,
`safety`): a step of places only kept as a step; it passes once the step it
leads to is done.

`abandon` goal: `{ t = "abandon", quest = <id>, title = "<title>" }`. Done once
the quest is out of the log (never taken, abandoned or turned in alike). A
`quest` or `title` that is missing or of the wrong type refuses the guide. The
quest's `accept` goals stay done once the guide has abandoned it, so the route
is not sent back to the giver; a player's own abandon still reopens the
`accept`.

`destroy` goal: `{ t = "destroy", item = <id>, itemName = "<name>" }`. Done
once the bags hold none of the item; stays done for the rest of its step.

### `RegisterPack(meta)`

```lua
local ADDON = ...
Polestar.RegisterPack({
	addon = ADDON, id = "joe-routes", format = 3,
	title = "Joe's Routes", author = "Joe", version = "1.2.0", license = "CC-BY-4.0",
	website = "https://github.com/joe/joe-routes", source = "Written from my own play",
})
```

| Field | Required | Value |
|---|---|---|
| `addon` | yes | the addon's folder name (the file's first vararg) |
| `id` | yes | the pack id (rule 1) |
| `format` | yes | `3` (`1` or `2` for a pack of that format) |
| `title`, `author`, `version`, `license` | yes | non-empty strings |
| `website`, `source`, `notes` | no | strings |

Returns `ok, err`. Call it once, in the first file the TOC loads, before any
guide.

### `RegisterGuide(def)`

One table per guide; returns `ok, err`.

```lua
Polestar.RegisterGuide({
	id = "joe-routes/elwynn", pack = "joe-routes",
	title = "Elwynn Forest", faction = "Alliance", minLevel = 5, maxLevel = 10,
	category = "Leveling", zone = 1429, zoneName = "Elwynn Forest",
	next = "forever/alliance/02-westfall", author = "Joe", version = 1,
	steps = {
		{ title = "Goldshire", goals = {
			{ t = "accept", quest = 62, title = "The Fargodeep Mine", npc = 240, npcName = "Marshal Dughan", minLevel = 4, qlvl = 7, map = 1429, x = 42.11, y = 65.93, f = "e" },
		} },
	},
})
```

Guide keys (the compiler writes them in this order):

| Key | Required | Value |
|---|---|---|
| `id` | yes | the guide id, under the pack's prefix |
| `pack` | yes | the registered pack id |
| `title` | yes | string |
| `faction` | no | `"Alliance"` or `"Horde"`; absent: either |
| `races` | no | list of race file names (`"Human"`, `"Scourge"`, `"NightElf"`, …); absent: any |
| `classes` | no | list of class file names (`"WARRIOR"`, …); absent: any |
| `minLevel`, `maxLevel` | no | numbers; with `factionLevels`, the span of both sides' ranges |
| `factionLevels` | no | a guide both factions play with each side's own levels (GUIDE_FORMAT, "Levels per faction"): `{ Alliance = { min = 45, max = 46 }, Horde = { min = 47, max = 48 } }`. Polestar 0.4.0 reads the player's side's range wherever it uses a guide's levels (`Guides.Levels`); an older Polestar loads the pack and reads `minLevel`/`maxLevel`, so no new format (an import string carrying it needs 0.4.0, whose import reads the key). A side without its `min`/`max` numbers refuses the guide |
| `category` | no | `"Leveling"` (default), `"Class"`, `"Professions"`, `"Reputation"`, `"Legacy"`, `"Exploration"`, `"Collectibles"`, `"Miscellaneous"`, `"Dungeons"`; the compiler passes another name through with a warning |
| `kind` | no | what the guide window shows for the guide (GUIDE_FORMAT, "Guide kind"): `"leveling"`, `"profession"`, `"reputation"`, `"dungeon"`, `"class"`, `"collectible"`, `"exploration"`, `"misc"`; without it, the category's. Written only when the guide's header sets it; an older Polestar ignores it (an import string carrying it needs 0.4.4, whose import reads the key) |
| `dungeon` | no | a `kind = "dungeon"` guide's dungeon: the Dungeons key whose picture, levels, quests to pick up and way in the window shows (else its title names it). An older Polestar ignores it |
| `skillLines` | no | a profession guide's skill lines (GUIDE_FORMAT, "Guide kind", the `skills` header): `{ 393, 165 }`, a paired guide's gathering skill then its crafting skill. The guide window shows a skill meter for each of the first two; without it the window takes the skill of the guide's first section or skill goal. Written only when the guide's header sets it; an older Polestar ignores it (an import string carrying it needs 0.4.4, whose import reads the key). Not a list of numbers refuses the guide |
| `folder` | no | the guide menu folder |
| `keywords` | no | list of extra search words |
| `collects` | no | list of item ids the guide obtains |
| `reward` | no | format 2: what the guide's goal gives, shown first in the guide menu's details, in order: `{ item = 20536, itemName = "Soul Harvester", quality = 3, choice = true }` (an item; `choice` when one of several to choose from; `group`, the number of its choice line, when the guide has several, each line a choice of its own shown as a row; the name shows in the client's quality colour when the item is cached, else the compiled `quality`'s), `{ spell = 23161, spellName = "Summon Dreadsteed" }` or `{ text = "Shen'dralar reputation" }`; an entry with none of `item`, `spell` or `text` refuses the guide |
| `why` | no | format 2: one line on why the goal is worth doing, shown under the reward |
| `zone`, `zoneName` | no | the default zone's uiMapID and name |
| `next` | no | the id of the guide that follows: one of the pack's or one of Polestar's |
| `nextChoices` | no | list of guide ids offered as a route choice (the first is the default); with `nextWhen`, every option, even one |
| `nextWhen` | no | format 4: `{ [<guide id>] = { <predicate>, ... } }`, an option of `nextChoices` offered only while its predicates hold (Format 4, above) |
| `pitch` | no | one line for the route choice card |
| `pros`, `cons` | no | lists of short lines under the pitch |
| `author` | no | string; the compiler writes the pack's author when the guide names none |
| `version` | no | number |
| `group` | no | `true` (format 2): a goal of the guide's route that is not `optional` needs a group; the guide menu shows a "Group" chip |
| `names` | no | format 3: `{ ["npc:240"] = "Marshal Dughan", ... }`, the English of every name token the guide's texts hold (a token it lacks is shown as written) |
| `written` | no | format 3: `{ ["Back to {npc:3649}"] = "Back to Dendrite", ... }`, a text whose names its tokens' English in `names` would spell otherwise, with the author's words an English client reads |
| `legsGrid`, `legs` | no | format 6 (read, no longer written): the navigation grid the legs were baked on, and `{ [<step>] = "<leg>" }`, one baked walk into each step ([Format 6](#format-6)); format 7 carries them in the race parts ([Format 7](#format-7)) |
| `sections` | no | a profession guide's skill-range headings (`section <Profession> <from>-<to>`, GUIDE_FORMAT.md "Sections"): `{ { skill = "First Aid", skillLine = 129, from = 1, to = 40 }, ... }`, `skill` or `skillLine` (or both) and `from` < `to`; a step's `section` is its index. Polestar 0.3.7 and later start the guide at the range the player's skill is in, ask only for the materials still needed in it and show the range as a heading; older Polestar ignores them and plays the steps from the start, so they do not change the format |
| `fresh` | no | written by the compiler, never by hand: `{ from = "<guide id>", share = <percent>, xp = <XP>, needs = { <quest ids> } }`, on a leveling guide that other leveling guides lead to, when at least 10% of its quest XP (`xp`, each quest it hands in once) hinges on quests earlier guides take: `share` that percentage, `from` the earlier guide holding most of it, `needs` up to 8 of those quests, most XP first ([GUIDE_FORMAT.md](GUIDE_FORMAT.md), "Fresh starts"). Polestar 0.4.0 and later rank the guide lower in "Suggested for you" for a character who has not done those quests (0.4.0 to 0.4.4 also showed them a note with a button to `from`); older Polestar ignores it, so it does not change the format |
| `steps` | yes | list of steps, at least one |

Step keys: `title` (optional), `note` (optional, player-facing), `image`
(optional: `{ file = "media\\cave", w = 512, h = 256 }`, the step's picture:
`file` its path in the pack's addon folder without the extension, `\`
between folders, `w` and `h` its size in pixels; Polestar shows it under the
step's tip, and an imported guide, which has no addon folder, shows none),
`only` (optional: `{ classes = { ... }, races = { ... }, factions = { ... } }`,
AND across keys, OR within; Polestar also reads an entry `"!X"` as "not X",
but the compiler writes positive lists only), `when` (optional, format 4: the
step's conditions checked during play, below), `section` (optional: the
index in the guide's `sections` of the skill range the step is under; a
value that is not a whole number from 1 refuses the guide) and `goals` (at
least one).

Goal keys common to every verb: `t` (the verb), `text` (display text),
`note`, `optional` (`true`: never blocks the step), `only` (as on a step),
`map`, `x`, `y` (0 to 100, together), `z` (optional, with them: the height
of the NPC or object the point stands for, below), `f` (`"e"`: the Era map
frame; absent: the live frame), `r` (arrival radius in yards), `spots`
(every place the goal's target spawns, below; with `map`), `group` (format
2: the goal needs a group, below).

| Verb `t` | Required | Optional |
|---|---|---|
| `accept` | `quest`, `title` | `npc`/`npcName`, `object`/`objName`, `item`/`itemName`, `minLevel`, `qlvl`, `limit`, `pre`, `preAll`, `closedBy`, `parent`, `crumbs`, `preTitles` |
| `turnin` | `quest`, `title` | `npc`/`npcName`, `object`/`objName`, `rewards = { choices = { { item, itemName, quality } }, items = { ... }, xp, money }`, `direct` |
| `complete` | `quest`, `title` | `objs`, `startItem`, `startItemName`, `carriedTo` |
| `abandon` | `quest`, `title` (format 5) | — |
| `destroy` | `item`, `itemName` (format 5) | — |
| `kill` | `target` | `title`, `npc`, `npcFaction`, `count`, `quest`, `oi`, `spread`, `fromNpcs`, `carriedTo`, `logLine` |
| `collect` | `item`, `itemName` | `title`, `count`, `gather` (format 10), `quest`, `oi`, `spread`, `from`, `fromAlso`, `fromId`, `fromAlsoId`, `fromMore`, `fromKind`, `fromRank`, `fromFaction`, `fromNpcs`, `fromNpcsAt`, `npc`, `npcName`, `candidates`, `carriedTo` |
| `goto` | `map`, `x`, `y` | `text`, `r`, `area` |
| `talk` | `npc`, `npcName` | `gossip`, `logLine` (then no `npc`) |
| `interact` | `object`, `objName` | `title`, `quest`, `oi`, `spread`, `carriedTo` |
| `use` | `item`, `itemName` | `title`, `quest`, `oi`, `fromNpcs`, `carriedTo`, `lure` (`true`, with `optional`: a fishing step's lure row, shown only at the step's waters while the pole wears no lure) |
| `sethome` | `location`, or `candidates` | `npc`, `npcName`, `area` |
| `hearth` | `location` | `area` |
| `die` | `location`, `map`, `x`, `y` (format 5) | `f` |
| `getfp` | `location` | `npc`, `npcName`, `node`, `area` |
| `fly` | `location` | `area` |
| `enter` | `location` (format 5) | `area`, `map`, `x`, `y` |
| `cast` | `spell`, `spellName` (format 5) | `map`, `x`, `y` |
| `train` | — | `npc`, `npcName`, `class`, `zone`, `skill`, `skillLine`, `rank`, `rankMax`, `candidates`, `gossip` |
| `buy` | `item`, `itemName` | `count`, `npc`, `npcName`, `candidates` |
| `auction` | `item`, `itemName` (format 10) | `count`, `candidates` |
| `vendor` | — | `npc`, `npcName`, `candidates`, `gossip` |
| `level` | `level` | `frac` (format 4), `grind` with `npcName`, `map`, `x`, `y`, `f`, `spots`, `spread`, `lvl` |
| `money` | `money`: copper (format 5) | — |
| `wait` | `seconds` | `text` |
| `task` | `text` (format 5) | — |
| `note` | `text` | — |
| `skill` | `skill`, `level` | `skillLine` |
| `learn` | `spell`, `spellName` | `skillLine`, `makes` (the item the recipe makes; the profession window draws its icon), `npc`/`npcName`, `item`/`itemName`, `candidates` |
| `craft` | `spell`, `spellName` | `item`/`itemName`, `count`, `untilSkill`, `yellow`, `grey`, `skillLine`, `reagents = { { item, itemName, count } }` |
| `rep` | `faction`, `factionName`, `standing` (1 to 8) | — |
| `explore` | `map`, `x`, `y` | `text` |
| `achieve` | `achievement`, `achievementName` | `criteria` |

The fields:

| Field | Value |
|---|---|
| `quest`, `npc`, `object`, `item`, `spell`, `faction`, `achievement` | numeric ids |
| `title`, `npcName`, `objName`, `itemName`, `spellName`, `factionName`, `achievementName`, `target` | names |
| `count` | number to collect, kill or buy; on `craft`, the number of items to make |
| `gather` | on a `collect` (format 10): the goal is its item's gather way in a profession guide, beside an `auction` goal that buys the same item; Polestar applies one of them per item: the player's pick on the step, else gathered when the character can ([Format 10](#format-10)). `true`, or what the way takes: `{ skill, skillLine, rank }` a profession at that rank, `{ min, max }` the levels of the mobs it drops from as the player levels |
| `oi` | 1-based quest objective index (`C_QuestLog.GetQuestObjectives`) |
| `minLevel` | the level an `accept` needs; `qlvl` the quest's level (number or string) |
| `limit` | on an `accept` of a timed quest: the seconds it allows once taken (Dynamic Questing takes it early only when the walk to it still fits). Polestar 0.3.6 and later also say under the accept how long it allows, and count down from the accept with it when the client reports no timer (a delivery quest) |
| `pre` | prerequisite quest ids, any one suffices; `preAll` every one needed |
| `closedBy` | quest ids that close this one once taken or done |
| `endNpcs`, `xp` | on an `accept` with `closedBy`: the NPC ids the quest is handed in to and its XP. Polestar 0.3.8 and later say nothing of such a quest when a quest that closes it is offered at one of those NPCs (a breadcrumb to where the player stands), or when its `xp` is 0, and otherwise name its giver, distance and XP |
| `parent` | on an `accept` of a child quest: the quest id its giver offers it under, only while that quest is in the log. Polestar 0.3.7 and later pass the accept once the parent is handed in, and while the parent is not in the log and the guide no longer brings it; older Polestar ignores it |
| `crumbs` | on an `accept`: the quest's breadcrumbs (quest ids). None is a prerequisite, but the game does not offer the quest while one of them is in the log. Polestar 0.4.0 and later say "Hand in … first" on the accept while one is in the log and the guide does not hand it in, and Dynamic Questing does not offer the quest meanwhile; older Polestar ignores it |
| `preTitles` | `{ [questId] = title }` for the quests those name |
| `profLine`, `profName`, `profRank` | on any goal of a quest only characters with a profession can take: its skill line id, name and the rank it needs; the goal is hidden from characters without it |
| `location` | an inn, flight point or zone name as the game shows it |
| `class` | `true` on `train`: the nearest trainer of the player's class |
| `zone` | on a `train` with `class`: its step's zone (a uiMapID), written by the compiler from the step's `zone`. Polestar 0.3.6 and 0.3.7 rank the candidates on that map first, wherever the player stands, unless another stands within 100 yards of them; from 0.3.8 only Polestar's own packs do, and a community pack's goal goes to the nearest trainer of the player's class (a pack's step can't know the player's race); older Polestar ignores it |
| `skill` | a profession name; `skillLine` its skill line id |
| `rank`, `rankMax` | on `train`: the profession rank (1 Apprentice to 4 Artisan; Polestar also reads a rank name or a skill cap) and its skill cap (written by the compiler, not read by Polestar) |
| `level` | on `level`: the level to reach; on `skill`: the skill to reach |
| `frac` | on `level` (format 4): the share of the level's XP to reach, 0 < frac < 1 (above) |
| `grind` | on `level`: the npc id of the mob the level is reached on (`level N grind <npc>`, GUIDE_FORMAT.md). The compiler places the goal at that mob's spawn areas, as a `kill`'s, leaving out the alternatives; Polestar 0.3.6 and later lead the arrow there rather than to a `goto` before it in the step. Older Polestar ignores it and leads to the goto, so it does not change the format |
| `untilSkill` | on `craft`: craft until the profession reaches this skill |
| `yellow`, `grey` | on a `craft` with `untilSkill`: the skill at which the recipe turns yellow and grey (the compiler's, from professions.json). Polestar 0.3.7 and later count the crafts still to make from them for a guide's `sections` (each craft gives a point below yellow, then (grey - skill) / (grey - yellow)); older Polestar ignores them, so they do not change the format |
| `reagents` | `{ { item, itemName, count } }` |
| `standing` | 1 Hated to 8 Exalted |
| `criteria` | an achievement's criterion index |
| `z` | the height (world z, yards) of the NPC or object the goal's `x`,`y` stands for, so the walking route ends on its floor (an Undercity quarter rather than the street above it). Polestar 0.2.4 and later pass it to the walking engine while the arrow leads to that point, and ask again without it when the route found with it fails or ends more than 30 yards above or below it. A spot (`spots`) and a smart target's candidate (`candidates`) may carry their own `z`, which Polestar 0.2.5 and later pass the same way when the arrow leads there (#180). The compiler fills it in (GUIDE_FORMAT.md, "Heights"); a hand-written pack may leave it out. Older Polestar ignores it, so it does not change the format |
| `area` | the AreaTable area ID (`C_Map.GetAreaInfo`) of the place a `sethome`, `hearth`, `fly` or `getfp` location or a `goto` label names. Polestar 0.2.5 and later complete a `hearth` or `fly` when the zone or subzone text is that area's name in the client's language, accept a `sethome` bind location that reads so, count a `goto` arrived when the player goes indoors in that subzone (a cave or mine past its mouth; never for a zone), and show that name in place of the English one. The compiler fills it in (GUIDE_FORMAT.md, "Places by ID"); without it the goal matches by its English name. Older Polestar ignores it, so it does not change the format |
| `node` | on `getfp`: the taxi node ID (`C_TaxiMap` `nodeID`) of its flight point. Polestar 0.2.5 and later count the goal done once the flight map lists that node as known, instead of comparing names. Filled in like `area`; older Polestar ignores it |
| `spots` | spawn places `{ { x, y, z, r, n, alt, lvl } }`: centre in the goal's map and frame, its height (optional, see `z`), radius in yards, spawn count; `alt = true` for another place the target spawns, which the arrow takes only when the player moves on to it (the world map marks it); `lvl` on a `kill` or `collect`'s place: the highest level of the mobs spawning there, so the arrow takes the places at the player's level first (Polestar 0.3.2 and later; older Polestar ignores it), written only where it differs from the goal's `lvl`. `r = 0`, without `n`: an exact point, where the target stands (GUIDE_FORMAT.md, "Spawn areas", Points). Polestar 0.3.8 and later search a goal whose spots are all exact points point by point (the arrow moves on from each the player has reached to the nearest not reached lately) and mark every point on the world map and the minimap instead of shading regions; older Polestar takes them as places with no width. They need no new format |
| `lvl` | on a `kill` or `collect` with `spots`, every place having a level: the level most of its places share (see `spots`) |
| `spotsPacked` | format 8, Polestar's own pack: the same spots as one string instead of `spots` ([Format 8](#format-8)) |
| `spread` | `true` with `spots`: an area objective, searched spot by spot |
| `from`, `fromAlso`, `fromKind`, `fromRank`, `fromFaction` | a `collect`'s main source: name, a second source of the same kind dropping it at 50% or more, `"npc"` or `"object"`, rank (1 elite, 2 rare elite, 3 boss, 4 rare), faction `"A"`, `"H"` or `"AH"` |
| `npcFaction` | a `kill`'s `npc` friendly to a side: `"A"`, `"H"` or `"AH"` (the data's NPC faction; none for a hostile NPC). The target button, its rows, the step key and clickable guide names search a kill target friendly to the character's side by its plain name, and every other kill target past a friendly namesake (#4433); a kill without it is taken as hostile. The compiler fills it in. Older Polestar ignores it in a pack; an import string carrying it needs a Polestar that reads it (older Import refuses keys it does not know: "holds a field Polestar does not read") |
| `fromId`, `fromAlsoId` | the ids of `from` and `fromAlso` (of kind `fromKind`): Polestar names them in the client's language (`Polestar.Names`), keeping `from`/`fromAlso` where it has no name; older Polestar ignores them |
| `fromMore` | how many other sources of the same kind drop it at 50% or more beside `from` and `fromAlso` (#5516): the goal reads "Kill A, B or 5 more"; older Polestar ignores it |
| `npc`, `npcName` | a `collect` whose guide names the NPC who hands the item over (`npc <id>`), for an item nothing drops: the target button targets them first. The farm spot a `collect … nearest` goal settles on carries the same pair |
| `fromNpcs` | a `collect`'s source creatures where the goal stands: `{ { npc, npcName } }`, the one its point belongs to first, then the other likely sources there, at most 5 (GUIDE_FORMAT.md, "What the compiler fills in"); with `fromNpcsAt`, the sources at its other spots follow, up to 32. On a `kill`, every creature its quest objective credits when the data lists several, its own first; on a `use`, the creatures its item works on, those the objective of the quest handing it over credits (Kodo Roundup's Aged, Dying and Ancient Kodos), at most 5 each. Newer Polestar gives them to the target button, named in the client's language by their ids, before the item's own droppers from the quest database, whose drop chances rank them over the whole world (a `kill`'s and a `use`'s from Polestar 0.3.7). Older Polestar ignores them, so it does not change the format |
| `fromNpcsAt` | a `collect` whose spots hold sources its point's `fromNpcs` left out: per spot, in `spots` order, the 1-based places in `fromNpcs` of the sources spawning there, most spawns first, separated by `,`, spots by `;` (`"1,2;3,4;;5"`, empty for a spot with none). Polestar 0.3.7 and later name the mobs of the spot the arrow takes alone on the target button (Centaur Bounty's spots run through every centaur tribe's camps). Older Polestar ignores it in a pack; an import string carrying it needs 0.3.7 or later (older Import refuses keys it does not know) |
| `candidates` | smart targets: `{ { npc, npcName, map, x, y, z, f, faction, races, classes, lvl, rate, spawns } }` (`z` optional, see `z`); Polestar picks the nearest usable one at runtime |
| `rewards` | `{ choices = { { item, itemName, quality } }, items = { ... }, xp, money }` (money in copper) |
| `direct` | `true` on a `turnin`: the quest is handed in straight from the giver's window and never enters the quest log, so the goal needs no `accept` before it and carries no objectives. Polestar counts it done on the hand-in itself and stores that, so a repeatable stays done after a reload |
| `repeatable` | `true` on a `turnin` (not `direct`) of a repeatable quest, which the game never marks completed: Polestar stores the hand-in, one per goal, so the step stays done after a reload, and the accept and work of the same round before it with it. Older Polestar ignores it |
| `gossip` | On a `talk`, `vendor` or `train`: the `gossipOptionID` Polestar picks at that NPC on the live step |
| `seconds` | A `wait` goal's countdown, 1 to 3600 |
| `escort` | `true` on the accept, `complete` and objective goals of an escort quest: the guide window says under the goal that the NPC may have to respawn (GUIDE_FORMAT.md, "Escort quests"). Older Polestar ignores it |
| `escortSecs`, `escortFail` | on an escort's `accept`: the median seconds players' completed runs of it took and the share of their runs that failed (`data/recorded/escorts.json`), for the escort's Do it / Skip question (GUIDE_FORMAT.md, "Escort quests"). Older Polestar ignores them |
| `objs` | on a `complete`: its quest's objectives from the quest data, `{ { text, count } }`, which the guide window shows while the quest is not in the log (looked at ahead); in the log it shows the game's own lines. Older Polestar ignores it |
| `startItem`, `startItemName` | on a `complete`: the item its quest hands over when taken (Tharnariun's Hope for Plagued Lands), id and name; while it is in the bags and usable the guide window starts the goal with "Use <item>:". Older Polestar ignores them |
| `carriedTo` | on a `complete` or objective goal (`kill`, `collect`, `interact`, `use`, `talk` with `quest`): the id of the later guide of the chain that hands its quest in, this guide not (GUIDE_FORMAT.md, "Quests carried to a later guide"). The guide window says to keep the quest, the guide-end window lists it while it is still in the log, and "Clean up quest log" never calls it unneeded. Older Polestar ignores it |
| `logLine` | `true` on a `kill` or `talk` the compiler found aimed at one of the game's placeholder targets (a "[DNT] Kill Credit", Alterac Valley's "PvP Graveyard Credit Marker" or "Trigger Ichman", #2614): it carries no `npc`, and `target` (`npcName` on a `talk`) is the name the placeholder carries, else its objective's text, else the goal's note. The guide window reads the goal by its quest-log line, in the game's words, and by that name before the quest is in the log. Older Polestar shows the name with "Kill" |
| `group` | format 2: the goal needs a group, shown under it in the guide window: `{ kind = "elite", rank = 1, lvl = 29 }` (rank 1 elite, 2 rare elite, 3 boss: "Elite: group advised"; `lvl`, when known, the elites' highest level, which also holds back the class-quest offer), `{ kind = "dungeon", name = "Dire Maul" }` ("Dungeon: Dire Maul"), `{ kind = "raid", name = "Molten Core" }` ("Raid: Molten Core"), `{ kind = "group", size = 3 }` ("Group of 3 advised"; without `size`, "Group advised"). The compiler derives it or takes the author's `group [N]` (GUIDE_FORMAT.md, "Group content"); Polestar shows nothing for a kind it does not know |

Polestar 0.1.0 reads every verb above; 0.2.4 and later read the `group`
keys; 0.2.4 and later read `z`; 0.2.5 and later read `area`, `node` and
`direct`. ARCHITECTURE.md ("Guide data") describes when the Engine counts each
goal done.

### `RegisterMapFrames(frames, packId)`

```lua
Polestar.RegisterMapFrames({
	era = {
		[1429] = { c = 0, left = 1535.417, right = -1935.417, top = -7939.583, bottom = -10254.166 },
	},
}, "joe-routes")
```

The Era world bounds of every map the pack's guides place a goal or a
candidate on, where the reference data has them: `c` the continent,
`left`/`right` world Y, `top`/`bottom` world X. For a map Polestar already
covers, Polestar's bounds win (rule 4). Call it after `RegisterPack`: the
frames of a pack that is not registered are dropped.


## Format 6

Format 5 with **baked legs** on the guide: `legs = { [<step>] = "<leg>" }` and
`legsGrid = "<grid>"`, the walk into each step routed offline, each leg a
version-1 string ([Format 7](#format-7) has the string). Polestar 0.3.0 and
later read it; no Polestar release wrote it, and the compiler now writes
format 7 instead.

## Format 7

Format 5 with **baked legs in the race parts**. `forge build`'s legs stage
(or `forge guide bake --guides <dir>`) routes the walk into every step of the
pack's leveling guides, from the last located goal before the step to its
first, on Leffe's navigation maps (our grid where his have no way or a
detour) and writes them beside the guides as `legs.json`: `{ "schema": 1,
"grid": "<the maps>", "legs": { "<guide id>": { "hash": "<its leg ends>",
"steps": { "<step>": "<leg>" } } } }`. The compiler takes a leveling guide's
legs while its leg ends still hash as when they were baked (a changed guide
warns and goes without) and writes them into `Legs.lua` of the race parts
that guide is for: its own race part's races (a class chain), else the races
its `race` header names, else every race of its faction. A leveling guide
both factions share (no `faction` header) is walked once per faction, each
without the steps and goals `only` the other faction, and kept as `{ "sides":
{ "Horde": { "hash", "steps" }, "Alliance": { ... } } }`; each side goes into
its faction's races' `Legs.lua` under the guide's id. One call per grid:

```lua
Polestar.RegisterLegs("joe-routes", "grid 1.60.1.70450, leffe 6e0f5f2529c5", {
	["joe-routes/barrens"] = { [3] = "CgA...", [5] = "CkB..." },
})
```

Polestar 0.3.0 and later read it: `RegisterLegs` keeps a registered pack's
legs for its own guide ids (strings only, never run), and the arrow follows
the current step's leg (`Polestar.Nav.BakedLeg(step)`, Nav/Walk.lua) instead
of searching, from the player's place on it, while the player keeps within
25 yards of it; off it, it searches as for any walk.

A leg is one printable string: base-64 digits (`A-Z a-z 0-9 + /`), each five
bits of a varint plus a continuation bit (32), signed values zigzagged. In
order: the version (2); the point count n; per point dx, dy (0.5 yd) and dz
(0.25 yd) from the one before (the first from 0), in world yards (x north,
y west) on the step's continent; n - 1 segment moves (0 walk, 1 steep, 2
swim, 3 jump, 4 drop, 5 indoor, 6 climb, 7 lift; a walk drawn on Leffe's
maps is classed by our grid's ground where it stands on it, else by his);
n - 1 segment floors (the surface's index in its column on our walking grid,
0 the lowest: a leg drawn on Leffe's maps takes our grid's surface nearest
each segment's start, and its corners stand on our grid's surfaces except at
a hop's ends, keeping his height and floor only where ours has no surface
within 8 yd); the tail, the last point's distance to the goal (0.25 yd); the
strip's count m; then its m ground heights every 2 yd along the line, as
changes in 0.25 yd from the one before (the first from point 1's height),
one digit per token: 32 to 63 a run of 1 to 32 unchanged heights; 0 to 24
two changes a and b, each -2 to 2 (the digit (a + 2) × 5 + b + 2); 25 to 30
one change of -3, -2, -1, 1, 2 or 3; 31 one change whose zigzag value follows
as a varint. Version 1 (format 6) has no floors and one zigzagged varint per
strip change.

## Format 8

Polestar's own pack (`guides`, the `Polestar_Guides` folder) is written for
memory; a community addon is written as before. Format 8 is format 7 with
these changes, read by Polestar 0.3.0 and later:

- **Packed spawn spots.** A goal carries its `spots` as one string,
  `spotsPacked = "<spot>;<spot>;..."`, each spot its `x`, `y`, `z`, `r`, `n`,
  `alt` and `lvl` in that order, separated by commas: numbers as `Guides.lua`
  writes them, `alt` as `1`, an absent value empty and trailing empty values
  left out (`"57.6,62.1,,33,4"`, `"43.5,9.2,-12.5,110,19,1"`,
  `"51.1,47,,40,2,,12"`; `lvl` from Polestar 0.3.2). Polestar
  checks the string when the guide registers and builds the spot tables when
  the goal's `spots` is first read; they stay on the goal for the session.
  Goals with the same string on the same map and frame share one list (from
  Polestar 0.3.6). A table per spot costs about 250 bytes in the game, its
  text about 16. An exact point (`r` 0, `"43.41,14.62,,0"`) is built as a
  smaller table from Polestar 0.3.8, about 110 bytes: its `x`, `y` and `z`
  in an array that reads them by name.
- **Faction parts.** The pack's guides of one faction that no race part
  holds ship in `Polestar_Guides_Alliance` and `Polestar_Guides_Horde` beside
  it. Their TOC carries `## LoadOnDemand: 1`, `## Dependencies: Polestar,
  Polestar_Guides`, `## X-Polestar-Part: guides` and `## X-Polestar-Faction:
  <faction>` with the generated-folder marker, and their `Guides.lua` is
  written like the pack's. Polestar loads the player's faction's part once
  the pack's own files are in, before the player's race part (whose baked
  legs, `Legs.lua`, name those guides; in Polestar's own pack since 0.4.3,
  the faction part's `Legs_<race file>.lua`, [The addon](#the-addon)); the other faction's only when a saved
  tab holds a guide no loaded part has (the guide menu never lists the other
  side's guides). A character holds its own faction's guides and the
  factionless ones, not the other side's.

- **Side shelves** (from Polestar 0.4.3). Every guide of the pack that is not
  a leveling guide (class, profession, reputation, collectible, exploration,
  ...) carries its steps as one Lua source string, `stepsSrc = "return { ...
  }"`, with `stepCount` (and `groupQuests`), as a race part's guide does
  ([Race parts](#the-addon)), but registers for every character (no
  `Polestar.PartWants`): the guide menu lists it with its header alone, and
  its steps are read in when it is opened in a tab, and given back when no
  tab shows it. A look at the steps of many guides (the guide menu's facts
  and quest search, the class-quest card) reads a shelf guide in and gives it
  back (`Polestar.Guides.Peek`); the quest-guides, follow-up and closes
  indexes run its source and keep nothing of it (`Polestar.Guides.ReadSteps`),
  and skip a source with none of the goals they read (no `quest =`, no
  `"accept"` or `"turnin"`, no `closedBy`). Leveling guides keep their steps
  as tables: the route's guides are read together.

## Format 10

The **`taxi`** `when` predicate (on a step, a `skipto` or a `next` option)
and a profession guide's materials, gathered or bought (the **`auction`**
goal and a collect's **`gather`**), beside everything the earlier formats
have, read by Polestar 0.4.0 and later. The compiler writes a pack in format
10 only when its guides use one of them; an older Polestar refuses the pack
as too new rather than each guide as "bad when" or "unknown verb auction".

`taxi` when predicate: `{ k = "taxi", name = "<Flight point>", node = <id> }`.
Holds while the character knows the flight path, checked as a `getfp` goal
is: with `node` (the taxi node of the flight master `name` stands for, for the
factions the step is for; the compiler leaves it out when the name has no
single one), among the nodes Polestar records as known
(`CharState().flags.taxi`: those the flight map and the world map's flight
points list as discovered, and the one a "New flight path discovered" message
names); without it, `name` against the flight maps the character has opened
(their node's name, or its part before the first comma). A flight path
Polestar has not seen yet counts as unknown. Learning one evaluates the guide
again.

A profession guide's materials (GUIDE_FORMAT.md, "Materials"):

- **`auction`**: buy `count` of the item at the Auction House. Its
  `candidates` are auctioneers (the compiler's: those of the guide's
  factions; the neutral houses are left out). A bag count like `buy`, and
  under a guide's `sections` its count shrinks as `collect` and `buy` do.
- **`gather`** on a `collect`: that collect is the item's gather way.
- Per item, Polestar applies either its `gather` collects or its `auction`
  goals, never both: an item with only one of them always takes that one; for
  the others the player's pick per item on its step decides, else what the
  character can gather at its level and with its professions (from
  `gather`'s `skill`/`skillLine`/`rank` and `min`/`max`) is gathered and the
  rest bought. A goal that does not apply is skipped like any goal
  for another character.

## Format 11

Format 10 with a goal's **`either`**, an objective goal's **`upto`**, the
**`buff`**, **`deposit`** and **`equip`** goals, a `rep` goal's **`points`**
and the **`rep`**, **`buff`**, **`equipped`** and **`indoors`** `when`
predicates (on a step, a `skipto` or a `next` option). Polestar 0.4.1 and
later read it. The compiler writes a pack in format 11 only when its guides
use one of them: an older Polestar would wait for every goal of an `either`
set, hold a step until the whole objective is done, refuse a guide with the
others ("unknown verb", "bad when") or count a `rep` goal done at the start
of its standing, so they need a format of their own.

`either = true` on a goal: the goal is one of its step's set. Once any goal
of the set that applies to the character is done, the others count as done.
A quest's `accept` with `either` is a choice, as an `optional` one is: the
quest's later goals apply only while it is in the log or handed in. An
`either` that is not `true` refuses the guide.

```lua
{ title = "Volcor", goals = { { t = "accept", quest = 994, title = "Escape Through Force", either = true }, { t = "accept", quest = 995, title = "Escape Through Stealth", either = true } } }
```

`buff` goal: `{ t = "buff", spell = <spellId>, spellName = "<Name>" }`. Done
while the player has the aura of that spell id (`Compat.PlayerHasAura`), and
latched once its live step had it or the route has moved past it. With `off
= true` it is done while the aura is gone. May have coordinates, which only
point the arrow. On a client without an aura API the goal is the player's to
tick. A goal without a numeric `spell` or a string `spellName`, or with an
`off` that is not `true`, refuses the guide.

`points` on a `rep` goal: `{ t = "rep", faction = 576, factionName =
"Timbermaw Hold", standing = 4, points = 1500 }` is done at 1500 points into
Neutral or at any higher standing; while the character is at that standing
the goal's progress counts toward the points. `points` that is not a number
of 1 or more, or on another verb, refuses the guide.

```lua
{ when = { { k = "rep", name = "Argent Dawn", faction = 529, standing = 6 }, { k = "buff", neg = true, spell = 1126 } }, goals = { ... } }
```

`deposit` goal: `{ t = "deposit", item = <itemId>, itemName = "<Name>" }`.
Done once the bags hold none of the item, latched within its live step as a
`destroy` is (not on a step ahead: an item not in the bags yet is not an
item put in the bank). With `count = N` it is done once the bank holds N of
the item (the count with the bank less the bags'), and its progress counts
them. Polestar reads the counts and moves nothing.

`equip` goal: `{ t = "equip", item = <itemId>, itemName = "<Name>" }`. Done
while the player wears the item (`Compat.IsItemEquipped`), and latched once
its live step had it or the route has moved past it. With `off = true` it is
done while the item is not worn. A client that cannot say makes it the
player's to tick. An `off` that is not `true`, or on another verb, refuses
the guide. Polestar equips nothing.

```lua
{ when = { { k = "equipped", neg = true, item = 6256 }, { k = "indoors", neg = true } }, goals = { { t = "equip", item = 6256, itemName = "Fishing Pole" } } }
```

`upto = N` on a goal with `quest` and `oi`: the goal is done once the quest
log's line counts N (or is finished), and its progress runs to N; a line
whose own count is N or less is read as without it. Not a number: the guide
is refused.

```lua
{ t = "kill", quest = 7, title = "Kobold Camp Cleanup", target = "Kobold Vermin", npc = 6, count = 10, oi = 1, upto = 4 }
```

## Format 12

Format 11 with a **`goto` goal's `candidates`** (`goto … nearest` in a guide:
places of one kind, such as a profession guide's anvils). The goal has no
place of its own; the arrow leads to the candidate nearest the player that
the character may use (`faction`, `races`, `classes`, as for a smart
target), and arriving within the goal's radius of any of them finishes it.
Polestar 0.4.4 and later read it; an older Polestar would wait at a `goto`
with no place.

```lua
{ t = "goto", text = "Anvil", candidates = {
	{ map = 1453, x = 63.1, y = 37.4, f = "e", faction = "A" },
	{ map = 1454, x = 80.9, y = 23.7, f = "e", faction = "H" },
} }
```

Format 12 also carries the **`spec` goal** and the **`spec` `when`
predicate** (a profession specialisation, on a step, a `skipto` or a `next`
option); an older Polestar would refuse a guide with them ("unknown verb",
"bad when").

`spec` goal: `{ t = "spec", spell = <spellId>, spellName = "<Name>", specs
= { <spellId>, ... } }`, `specs` every spell of the specialisation's choice
(two or more, ascending), of which a character learns one. Done once the
character knows `spell`, or knows none of `specs` and the player picked
`spell` (a click on its row: `Engine.ToggleGoal`), kept per character for
the choice (`CharState().specPicks`, keyed by `specs`). A goal without a
numeric `spell`, a string `spellName` or a `specs` list refuses the guide.

`spec` predicate: `{ k = "spec", spell = <spellId>, specs = { ... } }`,
holding as the goal is done.

```lua
{ title = "Choose your specialisation", goals = {
	{ t = "spec", spell = 9788, spellName = "Armorsmith", specs = { 9787, 9788 }, npc = 5164, either = true },
	{ t = "spec", spell = 9787, spellName = "Weaponsmith", specs = { 9787, 9788 }, npc = 11146, either = true },
	{ t = "task", text = "Not now: no specialisation", either = true } } }
{ title = "Accept The Art of the Armorsmith", when = { { k = "spec", spell = 9788, specs = { 9787, 9788 } } }, goals = { ... } }
```

## Format 13

Format 12 with the **`way` goal** and the **`way` `when` predicate** (a
guide's choice of ways, on a step or a `skipto`). Polestar 0.4.5 and later
read it; an older Polestar refuses the pack as too new.

`way` goal: `{ t = "way", way = "<key>", text = "<Label>", item = <itemId> }`,
`item` optional (the row's icon). Done while the player's pick for the guide is
`way` (a click on its row: `Engine.ToggleGoal`; clicked again, taken back),
kept per character and guide (`CharState().wayPicks[guideId]`). A goal without
a string `way` or `text` refuses the guide.

`way` predicate: `{ k = "way", way = "<key>" }`, holding while the pick is
`way`. A step with it in its `when` is never stored as the route passes it.

```lua
{ title = "How do you get your ingredients?", goals = {
	{ t = "way", way = "meat", text = "Cook what you kill", item = 769, either = true },
	{ t = "way", way = "fish", text = "Fish or buy them", item = 6291, either = true } } }
{ title = "Get 55 Chunk of Boar Meat", when = { { k = "way", way = "meat" } }, goals = { ... } }
```

## Format 14

Format 13 with the **`party` `when` predicate** (the character is in a
party), on a step, a `skipto` or a `next` option. Polestar 0.5.0 and later
read it; an older Polestar refuses the pack as too new.

`party` predicate: `{ k = "party" }`, or `{ k = "party", n = <N> }` with the
least size of the party (2 to 5); `neg = true` as for any predicate. It holds
while the player is in a party of `n` or more players (2 without `n`), the
player among them (`Compat.PartySize`: `IsInGroup` and never `IsInRaid`,
`GetNumGroupMembers`). A raid is no party, where quest kills do not count. As
the other states, it is read when the route reaches the step and the outcome
stored: a step passed while alone stays passed. A roster change makes a guide
that asks for it look again (`GROUP_ROSTER_UPDATE`, `GROUP_LEFT`). A size that
is not a whole number from 2 to 5 refuses the guide.

```lua
{ title = "Take the elite quest", when = { { k = "party", n = 3 } }, goals = { ... } }
```

## Import strings

One compiled guide as one line of text, for a player to paste under Polestar's
Settings, Community guides, Import a guide instead of installing an addon (GUIDE_PACKS.md, "Import
strings"). `polestar export <file.guide>` writes it
(`tools/lib/pack/importstring.js`); `addon/Polestar/Core/Import.lua` reads
it.

```text
!PS1!<checksum>!<body>
```

| Part | Value |
|---|---|
| `!PS1!` | the string format, version 1. A later format gets another number; Polestar refuses one it does not know with "This import string needs a newer Polestar." |
| `<checksum>` | the Adler-32 of the payload (the JSON below, as UTF-8 bytes), 8 hex digits |
| `<body>` | the payload, compressed with zlib (RFC 1950) and written in base64 (`A`–`Z`, `a`–`z`, `0`–`9`, `+`, `/`, `=` padding) |

Whitespace anywhere in a pasted string is dropped first (a chat window may
wrap it). The payload is JSON:

```json
{ "format": 3, "license": "CC-BY-4.0", "guide": { "id": "yendi/cozy-sleeping-bag", "title": "Cozy Sleeping Bag", "...": "...", "steps": [ ... ] }, "frames": { "1429": { "c": 0, "left": 1535.417, "right": -1935.417, "top": -7939.583, "bottom": -10254.166 } } }
```

| Key | Required | Value |
|---|---|---|
| `format` | yes | the guide data's format (above): 10 when the guide has a `taxi` when predicate, an `auction` goal or a `gather` collect, 5 when it uses `money`/`task`/`enter`/`cast`/`abandon`/`destroy` goals or a `money` when predicate, 4 when a step has `when`, `along` or `label` or a `level` goal has `frac`, else 3; Polestar refuses a format it does not read |
| `license` | yes | the licence of the guide, from the pack's `pack.json` |
| `guide` | yes | one guide exactly as `RegisterGuide(def)` takes it, without `pack`: the keys above, numbers rounded as `Guides.lua` writes them, `preTitles` with the quest ids as the object's keys |
| `frames` | no | `RegisterMapFrames`'s `era` table for the maps its goals use, by uiMapID. Polestar takes a frame only for a map the guide's goals or their smart targets stand on, and only where no one (Polestar, a community addon, an earlier import) has registered one |

Polestar reads it as data only. The client's own decoders
(`C_EncodingUtil.DecodeBase64` and `DecompressString`, the ones the walking
maps use) unpack it; Polestar parses the JSON itself (objects, arrays,
strings, numbers, `true`, `false`; no `null`, nested 12 deep at most) and
builds the guide field by field from the keys this page lists, each with its
type. A key it does not know refuses the string, naming the key ("This
import string holds a field Polestar does not read (guide.steps[3].goals[1].onLoad).").
Nothing in a string is ever run: the reader never hands its text to
`loadstring` or anything like it.

Then the guide meets the rules above, as a community addon's would, plus:

- at most 50,000 characters in the string, 256 KB of payload, 60 steps,
  and 4,096 bytes in any one text or key (a longer one is refused, naming
  it, before any text is filled in; `export` refuses it too);
- its id is `<author>/<name>`, under no reserved id and no id of a
  community addon the player has installed (registered or only listed);
- `next` and every `nextChoices` entry name one of Polestar's guides
  (`forever/`, `draft/`) or a guide already imported;
- `Guides.Validate` passes (the message is the Community guides page's:
  "Guide <id> was refused: <reason>.").

A refused string saves nothing. An accepted one is kept account-wide in
`PolestarDB.imports[<guide id>]` as its payload, and registered at every
login through the same checks under the reserved pack `imported`. A guide's
`version` (a number) against the stored one's decides Import, Update (higher)
or nothing (equal or lower). Imported guides are listed in the guide menu as
**Imported** under Community guides, credited "By <author> · Imported ·
<licence>", never on the Community guides page, and never suggested.

## Versioning

- The format number changes when a verb, a field or a field's meaning is
  added or changed. Polestar ignores keys it does not know; an unknown verb
  refuses the guide.
- Polestar keeps reading every format it has shipped, so a published pack
  keeps working when Polestar updates.
- The compiler writes the first Polestar version that reads the pack's format
  into the TOC as `X-Polestar-Needs`. Format 1 is read by Polestar 0.1.0 and
  later, format 2 (the `group`, `reward` and `why` keys) by 0.2.4 and later,
  format 3 (name tokens) by 0.2.5 and later, format 4 (a step's `when`,
  `along` and `label`, a `level` goal's `frac`, a guide's `nextWhen`) by 0.2.6
  and later, format 5 (the `money`, `task`, `enter`, `cast`, `abandon`, `destroy` and `die` goals, the `money`, `dungeon`,
  `upgrade`, `done`, `skill`, `cooldown`, `group` and `knows` when predicates, a step's
  `skipto`) by 0.3.0 and later, format 6 (a guide's `legs`), format 7
  (baked legs in the race parts) and format 8 (packed spawn spots and
  faction parts, Polestar's own pack only) by 0.3.0 and later, format 9
  (the `wait` goal) by 0.3.0 and later, format 10 (the `taxi` when
  predicate, the `auction` goal and a `collect`'s `gather`) by 0.4.0 and later,
  format 11 (a goal's `either`, an objective goal's `upto`, the `buff`,
  `deposit` and `equip` goals, a `rep` goal's `points`, the `rep`, `buff`,
  `equipped` and `indoors` when predicates) by 0.4.1 and later, format 12
  (a `goto` goal's `candidates`, the `spec` goal and when predicate) by 0.4.4 and later, and format 13
  (the `way` goal and when predicate) by 0.4.5 and later, and format 14
  (the `party` when predicate) by 0.5.0 and later.
- A pack in a format this Polestar does not read registers nothing; the
  Community guides page shows it as `too-new` with "Needs Polestar <version> or
  newer." (rule 5).
