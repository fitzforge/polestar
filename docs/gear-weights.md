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
  attack power, spell penetration, bonus armor and its weapon speed weights
  have no place in Polestar's scoring and are left aside. They are asked for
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
  per spec, set from Classic's stat formulas for levelling (solo questing
  first, dungeons second), with Forever's own ratings (haste, expertise,
  armor penetration) set from the spec's crit and hit weights (#1529). Its
  header says how each kind of weight was set.
- **The level bands** (`addon/Polestar/Gear/SpecData.lua`,
  `Gear.WEIGHT_BANDS`): simulated for WoW: Forever (build 1.60.1.70938, through
  the 1 December 2026 hotfixes) with PoleSim / wowsims-forever for all 27 specs
  — leveling bands up to 19, 29, 39, 49, 59 and 60 for damage and tanking specs,
  dungeon-healing bands up to 29, 39, 49, 59 and 60 for the five healer specs,
  and Polestar's authored survival weights at 60 for Protection Warrior and
  Protection Paladin.
- **The formula weights** (below), worked out for the band in use at your
  level.
- **Mental Dexterity**, for the ranks you have on non-Forever bands (below;
  PoleSim Forever bands already simulate class talents and set
  `includesTalents = true`).
- **Your Adjust weights** on top (Settings > Questing > Rewards & gear >
  Adjust weights).

`Gear.WeightsFor` then gives a spec with no melee weapon DPS weight a 0.01
one as a tiebreak (a low-level caster still hits with the staff), and Feral 14
times its attack power weight when a band leaves weapon DPS out (Forever's forms
hit with the weapon's DPS; PoleSim's Feral bands supply their own simulated
weapon DPS weights). An off-hand weapon counts at a scale's own off-hand weight
where it has one (Pawn's OffHandDps), else at half of the main hand's, its
damage penalty.

### The formula weights

Worked out on the band in use, at your level (`Gear.WeightsFor`; marked `*` in
the tables at the end):

| Weight | Formula |
|---|---|
| Health | Stamina's weight / 15 (Forever's 1 December 2026 hotfix: 15 health per Stamina above 20, was 10) |
| Mana | (Intellect's weight - spell crit's weight / Intellect per 1% spell crit at your level) / 15, for the classes with mana |
| Haste (1%) | the band's crit (spell crit for casters and healers) times the spec's haste-to-crit ratio in the authored table |
| Expertise (1%) | the band's hit times the spec's expertise-to-hit ratio in the authored table |
| Armor penetration (1%) | the band's crit times the share of a hit a same-level mob's armor takes, for the specs that weigh physical crit |

A formula whose input the spec does not weigh leaves the band's (or the
authored table's) value: Protection Paladin's level 60 tank band weighs no
physical crit, so its haste and armor penetration stay the table's.

The ratios carry #1529's rules to every band: 1% haste is about 0.6 of 1%
crit for melee (specials are not hasted), 0.7 for Hunters, 0.8 of 1% spell
crit for casters (more where crit counts for little) and 0.6 for healers; 1%
expertise about 0.9 of 1% hit.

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
  weapon DPS is 7 Strength in the authored table (and 5.8–6.7 in the simulated
  leveling bands).
- **Arms Warrior, Agility at 60.** 1% crit is 10 Strength and takes 20
  Agility, so Agility's crit is worth 0.5; with its 2 armor at 0.027, 0.554 of
  the band's 0.660. The rest is Agility's dodge and what the simulation finds
  beyond the formulas.
- **Frost Mage, Intellect at 60.** The band weighs 1% spell crit at 6.20, and
  it takes 59.5 Intellect, so Intellect's spell crit is worth 0.104 of its
  0.380; the remaining 0.276 is its 15 mana, so a point of mana is worth 0.018,
  the formula's mana weight.

## Refreshing the weights

- The level bands: simulated with PoleSim / wowsims-forever and written into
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

Polestar's own weights, without talents or Adjust weights: each spec's band
for that level, with the formula weights (`*`). Crit, hit, haste, expertise,
armor penetration, dodge, parry and block are per 1%; weapon DPS per 1 DPS.

#### Warrior Arms

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.440 | 0.520 | 0.530 | 0.610 | 0.680 | 0.660 |
| Stamina | 0.450 | 0.910 | 0.800 | 0.900 | 1.00 | 1.10 |
| Spirit | 3.20 | 1.90 | 1.60 | 1.50 | 0.830 | 0.640 |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 |
| Crit (1%) | 1.90 | 3.30 | 4.60 | 6.90 | 8.90 | 10.0 |
| Hit (1%) | 2.10 | 3.30 | 4.90 | 7.40 | 9.60 | 11.0 |
| Haste (1%) * | 1.14 | 1.98 | 2.76 | 4.14 | 5.34 | 6.00 |
| Expertise (1%) * | 1.89 | 2.97 | 4.41 | 6.66 | 8.64 | 9.90 |
| Armor penetration (1%) * | 0.537 | 0.928 | 1.30 | 2.31 | 3.44 | 3.87 |
| Weapon DPS | 5.80 | 6.00 | 6.20 | 6.30 | 6.70 | 6.40 |
| Armor | 0.024 | 0.026 | 0.024 | 0.023 | 0.026 | 0.027 |
| Dodge (1%) | 0.580 | 0.870 | 1.10 | 1.20 | 1.50 | 1.80 |
| Parry (1%) | 1.20 | 1.90 | 2.20 | 2.80 | 3.70 | 3.80 |
| Health * | 0.030 | 0.061 | 0.053 | 0.060 | 0.067 | 0.073 |

