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
  per spec, set from Classic's stat formulas for levelling (solo questing
  first, dungeons second), with Forever's own ratings (haste, expertise,
  armor penetration) set from the spec's crit and hit weights (#1529). Its
  header says how each kind of weight was set.
- **The level bands** (`addon/Polestar/Gear/SpecData.lua`,
  `Gear.WEIGHT_BANDS`): simulated for WoW: Forever (build 1.60.1.71309, through
  the 7 December 2026 hotfixes) with PoleSim (`polesim.petllama.com`) for all 27 specs
  — leveling bands up to 19, 29, 39, 49 and 59 plus level 60 dungeon DPS/tank
  bands for damage and tanking specs, and simulated 5-man dungeon-healing bands
  up to 19, 29, 39, 49, 59 and 60 for the five healer specs (Protection Warrior
  and Protection Paladin at 60 include empirical dungeon spell-damage shares
  calibrated from player combat recordings).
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
authored table's) value: Protection Paladin's authored table weighs no physical
crit, so its haste and armor penetration stay the table's.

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

Polestar's own weights, without talents or Adjust weights: each spec's band
for that level, with the formula weights (`*`). Crit, hit, haste, expertise,
armor penetration, dodge, parry and block are per 1%; weapon DPS per 1 DPS.

#### Warrior Arms

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.400 | 0.510 | 0.430 | 0.600 | 0.650 | 0.650 |
| Stamina | 0.190 | 0.750 | 0.720 | 0.680 | 0.900 | 0.200 |
| Spirit | 0.980 | 0.840 | 0.800 | 0.780 | 0.330 | – |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 |
| Crit (1%) | 2.00 | 3.20 | 4.60 | 6.80 | 8.90 | 13.0 |
| Hit (1%) | 2.10 | 3.30 | 7.00 | 7.00 | 9.60 | 12.0 |
| Haste (1%) * | 1.20 | 1.92 | 2.76 | 4.08 | 5.34 | 7.80 |
| Expertise (1%) * | 1.89 | 2.97 | 6.30 | 6.30 | 8.64 | 10.8 |
| Armor penetration (1%) * | 0.565 | 0.900 | 1.30 | 2.28 | 3.44 | 5.03 |
| Weapon DPS | 6.10 | 6.00 | 6.70 | 6.30 | 6.80 | 6.60 |
| Armor | 0.018 | 0.026 | 0.027 | 0.022 | 0.021 | – |
| Dodge (1%) | 0.440 | 0.790 | 1.30 | 1.10 | 1.40 | – |
| Parry (1%) | 1.00 | 1.80 | 2.80 | 2.70 | 3.50 | – |
| Health * | 0.013 | 0.050 | 0.048 | 0.045 | 0.060 | 0.013 |

#### Warrior Fury

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.380 | 0.460 | 0.470 | 0.580 | 0.560 | 0.600 |
| Stamina | 0.210 | 0.460 | 0.250 | 0.140 | 0.300 | 0.200 |
| Spirit | 0.920 | 1.00 | 0.750 | 0.360 | 0.480 | – |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 |
| Crit (1%) | 1.70 | 2.90 | 4.30 | 7.20 | 8.60 | 11.0 |
| Hit (1%) | 2.10 | 3.50 | 4.50 | 5.40 | 7.30 | 9.00 |
| Haste (1%) * | 1.02 | 1.74 | 2.58 | 4.32 | 5.16 | 6.60 |
| Expertise (1%) * | 1.89 | 3.15 | 4.05 | 4.86 | 6.57 | 8.10 |
| Armor penetration (1%) * | 0.480 | 0.816 | 1.21 | 2.41 | 3.33 | 4.25 |
| Weapon DPS | 5.90 | 4.50 | 4.20 | 3.40 | 3.20 | 3.30 |
| Armor | 0.019 | 0.019 | 0.019 | 0.0080 | 0.013 | – |
| Dodge (1%) | 0.450 | 0.660 | 0.600 | 0.150 | 0.580 | – |
| Parry (1%) | 1.00 | 1.20 | 1.40 | 0.800 | 1.40 | – |
| Health * | 0.014 | 0.031 | 0.017 | 0.0093 | 0.020 | 0.013 |

