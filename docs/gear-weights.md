# Gear advice: the stat weights

Gear advice scores an item by adding up its stats, each times a weight: how
many points of the spec's main stat one point (or 1%) of that stat is worth to
a character of that spec at that level. This page says where the weights come
from, which game formulas make the ones Polestar works out itself, and gives
every spec's weights at levels 10 to 60.

```mermaid
flowchart LR
  q{"Forever Leveling BiS installed,<br/>its setting on,<br/>Stat weights on Automatic?"}
  q -- "its API version 2" --> v2["its gains, scores, weights<br/>and the spec it scores for<br/>(Scored by Forever Leveling BiS)"]
  q -- "its API version 1" --> v1["its bag arrows;<br/>the rest Polestar's own"]
  q -- no --> own["Polestar's own weights"]
  v1 --> own
  own --> band["the level band<br/>(Weights.lua, SpecData.lua)"] --> formula["formula weights<br/>at your level"] --> md["Mental Dexterity<br/>ranks"] --> adj["your Adjust weights"]
```

## With Forever Leveling BiS installed

Gear scores from Forever Leveling BiS by Timearc when it is installed, through
its public API. Polestar copies nothing of it: it asks the copy the player
runs (`ForeverLevelingBiS_API`, `addon/Polestar/Gear/FLB.lua`; the API's
reference: <https://github.com/thunder426/ForeverLevelingBiS-API>), while
Settings > Questing > Rewards & gear > Use Forever Leveling BiS when installed
is on (the default) and Stat weights is Automatic. What it takes, by the API's
`version` (none means 1):

| Its API | What gear advice takes from it |
|---|---|
| version 1 (Forever Leveling BiS 1.2.1 to 1.2.8) | The upgrade arrows in your bags: its own bag arrow's answer (IsUpgrade), its "no" included (it says no while its Bag upgrades switch is off). Its OnChanged tells Polestar when to look again. Tooltips, reward picks and the rest stay Polestar's own. |
| version 2 (1.2.9 and later) | Its gain (GetGain: is this an upgrade for me now, over what is worn) as the upgrade amount on tooltips, the bag arrows, the reward panel and reward picks; its score (ScoreItem) for ranking reward choices and wherever Polestar needs an item's whole score; its weights (GetWeights) wherever Gear weighs stats itself (pairing a one-hander with a bag shield against a worn two-hander, say); the spec it scores for (GetSpec: the one picked in it, else its class's first) as Automatic's spec. The line under the advice says "Scored by Forever Leveling BiS (Arms)". |

- **Its gain is in its score points**, the green or red number its own
  tooltip shows, so Polestar's tooltip shows it the same way, with its share
  of the score of the worn piece it measures against: "+6.1 (+8%) upgrade".
  That piece is the one where its own scores (ScoreItem of the item, less
  that of what it takes the place of) give the gain, so for rings, trinkets
  and one-handers it is the ring or trinket it would replace and the hand it
  measured, whatever Polestar's own weights would pick. With an empty slot,
  a worn piece it gives no score (or 0), or no piece its scores agree with,
  there is no share: "+6.1 upgrade", "+3.0 upgrade (empty slot)". Under 0.05
  a gain reads 0.0 at one decimal, so "same as equipped". The reward panel
  and the equip messages give the share in percent.
- **No gain** (it gives none for an item that cannot be worn now, is not gear,
  or is lighter armor while its Armor type is Class type): no line and no
  arrow, except an item for a later level, which gets its score against the
  worn gear's, for "upgrade at level 40".
- **Still loading** (its second answer true, for the item or the worn gear):
  no line, no arrow and no reward pick yet, rather than Polestar's own for a
  moment; asked again when it says its answers changed, or when the item's
  data arrives.