#### Warrior Fury

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.440 | 0.480 | 0.470 | 0.590 | 0.580 | 0.620 |
| Stamina | 0.460 | 0.880 | 0.710 | 0.450 | 0.520 | 0.630 |
| Spirit | 3.10 | 2.70 | 2.30 | 1.70 | 1.20 | 0.940 |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 |
| Crit (1%) | 1.80 | 3.00 | 4.20 | 7.40 | 8.70 | 10.0 |
| Hit (1%) | 2.10 | 3.30 | 5.10 | 6.20 | 7.30 | 8.50 |
| Haste (1%) * | 1.08 | 1.80 | 2.52 | 4.44 | 5.22 | 6.00 |
| Expertise (1%) * | 1.89 | 2.97 | 4.59 | 5.58 | 6.57 | 7.65 |
| Armor penetration (1%) * | 0.508 | 0.844 | 1.19 | 2.48 | 3.37 | 3.87 |
| Weapon DPS | 6.00 | 4.40 | 4.30 | 3.40 | 3.20 | 3.10 |
| Armor | 0.024 | 0.025 | 0.025 | 0.017 | 0.017 | 0.021 |
| Dodge (1%) | 0.610 | 0.790 | 0.700 | 0.650 | 0.770 | 1.40 |
| Parry (1%) | 1.20 | 1.30 | 1.50 | 1.30 | 1.60 | 2.20 |
| Health * | 0.031 | 0.059 | 0.047 | 0.030 | 0.035 | 0.042 |

#### Warrior Protection (tank)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 0.600 |
| Agility | 0.300 | 0.290 | 0.320 | 0.430 | 0.460 | 0.700 |
| Stamina | – | 0.110 | 0.140 | 0.092 | 0.170 | 1.00 |
| Spirit | 2.70 | 0.920 | 0.780 | 0.820 | 0.740 | 0.050 |
| Attack power | 0.500 | 0.490 | 0.480 | 0.460 | 0.450 | 0.250 |
| Crit (1%) | 1.60 | 2.30 | 3.20 | 5.80 | 7.50 | 4.00 |
| Hit (1%) | 1.70 | 2.40 | 3.70 | 6.90 | 8.40 | 6.00 |
| Haste (1%) * | 0.800 | 1.15 | 1.60 | 2.90 | 3.75 | 2.00 |
| Expertise (1%) * | 1.53 | 2.16 | 3.33 | 6.21 | 7.56 | 5.40 |
| Armor penetration (1%) * | 0.452 | 0.647 | 0.903 | 1.94 | 2.90 | 1.55 |
| Weapon DPS | 4.80 | 3.10 | 3.10 | 3.00 | 3.00 | 2.50 |
| Ranged weapon DPS | – | – | – | – | – | 0.300 |
| Health per 5 s | – | – | – | – | – | 1.50 |
| Armor | 0.0080 | 0.0050 | 0.0060 | – | 0.0060 | 0.060 |
| Defense | 0.051 | 0.043 | 0.062 | 0.016 | 0.057 | 1.20 |
| Dodge (1%) | 0.220 | 0.320 | 0.360 | 0.190 | 0.390 | 12.0 |
| Parry (1%) | 0.540 | 0.670 | 0.990 | 0.960 | 1.10 | 12.0 |
| Block (1%) | 0.200 | 0.160 | 0.130 | 0.110 | 0.250 | 8.00 |
| Block value | 0.690 | 0.600 | 0.720 | 1.30 | 1.50 | 0.500 |
| Health * | – | 0.0073 | 0.0093 | 0.0061 | 0.011 | 0.067 |

#### Paladin Holy (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Intellect | 1.47 | 1.47 | 0.975 | 1.18 | 1.73 | 1.36 |
| Spirit | 0.208 | 0.208 | 0.188 | 0.218 | 0.332 | 0.522 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.32 | 1.32 | 2.02 | 5.23 | 9.63 | 15.1 |
| Haste (1%) * | 0.791 | 0.791 | 1.22 | 3.14 | 5.78 | 9.04 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 1.41 | 1.41 | 0.912 | 1.06 | 1.57 | 2.11 |
| Mana * | 0.093 | 0.094 | 0.061 | 0.070 | 0.101 | 0.072 |

