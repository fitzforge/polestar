-- Polestar.Gear: item metadata, vendor sell prices, and automatic
-- ForeverLevelingBiS integration for gear upgrade advice.
--
-- Polestar does not ship built-in stat weights or a custom scale engine.
-- When ForeverLevelingBiS is installed (Gear/FLB.lua), Polestar queries its
-- public API (ForeverLevelingBiS_API) at runtime to power quest reward
-- upgrade picks, bag upgrade arrows, equip prompts, route upgrades and item
-- tooltips. Without ForeverLevelingBiS, quest rewards still highlight and
-- pick the highest vendor sell price.
--
--   Gear.IsEnabled() -> bool
--   Gear.UsesFLB(min) -> bool: ForeverLevelingBiS's API is usable at version
--       `min` or later (1: bag arrows; 2: gains, scores, weights and spec)
--   Gear.CanScore() -> bool: ForeverLevelingBiS version 2 with GetGain is active
--   Gear.ScoreItem(link) -> score | nil (from ForeverLevelingBiS)
--   Gear.CompareToEquipped(link) -> result | nil
--       result = { score, old, new, delta, pct (nil for an empty slot), slot,
--                  usable, reason ("class"|"armor"|"weapon"|"skill"|"dualwield"|
--                  "profession"|nil), minLevel, equipped, empty, flbis,
--                  twoHand, pending }
--       Returns nil when ForeverLevelingBiS v2 is not active. Results are
--       cached per link and must be treated as read-only.
--   Gear.IsUpgrade(link) -> bool, delta, pct
--       Wearable now (level and proficiency) with a ForeverLevelingBiS gain
--       of at least 0.05 points (Gear.FLB_GAIN) and at least gear.minUpgrade
--       percent when a worn score is known.
--   Gear.FillsEmptySlot(link) -> bool
--       Wearable now into an empty slot with a non-negative ForeverLevelingBiS
--       gain.
--   Gear.PointsText(delta, pct) -> "+6.1 (+8%)", outsized
--   Gear.GainText(pct) -> "+12%", outsized
--   Gear.GetSpec() -> key, label, "flbis" | nil
--   Gear.GetWeights() -> weights | nil (from ForeverLevelingBiS)
--   Gear.GetWeightsInfo() -> info | nil (from ForeverLevelingBiS)
--   Gear.ScoredFor(short) -> "Scored by Forever Leveling BiS (Fury)" | nil
--   Gear.ShowWeightsSetting(): opens Settings > Questing > Rewards & gear > Gear advice
--   Gear.SellPrice(link) -> copper | nil
--   Gear.GetPlayer() -> { class, classID, level, race, raceID, faction } (read-only)
--   Gear.FLB: ForeverLevelingBiS's public API, guarded (FLB.lua)

local ADDON, ns = ...

local Gear = ns.Gear or {}
ns.Gear = Gear
local L = ns.L

local type, tonumber, tostring, pairs, ipairs, pcall, select = type, tonumber, tostring, pairs, ipairs, pcall, select
local floor = math.floor

-- Forever Leveling BiS's API (FLB.lua); never usable when that file is not loaded.
local FLB = Gear.FLB or { Version = function() return nil end, HasGain = function() return false end, Installed = function() return false end }

---------------------------------------------------------------------------
-- Class metadata and armor/weapon proficiencies
---------------------------------------------------------------------------