#### Warrior Protection (tank)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 0.430 |
| Agility | 0.300 | 0.280 | 0.300 | 0.440 | 0.440 | 0.450 |
| Stamina | 0.027 | 0.046 | 0.039 | 0.065 | 0.040 | 1.00 |
| Spirit | 0.710 | 0.077 | 0.034 | 0.076 | 0.100 | – |
| Attack power | 0.500 | 0.490 | 0.490 | 0.470 | 0.470 | 0.160 |
| Crit (1%) | 1.50 | 2.30 | 3.20 | 6.00 | 7.60 | 3.50 |
| Hit (1%) | 1.60 | 2.50 | 3.60 | 7.00 | 8.50 | 4.00 |
| Haste (1%) * | 0.750 | 1.15 | 1.60 | 3.00 | 3.80 | 1.75 |
| Expertise (1%) * | 1.44 | 2.25 | 3.24 | 6.30 | 7.65 | 3.60 |
| Armor penetration (1%) * | 0.424 | 0.647 | 0.903 | 2.01 | 2.94 | 1.35 |
| Weapon DPS | 4.60 | 3.20 | 3.30 | 3.10 | 3.10 | 1.10 |
| Armor | 0.0085 | 0.0020 | 0.0020 | 0.0010 | 0.0010 | 0.028 |
| Defense | 0.046 | 0.029 | 0.042 | 0.025 | – | 0.640 |
| Dodge (1%) | 0.230 | 0.230 | 0.240 | 0.260 | 0.150 | 4.30 |
| Parry (1%) | 0.560 | 0.610 | 0.890 | 1.10 | 0.920 | 5.00 |
| Block (1%) | 0.220 | 0.130 | 0.110 | 0.210 | 0.150 | 1.40 |
| Block value | 0.540 | 0.400 | 0.350 | 0.950 | 0.930 | 2.00 |
| Health * | 0.0018 | 0.0031 | 0.0026 | 0.0043 | 0.0027 | 0.067 |

#### Paladin Holy (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| Intellect | 1.60 | 1.30 | 1.10 | 1.20 | 1.60 | 1.90 |
| Spirit | 0.290 | 0.220 | 0.210 | 0.220 | 0.290 | 0.380 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.20 | 1.70 | 2.80 | 5.90 | 11.0 | 15.0 |
| Haste (1%) * | 0.720 | 1.02 | 1.68 | 3.54 | 6.60 | 9.00 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 1.60 | 1.20 | 1.00 | 1.10 | 1.40 | 1.80 |
| Health * | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 |
| Mana * | 0.102 | 0.082 | 0.068 | 0.070 | 0.091 | 0.108 |

#### Paladin Protection (tank)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 0.330 |
| Agility | 0.420 | 0.530 | 0.530 | 0.500 | 0.560 | 0.380 |
| Stamina | 0.500 | 0.380 | 0.410 | 0.200 | 0.290 | 1.00 |
| Intellect | 0.011 | – | – | 0.650 | 0.690 | – |
| Spirit | 0.180 | 0.510 | 0.420 | 0.660 | 0.720 | – |
| Attack power | 0.500 | 0.480 | 0.480 | 0.490 | 0.550 | 0.150 |
| Spell damage | 1.10 | 1.50 | 1.60 | 1.80 | 2.00 | 0.360 |
| Holy damage | 1.10 | 1.50 | 1.60 | 1.80 | 2.00 | 0.360 |
| Crit (1%) | 1.90 | 3.20 | 4.60 | 6.80 | 9.00 | 2.80 |
| Hit (1%) | 2.30 | 3.60 | 2.70 | 3.70 | 6.00 | 2.00 |
| Spell crit (1%) | 0.023 | 0.330 | 0.350 | 0.530 | 1.30 | – |
| Haste (1%) | 2.00 | 2.00 | 2.00 | 2.00 | 2.00 | 2.00 |
| Expertise (1%) * | 2.07 | 3.24 | 2.43 | 3.33 | 5.40 | 1.80 |
| Armor penetration (1%) | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Weapon DPS | 7.10 | 6.90 | 6.70 | 6.80 | 7.80 | 2.00 |
| Mana per 5 s | 0.028 | – | 0.970 | 1.90 | 1.70 | – |
| Armor | 0.018 | 0.027 | 0.022 | 0.0050 | – | 0.027 |
| Defense | 0.120 | 0.260 | 0.240 | 0.190 | 0.270 | 0.620 |
| Dodge (1%) | – | – | – | – | – | 3.30 |
| Parry (1%) | – | – | – | – | – | 3.90 |
| Block (1%) | 0.290 | 0.590 | 0.620 | 4.90 | 7.80 | 2.40 |
| Block value | 0.160 | 0.660 | 0.680 | – | – | 1.00 |
| Health * | 0.033 | 0.025 | 0.027 | 0.013 | 0.019 | 0.067 |
| Mana * | 0.0006 | – | – | 0.042 | 0.044 | – |