#### Paladin Protection (tank)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 0.500 |
| Agility | 0.420 | 0.530 | 0.570 | 0.570 | 0.560 | 0.500 |
| Stamina | 0.530 | 0.790 | 0.990 | 0.570 | 0.450 | 1.00 |
| Intellect | 0.011 | 0.083 | 0.120 | 0.430 | 0.620 | 0.400 |
| Spirit | 0.510 | 0.600 | 0.390 | 0.540 | 0.600 | – |
| Attack power | 0.490 | 0.480 | 0.480 | 0.470 | 0.530 | – |
| Spell damage | 1.10 | 1.40 | 1.50 | 1.60 | 1.80 | 0.500 |
| Holy damage | 1.10 | 1.40 | 1.50 | 1.60 | 1.80 | 0.500 |
| Crit (1%) | 2.00 | 3.30 | 4.80 | 6.70 | 8.80 | – |
| Hit (1%) | 2.40 | 3.80 | 2.70 | 3.70 | 5.60 | 4.00 |
| Spell crit (1%) | 0.021 | 0.210 | 0.230 | 0.240 | 0.930 | – |
| Spell hit (1%) | – | – | – | – | – | 4.00 |
| Haste (1%) * | 2.00 | 2.00 | 2.00 | 2.00 | 2.00 | 2.00 |
| Expertise (1%) * | 2.16 | 3.42 | 2.43 | 3.33 | 5.04 | 3.60 |
| Armor penetration (1%) * | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Weapon DPS | 7.00 | 6.80 | 6.60 | 6.70 | 7.40 | 2.00 |
| Mana per 5 s | 0.025 | 0.610 | 0.680 | 0.850 | 1.20 | 1.00 |
| Armor | 0.018 | 0.029 | 0.032 | 0.014 | 0.0010 | 0.050 |
| Defense | 0.110 | 0.230 | 0.290 | 0.390 | 0.310 | 1.00 |
| Dodge (1%) | – | – | – | – | – | 10.0 |
| Parry (1%) | – | – | – | – | – | 10.0 |
| Block (1%) | 0.280 | 0.580 | 0.880 | 5.30 | 8.40 | 6.00 |
| Block value | 0.170 | 0.550 | 0.790 | 0.400 | – | 0.400 |
| Health * | 0.035 | 0.053 | 0.066 | 0.038 | 0.030 | 0.067 |
| Mana * | 0.0007 | 0.0050 | 0.0075 | 0.028 | 0.040 | 0.027 |

#### Paladin Retribution

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.500 | 0.570 | 0.670 | 0.740 | 0.920 | 1.00 |
| Stamina | 0.800 | 0.940 | 0.750 | 1.00 | 1.10 | 0.800 |
| Intellect | 0.026 | – | 0.320 | 0.940 | 0.710 | 1.30 |
| Spirit | 0.680 | 0.740 | 0.480 | 0.770 | 0.660 | 0.820 |
| Attack power | 0.500 | 0.500 | 0.500 | 0.460 | 0.460 | 0.460 |
| Spell damage | 1.00 | 0.970 | 0.950 | 1.20 | 1.20 | 1.30 |
| Holy damage | 1.00 | 0.970 | 0.950 | 1.20 | 1.20 | 1.30 |
| Crit (1%) | 2.20 | 3.10 | 5.50 | 8.80 | 11.0 | 15.0 |
| Hit (1%) | 2.80 | 4.60 | 6.10 | 9.10 | 13.0 | 7.60 |
| Spell crit (1%) | 0.072 | 0.190 | 0.340 | 0.230 | 0.460 | 0.630 |
| Haste (1%) * | 1.32 | 1.86 | 3.30 | 5.28 | 6.60 | 9.00 |
| Expertise (1%) * | 2.52 | 4.14 | 5.49 | 8.19 | 11.7 | 6.84 |
| Armor penetration (1%) * | 0.621 | 0.872 | 1.55 | 2.95 | 4.26 | 5.80 |
| Weapon DPS | 6.80 | 7.10 | 6.90 | 6.30 | 6.40 | 6.10 |
| Mana per 5 s | 0.061 | 0.180 | 0.850 | 1.70 | 0.500 | 0.840 |
| Armor | 0.032 | 0.040 | 0.036 | 0.025 | 0.040 | 0.043 |
| Health * | 0.053 | 0.063 | 0.050 | 0.067 | 0.073 | 0.053 |
| Mana * | 0.0015 | – | 0.021 | 0.062 | 0.047 | 0.086 |

#### Hunter Beast Mastery

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.020 | 0.0030 | 0.0010 | 0.0060 | 0.0030 | 0.0030 |
| Intellect | 0.380 | 1.10 | 1.70 | 1.30 | 1.80 | 1.80 |
| Spirit | 1.40 | 0.550 | 0.980 | 0.800 | 0.860 | 0.950 |
| Attack power | 0.0020 | 0.0090 | 0.0030 | 0.0030 | 0.0040 | 0.0030 |
| Ranged attack power | 0.410 | 0.410 | 0.410 | 0.390 | 0.380 | 0.380 |
| Crit (1%) | 2.00 | 3.30 | 4.70 | 7.70 | 10.0 | 13.0 |
| Hit (1%) | 2.40 | 4.40 | 6.00 | 7.90 | 10.0 | 11.0 |
| Haste (1%) * | 1.40 | 2.31 | 3.29 | 5.39 | 7.00 | 9.10 |
| Expertise (1%) * | 0.120 | 0.220 | 0.300 | 0.395 | 0.500 | 0.550 |
| Armor penetration (1%) * | 0.565 | 0.928 | 1.33 | 2.58 | 3.87 | 5.03 |
| Weapon DPS | 0.025 | 0.420 | 0.580 | 0.730 | 0.650 | 0.660 |
| Ranged weapon DPS | 3.40 | 3.50 | 3.60 | 3.30 | 3.20 | 3.10 |
| Mana per 5 s | 2.20 | 1.40 | 2.10 | 2.00 | 2.10 | 2.30 |
| Armor | 0.0030 | 0.0030 | 0.0040 | 0.0040 | 0.0040 | 0.0040 |
| Health * | 0.0013 | 0.0002 | 0.0001 | 0.0004 | 0.0002 | 0.0002 |
| Mana * | 0.025 | 0.073 | 0.113 | 0.087 | 0.120 | 0.120 |

