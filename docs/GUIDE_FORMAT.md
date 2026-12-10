# Polestar guide format (v1)

Every line of the format on one page, with an example each:
[GUIDE_CHEATSHEET.md](GUIDE_CHEATSHEET.md). This page has the full rules.

Guides are written as `.guide` text files in a pack (Polestar's own:
`guides/`; a community pack: any folder holding a `pack.json`, see
[PACKS.md](PACKS.md)) and compiled to Lua by `forge guide compile`.
The compiler fills in names, titles and coordinates from the reference data in
`data/forever/`, so a line can be as short as `accept 783`. Anything you write
explicitly wins over the data. Without the reference data the compiler stops
with one error, unless `--no-data` says to compile guides that give every
title, name and place themselves. Worked examples of every goal are in the
Cookbook at the end of this page.

```
guide joe-routes/northshire
title Northshire Valley
faction Alliance
race Human
levels 1-6
zone Elwynn Forest
next joe-routes/elwynn

step Deputy Willem
  accept 783                          -- He stands at the abbey gate
  turnin 783
  accept 7
  accept 33
  accept 5261 npc 196

step Kobold camp
  tip Pull one kobold at a time until level 3.
  kill 6 x10 quest 7.1
  collect 750 x8 quest 33.1 optional

step Back to the abbey
  turnin 7
  train only Warrior,Paladin          -- Llane Beshere is inside the abbey
  level 4
```

## Lexical rules

- UTF-8, one guide per file. Blank lines are ignored.
- `#` starts an author comment (dropped) when it is the first non-blank
  character of a line or follows whitespace outside a quoted string.
- ` -- ` (space, two dashes, space) starts a **player-facing note** for the
  goal on that line; the rest of the line is the note.
- Header lines and `step` lines start in column 0. Lines inside a step are
  indented (any spaces or tabs).
- Tokens are whitespace-separated. `"double quoted"` is one token, with `\"`
  and `\\` escapes. Keywords are case-insensitive; IDs are integers.

## Header

Every line before the first `step`.

