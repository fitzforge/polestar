-- Levelling value tiers for class trainer spells (used by QoL/Spells.lua
-- Spells.TrainerPlan and displayed by UI/TrainerPanel.lua).
--
-- Three tiers:
--   * "core"        -- Always buy every rank: primary damage, heals, survival,
--                      travel/armor proficiencies and key levelling buffs.
--                      Never auto-skipped as unused even if off the bars.
--   * "situational" -- Worth having for groups, dungeons or specific specs
--                      (sub-reasons: "group", "spec", "situational"). Listed
--                      under Skip by default with a short reason, one click to
--                      buy; if an earlier rank is already on the player's bars
--                      (or bars cannot be read confidently), higher ranks stay
--                      in Buy.
--   * "skip"        -- Not needed while levelling (tracking luxuries, vanity
--                      or niche utility). Listed under Skip with a short
--                      reason, one click to buy.
--
-- Spells absent from this table keep the default behaviour (Rank 1 in Buy;
-- higher ranks of known spells in Buy unless confidently absent from the bars).
--
-- Keyed strictly by numeric spell ID of each spell chain's root (the Rank 1
-- spell ID, or the lowest `prev` link present in QoL/ClassSpells.lua) so
-- lookups work in every client language.
--
--   QoL.SpellValue.Lookup(class, id, data) -> tier, reason  (or nil, nil)

local ADDON, ns = ...
local QoL = ns.QoL

local SpellValue = {}
QoL.SpellValue = SpellValue

-- Compact codes stored per spell ID.
local C = "core"
local S = "skip"
local G = "group"       -- situational: group / dungeon utility
local P = "spec"        -- situational: specific specs / builds
local U = "situational" -- situational: niche / PvP / occasional use