#### Hunter Marksmanship

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.0080 | 0.0030 | 0.0090 | 0.020 | 0.0040 | 0.0020 |
| Intellect | 0.550 | 1.50 | 1.60 | 1.70 | 1.70 | 1.60 |
| Spirit | 1.50 | 0.580 | 0.880 | 0.940 | 0.900 | 0.880 |
| Attack power | 0.0020 | 0.013 | 0.030 | 0.027 | 0.019 | 0.0080 |
| Ranged attack power | 0.410 | 0.390 | 0.390 | 0.380 | 0.380 | 0.380 |
| Crit (1%) | 1.90 | 3.80 | 5.50 | 7.80 | 10.0 | 12.0 |
| Hit (1%) | 2.50 | 4.50 | 5.70 | 7.80 | 10.0 | 12.0 |
| Haste (1%) * | 1.33 | 2.66 | 3.85 | 5.46 | 7.00 | 8.40 |
| Expertise (1%) * | 0.114 | 0.205 | 0.259 | 0.355 | 0.455 | 0.545 |
| Armor penetration (1%) * | 0.537 | 1.07 | 1.55 | 2.61 | 3.87 | 4.64 |
| Weapon DPS | 0.030 | 0.170 | 0.420 | 0.380 | 0.630 | 0.870 |
| Ranged weapon DPS | 3.30 | 3.50 | 3.40 | 2.70 | 2.90 | 2.80 |
| Mana per 5 s | 2.50 | 1.40 | 1.70 | 1.50 | 2.00 | 1.60 |
| Armor | 0.0030 | 0.0020 | 0.0030 | 0.0020 | 0.0030 | 0.0040 |
| Health * | 0.0005 | 0.0002 | 0.0006 | 0.0013 | 0.0003 | 0.0001 |
| Mana * | 0.037 | 0.100 | 0.107 | 0.113 | 0.113 | 0.107 |

#### Hunter Survival

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.0020 | 0.0010 | – | 0.0020 | 0.0040 | 0.0060 |
| Intellect | 0.680 | 1.00 | 1.30 | 1.50 | 1.30 | 1.20 |
| Spirit | 2.40 | 0.530 | 0.480 | 0.610 | 0.500 | 0.480 |
| Attack power | 0.0030 | 0.010 | 0.027 | 0.025 | 0.013 | 0.0020 |
| Ranged attack power | 0.410 | 0.400 | 0.390 | 0.320 | 0.340 | 0.350 |
| Crit (1%) | 2.00 | 3.20 | 5.00 | 7.40 | 8.00 | 8.70 |
| Hit (1%) | 2.50 | 1.20 | 0.810 | 1.10 | 1.40 | 1.60 |
| Haste (1%) * | 1.40 | 2.24 | 3.50 | 5.18 | 5.60 | 6.09 |
| Expertise (1%) * | 0.250 | 0.120 | 0.081 | 0.110 | 0.140 | 0.160 |
| Armor penetration (1%) * | 0.565 | 0.900 | 1.41 | 2.48 | 3.10 | 3.36 |
| Weapon DPS | 0.044 | 0.140 | 0.390 | 0.360 | 0.500 | 0.760 |
| Ranged weapon DPS | 3.20 | 3.50 | 3.40 | 2.50 | 2.80 | 2.90 |
| Mana per 5 s | 4.70 | 1.40 | 1.90 | 2.40 | 2.00 | 1.90 |
| Armor | 0.0030 | 0.0020 | – | 0.0020 | 0.0020 | – |
| Health * | 0.0001 | 0.0001 | – | 0.0001 | 0.0003 | 0.0004 |
| Mana * | 0.045 | 0.067 | 0.087 | 0.100 | 0.087 | 0.080 |

#### Rogue Assassination

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.550 | 0.510 | 0.510 | 0.440 | 0.430 | 0.450 |
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.200 | 0.440 | 0.600 | 0.720 | 0.820 | 0.560 |
| Spirit | 1.50 | 1.40 | 0.990 | 1.10 | 0.770 | 0.930 |
| Attack power | 0.550 | 0.520 | 0.510 | 0.450 | 0.430 | 0.440 |
| Crit (1%) | 1.60 | 2.30 | 3.00 | 4.50 | 5.40 | 7.00 |
| Hit (1%) | 1.50 | 2.60 | 3.40 | 4.70 | 4.90 | 6.00 |
| Haste (1%) * | 0.960 | 1.38 | 1.80 | 2.70 | 3.24 | 4.20 |
| Expertise (1%) * | 1.35 | 2.34 | 3.06 | 4.23 | 4.41 | 5.40 |
| Armor penetration (1%) * | 0.452 | 0.647 | 0.847 | 1.51 | 2.09 | 2.71 |
| Weapon DPS | 5.80 | 5.00 | 4.40 | 3.20 | 3.10 | 3.30 |
| Armor | 0.012 | 0.025 | 0.030 | 0.038 | 0.037 | 0.032 |
| Dodge (1%) | 0.400 | 1.10 | 1.80 | 2.60 | 3.40 | 3.80 |
| Health * | 0.013 | 0.029 | 0.040 | 0.048 | 0.055 | 0.037 |

