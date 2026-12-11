# Guide format on one page

Every line a `.guide` file can hold, with what it does and a short example.
The full rules, the checks `forge guide lint` runs and worked examples are in
[GUIDE_FORMAT.md](GUIDE_FORMAT.md); packs are in [PACKS.md](PACKS.md).
`polestar find <text>` looks up the ids the examples use.

A guide is a header (lines in column 0) followed by steps; the lines inside a
step are indented. Words are separated by spaces, `"double quotes"` hold
several words as one, and keywords ignore case.

## Header

Before the first `step`. `guide`, `title`, `levels` and `zone` are required.

| Header line | What it does | Example |
|---|---|---|
| `guide <id>` | First line: the guide's id, starting with your pack id and `/` | `guide joe-routes/goldshire` |
| `title <text>` | The name players see in the guide menu | `title Goldshire to Westfall` |
| `levels <min>-<max>` | The character levels the guide is for; a guide both factions play may give each side its own, one line each: `levels 45-46 Alliance` and `levels 47-48 Horde` | `levels 5-10` |
| `zone <Name>` | The zone the guide's coordinates are in, until a step names another | `zone Elwynn Forest` |
| `zone map <uiMapID>` | The same, by map id | `zone map 1429` |
| `faction <Faction>` | Only for `Alliance` or `Horde` characters | `faction Alliance` |
| `race <Race>, ...` | Only for these races (see Conditions) | `race Human, Dwarf` |
| `class <Class>, ...` | Only for these classes | `class Warrior, Paladin` |
| `category <Category>` | The guide menu category: `Leveling` (default), `Class`, `Professions`, `Reputation`, `Legacy`, `Exploration`, `Collectibles`, `Miscellaneous` or `Dungeons` | `category Professions` |
| `kind <kind>` | What the guide window shows for the guide, when the category's is not the one you want: `leveling`, `profession`, `reputation`, `dungeon`, `class`, `collectible`, `exploration` or `misc` | `kind reputation` |
| `skills <Profession>, ...` | The professions a profession guide levels, for the guide window's skill bars: a paired guide names both, gathering first (two-word names in quotes) | `skills Skinning, Leatherworking` |
| `folder <text>` | The guide menu folder to list it under | `folder Mounts · Level 40` |
| `keywords <word>, ...` | Extra words the guide menu search finds it by | `keywords wolf, meat` |
| `collects <item>, ...` | Items the guide obtains; Lookup opens this guide for them | `collects 750` |
| `skills <Profession>, ...` | In a profession guide: the professions it levels, named as for `skill` (quoted for two words); a paired guide names both, the gathering one first, for two skill bars | `skills Mining, Blacksmithing` |
| `reward item <item> ...` | What the guide's goal gives, shown with its icon in the guide menu; several items on one line are a choice of one; repeatable | `reward item 1251 2581` |
| `reward spell <id> "Name"` | A spell the goal teaches (a mount, a form, a demon) | `reward spell 5784 "Summon Felsteed"` |
| `reward text <words>` | A reward without an id | `reward text Shen'dralar reputation` |
| `why <text>` | One short line in the guide menu: why the goal is worth doing (Class guides need it and `reward`) | `why Your own mount at 40.` |
| `author <name>` | Credits a guide to someone other than the pack's author | `author Joe` |
| `version <N>` | A whole number you raise when the guide changes (default 1) | `version 2` |
| `coords era` / `coords live` | The map frame of the coordinates you type (default `era`; `record draft` writes `live`) | `coords live` |

## Steps and text