local BY_CLASS = {
	DRUID = {
		-- Core: primary damage, heals, survival, buffs and travel.
		-- Moonfire, Rejuvenation, Thorns and Wrath have two roots because
		-- intermediate ranks are absent from the trainer list.
		[5176] = C, [5178] = C,   -- Wrath
		[8921] = C, [8924] = C,   -- Moonfire
		[774] = C, [1058] = C,    -- Rejuvenation
		[5185] = C, [5187] = C,   -- Healing Touch
		[467] = C, [782] = C,     -- Thorns
		[1126] = C, [5232] = C,   -- Mark of the Wild
		[6807] = C,               -- Maul
		[8936] = C,               -- Regrowth
		[16864] = C,              -- Omen of Clarity
		[2912] = C,               -- Starfire
		[1082] = C,               -- Claw
		[1822] = C,               -- Rake
		[1079] = C,               -- Rip
		[22568] = C,              -- Ferocious Bite
		[5211] = C,               -- Bash
		[783] = C,                -- Travel Form
		[1850] = C,               -- Dash
		[9634] = C,               -- Dire Bear Form
		[29166] = C,              -- Innervate
		[22812] = C,              -- Barkskin
		[22842] = C,              -- Frenzied Regeneration
		[2893] = C,               -- Abolish Poison
		[407995] = C,             -- Primal Bite (talent)
		[5570] = C,               -- Insect Swarm (talent)
		[408120] = C,             -- Wild Growth (talent)
		[16689] = C,              -- Nature's Grasp (talent)
		-- Situational: group / tank / positional / niche.
		[770] = U,                -- Faerie Fire
		[779] = P,                -- Swipe
		[99] = P,                 -- Demoralizing Roar
		[5209] = G,               -- Challenging Roar
		[414644] = P,             -- Lacerate
		[5221] = P,               -- Shred
		[8998] = G,               -- Cower
		[20484] = G,              -- Rebirth
		[437138] = G,             -- Revive
		[740] = G,                -- Tranquility
		[2782] = G,               -- Remove Curse
		[16914] = U,              -- Hurricane
		[2637] = U,               -- Hibernate
		-- Skip: not needed while levelling.
		[2908] = S,               -- Soothe Animal
		[5225] = S,               -- Track Humanoids
		[20719] = S,              -- Feline Grace
	},

	HUNTER = {
		-- Core: ranged damage, aspects, pet care, survival and armor.
		[1978] = C,               -- Serpent Sting
		[3044] = C,               -- Arcane Shot
		[1130] = C,               -- Hunter's Mark
		[5116] = C,               -- Concussive Shot
		[13163] = C,              -- Aspect of the Monkey
		[13165] = C,              -- Aspect of the Hawk
		[5118] = C,               -- Aspect of the Cheetah
		[136] = C,                -- Mend Pet
		[2643] = C,               -- Multi-Shot
		[19434] = C,              -- Aimed Shot
		[3045] = C,               -- Rapid Fire
		[5384] = C,               -- Feign Death
		[8737] = C,               -- Mail
		[1499] = C,               -- Freezing Trap
		[1299346] = C,            -- Trueshot Aura (talent)
		[1293241] = C,            -- Summon Hawk (talent)
		[1310687] = C,            -- Sniper Shot (talent)
		[19306] = C,              -- Counterattack (talent)
		-- Situational: group threat, traps and PvP/niche stings.
		[20736] = G,              -- Distracting Shot
		[781] = G,                -- Disengage
		[13159] = G,              -- Aspect of the Pack
		[20043] = G,              -- Aspect of the Wild
		[13809] = U,              -- Frost Trap
		[13795] = U,              -- Immolation Trap
		[13813] = U,              -- Explosive Trap
		[1510] = U,               -- Volley
		[3043] = U,               -- Scorpid Sting
		[3034] = U,               -- Viper Sting
		[1513] = U,               -- Scare Beast
		[1495] = U,               -- Mongoose Bite
		[1543] = U,               -- Flare
		-- Skip: scouting and optional tracking luxuries.
		[6197] = S,               -- Eagle Eye
		[1002] = S,               -- Eyes of the Beast
		[1462] = S,               -- Beast Lore
		[19884] = S,              -- Track Undead
		[19885] = S,              -- Track Hidden
		[19880] = S,              -- Track Elementals
		[19878] = S,              -- Track Demons
		[19882] = S,              -- Track Giants
		[19879] = S,              -- Track Dragonkin
	},

	MAGE = {
		-- Core: primary nukes, conjures, armors, control and mobility.
		[116] = C,                -- Frostbolt
		[133] = C,                -- Fireball
		[2136] = C,               -- Fire Blast
		[1459] = C,               -- Arcane Intellect
		[5504] = C,               -- Conjure Water
		[587] = C,                -- Conjure Food
		[168] = C,                -- Frost Armor
		[7302] = C,               -- Ice Armor
		[6117] = C,               -- Mage Armor
		[122] = C,                -- Frost Nova
		[118] = C,                -- Polymorph
		[1953] = C,               -- Blink
		[12051] = C,              -- Evocation
		[120] = C,                -- Cone of Cold
		[10] = C,                 -- Blizzard
		[1449] = C,               -- Arcane Explosion
		[2139] = C,               -- Counterspell
		[759] = C,                -- Conjure Mana Agate
		[3552] = C,               -- Conjure Mana Jade
		[10053] = C,              -- Conjure Mana Citrine
		[10054] = C,              -- Conjure Mana Ruby
		[11426] = C,              -- Ice Barrier (talent)
		[11366] = C,              -- Pyroblast (talent)
		[11113] = C,              -- Blast Wave (talent)
		[1312002] = C,            -- Ice Lance (talent)
		[400574] = C,             -- Arcane Blast (talent)
		-- Situational: group dispels/buffs, wards and spec AoE.
		[604] = U,                -- Dampen Magic
		[1008] = G,               -- Amplify Magic
		[475] = G,                -- Remove Lesser Curse
		[543] = U,                -- Fire Ward
		[6143] = U,               -- Frost Ward
		[1463] = U,               -- Mana Shield
		[2120] = P,               -- Flamestrike
		[130] = U,                -- Slow Fall
	},

	PALADIN = {
		-- Core: seals, attacks, blessings, auras, heals, survival and armor.
		[10321] = C,              -- Judgement
		[635] = C,                -- Holy Light
		[679] = C,                -- Holy Strike
		[20154] = C,              -- Seal of Righteousness
		[21082] = C,              -- Seal of the Crusader
		[20375] = C,              -- Seal of Command (talent)
		[19740] = C,              -- Blessing of Might
		[19742] = C,              -- Blessing of Wisdom
		[20217] = C,              -- Blessing of Kings
		[465] = C,                -- Devotion Aura
		[7294] = C,               -- Retribution Aura
		[498] = C,                -- Divine Protection
		[642] = C,                -- Divine Shield
		[633] = C,                -- Lay on Hands
		[1022] = C,               -- Blessing of Protection
		[1044] = C,               -- Blessing of Freedom
		[853] = C,                -- Hammer of Justice
		[19750] = C,              -- Flash of Light
		[26573] = C,              -- Consecration
		[20165] = C,              -- Seal of Light
		[20166] = C,              -- Seal of Wisdom
		[750] = C,                -- Plate Mail
		[4987] = C,               -- Cleanse
		[24275] = C,              -- Hammer of Wrath
		[1311606] = C,            -- Holy Shock (talent)
		[20925] = C,              -- Holy Shield (talent)
		[1310911] = C,            -- Light's Vigil (talent)
		-- Situational: tanking, group/raid blessings and resistance auras.
		[25780] = P,              -- Righteous Fury
		[1311649] = P,            -- Seal of Fury
		[1038] = G,               -- Salvation
		[7328] = G,               -- Redemption
		[19977] = G,              -- Blessing of Light
		[6940] = G,               -- Blessing of Sacrifice
		[19746] = U,              -- Concentration Aura
		[19752] = G,              -- Divine Intervention
		[20164] = U,              -- Seal of Justice
		[2878] = U,               -- Turn Undead
		[2812] = U,               -- Holy Wrath
		[19876] = U,              -- Shadow Resistance Aura
		[19888] = U,              -- Frost Resistance Aura
		[19891] = U,              -- Fire Resistance Aura
		[25782] = G,              -- Greater Blessing of Might
		[25894] = G,              -- Greater Blessing of Wisdom
		[25898] = G,              -- Greater Blessing of Kings
		[25890] = G,              -- Greater Blessing of Light
		[25895] = G,              -- Mass Salvation
	},

	PRIEST = {
		-- Core: damage, heals, shields and buffs.
		[1243] = C,               -- Power Word: Fortitude
		[589] = C,                -- Shadow Word: Pain
		[17] = C,                 -- Power Word: Shield
		[585] = C,                -- Smite
		[139] = C,                -- Renew
		[8092] = C,               -- Mind Blast
		[588] = C,                -- Inner Fire
		[2050] = C,               -- Lesser Heal
		[2054] = C,               -- Heal
		[2061] = C,               -- Flash Heal
		[2060] = C,               -- Greater Heal
		[8122] = C,               -- Psychic Scream
		[14752] = C,              -- Divine Spirit
		[1309595] = C,            -- Shadow Word: Death
		[2944] = C,               -- Devouring Plague
		[6346] = C,               -- Fear Ward
		[527] = C,                -- Dispel Magic
		[15407] = C,              -- Mind Flay (talent)
		[15237] = C,              -- Holy Nova (talent)
		[401937] = C,             -- Binding Heal (talent)
		[402174] = C,             -- Penance (talent)
		[401859] = C,             -- Prayer of Mending (talent)
		-- Situational: group healing/threat/res, undead CC and PvP.
		[586] = G,                -- Fade
		[2006] = G,               -- Resurrection
		[596] = G,                -- Prayer of Healing
		[27681] = G,              -- Prayer of Spirit
		[9484] = U,               -- Shackle Undead
		[976] = U,                -- Shadow Protection
		[528] = U,                -- Cure Disease
		[552] = U,                -- Abolish Disease
		[605] = U,                -- Mind Control
		[8129] = U,               -- Mana Burn
		[13896] = U,              -- Feedback
		-- Skip: niche utility not needed while levelling.
		[453] = S,                -- Mind Soothe
		[2096] = S,               -- Mind Vision
		[1706] = S,               -- Levitate
	},

	ROGUE = {
		-- Core: builders, finishers, control, survival, passives and Instant Poison.
		[1784] = C,               -- Stealth
		[1752] = C,               -- Sinister Strike
		[2098] = C,               -- Eviscerate
		[5171] = C,               -- Slice and Dice
		[5277] = C,               -- Evasion
		[674] = C,                -- Dual Wield
		[3127] = C,               -- Parry
		[2983] = C,               -- Sprint
		[1776] = C,               -- Gouge
		[1766] = C,               -- Kick
		[1856] = C,               -- Vanish
		[1833] = C,               -- Cheap Shot
		[408] = C,                -- Kidney Shot
		[2094] = C,               -- Blind
		[1804] = C,               -- Pick Lock
		[8687] = C, [8691] = C, [11341] = C, [11342] = C, [11343] = C, -- Instant Poison II-VI
		[1310705] = C,            -- Mutilate (talent)
		-- Situational: dagger spec, group threat/debuffs and situational poisons.
		[53] = P,                 -- Backstab
		[8676] = P,               -- Ambush
		[703] = U,                -- Garrote
		[1943] = U,               -- Rupture
		[1966] = G,               -- Feint
		[8647] = G,               -- Expose Armor
		[1725] = U,               -- Distract
		[2835] = U, [2837] = U, [11357] = U, [11358] = U, -- Deadly Poison I-IV
		[3420] = U, [3421] = U,                           -- Crippling Poison I-II
		[5763] = U, [8694] = U, [11400] = U,              -- Mind-numbing Poison I-III
		[13220] = U, [13228] = U, [13229] = U, [13230] = U, -- Wound Poison I-IV
		-- Skip: trap utility and fall-damage luxury.
		[2836] = S,               -- Detect Traps
		[1842] = S,               -- Disarm Trap
		[1860] = S,               -- Safe Fall
	},

	SHAMAN = {
		-- Core: shocks, heals, weapon imbues, core totems, travel and armor.
		[403] = C,                -- Lightning Bolt
		[331] = C,                -- Healing Wave
		[8004] = C,               -- Lesser Healing Wave
		[8042] = C,               -- Earth Shock
		[8050] = C,               -- Flame Shock
		[8056] = C,               -- Frost Shock
		[324] = C,                -- Lightning Shield
		[8017] = C,               -- Rockbiter Weapon
		[8232] = C,               -- Windfury Weapon
		[2645] = C,               -- Ghost Wolf
		[556] = C,                -- Astral Recall
		[20608] = C,              -- Reincarnation
		[8737] = C,               -- Mail
		[8075] = C,               -- Strength of Earth Totem
		[8071] = C,               -- Stoneskin Totem
		[3599] = C,               -- Searing Totem
		[5675] = C,               -- Mana Spring Totem
		[5394] = C,               -- Healing Stream Totem
		[421] = C,                -- Chain Lightning
		[8835] = C,               -- Grace of Air Totem
		[36936] = C,              -- Totemic Recall
		[66842] = C,              -- Call of the Elements
		[2484] = C,               -- Earthbind Totem
		[8143] = C,               -- Tremor Totem
		[8177] = C,               -- Grounding Totem
		[408490] = C,             -- Lava Burst (talent)
		[408521] = C,             -- Riptide (talent)
		[16190] = C,              -- Mana Tide Totem (talent)
		-- Situational: group heals/totems, resistance totems and niche spells.
		[2008] = G,               -- Ancestral Spirit
		[1064] = G,               -- Chain Heal
		[8512] = G,               -- Windfury Totem
		[8227] = G,               -- Flametongue Totem
		[8166] = G,               -- Poison Cleansing Totem
		[8170] = G,               -- Disease Cleansing Totem
		[8181] = U,               -- Frost Resistance Totem
		[8184] = U,               -- Fire Resistance Totem
		[10595] = U,              -- Nature Resistance Totem
		[15107] = U,              -- Windwall Totem
		[8190] = U,               -- Magma Totem
		[8033] = U,               -- Frostbrand Weapon
		[370] = U,                -- Purge
		[5730] = U,               -- Stoneclaw Totem
		[66843] = U,              -- Call of the Ancestors
		[66844] = U,              -- Call of the Spirits
		-- Skip: scouting and reagent-gated movement luxuries.
		[6196] = S,               -- Far Sight
		[6495] = S,               -- Sentry Totem
		[131] = S,                -- Water Breathing
		[546] = S,                -- Water Walking
	},

	WARLOCK = {
		-- Core: primary DoTs, nukes, drains, pet sustain, survival and buffs.
		[686] = C,                -- Shadow Bolt
		[172] = C,                -- Corruption
		[348] = C,                -- Immolate
		[980] = C,                -- Bane of Agony
		[1454] = C,               -- Life Tap
		[689] = C,                -- Drain Life
		[687] = C,                -- Demon Skin
		[706] = C,                -- Demon Armor
		[5782] = C,               -- Fear
		[6201] = C,               -- Create Healthstone
		[693] = C,                -- Create Soulstone
		[755] = C,                -- Health Funnel
		[6789] = C,               -- Death Coil
		[5484] = C,               -- Howl of Terror
		[17877] = C,              -- Shadowburn (talent)
		[1293817] = C,            -- Conflagrate (talent)
		[18265] = C,              -- Siphon Life (talent)
		[412758] = C,             -- Incinerate (talent)
		-- Situational: group utility, niche curses and AoE/spec spells.
		[698] = G,                -- Ritual of Summoning
		[702] = U,                -- Curse of Weakness
		[704] = G,                -- Curse of Recklessness
		[440892] = G,             -- Curse of the Elements
		[1714] = U,               -- Curse of Tongues
		[710] = G,                -- Banish
		[5676] = P,               -- Searing Pain
		[5740] = U,               -- Rain of Fire
		[1949] = U,               -- Hellfire
		[5138] = U,               -- Drain Mana
		[6229] = U,               -- Shadow Ward
		[1098] = U,               -- Subjugate Demon
		[6353] = U,               -- Soul Fire
		[603] = G,                -- Bane of Doom
		-- Skip: scouting, tracking and off-hand stones not needed while levelling.
		[126] = S,                -- Eye of Kilrogg
		[5500] = S,               -- Sense Demons
		[132] = S,                -- Detect Invisibility
		[5697] = S,               -- Unending Breath
		[6366] = S,               -- Create Firestone
		[2362] = S,               -- Create Spellstone
	},

	WARRIOR = {
		-- Core: stances/rage, primary attacks, control, survival and armor.
		[6673] = C,               -- Battle Shout
		[100] = C,                -- Charge
		[78] = C,                 -- Heroic Strike
		[3127] = C,               -- Parry
		[1715] = C,               -- Hamstring
		[2687] = C,               -- Bloodrage
		[7384] = C,               -- Overpower
		[1310185] = C,            -- Tactical Mastery
		[7386] = C,               -- Sunder Armor
		[5308] = C,               -- Execute
		[845] = C,                -- Cleave
		[402927] = C,             -- Victory Rush
		[18499] = C,              -- Berserker Rage
		[1680] = C,               -- Whirlwind
		[6552] = C,               -- Pummel
		[750] = C,                -- Plate Mail
		[20252] = C,              -- Intercept
		[20230] = C,              -- Retaliation
		[871] = C,                -- Shield Wall
		[12294] = C,              -- Mortal Strike (talent)
		[23881] = C,              -- Bloodthirst (talent)
		[23922] = C,              -- Shield Slam (talent)
		-- Situational: tanking, shield-only and spec-specific attacks.
		[6572] = P,               -- Revenge
		[2565] = P,               -- Shield Block
		[72] = P,                 -- Shield Bash
		[694] = G,                -- Mocking Blow
		[1161] = G,               -- Challenging Shout
		[676] = U,                -- Disarm
		[1240193] = P,            -- Slam
	},
}

SpellValue.BY_CLASS = BY_CLASS

local function decode(code)
	if code == C then return "core", nil end
	if code == S then return "skip", "skip" end
	if code == G or code == P or code == U then return "situational", code end
	return nil, nil
end

-- Look up a spell's levelling tier and reason code by walking its rank chain
-- (`prev` links in `data.byId`) to the chain's root spell ID.
-- -> tier ("core" | "situational" | "skip" | nil), reason ("skip" | "group" | "spec" | "situational" | nil)
function SpellValue.Lookup(class, id, data)
	local tbl = class and BY_CLASS[class]
	if not (tbl and id) then return nil, nil end
	local cur = id
	local byId = data and data.byId
	for _ = 1, 16 do
		local code = tbl[cur]
		if code then return decode(code) end
		local e = byId and byId[cur]
		if not (e and e.prev and e.prev ~= 0 and e.prev ~= cur) then break end
		cur = e.prev
	end
	return nil, nil
end