#### Rogue Combat

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.580 | 0.550 | 0.580 | 0.570 | 0.540 | 0.520 |
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.120 | 0.180 | 0.120 | 0.240 | 0.340 | 0.390 |
| Spirit | 1.30 | 1.40 | 1.40 | 1.10 | 0.810 | 0.720 |
| Attack power | 0.580 | 0.560 | 0.580 | 0.570 | 0.540 | 0.520 |
| Crit (1%) | 1.60 | 2.50 | 3.70 | 4.80 | 6.10 | 7.00 |
| Hit (1%) | 1.40 | 2.00 | 2.60 | 3.80 | 4.60 | 5.10 |
| Haste (1%) * | 0.960 | 1.50 | 2.22 | 2.88 | 3.66 | 4.20 |
| Expertise (1%) * | 1.26 | 1.80 | 2.34 | 3.42 | 4.14 | 4.59 |
| Armor penetration (1%) * | 0.452 | 0.703 | 1.04 | 1.61 | 2.36 | 2.71 |
| Weapon DPS | 6.40 | 6.20 | 5.90 | 5.20 | 5.10 | 4.70 |
| Armor | 0.0090 | 0.015 | 0.015 | 0.018 | 0.020 | 0.024 |
| Dodge (1%) | 0.330 | 0.870 | 1.10 | 1.60 | 2.30 | 2.90 |
| Health * | 0.0080 | 0.012 | 0.0080 | 0.016 | 0.023 | 0.026 |

#### Rogue Subtlety

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.540 | 0.560 | 0.560 | 0.540 | 0.540 | 0.540 |
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.190 | 0.360 | 0.450 | 0.480 | 0.420 | 0.410 |
| Spirit | 1.40 | 1.20 | 0.890 | 0.700 | 0.540 | 0.510 |
| Attack power | 0.540 | 0.560 | 0.550 | 0.540 | 0.550 | 0.540 |
| Crit (1%) | 1.60 | 2.40 | 3.10 | 4.30 | 5.70 | 6.50 |
| Hit (1%) | 1.50 | 2.70 | 3.60 | 3.80 | 4.70 | 5.50 |
| Haste (1%) * | 0.960 | 1.44 | 1.86 | 2.58 | 3.42 | 3.90 |
| Expertise (1%) * | 1.35 | 2.43 | 3.24 | 3.42 | 4.23 | 4.95 |
| Armor penetration (1%) * | 0.452 | 0.675 | 0.875 | 1.44 | 2.21 | 2.51 |
| Weapon DPS | 5.70 | 6.00 | 5.20 | 5.20 | 5.30 | 5.30 |
| Armor | 0.011 | 0.019 | 0.023 | 0.025 | 0.021 | 0.021 |
| Dodge (1%) | 0.390 | 0.860 | 1.50 | 2.00 | 2.40 | 2.80 |
| Health * | 0.013 | 0.024 | 0.030 | 0.032 | 0.028 | 0.027 |

#### Priest Discipline

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Intellect | 1.99 | 1.99 | 2.28 | 2.66 | 2.53 | 1.93 |
| Spirit | 0.296 | 0.296 | 0.737 | 0.871 | 0.877 | 1.06 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.98 | 1.98 | 3.45 | 5.51 | 2.17 | 5.61 |
| Haste (1%) * | 1.19 | 1.19 | 2.07 | 3.31 | 1.30 | 3.37 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 1.88 | 1.88 | 1.98 | 2.32 | 2.30 | 2.67 |
| Mana * | 0.126 | 0.128 | 0.145 | 0.169 | 0.166 | 0.122 |

#### Priest Holy (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Intellect | 1.99 | 1.99 | 2.60 | 3.22 | 2.29 | 1.14 |
| Spirit | 0.329 | 0.329 | 0.438 | 0.791 | 0.634 | 0.963 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.93 | 1.93 | 3.49 | 5.86 | 5.33 | 3.90 |
| Haste (1%) * | 1.16 | 1.16 | 2.10 | 3.52 | 3.20 | 2.34 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 1.88 | 1.88 | 2.47 | 3.06 | 2.18 | 1.74 |
| Mana * | 0.126 | 0.128 | 0.167 | 0.206 | 0.146 | 0.072 |

#### Priest Shadow

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.850 | 0.870 | 0.540 | 0.170 | 0.120 | 0.084 |
| Intellect | 0.089 | 0.068 | 0.160 | 0.400 | 0.370 | 0.380 |
| Spirit | 0.190 | 0.450 | 1.30 | 1.00 | 1.00 | 1.50 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Shadow damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.910 | 1.70 | 2.30 | 4.40 | 5.70 | 8.10 |
| Spell hit (1%) | 1.00 | 1.70 | 4.70 | 0.320 | 0.260 | 0.310 |
| Haste (1%) * | 1.21 | 2.27 | 3.07 | 5.87 | 7.60 | 10.8 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 8.00 | 8.30 | 6.20 | 0.400 | 0.170 | 0.100 |
| Mana per 5 s | 0.350 | 0.550 | 1.90 | 2.30 | 2.00 | 2.40 |
| Armor | 0.017 | 0.030 | 0.012 | 0.015 | 0.0090 | 0.0030 |
| Health * | 0.057 | 0.058 | 0.036 | 0.011 | 0.0080 | 0.0056 |
| Mana * | 0.0028 | 0.0003 | 0.0063 | 0.020 | 0.017 | 0.016 |