#### Paladin Retribution

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.460 | 0.560 | 0.650 | 0.760 | 0.880 | 0.910 |
| Stamina | 0.610 | 1.00 | 0.970 | 0.750 | 1.00 | 0.200 |
| Intellect | 0.031 | – | 0.063 | 0.620 | 0.840 | 1.20 |
| Spirit | 0.210 | 0.240 | 0.470 | 0.720 | 0.490 | – |
| Attack power | 0.500 | 0.500 | 0.500 | 0.460 | 0.460 | 0.460 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.20 | 1.10 | 1.60 |
| Holy damage | 1.00 | 1.00 | 1.00 | 1.20 | 1.10 | 1.60 |
| Crit (1%) | 2.20 | 3.10 | 5.50 | 8.70 | 11.0 | 20.0 |
| Hit (1%) | 2.90 | 4.60 | 6.70 | 9.10 | 12.0 | 15.0 |
| Spell crit (1%) | 0.066 | 0.150 | 0.260 | 0.230 | 0.500 | 1.90 |
| Haste (1%) * | 1.32 | 1.86 | 3.30 | 5.22 | 6.60 | 12.0 |
| Expertise (1%) * | 2.61 | 4.14 | 6.03 | 8.19 | 10.8 | 13.5 |
| Armor penetration (1%) * | 0.621 | 0.872 | 1.55 | 2.91 | 4.26 | 7.73 |
| Weapon DPS | 7.10 | 7.00 | 6.70 | 6.30 | 6.40 | 6.10 |
| Mana per 5 s | 0.058 | – | 0.870 | 0.950 | 0.930 | 0.093 |
| Armor | 0.029 | 0.035 | 0.037 | 0.026 | 0.037 | – |
| Health * | 0.041 | 0.067 | 0.065 | 0.050 | 0.067 | 0.013 |
| Mana * | 0.0018 | – | 0.0037 | 0.041 | 0.055 | 0.078 |

#### Hunter Beast Mastery

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.011 | 0.0065 | 0.012 | 0.0050 | 0.0090 | 0.200 |
| Intellect | 0.390 | 0.260 | 0.190 | 0.170 | 0.550 | 0.480 |
| Spirit | 0.550 | 0.640 | 1.10 | 1.40 | 1.10 | 0.081 |
| Attack power | 0.0035 | 0.0030 | 0.0010 | 0.0020 | 0.0020 | – |
| Ranged attack power | 0.410 | 0.410 | 0.410 | 0.400 | 0.390 | 0.380 |
| Crit (1%) | 2.00 | 3.40 | 4.80 | 7.80 | 10.0 | 13.0 |
| Hit (1%) | 2.50 | 4.40 | 5.60 | 8.00 | 10.0 | 15.0 |
| Haste (1%) * | 1.40 | 2.38 | 3.36 | 5.46 | 7.00 | 9.10 |
| Expertise (1%) * | 0.125 | 0.220 | 0.280 | 0.400 | 0.500 | 0.750 |
| Armor penetration (1%) * | 0.565 | 0.956 | 1.35 | 2.61 | 3.87 | 5.03 |
| Weapon DPS | 0.048 | 0.200 | 0.200 | 0.190 | 0.210 | 0.290 |
| Ranged weapon DPS | 3.60 | 4.00 | 4.00 | 3.70 | 3.60 | 2.90 |
| Mana per 5 s | 1.40 | 2.30 | 2.70 | 3.30 | 2.70 | 0.240 |
| Armor | 0.0015 | 0.0015 | 0.0020 | 0.0010 | 0.0010 | – |
| Health * | 0.0007 | 0.0004 | 0.0008 | 0.0003 | 0.0006 | 0.013 |
| Mana * | 0.026 | 0.017 | 0.013 | 0.011 | 0.037 | 0.032 |

#### Hunter Marksmanship

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.0045 | – | 0.0010 | 0.0010 | 0.0005 | 0.200 |
| Intellect | 0.560 | 0.610 | 0.580 | 0.570 | 0.550 | 0.570 |
| Spirit | 0.670 | 0.850 | 1.20 | 1.30 | 1.20 | 0.010 |
| Attack power | 0.0040 | 0.0080 | 0.011 | 0.018 | 0.012 | – |
| Ranged attack power | 0.410 | 0.390 | 0.390 | 0.380 | 0.380 | 0.380 |
| Crit (1%) | 2.00 | 4.00 | 5.60 | 8.20 | 10.0 | 12.0 |
| Hit (1%) | 2.40 | 5.20 | 6.40 | 8.50 | 11.0 | 11.0 |
| Haste (1%) * | 1.40 | 2.80 | 3.92 | 5.74 | 7.00 | 8.40 |
| Expertise (1%) * | 0.109 | 0.236 | 0.291 | 0.386 | 0.500 | 0.500 |
| Armor penetration (1%) * | 0.565 | 1.13 | 1.58 | 2.75 | 3.87 | 4.64 |
| Weapon DPS | 0.051 | 0.110 | 0.160 | 0.250 | 0.380 | 0.270 |
| Ranged weapon DPS | 3.50 | 3.70 | 3.60 | 3.40 | 3.20 | 3.20 |
| Mana per 5 s | 1.80 | 2.90 | 2.80 | 2.90 | 2.80 | 0.065 |
| Armor | 0.0010 | 0.0010 | 0.0010 | 0.0010 | 0.0010 | – |
| Health * | 0.0003 | – | 0.0001 | 0.0001 | 0.0000 | 0.013 |
| Mana * | 0.037 | 0.041 | 0.039 | 0.038 | 0.037 | 0.038 |