| Key | Required | Value |
|---|---|---|
| `guide` | yes, first line | id: `[a-z0-9_-]+` parts joined by single `/` (none leading or trailing), unique across all guides; it starts with the pack's id and `/` (`joe-routes/elwynn`; Polestar's own guides: `forever/`) |
| `title` | yes | rest of line |
| `levels` | yes | `<min>-<max>`: the character levels the route brings players here at. A guide both factions play (no `faction` line) may give each side its own: `levels <min>-<max> Alliance` and `levels <min>-<max> Horde`, a line each (see "Levels per faction") |
| `zone` | yes | default zone: map name from `data/forever/zones.json`, or `map <uiMapID>` |
| `faction` | no | `Alliance` or `Horde` |
| `race` | no | comma list (see Conditions) |
| `class` | no | comma list |
| `next` | no | id of the guide that follows, or several ids separated by commas: a **route choice**. The player picks where to level next in the "Choose your path" window; the first id is the author's default. Every option must be the guide's own faction. Repeatable: each line adds its guides in order, and `next <id> when <predicate>` offers that guide only while the predicate holds at the hand-off (see "Conditional hand-offs"). Polestar's own guides may also offer one of Polestar's experimental guides (`polestar-experimental/<id>`, never the first line): see "Route choices". |
| `category` | no | default `Leveling`; others: `Class` (class quest chains, mounts and weapons; pair with a `class` header; Polestar's own Class guides each have a row in `data/codex/class-quests.json` saying whether the chain is alerted for or optional, then `node tools/polestar.js classquests build`), `Professions`, `Reputation`, `Legacy`, `Exploration`, `Collectibles`, `Miscellaneous` (side chains and collections that fit no other category: the Cozy Sleeping Bag), `Dungeons` |
| `kind` | no | what the guide window shows for the guide (see Guide kind): `leveling`, `profession`, `reputation`, `dungeon`, `class`, `collectible`, `exploration` or `misc`; any other value is an error. Default: the category's kind |
| `skills` | no | comma list of the professions a profession guide levels, named as for `skill` (quoted for two words): a paired guide names both, gathering first (`skills Skinning, Leatherworking`). Compiled as `skillLines = { 393, 165 }` for the guide window's skill bars; an unknown or repeated profession is an error. Without it the window takes the skill of the guide's first section or `skill` goal |
| `folder` | no | the guide menu folder this guide is listed under, any category (e.g. `Mounts · Level 40`, `Companion pets · Vendors`). Guides sharing a folder sort by faction (yours first), then level. Without it: the category's folder (Leveling: by faction and level band). |
| `keywords` | no | comma list of extra words the guide menu search matches (e.g. the colours a mount guide covers); an empty entry is an error, a repeated one a warning |
| `collects` | no | comma list of item ids this guide obtains (a mount guide: every colour it sells). Compiled as `collects = { ... }`; the Lookup module opens this guide for those items instead of building one. Malformed or repeated ids are errors; an id missing from `items.json` is a warning. |
| `reward` | no (a warning on a `Class` guide without it) | what the guide's goal gives, shown first in the guide menu's details with its icon and the game's tooltip. Repeatable, one entry per line: `reward item <item> ["Name"] [quality] ...` (entries as in `choose`; several on one line are a choice of one), `reward spell <spellId> "Spell name"` (a mount, a form, a demon, an ability; the name is required; the id is the spell the player ends up with, as the Forever client's `SpellName` table has it: `reward spell 691 "Summon Felhunter"`, not the quest's "Teach" spell) or `reward text <words>` (anything without an id: reputation, experience). A spell written as `reward text` shows a glyph instead of its icon and no tooltip, and tests/guides-class.test.js fails on one for the guide's class. The details list the entries given outright under "Reward", then the choices under "Choose one", each group in header order; a guide with several choice lines (a piece of each slot, a cut per spec: `reward item 226869 226860` for the helm, then a line for each other slot) shows them under "Choose one per row", a row each, its tiles side by side, so lines that are alternatives to each other belong on one line. An item's name defaults to `items.json`; an id missing there needs its name. Compiled as `reward = { { item, itemName, quality, choice, group }, { spell, spellName }, { text } }` (`group`: the choice line, only when there are several). |
| `why` | no (a warning on a `Class` guide without it) | one short line in the guide menu's details: why the goal is worth doing, in the author's words |
| `author` | no | default: the pack's author (`pack.json`) |
| `version` | no | integer, default `1` |
| `coords` | no | `era` (default) or `live`: the map frame of coordinates typed in this guide (`@x,y`, `goto`, `explore`). Era-frame ones compile with `f = "e"`; on a map without Era bounds they compile live. `record draft` writes `coords live`. |
| `pitch` | no | one short sentence about the zone, shown on its card in the route choice window: 60 characters at most, so it fits two lines (required, as a warning, when the guide is a route option) |
| `pro` / `con` | no | repeatable: one advantage / disadvantage per line, shown under the pitch. The card shows the first 3 pros and the first con, each on one line: 38 characters at most (a longer one is cut; the card's tooltip has every one whole). Keep them short, plain, factual and true for every race that can choose the route. Our own route options write exactly 3 and 1 (tests/route-choice-copy.test.js). |

**Levels per faction.** Where the two factions' routes bring characters to a
shared guide at different levels, each side gets its own range, so the guide
menu, the suggestions and the "outgrown" notice speak to each player's level:

```
guide forever/40-50/shendralas
title Shen'dralas
levels 45-46 Alliance
levels 47-48 Horde
```

Each line names one faction once. A plain `levels <min>-<max>` beside one
faction's line is the other faction's range; beside both it is an error, as
is a faction line on a guide with a `faction` header (it has one range) or a
faction line with neither the other faction's nor a plain one. The compiled
guide carries `factionLevels` with each side's range, and `minLevel` /
`maxLevel` span both (what a Polestar older than 0.4.0 shows).

A route choice, as excerpts of two guides' headers (a pack's Tirisfal guide
offering our Barrens or its own Silverpine):

```
# guides/tirisfal.guide
next forever/horde/02-the-barrens, joe-routes/silverpine

# guides/silverpine.guide
pitch Undercity's backyard: a compact forest with the Forsaken's own story and short walks between quests.
pro Ends in the Undercity, where the next guide starts: no zeppelin ride
con Hunters, Shamans and Druids have no trainer here: they train next in Orgrimmar at about 22
```

Characters arrive at a route option from any of its predecessors, so its
turn-ins of earlier quests must not assume one starting zone; the engine skips
a turn-in or objective for a quest the character never had (see ARCHITECTURE,
"Route choice").

## Steps

```
step [title]
  <directive | goal> ...
```

Step directives:

| Directive | Effect |
|---|---|
| `zone <Name>` / `zone map <uiMapID>` | Current zone for coordinates from here on (sticky across later steps, also when its step has `only`: after a class trip, the next step everyone sees names its zone again). |
| `only <cond>[,<cond>...]` | The step applies only to matching characters. |
| `when <predicate>` | The step applies only while the predicate holds when the route reaches it; several `when` lines must all hold. See "Conditions checked during play". |
| `along [until <label>]` | The route never stops at the step: its goals are done along the way, listed under the steps after it. See "Along the way". |
| `background` | On an `along until` step: its goals are zone-wide, slow collections worked over the whole stay, each with a finish step before its hand-in. See "Background goals". |
| `label <name>` | Names the step, for an `along until` or `skipto` before it, a `loop` after it, or a `when done` anywhere in the guide. |
| `skipto <label> when <predicate>` | When the route reaches the step and the predicate holds, it skips this step and the ones after it up to the labelled step; several lines may follow one another, and the first that holds decides. See "Jumps". |
| `tip <text>` | Player-facing step note (compiled to `step.note`): the why, never the only place an action lives. Every action (use or right-click an item, click or open an object, wear something, talk to someone, an emote) is a goal row of the step (`use`, `interact`, `equip`, `talk`, `task`); in Polestar's own guides `forge guide lint` errs on a tip that orders one no goal row of the step does. A real false positive (a potion between waves, the spellbook to open) takes `# tip-ok: <why>` on the line right above the tip. |
| `image <path> [<w>x<h>]` | A picture shown in the guide window under the step's tip, while the tip is open, scaled to the window's width (at most 160 high): a screenshot of a spot that is hard to find, such as a cave mouth. `<path>` is the file's place in the pack folder, `/` between folders (`media/fargodeep-mine.tga`), a `.tga` or `.blp` file; without the extension the `.tga`, else the `.blp`. The file ships in the pack's addon folder at that path. `<w>x<h>` is the size it is drawn at (only the ratio counts: `512x256` is twice as wide as high); without it the compiler reads the file's own. One per step; a step with no `tip` reads "Picture of this spot" above it. See "Pictures" in the Cookbook. |
| `loop <earlier-label> reset\|keep` | Repeats the range from the labeled step through this step. See "Repeating a section". |
| `loop` | The step's `goto` points, in order, are the places to search for its kill, collect, interact, skill and `use … quest Q.O` goals (or, with none of those, for the NPC of its accept, turnin and talk goals) instead of a path to walk: see "Spawn areas", Loop. |
| `keep <kind> <reason>` | A leveling guide's step of places only stays a step of its own instead of a hidden via, for the reason given: `door`, `instance`, `boarding`, `phasing` or `safety`. See "Steps of places only". |
| `area <zone> "<name>" [near] lvl <n> count <n> lap <s> gain\|yield <n> [levels <a>-<b>] [items <id,…>] [only <conditions>] [live] [starter] [respawn <s>] [skill <rank>] [nodes "<kind>,…"] [beasts <npc>:<n>,…] [stands <x,y> …] at <x,y> <x,y> <x,y> …` | One of several gathering areas (Mining, Herbalism, Skinning, Fishing) the step's `skill` or `collect` goal picks from: see "Spawn areas", Gathering areas. |

A step must contain at least one goal.

## Goals

```
<verb> <positional args> <modifiers...> [-- note]
```

| Verb | Positional | Notes |
|---|---|---|
| `accept` | `<questId> ["Title"]` | Title and quest giver from data; a quoted title overrides it (required if the quest is not in data). |
| `turnin` | `<questId> ["Title"]` | Turn-in NPC/object from data. |
| `complete` | `<questId> ["Title"]` | Finish all objectives. The guide window shows the quest's objective lines from the quest log in the game's words, each with its count ("Rabid Thistle Bear Captured 0/1"), starting with "Use Tharnariun's Hope:" while the item the quest hands over is in the bags and usable; looked at ahead, before the quest is in the log, the quest data's objectives (the compiler writes them, and the item, onto the goal); "Complete <quest>" only when neither has any. A `--` note stays the line under it. |
| `abandon` | `<questId> ["Title"]` | Drop a quest from the log (a quest the guide takes only to turn it in elsewhere, a chain you skip). Done once the quest is out of the log, and it stays done for the rest of its step. The quest's `accept` stays done too, so abandoning on the guide's say-so does not send the route back to the giver. A character that does not have the quest has it done at once, and once the route has passed the step it stays done: taking the quest again later does not reopen it. Lint counts it as the end of the quest, like a turn-in. Pack format 5. |
| `kill` | `<npcId>` or `"Target name"` | Pair with `quest Q.O` to track a quest objective (`talk` takes it too, for an objective that is speaking with someone). |
| `collect` | `<itemId> ["Item name"]` | Pair with `quest Q.O` when the item is one of the quest's objectives; otherwise tracked by bag count `xN` (an item the quest only uses). A single item (no `xN`, or `x1`) that a later `turnin` of the guide asks for is also done once that quest is handed in, with the quest database loaded (a library book whose quest the librarian offers only while the book is in the bags); a `direct` or `repeatable` hand-in does not count. `npc <id>` names the NPC who hands the item over, for an item nothing drops and no data lists a source for (a quest report given in a gossip window): the target button then has someone to target, and the point is that NPC's spawn unless you place it. `collect <item> xN nearest` (no `quest`) compiles to farm spots: clusters of normal or rare mobs that drop the item at 2% or more, outside towns and guard posts, each camp counting every dropper of the item within 70 yards (every spawn), with who may farm it (the zone's safety: `A`/`H` faction zone, `AH` contested; a mob tagged for one faction is the other side's), the camp's mob level range, its mean items per looted kill (the drop chance times the item's yield from players' recordings: cloth drops one to three at a time) and spawn count, named for the kind most of the camp is; a camp of fewer than 3 mobs only where the continent has no other; each zone's best camp per safety and 5-level band, at most 32 per continent, spread over safety and 10-level bands; never Timbermaw furbolgs (their kills cost reputation). The engine picks one by the player's level (never mobs 2+ levels above them while another spot is left), faction, farm time and travel time, again on level-up, and the guide window shows the kills and minutes it takes, a second choice, and how far above the player the spot is when it is (Polestar 0.4.4). `collect <item> xN anywhere` (no `quest`, no place) is a bag count the arrow never leads to: otherwise a bag count is placed at one of the item's sources, which for cloth is one humanoid of hundreds, near wherever the guide happens to be (Polestar 0.3.7). |
| `goto` | `<x>,<y> ["Label"]` | Coordinates are mandatory here. A label that is a subzone's name as the game spells it (`"Fargodeep Mine"`, not `"Fargodeep Mine's mouth"`) gets its area ("Places by ID"); at a cave's or mine's mouth the goto then also counts as arrived once the player walks into it past the point (in that subzone and indoors). With `nearest` on two or more of a step's gotos, they are one goal: places of one kind (a profession guide's `goto 63.1,37.4 "Anvil" map 1453 nearest only Alliance`, one line per anvil), the arrow leads to the nearest the character may use, and arriving at any of them finishes it (see Smart targets). |
| `talk` | `<npcId>` | Speak with an NPC. With `quest Q.O` it is that quest objective ("Speak with Valennia"): done once the quest log line is finished or the quest is ready to hand in, and the guide window reads "Talk to <npc>" for the quest; `quest Q` takes the index from the objective for that NPC. A line the game shows only once the one before it is done ticks when the player talks to the NPC. A `kill … quest Q.O` naming the same NPC's talk objective (older guides) still compiles. |
| `interact` | `<objectId>` | Click a game object. |
| `use` | `<itemId> ["Item name"]` | Use an item. With `anywhere`, it is used where the player stands (a crate to fill, a lure on the pole, a campfire kit): no place, and the arrow leads nowhere. With `optional lure` on a step with gathering areas (`use 6530 optional lure`), it is a fishing lure for the step's waters: the row shows only while the player is at one of them (the area's "you're here") and the main hand wears no temporary enchant, hides once the lure is on and comes back when it runs out; it never holds the step. Pack format 11. |
| `destroy` | `<itemId> ["Item name"]` | Delete an item from the bags (a start-zone Hearthstone to free a slot, a quest item that is no use any more). Done once the bags hold none of it, and it stays done for the rest of its step; a character that never held it has it done at once. The guide window reads "Destroy Hearthstone". Pack format 5. |
| `deposit` | `<itemId> ["Item name"]` | Put an item in the bank (something a later guide needs, to free the bags until then). Done once the bags hold none of it, and it stays done for the rest of its step; a character that never held it has it done at once. With `xN` it counts the bank instead: done once the bank holds N of the item. The guide window reads "Put in the bank Linen Cloth". Give it `@x,y` at a banker for the arrow. Polestar only counts: the player moves the items. Pack format 11. |
| `equip` | `<itemId> ["Item name"]` | Wear an item (a fishing pole before the pond, a quest's disguise). Done while the item is worn, and kept once its step had it. With `off` it is done while the item is not worn. Polestar only looks: the player puts it on. On a client that cannot say what is worn the player ticks it. Pack format 11. |
| `sethome` | `"Location"` or `nearest` | Inn location as the game names it (the bind location it reports), e.g. `"Goldshire"`. Without `npc` the compiler names the inn's innkeeper, so the arrow leads to them ("What the compiler fills in"); `npc <id>` picks one yourself. `sethome nearest` binds at the nearest own-faction inn when the step comes up. Lint warns about a location no inn has (`polestar find --kind inn`). Completes on every client language: binding at the inn's innkeeper, or a bind location the client names as the inn's area (see "Places by ID"). A player with "Set your home at the guide's inn" on (Quality of Life, Travel; off by default) has Polestar bind and confirm when they talk to that innkeeper (for `nearest`, any innkeeper the compiler listed for it), never at another inn. |
| `hearth` | `"Location"` | Done when the zone or subzone where you land has that name: an inn's location or the zone it is in, in the client's language when the compiler finds its area ("Places by ID"). Arriving any other way counts too (a flight that lands there), but not while a flight passes over it. The Hearthstone and quest item buttons are hidden during a flight. Lint warns about any other name. A step with nothing but `hearth` is not shown: hearthing is no step of its own, the guide moves on to the next step, and the arrow's route there takes the Hearthstone when it saves a long haul (the trip without it at least 3 minutes, at least 2 saved), wherever the Hearthstone is bound. Beside other goals, while the Hearthstone is on cooldown (or not in the bags), the goal says how long until it is ready and the arrow leads to that inn on foot, so a "Hearthstone on cooldown?" note is not needed. Where Polestar knows the trip there (walks, flights and boats as the arrow plans them), it says whether to set off now (the trip takes no longer than the wait) or wait for the Hearthstone, and with the Hearthstone ready but the trip under 8 minutes or saving under 5, it suggests travelling there and keeping the Hearthstone, the arrow leading the way. Bound at another inn (as `sethome` tells, from the inns Polestar knows), the goal says where it is bound first, and the arrow leads to the step's inn the same way. None of this holds the step: arriving checks the goal off either way. |
| `die` | `"Graveyard"` | A deathskip: die on purpose, release and take the Spirit Healer's resurrection at that graveyard (the name is what the guide window shows). Needs `@x,y` at the graveyard's Spirit Healer, which lint checks against the healers' spawns; the arrow leads there. Done once the player is back alive within 40 yards of it, never as a ghost standing there. Only for players who turned on "Use deathskips" (Options, Automation, Guides; off by default, and always off on a Hardcore character): for everyone else the goal does not apply, its step passes and the next step's travel takes them there, so the guide must read right without it. A guide that uses it is written in pack format 5. |
| `getfp` | `"Location"` | Discover a flight path: the flight point's name (`"Stormwind, Elwynn"`) or its part before the comma (`"Stormwind"`), or that part's first words when only one flight point starts with them (`"Chillwind"` for `"Chillwind Camp, Western Plaguelands"`, as imported guides write it). The compiler adds its taxi node, so it completes on every client language ("Places by ID"), and without `npc` that node's flight master, so the arrow leads to them ("What the compiler fills in"); `npc <id>` picks one yourself. Lint warns about a name no flight point has (`polestar find --kind flight`). |
| `fly` | `"Location"` | Take a flight: the flight point's town (`"Stormwind"`), as the flight map picks the node by it. Done when the zone or subzone where you land has that name (in the client's language when the compiler finds its area, "Places by ID"), or, with the taxi node the compiler adds, on arriving within 30 yards of that flight point's flight master off the taxi, whatever the zone text calls the place (`"Crossroads"` lands in "The Crossroads", `"Stormwind"` in "Stormwind City"; Polestar 0.3.6). Lint warns about a name that is no flight point's town, inn location or zone they are in. A step of only gotos and a flight is a way to its landing: with the arrow's route on, the arrow leads to the landing (the town's flight master for the character's side when the compiler named none), the route picks the way (the Hearthstone, a flight, a boat, the road) and the step reads it ("Hearth to Everlook"); getting there any way finishes it. A walk to a boat, zeppelin, tram or portal reads and leads the same way to the crossing's far end (Polestar 0.4.4). |
| `enter` | `"Location"` | Be in a zone or an area: done once the zone or subzone text reads that name (`"Darnassus"`, `"Goldshire"`; in the client's language when the compiler finds its area, "Places by ID"), on the ground (a flight passing over it doesn't count, landing there does), and kept once the step had it, so walking on does not reopen it. Coordinates (`@x,y`) only point the arrow there. Lint warns about a name that is no zone or area of the client's tables. |
| `train` | `[npcId]`, `<Profession> [Rank]`, or `class` | `train First Aid` / `train Mining Expert`: the nearest own-faction trainer of that profession and rank (`Apprentice`, `Journeyman`, `Expert`, `Artisan`; ranks taught by a book or quest point at its vendor or quest giver). Without a rank: the highest rank whose minimum skill (0/50/125/225) the last earlier `skill` (or `craft … until`) target for that profession in the guide reaches, Apprentice when there is none, and always above a rank the guide already trained. `train class`: the nearest trainer of the player's class. Resolved at runtime from the player's faction and position. |
| `buy` | `<itemId> ["Item name"]` | Use `xN` for quantity. Add `nearest` to send the player to the closest own-faction vendor selling it. |
| `auction` | `<itemId> ["Item name"]` | Buy `xN` (required) at the Auction House: the arrow leads to the nearest auctioneer of the player's faction (the neutral houses are another market and are left out). A bag count like `buy`. In a profession guide it is one way to get a material, beside the item's `collect … gather` steps: see "Materials". With `either` beside a `task` it is something the Auction House may not list (a profession guide's world-drop plans: `auction 7989 x1 either` and `task "None listed, or too dear" either`). Takes no place. Polestar 0.4.0 (pack format 10). |
| `vendor` | `[npcId]` or `nearest` | Sell junk / repair; `nearest` picks the closest own-faction vendor. Done when that merchant's window opens during the step; for `nearest`, also any merchant who repairs within 250 yards of one of its vendors (the same town: Polestar 0.3.6). A `vendor <npcId>` (a mount vendor, say) counts only at that NPC. Beside other goals of the step it is a stop on the way, not work: the step is done once those are, sold or not (Polestar 0.3.5). A step of only `vendor` goals waits for the window. |
| `level` | `<N>`, `<N>.<fraction>` or `<N>+<XP>` | Reach level N (grind if needed). `level 12.5` reaches halfway through level 12 and `level 12+2500` 2500 XP into it (converted to a share of the level with the 1.12 XP table): done at level 12 with that share of the level's XP, or at any later level, and the guide window reads "Reach level 12 (50%)" with the XP still to earn under it ("1,240 XP to go"; any `level` goal shows this). The XP bar's guide mark puts its tick at that share of the bar while the character is in that level. The share is kept to whole percent; one that rounds to 0% or 100% is an error (write `level 12` or `level 13`), as is XP past the level's total; `level 12.0` is plain level 12. A guide that uses either form is written in pack format 4 (see "Conditions checked during play"). `level 35 grind 686` names the mob the level is reached on (an npc id): the compiler places the goal at that mob's spawn areas (as a `kill`'s, without the alternatives), and the arrow leads to the nearest of them, not to a `goto` before it in the step, which only leads where the mob has no known spawns (the compiler warns). The step's text stays the author's (`-- grind on Lashtail Raptor`). |
| `money` | `<amount>` | Hold that much money: copper (`money 350`) or `1g50s` / `7s` / `25c`. Done once the bags hold it, and it stays done for the rest of its step if the money is spent before the step's other goals are done; the guide window reads "Have at least 1s 50c". For "loot until you can afford it"; pack format 5. |
| `wait` | `<seconds>` | A countdown in the step: `wait 30 "the boat docks"`. It starts once every goal before it in the step is done and is done when the time is up (1 to 3600 seconds); the guide window shows the time left as a draining line. For a boat, an event or a speech to sit through. |
| `task` | `"<text>"` | Something to do that Polestar cannot see (a logout skip, a tame, an emote): it holds the step until the player ticks it in the guide window; with `optional` it never holds it. Quotes optional when nothing follows the text. A task has a place with `@x,y` for the arrow. In an `along` step it never checks off (see "Along the way"). Pack format 5. |
| `note` | `<text...>` | Informational line; never blocks. Quotes optional. |
| `skill` | `<Profession> <N>` | Reach skill rank N (`Alchemy`, `Blacksmithing`, `Enchanting`, `Engineering`, `Herbalism`, `Leatherworking`, `Mining`, `Skinning`, `Tailoring`, `Cooking`, `Fishing`, `First Aid`, quoted when multi-word). With `nearest`, the step's `goto` points are the places to do it and the arrow leads to the one nearest the player (see Smart targets): `skill Fishing 50 nearest` beside a `goto` on each starting area's shore. |
| `learn` | `<spellId> ["Name"]` | Learn a recipe or spell (trainer or recipe item); name from `professions.json`, else, for a spell a skill line teaches (a class spell, a talent; a profession's recipe still needs `professions.json`), from the client's spell tables of the data's build. A trainer-taught spell points at every trainer of its rank (a smart target; `npc <id>` fixes one, `npc <id>,<id>,…` names the trainers who teach it, of either faction, and the arrow takes the nearest of the character's); `learn <spellId> nearest` for a recipe sold by vendors sends the player to the closest own-faction vendor of the recipe item. |
| `spec` | `<spellId> ["Name"]` | Pick a profession specialisation: Armorsmith 9788 or Weaponsmith 9787; Master Axesmith 17041, Hammersmith 17040 or Swordsmith 17039; Gnomish Engineer 20219 or Goblin Engineer 20222; Dragonscale 10656, Elemental 10658 or Tribal Leatherworking 10660 (any other spell is an error). Done once the character knows that spell, or knows none of its choice and the player picked it in the guide window: the row is a choice, clicked to pick it (again to take the pick back) until a spell of the choice is learned. The pick is kept per character for the choice, in every guide. `npc <id>`: who starts it, where the row's Guide me leads. Marked `either`, a step's `spec` goals are the choice itself: see "Specialisations". |
| `way` | `<key> "<Label>"` | One way of the guide's choice (a profession guide's "Cook what you kill" or "Fish or buy them"): the row the player clicks to pick it, the label on it, `item <id>` its icon, the line after ` -- ` under it. Done while it is the player's pick, kept per character and guide (a /reload keeps it); clicked again, the pick is taken back. The key is lower-case letters, digits and `-`, a letter first. A guide offers one choice: every `way` goal in one step, each `either` when there are several. See "Ways". |
| `cast` | `<spellId> ["Name"]` | Cast a spell (a campfire, a class teleport, a racial): done when the player's own cast of that spell succeeds while the goal is open, in the step the guide is at or an along step listed under it; a cast before that does not count, and the tick is kept. Name from `professions.json` (a recipe), else give it: a spell in neither is an error. |
| `buff` | `<spellId> ["Name"]` | Have an aura (a buff or a debuff) on the character: a blessing, an elixir's effect, a disguise a quest hands out. Done while the aura of that spell id is on the player, and kept once its step had it, so an aura that runs out before the step's other goals are done does not reopen it. With `off` the goal is the other way round: done while the aura is gone (wait out Resurrection Sickness, click a disguise off). The name is the client's for a spell its tables know, else give it: a spell in neither is an error. Coordinates only point the arrow. On a client that cannot read auras the player ticks it. Pack format 11. |
| `craft` | `<spellId> ["Name"]` | Craft a recipe; `x<N>` crafts, or `until <N>` = until the recipe's profession reaches N. |
| `rep` | `<Faction> <Standing>[+<points>]` | Reach a standing (`Hated`, `Hostile`, `Unfriendly`, `Neutral`, `Friendly`, `Honored`, `Revered`, `Exalted`, or 1-8) with a faction named in `factions.json`, or `rep <factionId> <Standing>`. `+<points>` asks for that many points into the standing, as the reputation bar counts them (`rep "Timbermaw Hold" Neutral+1500`: 1500/3000 into Neutral, or any higher standing); the guide window counts toward them. Points need pack format 11. |
| `explore` | `<x>,<y> ["Area"]` | Discover the map area at those coordinates (current zone). |
| `achieve` | `<achievementId> ["Name"]` | Complete an achievement / Legacy Challenge; `criteria <n>` targets one criterion. |

**Quests the route leaves out.** Quest automation accepts and hands in only
the `accept` and `turnin` goals of the step the guide is at (the live step:
never a step ahead, nor one the player is only looking at). When the
game then opens a window of its own at the same NPC (the next quest of the
chain, or the NPC's other quests) and none of those is a goal there, Polestar
closes it (Options, Guide, Automation, "Close offers the guide skips", on by
default). To keep such a follow-up in front of the player, give it an
`accept` in the same step as the turn-in (or in the next step, when that
turn-in is the last open goal of its step).

**Smart targets.** `nearest` (and the profession/class forms of `train`) compile to a
*candidate set* instead of one NPC: every matching NPC in the data with its faction.
At runtime the engine keeps the candidates the character may use (faction, and race
or class where it matters) and picks the cheapest by travel time from where the
player stands (the travel planner's own estimate for the nearest few: the flights
they know, the Hearthstone or a teleport when it pays), re-deciding on zone changes. Explicit npc ids stay fixed. Profession
guides should use these forms instead of per-race branches.
Sources: profession trainers from `professions.json`; class trainers from
`trainers.json` (`forge data trainers`: `train <npcId> only <Class>`
goals in `guides/`, recorded trainer visits, and a curated list verified against
`npcs.json`; without the file, the curated list); innkeepers from the `innkeeper`
and `vendor nearest` from the `repair` role in `npcs.json`; `buy … nearest` from the
item's `vendors`; `collect … nearest` from the item's droppers (see `collect`);
`learn … nearest` from the recipe item's `vendors`; a trainer-taught `learn`
from the profession rank's trainers in `professions.json` (or the trainers its `npc` list names);
`skill … nearest` and `goto … nearest` from the step's own `goto` points (at least two; each for the
characters its `only` and the step's `only` name), which leave the step (a `goto … nearest` keeps the first
as the goal, its text the place's name). Only
factions the goal can apply to are kept, and each set keeps one candidate per town
(within 250 yards), nearest to the previous goal first; in a capital city (Stormwind,
Orgrimmar, Ironforge, Thunder Bluff, Darnassus, the Undercity) one per district
(within 60 yards), since its districts are a long walk apart. Of a town's or district's
NPCs the one most players train with is kept (`trainers.json` `visits`, from players'
recordings), else the first by distance and id.
Smart targets take no coordinates.

Modifiers, in any order after the positional arguments:

| Modifier | Meaning |
|---|---|
| `@x,y` or `@ x,y` | Coordinates (0–100) in the current zone. |
| `map <uiMapID>` | Zone for this goal's `@` coordinates only. |
| `npc <id>` / `object <id>` / `item <id>` | Explicit entity (e.g. which quest giver). |
| `quest <id>` / `quest <id>.<objective>` | Quest objective link (1-based objective, numbered in the order the game's quest log lists them; `polestar find <quest id>` prints them). |
| `x<N>` | Count. |
| `upto <N>` | On a `kill`, `collect`, `talk`, `interact` or `use` goal with `quest`: the goal is done at N of the objective's count, and the guide window counts toward N. For an objective worked in several places, a step each: see "Part of an objective". Pack format 11. |
| `"text"` | Display text override (for `goto`: the label). A quoted token directly after the entity id of `kill`, `talk`, `interact`, `train` or `vendor` (like `collect`/`use`/`buy`) names that entity instead, for new Forever content missing from the data. |
| `r <yards>` | Arrival radius (`goto`, default 8). |
| `lvl <N>` | Minimum level shown on an `accept`. |
| `grind <npcId>` | On `level`: the mob the level is reached on; the arrow leads to its nearest spawn area. |
| `optional` | Never blocks the step. |
| `gather [<Profession> <rank>] [levels <min>-<max>]` | `collect` only: this bag count is the item's gather way in a profession guide (see "Materials"). `gather Mining 1`: it takes that profession at that rank (Herbalism for a herb, Mining to smelt a bar, Skinning for leather, Enchanting for dust; quoted for two words: `gather "First Aid" 1`); `gather levels 15-30`: it drops from mobs of those levels as the player levels (cloth, meat). Either, both (the profession first) or neither. |
| `either` | One of a set: the step's goals marked `either` are alternatives, and the step is done when any one of them is. See "One of several". Pack format 11. |
| `off` | `buff` and `equip`: the goal is the other way round, done while the aura is gone or the item is not worn. |
| `group [N]` | Needs a group, of `N` players (2–40) when given (`kill 1234 group 3`, `accept 7583 group 5`). The guide window says "Group of 3 advised" (or "Group advised") under the goal. Overrides what the compiler derives: see "Group content". |
| `only <cond>[,<cond>...]` | Goal applies only to matching characters. |
| `era` / `live` | Map frame of this goal's typed coordinates, overriding `coords`. |
| `choose <item> ["Name"] [quality] ...` | `turnin` only: the reward choices, shown under the turn-in and in its tooltip. Each entry is an item id, optionally its quoted name and a quality word (`poor` `common` `uncommon` `rare` `epic` `legendary` `artifact` `heirloom`); entries follow one another (`choose 6480 918 "Deviate Hide Pack" common`). Names and qualities default to `items.json`; an id missing there needs its name. Display only: a named unknown id is not a warning. |
| `reward <item> ["Name"] [quality] ...` | `turnin` only: items given outright, same entries as `choose`. |
| `xp <N>` | `turnin` only: the XP it pays. Shown with the rewards, and used for the route-level check when the quest has no `xp` in the data. |
| `money <amount>` | `turnin` only: copper (`money 350`) or `1g50s` / `7s` / `25c` forms. |
| `direct` | `turnin` only: the quest is handed in straight from the giver's window, with no `accept` (Distracting Jarven 308, the repeat cloth donations). It needs no earlier accept, and its availability, prerequisites and exclusive quests are checked as an `accept`'s are. The quest never enters the log, so it carries no objectives: get what it asks for with a plain `buy` or `collect` (without `quest`). The goal checks off on the hand-in itself and stays checked after a `/reload`, so a repeatable does not come back as undone. The guide window reads it as "Hand in", with a line saying its giver offers it and takes it back in one talk. When its giver waits on a quest this guide accepts earlier (Unbagwa's Stranglethorn Fever wants Fin Fizracket's in the log) and the player skipped or never took that accept, the goal lets go and the route goes on; taking that quest brings it back. |
| `gossip <id>` | `talk`, `vendor` and `train`: at that NPC, on the step the guide is at, Polestar picks the gossip option with that id (the client's `gossipOptionID`) for the player (Shift suppresses; the option "Pick what the step asks for"). Without it, a `buy`, `vendor` or `train` goal still opens the NPC's goods or training by the option's icon. |

## Conditions

Comma-separated names, case-insensitive:

- Classes: `Warrior Paladin Hunter Rogue Priest Shaman Mage Warlock Druid`.
  A class may be negated with `!` (`only !Hunter`). Classes OR together, so
  `only !Hunter,!Mage` admits every class and lint warns: to leave several
  classes out, list the classes the step is for.
- Races: `Human Dwarf Gnome NightElf Orc Troll Tauren Undead Skyborne` (compiled
  to the client's race file names, UnitRace's second return; `Undead` →
  `Scourge`). Skyborne plays on both sides: a guide's `faction` or an `only`
  faction picks the side. Unknown race names are passed through with a warning
  (new Forever races).
- Factions: `Alliance Horde`.

Classes OR together, races OR together, factions OR together; the three groups
AND. `only Warrior,Paladin,Dwarf` = (Warrior or Paladin) and Dwarf.

## Conditions checked during play

`only` says who a step is for; `when` says in which state. A step with
`when` applies only while its predicate holds, checked on the character's
live state while the step is the current one or still ahead. Several `when`
lines must all hold; for "one or the other", write the step twice.

```
step Back to Gornek
  when onquest 788
  when level<6
  turnin 788
```

| Predicate | Holds when |
|---|---|
| `level<N`, `level<=N`, `level>N`, `level>=N` | the character's level compares so with N (1-60); `level` takes no `!`. N may be a point inside a level as for the `level` goal: `when level<12.5` holds below level 12 and in its first half |
| `money<A`, `money<=A`, `money>A`, `money>=A` | the character's money compares so with A, written as for the `money` goal (`when money>=1s`: "only if you can afford it"); `money` takes no `!` |
| `onquest <quest>[,<quest>...]` | any of the quests is in the log |
| `complete <quest>` | the quest is in the log, ready to turn in |
| `turnedin <quest>` | the quest is handed in |
| `available <quest>` | the quest can be taken now: not in the log or done, the level reached, its prerequisites done and none of the quests that close it taken or done (the compiler copies these from the data, as for an `accept`) |
| `has <item> [xN]` | the bags hold N (default 1) or more |
| `upgrade <item>` | Polestar's gear advice rates the item an upgrade for the character (see "Gear upgrades" below) |
| `zone "<Name>"` | the zone text reads so (the zone as the game names it) |
| `subzone "<Name>"` | the subzone text reads so |
| `bound "<Location>"` | the hearthstone is bound there (a bind location, as for `sethome`) |
| `dungeon "<Name>"` | the character runs that dungeon: its answer for it, else its answer for every dungeon (see "Dungeon steps" below) |
| `done <label>` | the step carrying `label <label>` in this guide was completed: it applies, its goals are done, and it was not skipped by the player, a failed `when` or a `skipto` jump (see "Jumps"); not on a `next` line |
| `skill <Profession> <N>` | the character's rank in that profession is N (1 or more) or higher, the profession named as for the `skill` goal (`when skill Cooking 50`, `when skill "First Aid" 1`); one not learned counts as rank 0, so `!skill Herbalism 1` holds while the character has no Herbalism. A weapon skill works the same, by its skill name or its trainer spell's (`when !skill "Two-Handed Axes" 1` while the character has not learned it; `Swords` or `"One-Handed Swords"`) |
| `cooldown item <item>`, `cooldown spell <spell>` | the item or spell is on cooldown, the global cooldown aside: `when !cooldown item 6948` while the Hearthstone is ready. Polestar looks again when the cooldown runs out |
| `knows <spell>` | the character knows the spell: in the spellbook, or a profession recipe learned. `when !knows 100` is for the step that trains Charge, so a character who has it passes on |
| `spec <spell>` | the character knows that specialisation, or knows none of its choice and picked it (a `spec` goal's row): `when spec 9788` is for an armorsmith's steps, `when !spec 9788` for everyone else's. The spell is one the `spec` goal takes |
| `way <key>` | the player picked that way of the guide's choice (a `way` goal's row): `when way meat` for the steps of the meat way, `when !way meat` for everyone else's. No pick yet: no `way` holds. The key is one a `way` goal of the guide offers; not on a `next` line. A step with `way` in its `when` is never stored as it passes: the player may switch, and the route follows the new pick |
| `taxi "<Flight point>"` | the character knows that flight path, named as for `getfp` (the town, or the flight point's full name). `when taxi "Ironforge"` is for the flight a character with the Ironforge flight path takes, `when !taxi "Ironforge"` for the walk the others take. Polestar counts a flight path known once it has seen it on the flight map, on the world map's flight points or learnt ("New flight path discovered"); before that the character reads as not knowing it, so make the `!taxi` way one that works for everyone |
| `rep <Faction> <Standing>[+<points>]` | the standing with the faction is that or higher, the faction and standing written as for the `rep` goal (`when rep "Argent Dawn" Honored`); with points, that many points into the standing or any higher one (`when !rep "Timbermaw Hold" Neutral+1500`). A faction the character has not met is below every standing |
| `buff <spell>` | the character has the aura of that spell id, a buff or a debuff (`when !buff 1126` while the blessing is not on) |
| `equipped <item>` | the character wears the item (`when !equipped 6256` for the step that says to take the Fishing Pole in hand). While the client cannot say, neither `equipped` nor `!equipped` holds |
| `indoors` | the character is indoors, as the game says it: in a cave, a mine or a building (`when indoors` for the step that leads back out). While the client cannot say, neither holds |
| `group <quest>` | the player chose to do that group quest; `!group` holds when they chose to skip it. Until they answer, the route waits at the step and asks (see "Group quests" below); not on a `next` line or a `skipto` |

`!` in front of any predicate but `level` turns it around: `!onquest 788`
holds while the quest is not in the log, `!has 159 x5` while the bags hold
fewer than five. Names can be quoted or bare.

**Once the route moves past a step, its outcome stays.** Polestar stores
whether the step's `when` held at that moment (once the quest log can be
read after login), and reads that from then on: a "buy water" step passed
because the bags were full is stored as skipped and does not come back when
the water runs out, and a step that applied stays done. The player can
unskip such a step like any other; it then applies whatever its `when`,
except a `complete <quest>`: a hand-in can't be done before its quest is, so
an unskipped step whose `when` fails only on `complete` comes back once the
quest is ready. One failure is never stored: a `complete <quest>` that fails while the
player carries the quest (a Wanted hand-in passed before the elite is dead)
is checked again, and the step comes back once the quest is done. Nor, while
the guide lasts, is a failure that can still turn as the player plays it: a
`level>=N` or `level>N` not reached yet, a `skill <Profession> N` not
reached yet (a profession learned or raised later), or `onquest`, `complete` or
`turnedin` of a quest the guide still takes (or one waiting for the
character's level). Such a step comes back if the route reaches it again (the
level-up brings the route back to a quest's accept, and its `when onquest`
step follows it); once it holds behind the live step, it stays passed and its
quest's work is listed under "Still to do" instead of pulling the arrow back,
and with a `skill` in its `when` its accepts are "While you're here" lines at
their giver (a start camp's Camping 101 for a profession learned after the
route passed the camp: "“Camping 101: Mining” at Sam Sarsaparilla");
at the guide's end it is stored as skipped. A step with `group` or `dungeon`
in its `when` is stored as it passes, as the player's answer decides it.
Resetting the guide's progress forgets the stored outcomes.

While its `when` fails, a step counts as one that does not apply: like a step
for another class, it never holds the guide, and a turn-in whose only accept
is in such a step goes with it.

A step with `when onquest Q` (or `when complete Q`) can hand in Q with no
`accept Q` before it: "hand it in if you picked it up elsewhere". When the
guide sees Q handed in (at that step, or on the way before the route gets
there), the step's `when` is kept as holding, so what the step does after the
hand-in (the follow-up's accept from the same NPC) stays on the route; a Q
handed in before the guide ran leaves the step out (Polestar 0.4.2). A `turnin`
whose quest is accepted earlier only in steps with `when` warns: characters
who passed those steps never see it, so give it the same `when` or a
`when onquest`.

Zone, subzone and bind location names work on every client language: the
compiler gives each its area ID where the data names one (see "Places by
ID"), and Polestar compares the game's own name for it, then the name you
wrote. A `taxi` flight point gets its flight master's taxi node, as a `getfp`
does, for the factions the step is for.

**Dungeon steps.** This version of Polestar holds dungeons in the route
back: it reads every `when dungeon` step as one of a dungeon the character
skips (and every `when !dungeon` step as holding), whatever a player saved,
and offers no choice, so a guide plays as its solo route. The steps still
compile and lint as described here.

`when dungeon "<Name>"` is for the steps of a dungeon run: they apply only to characters who run that dungeon, and `when
!dungeon "<Name>"` is the route for those who do not. Dungeons in my route
(Options, Guide, Automation; the setting `behavior.dungeons`) answers every
dungeon: Skip them, Ask me or Run them (Skip by default, so the solo route is
the default), and a character may answer one dungeon (Options, Discovery,
Dungeons). With Ask me, the first `when dungeon` step with something to do now
(an accept the character can take, or for a step with no accept, its other
predicates holding) holds the route until the player answers; one with nothing
to do now is passed. A step with `enter` is the run. Only a pick-up (an
accept) or the run asks; the dungeon's other steps follow the answer, and with
none yet the solo route. An answer changes only the steps still ahead: like
any `when`, a step the route has passed keeps its outcome. A step of a dungeon
the character skips (and a `when !dungeon` step of one they run) has no step
number, so the solo route's numbers stay as they are. A city dungeon is its
faction's only (Ragefire Chasm and the Ruins of Lordaeron the Horde's, The
Hall of Thanes and the Stockade the Alliance's): for the other faction its
steps never apply, whatever the answers, so its guides never carry them.

A run is three parts. Its quests are picked up in `when dungeon` steps on
stops the route makes anyway; the run itself is one `when dungeon` step, also
`when onquest` its quests (a character who chose the dungeon after passing its
pick-ups is not sent to the door with nothing to do), with an `enter` goal
first (the arrow leads to the door) and the quests' objectives (`optional`
for the slow or rare ones); the hand-ins come on the next stops, each in a
step with `when dungeon "<Name>"` and `when complete <quest>` (or `when
onquest <quest>` for one with no objectives), so a run left unfinished passes
them and a later guide can hand in what is still carried. Every step of the
run is behind `when dungeon`: a character who skips it keeps the solo route's
steps. The compiler places a `when dungeon` step from the dungeon route's last
goal and every other step from the solo route's (the spawn nearest the goal
before it, the trainer, the order of the spots), so the solo route compiles as
it does without the dungeon's steps. Where the run shares a stop with the solo
route (a hand-in that opens the dungeon's quest), the dungeon's step does that
stop's work too and the stop's own step is behind `when !dungeon "<Name>"`. A
quest an item inside the dungeon starts, or an NPC inside gives, has no place
the data knows: name it in the run's tip and write only its hand-in, behind
`when dungeon` and `when onquest`. A step of `note`s only never holds (see
"Errands"): the run needs goals of its own.

Gate a run and its pick-ups by level, so the guide never sends a player to a
dungeon too low. The run carries `when level>=<floor>`. The floor is the
dungeon's in the Codex: the highest of the in-game Group Finder's minimum, the
client's own minimum and the level players entered at when they went on to kill
a boss there, to a tenth of a level. Each pick-up carries the floor less the
levels the route plans between it and the run (a pick-up at the run's own
stop, the floor). Below its gate a step doesn't apply: Ask doesn't ask, the
pick-up isn't taken, and the run is passed, so the route keeps the solo path.
`forge guide lint` warns of a run gated under its floor (with a built Codex; an error again once the
leveling route's runs carry their gates),
and `forge judge doors` checks the walk from the stop before the run to its
door against the gate.

```
step Gryan Stoutmantle
  when dungeon "The Deadmines"
  when level>=19.4
  accept 166

step The Deadmines
  when dungeon "The Deadmines"
  when onquest 166
  when level>=19.4
  tip A dungeon for a group of five, levels 17 to 26.
  enter "The Deadmines" @42.5,71.7
  complete 166

step Gryan Stoutmantle
  when dungeon "The Deadmines"
  when complete 166
  turnin 166

step Grind instead
  when !dungeon "The Deadmines"
  level 21
```

Lint counts a `when dungeon` step's goals, and those of quests accepted only
in such steps, as a party's work, like `when group` ("Group content",
Validation): its elite kills are no errors. A hand-in in a step that applies
only while the quest is carried (`when complete`, `when onquest`) asks no
solo work either. `polestar playtest --dungeon "The Deadmines"` (names or map
IDs, comma-separated, or `all`) plays the guides as a character who chose
those dungeons; without it, as one who chose none.

Write the dungeon as the game names it: its name in the client's instance
tables ("Ragefire Chasm", "Deadmines") or an area of that name on its map
("The Deadmines"), case aside. The compiler gives it the instance's map ID
from the same tables as "Group content" (below); a name that is no dungeon
there (a typo, a raid) warns, and the step's `when dungeon` then never holds.
Without the client tables (no `sources` folder beside the data) the name is
not checked. Outside an instance and short of a full party, the guide
window says under a dungeon run's step "Need a group? Press I for the group
finder." (the player's own key for it).

**Gear upgrades.** `when upgrade <item>` is for a step that is worth doing
only when the item beats what the character wears: buying a better weapon,
picking up a piece of armour. It holds when Polestar's gear advice (the
upgrade arrows and tooltips, Options, Gear) rates the item an upgrade now:
the character can wear it at their level, and it scores at least the
"minimum upgrade" better than what they wear in that slot, for their spec
(an empty slot always gains). `when !upgrade <item>` is the route for
everyone else.

```
step A better sword
  when upgrade 2488
  buy 2488 nearest
```

When the gear advice cannot judge the item (it is turned off, or Polestar
knows neither the item's stats nor weights for the spec) the item counts as
an upgrade, so the step is shown and the player decides. Like any `when`,
the outcome is stored once the route has passed the step: a sword step
skipped because the character wore something better does not come back
later. The item id is checked against the data, as for `has`.

**Reputation and auras.** `when rep <Faction> <Standing>` is for a step
that depends on a standing: a hand-in a faction takes only from Friendly, a
grind that is over once a standing is reached. A `skipto` takes it too, to
jump past a grind already done, and so does a `next` option. `when buff
<spell>` is for a step that depends on an effect on the character: ask for
the blessing only `when !buff` of it, sit a debuff out only `when buff` of
it. Both are read live, and Polestar looks again when a standing or the
character's auras change.

```
step Until Timbermaw Hold tolerates you
  when !rep "Timbermaw Hold" Unfriendly
  rep "Timbermaw Hold" Unfriendly

step Wait out the sickness
  when buff 15007
  buff 15007 "Resurrection Sickness" off
```

The faction is checked against the data as for the `rep` goal: a name the
data does not know is an error and needs the faction's id (`when rep 576
Unfriendly`), because Polestar reads a standing by id. A spell id is not
checked.

**Professions and cooldowns.** `when skill <Profession> <N>` is for a step
only some characters can do: one with Herbalism picks herbs on the way, one
below a rank works on it. `when cooldown item <item>` or `cooldown spell
<spell>` is for a step that waits on a cooldown: `!cooldown` while the item
or spell is ready. Both are read live, so the step comes and goes with the
rank or the cooldown until the route has passed it.

```
step Bandages while you wait
  when skill "First Aid" 1
  when !skill "First Aid" 40
  craft 3275 until 40
```

The profession is written as for the `skill` goal. Lint warns about a
profession the data does not know: the predicate then reads the rank by
that name, which only an English client reports. A `cooldown item` id is checked
against the data; a spell id is not.

**Group quests.** `when group <quest>` is for a quest that needs a group (an
elite, an escort): the player decides whether to do it. When the route
reaches a step with `when group <quest>` or `when !group <quest>` and the
player has not answered for that quest yet, the route waits there and the
guide window asks: "Skip it" (the default, the solo route) or "Do it with a
group". Quest automation leaves the quest alone until then. A quest already
in the log and ready to hand in is not asked about: its group work is done,
and the route goes on to the hand-in (#3402). The answer is
kept per character, once per quest, for every guide; Options, Discovery,
Group quests lists them and changes an answer until the route has passed
the step. Options, Guide, Automation, "Group quests" answers every quest the
player has not answered one by one: ask at each (the default), do them all,
or skip them all; then the route never waits. "Do it" makes `when group` hold and `when !group` fail; "Skip it"
the other way round.

Put `when group` on the quest's accept step: when it fails, the quest's
turn-in and objective goals later in the guide go with it, as for any
accept that does not apply. Don't mark the goals of a `when group` (or
`when dungeon`) step `optional`: only a player who chose it follows the step,
and a step of optional goals only is done at once, so that player would get
no arrow (lint: an error in our guides, a warning in other packs). A solo way
to the same objective is a step with `when !group`:

```
step Arachnophobia
  when group 6284
  accept 6284

step Anaya's Pendant, the solo way
  when !group 963
  complete 963

step Anaya's Pendant with a group
  when group 963
  complete 963 group 3
```

The answer is never taken from the quest log: a player may have the quest
and still choose the solo way. The route does not stop to ask about a quest
there is nothing to do for now: one already handed in, or one the step
accepts but the character cannot take (a grey quest "Skip grey quests"
leaves out, one closed for good, one above their level or missing its
prerequisite). The step then applies as if it had no `group`
predicate, and the question comes once the quest can be taken. An `along`
step does not wait; it applies until the answer says otherwise. `group`
cannot be used on a `next` line or a `skipto`, where there is no step to ask
at. The quest id is checked against the data.

### Conditional hand-offs

`next <id> when <predicate>` makes one `next` option conditional: one guide,
one predicate from the table above, one line per guide (naming a guide twice
is an error, so an option has one condition). `next` lines repeat, each adding
its guides in order; one without `when` is always offered, and the comma form
works as before.

```
guide joe-routes/durotar
next joe-routes/barrens-early when level<12
next forever/horde/02-the-barrens
```

Polestar checks the condition on the character as they are when it lists the
options: at the end of the guide, that decides where it goes. An option whose
`when` does not hold is left out of the "Choose your path" window, the guide
menu's "Next" line, `/polestar path` and a route change. With one option left
Polestar goes on to it without asking; with none the guide ends there, like a
guide without `next`. Nothing is stored: the condition is checked again each
time. A subzone is looked up in the zone where the guide ends.

A pack with a `when` anywhere (on a step or a `next` option), or a `level`
goal inside a level (`level 12.5`), is written in pack format 4, which
Polestar 0.2.6 and later read. A `when money`, `when dungeon`, `when
upgrade`, `when done`, `when skill`, `when cooldown`, `when group` or `when knows`
predicate (above) writes format 5 (Polestar 0.3.0 and later), because 0.2.6 knows `when` but
not those predicates; `money`, `task`, `enter`, `cast`, `abandon`, `destroy` and `die` goals also need format 5
(docs/PACK_FORMAT.md). A `when taxi` predicate writes format 10 (Polestar
0.4.0 and later); a goal marked `either` or with `upto`, a `when rep`, `when
buff`, `when equipped` or `when indoors` predicate, a `buff`, `deposit` or
`equip` goal and a `rep` goal with points write format 11 (Polestar 0.4.1
and later).

## Along the way

`along` marks a step whose goals the player does on the way, without
stopping the route: "kill 8 boars on your way to Goldshire and back". The
route passes over the step at once. From then on its open goals are listed
in the guide window under the current step, "Along the way" (up to six,
with their progress; not in the compact window), until they are done.
Clicking one points the arrow at it, if it has a place, until it is done.
An along step is no step of its own for the player: the window never pages
to it, it has no number in "N / M" or the progress, and "Then:" and Up next
leave it out. With `along until`, the heading reads "Along the way, until
step N" while every goal listed ends at the same labelled step.

With `along until <label>`, the list ends when the route reaches the step
carrying `label <label>`, except for the goals of a quest that still has
work open: those stay listed until that work is done (the labelled step is
often the one that hands the quest in, and it shows what is left). The label
must be on a later step of the same guide.

```
step Boars on the way
  along until camp
  kill 113 x8 quest 33.1

step Goldshire
  goto 42.1,65.9 "Goldshire"

step Back at the camp
  label camp
  turnin 33
```

The route goes straight from "Boars on the way" to "Goldshire", and the
boar count shows under the steps until "Back at the camp". If the boars are
needed before going on, hand the quest in at the labelled step, as here: the
turn-in waits for the kills.

Along suits goals the game counts wherever the player is: quest objectives
(`kill`, `collect`, `interact`, `use`, `talk` with `quest`), quests taken or
handed in, bag counts (`collect`, `buy`), `level`, `skill`, `explore`. A goal
Polestar checks off only on the step the route is on (`goto`, `hearth`,
`getfp`, `fly`, `vendor`, `train` but a profession's, and `kill`, `talk`,
`interact` or `use` without `quest`) never checks off in an along step and
warns.

An along step can have `only` and `when` like any step: one that does not
apply when the route passes it is never listed, nor is one the player
skipped.

A label names one step: letters, digits, `-` and `_`, in the case written
(`label Camp` is not `camp`), once per guide.

A pack with `along` or `label` is written in pack format 4, like `when`.

### Background goals

Some collections are slow and spread over the whole zone: an item one mob
in four drops, from mobs that roam everywhere the route goes. A step of
their own sends the player to farm them in one place, while the route passes
the same mobs all the time anyway. `background` on an `along until` step
marks such goals: they are listed under the current step from the quest's
accept until the step that hands it in (the label), with their progress, and
they never hold the route.

Each quest objective in a `background` step needs a **finish step** before
its hand-in: a plain step that works the same objective at the densest spot
nearby. A player who already has the count passes it at once (its goal is
done; for an item, `when !has <item> x<count>` keeps the step out of the
route altogether); one who is short is sent there to finish before the
hand-in.

```
step The Crossroads
  accept 844

step Plainstrider Beaks as you go
  along until q844
  background
  tip Plainstriders roam the plains all over the Barrens.
  collect 5087 quest 844.1

step Razormane camp
  tip Plainstriders here count toward the beaks.
  kill 3267 quest 871.1

step Finish the Plainstrider Beaks
  when !has 5087 x7
  collect 5087 quest 844.1 @50,21

step The Crossroads
  label q844
  turnin 844
```

Keep `background` for real slogs, where the players' recordings show either
many kills for the count (a low drop rate) or a long search between kills
(sparse or contested mobs: minutes between kills of the droppers), with the
dropping mobs spread along the route. Anything one area finishes quickly
stays a step of its own. Put the finish step where players get the most
kills a minute, not merely where the spawns are densest. For the generated
guides, a `background` record in `data/guide-fixes.json` writes all of this
(docs/FORGE.md, "Fixing a generated guide").

`background` changes nothing in the compiled guide: Polestar reads the step
as the along step it is, so a pack with it is written in pack format 4, like
`along`.

## One of several

`either` marks alternatives: the goals of a step that carry it are a set,
and the step is done when any one of them is. The others then read done
too, so the step never waits for a second one. Goals of the step without
`either` hold it as usual.

```
step Volcor, in the furbolg cave
  accept 994 either            -- Escape Through Force: fight the way out beside him,
  accept 995 either            -- or Escape Through Stealth: he slips out alone

step Terenthis, in Auberdine
  turnin 994
  turnin 995

step Something to drink
  buy 159 x5 either            -- water from the innkeeper,
  collect 1179 x5 either       -- or the milk already in the bags
```

Use it where the game offers a choice (two quests of which a character gets
one, any one of several items) or where two ways lead to the same end (the
boat `either` the tunnel). A set needs two goals or more, and none of them
`optional`: an optional goal never holds its step, so it cannot be one of
the ways to finish it. A step has one set; a goal that is not for the
character (`only`) is no way of theirs and finishes nothing.

A quest taken as one of an `either` set is a choice, like an `optional`
accept: its turn-in, objectives and `complete` goals later in the guide
apply only while the quest is in the log or handed in, so the quests the
player passed over never hold a step (Terenthis above asks for the one hand-in
the player has). Polestar does not take the others for the player either:
with "accept quests" on, the first quest of the set the player takes is the
only one. Quests the data knows to close each other are what a set is for,
and lint does not warn that one of them "is not offered once" the other is
taken while both are of one set.

A pack with `either` is written in pack format 11 (Polestar 0.4.1 and
later): an older Polestar would wait for every goal of the set.

## Specialisations

Blacksmithing, Engineering and Leatherworking let a character take one
specialisation, through quests that only the chosen one's characters do.
A guide offers the choice as one step: a `spec` goal per specialisation,
each `either`, with what it gives as its note and its giver as `npc`, a
`task` for not choosing yet, and a `note` on how lasting the pick is. The
steps of each choice's quests carry `when spec <spell>` and `when !knows
<spell>` (once learned, its quest steps are past), and every later step
that differs carries `when spec <spell>`.

```
step Choose your specialisation
  when !knows 9788
  when !knows 9787
  spec 9788 either    -- Plate armour recipes, best for tanks
  spec 9787 either    -- Weapon recipes, then an axe, hammer or sword master
  task "Not now" either
  note "Its quest makes it final."

step The armorsmith's quest
  when spec 9788
  when !knows 9788
  task "Craft the armour and hand it in"
```

The player picks by clicking a row; the pick is kept per character, so the
single and paired guides of the profession follow it, and the player can
change it until the character learns a specialisation. From then on the
learned spell decides: a character who already has one never sees the step
and goes straight to that specialisation's steps. A pack with `spec` is
written in pack format 12 (Polestar 0.4.4 and later).

## Ways

A guide that can be played more than one way asks first: a step of `way`
goals, each `either`, each with its label, its icon item and a line on what
it means. The steps of each way carry `when way <key>`; steps every way
shares (training a rank, reading a book) carry none.

```
step How do you get your ingredients?
  way meat "Cook what you kill while leveling" item 769 either -- Meat from the beasts on your route
  way fish "Fish or buy at the Auction House" item 6291 either -- Fish you catch or buy
  note "Switch any time: pick the other way on this step."

section Cooking 1-50

step Get 55 Chunk of Boar Meat
  when way meat
  collect 769 x55 nearest gather levels 1-10
  auction 769 x55

step Get 55 Raw Brilliant Smallfish
  when way fish
  auction 6291 x55
```

Until the player picks, the route waits at the choice step and the arrow
leads nowhere. The pick is kept per character and guide, so a /reload or
another session goes on down the same way. The player can come back to the
step and click the other way at any time: steps gated on `way` are never
stored as the route passes them, so the route goes to the new way's first
step still open at the player's skill or level, and what was done on the old
way (ticks, items in the bags, recipes, ranks) stays. Clicking the picked way
again takes the pick back and the guide asks again. In a profession guide
the step shows as a choice ("Pick one way", a row per way with its icon and
line); elsewhere as the step's rows. A pack with `way` is written in pack
format 13 (Polestar 0.4.5 and later); an older Polestar refuses the pack as
too new.

## Part of an objective

A quest objective is one line of the quest log, and a goal with `quest Q.O`
is done when that line is. Some lines are worked in two places with other
steps between them: four of the ten kobolds at the camp by the road, the
rest at the mine after the hand-in next door. `upto <N>` ends a goal at N of
the line's count, so each place gets a step and the route moves on between
them:

```
step The camp by the road
  kill 6 quest 7.1 upto 4 @47.6,35.1

step The mine
  kill 6 quest 7.1 @52.3,26.8
```

The first goal reads 0/4 and is done at four kills (or more: a player who
killed seven there has it done too); the second counts the whole line,
4/10 on arrival. `upto` goes on a goal that counts a quest objective
(`quest Q.O`, or `quest Q` where the data finds the line); on any other goal
it is an error. A part that is the whole of the line's count is the
objective itself, and lint says so. A pack with `upto` is written in pack
format 11 (Polestar 0.4.1 and later): an older Polestar would hold the step
until the whole objective is done.

## Guide kind

A guide's kind decides which parts of the guide window it shows and what
the window's ⋯ menu offers. Most guides need no `kind` line: the category
gives it (`Leveling` or none: `leveling`; `Professions`: `profession`;
`Reputation`: `reputation`; `Dungeons`: `dungeon`; `Class`: `class`;
`Collectibles`: `collectible`; `Exploration`: `exploration`;
`Miscellaneous`, `Legacy` and any other: `misc`). A guide whose category
says one thing and whose window should show another sets it: a reputation
guide filed under `Miscellaneous` writes `kind reputation`. The compiler
writes `kind` into the pack only when the header sets it, so packs without
it read as before.

| Kind | The window leaves out | The menu |
|---|---|---|
| `leveling` | nothing | everything |
| `profession` | the XP line and the route's pace (the row shows the profession's skill instead: `Tailoring 87 / 150 · next stretch to 100 · step 29 needs level 35 (Artisan Tailoring)`), Still to do and While you're here rows of quests | leads with the profession's nearest trainer; no Free mode, Hand in finished quests or Clean up quest log |
| `reputation`, `dungeon`, `class`, `collectible`, `exploration`, `misc` | the route's pace | everything |

A part's own setting (Options: the XP line, the pace, Still to do) still
turns it off for every kind. The addon's table is `ns.GuideKinds`
(`addon/Polestar/Core/Guides.lua`); `Engine.GuideKind()` gives the kind of
the guide in view.

A `dungeon` guide's window shows its dungeon in place of the step's person
(docs/DESIGN.md, "The Guide Window"): the dungeon's picture and name and a line
only when your level is under its floor; the step follows as any guide's, with
its way in (`goto … entrance`) as the last row, the hourly instance count under it
from one short of the cap. It repeats nothing the Dungeons page and the step list
hold (the level range, the group, the run's quests).
It finds the dungeon by the guide's title (a Dungeons page's name, "Wailing
Caverns"); a pack's Lua guide may name it by `dungeon` (its Dungeons key,
PACK_FORMAT). Polestar's own pick-up guides are this kind.

## Sections

A profession guide groups its steps under skill ranges. A line
`section <Profession> <from>-<to>` in column 0 (between steps, or after the
header) starts one: every step after it, up to the next `section`, is under
that range, and the guide window shows the range as a heading over them
("First Aid 1-40"), in the accent colour while the player's skill is in it.

```
section First Aid 1-40

step Linen Bandage: cloth
  collect 2589 x41 nearest

step Linen Bandage (1-40)
  craft 3275 until 40

section First Aid 40-50

step Heavy Linen Bandage (40-50)
  learn 3276
  craft 3276 until 50
```

The guide starts where the player is, whatever skill they load it with:

- The steps under a section whose end the player's skill has reached are
  done; the first open step is in the range their skill is in. A step under
  such a section that trains a profession rank the player still lacks
  (`train First Aid Journeyman` at 75/75) still holds the route.
- A `collect` or `buy` with a count (`x41`) under a section asks only for
  what the section's crafts still need: its count, less what the `craft …
  until` goals of the section would have used to bring the skill from the
  section's start to where it is now (the expected crafts, from the recipe's
  skill-up colours: every craft gives a point below yellow, then (grey -
  skill) / (grey - yellow)). A material of a counted craft whose item an
  `until` craft uses (a bolt of cloth) shrinks with that item's share.
- Both are recomputed as the skill rises and when a rank is trained.

Write a guide's sections for one profession in rising order (lint warns
otherwise); the profession is named as for `skill` (quoted to use a name
the data lacks). A `section` with no step under it is an error, and header
keys go before the first `section`. An older Polestar ignores sections and
plays the steps from the start, so a pack with them needs no newer format.

## Materials

A crafting guide's materials can be gathered or bought: each "Get it" step
shows its ways as choices ("Pick one way:") and the player picks one per
material, any time; the pick is kept per character and guide. Nothing asks
beforehand. A section writes both ways for each material it needs that the Auction House
sells: the item's `collect` marked `gather` and an `auction` goal. Polestar's
profession guides write one "Get it" step per material, the farm first and
the Auction House as its last line (#3661); what no step farms (a pattern)
goes in one Auction House step after them:

```
section Tailoring 75-150

step Get Wool Cloth
  collect 2592 x567 nearest gather levels 15-30
  auction 2592 x567

step Get Silk Cloth
  collect 4306 x204 nearest gather levels 25-45
  auction 4306 x204
```

Polestar applies one way per item, never both, and a goal of the other way
does not apply (like a goal for another class: its step passes when nothing
else in it does):

- An item with only `auction` goals is always bought; one with only `gather`
  collects is always gathered.
- Otherwise the player's pick for the item wins. With no pick, the character
  gathers what it can and buys the rest: an item whose `gather` takes a
  profession the character lacks, or a lower rank, is bought, unless the guide
  itself trains that profession, or raises it to that rank with a `skill`
  goal, in a step before the `collect` (the character has it by then, so a
  step shown ahead of its `train` step already gathers); so is one outside its
  levels (from 2 below `min`, and for a bag count with no place, cloth looted
  while levelling, up to 5 past `max`), and one that would take more than 45
  minutes to farm (what the recipe levelled now still needs, at the farm spot
  the arrow picks). In a paired guide (`skills` naming two) what the
  gathering skill gathers is gathered whenever the character has that skill,
  whatever its levels or farm time. A character in Self-Found mode gathers
  everything.

The counts work as for any `collect` or `buy` under a section (above), so an
`auction` goal asks only for what the section's crafts still need. Lint warns
about a `gather` with no `auction` goal for its item in the same section when
the guide buys that item in another section (a player who buys would have
nothing that buys that share); an item the guide never buys is gathered only, on
purpose (a gathering guide's own ore or herbs: its get step offers no choice
for it and the Shopping list never lists it), and an `auction` with no
`gather` is fine (bought only). An `auction` needs `xN`; one for an item that
binds when picked up is an error. A pack with `auction` or `gather` is written
in pack format 10 (Polestar 0.4.0).

## Repeating a section

Put `label <name>` on the opening step and `loop <name> reset` or
`loop <name> keep` on a later step. The loop includes both steps.
A guide can have several disjoint loops.

```
step Upper ridge
  label ridge
  goto 33.6,28.0 "Tin Ore"

step Lower ridge
  goto 30.4,29.7 "Tin Ore"
  loop ridge reset
```

- `reset` clears Polestar's checkmarks and skips in the range before each
  new pass. A `wait` starts its full countdown when its preceding goals
  are done again. Whole-guide loops also restart their waits each lap.
- `keep` preserves those marks and still leads the player through the range
  again. A skipped stop can be revisited while its saved skip stays visible.
  Completed waits stay complete.

In either mode, Skip saves the mark and advances the current lap. The first
skip's banner offers Undo for 20 seconds, even after starting another lap or
choosing Continue route. Undo returns to the skipped stop and rolls the
guide's marks back to before the skip. Unskipping from the step list reopens
that stop and keeps unrelated progress.

A lap ends once the applicable work in its range is settled, including
player check-offs and skips. Each replay can revisit a completed objective
at its destination. The game still owns quest, skill, and other character
progress. A step with no destination or open work advances, and an empty
lap resumes the guide. A forward `skipto` that passes the loop endpoint
resumes the guide at its target.

Choose **Continue route** from the guide window's menu to immediately leave a
loop and resume at the next applicable step. Exits and replay position
persist per character. **Reset Progress** makes exited loops available
again. The instruction is available in compiled packs and exported imports.

## Jumps

`skipto <label> when <predicate>` lets a guide skip a block of steps that
are no longer needed: the player already handed in the follow-up quest, so
fetching its item is pointless. When the route reaches the step and the
predicate holds, the step and every step after it up to the one carrying
`label <label>` are skipped for the character, and the route goes on at the
labelled step. The predicate is one from the table in "Conditions checked
during play"; a step may have several `skipto` lines, and the first whose
predicate holds decides. The label must be on a later step of the same guide.

```
step Ask about the letter
  skipto camp when turnedin 1235
  accept 1234

step Fetch the letter
  collect 5678 quest 1234.1

step The camp
  label camp
  turnin 1234
```

If quest 1235 is already handed in when the route reaches "Ask about the
letter", the route goes straight to "The camp", and both steps before it read
as skipped.

**The jump is checked once and kept.** Unlike `when`, which keeps
checking a step until the route passes it, `skipto` is checked when the route
arrives at its step (once the quest log can be read after login). A step
passed some other way, done ahead of time, never jumps. Nor does any step of
the block once the player went into it: a step before it with a jump to the
same label done without jumping, or quest work of theirs (an accept, a
hand-in, an objective) done in one up to it. The jump is the block's door: a
save from a release without the jump is often inside already. The jumped steps are
saved for the character with the steps the player skipped, so the jump does
not undo itself when the predicate stops holding. The player can unskip any
of them like a skipped step; the step carrying the `skipto` then takes no
jump again. Resetting the guide's progress forgets the jump.

`when done <label>` makes a step depend on whether another step was really
done: true once the labelled step applies, its goals are done and it was not
skipped (by the player, a failed `when` or a jump). The label may be on any
step of the guide, before or after. An along step counts by its own goals.

```
step Bonus for those who met Willem
  when done willem
  turnin 783
```

A pack with `skipto` or a `done` predicate is written in pack format 5
(Polestar 0.3.0 and later): Polestar 0.2.6 would refuse `done` and never
take a jump.

## Steps of places only

In a leveling guide (category `Leveling`, the default), a step whose goals,
notes aside, are only `goto`s, a `fly` or `enter` is no step of its own: the
compiler writes it with `via = true` (#4467). The player never sees it in the
step list, never has to complete it and it never holds the route; it stays in
the guide as a hint of the way to the step after it. Its index stays, so saves,
baked legs and labels point where they did. The guide's last steps of places
only, with no step of work after them, are where it ends, not a way to a step:
they stay steps (a guide made only of places, too).

The via steps right before a step are that step's vias. While it is the live
step, the arrow goes by the first via still ahead (its last `goto`, or the
flight's landing), then on to the step's work, unless the player

- stands within 40 yards of it, is nearer the work than it is (past it), or
  going by it would be more than 1.5 times the straight way (they came another
  way, or a teleport, the Hearthstone or a flight set them down elsewhere);
- has a faster way (the travel route on): a class teleport, the Hearthstone, a
  flight or a boat straight to the work that beats the way by the via.

So a Mage who teleports past a checkpoint is never pulled back to it. A step
that is done is never the live step, so its vias are never read: the arrow goes
on to the next unfinished step. While the step's work is in another zone, the
live step reads "<title> · <zone>" and its line under the title is the way the
travel route chose ("Hearth to Everlook, then fly to Nordrassil"). With the
travel route off, or another addon's arrow, a via is a plain waypoint passed on
arrival. `along` steps, steps for other classes and races, and other categories
(class, profession, reputation guides) are as written.

A step of places only that must stay a step says why with `keep <kind>
<reason>`, the reason in a few words:

| Kind | When |
|---|---|
| `door` | a door or a cave's mouth the walking maps can't see: the druids' building in Darnassus, a barrow den, a cellar |
| `instance` | an instance's entrance |
| `boarding` | a ride the travel route can't plan: an NPC who teleports you, a boarding whose timing matters |
| `phasing` | a place that starts a phase or an event |
| `safety` | a spot to stand at, where the travel route would walk on: the place to pull to, one at a time |

```
step Cenarion Enclave
  keep door the walking maps have no way up inside the druids' building: its south door first (#1338)
  zone Darnassus
  goto 35.8,11.6 "Cenarion Enclave"
```

A kept step passes once the step it leads to is done (a door before a hand-in
already made). A detour for safety is better written in the walking maps (a
wall, a dearer stretch) than as a kept step. `keep` without a known kind or a
reason is an error; on a step with work of its own, or outside a leveling
guide, a warning. For Polestar's own guides the `keep` comes from a
`data/guide-fixes.json` record (`way.keep`), so a guide build writes it again.

## What the compiler fills in

| Missing | Filled from |
|---|---|
| quest title | `quests.json` |
| quest giver / turn-in target | `start` / `end` of the quest; `npc`/`object` modifiers pick one explicitly |
| coordinates | the target's spawns, trying maps in order: the current zone, then maps the guide already used (most recent first), then anywhere. On the chosen map: the spawn nearest the previous goal when that goal is on the same map, else the centroid of the highest-priority candidate. A `when dungeon` step takes the previous goal and the used maps from every step before it, any other step from the steps before it that are not `when dungeon`, which a character who skips the dungeon never walks ("Dungeon steps") |
| `kill` target name | `npcs.json` |
| `kill` NPC side `npcFaction` | `npcs.json`'s `faction` of the kill's NPC when it is `A`, `H` or `AH` (friendly to Alliance, Horde or both; none for a hostile NPC, and none on a placeholder target whose `npc` is dropped). The target button searches a kill target friendly to the character's side by its plain name (waking a Lazy Peon, healing Mountaineer Dolf), and every other one past a friendly namesake (#4433) |
| `collect` coordinates | every drop source with spawns, ranked as above (zone, used maps, nearness), then by drop chance. On the chosen map only the likely sources count (at least half the best chance there). Where elites (rank 1-3, hostile) drop the item beside normal mobs or objects, each at 1% or more, only the normal ones count, whatever the elites' chance, and a place of theirs with more elite spawns than its own within its radius (at least 70 yd) is an alternative spot: the point and the arrow lead to the normal mobs, not into the elite camp. An item only elites drop there keeps them. For a quest objective, mobs 3 or more levels above the quest (their lowest level) are left out where their higher chance would push the likely sources nearer the quest's level under that bar: those set it instead (a level 7 quest's seeds come from the level 5 Timberlings beside the giver, not the level 10 Elder Timberlings across the zone) |
| `collect` source `from`, `fromAlso`, `fromId`, `fromAlsoId`, `fromKind`, `fromRank`, `fromFaction` | a `collect` (quest objectives too) whose item has one source with spawns, or one that drops it at 50% or more, and at most 8 sources at 2% or more (not cloth that drops everywhere); where normal mobs or objects and elites both drop it at 1% or more, only the normal ones are named, as the arrow leads to them (so are they where a rare tops the droppers and normal mobs drop it at 50% or more, and the sources near a quest's level where mobs 3 or more levels above it would crowd them out, as for the coordinates): when the named source spawns nowhere on the step's map but another source does (the goal is placed there), the names come from the sources there (#2275: Call of Fire's Fire Tar in Loch Modan names the Tunnel Rat Geomancers, not the Barrens' Razormane): the source's name, a second source of the same kind at 50% or more, their ids, `npc` or `object`, the NPC's rank (1 elite, 2 rare elite, 3 boss, 4 rare) and faction (`A`, `H`, `AH`; none for a hostile mob). The goal line names it, in the client's language by its id: "Kill Grell or Grellkin for Fel Moss" for an enemy, "Collect Oats from Sack of Oats" otherwise (nothing added for an object named as the item); with author `text` the line under it says "Kill Aean Swiftriver (rare elite)" or "From <name>"; a quest started by that item reads as one line ("Runed Scroll: kill Aean Swiftriver (rare elite)") |
| `collect` source NPCs `fromNpcs` | every `collect` placed among its sources, whether the data placed the point or the author did and the data has the target there (as `spots`): the creatures its point and spawn areas belong to, the one the point itself belongs to first, then the other likely sources there (as above), at most 5. Objects are left out, as a macro can only target a creature. An item nothing drops gets the NPCs the data lists as its vendors instead, where they have spawns: those hand it over in their gossip window (the Warsong Scout's update), and nothing else would name them; a `collect` whose author named an `npc` carries that instead. The target button names them, in the client's language by their ids, before the item's own droppers, whose drop chances rank them over the whole world: for an item many creatures drop, those are mostly in other zones |
| `collect` per-spot sources `fromNpcsAt` | a `collect` whose spots' connected spawn areas hold likely sources its `fromNpcs` leaves out: those follow in `fromNpcs`, up to 32, with sources inside the marker circles reserved before connected additions. `fromNpcsAt` lists per spot, in `spots` order, the places in `fromNpcs` of its targets: sources within its radius and a yard first (most spawns first), then other kinds in the same connected areas (most area spawns first). Areas link eligible, named NPC spawn points within 300 yd, as for Strays below; each area must have a spawn inside the circle. At a hand-placed point (`@x,y`) an area adds only the sources spawning at the point (within 250 yd): the author chose that camp over the others, so a chain of spawns does not bring them back (the Foothill Caverns' yetis, not the 32-34 cave's); every source's spawns still form the areas. This keeps overlapping Gray Bear populations targetable for Elixir of Suffering without mixing Centaur Bounty's separate tribe camps. It changes target names, not the arrow's points or radii. If the expanded mapping exceeds the 4096-character limit, the compiler keeps the circle-local mapping when it fits. Not on a `loop` step's goals, whose spots are the loop's points |
| `kill` and `use` credited NPCs `fromNpcs` | a `kill` bound to a quest objective the data credits on several creatures (`objectives[].credit`), and a `use` bound to one or of the item such a quest hands over when taken: those creatures, the kill's own first, at most 5 (Kodo Roundup: the Kodo Kombobulator works on Aged, Dying and Ancient Kodos). A `use` also gets the creatures `mechanics.json` says its item works on (`use-item-on-mob` npcs, and the creatures a `summon-by-item` item is used `on`: its quest's own, or every quest's for a `use` with no quest), so Zapped Giants' shrinker names the giants to shrink (#2238) and Yeh'kinya's Bramble the screechers to kill first (#5333). The target button names them |
| profession, recipe, trainer | `professions.json` (skill line, recipe name, created item, reagents, recipe item; a trainer-taught `learn` gets every trainer of the rank that teaches it, both factions (a smart target), unless `npc <id>` names one). Classic profession names resolve without it. |
| faction | `factions.json` by name (lowest id on ties) or id |
| objective index | the quest's objective whose `id` matches the npc/item, when `quest Q` has no `.O` |
| count | the linked objective's count |
| Era frame flag `f = "e"` | when coordinates come from Era-frame data, or were typed in an `era` guide/goal |
| spawn areas `spots` | every goal placed at an NPC or object that spawns at more than one place, hand-placed `@x,y` goals whose target the data also knows, and kill, collect and interact goals players' recordings place: see "Spawn areas" below |
| group content `group` | elite work, dungeon and raid quests and goals on an instance map: see "Group content" below |
| escort `escort` | the accept, `complete` and objective goals of an escort quest: see "Escort quests" below |
| repeatable hand-in `repeatable` | a `turnin` (not `direct`) of a quest `quests.json` marks repeatable: the game never marks it completed, so Polestar stores the hand-in, one per goal, and counts the accept and work of the same quest before it, back to the previous turn-in of it, done with it (Zorbin's Ultra-Shrinker quests, #3334); with no stored hand-in, it also counts as handed in while the quest is out of the log and a later `collect <item> quest Q.O` of its step, for another quest and one of its `rewards` items, has its objective counted or its quest done in the game (a tick on the collect does not count: Bailor's Ore Shipment and Jordan's Refined Ore Shipment, #5197) |
| later hand-in `carriedTo` | `complete` and objective goals of a quest only a later guide of the chain hands in: see "Quests carried to a later guide" below |
| placeholder target `logLine` | a `kill` or `talk` on one of the game's placeholder targets (a "[DNT] Kill Credit", "PvP Graveyard Credit Marker", "Trigger Ichman", #2614): its `npc` is dropped, `target` (`npcName`) is the name the placeholder carries ("[DNT] Kill Credit: Twilight Thrall" -> "Twilight Thrall"), else the objective's own text, else the goal's note, and the guide window reads it by its quest-log line. None of the three is an error. A `complete`'s `objs` leave out a placeholder's text the same way |
| fresh start `fresh` | a leveling guide that other leveling guides lead to: how much of its quest XP follows on from their quests: see "Fresh starts" below |
| height `z` | a goal at an NPC or object: the height of that NPC's or object's spawn (`spawnz.json`), so the walk ends on its floor: see "Heights" below |
| place area `area` | `sethome`, `hearth`, `fly` and `getfp` (their location) and `goto` (its label): the AreaTable area of that name, so the goal completes and reads right on every client language: see "Places by ID" below |
| taxi node `node` | `getfp`: its flight point's taxi node (`travel.json`): see "Places by ID" below |
| `sethome` innkeeper `npc`, `npcName` and coordinates | a `sethome "Location"` without `npc`: the innkeeper of the one inn (`travel.json`) whose bind location is that name (ignoring case) and who serves every faction the goal applies to (a neutral town's goblin serves both). None when no such inn has one: the Alliance innkeeper's inn on a goal for both factions gets none |
| `getfp` flight master `npc`, `npcName` and coordinates | a `getfp "Location"` without `npc`: the flight master of the taxi node it gets (`travel.json`), the one node of that name or town serving every faction the goal applies to. None when there is no such node: Booty Bay, with one flight master per faction, on a goal for both factions gets none |
| name tokens `{kind:id}`, `names` | the game's names in every text a player reads, so each shows in the client's language: see "Names in texts" below |
| (a note dropped) | a goal's `--` note that only names the goal's own NPC, object, target or item (`accept 6181 -- Quartermaster Lewis`): the goal shows that name already, in the client's language |

**Names in texts.** A text the player reads (the guide's `title`, `why`,
`pitch`, `pros`, `cons` and `reward text`; a step's title and `tip`; a goal's
`--` note and display text) names quests, NPCs, places and items in English.
The compiler writes each name it can tell apart as a token, `{kind:id}`, so
the addon shows the game's own name there on every client language
(docs/TRANSLATING.md, "Guide texts"), and a translator writes only the words
around it. It looks, longest name first and with its exact case, for: the
names the step's own goals give (quests, givers and enders, targets, items,
collect sources, smart-target candidates, rewards, reagents, quest objectives,
spells, factions, professions), then the whole guide's, the zones of its maps
and the AreaTable areas in them, then any zone and any open-world area whose
name is unique, the professions and their reagents, and any NPC, object or
item of the data whose name has two words or an apostrophe, then the
client's spell names (the Forever `SpellName` table of the client build
`meta.json` names, cached beside the data: any spell of two words or more, or
with an apostrophe or colon; a one-word class or profession ability only in
Class and Professions guides, or after "cast" or "your"; none another thing
of the game shares, except, in a guide whose `class` names the spell's class,
that class's own spell where an NPC, object, item, quest or faction has its
name ("Cold Snap" in a Mage guide is the talent, not the staff; a place
keeps its name), no profession rank spell, no spell owning something
("Blizzard's designers"), and no one-word spell used as a verb: taking an
object or opening a sentence that goes on in lower case, "Polymorph a
naga"; nor a name of a faction of the client's `Faction` table, "Burning
Blade"). A place, NPC or
object the game names with a leading "The" matches without it ("Molsen
Farm" is the game's "The Molsen Farm"), and a zone or area ending "City"
without that ("Stormwind"). An NPC of the step's or the guide's own goals
also matches by its first name ("Dalinda" for Dalinda Malem) where that
word has four letters or more, no other NPC of the step (or guide) shares it,
no other NPC of the data starts with it ("Defias" stays words), and the word
after it is not the rest of the NPC's name ("Lashtail raptors"). Other
languages show the game's name there, and an English client reads the
author's own words (the compiled guide's `written`). A name in its
English plural ("Harvest Watchers"), in lower case ("the Jansen Stead") or
inside a longer word stays words, as does a name right next to a capitalised
word or before "of <Capitalised>" that would make it a longer name the data
lacks ("Rot Hide" gnolls, "Young Wetlands Crocolisks", "Cleft of Shadow",
"Elixirs of Shadow Power"; a possessive, a profession rank or a sentence's
opening word does not count),
and a one-word name the pack's texts
also use as a lower-case word ("Barracks"), and two names a space apart (a
name the data lacks, "Longshore Murloc Gills"). In a step's title,
an object no goal of the step names stays words before a lower-case word:
"Dark Iron dwarves" though the data has an object named "Dark Iron"; alone
("Trade District", a city's sign) it is that object's token. An object the
step's goals name is its token there too, and compile and lint warn when a
lower-case word follows it: reword the title if the words mean a kind of
thing. "and" or "or" after it end its name ("Supply Crate and Defias
Bandit") and draw no warning. You may write a token yourself, `{npc:240}`:
its kind and id must be in the data.
`i18n guides stats` counts the tokens, by kind and by where the compiler
found them.

**Spawn areas.** Mobs, quest objects and some NPCs spawn at more than one
place, and a player who finds nothing where the arrow led must be able to try
the others. So a goal placed at an NPC or object gets every place its target
spawns: `spots = { { x, y, r, n, alt }, ... }`, each the centre (map percent,
in the goal's own `map` and frame `f`), radius in yards covering its spawns
(measured through the map's Era frame, else its Forever one: Zephras Isle,
Riverglades and the other maps Forever added have only that),
and spawn count of one cluster of the target's spawns (for `collect`: the
likely sources' spawns on that map, mobs, objects and nodes, as chosen above).
Every known spawn on the goal's map lies in a spot (the reference data's
evenly spread points and the ones its per-map cap left out, `more` in
docs/ARCHITECTURE.md, "Reference data"). Spots with `alt = true` are the
other places it spawns: the arrow never picks one on its own, but the world
map marks them (fainter) and moving on by hand reaches them (the arrow button,
a click on the arrow, a click on a mark). The clusters come from the quest
database's clustering (`tools/lib/questdb/cluster.js`). Same map only. The goal
keeps its `x`/`y` as the default point. A target with a single spawn on the map
gets no `spots`, except an NPC who walks around:

- **Walkers** (a goal at an NPC, such as an `accept`, `turnin` or `talk`, whose
  spawn walks a path or wanders 20 yards or more from the middle of its walk:
  `data/forever/moves.json`, from CMaNGOS classic-db's creature movement; the
  spawn within 15 yards of the goal's point, as for heights): its one spot is
  the walk, its centre and the radius that covers it, so the map circles the
  ground he walks and the arrow counts it as reached. Deathguard Bartholomew
  walks round Brill's graveyard (#741). Without `moves.json`, none.

- **Points** (a `kill`, `collect` or `interact` whose target stands at a few
  known points rather than anywhere about a camp, #1944): each point is a spot
  of its own, the target's spawn exactly, with `r = 0` and no count: every
  spawn of an object (of the objects a collect comes from) while there are 40
  or fewer on the map, and every spawn of a creature that spawns at 8 places
  or fewer, no two within 70 yd of each other (a camp's mobs wander it) and
  none walking about (`moves.json`, as for walkers). Spawns within 5 yd of
  each other are one point (the data lists some twice). A stray (below), or a
  point in the camp of elites the goal's droppers were chosen over, is an
  alternative; open points come first, then alternatives, each by `x` then
  `y`, so goals on the same target write the same list. A goal point at an
  alternative (the spawn nearest the previous goal) moves to the nearest open
  point; a hand-placed goal keeps its point and gets the points of the target
  at it, where the data agrees (see Hand-placed), as its spots only when one
  of them is within 50 yd of the point (else its own spot leads and the points
  are alternatives). The maps mark every point,
  on the minimap too, rather than shade regions, and the arrow leads to the
  nearest point the player has not checked: within the arrival radius of one
  it counts as checked and the arrow moves on at once to the next (checked
  points come back after 300 s: objects respawn). More than 40 objects
  (herbs, ore, crates all over a zone), creatures in a camp, at more places
  or walking about keep the spawn areas below, and a `loop` step's goals its
  gotos.

- **Places** (6 spawns or fewer: a named NPC or a quest object that appears at
  one of a few places, or the handful of mobs an objective needs): every place
  is a spot the arrow may pick, spawns within 70 yd of each other being one
  place, radius at least 15 yd. Places within 250 yd of their centre work as
  camps (below); further apart, kill, collect and interact goals search them
  like an area objective (`spread = true`, a walk from the goal's point).
- **Camps** (90% of the spawns within 250 yd of their centre): clusters of
  70 yd, widened for thinly spread mobs to twice the median spacing between
  neighbouring spawns (at most 250 yd); radius at least 15 yd. The arrow picks
  among the clusters of two or more (all of them when none has two), nearest
  to the goal's `x`/`y` first, at most 6; lone spawns and clusters past the 6
  follow as alternatives. At runtime the waypoint is the spot nearest the
  player and the arrow counts the whole area as arrived.
- **Area objectives** (spawns reaching further: raptors all over the northern
  Barrens) also get `spread = true`. Clusters as for camps; every cluster
  counts, lone spawns too, each at least as wide as the spacing between spawns
  (40-150 yd); beyond 12 the searched ones are spread evenly over the area
  (farthest-point picks from the cluster nearest the goal's point), ordered as
  a walk from the goal's point, and the rest follow as alternatives. At runtime
  the player searches spot by spot: the arrow says "Search here" inside a spot
  (never "Arrived"), moves on to the nearest spot not visited lately once the
  player leaves it, and the map shades every region the spots cover.
- **Strays** (every goal the data places, any verb, whose target has more
  than 6 spawns on the map): when the spawns, linked wherever two lie within
  300 yd of each other, mostly (three quarters or more) form one area, a group
  of one or two spawns apart from the rest is a stray: a mob or two on their
  own, hundreds of yards from the camps. A stray is an alternative, and a goal
  point at one (the spawn nearest the previous goal) moves to the nearest other
  spot, so the arrow leads to the area that holds the target. A sparse trail of
  three or more spawns is not a stray; nor is anything of a target with 6
  spawns or fewer, or one spread over a zone with no area holding most of it.
  A stray can still be the place a step means (a named mob that drops the item
  too): place such a goal by hand (`@x,y`), or put it in the step at the camp.
- **Hand-placed** (`@x,y`): the author's point is the spot the arrow takes,
  wide enough for any place of the target it stands in, and every other place
  the data knows follows as an alternative. Only where the data agrees: a point
  more than 50 yd from every spawn of an NPC to meet, or more than 250 yd from
  every spawn of a mob or object to kill, collect or click, places the target
  where the data does not (Forever moved it) and gets no `spots`. A route
  through gathering nodes lists every node place of the zone wherever its
  point lies. A target at a few known points (above) gives a point within
  50 yd of one of them its points as the spots the arrow takes; a point
  further from all of them is a place the author chose over them (cloth
  bought at the Auction House, with mobs in the city that drop it), and keeps
  its own spot, the points following as alternatives.
- **Loop** (a step with a `loop` line, for a search the data does not shape
  the way you want: a circuit through camps, round a lake): the step's `goto`
  points, in order, become the spawn areas of each of its `kill`, `collect`,
  `interact`, `skill` and `use … quest Q.O` goals that has no `@x,y` of its
  own and picks no place at runtime (`nearest`), with `spread = true`. A use
  without an objective keeps its own place. The goal's point is the
  first goto, the spots are exactly the gotos (no alternatives, no spawn count
  `n`), each as wide as its goto's `r` (default 30 yd), and the gotos leave
  the step (their labels with them), so the player searches the points one
  after another as in an area objective. Compile-time
  only: the compiled step has no `loop`. It is an error when the step has
  fewer than two gotos, gotos on different maps or frames, an `optional` or
  `only` goto, or no goal to place. A `collect`'s target button names the
  droppers at the points, not the map's best ones elsewhere: at each point the
  likely droppers (as for `fromNpcs`) spawning within its radius, most spawns
  first, or, where none of those spawns, every dropper that does; a point no
  dropper spawns at names the others. Points that all name the same five or
  fewer share `fromNpcs`; otherwise `fromNpcsAt` lists each point's (#1616).

  ```
  step Kobold camps
    loop
    goto 47.6,35.1
    goto 49.0,32.4 r 20
    goto 52.3,26.8
    kill 6 x10 quest 7.1
  ```
- **Gathering areas** (`area <zone> "<name>" …` lines, one per area; no `goto`
  or `loop` beside them; the Mining, Herbalism, Skinning and Fishing guides,
  their paired guides and the crafting guides' Get steps): the step's one
  unpinned `skill` goal (`gain`: the skill points a sweep of the area gives) or
  `collect` goal (`yield`: its items a sweep gives) gets one candidate per area.
  A paired gathering step (Herbalism + Mining) holds one unpinned `skill` goal
  per profession instead: they share the areas (one pick for both, one row
  counting both skills, the step done when both are), and `gain` is both
  skills' points a sweep at the pace that brings them to their targets together.
  `<name>` is the subzone the area lies in, as the client's area table names it
  (shown in the player's language); `near` marks open ground named after the
  subzone nearest it ("Durotar: near Razor Hill"). `lvl` is the least character
  level safe in it: 80% of the spawns inside its outline of the node kinds or
  beasts it names (every one its spawn markers show there) and most of its
  ground have no creature that can reach them more than a level above the
  player, and no such spawn stands by an elite or a town of the other faction
  (the builder trims the outline round one, or leaves the area out). `count` the
  nodes it keeps up at once (Skinning: its beasts, `levels` their levels), `lap`
  the seconds a sweep through its nodes takes, `items` what its nodes give, most
  first, `respawn` its nodes' grow-back seconds, `starter`
  a starting area's own, `skill` the profession rank it asks (a water: where no
  fish get away; offered once the player has it), `nodes "<kind>,<kind>"` the
  node kinds the step gathers there (their names as the game's objects have
  them: their spawn markers show while the guide is open), `beasts
  <npc>:<count>,…` the creatures it skins there, how many of each, most first,
  `stands <x,y> …` a water's fishing stands (walkable land at its edge within
  cast range): the arrow leads to the planner's best stand from outside, the
  nearest from inside; within 20 yd of one is here.
  `at` is its outline (three corners or more, map percent; where the arrow leads
  in from); Era-frame unless `live`.

  The window lists the areas for the character's level, best first (travel
  there plus the time the rest takes, the player's own map first while it is
  competitive, the one they stand in first while its time is within 10% of the
  best one's, marked Best then too, and once first until it falls 25% behind; a
  water a fisher stands at always first): never one above their level or
  rank, never one only reached through zones that start more than 2 levels
  above them (a level 3 Tauren is never sent across the Barrens), a starting
  area's own only up to its `lvl` plus 5 unless nothing else is left, and of
  areas with one name the largest safe one. Each row has the area's nodes, the
  level it is safe from, the travel time ("here" in it) and a Guide me; the
  player's pick is kept (per character, guide and step) while it stays safe for
  them. The arrow leads into the area the fastest way: to the nearest cluster of
  its own veins (without spawn data, the nearest point of its edge), or by a
  flight, boat or zeppelin landing inside it. The player is in the area while
  the game puts them in its subzone or they stand within 60 yards of its veins
  (open ground: within 150 yards of its outline), and out of it again 15 yards
  past where they last were in it; in it the arrow rests with the profession's
  glyph and one line ("Roam
  Red Cloud Mesa for Copper Ore · Veins show on your minimap";
  a water: "Fish here until 150"). While any gathering guide is open, its step's
  `nodes` (Skinning: `beasts`) show every known spawn on zone maps and the
  minimap. Inside it with nothing gathered for its `respawn` times 0.6 (2.5 to 7
  minutes), the window offers the next area ("Try … next") until something is
  gathered there again.

  ```
  step Mine Copper until 65
    area Mulgore "Red Cloud Mesa" lvl 1 count 10 lap 412 gain 1.0 items 2770 only Horde starter respawn 277 nodes "Copper Vein" at 49.3,93.6 49.7,88.2 42.0,80.1 40.1,85.0
    area Durotar "Razor Hill" near lvl 6 count 3 lap 320 gain 0.6 items 2770 only Horde respawn 259 nodes "Copper Vein" at 50.1,40.0 55.2,38.1 56.0,45.3 51.0,46.2
    skill Mining 65
  ```
- **Recorded** (a `kill`, `collect` or `interact` bound to a quest objective,
  `quest Q.O`, outside a `loop` step, that players' recordings place:
  `data/recorded/quests.json` beside the reference data, from `forge record
  learn`, docs/forge/learn.md): the objective line's trusted spots, each backed
  by at least the snapshot's `thresholds.spotVoters` counted players (3),
  reshape the goal's places, so its areas sit where players do it and are as
  big as the ground they do it on. The goal takes the region of recorded spots
  at its places: those within 60 yd of its point or overlapping one of its open
  spawn areas, and every spot within 250 yd of the region's, edge to edge. A
  recorded spot holding spawn areas (their centres inside it), none bigger than
  it, keeps those as places the arrow picks: the camps within it are finer. Any
  other is an area of its own: its centre, its radius (the 80th percentile of
  the players' ticks, at least 15 yd), the spawn count `n` of the target's
  spawns inside it (none: no `n`), best-backed first up to the caps above (6, or
  12 with `spread = true` when the places lie more than 250 yd apart), the rest
  alternatives; a spawn area it overlaps is gone (the recorded spot is where
  that place is). The goal's other spawn areas stay as they were, and so does
  its point unless its first open spawn area went and the point lies more than
  60 yd outside the region. Recorded spots outside the region that no place of
  the goal overlaps are alternatives. With no recorded spot at the goal's
  places, the goal stays as it is while the data has the target there and also
  knows a place players do it at (a spawn of one of the target's sources in a
  recorded spot): players did it elsewhere on their way, and the step's place
  is just as good. Otherwise (the data has the target where nobody does it, or
  nothing at the point) the goal takes the region of the recorded spot nearest
  its point, the other spawn areas become alternatives, and a point more than
  60 yd outside the region moves to its nearest place. A hand-placed point that
  moves gets a warning: move it. A goal of points (one place and no spawn
  areas, or points of radius 0) has no area to reshape: it keeps its point
  while the best-backed recorded spot holds it at a spawn of its target (within
  15 yd of its edge), and otherwise the region is its places (a creature
  players meet at several places along its way), its points outside the
  region become alternatives, and a spawn it moves away from stays one.
  Your coordinates at a spawn of a target that stands at several places,
  inside a recorded spot backed by at least half the best-backed one's
  players, are that place: players do it there, though more do it elsewhere
  (Westfall's oats at the Jansen Stead, one farm of the several players gather
  at, #621). The goal keeps its point and its places, and the recorded spots
  of the target's other places are alternatives, never one zone-wide search.
  A creature at one spawn that players meet along its way is no such place:
  every place they met it is searched.
  Trouble in the Valley (95621): players loot Benedict's Orders within 47 yd
  of 41.8,15.5, so that is the area, not 112 yd around Corporal Adamore's
  spawns. The recordings' coordinates are the game client's: its map frame
  (Forever, else Era) places them in the goal's frame.

  A `skill` goal takes the points for a gathering round: the veins or herbs
  that raise the skill are found by walking them, and nothing in the data
  places a skill.

  ```
  step Copper, round the hills
    loop
    goto 47.6,35.1
    goto 49.0,32.4
    goto 52.3,26.8
    skill Mining 50
  ```

  In a step with none of those goals, the loop is where to look for someone
  who walks: its `accept`, `turnin` and `talk` goals take the points, and the
  arrow leads from one to the next until the player meets the NPC. Use it for
  a walker the data draws no circle for (Walkers, above), or whose round is
  too long for one circle. Beside a goal that searches the loop, an accept,
  turnin or talk keeps its own place.

  ```
  step Deputy Willem, somewhere on his rounds
    loop
    goto 48.2,42.0
    goto 46.9,40.3
    goto 45.5,42.6
    accept 783
  ```

  Standing at a point for a few seconds with nothing found moves the arrow to
  the next, for these goals as for a kill. Channelling a spell there (Fishing
  is one) counts as working the point, like a fight: a round of fishing stands
  holds the arrow at the stand while you fish, though most catches raise no
  skill, and moves on once you walk to the next.

See docs/ARCHITECTURE.md, Smart logic, "Spawn areas".

**Heights.** In stacked places (the Undercity's quarters under its streets, a
tower's floors) a point on the map is several places, and the walking route
ends on whichever floor its engine picks. So a goal whose point stands for an
NPC or object gets that entity's height, `z` (world yards), from
`data/forever/spawnz.json`, which `data build` writes from CMaNGOS
classic-db's spawn positions and, for an NPC or object classic-db lacks (one
only Forever has), the Forever TrinityCore world database's sniffed spawn
positions; an NPC whose spawns give no height within 15 yards of where
players talk to it (a Forever NPC neither source places, one Forever moved)
gets the floor players stand on there, from their recordings
(`data/npc-floors.json`, `nav city npc-floors`: 3+ people, 70% of them on one
level). A goal gets the z of the entity's nearest spawn on the goal's
instance map (its world point's, in the goal's frame), when that spawn is
within 15 yards of the point. An NPC met to talk to (any of the verbs below but
`kill`) with one spawn with a height on the map is that one creature, and the
data's other points for it are where it walks: those within 100 yards of that
spawn take its height (Harbinger Balthazad's points round the Undercity's Trade
Quarter, up to 84 yards from his one spawn with a height, #4363). Nothing else
is guessed: an NPC no source places there gets none, and without
`spawnz.json` no goal gets one. These goals can get one, their point being the
NPC's or object's (its spawn, or your `@x,y` at it):

- `accept` and `turnin` at their NPC or object (not a quest from an item);
- `talk`, `kill` (the spawn nearest the previous goal; a point at the centre
  of many spawns is seldom within 15 yards of one), `interact`;
- `buy`, `train`, `vendor`, `sethome`, `getfp` and `learn` naming an `npc`
  (a `sethome` or `getfp` also with the innkeeper or flight master the
  compiler names);
- `use` and `interact` bound to a quest objective (`quest Q.O`, with no `npc`
  or `object` of their own) whose target is an object, or a creature (a kill
  or talk objective): that object's or creature's height. The Rod of Helcular
  used at the Flame of Azel ends its walk in the Foothill Caverns, not on
  Darrow Hill above them (#1782). Bound to an item objective, the objects the
  item comes out of (`drops.object` in `items.json`): the Filled Etched Phial
  used on the Ancient Brazier, whose Cloven Hoof is the objective, ends its
  walk deep in Splithoof Hold, not on the hill over the cave (#2126);
- `goto` leading to a goal with a height: a later goal of its own step, or
  one of the next step, whose point lies within 15 yards of the goto's; the
  nearest such goal's height. "Azurelode Mine" at the miners ends in the
  mine, not on the hill it runs under (#1786);
- `collect` from creatures or an object (its sources: `fromNpcs`, `fromId`) and a
  `level … grind` goal's creature: the height of the nearest spawn of any of
  them within 15 yards, at the goal's point and at each of its spots. The
  Rod of Helcular's yetis are in the Foothill Caverns, not on the hill
  (#1782);
- any other goal whose point lies within 5 yards of a record of
  `data/goal-heights.json` (beside the data folder): that record's height.
  The records come from players' recordings, where at least two sessions
  doing such a goal near its point stood indoors three times as often as
  outdoors and the walking grid has one indoor floor there: a mine's or
  cave's floor no NPC or object gives. A record can also say a spot is
  outdoors, above a cave: the walk to the Fleshflay Raveners, which have no
  spawn heights, went into the furbolgs' cave under them (#5204).

The same rule gives a height, each from its own point, to the other spawn
places of such a goal (`spots`: a place within 15 yards of one of its spawns;
the centre of a camp farther from each, the nearest of its spawns within the
camp's own radius: the Incendosaurs' camps in the tunnels under Searing Gorge
lie 19 to 26 yards from their nearest spawn, #4352; a spot no spawn gives a
height, a record of `data/goal-heights.json` within 5 yards of it) and to every candidate of a
smart target (`nearest`, class and profession trainers, by the candidate's
own NPC), so the walk to the place or NPC the arrow picks ends on its floor
too. Any other `goto`, `explore` (places), `collect … nearest`'s farm spots
(a cluster of several droppers) and any other `use` never get one. `compile` prints how many got one ("heights: N of M NPC or object goals,
N of M smart-target candidates and N of M spawn spots got z"). In the game the
walk is searched with the height and asked again without it when that finds
no route or one ending more than 30 yards above or below it.

**Places by ID.** The game names places in the player's language
("Sombre-Comté" on a French client for "Darkshire") and guides name them in
English, so the compiler gives a goal that names a place that place's ID, and
Polestar compares IDs, or names the game gives in the same language:

- `area`: on `sethome`, `hearth`, `fly` and `getfp` the area their location
  names, on `goto` the one its label names, from the client's AreaTable (the
  newest Forever build `data build` caches in `data/sources/wago/`): of the
  areas with that name (any case), the one in the goal's zone when the goal
  has a map, else the open world's (Eastern Kingdoms and Kalimdor, not
  Forever's copies of a town elsewhere). A name two areas share there gets
  none. In the game a `hearth` or `fly` is done when the zone or subzone text
  is that area's name in the client's language (`C_Map.GetAreaInfo`), a
  `goto` also when the player goes indoors in that subzone (a cave or mine,
  never a zone), and the guide window shows that name. A point `goto` with
  a height uses its point arrival on the correct floor, with map distance
  as the fallback when the client gives no usable height.
- `node`: on `getfp`, the taxi node of its flight master (`npc`), else of the
  one flight point (`travel.json`) of that name or town serving every faction
  the goal applies to (Booty Bay has one per faction, so a goal for both gets
  none: write one goal per side, `only Alliance` and `only Horde`). Never a
  class's own flight master (`travel.json` `class`: Nighthaven's fly Druids
  from their gossip and teach no flight path), so `getfp "Nighthaven"` warns
  and `getfp "Moonglade"` is Sindrayl's or Faustron's. In the game the goal is
  done once the flight map lists that node as known.
- `sethome` completes by its inn: `travel build` gives every inn its area,
  and binding at the innkeeper the goal names (or the innkeeper of the inn its
  location names) completes it.

A name with no single match gets nothing and the goal keeps matching by its
English name, as before; the guide sources do not change. `compile` prints
how many got one ("areas: N of M place goals got an area", "nodes: N of M
getfp goals got a taxi node").

## Group content

Every goal that needs a group says so in the guide window, under the goal
(once per card when several goals share it), and a guide with such a goal on
the route every player follows carries a "Group" chip in the guide menu: not
an `optional` goal, not one in a step with `when group <quest>` or `when
dungeon "<Name>"` (only a player who chose the group way follows it) or of a
quest accepted only in such a step, and not the turn-in of a dungeon or raid
quest (the run was the group content). The compiler writes `group` on the
goal, first match wins:

1. the author's `group [N]`: `{ kind = "group", size = N }` ("Group of N
   advised"; "Group advised" without `N`);
2. a dungeon or raid: a goal with a quest (`accept`, `turnin`, `complete`, or
   an objective goal with `quest`) that the simulator's solo filter counts as
   a dungeon or raid quest (tools/lib/sim/solo.js): the quest's area in
   `quests.json` lies in an instance, and its giver, its ender or one of its
   objectives has no open-world spawn (a breadcrumb into the instance stays an
   open-world quest); or a goal placed on a map drawn only on an instance:
   `{ kind = "dungeon" | "raid", name = "Dire Maul" }` ("Dungeon: Dire Maul",
   "Raid: Molten Core");
3. elite work, the same test as the Leveling-guide elite rule (Validation): a
   `kill` of an npc of rank 1–3 hostile to a side the goal applies to, or a
   `collect` whose every located dropper is one: `{ kind = "elite", rank, lvl }`
   (`lvl`: the elites' highest level, when known; "Elite: group advised", "Rare elite: group advised", "Boss: group
   advised");
4. an object's work among elites: an `interact` with `quest`, or a `collect`
   with `quest` of an item only objects give, where at least half of the
   object's spawn points (every one) have an elite of rank 1–3 hostile to a
   side the goal applies to within 40 yards (not one of no side that gives or
   takes a quest or has a role: a friendly NPC whose side the data lacks; not
   one above level 63): `{ kind = "elite", rank, lvl, near = true }`, said the
   same way. Lookup's quest objectives get the same mark from the Codex build.

The instances come from the Forever client's `Map.csv`, `AreaTable.csv` and
`UiMapAssignment.csv` in the `sources` folder beside the data folder
(`data/sources/wago/<build>/` for `data/forever`; `data build` and `codex
build` cache them). Without them only `group [N]`, elite work and an object's
work among elites apply. The guide's `group = true` is set when any goal that
is not `optional` has `group`, other than an object's work among elites
(`near`: the step says so; the guide is no group guide for it).

## Escort quests

An escort quest's NPC walks off with whoever took the quest last and is gone
until it respawns. The guide window says so under the quest's accept,
`complete` and objective goals (once per card): "Escort: if the NPC is not
there, wait for it to respawn". Its turn-in has no such line. The compiler
writes `escort = true` on those goals (`tools/lib/dsl/escort.js`) when the
quest's own words say escort: an `event` objective's text ("Escort Miran to
the excavation site") or the quest's `objectiveText` ("Escort the captive
fire elemental out of Dun Modr"). A quest's `escort` in `quests.json` wins,
set by `forever-db/corrections/quests.json` with its source: `true` for an
escort worded otherwise ("Protect Volcor until you reach the road"), `false`
for a quest whose text wrongly says escort (Lost! 4492 carries the objective
of the escort after it). There is no modifier: a wrong label is a data fix.
While you're here never offers an escort's accept ahead of its own step
("Take X: saves a trip back"): the NPC walks off the moment it is taken.

An escort is the player's choice (#3439). A required `accept` of an escort
quest asks at its step as a group quest does (`when group`): the guide window
says how long players' runs of it take and how often they fail ("Escort,
about 12 min; 1 in 3 runs fails. Optional: the route doesn't need it."), with
Skip it (the default) and Do it. The answer is kept per character and quest
with the group answers, Options lists it with the group quests, and "Group
quests" in Options, Guide, Automation answers it too. Skipped, the quest's
accept, work and hand-in are out of the route and of its level sums, with no
"left out" line. The compiler writes the time and the failures on the accept
(`escortSecs`, the median seconds a completed run takes; `escortFail`, the
share of runs that failed) from `data/recorded/escorts.json` (`forge record
learn`, docs/forge/learn.md), only from three or more counted players; without
them the line says "Escort." alone. A step that asks about the quest itself
(`when group <quest>` or `when !group <quest>`) keeps the author's choice, and
an `optional` accept asks nothing.

## Quests carried to a later guide

A quest worked in one guide and handed in only in a later guide of its chain
(the Sceptre of Light, looted in Desolace and handed in at Azore's tower in
the Badlands guide) must stay in the log in between. The compiler writes
`carriedTo = "<guide id>"` on each `complete` and objective goal of a quest
the guide does not turn in (or abandon) after that goal, when every route
after the guide (`next` and every route choice, each character following
only the guides its race, class and faction can) first hands the quest in
in that one guide, for every character the goal applies to. A route that
never hands it in, drops it with an `abandon`, or two routes handing it in
in different guides: no `carriedTo`. There is nothing to write in the guide.

In the game the guide window says under the quest's last such goal in the
step, on a line of its own after the goal's other line: "Keep this: you hand
it in later in <guide title> (<levels>)", the guide named with its levels as
the guide list does ("Keep this: a later guide hands it in" when that guide
is not installed). When the player finishes the guide, the guide-end window
lists the quests still in the log that a later guide hands in, under
"Carried to later guides", each with that guide and its levels; with
"Continue automatically" the chat says them. "Clean up quest log" never
lists such a quest as unneeded: it is handed in later, even when that guide
is not loaded yet.

## Fresh starts

A character who opens a leveling guide without the guides before it (a
fresh start at its level, a guide skipped) cannot take the quests that
follow on from those guides' quests, and has none of their quests to hand
in. Polestar leaves those out of the guide for them (a cheap lead-in close
by comes in instead), so the guide works, but it gives that much less XP.
The compiler writes how much on each leveling guide that other leveling
guides lead to (`next` and every route choice, up to 8 guides back), from
the guides compiled together:
`fresh = { from = "<guide id>", share = <percent>, xp = <XP>, needs = { <quest ids> } }`.
Of the guide's quest XP (`xp`: each quest it hands in, once, at the data's
XP, else the hand-in's own `xp`), `share` is the part in whole percent that
hinges on a quest an earlier guide takes: a hand-in of a quest the guide
never takes itself, and a quest whose accept waits on a prerequisite (each
of `preAll`, or one of `pre` when the guide takes none of the others on its
own first) that the guide does not take before it and an earlier guide
does, directly or through another of the guide's accepts that waits so.
`from` is the earlier guide holding most of that XP (the nearer one on a
tie) and `needs` up to 8 of those earlier guides' quests, most XP first.
Written only from 10%; there is nothing to write in the guide.

In the game the share left to a character is `share` scaled by the part of
`needs` they have neither done, nor in the log, nor taken on the way (a
lead-in step Polestar put in), nor grey for them. From 30% (in whole
percent), below the guide's top level and with `from` a guide for them,
"Suggested for you" lists such a guide after the others of its zone and
travel band. (Up to 0.4.4 the guide window also said so near the guide's
start, with a button to `from`; 0.4.5 took that note out.)

## Validation

Errors fail `compile` and `lint`; warnings print.

Errors:
- syntax errors, unknown verbs or modifiers, malformed IDs or coordinates
- duplicate guide ids; `next` pointing to an unknown guide
- a `next` guide (or route option) no character of this guide can follow: of
  the other faction, or whose `race` or `class` leaves none of this guide's
  characters (no race in common, no class in common, or no race of this guide
  that can be one of its classes): `no Human character can follow
  forever/alliance/dwarf/01-dun-morogh (it is for Dwarf only)`.
  A partial overlap is fine
- a step with no goals
- quest, npc, item or object id unknown in data **and** no explicit name/title
- profession, faction or spell unknown in data **and** no quoted name; a faction
  not in `factions.json` also needs its id (`rep <factionId> "Name" <Standing>`);
  `achieve` always needs its quoted name
- `rep` standing outside 1–8 / Hated–Exalted; `craft` with both `xN` and `until`
- empty quoted strings (names, titles, labels, notes)
- a step label used twice in a guide, an `along until` or `skipto` naming no
  label, or a label on its own step or an earlier one; a `when done` naming no
  label of the guide, or `done` on a `next` line
- a `skipto` line without a label, `when` and one predicate
- a single `either` goal in a step (a set is two or more), or a goal that is
  both `either` and `optional`
- `upto` on a goal that counts no quest objective, or without a count of 1
  or more
- `background` on a step without `along until <label>`, or a quest objective
  in a `background` step with no finish step (a later step, not an along one,
  working the same objective) before the step that hands its quest in
- `era`/`live` on a goal without typed coordinates
- an `image` path that is absolute, leaves the pack folder (`..`), uses `\`,
  names a file other than `.tga` or `.blp`, or has a character other than
  letters, digits, `_`, `-` and `/`; a malformed size (`512x256`); a second
  `image` in a step
- `choose`/`reward` without item ids, an item listed twice, a reward item missing from `items.json` without a name; malformed `money` or `xp`; a `group` size that is not a whole number from 2 to 40
- a smart target (`nearest`, `train <Profession>`, `train class`, `collect … nearest`) with no candidate
  in the data or with coordinates; `collect … nearest` without `xN` or with `quest`;
  `collect … anywhere` without `xN`, or with `quest`, `nearest`, `npc` or coordinates;
  `nearest`/`train class` with an `npc` (`train <Profession> npc <id>` keeps that
  trainer); an unknown profession in `train`
- `turnin`/`complete`/objective goals for a quest that is never accepted earlier
  in this guide or in a guide that chains into it via `next`, unless the turn-in
  is `direct` (for a repeatable quest its giver also takes back, the hint
  suggests `turnin <id> direct`)
- `turnin … direct` for a quest the chain accepts earlier (drop `direct`), and
  `complete` or an objective goal for a quest handed in `direct`
- `accept` for a quest whose `races`/`classes` exclude every character the
  step or goal can apply to
- coordinates outside 0–100
- `quest Q.O` that names no line of the quest's objectives in the data (past
  them; the error lists them as `7.1 = kill Kobold Vermin x10`), or a `kill`,
  `talk`, `interact` or `collect … quest Q.O` whose own target is another of
  the quest's objectives, whatever kind the one it names is (`kill <npc> quest
  Q.1` where Q.1 is an item and the npc is Q.2): the goal would count the wrong
  quest-log line. Objective lists change when the game's do, so lint with a
  current `data/forever`
- required elite work in a `Leveling` guide (a warning in other packs; elite work may appear there only as
  an `optional` extra, with the tip `<Target> is elite: grouping up is advised.`, or in a step
  with `when group <quest>`, which only a player who chose the group way follows):
  a non-`optional` `kill` of an npc of rank 1–3 (elite, rare elite, boss) hostile
  to a side the goal applies to (a friendly one is a talk credit), or `collect` of
  an item whose every located dropper is such an npc; `lint` also errors on a
  non-`optional` quest goal of a quest the cached simulator world (below) excludes
  as `elite`, unless the goal was already reported as elite. A low elite is solo
  content (2026-11-20: an elite two or more levels under the player): elite work
  passes on a step gated at least two levels over the elite, by `when level>=N` or a
  `level N` line on the step with N at least the elite's top level (`levelMax`) + 2;
  keep a Careful tip on the step
- one of the game's placeholder names ("[DNT] Kill Credit", "Credit", "PvP Tower Credit
  Marker", "Trigger Ichman", "<UNUSED>", anything tagged `[PH]` or `(DND)`) in a name or text a
  compiled goal shows (its target, NPC, object, item, source, objective lines, note):
  give the objective its text in `forever-db/corrections/quests.json`, or the entity its name
  (#2614). A `kill` or `talk` on such a target is worded for you (see "What the compiler
  fills in")
- in Polestar's own leveling guides (`lint` only): a non-`optional` `accept` whose
  prerequisite only an earlier guide's visit to the same map brings (the guide
  does not accept and hand it in before the accept): a character who starts the
  route after that visit never sees the quest. The guide brings the prerequisite
  back before it in steps `when !turnedin <the chain's last quest>`, or
  `data/route-fixes.json` `overrides.leftout` records why it stays out
  (docs/forge/routes.md, "Overrides"); a `leftout` record that names no such
  accept is a warning
- in Polestar's own guides (`lint` only): a `tip` that tells the player to do
  something (use, right-click, read, drink, throw or place an item; click or
  open an object; wear something; talk to someone; an emote; board a ship)
  that no goal row of its step does. Give the action its own row (`use`,
  `interact`, `equip`, `talk`, `task`) and keep only the why in the tip. An
  accept an item starts counts as that item's use, a hand-in at an object as
  its click, and a `collect` as the click that loots an object. A tip that is
  right as written (a potion between waves, the spellbook to open) takes
  `# tip-ok: <why>` on the line right above it; `guides/tip-actions-pending.json`
  lists the tips not fixed yet, as warnings
- `keep` without one of its kinds (`door`, `instance`, `boarding`, `phasing`,
  `safety`) or without a reason, or twice in a step ("Steps of places only";
  on a step with work, or outside a leveling guide, it is a warning)
- `lint` only: the play checks below on Polestar's own guides (in `compile`, and
  in every other pack, they are warnings, so the tools that compile a pack go on)

Play checks: patterns players reported again and again, each checked over
every guide so the next one never ships. A step a check flags that is right
as written is listed in `data/lint-allow.json` (beside the data folder) with
the rule, the guide id, the quest or item, and the reason; an entry with no
reason is an error, and one that covers no step any more is a warning:

```json
{ "allow": [{ "rule": "direct-gate", "guide": "forever/x/01-zone", "quest": 2741, "reason": "…" }] }
```

- `direct-gate`: a required `turnin <id> direct` whose quest takes items, in
  a step with no `when has <item>` for each and no goal before it in the step
  that gets the item. The quest never enters the log, so nothing tells the
  route whether the player still carries the item; without it the giver
  offers nothing and the step holds for good (An Apple Treat)
- `gate-consumed`: a step with `when has <item>` in which a goal takes the
  item out of the bags (a direct hand-in of it, the accept of a quest it
  starts, unless that quest counts the item as an objective) before other
  goals of the step: once the item is gone the step's `when` no longer
  holds and Polestar drops the rest of the step on the spot. Put that goal
  last, or the goals after it in a step of their own
  (a `use` is left out: the data does not say which items are spent)
- `talk-kill`: a `kill` on a quest-log line the data types as a talk
  objective: write `talk <npc> quest Q.O`
- `handin-unworked`: a required, plain `turnin Q` while one of Q's kill,
  talk, object or event objectives has no goal working it since Q's accept
  (for a quest the guide never accepts: anywhere before the hand-in, here or
  in a guide chaining in): no `complete Q`, no goal bound to Q (`quest Q` or
  `quest Q.O`), no unbound `kill`/`talk` of the objective's npc or `interact`
  of its object. The guide window would go from the accept straight to the
  hand-in (an escort the player never started). Right as written: a step
  that waits for the work (`when complete Q`, `when has` an item of Q's), an
  objective that is the ender itself (talk to, or click, whoever takes the
  quest in), and an event objective whose spot in the data is within 30
  yards of the hand-in
- `offer`: a required `accept` (or `turnin … direct`) the giver cannot offer
  there: a prerequisite the chain never turns in (a step with `when turnedin
  <prerequisite>` waits for it), a parent quest not in the log, a breadcrumb
  still in the log. An `optional` accept, or one in a step with `when
  available <quest>`, warns instead (the warnings below). An exclusive quest
  taken earlier only warns: a guide writes both ways of a choice one after
  the other, and Polestar passes the way not taken
- `offer-level`: a required `accept` two levels or more above the level the
  route plausibly reaches there (when XP data exists), in a step with no
  `when level` predicate; one level short warns (Polestar holds the accept
  until the player gets there, and the estimate leaves out the route's kills)
- `item-skippable`: a required `use <item>`, or an `accept` of a quest only
  an item starts, whose item every earlier goal that gets it (a `collect`,
  `buy` or `craft` of it, an accept that hands it over, a turn-in that
  rewards it) is `optional` or in a step with a `when` the goal's step does
  not share; a source step with `when !has <item>` counts as sure, and so
  does the accept of the `use` goal's own quest, and a source step's `when has
  <x>` on an item a required goal before it gets (the `direct-gate` pattern)
  holds for everyone. Write `when has <item>` on the step, or make a goal
  that gets the item required

Warnings:
- a `when rep` naming by its id a faction the data lacks (by name it is an
  error: the standing is read by id)
- an `upto` that is the whole of its objective's count (the goal is done
  with the objective, as without it)
- a `when` predicate naming a quest or item the data lacks, a zone not in
  `zones.json`, a bind location no inn has, or a subzone that names no single
  area; a step whose `when level` leaves none of the guide's levels, or that
  asks for one predicate both ways (`onquest 7` and `!onquest 7`): no
  character sees it
- a goal in an `along` step that Polestar checks off only on the step the
  route is on (see "Along the way"): it never checks off there
- an `optional` `accept` (or one in a step that waits for it with `when
  available`) whose prerequisites (`pre`, any one suffices) are none of them
  turned in earlier in the chain; a required one is an `offer` error above
- an `accept` the `offer-level` check leaves as a warning: above the level the
  route plausibly reaches (when XP data exists) by less than two levels,
  `optional`, or in a step with a `when level` predicate
- an `accept` of a quest whose `excl` (exclusive) quest is accepted or turned in
  earlier in the chain: the game does not offer it while that quest is in the
  log or done
- an `optional` `accept` of a quest while one of its breadcrumbs is in the log (accepted
  earlier in the chain, not yet turned in or abandoned): the game does not
  offer it until the breadcrumb is handed in
- a non-`optional` `accept` never turned in later in the guide or the guides
  after it, checked for every route choice; each character goes on only
  through the next guides it can follow (a guide for both factions with one
  `next` per faction hands each faction to its own), and when no next guide's
  race, class or faction takes the characters still holding the quest, the
  warning says so (its turn-ins do not count for them)
- `complete` on a quest with no objectives: the turn-in is the action; use `turnin`
- a `turnin` whose quest's objectives ask for an item the world gives (a drop,
  an object, a vendor or a container; not one the quest or an NPC hands over)
  that no earlier goal in the guide or a guide chaining into it gets: a goal
  for the item (`collect`, `buy`), one linked to its objective (`kill … quest
  Q.O`), or a `complete` of the quest
- a `complete` with no place (no coordinates and no `goto` earlier in its step)
  on a quest whose objectives have places (an npc or object with spawns, an
  item with a placed dropper or vendor): the arrow has nowhere to point; write a
  goal per objective
- a `use` with no quest (and not `optional`) right before a `collect … quest
  Q.O`: nothing ticks a bare use, so it holds the step after the item is
  collected; bind it to the objective (`use <item> quest Q.O`)
- explicit coordinates more than 50 yards from every known spawn of the entity
- ids missing from data but given explicit names/coordinates (new Forever content)
- objective-capable goals with no coordinates
- `quest Q.O` on a quest the data lists no objectives for (drop the `.O`), or
  an objective goal whose target is none of the quest's objectives
- a `collect … quest Q.O` whose objective is not an item (a nest to visit)
  while the item is none of the quest's objectives: the quest log never counts
  the item there. For an item the quest uses without counting it (a feather for
  the nests, a carcass that lures a beast), here or on another item's
  objective, drop `quest` so the step counts the bags (while the quest database
  is loaded, the addon counts the bags for such an item anyway)
- a `craft` before any `learn` of that spell earlier in the chain (free starter
  recipes excepted); `until <N>` past the recipe's grey skill
- a coordinate on a map other than the step's zone that the guide never sets as
  a zone (catches a target resolved onto another continent); a step on the
  world map (`zone Azeroth`) spans every zone and never warns
- coordinates without `map` on a zone set in a step for some characters only,
  when the other characters who see them are in another zone (a class trip's
  `zone Moonglade` holding for the rest of Darkshore)
- profession, faction or spell missing from data but given a quoted name
- a `goto` right before a goal that already leads to the same place: the next
  goal (notes skipped) is located within 200 yards of the goto point, measured to
  the edge of its nearest spawn area (see `goto` under "Places")
- a quest item that vanishes after a while (items.json `duration`, from the
  Forever client's ItemSparse) carried longer than it lasts: from the goal
  that gets it (an `accept` whose quest hands it over, a `collect`, a `buy`)
  to a later `turnin` that needs it or `use` of it, timed from the latest
  goal that got more of it (`buy 13320 x2` serves two turn-ins, the second
  measured from the purchase), with the simulator's travel and kill times
  over the guide's goals:
  ``item 10439 (Durnan's Scalding Mornbrew) lasts 5 minutes, but the route
  takes about 11:29 from here to the `turnin` that spends it (line 196)``.
  Goals for other characters and `optional` ones are left out, so the
  estimate errs short
- a smart target with no candidate for a faction the goal applies to (and, for
  `train class`, for a class that faction's allowed races can be); a `train
  <Profession>` whose default rank needs more skill than any earlier `skill` target
- a `sethome`, `hearth`, `getfp` or `fly` location the game never reports,
  ignoring case: `sethome` against the inns' bind locations, `hearth`
  against those and the zones the inns are in, `getfp` against the flight
  points' names and their part before the comma (these three as the addon
  matches them); `fly` against the flight points' towns (the name the flight
  map picks the node by, even where the landing area is named differently),
  the inns' locations and the zones they are in. The hint names the closest
  known places (`did you mean "Feathermoon Stronghold"?`). Inns and flight
  points come from `data/forever/travel.json`; without it (or without the
  inns or the flight points in it) those goals are not checked
- a `|` in text the player sees (`title`, `folder`, `pitch`, `pro`, `con`,
  `author`, step titles and tips, goal texts and notes, quoted names): it
  prints literally in game
- another pack's Era frame for a map Polestar's guides also use, with other
  bounds: in game Polestar's wins, so coordinates on that map may be off
- an `image` whose file the pack folder lacks (the step then shows no
  picture), a file whose size the compiler cannot read (not a TGA or BLP)
  when the line gives none, and a picture whose sides are not powers of two
  (256, 512, 1024), which the game may not draw
- `lint` only, with a simulator world cached in `data/sim` (or `--sim <dir>`): a
  non-`optional` quest goal in a `Leveling` guide on a quest the solo filter
  excludes (dungeon, raid, pvp, rare drop, reputation, repeatable or profession;
  `elite` is an error, above); a `turnin … direct` is no repeatable to grind
  and is left out of the repeatable check

These quest checks count a goal only for the characters its `only` (and the
quest's own race and class masks) leaves. Most messages carry a `hint:` line
saying how to fix them.

## Output

`compile` writes the pack's addon folder (Polestar's: `addon/Polestar_Guides/`;
another pack's: `dist/<folder>/`): the generated TOC, `Pack.lua`,
`MapFrames.lua` (Era bounds for referenced maps), `Guides.lua` (one
`RegisterGuide` per guide, each in its own function) and `LICENSE-DATA.txt`,
plus the pack folder's `LICENSE` copied as `LICENSE.txt` when it has one, the
picture file of every `image` the compiler found, at its path in the pack
folder, and beside it a texts addon per language the pack's `locales/`
translates (docs/TRANSLATING.md, "Guide texts").
[PACK_FORMAT.md](PACK_FORMAT.md) describes them. Output is deterministic: the
same inputs give byte-identical files.

## Cookbook

Worked examples, from guides that lint clean and play to the end. Every id
here was looked up with `polestar find`; look up yours the same way.

### Quests: `accept`, `complete`, `collect`, `turnin`

```
step Goldshire
  tip Marshal Dughan and Remy stand in front of the inn.
  accept 62
  accept 47

step Fargodeep Mine
  goto 39.5,80.0 "Fargodeep Mine"
  complete 62                          -- Walk through the mine
  collect 773 x10 quest 47.1           -- Gold Dust from the kobolds

step Back in Goldshire
  turnin 62
  turnin 47
```

The compiler fills in each quest's title, giver, turn-in NPC and coordinates.
`quest 47.1` ties the collect to the quest's first objective, so the guide
window counts it from the quest log. `complete` finishes every objective of a
quest with nothing more specific to track.

### Killing: `kill`

```
  kill 299 x8 optional                -- Young Wolves around the camp
  kill 6 x10 quest 7.1
```

A `kill` with `quest Q.O` counts from the quest log; without it the player
ticks it ("Patterns" below). Kill, collect and interact goals get spawn areas
from the data, so the arrow leads to the nearest camp.
`polestar find <quest id>` lists a quest's objectives as
`7.1 = kill Kobold Vermin x10`: the `7.1` is the `quest 7.1` to write.

### Places: `goto`, `explore`, `enter`

```
  goto 39.5,80.0 "Fargodeep Mine"
  goto 46.0,55.0 live "Lift to the bluff"
  explore 39.5,80.0 "Fargodeep Mine"
  enter "Goldshire"
```

`enter` is done anywhere in the zone or area, by whichever way the player
gets there: use it where a `goto` point would be one spot of a large place.

Typed coordinates are in the Era map frame unless the guide says `coords
live` or the goal says `live`. In game, `/polestar where` gives your own
position as `zone map <id>` and `goto <x>,<y> live`, ready to paste, and the
`@x,y live` form for any other goal.

Use `goto` for travel and approach waypoints (a boat dock, a pass, a cave mouth
on a long ride) and for objectives the data has no location for. Kill, drop,
NPC and object goals carry their own location, so the arrow leads to them
directly; lint warns on a `goto` whose next goal is located within 200 yards of
it. It keeps a `goto` followed by another `goto`, by a goal without a location,
an `optional` one, one for other characters (`only`) or one on another map, a
kill or drop whose target spawns nowhere in the data (an instance boss placed at
its entrance), and gotos in steps with `fly` or `hearth`.

A `goto` counts as done on arrival, once a later goal of its step is done,
or, when only other gotos, notes and goals for other characters follow it in
its step, once the next step for the character is done with a quest goal of
it done: a cave's mouth in a step of its own no longer sends back a player who
already did the work inside. The goto still holds when that next step has no
quest goal (training, a level, travel), is for some classes or races only
(`only`), was skipped, or was passed only because its quests are unavailable,
when the quest goal done is itself `only`, and when `optional` goals follow
the goto in its own step: that is where they are done.

### Pictures: `image`

```
step Fargodeep Mine
  tip The mouth is easy to miss from the road: the picture shows it.
  image media/fargodeep-mine.tga
  goto 39.5,80.0 "Fargodeep Mine"
```

A screenshot helps where words and the arrow do not: a cave mouth hidden in
a hillside, the right door of a building. Take it in game (Print Screen
saves it in the game's `Screenshots` folder), crop it to the spot, and save
it as a `.tga` at a power-of-two size such as 512x256 or 512x512 in your
pack folder, for example `media/`. The guide window draws it under the
step's tip as wide as the window (at most 160 high), in the ratio of the file
or of `<w>x<h>` when the line gives one. Folded to one line, the tip hides
it; a player who turned step tips off sees none. Lint warns when the file is
not there, and `compile` copies it into the addon folder.

The game may only find a picture added while it runs after a restart;
`dev` rebuilds when a `.guide` file or `pack.json` is saved, so save the
guide once the picture is in place. An import string carries the `image`
line but not the file, so an imported guide shows no picture.

### People and things: `talk`, `interact`, `use`, `cast`

```
  talk 295 optional
  talk 252383 quest 92640.1           -- Valennia: "Speak with Valennia"
  interact 176793 quest 5545.1        -- Bundles of wood lie under the trees
  use 5411 quest 754.1 @53.7,66.2     -- Winterhoof Cleansing Totem
  use 279981 anywhere                 -- Basic Campfire Kit
  cast 818 "Basic Campfire"
```

`cast` counts only a cast made while the goal is open, so put it in the
step where the player should cast; a spell that is no recipe in the data
needs its quoted name.

**Every action is a row, and a tip says why.** Whatever the player must do
with an item, an object or a person is a goal row of the step, so the arrow,
the map pin and the quest item button lead to it, and a player who reads
only the rows does it. `use <item> quest Q.O` counts for that objective and
puts the item on the quest item button; `use <item> anywhere` is used where
the player stands (a campfire kit, a lure on the pole), with no place for
the arrow. An emote or anything else Polestar cannot see is a `task`. An
action only some players take is the same row marked `optional`: it shows,
and never holds the step.

```
step Tanaris Field Sampling
  tip A sample can fail, so it can take several tries to get eight of each.
  collect 9439 @52.9,32.4 map 1446
  use 9439 quest 654.2 @52.9,32.4 map 1446
  collect 9441 quest 654.2 @50.2,31.6 map 1446
```

```
  equip 12846 optional                -- Argent Dawn Commission, while you fight the Scourge
  task "/salute at Fizzule" optional
```

A tip is one short line: the why, where things are, what to watch out
for. In Polestar's own guides lint stops on a tip that orders an action no
row of its step does ("Validation"); a tip that is right as written takes a
comment on the line above it:

```
  # tip-ok: a heads-up between waves, not an action of the step
  tip Drink a healing potion between waves if you need one.
```

### Travel: `sethome`, `hearth`, `die`, `getfp`, `fly`

```
  sethome "Goldshire" npc 295         -- Innkeeper Farley, inside
  hearth "Goldshire"
  die "Sen'jin Village" @57.2,73.3   -- through level 10 the resurrection costs no sickness
  getfp "Thunder Bluff" npc 2995      -- Tal, on the top of the bluff
  fly "Crossroads"
```

Locations are written as the game names them; `polestar find --kind inn` and
`polestar find --kind flight` list the names (every inn and flight point,
with coordinates). `sethome nearest` binds at the nearest inn of the
player's faction instead.

**Steps of places only.** In a leveling guide, a step whose goals are only
`goto`s, a `fly` or an `enter` becomes a hidden hint for the step after it
(see "Steps of places only"). Write it where a player may need the way: the
arrow goes by it while it is on the way and drops it once the player is
past it or has a faster way.

```
step Fly to Crossroads                # a hint: not in the step list
  zone The Barrens
  goto 63.1,37.1 "Ratchet flight master"
  fly "Crossroads"

step The Crossroads
  turnin 845                          -- Sergra Darkthorn
  accept 903
```

A step that must stay visible says why with `keep`:

```
step Shadowthread Cave
  keep door the work is inside the cave: its mouth first
  goto 56.69,31.29 "Shadowthread Cave"
```

### Errands: `train`, `buy`, `vendor`, `level`, `money`, `task`, `abandon`, `destroy`, `note`

```
  vendor nearest
  buy 159 x5 nearest                  -- Refreshing Spring Water
  train class
  level 9
  money 1s                            -- loot until you can afford the next spell
  task "Tame a Venomtail Scorpid" only Hunter
  abandon 783                          -- off the log, the accept stays done
  destroy 6948 "Hearthstone"           -- frees a bag slot
  note You can train First Aid with any trainer of it in a city.
```

`nearest` and `train class` pick the trainer or vendor at runtime, by the
player's faction and where they stand. In Polestar's own guides `train class`
keeps to its step's `zone` when that zone has a trainer of the player's class
(Polestar 0.3.6): write the training step in the town the route trains in
(`zone Orgrimmar`, not `zone Durotar`), and a trainer within 100 yards of the
player still counts as here. In a community pack's guide (and an imported
one) it goes to the nearest trainer of the player's class the arrow can
reach, since a pack's step can't know the player's race (Polestar 0.3.8). A
`vendor` ticks when the merchant's window opens during its step
(`vendor nearest`: any merchant who repairs in the same town, within 250 yards
of one of its vendors, Polestar 0.3.6; a `vendor <npcId>` only that NPC's);
beside other goals that hold the step (hand-ins,
kills, travel) it never holds the step itself, so a player who has nothing to
sell is not kept there once the rest is done (Polestar 0.3.5). It is listed
while the step is live and the arrow leads there in its turn. A step whose
only goals are `vendor` waits for the merchant window (or a tick or skip):
write the stop as its own step only when the player must sell or repair
there. A `task` is for what Polestar cannot
see: the player ticks it; `abandon` and `destroy` check themselves against the quest log and the bags; a `note` never holds the step at all.

### Professions: `train`, `learn`, `craft`, `skill`

A profession guide (`category Professions`) shows the skill and its bar
where a leveling guide shows XP. Write one action a step, in the order a
first-timer does them, under a `section` per skill range so the guide starts
where the player's skill is (see "Sections"). The whole of First Aid 1-75:

```
guide joe-routes/first-aid
title First Aid 1-75
category Professions
levels 1-60
zone Azeroth

section "First Aid" 1-75

step Learn First Aid
  tip No character level needed.
  train First Aid Apprentice

step Get 144 Linen Cloth
  tip For 50 Linen Bandages and 47 Heavy Linen Bandages.
  collect 2589 x144 nearest gather levels 5-20
  auction 2589 x144

step Craft 50 Linen Bandages until 40 · Professions tab (K by default)
  tip About 50 crafts.
  craft 3275 until 40

step Learn Heavy Linen Bandage
  learn 3276

step Craft 47 Heavy Linen Bandages until 75 · Professions tab (K by default)
  tip About 47 crafts.
  craft 3276 until 75
```

The Get step's `collect … gather` and `auction` are the material's two
ways: the window shows them as a choice, gather it or buy it, and the
player picks per material (see "Materials"). A recipe that needs a tool or a
station gets a step for each, before the first craft that needs it:

```
step Buy a Blacksmith Hammer
  tip A tool: it stays in your bags, and most recipes need it.
  buy 5956 x1 nearest

step Go to an anvil
  goto 59.8,33.9 "Anvil" map 1453 live nearest only Alliance
  goto 79.7,23.1 "Anvil" map 1454 nearest only Horde

step Craft 30 Rough Sharpening Stones until 25 · Professions tab (K by default)
  craft 2660 until 25
```

`goto … nearest` over two or more stations leads to the nearest one the
character may use, and arriving at any of them finishes the step (pack
format 12, Polestar 0.4.4). A gathering step raises the skill in gathering
areas instead (`area <zone> "<name>" …` lines, one per area, see "Spawn
areas", Gathering areas): the window lists the areas safe at the player's
level, best first, the arrow leads into the one picked and rests inside it,
and the maps shade the area and mark its nodes. Fishing keeps rounds of
stands (`loop <zone> …`, "Farming loops").

```
step Mine Copper until 65
  area Mulgore "Red Cloud Mesa" lvl 1 count 10 lap 412 gain 1.0 items 2770 only Horde starter respawn 277 at 49.3,93.6 49.7,88.2 42.0,80.1 40.1,85.0 dots 49.0,92.8 49.2,87.7 41.8,79.8
  area Durotar "Razor Hill" near lvl 6 count 3 lap 320 gain 0.6 items 2770 only Horde respawn 259 at 50.1,40.0 55.2,38.1 56.0,45.3 51.0,46.2
  skill Mining 65
```

Polestar's own profession guides are written by a builder from route files
(`tools/lib/professions/routes/<profession>.json`, docs/forge/professions.md).
The First Aid steps above come from this part of `first-aid.json`:

```json
{
	"rank": "Apprentice", "from": 1, "to": 75, "level": 1,
	"teachers": { "Alliance": [2327, 5150, 4211], "Horde": [3373, 4591, 2798] },
	"route": [
		{ "from": 1, "to": 40, "recipe": 3275, "count": 50, "mats": { "2589": 50 } },
		{ "from": 40, "to": 75, "recipe": 3276, "count": 47, "mats": { "2589": 94 } }
	]
}
```

with `"materials": { "2589": ["drop", "auction"] }` giving Linen Cloth its
two ways. A pack writes the same steps by hand.

### Dungeon guides

A dungeon guide (`category Dungeons`) shows the dungeon instead of the
step's person: its picture, its name, and a line when the character is
below its level. Title it with the dungeon's name as the Dungeons page
writes it. Pick up the quests, end the way there with `enter` at the
entrance, then work the run's objectives and hand them in:

```
guide joe-routes/wailing-caverns
title Wailing Caverns
category Dungeons
faction Horde
levels 17-24
zone The Barrens

step Ratchet
  accept 959

step Nalpak and Ebru
  tip Their cave is hidden in the rocks above the dungeon's mouth, reached from the west side.
  accept 1486
  accept 1487

step Wailing Caverns
  enter "Wailing Caverns" @46.0,36.5

step In the caverns
  tip Deviate Hides drop rarely: one run may not be enough.
  collect 6443 x20 quest 1486.1
  complete 1487
  collect 5334 quest 959.1 optional

step Nalpak and Ebru
  turnin 1486
  turnin 1487

step Ratchet
  turnin 959
```

Inside, the dungeon tracker shows the quests the character holds there,
with live counts and what to loot for them, whatever guide is open. After
the run the Dungeons page's **Hand in the quests** leads to every finished
quest of that dungeon, whichever guide took it. A dungeon run inside a
leveling guide is written differently, behind `when dungeon "<Name>"` (see
"Dungeon steps").

### Reputation and challenges: `rep`, `achieve`

```
  rep Stormwind Friendly optional
  rep "Timbermaw Hold" Neutral+1500   -- 1500 points into Neutral
  achieve 6 "Level 10" optional
```

`achieve` always needs the achievement's quoted name.

### Effects on the character: `buff`

```
  buff 1126 "Mark of the Wild"               -- ask a Druid before the fight
  buff 15007 "Resurrection Sickness" off     -- wait until it wears off
```

### In hand and in the bank: `equip`, `deposit`

```
  equip 6256 "Fishing Pole"           -- in hand before the pond
  equip 6256 "Fishing Pole" off       -- and the weapon back afterwards
  deposit 2589 x40                    -- forty Linen Cloth, kept for later
  deposit 6256                        -- the pole, if you carry it
```

### Class- and race-only steps

A header `race` or `class` limits the whole guide; `only` limits one step or
one goal:

```
guide joe-routes/mulgore
title Bloodhoof Village
faction Horde
race Tauren
levels 6-10
zone Mulgore

step Hunters only
  only Hunter
  train class                         -- your next spells

step Class quests
  note "Your class quest starts in Thunder Bluff." only Warrior,Shaman
```

A goal's `only` comes after its arguments, so a `note` with one needs its text
in quotes. `only !Hunter` is every class but Hunters. Playtest plays each
class a guide names, plus one it never names.

### Route choices

`next` with several ids lets the player choose where to level next; the first
is the default. Each option needs a `pitch`, and may have `pro` and `con`
lines:

```
guide joe-routes/mulgore
next joe-routes/thunder-bluff, forever/horde/02-the-barrens

guide joe-routes/thunder-bluff
pitch Train, shop and take the flight to the Crossroads.
pro Every trainer in one city
con A long ride down the lift
next forever/horde/02-the-barrens
```

Polestar's own guides may offer one of Polestar's experimental guides as one
more option, an alpha route through one of Forever's new zones:

```
guide forever/alliance/30-40/06-badlands
next forever/alliance/30-40/06b-desolace
next polestar-experimental/riverglades-alliance-1
```

The first line stays the route's default: an experimental guide may never be
it. Its pack (Polestar Experimental) loads on demand and is off until the
player wants it, so `forge guide compile` writes an index of the experimental
guides our route choices offer after Polestar_Guides' guides (its header and
its route until it hands back to one of ours, docs/PACK_FORMAT.md); the choice
shows it from there, marked experimental, and never recommends it. Choosing it
switches the pack on, with nothing to install, and the route goes on through
its guides and back to ours where its last guide's `next` hands over. Lint
checks the id against `experimental/` and refuses another faction's guide.

### Optional extras

`optional` goals never hold the step: side quests, a rare, a reputation along
the way. An elite in a Leveling guide belongs here, with the tip
"<Name> is elite: grouping up is advised."

```
  accept 184 optional                -- Only if a Westfall Deed dropped: accepting it uses the deed
  kill 299 x8 optional
```

### Handing over to our guides

A pack's guide may end by handing over to any of Polestar's guides. Pick one
its characters can follow: `polestar find --kind guide <zone>` prints each
guide's level range and who it is for, and `--race`/`--class` keep only the
ones such a character can follow:

```sh
polestar find --kind guide westfall --race Human
#   next forever/alliance/02-westfall  # Westfall (12-17), Alliance
#   # its next: forever/alliance/03-darkshore
#   next forever/collectibles/pets/chicken-egg  # Chicken Egg (1-60), Alliance
#   …  (the other collectible guides set in Westfall follow)
```

A guide for Humans cannot hand over to the Dwarf and Gnome guide
(`… # Dun Morogh (1-13), Dwarf/Gnome only`): lint stops it. Start the next
guide near the level yours ends at, and put its id in `next`:

```
next forever/alliance/02-westfall
```

Lint and playtest load Polestar's guides beside yours, so the handover is
checked and played: a hand-over that does not land on our guide with
something to do, or lands on one that does not apply to the character
(`no Human can follow it`), is reported as stuck at the hand-over. An option
with `when` that does not hold when the played guide ends is no hand-over;
with none offered the guide ends there. Turn-ins
in our guide of quests your guide accepted count too.

### With an AI assistant

An assistant can draft guides from your own notes and routes;
[PACKS.md](PACKS.md) ("With an AI assistant") explains how, and the ground
rule: its ids and coordinates are guesses until `find`, lint and playtest
confirm them.

### Patterns

**Several objectives at once.** The goals of one step are open together:
each counts as soon as it is done, in any order, and the step ends when every
goal that holds it is done. The arrow leads to the first open one, or, when
two or more open `kill`, `collect` or `interact` goals have a place, to the
one nearest the player (it moves on once another is clearly nearer or it is
done, never during a fight; click a row to aim at another). The list keeps
the order you wrote. Put objectives the player works in the same area in
one step:

```
step Kobolds and wolves
  kill 6 x10 quest 7.1                -- Kobold Vermin
  collect 750 x8 quest 33.1           -- Tough Wolf Meat, from the wolves
```

**An optional side chain.** Mark every goal of the side quest `optional`:
it never holds a step, the player may dismiss it, and lint does not ask for
its turn-in. Keep it in steps that also have a goal that holds them: a step
of `optional` goals only is done at once, and the guide moves past it.

```
step Deputy Willem
  turnin 783
  accept 7
  accept 5261 optional                -- a short errand to Eagan Peltskinner

step Kobolds
  kill 6 x10 quest 7.1
  turnin 5261 optional                -- Eagan stands by the path
```

The turn-in, objectives and `complete` goals of a quest whose accepts in the
guide are all `optional` apply only while the quest is in the log or handed
in. A player who never took it doesn't see them. So a side quest's turn-in
can have a step of its own, written without `optional`: the step holds and
leads the arrow to the ender for a player who took the quest, and the guide
passes it for everyone else.

```
step Murlocs
  collect 780 quest 46
  collect 247826 x1 optional          -- Croaky's Head: Croaky
  accept 91740 optional

step Ridgepoint Tower
  turnin 91740                        -- only for players who took it
```

**Leveling up before moving on.** `level <N>` holds its step until the
character reaches level N. End a guide with it when the next guide's zone
needs a level the route may not reach by itself:

```
step Ready for Westfall
  level 12
```

**A bare `kill <npc>`** (no `quest`) is a check-off: Polestar does not count
the kills, so the player ticks the goal in the guide window, and until they
do it holds the step, unless it is `optional`. Tie a kill that serves a quest
to the objective with `quest Q.O` so the quest log counts it.