#### Shaman Elemental

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.037 | 0.052 | 0.093 | 0.110 | 0.086 | 0.062 |
| Agility | 0.013 | 0.029 | 0.047 | 0.054 | 0.053 | 0.067 |
| Stamina | 0.190 | 0.300 | 0.210 | 0.240 | 0.390 | 0.590 |
| Intellect | 0.150 | 0.130 | 0.330 | 0.590 | 0.760 | 0.840 |
| Spirit | 0.410 | 0.250 | 0.360 | 0.410 | 0.660 | 0.590 |
| Attack power | 0.019 | 0.026 | 0.046 | 0.055 | 0.043 | 0.031 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Nature damage | 0.890 | 0.880 | 0.870 | 0.880 | 0.890 | 0.890 |
| Crit (1%) | 0.056 | 0.140 | 0.260 | 0.390 | 0.360 | 0.300 |
| Hit (1%) | 0.065 | 0.160 | 0.370 | 0.090 | – | – |
| Spell crit (1%) | 0.330 | 0.760 | 1.30 | 3.50 | 5.10 | 6.10 |
| Spell hit (1%) | 0.950 | 1.90 | 3.40 | – | – | – |
| Haste (1%) * | 0.264 | 0.608 | 1.04 | 2.80 | 4.08 | 4.88 |
| Weapon DPS | 0.270 | 0.390 | 0.670 | 0.760 | 0.600 | 0.440 |
| Mana per 5 s | 0.940 | 0.730 | 1.30 | 1.20 | 1.50 | 1.30 |
| Armor | 0.0030 | 0.0060 | 0.0060 | 0.0070 | 0.0090 | 0.015 |
| Health * | 0.013 | 0.020 | 0.014 | 0.016 | 0.026 | 0.039 |
| Mana * | 0.0089 | 0.0068 | 0.020 | 0.034 | 0.044 | 0.049 |

#### Shaman Enhancement

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.250 | 0.480 | 0.650 | 0.640 | 0.810 | 1.00 |
| Stamina | 0.290 | 1.20 | 1.10 | 0.720 | 1.40 | 1.90 |
| Intellect | 0.750 | 0.860 | 0.850 | 1.20 | 1.30 | 1.60 |
| Spirit | 1.80 | 1.40 | 1.50 | 1.50 | 1.40 | 1.50 |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 |
| Spell damage | 1.20 | 1.20 | 0.770 | 0.880 | 0.960 | 1.00 |
| Nature damage | 0.810 | 0.860 | 0.550 | 0.650 | 0.700 | 0.730 |
| Crit (1%) | 1.90 | 3.10 | 4.70 | 7.60 | 9.50 | 12.0 |
| Hit (1%) | 2.10 | 3.60 | 5.20 | 8.40 | 10.0 | 12.0 |
| Spell crit (1%) | 0.500 | 1.00 | 1.10 | 1.90 | 3.90 | 5.40 |
| Spell hit (1%) | 1.50 | 2.80 | 4.00 | 6.50 | 10.0 | 13.0 |
| Haste (1%) * | 1.14 | 1.86 | 2.82 | 4.56 | 5.70 | 7.20 |
| Expertise (1%) * | 1.89 | 3.24 | 4.68 | 7.56 | 9.00 | 10.8 |
| Armor penetration (1%) * | 0.537 | 0.872 | 1.33 | 2.55 | 3.68 | 4.64 |
| Weapon DPS | 7.00 | 7.10 | 6.80 | 6.70 | 6.80 | 7.10 |
| Mana per 5 s | 3.90 | 2.60 | 1.80 | 3.50 | 3.00 | 2.90 |
| Armor | 0.0080 | 0.040 | 0.042 | 0.016 | 0.040 | 0.069 |
| Health * | 0.019 | 0.080 | 0.073 | 0.048 | 0.093 | 0.127 |
| Mana * | 0.048 | 0.055 | 0.055 | 0.077 | 0.082 | 0.101 |

#### Shaman Restoration (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Intellect | 2.06 | 2.06 | 1.74 | 2.17 | 2.46 | 2.06 |
| Spirit | 0.308 | 0.308 | 0.563 | 0.734 | 0.824 | 1.30 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.81 | 1.81 | 2.97 | 4.63 | 6.89 | 10.3 |
| Haste (1%) * | 1.09 | 1.09 | 1.78 | 2.78 | 4.14 | 6.15 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 1.93 | 1.93 | 1.60 | 2.02 | 2.27 | 3.35 |
| Mana * | 0.131 | 0.133 | 0.110 | 0.138 | 0.155 | 0.126 |

#### Mage Arcane

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.170 | 0.250 | 0.870 | 0.990 | 0.630 | 0.790 |
| Intellect | 0.086 | 0.380 | 0.460 | 0.520 | 0.730 | 0.720 |
| Spirit | 0.590 | 0.400 | 0.650 | 0.660 | 0.740 | 0.680 |
| Spell damage | 1.50 | 1.10 | 1.00 | 1.00 | 1.00 | 1.00 |
| Arcane damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.720 | 0.960 | 2.10 | 3.40 | 5.10 | 6.20 |
| Spell hit (1%) | 0.580 | 0.740 | – | – | – | – |
| Haste (1%) * | 0.576 | 0.768 | 1.68 | 2.72 | 4.08 | 4.96 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.500 | 0.240 | 0.038 | 0.065 | 0.210 | 0.220 |
| Mana per 5 s | 1.30 | 0.970 | 1.10 | 1.20 | 1.40 | 1.40 |
| Armor | 0.0020 | 0.0060 | 0.018 | 0.027 | 0.015 | 0.023 |
| Health * | 0.011 | 0.017 | 0.058 | 0.066 | 0.042 | 0.053 |
| Mana * | 0.0032 | 0.023 | 0.027 | 0.029 | 0.042 | 0.041 |