#### Hunter Survival

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.0050 | 0.0010 | 0.0050 | 0.0050 | 0.0050 | 0.200 |
| Intellect | 0.450 | 0.110 | 0.068 | 0.110 | 0.099 | 0.440 |
| Spirit | 0.650 | 0.610 | 0.620 | 0.620 | 0.510 | – |
| Attack power | 0.0050 | 0.0040 | 0.0060 | 0.010 | 0.0035 | – |
| Ranged attack power | 0.410 | 0.410 | 0.410 | 0.340 | 0.350 | 0.340 |
| Crit (1%) | 2.00 | 3.30 | 4.80 | 6.40 | 7.60 | 9.40 |
| Hit (1%) | 2.30 | 1.10 | 0.910 | 1.20 | 1.30 | 6.30 |
| Haste (1%) * | 1.40 | 2.31 | 3.36 | 4.48 | 5.32 | 6.58 |
| Expertise (1%) * | 0.230 | 0.110 | 0.091 | 0.120 | 0.130 | 0.630 |
| Armor penetration (1%) * | 0.565 | 0.928 | 1.35 | 2.14 | 2.94 | 3.63 |
| Weapon DPS | 0.061 | 0.055 | 0.085 | 0.140 | 0.220 | 0.330 |
| Ranged weapon DPS | 3.40 | 3.90 | 3.80 | 3.20 | 3.30 | 3.00 |
| Mana per 5 s | 1.70 | 2.10 | 2.10 | 2.00 | 1.80 | 0.610 |
| Armor | 0.0010 | 0.0010 | 0.0010 | 0.0010 | 0.0010 | – |
| Health * | 0.0003 | 0.0001 | 0.0003 | 0.0003 | 0.0003 | 0.013 |
| Mana * | 0.030 | 0.0073 | 0.0045 | 0.0073 | 0.0066 | 0.029 |

#### Rogue Assassination

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.590 | 0.550 | 0.520 | 0.470 | 0.460 | 0.620 |
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.095 | 0.310 | 0.490 | 0.510 | 0.640 | 0.200 |
| Spirit | 0.180 | 0.460 | 0.450 | 0.520 | 0.370 | – |
| Attack power | 0.590 | 0.550 | 0.520 | 0.470 | 0.450 | 0.640 |
| Crit (1%) | 1.70 | 2.50 | 3.10 | 4.60 | 5.80 | 10.0 |
| Hit (1%) | 1.60 | 2.80 | 3.60 | 4.90 | 5.50 | 9.40 |
| Haste (1%) * | 1.02 | 1.50 | 1.86 | 2.76 | 3.48 | 6.00 |
| Expertise (1%) * | 1.44 | 2.52 | 3.24 | 4.41 | 4.95 | 8.46 |
| Armor penetration (1%) * | 0.480 | 0.703 | 0.875 | 1.54 | 2.24 | 3.87 |
| Weapon DPS | 6.20 | 5.40 | 4.50 | 3.50 | 3.50 | 4.50 |
| Armor | 0.0075 | 0.017 | 0.024 | 0.028 | 0.032 | – |
| Dodge (1%) | 0.240 | 0.880 | 1.60 | 2.20 | 3.00 | – |
| Health * | 0.0063 | 0.021 | 0.033 | 0.034 | 0.043 | 0.013 |

#### Rogue Combat

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.610 | 0.610 | 0.640 | 0.630 | 0.580 | 0.680 |
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.048 | 0.100 | 0.036 | 0.090 | 0.190 | 0.200 |
| Spirit | 0.120 | 0.290 | 0.230 | 0.390 | 0.320 | – |
| Attack power | 0.620 | 0.610 | 0.650 | 0.630 | 0.580 | 0.680 |
| Crit (1%) | 1.70 | 2.80 | 4.20 | 5.60 | 6.90 | 10.0 |
| Hit (1%) | 1.40 | 2.20 | 3.10 | 4.10 | 4.90 | 7.90 |
| Haste (1%) * | 1.02 | 1.68 | 2.52 | 3.36 | 4.14 | 6.00 |
| Expertise (1%) * | 1.26 | 1.98 | 2.79 | 3.69 | 4.41 | 7.11 |
| Armor penetration (1%) * | 0.480 | 0.788 | 1.19 | 1.88 | 2.67 | 3.87 |
| Weapon DPS | 7.00 | 6.90 | 6.50 | 5.40 | 5.20 | 5.90 |
| Armor | 0.0035 | 0.0085 | 0.0050 | 0.0090 | 0.014 | – |
| Dodge (1%) | 0.150 | 0.480 | 0.450 | 0.800 | 1.50 | – |
| Health * | 0.0032 | 0.0067 | 0.0024 | 0.0060 | 0.013 | 0.013 |