- **Item links** are passed wherever there is one, so a random suffix
  counts; an item known only by its ID (a quest's reward list) is asked by ID.
- **Its weights** use its short stat names (`str`, `atkpwr`, `critPct`, ...):
  a missing one is 0; crit and hit per 1% count as spell crit and spell hit
  for casters and healers, as crit and hit for the rest; spell power splits
  into damage and healing; expertise per rating point becomes per 1%. Feral
  attack power, bonus armor and its weapon speed weights have no place in
  Polestar's scoring, and its spell penetration weight is not taken over
  (Polestar's `spellPen` is the player's own, #4301): they are left aside. They are asked for
  its spec and weapon setup (only Enhancement's differ by setup).
- **Its Bear and melee Survival** are Polestar's Feral and Survival, and keep
  their own names in "Scored by Forever Leveling BiS (Bear)".
- **Values it adds later** (a spec, a weapon setup, a stat, a weights source)
  are left aside: a spec Polestar does not know leaves Automatic's own pick,
  an unknown weapon setup its default weights.
- A spec or custom weights chosen in Polestar's Stat weights, or the setting
  off, keep Polestar's own advice.
- Your Adjust weights and Mental Dexterity's ranks change Polestar's own
  weights only; Forever Leveling BiS's answers are used as it gives them.
- Every call is guarded: an API that errors, is missing a function or answers
  with a value of another kind (not a number, not finite) leaves Polestar's
  own answer for that item. `/polestar gear spec` says what of it gear advice
  uses.

## Polestar's own weights

- **The authored table** (`addon/Polestar/Gear/Weights.lua`, `Gear.WEIGHTS`):
  fallback table per spec (including `DRUID.feral_tank` for Feral (Bear)),
  used only if a spec has no level band. Its header says how each kind of
  weight was set.
- **The level bands and weight modes** (`addon/Polestar/Gear/SpecData.lua`):
  simulated for WoW: Forever (build 1.60.1.71309, through the 9 December 2026
  hotfixes) with PoleSim (`polesim.petllama.com`) across all 28 specs
  (including **Feral (Bear)** for Druids) and all six level bands (`upTo` 19,
  29, 39, 49, 59, 60). Players choose their mode in Settings > Questing >
  Rewards & gear > Gear advice > **Weight mode** (`gear.mode.<CLASS>`):
  - **Dungeon** (default, `Gear.WEIGHT_BANDS`): 5-man Dungeon DPS for the 20
    DPS specs, Dungeon Tank for Protection Warrior, Protection Paladin, and
    Feral (Bear) Druid (with empirical dungeon spell-damage shares calibrated
    from player combat recordings), and Dungeon Healing for the 5 healer specs.
  - **Questing** (`Gear.QUESTING_BANDS`): solo levelling bands for all 28
    specs.
  - **Healing** (`Gear.HEALING_BANDS`, available to Druids, Paladins, Priests,
    and Shamans): 5-man dungeon-healing bands for off-spec healers (primary
    healers alias their Dungeon Healing bands).
  - For Hunters, PoleSim measures melee and ranged attack power separately.
    An item's **Attack Power** grants both, so its weight is their sum.
    **Ranged Attack Power** uses only the ranged weight.
- **The formula weights** (below), worked out for the band in use at your
  level (Health and Mana only — Polestar no longer auto-injects synthetic
  Haste, Expertise, or Armor Penetration weights onto built-in specs; imported
  Pawn scales with those ratings still score items normally).
- **Mental Dexterity**, for the ranks you have on non-Forever bands (below;
  PoleSim Forever bands already simulate class talents and set
  `includesTalents = true`).
- **Your Adjust weights** on top (Settings > Questing > Rewards & gear >
  Adjust weights).

`Gear.WeightsFor` then gives a spec with no melee weapon DPS weight a 0.01
one as a tiebreak (a low-level caster still hits with the staff), and Feral
(Cat or Bear) 14 times its attack power weight when a band leaves weapon DPS
out (Forever's forms hit with the weapon's DPS; PoleSim's Feral bands supply
their own simulated weapon DPS weights). An off-hand weapon counts at a
scale's own off-hand weight where it has one (Pawn's OffHandDps), else at
half of the main hand's, its damage penalty.

### The formula weights

Worked out on the band in use, at your level (`Gear.WeightsFor`; marked `*` in
the tables at the end):

| Weight | Formula |
|---|---|
| Health | Stamina's weight / 15 (Forever's 1 December 2026 hotfix: 15 health per Stamina above 20, was 10) |
| Mana | (Intellect's weight - spell crit's weight / Intellect per 1% spell crit at your level) / 15, for the classes with mana |

A formula whose input the spec does not weigh leaves the band's (or the
authored table's) value. Haste, Expertise, and Armor Penetration remain in
`Gear.STAT_KEYS`, `Gear.RATINGS`, and `PawnStats.lua` so imported Pawn scales
and future patches work, but are never auto-injected onto built-in weights.

### Mental Dexterity

Mental Dexterity (Shaman, 3 ranks, talent spell 415140, the Enhancement
column's second row) turns a share of Intellect into attack power. Forever's
hotfix of 12 November 2026 set the share to 33%, 66% and 100% for one, two and
three ranks (it was 50%, 100% and 150%); the client's hotfix data carries it
(talent curve 85272, read with `forge gamedata hotfix`). PoleSim's WoW: Forever
bands simulate class talents directly and set `includesTalents = true`, so
Enhancement's built-in Intellect weight already includes Mental Dexterity. For
bands without `includesTalents` (such as the authored fallback table),
`Gear.TALENT_STATS` adds the share times the attack power weight to Intellect
for the ranks on the talent config the talent frame shows (`/polestar gear
spec` prints what it added).

## The game's formulas behind the weights

What each stat does for a character, from the Forever client's tables (read
with `forge gamedata`), its hotfix data, and Classic's formulas where the
client has no table (as the community TrinityCore server for Forever has them;
its world database gives creature armor).

| Stat | What it gives | Source |
|---|---|---|
| Strength | 2 attack power (Warrior, Paladin, Shaman, Druid), 1 (Hunter, Rogue, casters) | client `ChrClasses` |
| Agility | 1 attack power (Hunter, Rogue; in Cat Form too), 2 ranged attack power (Warrior, Hunter, Rogue); crit and dodge (below); 2 armor | client `ChrClasses`, Cat Form's passive; Classic |
| Attack power | 1 weapon DPS per 14 attack power | Classic |
| Stamina | 15 health per point above 20 (was 10 before Forever's 1 December 2026 hotfix) | client `gametables/hppersta.txt` + 1 Dec 2026 hotfix |
| Intellect | 15 mana per point; spell crit (below) | Classic |
| Spirit | mana per 2-second tick outside the five-second rule: Spirit/4 + 12.5 (Mage, Priest), /5 + 17 (Shaman), /5 + 15 (Druid, Hunter, Paladin, Warlock); health regeneration out of combat | Classic |
| Ratings | per 1%: crit 14, hit 10, haste 10, expertise 10, armor penetration 10, dodge 12, parry 15, block 5; defense 1 per skill point; the same at every level | client `gametables/combatratings.txt` |
| Armor penetration | ignoring 1% of a mob's armor adds about armor/(armor + 400 + 85 x level) % to a physical hit | Classic; creature armor below |

Agility per 1% melee crit, between the class's level 1 and 60 values (dodge:
the same, or twice as much Agility for Rogues and Hunters):

| Class | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Warrior | 6.4 | 9.1 | 11.8 | 14.5 | 17.3 | 20.0 |
| Paladin, Shaman, Druid | 6.9 | 9.6 | 12.2 | 14.8 | 17.4 | 20.0 |
| Rogue | 6.3 | 10.8 | 15.4 | 19.9 | 24.5 | 29.0 |
| Hunter | 11.1 | 19.4 | 27.8 | 36.2 | 44.6 | 53.0 |
| Mage | 14.0 | 15.2 | 16.4 | 17.6 | 18.8 | 20.0 |
| Priest | 12.4 | 13.9 | 15.4 | 16.9 | 18.5 | 20.0 |
| Warlock | 10.2 | 12.1 | 14.1 | 16.1 | 18.0 | 20.0 |

Intellect per 1% spell crit: the level-60 value x (0.2 + 0.8 x (level - 1) / 59):

| Class | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Mage | 19.2 | 27.2 | 35.3 | 43.4 | 51.4 | 59.5 |
| Priest | 19.1 | 27.1 | 35.1 | 43.1 | 51.2 | 59.2 |
| Warlock | 19.5 | 27.7 | 35.9 | 44.2 | 52.4 | 60.6 |
| Druid, Hunter | 19.3 | 27.5 | 35.6 | 43.7 | 51.9 | 60.0 |
| Shaman | 19.2 | 27.2 | 35.3 | 43.4 | 51.4 | 59.5 |
| Paladin | 17.4 | 24.7 | 32.0 | 39.4 | 46.7 | 54.0 |

A same-level melee mob's armor and the share of a physical hit it takes:

| Level | 12 | 22 | 32 | 42 | 52 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Mob armor | 552 | 892 | 1229 | 2193 | 3043 | 3466 |
| Share of a hit | 0.280 | 0.282 | 0.283 | 0.356 | 0.387 | 0.387 |

### What the formulas say about the weights

- **Arms Warrior, attack power and weapon DPS.** Strength gives 2 attack
  power, so attack power is 0.5 Strength; 14 attack power add 1 weapon DPS, so
  weapon DPS is 7 Strength in the authored table (and 6.1–6.8 in the simulated
  leveling and dungeon bands).
- **Arms Warrior, Agility at 60.** 1% crit is 13 Strength in the level 60
  dungeon band and takes 20 Agility, so Agility's crit is worth 0.650 Strength,
  matching the band's 0.650.
- **Frost Mage, Intellect at 60.** The band weighs 1% spell crit at 8.50 (with
  Frost spell power at 1.00 and generic spell power at 1.50), and it takes 59.5
  Intellect, so Intellect's spell crit is worth 0.143 of its 0.720; the
  remaining 0.577 is its 15 mana, so a point of mana is worth 0.038, the
  formula's mana weight.

## Refreshing the weights

- The level bands: simulated with PoleSim (`polesim.petllama.com`) and written into
  `addon/Polestar/Gear/SpecData.lua` (while keeping `Gear.RACIALS` from
  `forge data gear`).
- The formula weights follow the bands by themselves; their game numbers are
  in Weights.lua (`Gear.HEALTH_PER_STA`, `Gear.MANA_PER_INT`, Intellect per
  spell crit, creature armor), to change there when the game's change.
- A talent that turns one stat into another goes in `Gear.TALENT_STATS`.
- The addon tests `gear_weights::*` check every spec's weights at every level
  against the rules above; `gear_flbis::*` check what is taken from Forever
  Leveling BiS, with a stub of its API.

## The weights at levels 10 to 60

Polestar's default **Dungeon** weights (`Gear.WEIGHT_BANDS`), without talents
or Adjust weights: each spec's band for that level, with the formula weights
(`*`). Crit, hit, dodge, parry and block are per 1%; weapon DPS per 1 DPS.
(Questing and off-spec Healing bands live alongside them in
`addon/Polestar/Gear/SpecData.lua`.)

#### Warrior Arms

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.290 | 0.440 | 0.530 | 0.600 | 0.620 | 0.650 |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 |
| Crit (1%) | 1.80 | 4.00 | 5.70 | 8.80 | 11.0 | 13.0 |
| Hit (1%) | 1.90 | 4.10 | 5.60 | 7.10 | 9.90 | 12.0 |
| Melee weapon DPS | 5.20 | 6.40 | 6.40 | 6.90 | 7.00 | 6.60 |

#### Warrior Fury

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.260 | 0.400 | 0.390 | 0.540 | 0.570 | 0.600 |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 |
| Crit (1%) | 1.70 | 3.40 | 4.60 | 7.90 | 9.80 | 11.0 |
| Hit (1%) | 1.90 | 3.70 | 5.60 | 6.10 | 8.40 | 9.00 |
| Melee weapon DPS | 5.30 | 4.50 | 4.40 | 3.50 | 3.40 | 3.30 |

#### Warrior Protection (tank)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.380 | 0.520 | 0.500 | 0.370 | 0.390 | 0.430 |
| Agility | 0.260 | 0.330 | 0.350 | 0.390 | 0.390 | 0.450 |
| Stamina | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Armor | 0.019 | 0.025 | 0.028 | 0.024 | 0.026 | 0.028 |
| Health * | 0.067 | 0.067 | 0.067 | 0.067 | 0.067 | 0.067 |
| Attack power | 0.180 | 0.210 | 0.210 | 0.150 | 0.150 | 0.160 |
| Crit (1%) | 0.630 | 1.00 | 1.50 | 2.10 | 2.80 | 3.50 |
| Hit (1%) | 0.690 | 1.20 | 1.70 | 2.30 | 2.80 | 4.00 |
| Defense | 0.110 | 0.210 | 0.320 | 0.400 | 0.470 | 0.640 |
| Dodge (1%) | 0.950 | 1.60 | 2.10 | 2.70 | 3.30 | 4.30 |
| Parry (1%) | 1.20 | 1.90 | 2.50 | 3.30 | 3.80 | 5.00 |
| Block (1%) | 0.680 | 0.610 | 0.660 | 0.990 | 1.20 | 1.40 |
| Block value | 0.230 | 1.20 | 1.30 | 1.60 | 1.70 | 2.00 |
| Melee weapon DPS | 1.60 | 1.40 | 1.40 | 0.970 | 1.00 | 1.10 |

#### Paladin Holy (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| Intellect | 1.60 | 1.30 | 1.10 | 1.20 | 1.60 | 1.90 |
| Spirit | 0.290 | 0.220 | 0.210 | 0.220 | 0.290 | 0.380 |
| Health * | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 |
| Mana * | 0.102 | 0.082 | 0.068 | 0.070 | 0.091 | 0.108 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.20 | 1.70 | 2.80 | 5.90 | 11.0 | 15.0 |
| Mana per 5s | 1.60 | 1.20 | 1.00 | 1.10 | 1.40 | 1.80 |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |

#### Paladin Protection (tank)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.250 | 0.260 | 0.280 | 0.280 | 0.290 | 0.330 |
| Agility | 0.200 | 0.240 | 0.310 | 0.310 | 0.340 | 0.380 |
| Stamina | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Intellect | – | – | – | – | 0.002 | – |
| Armor | 0.018 | 0.022 | 0.026 | 0.023 | 0.025 | 0.027 |
| Health * | 0.067 | 0.067 | 0.067 | 0.067 | 0.067 | 0.067 |
| Mana * | – | – | – | – | 0.000 | – |
| Attack power | 0.120 | 0.120 | 0.130 | 0.120 | 0.130 | 0.150 |
| Spell power | 0.230 | 0.240 | 0.280 | 0.310 | 0.310 | 0.360 |
| Holy spell damage | 0.230 | 0.240 | 0.280 | 0.310 | 0.310 | 0.360 |
| Crit (1%) | 0.500 | 0.870 | 1.20 | 1.80 | 2.10 | 2.80 |
| Hit (1%) | 0.510 | 0.750 | 0.990 | 1.50 | 2.00 | 2.00 |
| Spell crit (1%) | – | – | – | – | 0.057 | – |
| Defense | 0.100 | 0.180 | 0.290 | 0.330 | 0.420 | 0.620 |
| Dodge (1%) | 0.620 | 1.00 | 1.60 | 2.10 | 2.80 | 3.30 |
| Parry (1%) | 0.820 | 1.40 | 1.90 | 2.70 | 3.40 | 3.90 |
| Block (1%) | 0.190 | 0.290 | 0.440 | 1.20 | 2.00 | 2.40 |
| Block value | 0.096 | 0.360 | 0.540 | 0.730 | 0.810 | 1.00 |
| Melee weapon DPS | 1.70 | 1.80 | 1.80 | 1.80 | 1.80 | 2.00 |

#### Paladin Retribution

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.310 | 0.310 | 0.600 | 0.750 | 0.840 | 0.910 |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | – | – | 0.062 | 0.830 | 0.980 | 1.20 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | – | – | 0.003 | 0.055 | 0.065 | 0.078 |
| Attack power | 0.500 | 0.500 | 0.500 | 0.470 | 0.450 | 0.460 |
| Spell power | 0.940 | 1.20 | 1.20 | 1.40 | 1.40 | 1.60 |
| Holy spell damage | 0.940 | 1.20 | 1.20 | 1.40 | 1.40 | 1.60 |
| Crit (1%) | 2.00 | 3.50 | 7.40 | 12.0 | 16.0 | 20.0 |
| Hit (1%) | 2.00 | 4.80 | 7.10 | 12.0 | 15.0 | 15.0 |
| Spell crit (1%) | – | 0.220 | 0.390 | 0.360 | 0.530 | 1.90 |
| Mana per 5s | – | – | 0.390 | – | – | 0.093 |
| Melee weapon DPS | 5.30 | 7.00 | 7.20 | 6.40 | 6.30 | 6.10 |

#### Hunter Beast Mastery

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | – | – | – | 0.052 | 0.420 | 0.630 |
| Spirit | – | – | – | 0.021 | 0.015 | 0.160 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | – | – | – | 0.003 | 0.028 | 0.042 |
| Attack power | 0.420 | 0.420 | 0.420 | 0.390 | 0.380 | 0.380 |
| Ranged attack power | 0.420 | 0.420 | 0.420 | 0.390 | 0.380 | 0.380 |
| Crit (1%) | 2.00 | 3.30 | 4.50 | 7.70 | 10.0 | 13.0 |
| Hit (1%) | 2.00 | 3.30 | 4.80 | 7.80 | 11.0 | 13.0 |
| Mana per 5s | – | – | – | 0.061 | 0.045 | 0.480 |
| Melee weapon DPS | 0.010 | 0.150 | 0.310 | 0.330 | 0.300 | 0.250 |
| Ranged weapon DPS | 3.70 | 4.00 | 3.90 | 3.00 | 3.20 | 3.00 |

#### Hunter Marksmanship

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | 0.073 | 0.410 | 0.550 | 0.410 | 0.540 | 0.640 |
| Spirit | – | – | 0.070 | – | – | 0.036 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | 0.005 | 0.027 | 0.037 | 0.027 | 0.036 | 0.043 |
| Attack power | 0.410 | 0.410 | 0.410 | 0.390 | 0.390 | 0.390 |
| Ranged attack power | 0.410 | 0.410 | 0.410 | 0.390 | 0.390 | 0.390 |
| Crit (1%) | 2.00 | 3.30 | 5.20 | 8.30 | 10.0 | 12.0 |
| Hit (1%) | 1.90 | 3.40 | 5.10 | 8.60 | 9.10 | 12.0 |
| Mana per 5s | – | – | 0.220 | – | – | 0.190 |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.120 | 0.230 |
| Ranged weapon DPS | 3.40 | 4.00 | 3.80 | 3.20 | 3.40 | 3.20 |

#### Hunter Survival

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | – | – | – | 0.002 | 0.280 | 0.610 |
| Spirit | – | – | – | – | 0.011 | 0.024 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | – | – | – | 0.000 | 0.019 | 0.041 |
| Attack power | 0.420 | 0.420 | 0.420 | 0.350 | 0.350 | 0.350 |
| Ranged attack power | 0.420 | 0.420 | 0.420 | 0.350 | 0.350 | 0.350 |
| Crit (1%) | 2.10 | 3.40 | 4.50 | 5.70 | 7.60 | 9.20 |
| Hit (1%) | 2.00 | 2.10 | 3.00 | 4.00 | 4.00 | 6.00 |
| Mana per 5s | – | – | – | – | 0.180 | 0.810 |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.150 | 0.310 |
| Ranged weapon DPS | 3.30 | 4.00 | 3.90 | 2.90 | 3.00 | 3.00 |

#### Rogue Assassination

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.650 | 0.700 | 0.740 | 0.720 | 0.700 | 0.620 |
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Attack power | 0.640 | 0.690 | 0.770 | 0.680 | 0.670 | 0.640 |
| Crit (1%) | 2.00 | 3.30 | 4.40 | 7.30 | 8.90 | 10.0 |
| Hit (1%) | 1.50 | 3.60 | 5.00 | 6.40 | 8.10 | 9.40 |
| Melee weapon DPS | 6.40 | 6.40 | 6.40 | 4.70 | 4.90 | 4.50 |

#### Rogue Combat

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.670 | 0.700 | 0.720 | 0.690 | 0.630 | 0.680 |
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Attack power | 0.680 | 0.690 | 0.710 | 0.690 | 0.650 | 0.680 |
| Crit (1%) | 2.00 | 3.30 | 4.70 | 6.40 | 8.20 | 10.0 |
| Hit (1%) | 1.80 | 2.80 | 4.00 | 6.20 | 6.40 | 7.90 |
| Melee weapon DPS | 7.10 | 7.90 | 7.30 | 6.20 | 6.10 | 5.90 |

#### Rogue Subtlety

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.660 | 0.720 | 0.740 | 0.760 | 0.730 | 0.740 |
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Attack power | 0.670 | 0.710 | 0.740 | 0.750 | 0.740 | 0.740 |
| Crit (1%) | 2.10 | 3.40 | 4.20 | 5.80 | 7.20 | 9.30 |
| Hit (1%) | 1.90 | 3.30 | 3.60 | 5.50 | 6.10 | 7.70 |
| Melee weapon DPS | 6.60 | 6.80 | 7.00 | 7.60 | 7.80 | 7.80 |

#### Priest Discipline

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| Intellect | 1.80 | 2.20 | 2.50 | 2.50 | 2.70 | 3.40 |
| Spirit | 0.200 | 0.520 | 0.810 | 0.840 | 0.930 | 1.20 |
| Health * | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 |
| Mana * | 0.116 | 0.140 | 0.159 | 0.160 | 0.177 | 0.220 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.20 | 2.60 | 4.20 | 4.60 | 2.30 | 5.90 |
| Mana per 5s | 1.70 | 2.00 | 2.10 | 2.20 | 2.40 | 3.00 |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |

#### Priest Holy (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| Intellect | 1.80 | 2.30 | 2.80 | 2.00 | 2.30 | 1.90 |
| Spirit | 0.200 | 0.410 | 0.520 | 0.560 | 0.870 | 0.950 |
| Health * | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 |
| Mana * | 0.116 | 0.148 | 0.178 | 0.127 | 0.146 | 0.122 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.20 | 2.30 | 4.40 | 3.90 | 5.90 | 4.10 |
| Mana per 5s | 1.70 | 2.20 | 2.70 | 1.90 | 2.20 | 1.80 |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |

#### Priest Shadow

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | 0.170 | 0.070 | 0.074 | 0.099 | 0.100 | 0.130 |
| Spirit | 0.005 | – | – | – | – | – |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | 0.008 | 0.001 | 0.001 | 0.000 | 0.000 | 0.000 |
| Spell power | 2.10 | 1.20 | 1.00 | 1.00 | 1.00 | 1.00 |
| Shadow spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.870 | 1.40 | 2.20 | 4.40 | 5.40 | 7.30 |
| Spell hit (1%) | 1.90 | 1.80 | 2.60 | 0.640 | – | – |
| Mana per 5s | 0.370 | – | – | – | – | – |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 2.20 | 5.00 | 5.10 | – | – | – |

#### Shaman Elemental

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.260 | 0.190 | 0.036 | 0.032 | 0.019 | 0.015 |
| Agility | 0.069 | 0.057 | 0.011 | 0.005 | 0.007 | – |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | 0.150 | 0.500 | 0.210 | 0.250 | 0.210 | 0.150 |
| Spirit | – | 0.035 | – | – | 0.040 | – |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | 0.007 | 0.031 | 0.011 | 0.011 | 0.007 | 0.002 |
| Attack power | 0.130 | 0.094 | 0.018 | 0.016 | 0.010 | 0.008 |
| Spell power | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Nature spell damage | 0.770 | 0.700 | 0.820 | 0.870 | 0.880 | 0.870 |
| Crit (1%) | 0.500 | 0.550 | 0.110 | 0.058 | 0.140 | 0.040 |
| Hit (1%) | 0.400 | 0.600 | 0.180 | 0.110 | – | – |
| Spell crit (1%) | 0.720 | 1.10 | 1.50 | 4.00 | 5.50 | 7.00 |
| Spell hit (1%) | 1.80 | 2.30 | 3.80 | 2.80 | – | – |
| Mana per 5s | 0.200 | 0.360 | 0.120 | 0.250 | 0.120 | – |
| Melee weapon DPS | 1.60 | 1.30 | 0.220 | 0.210 | 0.140 | 0.084 |

#### Shaman Enhancement

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.210 | 0.310 | 0.620 | 0.810 | 0.730 | 0.980 |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | 0.200 | 0.640 | 0.760 | 0.910 | 1.00 | 0.950 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | 0.010 | 0.039 | 0.048 | 0.056 | 0.059 | 0.055 |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 |
| Spell power | 0.900 | 0.850 | 0.490 | 1.00 | 1.00 | 1.10 |
| Nature spell damage | 0.580 | 0.380 | 0.190 | 0.680 | 0.770 | 0.730 |
| Crit (1%) | 2.10 | 3.30 | 5.10 | 9.40 | 10.0 | 10.0 |
| Hit (1%) | 3.00 | 3.70 | 6.60 | 9.50 | 13.0 | 14.0 |
| Spell crit (1%) | 0.850 | 1.40 | 1.40 | 3.00 | 5.60 | 7.60 |
| Spell hit (1%) | 2.70 | 2.70 | 3.40 | – | – | – |
| Melee weapon DPS | 7.00 | 7.00 | 6.60 | 6.70 | 6.60 | 7.00 |

#### Shaman Restoration (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| Intellect | 1.60 | 1.80 | 2.00 | 2.10 | 2.60 | 3.10 |
| Spirit | 0.210 | 0.550 | 0.650 | 0.700 | 0.900 | 1.10 |
| Health * | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 |
| Mana * | 0.103 | 0.114 | 0.126 | 0.132 | 0.163 | 0.194 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.10 | 2.40 | 4.10 | 5.10 | 7.90 | 11.0 |
| Mana per 5s | 1.50 | 1.70 | 1.80 | 2.00 | 2.40 | 2.90 |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |

#### Mage Arcane

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | 0.150 | 0.890 | 0.670 | 0.700 | 1.50 | 1.90 |
| Spirit | 0.003 | – | – | – | 0.057 | 0.040 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | 0.007 | 0.056 | 0.039 | 0.041 | 0.092 | 0.118 |
| Spell power | 1.10 | 1.20 | 1.30 | 1.00 | 1.10 | 1.00 |
| Arcane spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.780 | 1.30 | 2.80 | 3.70 | 6.30 | 7.30 |
| Spell hit (1%) | 1.30 | 3.00 | 2.30 | 2.90 | 1.60 | – |
| Mana per 5s | – | 0.360 | 0.048 | 0.035 | 0.140 | 0.068 |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.830 | 0.930 | 0.013 | 0.017 | 0.083 | 0.035 |

#### Mage Fire

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | 0.330 | 0.640 | 0.480 | 0.820 | 0.720 | 0.400 |
| Spirit | 0.003 | 0.034 | 0.120 | 0.160 | 0.130 | 0.034 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | 0.020 | 0.039 | 0.028 | 0.049 | 0.042 | 0.020 |
| Spell power | 1.00 | 1.00 | 1.00 | 1.10 | 1.10 | 1.10 |
| Fire spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.480 | 1.30 | 2.30 | 3.80 | 4.30 | 5.90 |
| Spell hit (1%) | 0.790 | 2.10 | 3.20 | 5.60 | 4.80 | 4.00 |
| Mana per 5s | 0.048 | 0.220 | 0.280 | 0.320 | 0.310 | 0.110 |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.640 | 1.50 | 0.290 | 0.370 | 0.220 | 0.068 |

#### Mage Frost

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | 0.300 | 0.410 | 0.250 | 1.10 | 0.970 | 0.720 |
| Spirit | 0.001 | – | – | – | – | – |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | 0.019 | 0.025 | 0.013 | 0.068 | 0.056 | 0.038 |
| Spell power | 1.10 | 1.00 | 1.10 | 1.20 | 1.40 | 1.50 |
| Frost spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.410 | 1.00 | 1.80 | 3.70 | 6.90 | 8.50 |
| Spell hit (1%) | 1.20 | – | – | – | – | – |
| Mana per 5s | 0.130 | 0.120 | 0.150 | 0.120 | 0.590 | – |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.400 | 0.190 | 0.067 | 0.050 | 0.035 | – |

#### Warlock Affliction

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | 0.078 | 0.160 | 0.180 | 0.120 | 0.055 | 0.110 |
| Spirit | 0.020 | 0.150 | 0.150 | 0.150 | 0.064 | 0.076 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | 0.002 | 0.006 | 0.007 | 0.005 | 0.000 | 0.003 |
| Spell power | 1.20 | 1.20 | 1.20 | 1.10 | 1.00 | 1.00 |
| Shadow spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.930 | 2.10 | 2.60 | 2.30 | 3.90 | 3.70 |
| Spell hit (1%) | 0.400 | 0.580 | 1.00 | 1.40 | 1.40 | 0.870 |
| Mana per 5s | – | 0.036 | 0.130 | 0.110 | 0.140 | 0.050 |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 3.20 | 3.40 | 2.30 | – | – | 0.100 |

#### Warlock Demonology

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | 0.086 | 0.024 | 0.067 | 0.049 | 0.067 | 0.170 |
| Spirit | 0.140 | 0.028 | 0.064 | 0.130 | 0.096 | 0.110 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | 0.004 | 0.000 | 0.002 | 0.001 | 0.001 | 0.007 |
| Spell power | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Fire spell damage | 0.320 | 0.440 | 0.630 | 0.560 | 0.410 | 0.410 |
| Shadow spell damage | 0.710 | 0.540 | 0.390 | 0.440 | 0.590 | 0.610 |
| Spell crit (1%) | 0.570 | 0.930 | 1.40 | 1.80 | 2.60 | 3.70 |
| Spell hit (1%) | 0.370 | 0.750 | 2.20 | 2.80 | 1.20 | 1.10 |
| Mana per 5s | 0.170 | – | 0.040 | – | – | – |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.580 | 0.190 | 0.059 | 0.099 | 0.026 | – |

#### Warlock Destruction

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | 0.041 | 0.140 | 0.230 | 0.280 | 0.420 | 0.048 |
| Spirit | – | – | 0.051 | 0.340 | 0.190 | – |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | 0.001 | 0.007 | 0.011 | 0.015 | 0.023 | 0.000 |
| Spell power | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Fire spell damage | 0.280 | 0.360 | 0.290 | 0.790 | 0.660 | 0.640 |
| Shadow spell damage | 0.730 | 0.640 | 0.720 | 0.220 | 0.420 | 0.360 |
| Spell crit (1%) | 0.530 | 1.10 | 2.40 | 2.60 | 4.00 | 7.40 |
| Spell hit (1%) | 0.360 | 0.600 | 1.30 | 1.70 | 2.10 | 2.10 |
| Mana per 5s | – | 0.071 | 0.028 | 0.140 | 0.400 | – |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.110 | 0.210 | 0.540 | 0.140 | 0.150 | – |

#### Druid Balance

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | 0.021 | 0.037 | 0.100 | 0.110 | 0.120 | 0.120 |
| Spirit | – | – | – | – | 0.028 | 0.027 |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | 0.000 | 0.001 | 0.004 | 0.004 | 0.004 | 0.003 |
| Spell power | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Arcane spell damage | 0.220 | 0.870 | 0.520 | 0.750 | 0.640 | 0.770 |
| Nature spell damage | 0.750 | 0.100 | 0.480 | 0.240 | 0.370 | 0.250 |
| Spell crit (1%) | 0.280 | 0.650 | 1.50 | 2.50 | 3.00 | 4.60 |
| Spell hit (1%) | 0.590 | 0.470 | 0.590 | 1.60 | 2.00 | 3.70 |
| Mana per 5s | – | 0.017 | 0.076 | 0.094 | 0.088 | 0.085 |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |

#### Druid Feral

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.150 | 0.710 | 0.850 | 1.00 | 0.970 | 0.950 |
| Stamina | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 | 0.200 |
| Intellect | – | – | – | 0.037 | 0.140 | 0.086 |
| Spirit | – | – | – | – | 0.043 | – |
| Health * | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 | 0.013 |
| Mana * | – | – | – | 0.002 | 0.009 | 0.006 |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.450 | 0.460 |
| Crit (1%) | 1.80 | 3.00 | 5.00 | 7.60 | 8.90 | 10.0 |
| Hit (1%) | 1.80 | 2.10 | 4.20 | 3.80 | 4.10 | 2.00 |
| Mana per 5s | – | – | – | – | 0.160 | 0.041 |
| Melee weapon DPS | 7.10 | 5.80 | 5.00 | 4.50 | 4.00 | 4.00 |

#### Druid Feral (Bear)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.280 | 0.300 | 0.310 | 0.280 | 0.310 | 0.340 |
| Agility | 0.120 | 0.170 | 0.250 | 0.290 | 0.340 | 0.400 |
| Stamina | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Armor | 0.047 | 0.053 | 0.060 | 0.084 | 0.089 | 0.093 |
| Health * | 0.067 | 0.067 | 0.067 | 0.067 | 0.067 | 0.067 |
| Attack power | 0.140 | 0.150 | 0.160 | 0.140 | 0.150 | 0.170 |
| Crit (1%) | 0.510 | 0.980 | 1.80 | 2.40 | 3.20 | 4.40 |
| Hit (1%) | 0.510 | 1.10 | 1.30 | 2.10 | 2.30 | 1.50 |
| Defense | 0.060 | 0.110 | 0.160 | 0.230 | 0.280 | 0.320 |
| Dodge (1%) | 0.520 | 0.950 | 1.30 | 1.90 | 2.10 | 2.80 |
| Melee weapon DPS | 2.00 | 1.80 | 2.00 | 1.70 | 2.00 | 2.30 |

#### Druid Restoration (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| Intellect | 1.80 | 2.10 | 2.30 | 1.30 | 1.50 | 1.50 |
| Spirit | 0.280 | 0.580 | 0.850 | 1.60 | 1.80 | 1.90 |
| Health * | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 |
| Mana * | 0.116 | 0.135 | 0.147 | 0.082 | 0.096 | 0.097 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.10 | 2.10 | 3.20 | 3.10 | 3.00 | 3.10 |
| Mana per 5s | 1.70 | 2.00 | 2.20 | 1.20 | 1.40 | 1.50 |
| Melee weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
