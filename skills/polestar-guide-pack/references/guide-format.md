# Polestar guide format, compact

Every line a `.guide` file can hold. The full rules and every lint check are
in Polestar's `docs/GUIDE_FORMAT.md`.

## Layout

- One guide per file, UTF-8. A header (lines in column 0), then steps; the
  lines inside a step are indented.
- Words are separated by spaces; `"double quotes"` hold several words as one
  (`\"` and `\\` escape). Keywords ignore case; ids are whole numbers.
- `#` starts a note for authors (dropped) at the start of a line or after a
  space outside quotes.
- ` -- ` (space, two dashes, space) after a goal starts a note players see
  under that goal: `accept 783 -- He stands at the abbey gate`.

## Header

Before the first `step`. `guide`, `title`, `levels` and `zone` are required.

| Line | Value |
|---|---|
| `guide <id>` | First line. The pack id, a slash, a name: `joe-routes/westfall` (`a-z`, `0-9`, `_`, `-`, `/`) |
| `title <text>` | The name in the guide menu |
| `levels <min>-<max>` | `levels 10-15` |
| `zone <Name>` / `zone map <uiMapID>` | The zone coordinates are in until a step names another |
| `faction <Faction>` | `Alliance` or `Horde`: only that side is offered the guide |
| `race <Race>, ...` | Only these races (Conditions) |
| `class <Class>, ...` | Only these classes |
| `next <id>, ...` | The guide that follows. Several ids: the player chooses, the first is the default; each must suit this guide's characters (`polestar find <zone> --kind guide --race <Race>`). Repeatable; `next <id> when <predicate>` (one guide per line, a predicate as for `when`) offers that guide only while the predicate holds when this guide ends: one option left, Polestar goes on to it; none, the guide ends there |
| `category <Category>` | `Leveling` (default), `Class`, `Professions`, `Reputation`, `Legacy`, `Exploration`, `Collectibles`, `Miscellaneous`, `Dungeons` |
| `kind <kind>` | What the guide window shows, when the category's kind is not the one you want: `leveling`, `profession`, `reputation`, `dungeon`, `class`, `collectible`, `exploration`, `misc` (default: the category's; any other value is an error) |
| `folder <text>` | The guide menu folder to list it under |
| `keywords <word>, ...` | Extra words the guide menu search matches |
| `collects <item>, ...` | Item ids the guide obtains |
| `skills <Profession>, ...` | A profession guide's professions, named as for `skill` (quoted for two words); a paired guide names both, the gathering one first |
| `reward item <item> ...` / `reward spell <id> "Name"` / `reward text <words>` | Repeatable: what the guide's goal gives, first in the guide menu's details (several items on one line: a choice of one). Lint warns on a `Class` guide without it |
| `why <text>` | One short line in the guide menu's details: why the goal is worth doing (lint warns on a `Class` guide without it) |
| `author <name>` | Default: `pack.json`'s author |
| `version <N>` | A whole number, raised when the guide changes (default 1) |
| `coords era` / `coords live` | The map frame of typed coordinates (default `era`) |
| `pitch <text>` | On a guide offered by a `next` choice: one line on its card (lint warns when missing) |
| `pro <text>` / `con <text>` | Repeatable: one advantage or drawback per line under the pitch |

## Steps

`step [title]` starts a step. It holds at least one goal and is done when
every goal in it that is not `optional` is; its goals are open together.