#### Rogue Subtlety

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.590 | 0.600 | 0.600 | 0.560 | 0.570 | 0.740 |
| Agility | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Stamina | 0.090 | 0.240 | 0.310 | 0.360 | 0.320 | 0.200 |
| Spirit | 0.180 | 0.340 | 0.330 | 0.330 | 0.280 | – |
| Attack power | 0.580 | 0.600 | 0.610 | 0.570 | 0.570 | 0.740 |
| Crit (1%) | 1.70 | 2.50 | 3.20 | 4.40 | 5.90 | 9.30 |
| Hit (1%) | 1.60 | 2.90 | 3.30 | 3.90 | 4.70 | 7.70 |
| Haste (1%) * | 1.02 | 1.50 | 1.92 | 2.64 | 3.54 | 5.58 |
| Expertise (1%) * | 1.44 | 2.61 | 2.97 | 3.51 | 4.23 | 6.93 |
| Armor penetration (1%) * | 0.480 | 0.703 | 0.903 | 1.47 | 2.28 | 3.60 |
| Weapon DPS | 6.10 | 6.40 | 6.10 | 5.60 | 5.70 | 7.80 |
| Armor | 0.0065 | 0.013 | 0.019 | 0.019 | 0.017 | – |
| Dodge (1%) | 0.230 | 0.650 | 1.10 | 1.80 | 2.00 | – |
| Health * | 0.0060 | 0.016 | 0.021 | 0.024 | 0.021 | 0.013 |

#### Priest Discipline

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| Intellect | 1.80 | 2.20 | 2.50 | 2.50 | 2.70 | 3.40 |
| Spirit | 0.200 | 0.520 | 0.810 | 0.840 | 0.930 | 1.20 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.20 | 2.60 | 4.20 | 4.60 | 2.30 | 5.90 |
| Haste (1%) * | 0.720 | 1.56 | 2.52 | 2.76 | 1.38 | 3.54 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 1.70 | 2.00 | 2.10 | 2.20 | 2.40 | 3.00 |
| Health * | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 |
| Mana * | 0.116 | 0.140 | 0.159 | 0.160 | 0.177 | 0.220 |

#### Priest Holy (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| Intellect | 1.80 | 2.30 | 2.80 | 2.00 | 2.30 | 1.90 |
| Spirit | 0.200 | 0.410 | 0.520 | 0.560 | 0.870 | 0.950 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.20 | 2.30 | 4.40 | 3.90 | 5.90 | 4.10 |
| Haste (1%) * | 0.720 | 1.38 | 2.64 | 2.34 | 3.54 | 2.46 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 1.70 | 2.20 | 2.70 | 1.90 | 2.20 | 1.80 |
| Health * | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 |
| Mana * | 0.116 | 0.148 | 0.178 | 0.127 | 0.146 | 0.122 |

#### Priest Shadow

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.750 | 0.520 | 0.420 | 0.094 | 0.120 | 0.200 |
| Intellect | 0.080 | 0.019 | 0.130 | 0.340 | 0.290 | 0.140 |
| Spirit | 0.075 | 0.220 | 0.440 | 0.780 | 0.900 | – |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Shadow damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.900 | 1.60 | 2.20 | 4.40 | 5.50 | 7.40 |
| Spell hit (1%) | 0.990 | 1.70 | 4.00 | – | 0.260 | 0.690 |
| Haste (1%) * | 1.20 | 2.13 | 2.93 | 5.87 | 7.33 | 9.87 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 8.10 | 7.10 | 5.80 | 0.110 | 0.060 | – |
| Mana per 5 s | 0.170 | 0.100 | 0.680 | 1.60 | 1.70 | – |
| Armor | 0.011 | 0.021 | 0.011 | 0.012 | 0.0045 | – |
| Health * | 0.050 | 0.035 | 0.028 | 0.0063 | 0.0080 | 0.013 |
| Mana * | 0.0022 | – | 0.0045 | 0.016 | 0.012 | 0.0010 |

#### Shaman Elemental

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 0.044 | 0.060 | 0.044 | 0.035 | 0.014 | 0.015 |
| Agility | 0.013 | 0.034 | 0.024 | 0.022 | 0.026 | – |
| Stamina | 0.053 | 0.250 | 0.045 | 0.073 | 0.270 | 0.200 |
| Intellect | 0.086 | 0.068 | 0.210 | 0.320 | 0.170 | 0.150 |
| Spirit | 0.230 | 0.220 | 0.310 | 0.470 | 0.570 | – |
| Attack power | 0.022 | 0.030 | 0.022 | 0.017 | 0.0070 | 0.0080 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Nature damage | 0.910 | 0.890 | 0.870 | 0.890 | 0.900 | 0.870 |
| Crit (1%) | 0.068 | 0.160 | 0.120 | 0.120 | 0.061 | 0.040 |
| Hit (1%) | 0.073 | 0.180 | 0.180 | 0.045 | – | – |
| Spell crit (1%) | 0.340 | 0.700 | 1.20 | 3.60 | 4.90 | 7.00 |
| Spell hit (1%) | 0.930 | 1.90 | 3.30 | – | – | – |
| Haste (1%) * | 0.272 | 0.560 | 0.960 | 2.88 | 3.92 | 5.60 |
| Weapon DPS | 0.320 | 0.430 | 0.300 | 0.240 | 0.100 | 0.084 |
| Mana per 5 s | 0.720 | 0.670 | 0.930 | 1.60 | 1.10 | – |
| Armor | 0.0025 | 0.0065 | 0.0040 | 0.0040 | 0.0090 | – |
| Health * | 0.0035 | 0.017 | 0.0030 | 0.0049 | 0.018 | 0.013 |
| Mana * | 0.0046 | 0.0028 | 0.012 | 0.016 | 0.0050 | 0.0022 |