| Line | What it does | Example |
|---|---|---|
| `step [title]` | Starts a step; it is done when its goals are | `step Kobold camp` |
| `tip <text>` | A note for the whole step, shown in the guide window: one short line of why or a heads-up. Every action (use, click, wear, talk, an emote) is a goal row of the step, not only a tip | `tip Pull one kobold at a time.` |
| `# tip-ok: <why>` | On the line right above a `tip`: the tip is right as written though it reads like an order. Polestar's own guides need it to pass lint's tip rule | `# tip-ok: a heads-up between waves` |
| `image <path> [<w>x<h>]` | A picture (a `.tga` or `.blp` in the pack folder) shown under the step's tip, such as a screenshot of a cave mouth | `image media/fargodeep-mine.tga` |
| `zone <Name>` / `zone map <uiMapID>` | Inside a step: the zone for coordinates from here on, also for the steps after it (after a step with `only` that sets one, name the zone again) | `zone Elwynn Forest` |
| `only <condition>, ...` | Inside a step: the step is only for matching characters | `only Hunter` |
| `when <predicate>` | Inside a step: the step is only for characters in that state when the route gets there (see Conditions checked during play) | `when level<6` |
| `along [until <label>]` | Inside a step: the route never stops there; its goals are done along the way, listed under the next steps until done (or until the labelled step) | `along until camp` |
| `background` | Inside an `along until` step: its goals are slow, zone-wide collections worked over the whole stay; each needs a finish step before its hand-in (GUIDE_FORMAT, "Background goals") | `background` |
| `skipto <label> when <predicate>` | Inside a step: if the predicate holds when the route gets there, this step and the ones up to the labelled step are skipped, for good (GUIDE_FORMAT, "Jumps"; needs Polestar 0.3.0) | `skipto camp when turnedin 783` |
| `label <name>` | Inside a step: names it for an `along until` or `skipto` before it, or a `when done` | `label camp` |
| `loop` | Search the step's `goto` points in order for kill, collect, interact, skill and `use <item> quest Q.O` goals without `@x,y`. With none of those, search for the NPC of its accept, turnin and talk goals. | `loop` |
| `area <zone> "<name>" [near] lvl <n> count <n> lap <s> gain <n> … [nodes "<kind>,…"] [stands <x,y> …] at <x,y> <x,y> <x,y> …` | One gathering area (one line each) for a Mining, Herbalism, Skinning or Fishing step's one `skill` or `collect` goal: `<name>` the subzone it lies in (`near`: open ground named after the nearest one), `lvl` the least safe character level, `count` the nodes up at once, `lap` the seconds a sweep takes, `gain` skill points (or `yield` items) a sweep, `skill` the rank it asks (a water), `nodes` the node kinds gathered there (their spawn markers), `beasts` the creatures skinned there, `stands` a water's fishing stands (land at its edge within cast range: where the arrow leads, here within 20 yd of one), `at` its outline (three corners or more). The window lists the areas for the player's level, best first, and the arrow leads into the one picked and rests in its subzone (GUIDE_FORMAT, "Spawn areas"; Polestar 0.4.4) | `area Elwynn Forest "Fargodeep Mine" lvl 6 count 4 lap 300 gain 1.0 items 2770 nodes "Copper Vein" at 38.0,79.0 41.0,79.0 40.0,83.0` |
| `keep <kind> <reason>` | In a leveling guide, a step of only `goto`s, a `fly` or `enter` is a hidden hint the arrow goes by while it is on the way (Polestar 0.4.4; an older one shows it as written); `keep` keeps one a step, for `door`, `instance`, `boarding`, `phasing` or `safety` | `keep door the work is inside the cave: its mouth first` |
| `note <text>` | A line of information; never holds the player up | `note The camp is busy at night.` |
| `level <N>` | Reach level N, grinding if need be | `level 2` |
| `level <N>.<fraction>` / `level <N>+<XP>` | Reach a point inside level N: 12.5 is halfway through 12, 12+2500 is 2500 XP into it (to whole percent; needs Polestar 0.2.6) | `level 12.5` |
| `grind <npcId>` | On `level`: the mob the level is reached on; the arrow leads to its nearest spawn area | `level 8 grind 6` |
| `# <text>` | A note for you and other authors; players never see it | `# check the patrol route` |
| `<goal> -- <text>` | Shows the text under that goal | `accept 783 -- He stands at the abbey gate` |