| Line | What it does |
|---|---|
| `step [title]` | Starts a step |
| `tip <text>` | A note for the whole step: one short line of why or a heads-up, never the only place of an action (see "How guides read") |
| `image <path> [<w>x<h>]` | A picture under the step's tip: a `.tga` or `.blp` at that path in the pack folder (`media/cave.tga`), which the addon folder ships; `<w>x<h>` sets its ratio, else the file's own size does |
| `zone <Name>` / `zone map <uiMapID>` | The zone for coordinates from here on, in later steps too |
| `only <condition>, ...` | The step is only for matching characters |
| `when <predicate>` | The step is only for characters in that state when the route gets there; several lines must all hold (see Conditions) |
| `along [until <label>]` | The route never stops at the step: its goals (quest objectives, bag counts) are done along the way, listed under the next steps until done, or until the step with that label |
| `background` | On an `along until` step: its goals are slow, zone-wide collections (a low drop rate, the mobs all along the route) worked over the whole stay; each quest objective needs a finish step, a plain step working it, before the step that hands its quest in |
| `label <name>` | Names the step for an `along until` or `skipto` before it, or a `when done` (letters, digits, `-`, `_`; once per guide) |
| `skipto <label> when <predicate>` | If the predicate (as for `when`) holds when the route reaches the step, this step and the ones up to the labelled later step are skipped for good; several lines, the first that holds decides |
| `area <zone> "<name>" [near] lvl <n> count <n> lap <s> gain\|yield <n> [levels <a>-<b>] [items <id,…>] [only <conditions>] [live] [starter] [respawn <s>] [skill <rank>] [nodes "<kind>,…"] [beasts <npc>:<n>,…] [stands <x,y> …] at <x,y> <x,y> <x,y> …` | One gathering area (one line each, no `goto` or `loop` beside them) for a Mining, Herbalism, Skinning or Fishing step's one `skill` or `collect` goal: `<name>` the subzone it lies in, `near` for open ground named after the nearest subzone, `lvl` the least safe character level, `count` the nodes up at once (Skinning: beasts, `levels` their levels), `lap` the seconds a sweep takes, `gain` skill points or `yield` items a sweep, `skill` the rank it asks (a water), `nodes` the node kinds gathered there (their spawn markers), `beasts` the creatures skinned there, `at` its outline (three corners or more). The window lists the areas for the player's level, best first; the arrow rests in the area's subzone (Polestar 0.4.4) |
| `loop` | Search the step's `goto` points in order for kill, collect, interact, skill and `use <item> quest Q.O` goals without `@x,y`. With none of those, search for the NPC of its accept, turnin and talk goals. Use at least two points on one map. |
| `keep <kind> <reason>` | In a leveling guide a step of only places (gotos, a flight, `enter`) before a step with work is no step of its own: the arrow goes by it while it is on the way. `keep` keeps one a step, for `door`, `instance`, `boarding`, `phasing` or `safety`, with a reason. The guide's last steps of only places stay steps anyway |

## Goals

`<verb> <arguments> <modifiers> [-- note]`. Every goal also takes
`optional`, `only`, `"text"`, `group`, `either` and, except where the last column says
otherwise, the place modifiers `@x,y`, `map`, `r`, `era` / `live`.