#### Shaman Enhancement

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.220 | 0.430 | 0.730 | 0.610 | 0.810 | 0.980 |
| Stamina | 0.0095 | 0.700 | 0.260 | 0.120 | 0.350 | 0.200 |
| Intellect | 0.810 | 0.780 | 0.650 | 1.10 | 1.10 | 0.950 |
| Spirit | 0.870 | 0.660 | 1.40 | 1.60 | 1.60 | – |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 | 0.500 |
| Spell damage | 1.20 | 1.20 | 0.840 | 0.990 | 1.10 | 1.10 |
| Nature damage | 1.00 | 0.920 | 0.540 | 0.720 | 0.840 | 0.730 |
| Crit (1%) | 1.90 | 3.00 | 5.10 | 8.00 | 10.0 | 10.0 |
| Hit (1%) | 2.30 | 3.60 | 5.10 | 9.60 | 12.0 | 14.0 |
| Spell crit (1%) | 0.550 | 1.00 | 1.20 | 2.00 | 4.10 | 7.60 |
| Spell hit (1%) | 1.60 | 2.70 | 4.20 | – | – | – |
| Haste (1%) * | 1.14 | 1.80 | 3.06 | 4.80 | 6.00 | 6.00 |
| Expertise (1%) * | 2.07 | 3.24 | 4.59 | 8.64 | 10.8 | 12.6 |
| Armor penetration (1%) * | 0.537 | 0.844 | 1.44 | 2.68 | 3.87 | 3.87 |
| Weapon DPS | 7.10 | 7.00 | 6.80 | 6.70 | 6.80 | 7.00 |
| Mana per 5 s | 2.90 | 1.80 | 0.880 | 3.90 | 3.10 | – |
| Armor | 0.0005 | 0.041 | 0.027 | 0.0080 | 0.022 | – |
| Health * | 0.0006 | 0.047 | 0.017 | 0.0080 | 0.023 | 0.013 |
| Mana * | 0.052 | 0.050 | 0.041 | 0.070 | 0.068 | 0.055 |

#### Shaman Restoration (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| Intellect | 1.60 | 1.80 | 2.00 | 2.10 | 2.60 | 3.10 |
| Spirit | 0.210 | 0.550 | 0.650 | 0.700 | 0.900 | 1.10 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.10 | 2.40 | 4.10 | 5.10 | 7.90 | 11.0 |
| Haste (1%) * | 0.660 | 1.44 | 2.46 | 3.06 | 4.74 | 6.60 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 1.50 | 1.70 | 1.80 | 2.00 | 2.40 | 2.90 |
| Health * | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 |
| Mana * | 0.103 | 0.114 | 0.126 | 0.132 | 0.163 | 0.194 |

#### Mage Arcane

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.019 | 0.200 | 0.430 | 0.410 | 0.410 | 0.200 |
| Intellect | 0.130 | 0.320 | 0.520 | 0.590 | 0.710 | 1.90 |
| Spirit | 0.420 | 0.360 | 0.670 | 0.740 | 0.760 | 0.040 |
| Spell damage | 1.40 | 1.10 | 1.00 | 1.00 | 1.00 | 1.00 |
| Arcane damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.710 | 0.930 | 2.10 | 3.40 | 5.10 | 7.30 |
| Spell hit (1%) | 0.600 | 0.740 | – | – | – | – |
| Haste (1%) * | 0.568 | 0.744 | 1.68 | 2.72 | 4.08 | 5.84 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.700 | 0.320 | 0.077 | 0.083 | 0.230 | 0.035 |
| Mana per 5 s | 1.10 | 0.880 | 1.30 | 1.50 | 1.60 | 0.068 |
| Armor | 0.0005 | – | 0.0090 | 0.0080 | 0.015 | – |
| Health * | 0.0013 | 0.013 | 0.029 | 0.027 | 0.027 | 0.013 |
| Mana * | 0.0062 | 0.019 | 0.031 | 0.034 | 0.041 | 0.118 |