-- Class bits (for "Classes:" tooltip lines and ItemDB allow masks) and spec
-- labels (for ForeverLevelingBiS's "Scored by Forever Leveling BiS (%s)").
Gear.CLASSES = {
	WARRIOR = { bit = 1, specs = {
		{ key = "arms", label = "Arms" },
		{ key = "fury", label = "Fury" },
		{ key = "protection", label = "Protection (tank)" },
	} },
	PALADIN = { bit = 2, specs = {
		{ key = "holy", label = "Holy (healer)" },
		{ key = "protection", label = "Protection (tank)" },
		{ key = "retribution", label = "Retribution" },
	} },
	HUNTER = { bit = 4, specs = {
		{ key = "beastmastery", label = "Beast Mastery" },
		{ key = "marksmanship", label = "Marksmanship" },
		{ key = "survival", label = "Survival" },
	} },
	ROGUE = { bit = 8, specs = {
		{ key = "assassination", label = "Assassination" },
		{ key = "combat", label = "Combat" },
		{ key = "subtlety", label = "Subtlety" },
	} },
	PRIEST = { bit = 16, specs = {
		{ key = "discipline", label = "Discipline" },
		{ key = "holy", label = "Holy (healer)" },
		{ key = "shadow", label = "Shadow" },
	} },
	SHAMAN = { bit = 64, specs = {
		{ key = "elemental", label = "Elemental" },
		{ key = "enhancement", label = "Enhancement" },
		{ key = "restoration", label = "Restoration (healer)" },
	} },
	MAGE = { bit = 128, specs = {
		{ key = "arcane", label = "Arcane" },
		{ key = "fire", label = "Fire" },
		{ key = "frost", label = "Frost" },
	} },
	WARLOCK = { bit = 256, specs = {
		{ key = "affliction", label = "Affliction" },
		{ key = "demonology", label = "Demonology" },
		{ key = "destruction", label = "Destruction" },
	} },
	DRUID = { bit = 1024, specs = {
		{ key = "balance", label = "Balance" },
		{ key = "feral", label = "Feral" },
		{ key = "restoration", label = "Restoration (healer)" },
		{ key = "feral_tank", label = "Feral (Bear)" },
	} },
}

-- Armor and weapon proficiencies (Forever trainers; also read by Nav/Nearby.lua
-- for weapon masters and ammo vendors). Armor subclasses: 1 cloth, 2 leather,
-- 3 mail, 4 plate; `armorAt40` is the heavier type learned at level 40. Relics:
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

local CLASSES, PROFICIENCY = Gear.CLASSES, Gear.PROFICIENCY

---------------------------------------------------------------------------
-- Settings
---------------------------------------------------------------------------

ns.RegisterDefaults("gear", {
	enabled = true,
	tooltip = true,
	rewards = true,
	pickTooltip = true, -- "Best pick" on quest reward items' tooltips
	bagArrows = true, -- the upgrade arrow on bag items (Bags.lua)
	hideForPawn = false, -- no bag arrows while Pawn is installed (it draws its own)
	useFlbis = true, -- ForeverLevelingBiS's answers while it is installed (FLB.lua)
	minUpgrade = 1, -- percent
})

function Gear.IsEnabled()
	if ns.LiteMode and ns.LiteMode() then return false end
	return ns.Get("gear.enabled") and true or false
end

---------------------------------------------------------------------------
-- Client access (Forever 1.60.1 API). Secret values read as nil.
---------------------------------------------------------------------------

local Client = {}
Gear.Client = Client

local readable = ns.Compat.Readable

function Client.PlayerClass()
	if not UnitClass then return nil end
	local _, class, classID = UnitClass("player")
	return readable(class), readable(classID)
end

function Client.PlayerLevel()
	return (UnitLevel and readable(UnitLevel("player"))) or 1
end

-- -> race file ("Scourge"), race ID (ChrRaces), faction ("Alliance" | "Horde" | nil)
function Client.PlayerRace()
	if not UnitRace then return nil end
	local _, race, raceID = UnitRace("player")
	local faction = UnitFactionGroup and readable((UnitFactionGroup("player")))
	if faction ~= "Alliance" and faction ~= "Horde" then faction = nil end
	return readable(race), readable(raceID), faction
end

function Client.InventoryLink(slot)
	return GetInventoryItemLink and readable(GetInventoryItemLink("player", slot)) or nil
end

-- -> equipLoc, classID, subclassID, minLevel, quality (nil when unknown)
function Client.ItemInfo(link)
	if not C_Item then return nil end
	if C_Item.GetItemInfo then
		local ok, name, _, quality, _, minLevel, _, _, _, equipLoc, _, _, classID, subclassID = pcall(C_Item.GetItemInfo, link)
		if ok and name then return equipLoc, classID, subclassID, readable(minLevel), quality end
	end
	if C_Item.GetItemInfoInstant then
		local ok, id, _, _, equipLoc, _, classID, subclassID = pcall(C_Item.GetItemInfoInstant, link)
		if ok and id then return equipLoc, classID, subclassID end
	end
	return nil
end

-- The classes an item's tooltip says may use it, as a class mask (Gear.CLASSES'
-- bits): its "Classes: Paladin" line (ITEM_CLASSES_ALLOWED).
local CLASS_LINE = "^" .. (type(ITEM_CLASSES_ALLOWED) == "string" and ITEM_CLASSES_ALLOWED or "Classes: %s"):gsub("[%%%^%$%(%)%.%[%]%*%+%-%?]", "%%%0"):gsub("%%%%s", "(.+)") .. "$"
local classByName
local function classNames()
	if classByName then return classByName end
	classByName = {}
	for file, meta in pairs(CLASSES) do
		classByName[file:sub(1, 1) .. file:sub(2):lower()] = meta.bit
		for _, names in ipairs({ LOCALIZED_CLASS_NAMES_MALE, LOCALIZED_CLASS_NAMES_FEMALE }) do
			local name = type(names) == "table" and names[file]
			if type(name) == "string" then classByName[name] = meta.bit end
		end
	end
	return classByName