| Line | What it does | Also takes |
|---|---|---|
| `accept <quest> ["Title"]` | Take a quest; giver, title and place from the data | `npc`, `object`, `item`, `lvl` |
| `turnin <quest> ["Title"]` | Hand a quest in | `npc`, `object`, `choose`, `reward`, `xp`, `money`, `direct` |
| `complete <quest> ["Title"]` | Finish every objective of a quest with nothing more specific to track | |
| `abandon <quest> ["Title"]` | Drop a quest from the log; done once it is out, the quest's `accept` stays done (Polestar 0.3.0) | no place modifiers, no `group` |
| `destroy <item> ["Name"]` | Delete an item from the bags; done once the bags hold none (Polestar 0.3.0) | no place modifiers, no `group` |
| `deposit <item> ["Name"]` | Put an item in the bank; done once the bags hold none, or with `x<N>` once the bank holds N (Polestar 0.4.1) | `xN`, no `group` |
| `kill <npc>` / `kill "<Name>"` | Kill a mob; with `quest Q.O` the quest log counts it, without it the player ticks it | `npc`, `quest`, `xN`, `upto` |
| `collect <item> ["Name"]` | Loot or gather items; without `quest`, counted in the bags | `npc`, `quest`, `xN`, `nearest`, `anywhere`, `gather`, `upto` |
| `goto <x>,<y> ["Label"]` | Walk there; for travel and places the data has no target for. Two or more `goto … nearest` lines in a step are one place of several (anvils, forges): the arrow takes the nearest the character may use (pack format 12, Polestar 0.4.4) | `map`, `r`, `era` / `live`, `nearest` only |
| `talk <npc>` | Speak to an NPC; with `quest Q.O` it is that quest objective ("Speak with …"), counted by the quest log | `gossip`, `quest`, `upto` |
| `interact <object>` | Click a game object | `quest`, `upto` |
| `use <item> ["Name"]` | Use an item; with `quest Q.O` it counts for that objective and the quest item button shows it; with `anywhere`, used where the player stands (a campfire kit, a lure), no place | `quest`, `upto`, `anywhere`, `lure` |
| `sethome "<Location>"` / `sethome nearest` | Bind the hearthstone at an inn (`polestar find --kind inn`) | `npc` |
| `hearth "<Location>"` | Use the hearthstone; done on landing there | no place modifiers |
| `die "<Graveyard>" @x,y` | A deathskip: die and take the resurrection at that graveyard's Spirit Healer (the coordinates); done back alive there. The pack then needs Polestar 0.3.0 | `@x,y` required |
| `enter "<Place>"` | Be in that zone or area (the zone or subzone text; Polestar 0.3.0) | `@x,y` only points the arrow |
| `getfp "<Flight point>"` | Learn a flight path (`polestar find --kind flight`) | `npc` |
| `fly "<Town>"` | Take a flight; done on landing | no place modifiers |
| `train class` / `train <npc>` / `train <Profession> [Rank]` | Visit a trainer: the nearest of the player's class, that one, or the nearest of a profession | `npc`, `gossip` |
| `buy <item> ["Name"]` | Buy an item; `nearest` picks the closest vendor selling it | `npc`, `xN`, `nearest` |
| `auction <item> ["Name"]` | Buy `xN` (required) at the Auction House; the arrow leads to the nearest auctioneer of the player's faction. In a profession guide it is one way to get a material, beside its `collect … gather`; with `either` beside a `task`, something the Auction House may not list (world-drop plans) (Polestar 0.4.0) | `xN`, no place modifiers, no `group` |
| `vendor nearest` / `vendor <npc>` | Sell and repair; done when the merchant's window opens in the step. Beside other goals it never holds the step (Polestar 0.3.5); alone in a step it waits for the window | `npc`, `gossip` |
| `level <N>` | Reach level N, grinding if need be; `level 12.5` is halfway through 12, `level 12+2500` 2500 XP into it (whole percent; the pack then needs Polestar 0.2.6) | `grind`, no place modifiers |
| `money <amount>` | Hold that much money (`1g50s`, `7s`, `25c` or copper); stays done for the rest of the step (Polestar 0.3.0) | no place modifiers, no `group` |
| `task "<text>"` | Something Polestar cannot see; the player ticks it, and it holds the step until then unless `optional` (Polestar 0.3.0). With modifiers, quote the text | no `"text"`, no `group` |
| `note <text>` | A line of information; never holds the step. With `only`, quote the text | no `"text"`, no `group`, no `either` |
| `skill <Profession> <N>` | Reach skill N (`"First Aid"` quoted). With `nearest`, the step's `goto` points (two or more) are the places to do it and the arrow takes the nearest | `nearest` |
| `learn <spell> ["Name"]` | Learn a recipe or spell | `npc`, `item`, `nearest` |
| `spec <spell> ["Name"]` | Pick a profession specialisation (a row the player clicks, kept per character; done once known or picked) | `npc`, `either`, no `group` |
| `way <key> "<Label>"` | One way of the guide's choice, asked first (a row the player clicks, kept per character and guide; done while picked; switchable). All of a guide's ways in one step, each `either` | `item` (its icon), `either`, no `optional`, no `group`, no place modifiers |
| `cast <spellId> ["Name"]` | Cast that spell while the goal is open (Polestar 0.3.0); name it unless it is a recipe in the data | coordinates |
| `buff <spellId> ["Name"]` | Have that aura (a buff or a debuff) on the character; kept once the step had it. With `off`: done while it is gone. Name it unless the client's spell tables know it (Polestar 0.4.1) | `off` |
| `equip <item> ["Name"]` | Wear an item; kept once the step had it. With `off`: done while it is not worn (Polestar 0.4.1) | `off`, no `group` |
| `craft <spell> ["Name"]` | Craft a recipe | `xN`, `until` |
| `rep <Faction> <Standing>[+<points>]` | Reach a standing, `Hated` to `Exalted`, with a faction by name or id; `+<points>` that many points into it, as the reputation bar counts them (Polestar 0.4.1) | |
| `explore <x>,<y> ["Area"]` | Discover the map area there | `map`, `r`, `era` / `live` only |
| `achieve <id> "Name"` | Complete an achievement or Legacy Challenge; the name is required | `criteria` |
| `wait <seconds> ["text"]` | A countdown (1 to 3600 seconds) that starts once the goals before it in the step are done: a boat, an event or a speech to sit through (Polestar 0.3.0) | no place modifiers, no `group`, no `either` |

`nearest`, `train class` and `train <Profession>` pick the NPC or place when
the step comes up, by the player's faction and position; they take no
coordinates and no `npc` (except `train <Profession> npc <id>`).
`collect <item> xN nearest` needs its `xN` and no `quest`; so does
`collect <item> xN anywhere`, which takes no place at all (no coordinates,
`npc` or `nearest`). `use <item> anywhere` takes no place either.