#### Mage Fire

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.290 | 0.930 | 1.10 | 1.30 | 1.30 | 1.60 |
| Intellect | 0.075 | – | 0.049 | 0.230 | 0.380 | 0.220 |
| Spirit | 0.280 | 0.190 | 0.170 | 0.210 | 0.250 | 0.350 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.10 | 1.10 | 1.10 |
| Fire damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.440 | 1.00 | 2.20 | 2.90 | 3.60 | 4.50 |
| Spell hit (1%) | 0.720 | 0.600 | 0.870 | 1.50 | 1.00 | – |
| Haste (1%) * | 0.352 | 0.800 | 1.76 | 2.32 | 2.88 | 3.60 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.860 | 0.760 | 0.390 | 0.490 | 0.550 | 0.210 |
| Mana per 5 s | 0.600 | 0.300 | 0.410 | 0.580 | 0.820 | 0.600 |
| Armor | 0.0060 | 0.023 | 0.032 | 0.035 | 0.032 | 0.041 |
| Health * | 0.019 | 0.062 | 0.073 | 0.087 | 0.087 | 0.107 |
| Mana * | 0.0035 | – | 0 | 0.011 | 0.021 | 0.0096 |

#### Mage Frost

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.410 | 0.750 | 0.760 | 0.120 | 0.160 | 0.140 |
| Intellect | 0.069 | 0.070 | 0.180 | 0.380 | 0.450 | 0.380 |
| Spirit | 0.240 | 0.180 | 0.280 | 0.550 | 0.620 | 1.10 |
| Spell damage | 1.10 | 1.00 | 1.00 | 1.00 | 1.10 | 1.20 |
| Frost damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.480 | 1.10 | 2.10 | 3.70 | 5.30 | 6.20 |
| Spell hit (1%) | 0.490 | – | – | – | – | – |
| Haste (1%) * | 0.384 | 0.880 | 1.68 | 2.96 | 4.24 | 4.96 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 1.10 | 1.20 | 1.10 | 0.830 | 0.810 | 0.480 |
| Mana per 5 s | 0.510 | 0.480 | 0.930 | 1.50 | 1.70 | 2.10 |
| Armor | 0.0050 | 0.013 | 0.016 | 0.0070 | 0.010 | 0.015 |
| Health * | 0.027 | 0.050 | 0.051 | 0.0080 | 0.011 | 0.0093 |
| Mana * | 0.0029 | 0.0020 | 0.0080 | 0.020 | 0.023 | 0.018 |

#### Warlock Affliction

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.470 | 0.440 | 0.280 | 0.260 | 0.190 | 0.140 |
| Intellect | 0.190 | 0.140 | 0.053 | 0.085 | 0.077 | 0.096 |
| Spirit | 0.065 | 0.064 | 0.140 | 0.160 | 0.140 | 0.130 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Shadow damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.10 | 2.70 | 2.80 | 3.30 | 4.30 | 5.10 |
| Spell hit (1%) | 0.350 | 0.680 | 0.590 | 0.470 | 0.530 | 0.620 |
| Haste (1%) * | 1.47 | 3.60 | 3.73 | 4.40 | 5.73 | 6.80 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 1.50 | 3.90 | 1.90 | 1.30 | 0.630 | 0.470 |
| Mana per 5 s | 0.083 | 0.046 | 0.190 | 0.300 | 0.280 | 0.300 |
| Armor | 0.0040 | 0.0070 | 0.0020 | – | – | – |
| Health * | 0.031 | 0.029 | 0.019 | 0.017 | 0.013 | 0.0093 |
| Mana * | 0.0089 | 0.0028 | 0 | 0.0007 | 0 | 0.0008 |

#### Warlock Demonology

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.370 | 0.540 | 0.580 | 0.800 | 0.740 | 0.610 |
| Intellect | 0.280 | 0.190 | 0.170 | 0.150 | 0.180 | 0.220 |
| Spirit | 0.170 | 0.180 | 0.430 | 0.370 | 0.280 | 0.210 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Fire damage | 0.270 | 0.420 | 0.540 | 0.340 | 0.310 | 0.240 |
| Shadow damage | 0.740 | 0.590 | 0.440 | 0.670 | 0.700 | 0.760 |
| Spell crit (1%) | 0.800 | 1.30 | 1.80 | 2.30 | 3.30 | 4.60 |
| Spell hit (1%) | 0.280 | 1.10 | 2.60 | 4.20 | 0.840 | 0.910 |
| Haste (1%) * | 1.07 | 1.73 | 2.40 | 3.07 | 4.40 | 6.13 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.230 | 0.280 | 0.470 | 0.420 | 0.370 | 0.210 |
| Mana per 5 s | 0.034 | 0.230 | 1.10 | 1.10 | 0.950 | 0.980 |
| Armor | 0.0040 | 0.015 | 0.018 | 0.024 | 0.021 | 0.018 |
| Health * | 0.025 | 0.036 | 0.039 | 0.053 | 0.049 | 0.041 |
| Mana * | 0.016 | 0.0095 | 0.0080 | 0.0065 | 0.0078 | 0.0096 |

