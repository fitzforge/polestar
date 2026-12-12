# Profession guides: how they are built, and the rules they keep

Polestar's profession guides (`guides/forever/professions/`) are generated, never hand-edited:

| Guides | Built by | From |
|---|---|---|
| Alchemy, Blacksmithing, Enchanting, Engineering, Leatherworking, Tailoring | `node tools/polestar.js profession draft <Profession> --out` | its route file, `tools/lib/professions/routes/<profession>.json`, through `route.js` (see "Route files") |
| Mining, Herbalism, Skinning, Fishing, Lockpicking | `node tools/polestar.js profession gathering build` | their gathering route files, `tools/lib/professions/routes/<profession>.json`, through `gathering/steps.js` (see "Gathering route files"), with the areas (Fishing: the rounds) of `tools/lib/professions/gathering/` |
| Cooking, First Aid | `node tools/polestar.js profession gathering build` | their route files through `route.js`, like the crafting professions |
| Herbalism + Alchemy, Mining + Blacksmithing, Mining + Engineering, Skinning + Leatherworking, Skinning + Cooking, Fishing + Cooking, Tailoring + Enchanting | `node tools/polestar.js profession gathering build` | `tools/lib/professions/pairs.js` over the two above (Fishing + Cooking: `pair-fishing.js` over `gathering/fish-rounds.js`) |
| Herbalism + Mining | `node tools/polestar.js profession gathering build` | `tools/lib/professions/gathering/pair-gathering.js`: bands of both skills, the areas over both kinds' nodes (`areas.js`), ranked by the time both skills take to their targets; one skill goal per profession sharing a step's areas (`tests/profession-herbalism-mining.test.js`) |

`profession gathering build --only fishing,skinning` (or `check --only ...`) builds just the guides named,
by file name without `.guide`, each exactly as the whole build writes it, and leaves the others alone:
the quick loop while changing one profession's route or areas (`tests/profession-only.test.js`). Run the
whole build before committing a change to a shared generator file, which can move every guide.

Every rule below is held by a test (`tests/profession-route.test.js`, `tests/profession-audit.test.js`,
`tests/profession-pairs.test.js`, `tests/profession-gathering.test.js`, `tests/profession-getit.test.js`)
or by the generator throwing at build time. A new profession guide, or a change to a generator, keeps all
of them.

## Route files

