-- Leveling stat weights per class and talent spec, and what each class can
-- wear: Polestar's own. Gear advice uses them where a spec has no level band
-- (Gear.WEIGHT_BANDS, SpecData.lua), and in every band for Forever's own
-- ratings, which no simulation has (haste, expertise, armorPen; #1529). A
-- player changes them for themselves with Adjust weights (Adjust.lua).
--
-- Checked against Forever's own client tables (build 1.60.1.70862, read with
-- `forge gamedata`), which agree with the Classic formulas below:
--   * ChrClasses: attack power per Strength 2 (Warrior, Paladin, Shaman,
--     Druid) or 1 (Hunter, Rogue, casters), per Agility 1 (Hunter, Rogue),
--     ranged attack power per Agility 2 (Warrior, Hunter, Rogue: Warriors and
--     Rogues get 2 in Forever, 1 in Classic; no spec here weighs it).
--   * PlayerExpectedStat: Agility per 1% crit at 60 is 20 (Warrior, Paladin,
--     Priest, Shaman, Mage, Warlock, Druid), 29 (Rogue), 53 (Hunter);
--     Intellect per 1% spell crit about 60; 10 health per Stamina. Both
--     conversions are much richer at low level (4 Agility per 1% for a level
--     1 Warrior), and so is every percent's worth to a character that deals
--     and takes little damage, which is why the weights do not change by level.
--   * gametables/combatratings.txt: rating points per 1%, the same at every
--     level: crit 14, hit 10, haste 10, expertise 10, armor penetration 10,
--     dodge 12, parry 15, block 5; 1 defense rating is 1 defense skill. Gear.lua
--     (live item stats) and the item data divide a rating by these, so the
--     weights below stay per 1%. Forever unifies hit and crit: a plain hit or
--     crit rating counts for melee, ranged and spells.
--
-- Forever's ratings Classic does not have, per 1%, set from the spec's own
-- crit and hit weights:
--   * haste: faster swings or casts. A melee spec's specials are not hasted,
--     so 1% haste is about 0.6 of 1% crit (0.7 for a Hunter, whose damage is
--     mostly Auto Shot); a caster's about 0.8 of 1% spell crit (mana runs out
--     sooner while levelling), more for specs whose crit counts for little
--     (Shadow, Affliction, Demonology); a healer's about 0.6.
--   * expertise: 1% less dodge (and parry from the front) is about 0.9 of 1%
--     hit for melee; next to nothing for a Hunter, nothing for casters.
--   * armorPen: 1% of a mob's armor ignored is worth about a third of 1% crit
--     to physical damage (levelling mobs' armor takes 15-35% off a hit).
--
-- Worked out per level band at the player's level (Gear.WeightsFor; every
-- formula and the weights it gives at levels 10 to 60 are in
-- docs/gear-weights.md). The tables below keep their own values for these as
-- the reference the formulas replace:
--   * health = Stamina's weight / 15 (Forever's 1 December 2026 hotfix:
--     15 health per point of Stamina above 20, was 10).
--   * mana = (Intellect's weight - spell crit's weight / Intellect per 1%
--     spell crit at the level) / 15, for the classes with mana: what is left
--     of a point of Intellect once its spell crit is taken out, over the 15
--     mana it gives (Gear.IntPerSpellCrit).
--   * haste and expertise: the band's crit (spell crit for casters and
--     healers) and hit times the spec's own haste-to-crit and expertise-to-hit
--     ratios here, so a band that weighs crit lower weighs haste lower too.
--   * armorPen: the band's crit times the share of a hit a same-level mob's
--     armor takes (Gear.ArmorShare), for the specs that weigh physical crit.
--   Where a spec has no weight a formula needs (Protection Paladin's crit),
--   the value here stays.
--
-- How the numbers were set. One point of the spec's main stat is ~1.0 and
-- everything else is "worth this many points of it" while levelling (solo
-- questing first, dungeons second):
--   * Melee attack power: Warrior/Paladin/Shaman/Druid get 2 AP per Strength,
--     Rogues and Hunters 1 AP per Strength and 1 AP per Agility (Hunters also
--     2 ranged AP per Agility). 14 AP = 1 weapon DPS, so 1 weapon DPS is worth
--     ~7 Strength to a Warrior; less for hybrids that also cast.
--   * Agility: crit (about 1% per 20 Agility for Warriors/Paladins/Druids at
--     60, 29 for Rogues, 53 for Hunters, better at low level) plus 2 armor.
--   * Stamina: 10 health. Valued higher for solo survival than raid lists do.
--   * Intellect: 15 mana and a little spell crit. Spirit: out-of-combat
--     regeneration (the 5-second rule), worth a lot to Priests, Mages and
--     Warlocks while levelling, little to melee.
--   * Percent stats (crit, hit, spellCrit, spellHit, dodge, parry, block) are
--     per 1%; mp5/hp5 per point per 5 seconds; weapon DPS per 1 DPS.
--   * dps = the melee weapon's DPS (main hand, or the off hand's when a scale
--     has no ohDps: half, its damage penalty), ohDps = the off hand's own
--     weight (Pawn's OffHandDps, Forever Leveling BiS's weights), rdps = the
--     ranged slot's DPS (bows, guns, crossbows, thrown, wands). Feral has no
--     dps here: Gear.WeightsFor gives it 14x its attack power weight, since
--     Forever's forms hit with the weapon's DPS.
--   * sp = spell damage of every school, spFire etc. = one school only, heal =
--     healing. Classic +spell-power items carry both sp and heal, so damage
--     specs read the sp half and healers the heal half.
--   * spellPen = spell penetration, per point of the target's resistance it
--     takes away (a flat amount, not a rating; #4301). No spec weighs it here:
--     it only counts against a mob that resists the spell's school, and most
--     levelling mobs resist none, so its worth depends on how many do. Items
--     still carry it and a player can weigh it (Adjust weights, a Pawn scale's
--     SpellPenetration).

local ADDON, ns = ...

local Gear = ns.Gear or {}
ns.Gear = Gear

-- Stat keys a weight table may use (also the canonical item stat keys).
Gear.STAT_KEYS = {
	"str", "agi", "sta", "int", "spi", "armor", "health", "mana",
	"ap", "rap", "sp", "spArcane", "spFire", "spFrost", "spHoly", "spNature", "spShadow", "heal",
	"crit", "hit", "spellCrit", "spellHit", "mp5", "hp5", "defense", "dodge", "parry", "block", "blockValue",
	"haste", "expertise", "armorPen", "spellPen",
	"dps", "ohDps", "rdps",
}

-- Specs in talent order: Forever's talent columns left to right, the same as
-- the talent-tab (C_SpecializationInfo) index. `names` are the enUS column
-- names, matched first; the position is the fallback (other languages).
-- `default` is the usual levelling spec, used before any talent point is spent.
Gear.CLASSES = {
	WARRIOR = { bit = 1, default = "arms", specs = {
		{ key = "arms", label = "Arms", names = { "arms" } },
		{ key = "fury", label = "Fury", names = { "fury" } },
		{ key = "protection", label = "Protection (tank)", names = { "protection" } },
	} },
	PALADIN = { bit = 2, default = "retribution", specs = {
		{ key = "holy", label = "Holy (healer)", names = { "holy" } },
		{ key = "protection", label = "Protection (tank)", names = { "protection" } },
		{ key = "retribution", label = "Retribution", names = { "retribution" } },
	} },
	HUNTER = { bit = 4, default = "beastmastery", specs = {
		{ key = "beastmastery", label = "Beast Mastery", names = { "beastmastery" } },
		{ key = "marksmanship", label = "Marksmanship", names = { "marksmanship" } },
		{ key = "survival", label = "Survival", names = { "survival" } },
	} },
	ROGUE = { bit = 8, default = "combat", specs = {
		{ key = "assassination", label = "Assassination", names = { "assassination" } },
		{ key = "combat", label = "Combat", names = { "combat" } },
		{ key = "subtlety", label = "Subtlety", names = { "subtlety" } },
	} },
	PRIEST = { bit = 16, default = "shadow", specs = {
		{ key = "discipline", label = "Discipline", names = { "discipline" } },
		{ key = "holy", label = "Holy (healer)", names = { "holy" } },
		{ key = "shadow", label = "Shadow", names = { "shadow" } },
	} },
	SHAMAN = { bit = 64, default = "enhancement", specs = {
		{ key = "elemental", label = "Elemental", names = { "elemental" } },
		{ key = "enhancement", label = "Enhancement", names = { "enhancement" } },
		{ key = "restoration", label = "Restoration (healer)", names = { "restoration" } },
	} },
	MAGE = { bit = 128, default = "frost", specs = {
		{ key = "arcane", label = "Arcane", names = { "arcane" } },
		{ key = "fire", label = "Fire", names = { "fire" } },
		{ key = "frost", label = "Frost", names = { "frost" } },
	} },
	WARLOCK = { bit = 256, default = "affliction", specs = {
		{ key = "affliction", label = "Affliction", names = { "affliction" } },
		{ key = "demonology", label = "Demonology", names = { "demonology" } },
		{ key = "destruction", label = "Destruction", names = { "destruction" } },
	} },
	DRUID = { bit = 1024, default = "feral", specs = {
		{ key = "balance", label = "Balance", names = { "balance" } },
		{ key = "feral", label = "Feral", names = { "feral", "feralcombat" } },
		{ key = "restoration", label = "Restoration (healer)", names = { "restoration" } },
	} },
}

-- The game's numbers behind the formula weights (Gear.WeightsFor):
Gear.HEALTH_PER_STA = 15 -- Forever 1 December 2026 hotfix: 15 health per Stamina above 20 (was 10)
Gear.MANA_PER_INT = 15 -- each point of Intellect past the first 20
-- Intellect per 1% spell crit at level 60; at level L it takes
-- (0.2 + 0.8 (L - 1) / 59) of that (Classic's formula, as the community
-- TrinityCore server for Forever has it). Warriors and Rogues have no mana.
local INT_PER_SPELL_CRIT = { MAGE = 59.5, PRIEST = 59.2, WARLOCK = 60.6, DRUID = 60, SHAMAN = 59.5, PALADIN = 54, HUNTER = 60 }
-- A same-level melee mob's armor at levels 1 to 60 (the Forever TrinityCore
-- world database's Classic creature stats). It takes
-- armor / (armor + 400 + 85 x the attacker's level) off a physical hit.
local MOB_ARMOR = { 0, 0, 25, 60, 103, 156, 221, 297, 386, 492, 518, 552, 585, 619, 653, 688, 722, 755, 789, 822,
	858, 892, 925, 959, 992, 1026, 1061, 1093, 1127, 1160, 1194, 1229, 1261, 1296, 1328, 1434, 1546, 1661, 1785, 1914,
	2049, 2193, 2343, 2502, 2668, 2723, 2776, 2828, 2883, 2936, 2988, 3043, 3096, 3148, 3201, 3256, 3308, 3361, 3414, 3466 }

-- The share of a physical hit a same-level mob's armor takes at `level`.
function Gear.ArmorShare(level)
	level = math.max(1, math.min(#MOB_ARMOR, math.floor(tonumber(level) or 1)))
	local a = MOB_ARMOR[level]
	return a / (a + 400 + 85 * level)
end

-- Intellect per 1% spell crit for `class` at `level`; nil for a class
-- without mana.
function Gear.IntPerSpellCrit(class, level)
	local r = INT_PER_SPELL_CRIT[class]
	if not r then return nil end
	level = math.max(1, math.min(60, tonumber(level) or 1))
	return r * (0.2 + 0.8 * (level - 1) / 59)
end

Gear.WEIGHTS = {
	WARRIOR = {
		arms = { str = 1, agi = 0.6, sta = 0.5, spi = 0.1, armor = 0.02, ap = 0.5, crit = 10, hit = 9, dps = 7, rdps = 0.5,
			hp5 = 1, health = 0.05, defense = 0.2, dodge = 3, parry = 3, block = 0.3, blockValue = 0.05, haste = 6, expertise = 8.1, armorPen = 3 },
		fury = { str = 1, agi = 0.65, sta = 0.5, spi = 0.1, armor = 0.02, ap = 0.5, crit = 11, hit = 11, dps = 6.5, rdps = 0.5,
			hp5 = 1, health = 0.05, defense = 0.2, dodge = 3, parry = 3, haste = 6.6, expertise = 9.9, armorPen = 3.3 },
		protection = { sta = 1, str = 0.6, agi = 0.7, armor = 0.06, defense = 1.2, dodge = 12, parry = 12, block = 8, blockValue = 0.5,
			hit = 6, crit = 4, ap = 0.25, dps = 2.5, rdps = 0.3, hp5 = 1.5, health = 0.1, spi = 0.05, haste = 2, expertise = 5.4, armorPen = 1 },
	},
	PALADIN = {
		holy = { int = 1, heal = 0.65, sp = 0.15, spHoly = 0.1, mp5 = 2.2, spi = 0.5, sta = 0.45, spellCrit = 7, str = 0.15,
			armor = 0.005, dps = 0.5, health = 0.05, mana = 0.06, haste = 4.2 },
		protection = { sta = 1, armor = 0.05, defense = 1, dodge = 10, parry = 10, block = 6, blockValue = 0.4, str = 0.5, agi = 0.5,
			int = 0.4, sp = 0.5, spHoly = 0.5, spellHit = 4, hit = 4, mp5 = 1, dps = 2, health = 0.1, haste = 2, expertise = 3.6, armorPen = 1 },
		retribution = { str = 1, agi = 0.55, sta = 0.5, int = 0.35, spi = 0.15, armor = 0.02, ap = 0.5, crit = 9, hit = 9,
			sp = 0.3, spHoly = 0.3, mp5 = 1, dps = 7, hp5 = 0.5, health = 0.05, mana = 0.02, haste = 5.4, expertise = 8.1, armorPen = 2.7 },
	},
	HUNTER = {
		beastmastery = { agi = 1, rap = 0.45, ap = 0.5, crit = 10, hit = 10, rdps = 6.5, sta = 0.55, int = 0.35, spi = 0.2,
			str = 0.1, armor = 0.02, mp5 = 1.2, dps = 0.5, mana = 0.02, health = 0.05, haste = 7, expertise = 0.5, armorPen = 3 },
		marksmanship = { agi = 1, rap = 0.45, ap = 0.5, crit = 11, hit = 11, rdps = 7, sta = 0.5, int = 0.4, spi = 0.2,
			str = 0.1, armor = 0.02, mp5 = 1.2, dps = 0.5, mana = 0.02, health = 0.05, haste = 7.7, expertise = 0.5, armorPen = 3.3 },
		survival = { agi = 1.1, rap = 0.45, ap = 0.55, crit = 11, hit = 10, rdps = 6.5, sta = 0.55, int = 0.35, spi = 0.2,
			str = 0.15, armor = 0.02, mp5 = 1, dps = 1, mana = 0.02, health = 0.05, haste = 7.7, expertise = 1, armorPen = 3.3 },
	},
	ROGUE = {
		assassination = { agi = 1, str = 0.55, ap = 0.55, crit = 11, hit = 11, dps = 5.5, sta = 0.45, armor = 0.02, dodge = 2,
			rdps = 0.4, hp5 = 0.5, health = 0.05, spi = 0.05, haste = 6.6, expertise = 9.9, armorPen = 3.3 },
		combat = { agi = 1, str = 0.55, ap = 0.55, crit = 10, hit = 12, dps = 6, sta = 0.45, armor = 0.02, dodge = 2,
			rdps = 0.4, hp5 = 0.5, health = 0.05, spi = 0.05, haste = 6, expertise = 10.8, armorPen = 3 },
		subtlety = { agi = 1, str = 0.5, ap = 0.5, crit = 10, hit = 10, dps = 5.5, sta = 0.5, armor = 0.02, dodge = 2,
			rdps = 0.4, hp5 = 0.5, health = 0.05, spi = 0.05, haste = 6, expertise = 9, armorPen = 3 },
	},
	PRIEST = {
		discipline = { int = 1, spi = 0.8, heal = 0.55, sp = 0.45, mp5 = 2, sta = 0.5, spellCrit = 6, spellHit = 3, rdps = 2.5,
			armor = 0.005, mana = 0.06, health = 0.05, haste = 3.6 },
		holy = { int = 1, spi = 0.85, heal = 0.7, sp = 0.3, mp5 = 2.2, sta = 0.45, spellCrit = 6, rdps = 2, armor = 0.005,
			mana = 0.06, health = 0.05, haste = 3.6 },
		shadow = { int = 0.85, spi = 0.9, sta = 0.65, sp = 1, spShadow = 1, spellHit = 9, spellCrit = 3, mp5 = 1.8, rdps = 3,
			heal = 0.05, armor = 0.005, mana = 0.05, health = 0.06, haste = 4 },
	},
	SHAMAN = {
		elemental = { int = 1, sp = 0.9, spNature = 0.9, spFire = 0.3, spFrost = 0.2, spellCrit = 8, spellHit = 8, mp5 = 2,
			spi = 0.35, sta = 0.5, str = 0.2, agi = 0.15, armor = 0.01, dps = 1.5, mana = 0.06, health = 0.05, haste = 6.4 },
		enhancement = { str = 1, agi = 0.7, ap = 0.5, crit = 9, hit = 9, dps = 7, sta = 0.5, int = 0.35, spi = 0.15, armor = 0.02,
			mp5 = 1, sp = 0.15, spNature = 0.15, block = 0.3, health = 0.05, mana = 0.02, haste = 5.4, expertise = 8.1, armorPen = 2.7 },
		restoration = { int = 1, heal = 0.7, mp5 = 2.4, spi = 0.35, sta = 0.45, spellCrit = 6, sp = 0.1, armor = 0.005, dps = 0.5,
			mana = 0.06, health = 0.05, haste = 3.6 },
	},
	MAGE = {
		arcane = { int = 1, sp = 1.1, spArcane = 1.1, spFire = 0.4, spFrost = 0.4, spellCrit = 7, spellHit = 9, spi = 0.55,
			sta = 0.55, mp5 = 1.8, rdps = 1.5, armor = 0.005, mana = 0.07, health = 0.05, haste = 5.6 },
		fire = { int = 0.9, sp = 1.1, spFire = 1.1, spFrost = 0.2, spArcane = 0.2, spellCrit = 9, spellHit = 9, spi = 0.5,
			sta = 0.55, mp5 = 1.6, rdps = 1.5, armor = 0.005, mana = 0.06, health = 0.05, haste = 7.2 },
		frost = { int = 0.9, sp = 1.1, spFrost = 1.1, spFire = 0.2, spArcane = 0.2, spellCrit = 6, spellHit = 9, spi = 0.6,
			sta = 0.6, mp5 = 1.8, rdps = 1.5, armor = 0.005, mana = 0.06, health = 0.06, haste = 4.8 },
	},
	WARLOCK = {
		affliction = { sta = 0.8, int = 0.75, spi = 0.6, sp = 1, spShadow = 1, spFire = 0.2, spellHit = 9, spellCrit = 3,
			mp5 = 1, rdps = 2, armor = 0.005, health = 0.08, mana = 0.05, haste = 4 },
		demonology = { sta = 1, int = 0.75, spi = 0.55, sp = 0.85, spShadow = 0.85, spFire = 0.2, spellHit = 8, spellCrit = 3,
			mp5 = 1, rdps = 2, armor = 0.005, health = 0.1, mana = 0.05, haste = 4 },
		destruction = { sta = 0.7, int = 0.85, spi = 0.4, sp = 1, spShadow = 0.8, spFire = 0.6, spellHit = 9, spellCrit = 7,
			mp5 = 1, rdps = 2, armor = 0.005, health = 0.07, mana = 0.05, haste = 5.6 },
	},
	DRUID = {
		balance = { int = 1, sp = 0.9, spNature = 0.9, spArcane = 0.7, spellCrit = 6, spellHit = 8, spi = 0.5, sta = 0.5, mp5 = 2,
			heal = 0.1, armor = 0.005, mana = 0.06, health = 0.05, haste = 4.8 },
		feral = { str = 1, agi = 1, ap = 0.5, crit = 9, hit = 9, sta = 0.65, armor = 0.04, defense = 0.4, dodge = 6, int = 0.2,
			spi = 0.15, hp5 = 0.5, health = 0.07, haste = 5.4, expertise = 8.1, armorPen = 2.7 },
		restoration = { int = 1, heal = 0.7, spi = 0.65, mp5 = 2.2, sta = 0.45, spellCrit = 4, sp = 0.1, armor = 0.005,
			mana = 0.06, health = 0.05, haste = 2.4 },
	},
}

-- Armor and weapon proficiencies (Forever trainers; weapon skills a class
-- can train count as usable). Armor subclasses: 1 cloth, 2 leather, 3 mail,
-- 4 plate; `armorAt40` is the heavier type learned at level 40. Relics:
-- 7 libram, 8 idol, 9 totem. Weapon subclasses: 0/1 axe 1H/2H, 2 bow, 3 gun,
-- 4/5 mace 1H/2H, 6 polearm, 7/8 sword 1H/2H, 10 staff, 13 fist, 15 dagger,
-- 16 thrown, 18 crossbow, 19 wand. `dualWield` = the level Dual Wield is
-- trained (Spell 674 known also counts).
local function set(...)
	local t = {}
	for i = 1, select("#", ...) do t[select(i, ...)] = true end
	return t
end

Gear.PROFICIENCY = {
	WARRIOR = { armor = 3, armorAt40 = 4, shield = true, dualWield = 20, weapons = set(0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 13, 15, 16, 18) },
	PALADIN = { armor = 3, armorAt40 = 4, shield = true, relic = 7, weapons = set(0, 1, 4, 5, 6, 7, 8) },
	HUNTER = { armor = 2, armorAt40 = 3, dualWield = 20, weapons = set(0, 1, 2, 3, 6, 7, 8, 10, 13, 15, 16, 18) },
	ROGUE = { armor = 2, dualWield = 10, weapons = set(0, 2, 3, 4, 7, 13, 15, 16, 18) },
	PRIEST = { armor = 1, weapons = set(4, 10, 15, 19) },
	SHAMAN = { armor = 2, armorAt40 = 3, shield = true, relic = 9, weapons = set(0, 1, 4, 5, 10, 13, 15) },
	MAGE = { armor = 1, weapons = set(7, 10, 15, 19) },
	WARLOCK = { armor = 1, weapons = set(7, 10, 15, 19) },
	DRUID = { armor = 2, relic = 8, weapons = set(4, 5, 6, 10, 13, 15) },
}