end
function Client.ItemClasses(link)
	local T = C_TooltipInfo
	local get = T and (type(link) == "number" and T.GetItemByID or T.GetHyperlink)
	if not get then return nil end
	local ok, data = pcall(get, link)
	local lines = ok and type(data) == "table" and data.lines
	if type(lines) ~= "table" then return nil end
	for _, l in ipairs(lines) do
		local text = type(l) == "table" and readable(l.leftText)
		local list = type(text) == "string" and text:match(CLASS_LINE)
		if list then
			local mask, names = 0, classNames()
			for name in list:gmatch("[^,]+") do
				local bit = names[name:match("^%s*(.-)%s*$")]
				if bit and mask % (bit * 2) < bit then mask = mask + bit end
			end
			return mask > 0 and mask or nil
		end
	end
	return nil
end

-- An item's vendor sell price in copper (0: it doesn't sell), nil while the
-- client hasn't cached it.
function Client.SellPrice(link)
	if not (C_Item and C_Item.GetItemInfo) then return nil end
	local ok, name, _, _, _, _, _, _, _, _, _, price = pcall(C_Item.GetItemInfo, link)
	if not (ok and name) then return nil end
	return tonumber(readable(price)) or 0
end

function Client.KnowsSpell(spellID)
	local C = ns.Compat
	return C and C.IsSpellKnown and C.IsSpellKnown(spellID) or false
end

---------------------------------------------------------------------------
-- Item facts
---------------------------------------------------------------------------

local EQUIP_LOC = {
	INVTYPE_HEAD = 1, INVTYPE_NECK = 2, INVTYPE_SHOULDER = 3, INVTYPE_BODY = 4, INVTYPE_CHEST = 5,
	INVTYPE_WAIST = 6, INVTYPE_LEGS = 7, INVTYPE_FEET = 8, INVTYPE_WRIST = 9, INVTYPE_HAND = 10,
	INVTYPE_FINGER = 11, INVTYPE_TRINKET = 12, INVTYPE_WEAPON = 13, INVTYPE_SHIELD = 14, INVTYPE_RANGED = 15,
	INVTYPE_CLOAK = 16, INVTYPE_2HWEAPON = 17, INVTYPE_BAG = 18, INVTYPE_TABARD = 19, INVTYPE_ROBE = 20,
	INVTYPE_WEAPONMAINHAND = 21, INVTYPE_WEAPONOFFHAND = 22, INVTYPE_HOLDABLE = 23, INVTYPE_AMMO = 24,
	INVTYPE_THROWN = 25, INVTYPE_RANGEDRIGHT = 26, INVTYPE_QUIVER = 27, INVTYPE_RELIC = 28,
}
Gear.EQUIP_LOC = EQUIP_LOC

-- Inventory type -> equipment slot(s). Missing types (shirt, tabard, bag,
-- ammo, quiver) are not scored.
local SLOTS_OF = {
	[1] = { 1 }, [2] = { 2 }, [3] = { 3 }, [5] = { 5 }, [20] = { 5 }, [6] = { 6 }, [7] = { 7 }, [8] = { 8 },
	[9] = { 9 }, [10] = { 10 }, [11] = { 11, 12 }, [12] = { 13, 14 }, [16] = { 15 },
	[13] = { 16, 17 }, [21] = { 16 }, [17] = { 16 }, [22] = { 17 }, [14] = { 17 }, [23] = { 17 },
	[15] = { 18 }, [25] = { 18 }, [26] = { 18 }, [28] = { 18 },
}
Gear.SLOTS_OF = SLOTS_OF

local EQUIPPED_SLOTS = { 1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18 }
local MAIN, OFF = 16, 17

local OFFHAND_INV = { [14] = true, [22] = true, [23] = true }
-- Armor-class items every class wears whatever their subclass says.
local ANY_ARMOR_INV = { [2] = true, [11] = true, [12] = true, [16] = true, [23] = true }
local DUAL_WIELD_SPELL = 674