#### Mage Fire

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.077 | 0.520 | 0.790 | 1.00 | 0.930 | 0.200 |
| Intellect | 0.084 | – | – | 0.200 | 0.290 | 0.400 |
| Spirit | 0.170 | 0.190 | 0.170 | 0.230 | 0.260 | 0.034 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.10 | 1.10 | 1.10 |
| Fire damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.420 | 1.00 | 2.20 | 2.80 | 3.50 | 5.90 |
| Spell hit (1%) | 0.680 | 0.550 | 0.870 | 1.50 | 0.990 | 4.00 |
| Haste (1%) * | 0.336 | 0.800 | 1.76 | 2.24 | 2.80 | 4.72 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.780 | 0.770 | 0.420 | 0.450 | 0.530 | 0.068 |
| Mana per 5 s | 0.490 | 0.380 | 0.340 | 0.670 | 0.780 | 0.110 |
| Armor | 0.0050 | 0.020 | 0.036 | 0.035 | 0.031 | – |
| Health * | 0.0051 | 0.035 | 0.053 | 0.067 | 0.062 | 0.013 |
| Mana * | 0.0041 | 0.0085 | – | 0.0090 | 0.015 | 0.020 |

#### Mage Frost

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.190 | 0.220 | 0.480 | 0.130 | 0.110 | 0.200 |
| Intellect | 0.037 | 0.028 | 0.120 | 0.330 | 0.370 | 0.720 |
| Spirit | 0.130 | 0.160 | 0.270 | 0.600 | 0.580 | – |
| Spell damage | 1.10 | 1.00 | 1.00 | 1.00 | 1.10 | 1.50 |
| Frost damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 0.450 | 0.990 | 2.10 | 3.80 | 5.10 | 8.50 |
| Spell hit (1%) | 0.480 | – | – | – | – | – |
| Haste (1%) * | 0.360 | 0.792 | 1.68 | 3.04 | 4.08 | 6.80 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.800 | 0.560 | 1.20 | 0.920 | 0.630 | – |
| Mana per 5 s | 0.320 | 0.340 | 0.790 | 1.40 | 1.80 | – |
| Armor | 0.0040 | 0.011 | 0.016 | 0.0090 | 0.0090 | – |
| Health * | 0.013 | 0.015 | 0.032 | 0.0087 | 0.0073 | 0.013 |
| Mana * | 0.0009 | – | 0.0040 | 0.016 | 0.018 | 0.038 |

#### Warlock Affliction

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.460 | 0.220 | 0.200 | 0.130 | 0.078 | 0.200 |
| Intellect | 0.220 | 0.100 | 0.086 | 0.100 | 0.094 | 0.140 |
| Spirit | 0.048 | 0.033 | 0.063 | 0.200 | 0.097 | 0.048 |
| Spell damage | 1.20 | 1.20 | 1.20 | 1.10 | 1.10 | 1.00 |
| Shadow damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.50 | 2.60 | 3.30 | 3.10 | 4.30 | 3.60 |
| Spell hit (1%) | 0.520 | 0.620 | 0.610 | 0.490 | 0.550 | 1.10 |
| Haste (1%) * | 2.00 | 3.47 | 4.40 | 4.13 | 5.73 | 4.80 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 3.40 | 3.10 | 3.40 | 0.370 | 0.410 | 0.090 |
| Mana per 5 s | 0.130 | 0.044 | 0.300 | 0.400 | 0.180 | 0.051 |
| Armor | 0.0045 | 0.0035 | 0.0010 | – | – | – |
| Health * | 0.031 | 0.015 | 0.013 | 0.0087 | 0.0052 | 0.013 |
| Mana * | 0.0095 | 0.0004 | – | 0.0020 | 0.0008 | 0.0054 |

#### Warlock Demonology

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.220 | 0.310 | 0.310 | 0.590 | 0.540 | 0.200 |
| Intellect | 0.170 | 0.240 | 0.280 | 0.220 | 0.230 | 0.086 |
| Spirit | 0.043 | 0.110 | 0.290 | 0.410 | 0.290 | 0.055 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Fire damage | 0.270 | 0.440 | 0.540 | 0.340 | 0.300 | 0.400 |
| Shadow damage | 0.730 | 0.550 | 0.450 | 0.660 | 0.690 | 0.600 |
| Spell crit (1%) | 0.800 | 1.20 | 1.80 | 2.20 | 3.20 | 3.70 |
| Spell hit (1%) | 0.290 | 0.830 | 2.50 | 4.00 | 0.830 | 1.00 |
| Haste (1%) * | 1.07 | 1.60 | 2.40 | 2.93 | 4.27 | 4.93 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.180 | 0.370 | 0.520 | 0.380 | 0.360 | – |
| Mana per 5 s | 0.095 | 0.220 | 0.630 | 1.20 | 0.930 | – |
| Armor | 0.0030 | 0.010 | 0.013 | 0.019 | 0.017 | – |
| Health * | 0.015 | 0.021 | 0.021 | 0.039 | 0.036 | 0.013 |
| Mana * | 0.0086 | 0.013 | 0.015 | 0.011 | 0.011 | 0.0017 |