Fishing's rounds of stands keep `loop <zone> lvl <n> lap <s> gain|yield <n>
[only <conditions>] [live] [r <yards>] at <x,y> …` lines, one per round,
beside the step's one `skill` goal (GUIDE_FORMAT, "Spawn areas", Farming
loops): `loop Loch Modan lvl 10 lap 198 gain 6.0 only Alliance r 15 at
41.3,38.8 41.1,37.0 41.2,35.4`.

## Places and travel

| Line | What it does | Example |
|---|---|---|
| `goto <x>,<y> ["Label"]` | Walk to a spot; checked off on arrival, when a later goal of the step is done, or, ending its step, when the next step's quest work is done | `goto 47.6,35.1 "Kobold camp"` |
| `r <yards>` | How close `goto` counts as arrived (default 8) | `goto 42.9,65.6 "Goldshire" r 30` |
| `goto … nearest` | Two or more `goto … nearest` lines in a step: one place of several (a profession's anvils); the arrow leads to the nearest the character may use, and any of them finishes the step (needs Polestar 0.4.4) | `goto 41.3,65.7 "Anvil" nearest` |
| `@<x>,<y>` | Places any goal at these coordinates instead of the data's | `talk 197 @48.9,41.6` |
| `map <uiMapID>` | The map this goal's `@` coordinates are on | `kill 69 map 1429 @45,40` |
| `era` / `live` | The map frame of this goal's coordinates, overriding `coords` | `goto 40,60 live` |
| `explore <x>,<y> ["Area"]` | Discover the map area at these coordinates | `explore 41,65 "Goldshire"` |
| `sethome "<Location>"` | Bind the hearthstone at an inn, named as the game reports it | `sethome "Goldshire"` |
| `sethome nearest` | Bind at the nearest inn of the player's faction | `sethome nearest` |
| `hearth "<Location>"` | Use the hearthstone; done on landing there | `hearth "Goldshire"` |
| `die "<Graveyard>" @x,y` | Deathskip: die and take the resurrection at that graveyard's Spirit Healer; done back alive there | `die "Sen'jin Village" @57.2,73.3` |
| `getfp "<Flight point>"` | Learn a flight path from its flight master | `getfp "Stormwind"` |
| `fly "<Town>"` | Take a flight; done on landing there | `fly "Stormwind"` |
| `enter "<Place>"` | Be in that zone or area (the zone or subzone text); `@x,y` points the arrow (needs Polestar 0.3.0) | `enter "Goldshire"` |

`polestar find --kind inn` and `polestar find --kind flight` list the names
`sethome`, `hearth`, `getfp` and `fly` take.

## Quests

| Line | What it does | Example |
|---|---|---|
| `accept <quest> ["Title"]` | Take a quest; the giver and title come from the data | `accept 783` |
| `turnin <quest> ["Title"]` | Hand a quest in | `turnin 783` |
| `lvl <N>` | On `accept`: the level the quest needs, shown beside it | `accept 7 lvl 2` |
| `abandon <quest> ["Title"]` | Drop a quest from the log; done once it is out, and its `accept` stays done (needs Polestar 0.3.0) | `abandon 783` |
| `complete <quest> ["Title"]` | Finish every objective of a quest; give it a place (`@x,y`, or a `goto` before it) when its objectives have one, or the arrow has nowhere to point | `complete 7 @48.5,31.0` |
| `npc <id>` | Which NPC gives or takes the quest, when the data knows several | `accept 5261 npc 196` |
| `object <id>` / `item <id>` | The same for a quest started or ended at an object, or started by an item | `accept 9400 object 1617` |
| `"<text>"` | Right after an id: the quest title, or the name of the NPC, object or item, for content missing from the data; after the modifiers: the text players see instead of the generated one | `accept 9201 "The First Step"` |
| `xp <N>` / `money <amount>` | On `turnin`: what it pays (`money 1g50s`, `7s` or copper) | `turnin 9201 xp 210 money 1s` |
| `choose <item> ...` / `reward <item> ...` | On `turnin`: the rewards to pick from, and the ones given outright | `turnin 5261 choose 159 2589 reward 4306` |
| `direct` | On `turnin`: handed in straight from the giver's window, with no `accept` (Distracting Jarven, the cloth donations). Buy or collect what it asks for with `buy`/`collect`: the quest never enters the log, so nothing tracks objectives for it | `turnin 9300 direct` |

## Killing and collecting

| Line | What it does | Example |
|---|---|---|
| `kill <npc>` / `kill "<Name>"` | Kill a mob; `quest Q.O` ties it to a quest objective | `kill 6 x10 quest 7.1` |
| `x<N>` | How many (kills, items, purchases, crafts) | `kill "Cloth Kobold" x5 @65,75` |
| `upto <N>` | After a goal with `quest`: done at N of the objective's count, the rest being a later step's (needs Polestar 0.4.1) | `kill 6 quest 7.1 upto 4` |
| `quest <quest>.<objective>` | Counts the goal by that quest objective, numbered as the quest log lists them (`quest <quest>` alone lets the data find it) | `interact 1617 quest 9400.1` |
| `collect <item> ["Name"]` | Gather or loot items; without `quest`, counted in the bags | `collect 750 x8` |
| `nearest` | On `collect`: the closest place mobs drop the item, by level and faction | `collect 4306 x10 nearest` |
| `anywhere` | On `collect`: counted in the bags, with no place; the arrow never leads to it (0.3.7). On `use`: used where the player stands (a crate to fill, a lure) | `collect 2589 x41 anywhere` |
| `gather` | On `collect`: the item's gather way in a profession guide, which an `auction` goal for the item buys instead when the player buys materials; `gather <Profession> <rank>` and `gather levels <min>-<max>` say what it takes (needs Polestar 0.4.0) | `collect 4306 x10 nearest gather levels 25-45` |
| `interact <object>` | Click a game object | `interact 2843` |
| `use <item>` | Use an item; with `quest Q.O` it counts for that objective and the quest item button shows the item; with `anywhere`, used where the player stands, with no place | `use 1210 @47.6,35.1` |
| `lure` | On `use … optional`: a fishing lure, shown only at the step's waters while the pole wears none | `use 6530 "Nightcrawlers" optional lure` |

## People, items and errands

| Line | What it does | Example |
|---|---|---|
| `talk <npc>` | Speak to an NPC | `talk 197` |
| `train class` | Visit the nearest trainer of the player's class | `train class only Warrior,Mage` |
| `train <npc>` | Visit that trainer | `train 911 only Warrior,Paladin` |
| `vendor nearest` / `vendor <npc>` | Sell and repair, at the closest vendor or that one; beside other goals it never holds the step, alone it waits for the merchant window (0.3.5) | `vendor nearest` |
| `gossip <id>` | On `talk`, `vendor` and `train`: the gossip option (the client's `gossipOptionID`) Polestar picks at that NPC on this step | `talk 197 gossip 1` |
| `buy <item> ["Name"]` | Buy an item; `nearest` picks the closest vendor selling it | `buy 159 x5 nearest` |
| `auction <item> ["Name"]` | Buy `xN` at the Auction House: the arrow leads to the nearest auctioneer of the player's faction. In a profession guide it applies while the player buys that material (needs Polestar 0.4.0) | `auction 4306 x10` |
| `money <amount>` | Hold that much money (`1g50s`, `7s`, `25c` or copper); stays done for the rest of the step (needs Polestar 0.3.0) | `money 1s` |
| `destroy <item> ["Name"]` | Delete an item from the bags; done once the bags hold none (needs Polestar 0.3.0) | `destroy 6948 "Hearthstone"` |
| `deposit <item> ["Name"]` | Put the item in the bank: done once the bags hold none, or with `x<N>` once the bank holds N (needs Polestar 0.4.1) | `deposit 750 x8` |
| `wait <seconds> ["text"]` | A countdown that starts once the goals before it in the step are done: a boat, an event or a speech to sit through (needs Polestar 0.3.0) | `wait 30 "the boat docks"` |
| `task "<text>"` | Something Polestar cannot see: the player ticks it, and it holds the step until then unless `optional` (needs Polestar 0.3.0) | `task "Tame a Venomtail Scorpid"` |

## Professions

| Line | What it does | Example |
|---|---|---|
| `train <Profession> [Rank]` | Learn a profession or its next rank (`Apprentice`, `Journeyman`, `Expert`, `Artisan`) at the nearest trainer | `train Mining Journeyman` |
| `skill <Profession> <N>` | Reach skill N (quote names of two words) | `skill "First Aid" 40` |
| `skill <Profession> <N> nearest` | Reach skill N at the nearest of the step's `goto` points (two or more, each for whom its `only` names): the arrow picks one where the player is | `skill Fishing 50 nearest` |
| `learn <spell> ["Name"]` | Learn a recipe; from a trainer, or with `nearest` from the closest vendor of its recipe | `learn 3276` |
| `spec <spell> ["Name"]` | Pick a profession specialisation (a row the player clicks; kept per character); `npc` its giver (needs Polestar 0.4.4) | `spec 9788 either` |
| `way <key> "<Label>"` | One way of the guide's choice, asked first (a row the player clicks; kept per character and guide; switchable); `item` its icon (needs Polestar 0.4.5) | `way meat "Cook what you kill" item 750 either` |
| `cast <spellId> ["Name"]` | Cast that spell while the goal is open (needs Polestar 0.3.0) | `cast 818 "Basic Campfire"` |
| `buff <spellId> ["Name"]` | Have that aura (a buff or a debuff) on the character; kept once the step had it (needs Polestar 0.4.1) | `buff 1126 "Mark of the Wild"` |
| `equip <item> ["Name"]` | Wear the item; kept once the step had it (needs Polestar 0.4.1) | `equip 750` |
| `craft <spell> ["Name"]` | Craft a recipe, `x<N>` times | `craft 3275 x5` |
| `until <N>` | On `craft`: until the profession reaches N | `craft 3275 until 40` |
| `section <Profession> <from>-<to>` | In column 0: a skill range as the heading over the steps after it; the guide starts at the range the player's skill is in, and asks only for the materials still needed in it (GUIDE_FORMAT, "Sections") | `section Mining 1-65` |

A profession guide is one action a step: Learn, Buy the tool, Get N of one
material (its `collect … gather` and `auction` together, which the player
picks between), Go to the station (`goto … nearest`), Craft until N, Train
the next rank. GUIDE_FORMAT's Cookbook has a whole one, and a dungeon guide
([GUIDE_PACKS.md, "Writing guides for Polestar 0.4.4"](GUIDE_PACKS.md#writing-guides-for-polestar-044)).

## Reputation and challenges

| Line | What it does | Example |
|---|---|---|
| `rep <Faction> <Standing>` | Reach a standing (`Hated` to `Exalted`) with a faction, by name or id | `rep Stormwind Friendly` |
| `rep <Faction> <Standing>+<points>` | Reach that many points into the standing, as the reputation bar counts them (needs Polestar 0.4.1) | `rep Stormwind Revered+12000` |
| `achieve <id> "Name"` | Complete an achievement or Legacy Challenge | `achieve 9001 "Kobold Catcher"` |
| `criteria <n>` | On `achieve`: one criterion of it | `achieve 9001 "Kobold Catcher" criteria 2` |

## Conditions

`race`, `class` and `only` take a comma list of names. Names in one group
match any of them; the groups must all match: `only Warrior,Paladin,Dwarf`
is a Dwarf who is a Warrior or a Paladin.

| Line | What it does | Example |
|---|---|---|
| `only <condition>, ...` | After a goal: the goal is only for matching characters | `kill 299 only Hunter` |
| `Warrior` `Paladin` `Hunter` `Rogue` `Priest` `Shaman` `Mage` `Warlock` `Druid` | Classes | `only Warrior,Paladin` |
| `!<Class>` | Every class but this one | `only !Hunter` |
| `Human` `Dwarf` `Gnome` `NightElf` `Orc` `Troll` `Tauren` `Undead` (or `Scourge`) `Skyborne` | Races; Skyborne plays on both sides | `only Dwarf,Gnome` |
| `Alliance` `Horde` | Factions | `only Alliance,Mage` |

## Conditions checked during play

One predicate per `when` line; a step with several needs all of them. `!`
turns any of them around but `level`. Once the route has passed the step,
the outcome stays.

| Line | The step applies while | Example |
|---|---|---|
| `when level<N` (`<=`, `>`, `>=`) | the character's level compares so; N may be a point inside a level (`12.5`, `12+2500`) | `when level>=10` |
| `when money<A` (`<=`, `>`, `>=`) | the character's money compares so (`1g50s`, `7s`, `25c` or copper); no `!` (needs Polestar 0.3.0) | `when money>=1s` |
| `when onquest <quest>, ...` | any of the quests is in the log | `when onquest 783` |
| `when complete <quest>` | the quest is ready to turn in | `when complete 7` |
| `when turnedin <quest>` | the quest is handed in | `when !turnedin 9201` |
| `when available <quest>` | the quest can be taken now | `when available 9200` |
| `when has <item> [xN]` | the bags hold N or more | `when !has 159 x5` |
| `when upgrade <item>` | Polestar's gear advice rates the item an upgrade now (an item it cannot judge counts as one; needs Polestar 0.3.0) | `when upgrade 2488` |
| `when zone "<Name>"` / `when subzone "<Name>"` | the player is there | `when subzone "Goldshire"` |
| `when bound "<Location>"` | the hearthstone is bound there | `when !bound "Goldshire"` |
| `when dungeon "<Name>"` | the player runs that dungeon (their answer for it, else their answer for every dungeon; Skip at first); `!dungeon` is the route without it (needs Polestar 0.3.0; this version reads every dungeon as skipped) | `when dungeon "Ragefire Chasm"` |
| `when done <label>` | the labelled step of this guide was completed, not skipped or jumped over; not on a `next` line (needs Polestar 0.3.0) | `when done camp` |
| `when skill <Profession> <N>` | the profession's rank is N or more; not learned counts as 0 (needs Polestar 0.3.0) | `when !skill Cooking 50` |
| `when cooldown item <item>` / `when cooldown spell <spell>` | the item or spell is on cooldown, the global cooldown aside (needs Polestar 0.3.0) | `when !cooldown item 6948` |
| `when knows <spell>` | the character knows the spell (spellbook or recipe; needs Polestar 0.3.0) | `when !knows 100` |
| `when spec <spell>` | the character knows that specialisation, or picked it in the guide window (needs Polestar 0.4.4) | `when spec 20219` |
| `when way <key>` | the player picked that way of the guide's choice (needs Polestar 0.4.5) | `when way meat` |
| `when taxi "<Flight point>"` | the character knows that flight path, named as for `getfp`; one Polestar has not seen learnt or on a flight map counts as unknown (needs Polestar 0.4.0) | `when !taxi "Ironforge"` |
| `when rep <Faction> <Standing>[+<points>]` | the standing with the faction is that or higher, or that many points into it (needs Polestar 0.4.1) | `when !rep Stormwind Honored` |
| `when buff <spell>` | the character has the aura of that spell, a buff or a debuff (needs Polestar 0.4.1) | `when !buff 1126` |
| `when equipped <item>` | the character wears the item (needs Polestar 0.4.1) | `when !equipped 750` |
| `when indoors` | the character is in a cave, a mine or a building (needs Polestar 0.4.1) | `when !indoors` |
| `when group <quest>` | the player chose to do that group quest; unanswered, the route waits and asks "Skip it" or "Do it with a group"; `!group` is the solo way; not on `next` or `skipto` (needs Polestar 0.3.0) | `when group 7` |
| `when party [N]` | the character is in a party, of N or more players with N (2-5, the character among them); a raid is no party. Read when the route reaches the step and the outcome kept, as the other states (needs Polestar 0.5.0) | `when party 3` |

## Route choices and optional steps

| Header line | What it does | Example |
|---|---|---|
| `next <id>, <id>, ...` | Several guides after this one: the player picks one, the first is your suggestion | `next joe-routes/westfall, joe-routes/redridge` |
| `next <id> when <predicate>` | One guide per line, offered only while the predicate (as on a step's `when`) holds when this guide ends; `next` lines add up. One option left: Polestar goes on to it; none: the guide ends there | `next joe-routes/redridge when level>=15` |
| `pitch <text>` | On a guide offered as a choice: one line on its card | `pitch Short walks between quests.` |
| `pro <text>` / `con <text>` | One advantage or drawback per line, under the pitch | `pro Ends at a flight point` |

| Line | What it does | Example |
|---|---|---|
| `optional` | After a goal: the step can be finished without it | `kill 299 optional` |
| `either` | After two or more goals of a step: any one of them finishes the step (needs Polestar 0.4.1) | `task "Take the boat" either` |
| `off` | After a `buff` or `equip` goal: done while the aura is gone or the item is not worn | `buff 15007 "Resurrection Sickness" off` |
| `group [N]` | After a goal: it needs a group (of N players, 2-40); the guide window says so. Elites, dungeon and raid quests are found from the data without it | `kill 299 group 3` |

## Handing over with `next`

| Header line | What it does | Example |
|---|---|---|
| `next <id>` | The guide that follows when this one ends: one of yours or one of Polestar's (`polestar find --kind guide <zone>` lists them with who can follow them) | `next joe-routes/westfall` |