local function itemID(link)
	if type(link) == "number" then return link end
	if type(link) ~= "string" then return nil end
	return tonumber(link:match("item:(%d+)")) or tonumber(link)
end
Gear.ItemID = itemID

-- Caches, keyed by link (or item ID). Wiped whenever the answer can change;
-- capped so browsing an auction house cannot grow them without bound.
local CACHE_CAP = 400
local infoCache, infoCount = {}, 0
local resultCache, resultCount = {}, 0
-- Item IDs whose client data an answer above was built from, since the
-- caches were last wiped for item data: GET_ITEM_INFO_RECEIVED for any other
-- item cannot change an answer (every item read goes through itemInfo or SellPrice).
local ASKED_CAP = 2000
local asked, askedCount = {}, 0

-- -> info = { id, link, inv, req, quality, class, subclass, allow, unique, skill, skillRank } | nil
local function buildInfo(link)
	local id = itemID(link)
	if not id then return nil end
	if not asked[id] then
		asked[id] = true
		askedCount = askedCount + 1
	end
	local rec = ns.ItemDB and ns.ItemDB.Get(id)
	local equipLoc, class, subclass, minLevel, quality = Client.ItemInfo(type(link) == "number" and ("item:" .. link) or link)
	local inv = (rec and rec.inv) or EQUIP_LOC[equipLoc or ""]
	if not (inv and SLOTS_OF[inv]) then return nil end
	return {
		id = id, link = link, inv = inv, quality = (rec and rec.quality) or quality,
		-- The client's required level wins whenever it answers, including 0.
		req = minLevel or (rec and rec.req) or 0,
		class = (rec and rec.class) or class, subclass = (rec and rec.subclass) or subclass,
		allow = rec and rec.allow or 0, unique = rec and rec.unique or false,
		skill = rec and rec.skill, skillRank = rec and rec.skillRank,
	}
end

local function itemInfo(link)
	local hit = infoCache[link]
	if hit ~= nil then return hit or nil end
	if infoCount >= CACHE_CAP then
		for k in pairs(infoCache) do infoCache[k] = nil end
		infoCount = 0
	end
	local info = buildInfo(link)
	-- No class list from Polestar.ItemDB (an item it has no entry for, #3785):
	-- the item's own "Classes:" line.
	if info and (info.allow or 0) == 0 then info.allow = Client.ItemClasses(link) or 0 end
	infoCache[link] = info or false
	infoCount = infoCount + 1
	return info
end
Gear.GetItemInfo = itemInfo

-- Gear.SellPrice(link) -> copper, or nil while the item isn't cached: the
-- client fetches it, and its arrival redoes gear advice (asked).
function Gear.SellPrice(link)
	local id = itemID(link)
	if not id then return nil end
	if not asked[id] then
		asked[id] = true
		askedCount = askedCount + 1
	end
	return Client.SellPrice(type(link) == "number" and ("item:" .. link) or link)
end

---------------------------------------------------------------------------
-- The character and ForeverLevelingBiS state
---------------------------------------------------------------------------

local player = { class = nil, classID = nil, level = 1, race = nil, raceID = nil, faction = nil }
local flbResolved = false
local specKey, flbLabel, flbWeights, flbWeightsInfo
local scoredText = {}

local function refreshPlayer()
	local class, classID = Client.PlayerClass()
	player.class, player.classID = class, classID
	player.level = Client.PlayerLevel()
	player.race, player.raceID, player.faction = Client.PlayerRace()
end

function Gear.GetPlayer()
	if not player.class then refreshPlayer() end
	return player
end

-- Re-read class, level, race and faction (login, and tests).
function Gear.RefreshPlayer()
	refreshPlayer()
	Gear.Invalidate("spec")
end

local function specByKey(class, key)
	local meta = class and CLASSES[class]
	if not meta then return nil end
	for i = 1, #meta.specs do
		if meta.specs[i].key == key then return meta.specs[i] end
	end
	return nil
end

local function resolveFLB()
	if not player.class then refreshPlayer() end
	flbResolved = true
	specKey, flbLabel, flbWeights, flbWeightsInfo = nil, nil, nil, nil
	scoredText[true], scoredText[false] = nil, nil
	local class = player.class
	if not (class and Gear.UsesFLB(2)) then return end
	local picked, itsSpec, setup, itsLabel = FLB.Spec(class)
	if picked then
		specKey, flbLabel = picked, itsLabel
	end
	local w, info = FLB.Weights(class, itsSpec, player.level, setup)
	if w then
		flbWeights, flbWeightsInfo = w, info
	end
end

-- Whether ForeverLevelingBiS's answers apply (FLB.lua): its API usable at
-- version `min` or later (1: bag arrows; 2: gains, scores, weights and spec).
function Gear.UsesFLB(min)
	if not Gear.IsEnabled() then return false end
	return (FLB.Version() or 0) >= (min or 1)
end

-- Whether ForeverLevelingBiS version 2's scoring (GetGain) is active.
function Gear.CanScore()
	return Gear.UsesFLB(2) and FLB.HasGain()
end

function Gear.GetSpec()
	if not flbResolved then resolveFLB() end
	if not specKey then return nil end
	local spec = specByKey(player.class, specKey)
	local label = flbLabel or (spec and spec.label) or nil
	return specKey, label, "flbis"
end

function Gear.GetWeights()
	if not flbResolved then resolveFLB() end
	return flbWeights
end

function Gear.GetWeightsInfo()
	if not flbResolved then resolveFLB() end
	return flbWeightsInfo
end

-- What scored the advice, said under tooltips, reward picks and the reward
-- panel's heading: "Scored by Forever Leveling BiS (Fury)" (short: without
-- the spec). nil when ForeverLevelingBiS v2 is not active.
function Gear.ScoredFor(short)
	if not Gear.CanScore() then return nil end
	short = short and true or false
	local text = scoredText[short]
	if not text then
		if short then
			text = L["Scored by Forever Leveling BiS"]
		else
			local key, label = Gear.GetSpec()
			local name = label and L[label] or key
			text = name and (L["Scored by Forever Leveling BiS (%s)"]):format(name) or L["Scored by Forever Leveling BiS"]
		end
		scoredText[short] = text
	end
	return text