## Modifiers

After the arguments, in any order.

| Modifier | Meaning |
|---|---|
| `@x,y` | Coordinates 0-100 on the current zone's map, in place of the data's |
| `map <uiMapID>` | The map of this goal's `@` coordinates |
| `r <yards>` | How close counts as arrived (`goto`, default 8) |
| `era` / `live` | The map frame of this goal's typed coordinates |
| `npc <id>` / `object <id>` / `item <id>` | Which NPC, object or item, when the data knows several; on `collect`, the NPC who hands the item over, for an item nothing drops (a quest report given in a gossip window) |
| `quest <id>.<n>` | The quest objective this goal counts, numbered as `polestar find <id> --kind quest` lists them (`quest <id>` alone lets the data pick) |
| `x<N>` | How many: kills, items, purchases, crafts |
| `upto <N>` | On a goal with `quest <id>.<n>`: done at N of the objective's count; the rest is a later step's (Polestar 0.4.1) |
| `"text"` | Right after an id: the name or title, for content missing from the data; later: the text players see |
| `lvl <N>` | On `accept`: the level the quest needs |
| `optional` | Never holds the step |
| `either` | One of a set: the step is done when any one of its `either` goals is (two or more, none `optional`). A quest taken as one of them holds its later steps only for those who took it (Polestar 0.4.1) |
| `off` | On `buff`: done while the aura is gone; on `equip`: while the item is not worn |
| `group [N]` | Needs a group (of N players, 2-40); the guide window says so. Elites, dungeon and raid quests are found from the data without it |
| `only <condition>, ...` | The goal is only for matching characters |
| `nearest` | The closest vendor, trainer or drop place, or of a step's `goto … nearest` points, picked in game |
| `anywhere` | On `collect`: a bag count with no place; the arrow never leads to it (cloth a profession guide counts as you loot it while levelling) (Polestar 0.3.7) |
| `lure` | On `use` (with `optional`): a fishing lure for the step's waters; the row shows only while the player is at one of them and the pole wears no lure, and comes back when the lure runs out (Polestar 0.4.4) |
| `gather [<Profession> <rank>] [levels <min>-<max>]` | On `collect`: the item's gather way in a profession guide, beside an `auction` goal for the same item; Polestar applies one of the two per item: the player's pick on the step, else gathered when the character can. `gather Mining 1` names the profession it takes, `gather levels 15-30` the levels of the mobs it drops from (Polestar 0.4.0) |
| `until <N>` | On `craft`: until the profession reaches N |
| `grind <npc>` | On `level`: the mob the level is reached on; the arrow leads to its nearest spawn area, the step's goto only when the data has none (Polestar 0.3.7) |
| `criteria <n>` | On `achieve`: one criterion |
| `choose <item> ...` / `reward <item> ...` | On `turnin`: the rewards to pick from, the ones given outright |
| `xp <N>` / `money <amount>` | On `turnin`: what it pays (`money 1g50s`) |
| `direct` | On `turnin`: handed in from the giver's window with no `accept`, so it needs none. The quest never enters the log: get what it asks for with a plain `buy` or `collect` |
| `gossip <id>` | On `talk`, `vendor` and `train`: the gossip option (the client's `gossipOptionID`) Polestar picks at that NPC on this step |

## Conditions

For `race`, `class` and `only`: a comma list. Names in one group match any of
them; the groups must all match (`only Warrior,Paladin,Dwarf` is a Dwarf
Warrior or Paladin).

- Classes: `Warrior` `Paladin` `Hunter` `Rogue` `Priest` `Shaman` `Mage`
  `Warlock` `Druid`; `!Hunter` is every class but Hunters.
- Races: `Human` `Dwarf` `Gnome` `NightElf` `Orc` `Troll` `Tauren` `Undead`
  (or `Scourge`) `Skyborne` (Skyborne plays on both sides).
- Factions: `Alliance` `Horde`.

`when` checks the character's state instead, one predicate per line:
`level<N` (also `<=`, `>`, `>=`; N may be `12.5` or `12+2500`), `money>=1s` (also `<`, `<=`, `>`), `onquest <quest>, ...`, `complete <quest>`,
`turnedin <quest>`, `available <quest>`, `has <item> [xN]`, `upgrade <item>`
(Polestar's gear advice rates the item an upgrade now), `zone "<Name>"`,
`subzone "<Name>"`, `bound "<Location>"`, `dungeon "<Name>"` (the player
chose to run that dungeon in Options, Discovery, Dungeons; all are off at
first, so `!dungeon "<Name>"` is the solo route), `done <label>` (the labelled
step was completed, not skipped or jumped over; not on a `next` line),
`skill <Profession> <N>` (the profession's rank is N or more; not learned is
0), `cooldown item <item>` / `cooldown spell <spell>` (on cooldown, the global
cooldown aside), `group <quest>` (the player chose to do that group quest;
unanswered, the route waits and asks; on the accept step, `!group` for a solo
way; not on `next` or `skipto`), `knows <spell>` (the character knows the
spell; `!knows` for the step that trains it), `taxi "<Flight point>"` (the
character knows that flight path, named as for `getfp`; one Polestar has not
seen yet counts as unknown, so make the `!taxi` way work for everyone),
`rep <Faction> <Standing>[+<points>]` (the standing with the faction is that
or higher, or that many points into it), `buff <spell>` (the character has
that aura), `equipped <item>` (the character wears the item), `indoors` (in a
cave, a mine or a building), `spec <spell>` (the character knows that
profession specialisation, or picked it on a `spec` goal's row), `way <key>` (the
player picked that way of the guide's choice; never stored as the route passes, so a
switch takes effect); `!` in front of any but
`level` and `money` turns it around. Once the route has passed the step, the
outcome stays. A pack with `when` (on a step or a `next` line), `along` or
`label` needs Polestar 0.2.6; with `money`, `task`, `enter`, `cast`, `abandon`, `destroy` or `die` goals, a `when money`,
`when dungeon`, `when upgrade`, `when done`, `when skill`, `when cooldown`,
`when group` or `when knows` predicate, or `skipto`, needs Polestar 0.3.0; with
a `when taxi` predicate, Polestar 0.4.0; with `either`, `upto`, a `buff`,
`deposit` or `equip` goal, points on a `rep` goal, or a `when rep`, `when
buff`, `when equipped` or `when indoors` predicate, Polestar 0.4.1; with a
`spec` goal, a `when spec` predicate or `goto … nearest`, Polestar 0.4.4; with a
`way` goal or a `when way` predicate, Polestar 0.4.5; with a `when party`
predicate, Polestar 0.5.0.

## How guides read (Polestar 0.4.4)

- **Every action is a row.** What the player does with an
  item, object or person is a goal row (`use`, `interact`, `equip`, `talk`,
  `task` for an emote), never only a tip: the arrow, the map pin and the
  quest item button follow the rows. An action only some players take ("if
  one drops") is the same row with `optional`.
- **Tips say why**, in one short line. Polestar's own guides fail lint on a
  tip that orders an action no row of its step does; a tip that is right as
  written takes `# tip-ok: <why>` on the line above it. Packs aren't
  checked, but write them the same way.
- **Leveling guides:** a step of only `goto`s, a `fly` or `enter` before a
  step with work becomes a hidden hint the arrow goes by while it is on the
  way; the guide's last such steps stay. `keep <kind> <reason>` keeps one a
  step: `door`, `instance`, `boarding`, `phasing`, `safety`.
- **Profession guides** (`category Professions`), one action a step under a
  `section` per range: Learn (`train`), Buy the tool (`buy … nearest`), Get
  N of one material (`collect … gather` and `auction` in one step: the
  window offers both), Go to the station (`goto … nearest`), Craft until N,
  Train the next rank and `learn` its recipes.
- **Dungeon guides** (`category Dungeons`, titled as the Dungeons page names
  the dungeon): the pick-ups, `enter "<Dungeon>" @x,y` at the entrance, the
  run's objectives, then the hand-ins. The window shows the dungeon; inside,
  the dungeon tracker counts the run's quests for any guide.

Worked examples: `docs/GUIDE_FORMAT.md`, Cookbook ("People and things",
"Travel", "Professions", "Dungeon guides").

## Lint errors that come up most

- A `turnin`, `complete` or objective goal for a quest no earlier goal
  accepts, in this guide or one that leads to it with `next` (a `direct`
  turn-in is the exception; `complete` and objectives for one are an error).
- An unknown id without a quoted name; an unknown verb or modifier.
- A required kill of an elite in a `Leveling` guide.
- `keep` without a kind (`door`, `instance`, `boarding`, `phasing`,
  `safety`) or a reason (a warning on a step with work, or outside a
  leveling guide).
- A `next` guide none of this guide's characters can follow.

Lint also warns when a quest is accepted and never handed in, when
`quest Q.O` names no objective of the quest (the message lists them), and
when typed coordinates are more than 50 yards from every place the target
spawns.