A crafting profession's route is curated, not planned: `tools/lib/professions/routes/<profession>.json`
lists the bands to craft and everything a first-timer needs around them, and `route.js` turns it into
the guide. Every fact in it is checked against data/forever when the guide is built; `checkRoute` stops
the build on any fact the data does not bear out:
a recipe that is not the profession's, a band's materials that are not its count times the recipe's
reagents, a recipe learned after its band starts, a band past the recipe's grey (unless `colours` gives
the colour players' recordings show), a trainer or vendor who does not serve the side or does not
train or sell the thing, a quest not in the data, a material with no way to get it, a recipe item with no
way to get it (vendors in `recipes`, a band's quest, or fork plans), a tool `tools` does not list, a
recipe that needs a camp-only station (Spinning Wheel, Loom, Tanning Rack, Sewing Machine: no town has
one, so no step could lead a player to it), a rank book or quest the data does not give that rank.

| Field | What it holds |
|---|---|
| `profession`, `intro` | The profession's name; the header's paragraphs |
| `tools` | `{ item, at: "learn", vendors: { Alliance, Horde } }`: a tool bought on the first trainer visit; the vendors are the ones by each trainer (checked; the step itself takes the nearest seller). `{ item, at: "craft" }`: a tool the profession makes itself (Arclight Spanner, the runed rods); a band or make crafts it before the first recipe that needs it, or the build stops |
| `recipes` | recipe item -> `{ Alliance: [vendors], Horde: [vendors], note? }`: patterns, formulas, schematics, cookbook recipes and manuals vendors sell (checked: each sells it and serves the side; both sides need one) |
| `sections` | One per rank: `{ rank, from, to, level, cost?, teachers: { Alliance, Horde }, route }`. `teachers` are the trainers who teach that rank's recipes: the trainer a player starts with teaches only the first ones (Blacksmithing: up to 50), and a recipe may be taught by fewer trainers than its rank (Mithril Coif: Brikk Keencraft only). A rank from a book: `by: { book, vendors: { Alliance, Horde } }` (`level` is the route's: the data's is Classic's); from a quest: `by: { quest: { Alliance, Horde } }` (`level` is the quest's). A rank only a trainer inside a dungeon teaches: `dungeon: true` (or the dungeon's name), with `outside: { Alliance, Horde }` when someone outside trains it too; `dungeonTip` is the trainer step's heads-up (Annora appears once her room is cleared) |
| band | `{ from, to, recipe, count, mats, keep?, note?, quests?, alternative? }`: craft `count` of `recipe` from `from` to `to`; `mats` is item -> count (checked); `keep` and `note` are its one-line tip (a kept band is done on its count, and when the route also gets its product, Light Leather, on its `to` skill too, #5401); `quests` hand over its plans (their items join the get); `alternative` is another recipe for the same points, kept for reference |
| make | `{ make, count, mats, for }`: parts crafted for a later band (no skill points) |
| fork | `{ fork, ways: [{ name, plans?, why?, route }] }`: from here the route goes one of several ways; a way with `plans` (world drops) is taken when the player buys them at the Auction House, the last way is the one that always works |
| `materials` | item -> its ways in order: `gather` (the gathering guides' areas; a bar: its ore's; areas of one faction only gather for that faction, the other buys), `drop` (farm spots), `disenchant`, `vendor`, `auction`. A material listed here is got; when an earlier band crafted some (Light Leather 1-30), what the bags hold comes off the next gets |
| `vendors`, `smelt`, `colours` | Who sells a vendor good (checked); a bar's smelting extras (Coal for Steel, from a Mining skill); a recipe's grey where recordings show the client table is wrong, with the evidence |
| `npcMaps` | NPC -> map: a pinned seller who stands where two zone maps overlap (Werg Thickblade at the Tirisfal Glades border) is pinned on the map of the zone it is in (checked: a spawn of it is on that map) |
| `taught` | Recipes the data marks as from an item that trainers teach (Enchant Boots - Minor Stamina): learned from the section's teachers |
| disenchant band | `{ disenchant: true, from, to, skip? }` (Enchanting): disenchanting the green items in the bags first, since each gives a point below 20 and fewer up to 60; the crafts after it carry on from wherever it leaves the skill. `skip` words the way out for a player with no greens |
| `ways` | The route's choice of ways, asked before its first section (Cooking: "Cook what you kill while leveling" or "Fish / Auction House"): `{ title, note?, options: [{ way, label, gives, item?, intro? }] }`, a `way` goal per option (its label, its icon item, `gives` the line under it, at most 40 characters, no colon or parenthesis) and the note once. Every section's route is then a fork whose ways name an option each (`way`): its steps carry `when way <key>` (docs/GUIDE_FORMAT.md, "Ways"); ranks and their books and quests come before the fork, every way's. `intro` heads a paired guide down that way (pairs.js `way`) |
| band `only` | A band for some characters only: a starting area's races (`"Undead"`, `"Human,Dwarf,Gnome,Orc,Troll,Tauren,Skyborne"`) or a faction (`"Horde"`); its gets, recipe buys, station and craft carry the `only` (a seller of the other faction is left out), and bands of other characters stand beside it in the same sections. A recipe item needs vendors only for the sides whose bands craft it. Vendor goods of every character's bands are bought with each set's where the sets cover every race |

The steps, one action each, each answering on its own what to do, where (a place the arrow and the map
pin lead to, or any station with the nearest pinned), how many, and what finishes it:

- **Learn <Profession>** (`train`), then **Buy a <tool>** (`buy … nearest`).
- **Get N <material>**: one material, its ways as the window's choice rows; sized to the crafts up to the
  next trainer visit (bands of one material that only a recipe visit separates share it). A fork way's
  steps and every band have their own section, so a get's count is what the bags must hold.
- **Buy N <vendor good>**: a section list's vendor goods at one stop, before its first craft; then in each later
  group's section the goods of that group's crafts again, `when !has <item> xN` (that group's need): a player
  who bought up front still holds them and passes it, one who joined past the first section (the engine passes a
  section once the skill is past its end) is told to buy them there.
- **Train <Rank> <Profession>** after the first gets of its section (one trip trains it and learns the
  first recipe), with the rank's level gate as a goal of the step (`level N`: the data's Journeyman 10, Expert 20,
  Artisan 35, or the route's where higher), so the step holds and says so until then; **Learn <recipe>** (`learn
  <spell> npc <the section's teachers>`, or from plans in the bags).
  On that visit the player also learns every recipe a later band of the rank uses that the skill already
  allows (outside forks), so no recipe takes a second trip that the first could have taught.
- A rank from a book: the section's recipes the trainers already teach at its start first (**Learn** on the
  trainer visit before the trip), **Buy <book> · <vendor>**, then **Read <book>** (`train <Profession> <Rank>`;
  it carries `label read-<rank>-<profession>`, and each Buy step `when !done` of it, so a character who knows the
  rank already is not sent to buy the book, #4969)
  and, on the same visit, the section's patterns the book's sellers also sell; from a
  quest: **Get N <item>** for each item the quest asks, the feeder each side's trainer hands out (**Accept** and
  **Hand in** it: the data shows the quest only after it), then **Accept**, **Complete** (an event or kill
  objective; `by.tip` is its heads-up) and **Hand in** the quest; inside a dungeon: **Go to <dungeon>** (its
  busiest entrance) and **Train <Rank> <Profession> · <trainer>** with a grouping heads-up, or, when someone
  outside trains it, **Train <Rank> <Profession> · <outside trainer>** per side.
- **Buy <Pattern: X> · <vendor>** (`buy <item> x1 npc <id>`, or `nearest` over several; one step per side
  where the sides' vendors differ; `when !knows <spell>`) on the trip before the band that needs it, then
  **Use <Pattern: X>** (`use <item>`, the guide window's item button; the step holds `when !knows <spell>`, so
  it passes once the recipe is known). Every recipe from an item (plans, patterns, formulas, manuals) is used
  this way. A recipe first learned in an earlier section is learned or used again in each later section that
  crafts it, for a player who starts there; that step too holds `when !knows <spell>`, so a player who knows
  the recipe never sees it. A recipe vendors sell whose Use (a repeat, or the first after a book seller's
  visit) is in a later section than its last Buy is bought again first, in that section, held the same way.
- **Go to an anvil** (`goto … nearest` over the stations of the recipe's spell focus, `stations.json`, in
  towns with a trainer or tool seller), before a craft that needs one unless the step before was a craft
  there; the engine finishes it on arrival at any of them. A cooking fire's step is also finished by placing a
  Basic Campfire Kit (`use 279981 either` beside the fires, each `either`).
- **Disenchant green items until N**, one way of three (each `either`): **Disenchant greens you have** (`skill …
  "Disenchant greens you have"`, a note: from quests and mobs), **Buy cheap greens at the Auction House (level
  5-15)** (a `task`), or the band's `skip` ("Skip: the bracer enchants next get you to 20", a `task`).
- **Craft N <recipe> until <skill>**; **Craft N <part>** for parts, and for a tool the profession makes.
- **Buy <plans> at the Auction House** (`auction … either` beside a "none listed" task; plans two ways share
  are bought once), **Hand in <quest>**. A fork way holds while all its plans are known (or, learned later,
  in the bags) and no earlier way does; a way whose plans are a subset of an earlier way's (Radiant Boots
  without the Radiant Leggings) comes after it.
- **Choose your specialisation** (`specs`, Blacksmithing, Engineering and Leatherworking): one step where the
  route's skill first reaches the choice's `at`, between the route's groups and never inside a fork way: a
  `spec` goal per option and side (its `gives` as the row's line, its first giver as `npc`), a `task` for not
  choosing yet (`skip`), and the choice's `note` once (how lasting the pick is); it carries `when !knows` of
  every option, so a character with a specialisation never sees it. A choice with `requires` (the weapon
  masters) comes only for that specialisation. Each option's `steps` come where the skill reaches their `at`
  (the choice's by default), every one `when spec <its spell>` and `when !knows <its spell>`: **Accept**,
  **Get N <item>** (`get`, its `ways` or the route's
  `materials`), **Learn**/**Use <plans>**/**Buy <plans>** and **Craft N <item>** (`make`, `learn` trainer, item
  or quest; `!has` the items, so a player who kept them passes), **Use <item>** for a quest's item (`use`),
  **Complete**, **Hand in**, **Reach level N**. `unless` [item, count] passes an entry for a player who holds
  them, `when` adds conditions, `only` keeps it to a side. The build checks every quest, NPC and item, the
  option's spells against the format's list, and that every craft's reagents and every hand-in's items were
  got or made by the option's steps before it, per side. For pairs.js each run of an option's steps is a way
  of its own (`spec<N>:<option>`): the gathering for it is reported apart.

Tips are at most one short line of why or a heads-up (55 characters, one line of the window at its default
width: `TIP_MAX` in `tools/lib/professions/tips.js`; "Any bracer you wear or carry takes them all"), never an
instruction: an action is a step or a goal, and no sentence of a tip opens with one ("Loot each beast, then skin
it"). A tip never counts crafts: the window's craft row counts them live from the skill now. A choice row's
label is the action, with no parenthesis or colon, and its line under it the one fact ("Buy cheap greens" /
"Auction House · item level 5-15"). Costs and totals go in the header.

## Gathering route files

A gathering profession's route (`"kind": "gathering"` in its route file) says what a first-timer does, in
order; its bands are zones and areas, not recipes. `gathering/steps.js` writes the guide. The gathering areas
are the gathering planner's (`build.js` plan over `areas.js`: per band, the subzones and stretches of open
ground with the most nodes up per yard of a sweep at a safe level, the same areas the paired guides and the
crafting guides' Get steps use); a zone the route names adds its areas built the same way, or is reported by
the build (`note: … has no safe area`) when none is safe. Fishing keeps its rounds of stands (`loop` lines).

| Field | What it holds |
|---|---|
| `profession`, `kind`, `intro` | The profession, `"gathering"`, the header's paragraphs; `title`, `levels`, `zone`, `class` where no spec gives them |
| `starter` | `{ quest, item }`: a starting-area quest whose reward choice teaches the profession (checked) |
| `tools` | `{ item, vendors }`: the tool and the sellers by its trainers (checked: they sell it and serve the side) |
| `levelCap` | The skill stops at this many times the character level (Lockpicking: 5); a level step comes first where a target asks it |
| `sections` | `{ from, to, steps }`; each step is one of the entries below |

| Entry | Step |
|---|---|
| `{ train: <Rank> }` | **Learn <Profession>** / **Train <Rank> <Profession>** (checked against the rank's skill; the rank sets the cap the next targets must stay under), with the rank's level gate from the data as a `level` goal of the step (Fishing's 10, 20, 35; a book's read step and Nat Pagle's train step too) |
| `{ learn: <spell> }` | **Learn <recipe>** on the same trainer visit; the build fails when a recipe that gives points was learnable on that visit and is missing, or when one is learned on a later visit than it could have been |
| `{ tool: <item> }`, `{ buy: <item>, count }` | **Buy a <tool>** / **Buy N <item>** (`buy … nearest`) |
| `{ track: <spell>, name }` | **Turn on <tracking>** (`cast`) |
| `{ get: <ore>, count, rank }` | **Get N <ore>**: `collect … gather` on the areas that give it, and `auction` |
| `{ smelt: <spell>, count, to, row? }` | **Go to a forge** (once before a run of smelts) and **Smelt N <bars>** (`row`: what to keep, "keep 70 for Bronze"); the ore must be in the bags from a get before it |
| `{ gather: N, zones?, mobs?, title?, how? }` | **Mine / Gather / Skin … until N** (`skill` on the areas of the planner's band ending at N; `zones` per side add areas, `mobs` per zone puts Skinning areas on those beasts). The row names every kind the areas still gather (rare ones aside), or for Skinning the beasts' levels; the build fails on a tip that names a herb or ore the row leaves out, or gives beast levels. Skinning areas take only creatures the world database lets a player skin (`skinnable.json`, `profession gathering skinnable`: type Beast, or skinning loot; #4504). Fishing: **Fish … until N** on the rounds of the named waters (`fish-rounds.js`), with the band's `level` (never under the zone's own) and `how` as a note line |
| `{ lure: <item> }` | **Buy N <lures>**: enough for the next fishing step's catches below its waters' no-getaway skill |
| `{ equip: <item> }`, `{ use: <item> }`, `{ level: N }` | **Equip the <item>**, a use (a lure: no step, a `use <lure> optional lure` row on the section's fishing steps), **Reach level N** |
| `{ book: <item>, row? }` | **Buy <book> · <row>** and **Read <book>**, the rank the book teaches (professions.json rank `book`); the Buy step holds `when !done` of the Read step's label, so a character who knows the rank passes it (#4969) |
| `{ pagle: true, where }` | Artisan Fishing: the fishing trainer's quest, Nat Pagle's, a step per fish, the hand-in and the rank |
| `{ spell, name, minLevel }` | **Learn <class spell>** at the class trainer, skipped once known (Pick Lock) |
| `{ pick: N, at: [{ object, map, boxes, place, only?, tip? }] }` | **Pick the <boxes> until N · <place>** at the boxes' spawns on that map; one step per side where the sides' boxes differ |

## Gathering route files

A gathering profession's route (`"kind": "gathering"` in its route file) says what a first-timer does, in
order; its bands are zones and areas, not recipes. `gathering/steps.js` writes the guide. The gathering areas
are the gathering planner's (`build.js` plan over `areas.js`: per band, the subzones and stretches of open
ground with the most nodes up per yard of a sweep at a safe level, the same areas the paired guides and the
crafting guides' Get steps use); a zone the route names adds its areas built the same way, or is reported by
the build (`note: … has no safe area`) when none is safe. Fishing's waters are its own (`gathering/fish-waters.js`,
below).

| Field | What it holds |
|---|---|
| `profession`, `kind`, `intro` | The profession, `"gathering"`, the header's paragraphs; `title`, `levels`, `zone`, `class` where no spec gives them |
| `starter` | `{ quest, item }`: a starting-area quest whose reward choice teaches the profession (checked) |
| `tools` | `{ item, vendors }`: the tool and the sellers by its trainers (checked: they sell it and serve the side) |
| `levelCap` | The skill stops at this many times the character level (Lockpicking: 5); a level step comes first where a target asks it |
| `sections` | `{ from, to, steps }`; each step is one of the entries below |

| Entry | Step |
|---|---|
| `{ train: <Rank> }` | **Learn <Profession>** / **Train <Rank> <Profession>** (checked against the rank's skill; the rank sets the cap the next targets must stay under) |
| `{ learn: <spell> }` | **Learn <recipe>** on the same trainer visit; the build fails when a recipe that gives points was learnable on that visit and is missing, or when one is learned on a later visit than it could have been |
| `{ tool: <item> }`, `{ buy: <item>, count }` | **Buy a <tool>** / **Buy N <item>** (`buy … nearest`) |
| `{ track: <spell>, name }` | **Turn on <tracking>** (`cast`) |
| `{ get: <ore>, count, rank }` | **Get N <ore>**: `collect … gather` on the areas that give it, and `auction` |
| `{ smelt: <spell>, count, to, row? }` | **Go to a forge** (once before a run of smelts) and **Smelt N <bars>** (`row`: what to keep, "keep 70 for Bronze"); the ore must be in the bags from a get before it |
| `{ gather: N, zones?, mobs?, title?, how? }` | **Mine / Pick / Skin … until N** (`skill` on the areas of the planner's band ending at N; `zones` per side add areas, `mobs` per zone puts Skinning areas on those beasts). The row names every kind the areas still gather (rare ones aside), or for Skinning the beasts' levels; the build fails on a tip that names a herb or ore the row leaves out, or gives beast levels. Skinning areas take only creatures the world database lets a player skin (`skinnable.json`, `profession gathering skinnable`: type Beast, or skinning loot; #4504). Fishing (`gather: N, waters: { minFull, maxFull, maxLevel }, how?`): **Fish lakes and coasts until N** on every water of each side (`fish-waters.js`) whose no-getaway skill lies in `minFull`-`maxFull` and that is safe by `maxLevel`; each water's `skill` is that skill less the lure the section put on the pole, and the build fails on a water that would open only at N or later, or a side with none |
| `{ lure: <item> }` | **Buy N <lures>**: one for every ten minutes of the section's fishing step (its catches); the build fails on a lure the skill cannot use yet |
| `{ equip: <item> }`, `{ use: <item> }`, `{ level: N }` | **Equip the <item>**, a use (a lure: no step of its own; its bonus counts in the section's waters' `skill`, and each fishing step after it carries `use <lure> optional lure`, a row the window shows only at the step's waters while the pole wears none, so a ten-minute lure is never put on before the trip), **Reach level N** |
| `{ book: <item>, row? }` | **Buy <book> · <row>** and **Read <book>**, the rank the book teaches (professions.json rank `book`); the Buy step holds `when !done` of the Read step's label, so a character who knows the rank passes it (#4969) |
| `{ pagle: true }` | Artisan Fishing (`fishing.js` artisanSteps): the fishing trainer's quest while the data makes it Nat Pagle's prerequisite, his quest, **Fish a <fish> · <zone>** at the waters of each fish's fishing location (where the water loses fish at 225, **Buy 2 Bright Baubles** before it and a Bright Bauble lure row on it), the hand-in and the rank |
| `{ spell, name, minLevel }` | **Learn <class spell>** at the class trainer, skipped once known (Pick Lock) |
| `{ pick: N, at: [{ object, map, boxes, place, only?, tip? }] }` | **Pick the <boxes> until N · <place>** at the boxes' spawns on that map; one step per side where the sides' boxes differ |

## Profession guide rules

1. **Every material has a Get it way.** In a crafting guide a material the Auction House sells is written both
   ways (a `collect … gather` and an `auction`), so the get step offers both (docs/GUIDE_FORMAT.md,
   "Materials"). A gathering guide never offers to buy what its own profession gathers, nor a paired guide what
   its gathering profession gathers: those are `collect … gather` with areas and no `auction`, so the Shopping
   list holds only what is really bought (a pick, a knife, lures, thread). Every step that casts a spell says
   where it is in its row ("· Professions tab (K by default)", Pick Lock "· Spellbook (P by default)":
   describe.js `withSpellWhere`, which every profession generator's text passes through).
   A mob drop is a `collect … nearest` farm the engine picks by travel plus the time to
   finish there at the player's level, never among mobs two or more levels above, picked again on a zone
   or level change. A long farm reads as what it is ("most of it drops as you level 15-30, or the Auction
   House"), never as thousands of kills.
2. **Areas.** A gathering area's `lvl` is the least level safe in it (no creature that can reach most of
   its ground more than a level above the player, no elite and no town of the other faction in it): never a
   placeholder ("lvl 2" among level 15-55 creatures, "lvl 9999"). A step offers each zone's best few areas
   (and its lowest-level one), named after their subzone; the window lists those for the player's level and
   zones are ranked by what stands up at once at a level the band allows (a zone with three times the
   Mithril beats a nearer, thinner one).
   **Fishing waters** (`fish-waters.js`): the subzones and shores where players' recorded catches
   (`fishing-waters.json` stands, three people or more) and the zone's fishing pools are, grouped by areas.js
   as areas are (named after their subzone, `near` for open shore), each at the least level safe at it. A
   water-named subzone the stands and pools give no water of its own (a river no map overlay draws: the
   Falfarren River) is one where the client put players in it (`fishing-waters.json` tracks, from the
   Recorder's zone records, two people or more, AreaTable names only), with the stands and pools along it;
   its "you're here" is the client's subzone text. Open shore is named after a subzone only within 150 yards
   of it (the engine's reach), else after the nearest water-named subzone or box that close, else the zone. A
   water's `skill` is the rank from which it loses no fish (the server's base skill + 95; a subzone's own base
   where the server has one: Jaguero Isle, Jademir Lake, Azshara's coves), less the lure the guide has the
   player put on the pole; the engine offers it only from that rank. Its `nodes` are the pools with a spawn
   inside its outline (their markers). The gathering areas' outline rule holds for waters too: a water with a
   pool spawn inside (else a corner drawn halfway in) by an elite or the other faction's town goes, and its
   level is what all but a fifth of them ask.
   Every water names its fishing stands (`stands <x,y> …`): walkable land at its edge with water within cast
   range, where the arrow leads and where "you're here" holds (within 20 yards of one). They come from the
   walking grid (shores.js: land cells with no water next to them and water within 12 yards, round every
   recorded stand, pool and track point, one per 20 yards), and from the recorded stands the grid agrees
   with: one the grid puts on the water (a dock it leaves out) moves to the nearest shore point within 30
   yards, else goes. A water with no stand within 40 yards of its points (pools far out at sea) is not
   offered. Outside, the arrow leads to the stand the travel planner reaches first of the four nearest; the
   water's minutes are that stand's cost.
   A zone with no base skill in the server data (Riverglades) is not offered; Zephras Isle is fished
   as the other starting areas (25, assumed).
3. **Material maths.** Intermediates made for points are counted once and used later (bolts, bars, cured
   hides, powders: plan.js `later`). Gathered and dropped materials are counted for 9 players in 10;
   bought goods at the expected crafts. A stretch asking for more than 300 of one material is a flag:
   the cheaper path wins. Recipe colours come from the client's tables; a recipe choice that players'
   recordings contradict (what they actually crafted at that skill) is looked at again.
4. **Trainers.** One trainer per side for each bracket of a rank few trainers teach, no city hopping; an
   intermediate's recipe is learned on the visit before its material first appears (Bolt of Silk Cloth
   with the shirts at 104). Every pinned trainer or vendor serves that side and teaches or sells the
   thing; a new Forever trainer is added only where recordings show players training there.
5. **Honest forks.** Where one way cannot finish (Blacksmithing at 250: the plans from Magnus Frostwake or
   the Auction House; Tailoring past 265), the route forks with a `when` per path, and each path reaches
   300 or its last step says what is left and why.
6. **Specialisations at the skill the data asks** (Armorsmith/Weaponsmith, Gnomish/Goblin,
   Dragonscale/Elemental/Tribal at 225), and the cheapest start the data allows (Light Leather from
   Ruined Leather Scraps for Leatherworking 1-20).
7. **Gathering and crafting blend** (the paired guides): the arrow rests in the area while gathering (a
   gathering step's areas are its one target); a gathering step holds until the next crafting stretch's
   materials are in the bags; a crafting step comes only after the steps that supply its materials (or
   the player chose to buy them); level gates are asked once.
8. **Why lines.** Every Get it and gathering step leads with its count and what it is for ("57 Wool Cloth
   for Tailoring 75-150: 40 Woolen Capes"); a paired step adds what the gathering on the way already gave
   ("from your skinning on the way: 40 of 60").
9. **The guide window.** Profession guides are `kind profession` (no XP or pace, no hand-in rows); a
   paired guide names both skills in `skills` (gathering first) for two skill bars; a step gated on a
   level says so ("step 31 needs level 35 (Artisan …)").
10. **Audit before shipping.** The audit's band and area checks and the guard tests run on every
    profession guide, the paired ones included: no MUST finding, lint clean, the playtest of both factions
    without a stuck step.

## The paired guides (pairs.js)

The core rule: each crafting stretch is one cycle. A gathering step sized to the next crafting batch
(which also raises the gathering skill), then that batch crafted from what was just gathered, and both
professions' ranks trained on one visit when both are due.

- **Sources.** The crafting side is the crafting guide's draft (its plan, steps, trainers, forks and counts),
  the gathering side the gathering guide's plan (bands and areas). Nothing is re-planned: a fix to either
  single guide reaches the pair on the next build.
- **Sizing.** For each crafting stretch the materials the gathering side gives (herbs; leather; ore and
  stone, bars counted as the ore they are smelted from) are what the stretch asks for, less what earlier
  gathering left in the bags. How far the gathering skill rises on them is the gathering guide's own
  numbers: skill-ups per node in the band's areas and what players' recorded gathers gave per node.
- **Steps.** A gathering step's area target is the stretch's main material (`collect … gather` with `yield`
  areas of the band the skill is in); the other materials are bag counts (`anywhere`), each with its
  `auction`. When the next stretch needs a tier the skill cannot gather yet, catch-up steps (a `skill`
  goal on the gathering guide's areas) come first; a floor step guards each change of band. Counts are
  cumulative within a crafting section, as the engine's section counts expect. The gathering skill
  reaches 300 before the last crafting stretch (a section the crafting skill has passed is done).
- **Trainers.** A gathering rank or smelt that falls due is trained at the next crafting trainer visit
  (one trip); otherwise it gets its own step where the gathering guide trains it. Those steps are on the
  visit's fork way, never under the crafting step's own gate: a player who knows the recipe already still
  sees the rank trained (#5848). The smelts a bar needs are learned before the stretch that smelts it.
  A bar is two actions: **Mine N <ore>** (its loops, or the ore bought), then **Go to a forge** and
  **Smelt N <bars>**, one smelt a step (Copper and Tin before Bronze). A skill-only step names what its
  loops are worked for: **Mine Copper until Mining 50**.
- **Tailoring + Enchanting** flows the other way: both guides are built from their route files and kept as
  their steps are; each rank bracket runs Tailoring's steps, then Enchanting's. Learn Enchanting comes with
  Learn Tailoring, an Enchanting rank with the Tailoring rank of the same bracket (one trip; Annora's keeps its
  own), Enchanting's disenchanting step stays after its rod, and Tailoring's last fork comes after
  Enchanting 225-300 (a way may stop short of 300). Each Enchanting get of a dust or essence says how much the
  bracket's own Tailoring greens give when disenchanted (`data/disenchant.json`: the client's disenchant bands
  with the server's loot; `tailoring-item-levels.json`: the client's item levels); the rest is looted or bought.
- **Skinning + Cooking** is the Cooking guide's meat way (its route's `ways`, pairs.js `way`: each fork gives that way's
  bands, no choice asked) blended with the Skinning track. The beasts' meat is what the track gives besides their skins:
  per area, each beast's drop chance of each of the route's `drop` materials (items.json), added to the area's yield
  and the band's rate (pairs.js `addDrops`), so a stretch's meat is gathered in the Skinning areas whose beasts drop
  it, raising Skinning on the way ("Skin beasts for 55 Chunks of Boar Meat"). A meat no Skinning area gives to every
  side the stretch is for (Westfall's coyotes) keeps the Cooking guide's get (its farm and the Auction House). Each
  band group's `only` is a variant, as Fishing + Cooking's starting areas are.
- **Fishing + Cooking** (`pair-fishing.js`) is blended the same way. Its track is the Fishing bands
  (`gathering/fish-rounds.js`): per band and faction, the planned water (the band's zone's water that gives
  most of its fish) and every water of the side that gives the fish the band cooks, safe by the band's level and
  losing no fish from its start with the lure it puts on the pole (fish-waters.js, as above). Its draft is each band's `cook` stretches (per stretch the first of its recipes whose fish
  the band's water gives or the bags hold: Brilliant Smallfish or Slitherskin Mackerel to 50 in the starting
  areas, Longjaw Mud Snapper to 100 in the capitals to Fishing 130, Bristle Whisker Catfish to 175 on catfish
  water to 205, Mithril Headed Trout to 225 on trout water after Nat Pagle, then in Feralas to 300 the kept
  trout to 250, Filet of Redgill to 285 and Nightfin Soup), cut into the Cooking ranks' sections; where the
  starting areas' fish differ, each group's stretches are a variant (`variant <only>`: the same state for
  each, the least of what they leave after). Fishing's ranks are their own steps (Journeyman at a trainer
  from level 10, Expert from its book, Artisan from Nat Pagle). It has no skill floor steps between bands. Its
  steps are one action each like a routed pair's: **Buy N <lure>**, **Fish N <fish>**, **Buy <Recipe: X>**, **Use
  <Recipe: X>** (both held while the recipe is unknown), **Buy N <spice>**, **Go to a cooking fire** (or a Basic
  Campfire Kit), **Cook N <dish> until Cooking M**.
- **Header.** `kind profession` and `skills <Gathering>, <Crafting>`; a paired guide's sections alternate
  between its two skills, each rising in order (lint checks each profession's order on its own).
- **The Materials way.** A material a paired guide gathers itself (`collect … gather` beside an
  `auction`) is gathered by default whenever the character has the gathering skill, even past its levels or
  for a long farm: the guide is there to level that skill too. The player's pick (Buy) on the step still buys it.