end

-- Settings > Questing > Rewards & gear > Gear advice.
function Gear.ShowWeightsSetting()
	local UI = ns.UI
	if not (UI and UI.ShowOptions) then return end
	UI.ShowOptions("questing")
	local O = UI.Options
	if O and O.ShowSection then O.ShowSection("questing", L["Rewards & gear"], L["Gear advice"]) end
end

function Gear.PlayerLevel()
	return player.level
end

---------------------------------------------------------------------------
-- Usability
---------------------------------------------------------------------------

local function hasBit(mask, b)
	return floor(mask / b) % 2 == 1
end

local function canDualWield()
	local prof = PROFICIENCY[player.class]
	if prof and prof.dualWield and player.level >= prof.dualWield then return true end
	return Client.KnowsSpell(DUAL_WIELD_SPELL) and true or false
end

-- Weapon subclass -> weapon skill line (SkillLine.db2).
local WEAPON_SKILL = {
	[0] = 44, [1] = 172, [2] = 45, [3] = 46, [4] = 54, [5] = 160, [6] = 229, [7] = 43,
	[8] = 55, [10] = 136, [13] = 473, [15] = 173, [16] = 176, [18] = 226, [19] = 228,
}
Gear.WEAPON_SKILL = WEAPON_SKILL
local weaponSkills

local function listWeaponSkills()
	if weaponSkills == nil then
		weaponSkills = false
		local known, any = {}, false
		for _, id in pairs(WEAPON_SKILL) do
			if ns.Compat.GetSkillRank(id) then known[id], any = true, true end
		end
		if any then weaponSkills = known end
	end
	return weaponSkills
end

local function knowsWeaponSkill(line)
	if line == 473 and (ns.Compat.IsPlayerSpell(15590) or Client.KnowsSpell(15590)) then return true end
	local known = listWeaponSkills()
	return not known or known[line] == true
end

local PROFESSION_LINE = {}
for _, line in pairs(ns.Compat and ns.Compat.SKILL_LINES or {}) do PROFESSION_LINE[line] = true end

local function knowsProfession(line, rank)
	if not listWeaponSkills() then return true end
	local have = ns.Compat.GetSkillRank(line)
	return have ~= nil and have >= (rank or 0)
end