#### Warlock Destruction

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.190 | 0.130 | 0.056 | – | 0.160 | 0.200 |
| Intellect | 0.084 | 0.120 | 0.025 | 0.140 | 0.120 | 0.093 |
| Spirit | 0.0085 | 0.190 | 0.320 | 0.330 | 0.190 | – |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Fire damage | 0.260 | 0.260 | 0.600 | 0.840 | 0.700 | 0.650 |
| Shadow damage | 0.690 | 0.770 | 0.420 | 0.190 | 0.290 | 0.360 |
| Spell crit (1%) | 0.800 | 1.40 | 2.90 | 3.00 | 3.70 | 7.90 |
| Spell hit (1%) | – | 0.330 | 0.460 | 0.400 | 0.330 | 2.40 |
| Haste (1%) * | 0.640 | 1.12 | 2.32 | 2.40 | 2.96 | 6.32 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Ranged weapon DPS | 0.380 | 0.260 | 0.170 | 0.330 | 0.350 | 0.0020 |
| Mana per 5 s | – | 0.330 | 0.700 | 0.550 | 0.640 | – |
| Armor | 0.0030 | 0.0030 | – | – | – | – |
| Health * | 0.013 | 0.0087 | 0.0037 | 0.0070 | 0.011 | 0.013 |
| Mana * | 0.0029 | 0.0046 | – | 0.0048 | 0.0033 | – |

#### Druid Balance

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.400 | 0.200 | 0.086 | 0.110 | 0.130 | 0.200 |
| Intellect | 0.150 | 0.036 | 0.160 | 0.150 | 0.100 | 0.120 |
| Spirit | 0.054 | 0.150 | 0.130 | 0.170 | 0.240 | 0.027 |
| Spell damage | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Arcane damage | 0.200 | 0.900 | 0.630 | 0.660 | 0.580 | 0.770 |
| Nature damage | 0.800 | 0.085 | 0.290 | 0.360 | 0.420 | 0.250 |
| Spell crit (1%) | 0.340 | 0.790 | 1.30 | 2.30 | 2.80 | 4.60 |
| Spell hit (1%) | 0.710 | – | – | – | – | 3.70 |
| Haste (1%) * | 0.272 | 0.632 | 1.04 | 1.84 | 2.24 | 3.68 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 0.500 | 0.230 | 0.380 | 0.580 | 0.560 | 0.085 |
| Armor | 0.025 | 0.011 | 0.0040 | 0.011 | 0.010 | – |
| Health * | 0.027 | 0.013 | 0.0057 | 0.0073 | 0.0087 | 0.013 |
| Mana * | 0.0088 | 0.0005 | 0.0082 | 0.0065 | 0.0031 | 0.0029 |

#### Druid Feral

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Strength | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Agility | 0.240 | 0.780 | 0.940 | 1.20 | 1.20 | 0.950 |
| Stamina | 0.390 | – | – | 0.610 | 0.950 | 0.200 |
| Intellect | 0.280 | 0.036 | 0.017 | – | – | 0.086 |
| Spirit | 0.640 | 0.430 | 0.400 | 0.520 | 0.470 | – |
| Attack power | 0.500 | 0.500 | 0.500 | 0.500 | 0.450 | 0.460 |
| Crit (1%) | 1.60 | 2.90 | 5.00 | 7.20 | 9.50 | 10.0 |
| Hit (1%) | 2.10 | 2.20 | 3.20 | 4.40 | 4.90 | 2.00 |
| Haste (1%) * | 0.960 | 1.74 | 3.00 | 4.32 | 5.70 | 6.00 |
| Expertise (1%) * | 1.89 | 1.98 | 2.88 | 3.96 | 4.41 | 1.80 |
| Armor penetration (1%) * | 0.452 | 0.816 | 1.41 | 2.41 | 3.68 | 3.87 |
| Weapon DPS | 7.10 | 5.90 | 5.30 | 4.90 | 4.30 | 4.00 |
| Mana per 5 s | 0.560 | 0.120 | 0.150 | 0.860 | 0.790 | 0.041 |
| Armor | 0.050 | 0.019 | 0.017 | 0.027 | 0.034 | – |
| Dodge (1%) | 0.570 | 0.730 | 0.800 | 1.70 | 2.30 | – |
| Health * | 0.026 | – | – | 0.041 | 0.063 | 0.013 |
| Mana * | 0.019 | 0.0024 | 0.0011 | – | – | 0.0057 |

#### Druid Restoration (healer)

| Stat | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---:|---:|---:|---:|---:|---:|
| Stamina | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| Intellect | 1.80 | 2.10 | 2.30 | 1.30 | 1.50 | 1.50 |
| Spirit | 0.280 | 0.580 | 0.850 | 1.60 | 1.80 | 1.90 |
| Healing | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 | 1.00 |
| Spell crit (1%) | 1.10 | 2.10 | 3.20 | 3.10 | 3.00 | 3.10 |
| Haste (1%) * | 0.660 | 1.26 | 1.92 | 1.86 | 1.80 | 1.86 |
| Weapon DPS | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 | 0.010 |
| Mana per 5 s | 1.70 | 2.00 | 2.20 | 1.20 | 1.40 | 1.50 |
| Health * | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 | 0.017 |
| Mana * | 0.116 | 0.135 | 0.147 | 0.082 | 0.096 | 0.097 |