#### Warlock Destruction

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.310 | 0.150 | 0.210 | 0.230 | 0.320 | 0.390 |
| Intellect | 0.170 | 0.270 | 0.170 | 0.200 | 0.140 | 0.075 |
| Spirit | 0.150 | 0.190 | 0.280 | 0.280 | 0.270 | 0.440 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Fire damage | 0.280 | 0.280 | 0.580 | 0.810 | 0.690 | 0.680 |
| Shadow damage | 0.710 | 0.700 | 0.420 | 0.180 | 0.300 | 0.310 |
| Spell crit (1%) | 0.800 | 1.40 | 2.90 | 2.90 | 3.60 | 4.50 |
| Spell hit (1%) | 0.270 | 0.340 | 0.570 | 0.380 | 0.360 | 0.430 |
| Haste (1%) * | 0.640 | 1.12 | 2.32 | 2.32 | 2.88 | 3.60 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.340 | 0.360 | 0.087 | 0.320 | 0.200 | 0.180 |
| Mana per 5 s | – | 0.370 | 0.480 | 0.640 | 0.710 | 0.770 |
| Armor | 0.0040 | 0.0030 | 0.0030 | – | – | – |
| Health * | 0.021 | 0.010 | 0.014 | 0.015 | 0.021 | 0.026 |
| Mana * | 0.0086 | 0.015 | 0.0060 | 0.0090 | 0.0048 | 0.0000 |

#### Druid Balance

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.360 | 0.320 | 0.140 | 0.140 | 0.200 | 0.190 |
| Intellect | 0.140 | 0.081 | 0.190 | 0.160 | 0.120 | 0.170 |
| Spirit | 0.120 | 0.140 | 0.140 | 0.170 | 0.280 | 0.360 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Arcane damage | 0.200 | 0.900 | 0.640 | 0.640 | 0.630 | 0.640 |
| Nature damage | 0.810 | 0.083 | 0.320 | 0.370 | 0.370 | 0.380 |
| Spell crit (1%) | 0.320 | 0.790 | 1.40 | 2.20 | 2.90 | 3.90 |
| Spell hit (1%) | 0.490 | – | – | – | – | – |
| Haste (1%) * | 0.256 | 0.632 | 1.12 | 1.76 | 2.32 | 3.12 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 0.092 | 0.380 | 0.430 | 0.640 | 0.650 | 0.860 |
| Armor | 0.018 | 0.0090 | 0.0050 | 0.011 | 0.013 | 0.016 |
| Health * | 0.024 | 0.021 | 0.0093 | 0.0093 | 0.013 | 0.013 |
| Mana * | 0.0082 | 0.0035 | 0.010 | 0.0073 | 0.0043 | 0.0070 |

#### Druid Feral

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.240 | 0.800 | 0.970 | 1.20 | 1.20 | 1.30 |
| Stamina | 0.570 | – | – | 0.760 | 0.950 | 1.30 |
| Intellect | 0.240 | 0.088 | 0.032 | – | – | – |
| Spirit | 0.680 | 0.450 | 0.370 | 0.460 | 0.460 | 0.720 |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.450 | 0.450 |
| Crit (1%) | 1.60 | 2.90 | 4.90 | 7.20 | 9.40 | 12.0 |
| Hit (1%) | 2.00 | 2.30 | 3.20 | 4.20 | 5.00 | 0.940 |
| Haste (1%) * | 0.960 | 1.74 | 2.94 | 4.32 | 5.64 | 7.20 |
| Expertise (1%) * | 1.80 | 2.07 | 2.88 | 3.78 | 4.50 | 0.846 |
| Armor penetration (1%) * | 0.452 | 0.816 | 1.38 | 2.41 | 3.64 | 4.64 |
| Weapon DPS | 6.90 | 5.90 | 5.30 | 4.90 | 4.30 | 4.00 |
| Mana per 5 s | 0.570 | 0.150 | 0.180 | 0.930 | 0.880 | 1.40 |
| Armor | 0.055 | 0.026 | 0.023 | 0.027 | 0.033 | 0.051 |
| Dodge (1%) | 0.640 | 0.800 | 0.940 | 1.60 | 2.20 | 4.20 |
| Health * | 0.038 | – | – | 0.051 | 0.063 | 0.087 |
| Mana * | 0.016 | 0.0059 | 0.0021 | – | – | – |

#### Druid Restoration (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Intellect | 2.17 | 2.17 | 2.18 | 1.24 | 1.47 | 1.48 |
| Spirit | 0.395 | 0.395 | 0.820 | 1.49 | 1.81 | 2.72 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.64 | 1.64 | 2.67 | 2.58 | 2.83 | 3.72 |
| Haste (1%) * | 0.982 | 0.982 | 1.60 | 1.55 | 1.70 | 2.23 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 2.09 | 2.09 | 2.08 | 1.17 | 1.41 | 3.24 |
| Mana * | 0.139 | 0.141 | 0.140 | 0.079 | 0.094 | 0.094 |