-- -> usable, reason, minLevel (the level it can first be worn)
local function usability(info)
	if not player.class then refreshPlayer() end
	local class = player.class
	local prof, meta = PROFICIENCY[class], CLASSES[class]
	local minLevel = info.req or 0
	if not (prof and meta) then return true, nil, minLevel end
	if info.allow and info.allow > 0 and not hasBit(info.allow, meta.bit) then return false, "class", minLevel end
	local sub = info.subclass
	if info.class == 4 and sub and not ANY_ARMOR_INV[info.inv] then
		if sub >= 1 and sub <= 4 then
			if sub > prof.armor then
				if not (prof.armorAt40 and sub <= prof.armorAt40) then return false, "armor", minLevel end
				if minLevel < 40 then minLevel = 40 end
			end
		elseif sub == 6 then
			if not prof.shield then return false, "armor", minLevel end
		elseif sub == 7 or sub == 8 or sub == 9 then
			if prof.relic ~= sub then return false, "armor", minLevel end
		end
	elseif info.class == 2 and sub then
		if sub == 20 then return false, "weapon", minLevel end -- fishing poles
		if sub == 14 then return false, nil, minLevel end -- profession tools & novelties (#1304)
		if not prof.weapons[sub] then return false, "weapon", minLevel end
		if WEAPON_SKILL[sub] and not knowsWeaponSkill(WEAPON_SKILL[sub]) then return false, "skill", minLevel end
		if info.inv == 22 and not canDualWield() then return false, "dualwield", minLevel end
	end
	if info.skill and PROFESSION_LINE[info.skill] and not knowsProfession(info.skill, info.skillRank) then
		return false, "profession", minLevel
	end
	return true, nil, minLevel
end
Gear.Usability = usability

---------------------------------------------------------------------------
-- Scoring and equipped checks (ForeverLevelingBiS v2)
---------------------------------------------------------------------------

function Gear.ScoreItem(link)
	if not Gear.UsesFLB(2) then return nil end
	local info = itemInfo(link)
	if not info or not usability(info) then return nil end
	local asOff = info.inv == 22 or info.inv == 14 or info.inv == 23
	local s, _, answered = FLB.Score(type(link) == "string" and link or info.id, asOff)
	return answered and s or nil
end

local eqLink, eqInfo = {}, {}
local eqDirty = true

local function refreshEquipped()
	if not eqDirty then return end
	for i = 1, #EQUIPPED_SLOTS do
		local slot = EQUIPPED_SLOTS[i]
		local link = Client.InventoryLink(slot)
		local info = link and itemInfo(link)
		eqLink[slot] = link or false
		eqInfo[slot] = info or false
	end
	eqDirty = false
end

-- The least gain of ForeverLevelingBiS's that reads as one: its gains are
-- in score points, shown at one decimal, so below 0.05 one reads as 0.0.
local FLB_GAIN = 0.05
Gear.FLB_GAIN = FLB_GAIN
-- How near its scores must come to its gain to say which worn piece the gain
-- was measured against.
local FLB_MATCH = 0.01

-- Where an item can go, and what worn piece(s) it replaces: { slot, off,
-- twoHand, worn = { { slot, off }, ... } }.
local function flbPlaces(info)
	local inv = info.inv
	local main = eqInfo[MAIN]
	local twoHander = main and main.inv == 17
	if inv == 17 then return { { slot = MAIN, off = false, worn = { { MAIN, false }, { OFF, true } } } } end
	local slots = SLOTS_OF[inv]
	if inv == 11 or inv == 12 then
		local a, b = slots[1], slots[2]
		return { { slot = a, off = false, worn = { { a, false } } }, { slot = b, off = false, worn = { { b, false } } } }
	end
	if inv == 13 or inv == 21 or OFFHAND_INV[inv] then
		local out = {}
		if inv == 13 or inv == 21 then
			out[#out + 1] = { slot = MAIN, off = false, twoHand = twoHander or nil, worn = { { MAIN, false } } }
		end
		local dw = canDualWield()
		if (OFFHAND_INV[inv] and (inv ~= 22 or dw)) or (inv == 13 and dw) then
			out[#out + 1] = { slot = OFF, off = true, twoHand = twoHander or nil, worn = { twoHander and { MAIN, false } or { OFF, true } } }
		end
		return out
	end
	return { { slot = slots[1], off = false, worn = { { slots[1], false } } } }
end

-- ForeverLevelingBiS's scores at a place: the item's (`new`) and the worn
-- pieces' it takes the place of (`old`, 0 for none, nil when unscored).
-- -> new, old, empty, pending, answered
local function flbAt(link, p)
	local new, pending, answered = FLB.Score(link, p.off)
	if not answered then return nil, nil, false, false, false end
	local old, empty = 0, true
	for _, w in ipairs(p.worn) do
		local worn = eqLink[w[1]]
		if worn then
			empty = false
			local s, wp, wa = FLB.Score(worn, w[2])
			if not wa then return nil, nil, false, false, false end
			pending = pending or wp
			old = (old and s) and old + s or nil
		end
	end
	return new, old, empty, pending, true
end

-- Query ForeverLevelingBiS v2 for `link` and populate `r`.
-- -> true when FLB answered (including pending or nil gain), false when it
-- errored or returned a non-answer.
local function flbCompare(r, info, link)
	if type(link) ~= "string" then link = info.id end
	local gain, pending, answered = FLB.Gain(link)
	if not answered then return false end
	local places = flbPlaces(info)
	for _, p in ipairs(places) do
		p.new, p.old, p.empty, p.pending = flbAt(link, p)
		pending = pending or p.pending
	end
	r.flbis = true
	if pending then
		r.pending = true
		r.score, r.old, r.new, r.delta, r.pct = nil, nil, nil, nil, nil
		return true
	end
	local at
	if gain ~= nil then
		for _, p in ipairs(places) do
			if p.new and p.old and math.abs(p.new - p.old - gain) < FLB_MATCH and (not at or p.slot == r.slot) then at = p end
		end
	elseif (r.minLevel or 0) > player.level then
		for _, p in ipairs(places) do
			if p.new and p.old and (not at or p.new - p.old > at.new - at.old) then at = p end
		end
		if at then gain = at.new - at.old end
	end
	if gain == nil then
		r.usable, r.reason = false, nil
		r.score, r.old, r.new, r.delta, r.pct = nil, nil, nil, nil, nil
		return true
	end
	if at then
		r.slot, r.empty, r.score, r.old, r.new, r.twoHand = at.slot, at.empty, at.new, at.old, at.old + gain, at.twoHand
	else
		r.score, r.old, r.new = nil, nil, nil
		for _, p in ipairs(places) do
			if p.slot == r.slot then r.score = p.new end
		end
	end
	r.delta = gain
	r.pct = (r.old and r.old > 0 and not r.empty) and gain / r.old * 100 or nil
	return true
end

local function compare(link)
	if not Gear.CanScore() then return nil end
	local info = itemInfo(link)
	if not info then return nil end
	local usable, reason, minLevel = usability(info)
	local r = { usable = usable, reason = reason, minLevel = minLevel, equipped = false }
	if not usable then return r end
	refreshEquipped()
	local inv = info.inv
	local slots = SLOTS_OF[inv]
	for i = 1, #slots do
		if eqLink[slots[i]] == link then
			r.equipped, r.slot = true, slots[i]
		end
	end
	if r.equipped then
		r.delta = 0
		return r
	end
	local slot = slots[1]
	for i = 1, #slots do
		if not eqLink[slots[i]] then slot = slots[i]; break end
	end
	r.slot = slot
	r.empty = (inv == 17 and not eqLink[MAIN] and not eqLink[OFF]) or not eqLink[slot]
	if not flbCompare(r, info, link) then return nil end
	return r
end

function Gear.CompareToEquipped(link)
	if link == nil or not Gear.CanScore() then return nil end
	local hit = resultCache[link]
	if hit ~= nil then return hit or nil end
	if resultCount >= CACHE_CAP then
		for k in pairs(resultCache) do resultCache[k] = nil end
		resultCount = 0
	end
	local r = compare(link)
	-- A pending answer is asked again next time.
	if not (r and r.pending) then
		resultCache[link] = r or false
		resultCount = resultCount + 1
	end
	return r
end

function Gear.IsUpgrade(link)
	local r = Gear.CompareToEquipped(link)
	if not (r and r.usable and r.delta) then return false, nil end
	if r.equipped then return false, 0, 0 end
	local up = r.delta >= FLB_GAIN and (r.minLevel or 0) <= player.level
	if up and r.pct then up = r.pct >= (tonumber(ns.Get("gear.minUpgrade")) or 0) end
	return up and true or false, r.delta, r.pct
end

function Gear.FillsEmptySlot(link)
	local r = Gear.CompareToEquipped(link)
	if not (r and r.usable and r.empty and not r.equipped and r.delta) then return false end
	return r.delta >= 0 and (r.minLevel or 0) <= player.level
end

---------------------------------------------------------------------------
-- Keeping answers fresh
---------------------------------------------------------------------------

local function invalidate(what)
	if what == "spec" or what == "level" or what == "flbis" then flbResolved = false end
	if what == "items" then
		for k in pairs(infoCache) do infoCache[k] = nil end
		infoCount = 0
		asked, askedCount = {}, 0
	end
	weaponSkills = nil
	if what ~= "bags" then eqDirty = true end
	for k in pairs(resultCache) do resultCache[k] = nil end
	resultCount = 0
	ns.Fire("GEAR_UPDATED", what)
end
Gear.Invalidate = invalidate

local function onLevel(_, level)
	player.level = tonumber(readable(level)) or Client.PlayerLevel()
	invalidate("level")
end

ns.RegisterEvent("PLAYER_EQUIPMENT_CHANGED", function() invalidate("equipment") end)
ns.RegisterEvent("PLAYER_LEVEL_UP", onLevel)
ns.RegisterEvent("SKILL_LINES_CHANGED", function() invalidate("skills") end)
ns.RegisterEvent("SPELLS_CHANGED", function() invalidate("skills") end)
-- Item data arriving changes an answer only for an item one was built from.
ns.RegisterEvent("GET_ITEM_INFO_RECEIVED", function(_, id)
	id = tonumber(readable(id))
	if not id or asked[id] or askedCount >= ASKED_CAP then invalidate("items") end
end)

ns.On("SETTING_CHANGED", function(path)
	if path == "" or path == "gear" or path == "ui" or path == "ui.mode" or (type(path) == "string" and path:sub(1, 5) == "gear.") then invalidate("spec") end
end)
ns.On("ITEMDB_LOADED", function() invalidate("items") end)

ns.OnLogin(function()
	refreshPlayer()
	invalidate("spec")
end)

---------------------------------------------------------------------------
-- Formatting and /polestar gear [item link]
---------------------------------------------------------------------------

-- A gain in a few characters: whole percents ("+12%", "-8%", "+<1%"), and
-- words past doubling, where a percent stops meaning much ("big upgrade").
-- -> text, outsized
local BIG = 100
function Gear.GainText(pct)
	if pct >= BIG then return L["big upgrade"], true end
	local n = floor(math.abs(pct) + 0.5)
	if n == 0 then return pct >= 0 and "+<1%" or "-<1%", false end
	return (pct >= 0 and "+" or "-") .. n .. "%", false
end

-- ForeverLevelingBiS's gain in its score points, as its own tooltip shows
-- it ("+6.1"), with its share of what it replaces where that says something
-- ("+6.1 (+8%)"), and words past doubling ("+6.1 big upgrade").
-- -> text, outsized
function Gear.PointsText(delta, pct)
	local text = ("%+.1f"):format(delta)
	if pct and pct >= BIG then return text .. " " .. L["big upgrade"], true end
	if pct and math.abs(pct) >= 1 then text = text .. " (" .. (Gear.GainText(pct)) .. ")" end
	return text, false
end

ns.RegisterCommand("gear", function(rest)
	rest = rest and rest:match("^%s*(.-)%s*$") or ""
	if rest == "" then
		if FLB.Installed and FLB.Installed() then
			local v = FLB.Version()
			if not v then
				ns.Print(L["ForeverLevelingBiS is installed, but turned off in Settings > Questing > Rewards & gear."])
			elseif Gear.CanScore() then
				ns.Print(Gear.ScoredFor() or L["ForeverLevelingBiS is installed and connected automatically."])
			else
				ns.Print((L["ForeverLevelingBiS (API version %d): bag arrows connected."]):format(v))
			end
		else
			ns.Print(L["For stat weights and gear upgrade advice, install ForeverLevelingBiS (or Polesim) — Polestar connects to ForeverLevelingBiS automatically."])
		end
		return
	end
	if not Gear.CanScore() then
		ns.Print(L["For stat weights and gear upgrade advice, install ForeverLevelingBiS (or Polesim) — Polestar connects to ForeverLevelingBiS automatically."])
		return
	end
	local r = Gear.CompareToEquipped(rest)
	if not r or r.pending then
		ns.Print(L["Not equippable gear, or its stats are not known yet"])
	elseif not r.usable then
		ns.Print(r.flbis and L["Forever Leveling BiS gives it no gain now"] or L["Not usable by your class"])
	elseif r.equipped then
		ns.Print(L["Equipped"])
	else
		local _, label = Gear.GetSpec()
		local name = label and L[label] or L["Forever Leveling BiS"]
		local gain = Gear.PointsText(r.delta, r.pct)
		if not r.old then
			ns.Print(("%s: %s"):format(tostring(name), gain))
		else
			ns.Print(("%s: %.1f -> %.1f (%s)"):format(tostring(name), r.old or 0, r.new or 0, gain))
		end
	end
end, L["Gear advice: ForeverLevelingBiS status, or compare an item link"])
