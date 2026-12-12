-- Polestar.Gear: upgrade advice for the character being levelled.
-- Loaded by Gear.xml in the Forever client (Lua 5.1); callers use the API below.
--
--   Gear.ScoreItem(link) -> score | nil
--       Weighted value of an item for this character's spec (Weights.lua).
--       nil: not equippable, not usable by this class, or stats unknown.
--   Gear.CompareToEquipped(link) -> result | nil
--       result = { score, old, new, delta, pct (nil for an empty slot), slot,
--                  usable, reason ("class"|"armor"|"weapon"|"skill"|"dualwield"|
--                  "profession"|nil),
--                  minLevel (level it can be worn), equipped (this very item
--                  is worn), empty (the slot is empty), flbis (Forever
--                  Leveling BiS's numbers: delta its gain in its score
--                  points; slot, old and pct of the worn piece it measures
--                  against, old and pct nil without one), pending (its
--                  answer waits on loading item data: no delta yet, and not
--                  cached) }
--       Rings and trinkets replace the weaker of the two (a unique item only
--       its own copy); a two-hander is weighed against main hand + off hand;
--       a one-hander or off-hand piece against an equipped two-hander is
--       paired with the best matching piece in the bags; dual wielders also
--       try a one-hander in the off hand. Results are cached per link and
--       must be treated as read-only.
--   Gear.IsUpgrade(link) -> bool, delta, pct
--       Wearable now (level and proficiency) and at least gear.minUpgrade
--       percent better (any gain fills an empty slot); with Forever Leveling
--       BiS's gains, at least 0.05 of its points (Gear.FLB_GAIN).
--   Gear.PointsText(delta, pct) -> "+6.1 (+8%)", outsized: Forever Leveling
--       BiS's gain as its tooltip shows it, with its share of what it replaces
--   Gear.FillsEmptySlot(link) -> bool
--       Wearable now into an empty slot and no worse than nothing (score 0
--       or more): what the bag arrow adds to IsUpgrade, so a weapon the
--       weights give no value (a staff for a Druid) still beats a bare hand.
--   Gear.GetSpec() -> key, label, source ("setting" | "talents" | "default" | "custom" | "flbis")
--       label "<spec> (adjusted)" while the player has changed its weights
--       (Adjust.lua; GetWeightsInfo().adjusted is how many)
--       "custom": an imported Pawn scale (Pawn.lua); key is "custom:<id>", label
--       "Custom: <name>", and its weights are used as they are, at every level.
--       Automatic ("talents" | "default") is Gear.DetectSpec's pick, read again
--       when the talents load or change; "flbis": the spec Forever Leveling
--       BiS scores for (its API version 2, FLB.lua: the one picked in it, else
--       its class's first), which Automatic takes; its Bear is "feral" with the
--       label "Bear", its melee Survival "survival" with "Survival (melee)"
--   Gear.DetectSpec(class, classID, all) -> key, source, report: the spec with
--       the most talent points, by every way the client can say (report: what
--       each said; `/polestar gear spec` prints it)
--   Gear.UsesFLB(min) -> bool: Forever Leveling BiS's answers apply (its API
--       at version `min` or later, Stat weights on Automatic, gear.useFlbis on):
--       1 its bag arrows (Bags.lua), 2 its gains, scores, weights and spec
--   Gear.ScoredFor(short) -> "Scored for Arcane, from your talents" | nil: the
--       weights the advice scored with, said under it (#2035); "Scored by
--       Forever Leveling BiS (Arcane)" while its scores decide
--   Gear.ShowWeightsSetting(): Settings > Questing > Rewards & gear, Gear advice
--   Gear.GetWeights() -> weights (read-only): the spec's band for this level
--       and weight mode (Gear.WEIGHT_BANDS for Dungeon default,
--       Gear.QUESTING_BANDS for Questing, Gear.HEALING_BANDS for Healing;
--       generated SpecData.lua), else the authored table (Weights.lua); the
--       formula weights (health, mana) worked out for the band at the player's
--       level (Gear.WeightsFor, docs/gear-weights.md); a small melee weapon
--       DPS weight is added where the spec has none (Feral's is 14x its attack
--       power weight), the share of a stat that a talent turns into another
--       (Gear.TALENT_STATS: Mental Dexterity), and the player's own changes on
--       top (Gear.Adjust, Adjust.lua). While Forever Leveling BiS's scores
--       decide: its weights, where it gives them
--   Gear.GetMode([class]) -> "dungeon" | "questing" | "healing" (default "dungeon")
--   Gear.CanHeal([class]) -> bool: whether the class can pick "healing" mode
--   Gear.GetWeightsInfo() -> { source, note, upTo, level } of the weights in use
--       (source "flbis" for Forever Leveling BiS's)
--   Gear.GetPlayer() -> { class, classID, level, race, raceID, faction } (read-only)
--   Gear.GetRacial() -> the racial gear traits in use: { weaponCrit, statMult }
--       composed from Gear.RACIALS[raceID]'s traits for the player's class | nil
--   Gear.IsEnabled() -> bool
--   Gear.Scales, Gear.Pawn: custom weights from Pawn scale strings (Pawn.lua)
--   Gear.FLB: Forever Leveling BiS's public API, guarded (FLB.lua)
--
-- Item stats: the client's C_Item.GetItemStats (Forever's own numbers,
-- including random "of the Bear" suffixes) when it answers; equip bonuses it
-- does not list and everything for uncached items come from Polestar.ItemDB.
-- Every client call is in Gear.Client so tests can replace it.
--
-- Race and class are independent: Forever's new pairs (Undead Paladin,
-- Dwarf Shaman, Skyborne of every class) score with their class's weights
-- and proficiencies, plus their race's gear traits (weapon crit, stat
-- multipliers) from Gear.RACIALS, a list of traits per race (from the
-- Forever client's racial spells), each for the classes in its classMask
-- (none: every class). Weapon crit counts by how much the spec fights with
-- that kind of weapon (weaponShare): whole for a Warrior's axe, a little for
-- a Hunter's, whose crit weight is the bow's.

local ADDON, ns = ...

local Gear = ns.Gear or {}
ns.Gear = Gear
local L = ns.L

local type, tonumber, tostring, pairs, ipairs, pcall, next = type, tonumber, tostring, pairs, ipairs, pcall, next
local floor = math.floor

local CLASSES, WEIGHTS, PROFICIENCY = Gear.CLASSES, Gear.WEIGHTS, Gear.PROFICIENCY
local BANDS = Gear.WEIGHT_BANDS or {}
-- Forever Leveling BiS's API (FLB.lua); never usable when that file is not loaded.
local FLB = Gear.FLB or { Version = function() return nil end }
local RACIALS = Gear.RACIALS or {}

---------------------------------------------------------------------------
-- Settings
---------------------------------------------------------------------------

do
	local spec, mode = {}, {}
	for class in pairs(CLASSES) do
		spec[class] = "auto"
		mode[class] = "dungeon"
	end
	ns.RegisterDefaults("gear", {
		enabled = true,
		tooltip = true,
		rewards = true,
		pickTooltip = true, -- "Best pick" on quest reward items' tooltips
		bagArrows = true, -- the upgrade arrow on bag items (Bags.lua)
		hideForPawn = false, -- no bag arrows while Pawn is installed (it draws its own)
		useFlbis = true, -- Forever Leveling BiS's answers while it is installed and Stat weights is Automatic (FLB.lua)
		useBags = true,
		minUpgrade = 1, -- percent
		spec = spec, -- per class: "auto" or a spec key
		mode = mode, -- per class: "dungeon" (default), "questing", or "healing" (healing classes)
	})
end

function Gear.IsEnabled()
	if ns.LiteMode and ns.LiteMode() then return false end
	return ns.Get("gear.enabled") and true or false
end

---------------------------------------------------------------------------
-- Client access (Forever 1.60.1 API, checked against
-- Blizzard_APIDocumentationGenerated and FrameXML). Secret values read as nil.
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

-- C_Item.GetItemStats(link) -> { ITEM_MOD_STRENGTH_SHORT = 5, ... } | nil
function Client.ItemStats(link)
	local f = C_Item and C_Item.GetItemStats
	if not f then return nil end
	local ok, t = pcall(f, link)
	if ok and type(t) == "table" then return t end
	return nil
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
-- bits): its "Classes: Paladin" line (ITEM_CLASSES_ALLOWED), each name the
-- client's (LOCALIZED_CLASS_NAMES_MALE / _FEMALE, else the English). nil when
-- the tooltip has no such line, names no class Polestar knows, is not loaded
-- yet, or the client has no C_TooltipInfo. Polestar.ItemDB has no entry for
-- Forever's newer items (#3785: Vindicator's Belt, Paladin only).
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

function Client.BagSlots(bag)
	local f = C_Container and C_Container.GetContainerNumSlots
	return f and f(bag) or 0
end

function Client.BagLink(bag, slot)
	local f = C_Container and C_Container.GetContainerItemLink
	return f and readable(f(bag, slot)) or nil
end

function Client.NumSpecs(classID)
	local S = C_SpecializationInfo
	if classID and S and S.GetNumSpecializationsForClassID then
		local ok, n = pcall(S.GetNumSpecializationsForClassID, classID)
		if ok and type(n) == "number" and n > 0 then return n end
	end
	return nil
end

-- -> tab name, points spent in it (the talent-tab API: Forever's client
-- answers it with no points and keeps its talents in C_Traits, below)
function Client.SpecInfo(index)
	local S = C_SpecializationInfo
	if not (S and S.GetSpecializationInfo) then return nil end
	local ok, _, name, _, _, _, _, points = pcall(S.GetSpecializationInfo, index)
	if not ok then return nil end
	return readable(name), readable(points)
end

-- Forever's talents are one C_Traits tree per class whose spec columns are
-- node groups (forge's talents.rs reads the same tree from the client's
-- tables). Its talent frame (Blizzard_PlayerSpells Camelot) shows the active
-- spec group's config and heads each column with its group's name and the
-- points spent in it (ClassTalentsFrameMixin:RefreshTreeHeaders:
-- GetGroupDisplayInfoByTreeID, then GetGroupCurrencyInfo's
-- currencyInfos[1].spent).

-- The configs to read, most trusted first (Compat.TalentConfigs: the active
-- spec group's, then C_ClassTalents.GetActiveConfigID's).
-- -> { configID, ... }, active spec group, its config, the active config
function Client.TalentConfigs()
	local C = ns.Compat
	if C and C.TalentConfigs then return C.TalentConfigs() end
	return {}
end

-- Whether the client says its talent data has loaded
-- (C_SpecializationInfo.IsInitialized); nil when it cannot say.
function Client.TalentsLoaded()
	local S = C_SpecializationInfo
	if not (S and S.IsInitialized) then return nil end
	local ok, v = pcall(S.IsInitialized)
	v = ok and readable(v)
	if type(v) ~= "boolean" then return nil end
	return v
end

-- A config's tree (its first: the class tree, as the talent frame takes it)
-- and that tree's spec columns left to right (orderIndex).
-- -> tree, { { id, name }, ... } (empty when the client heads none) | nil
local function treeColumns(config)
	local T = C_Traits
	if not (T and T.GetConfigInfo) then return nil end
	local ok, info = pcall(T.GetConfigInfo, config)
	local tree = ok and type(info) == "table" and type(info.treeIDs) == "table" and readable(info.treeIDs[1]) or nil
	if type(tree) ~= "number" then return nil end
	local cols = {}
	if T.GetGroupDisplayInfoByTreeID then
		local ok2, shown = pcall(T.GetGroupDisplayInfoByTreeID, tree)
		if ok2 and type(shown) == "table" then
			for i, d in ipairs(shown) do
				local id = type(d) == "table" and readable(d.groupID) or nil
				if id ~= nil then
					local order = readable(d.orderIndex)
					cols[#cols + 1] = { id = id, name = readable(d.displayName), order = type(order) == "number" and order or i, seq = i }
				end
			end
			table.sort(cols, function(a, b)
				if a.order ~= b.order then return a.order < b.order end
				return a.seq < b.seq
			end)
		end
	end
	return tree, cols
end

-- The column a position falls in: the n columns stand far apart on the
-- tree, so the n - 1 widest gaps between the nodes' posX part them.
-- xs: every node's posX. -> fn(x) -> column (1..n)
local function columnOfX(xs, n)
	table.sort(xs)
	local gaps = {}
	for i = 2, #xs do
		if xs[i] > xs[i - 1] then gaps[#gaps + 1] = { at = (xs[i] + xs[i - 1]) / 2, size = xs[i] - xs[i - 1] } end
	end
	table.sort(gaps, function(a, b) return a.size > b.size end)
	local cuts = {}
	for i = 1, math.min(n - 1, #gaps) do cuts[i] = gaps[i].at end
	return function(x)
		local col = 1
		for _, cut in ipairs(cuts) do
			if x > cut then col = col + 1 end
		end
		return col
	end
end

-- Points per column from the ranks bought on the config's nodes
-- (GetTreeNodes, GetNodeInfo's ranksPurchased), with no need of the
-- columns' currency: a node counts for the column whose group it is in
-- (groupIDs), else for the column its position falls in. want: the class's
-- columns, for a tree the client heads none of.
-- -> { { name, points }, ... } left to right | nil (no tree or no nodes)
function Client.TalentRanks(config, want)
	local T = C_Traits
	if not (T and T.GetTreeNodes and T.GetNodeInfo) then return nil end
	local tree, cols = treeColumns(config)
	if not tree then return nil end
	local ok, ids = pcall(T.GetTreeNodes, tree)
	if not (ok and type(ids) == "table" and ids[1]) then return nil end
	local colOf = {}
	for i, c in ipairs(cols) do colOf[c.id] = i end
	local n = #cols > 0 and #cols or want or 3
	local points, xs, loose = {}, {}, {}
	for i = 1, n do points[i] = 0 end
	for _, id in ipairs(ids) do
		local ok2, info = pcall(T.GetNodeInfo, config, id)
		local nodeID = ok2 and type(info) == "table" and readable(info.ID) or nil
		if nodeID and nodeID ~= 0 then
			-- A hidden node (a stray copy of a talent far off the grid) neither
			-- moves the columns' split nor counts outside a column's group.
			local shown = readable(info.isVisible) ~= false
			local x = readable(info.posX)
			if type(x) ~= "number" or not shown then x = nil end
			if x then xs[#xs + 1] = x end
			local rank = readable(info.ranksPurchased)
			if type(rank) ~= "number" then rank = readable(info.activeRank) end
			if type(rank) == "number" and rank > 0 then
				local col
				if type(info.groupIDs) == "table" then
					for _, g in ipairs(info.groupIDs) do
						g = readable(g)
						col = g ~= nil and colOf[g] or nil
						if col then break end
					end
				end
				if col then
					points[col] = points[col] + rank
				elseif x then
					loose[#loose + 1] = { x = x, rank = rank }
				end
			end
		end
	end
	if loose[1] then
		local at = columnOfX(xs, n)
		for _, l in ipairs(loose) do
			local col = at(l.x)
			points[col] = points[col] + l.rank
		end
	end
	local out = {}
	for i = 1, n do out[i] = { name = cols[i] and cols[i].name, points = points[i] } end
	return out
end

-- Points per column the way the talent frame heads them: each group's
-- currencyInfos[1].spent (GetGroupCurrencyInfo; a row without its group's ID
-- or currency counts as unknown).
-- -> { { name, points }, ... } left to right | nil (no tree or no columns)
function Client.TreeColumns(config)
	local T = C_Traits
	if not (T and T.GetGroupCurrencyInfo) then return nil end
	local tree, cols = treeColumns(config)
	if not (tree and cols[1]) then return nil end
	local ids = {}
	for i, c in ipairs(cols) do ids[i] = c.id end
	local ok, groups = pcall(T.GetGroupCurrencyInfo, config, ids)
	local spent = {}
	if ok and type(groups) == "table" then
		for _, g in ipairs(groups) do
			local c = type(g) == "table" and type(g.currencyInfos) == "table" and g.currencyInfos[1]
			if type(c) == "table" then
				local id = readable(g.traitNodeGroupID)
				if id ~= nil then spent[id] = readable(c.spent) end
			end
		end
	end
	local out = {}
	for i, c in ipairs(cols) do
		local points = spent[c.id]
		out[i] = { name = c.name, points = type(points) == "number" and points or 0 }
	end
	return out
end

-- A node's talent spell: its entry's definition (GetEntryInfo,
-- GetDefinitionInfo), the same on every config, so read once per node.
local spellOfNode = {} -- nodeID -> spellID | false
local function nodeSpell(T, config, id, info)
	local spell = spellOfNode[id]
	if spell ~= nil then return spell or nil end
	local entry = type(info.activeEntry) == "table" and readable(info.activeEntry.entryID) or nil
	if entry == nil and type(info.entryIDs) == "table" then entry = readable(info.entryIDs[1]) end
	local ok, e = pcall(T.GetEntryInfo, config, entry)
	local def = ok and type(e) == "table" and readable(e.definitionID) or nil
	local ok2, d = pcall(T.GetDefinitionInfo, def)
	spell = ok2 and type(d) == "table" and readable(d.spellID) or nil
	spellOfNode[id] = type(spell) == "number" and spell or false
	return spellOfNode[id] or nil
end

-- Ranks bought on the config's talents whose spell is one of `spells`
-- ({ [spellID] = true }). -> { [spellID] = ranks } (empty when none, or no tree)
function Client.TalentSpellRanks(config, spells)
	local T, out = C_Traits, {}
	if not (T and T.GetTreeNodes and T.GetNodeInfo and T.GetEntryInfo and T.GetDefinitionInfo) then return out end
	local tree = treeColumns(config)
	if not tree then return out end
	local ok, ids = pcall(T.GetTreeNodes, tree)
	if not (ok and type(ids) == "table") then return out end
	for _, id in ipairs(ids) do
		local known = spellOfNode[id]
		if known == nil or (known and spells[known]) then
			local ok2, info = pcall(T.GetNodeInfo, config, id)
			local nodeID = ok2 and type(info) == "table" and readable(info.ID) or nil
			if nodeID and nodeID ~= 0 then
				local spell = nodeSpell(T, config, id, info)
				if spell and spells[spell] then
					local rank = readable(info.ranksPurchased)
					if type(rank) ~= "number" then rank = readable(info.activeRank) end
					if type(rank) == "number" and rank > 0 then out[spell] = (out[spell] or 0) + rank end
				end
			end
		end
	end
	return out
end

-- A spell's name in the client's language, or nil.
function Client.SpellName(spellID)
	local f = C_Spell and C_Spell.GetSpellName
	if f then
		local ok, name = pcall(f, spellID)
		name = ok and readable(name)
		if type(name) == "string" then return name end
	end
	return nil
end

function Client.KnowsSpell(spellID)
	local C = ns.Compat
	return C and C.IsSpellKnown and C.IsSpellKnown(spellID) or false
end

-- The chosen primary tree on clients with spec selection (Forever's
-- PaperDollFrame reads it this way); nil otherwise.
function Client.PrimarySpec(classID)
	local S = C_SpecializationInfo
	if not (classID and S and S.IsSpecSelectionEnabled and S.GetSpecialization) then return nil end
	local ok, enabled = pcall(S.IsSpecSelectionEnabled, classID)
	if not (ok and readable(enabled)) then return nil end
	local ok2, index = pcall(S.GetSpecialization)
	index = ok2 and readable(index)
	if type(index) == "number" and index > 0 then return index end
	return nil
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

local RANGED_INV = { [15] = true, [25] = true, [26] = true }
local MELEE_INV = { [13] = true, [17] = true, [21] = true, [22] = true }
local OFFHAND_INV = { [14] = true, [22] = true, [23] = true }
-- Armor-class items every class wears whatever their subclass says.
local ANY_ARMOR_INV = { [2] = true, [11] = true, [12] = true, [16] = true, [23] = true }
local OFFHAND_DPS = 0.5 -- off-hand weapons hit for half damage (weights without ohDps)
local DUAL_WIELD_SPELL = 674

-- C_Item.GetItemStats keys -> canonical stat keys. Unknown keys are ignored.
-- Combined spell power adds to both damage and healing in clientStats.
local CLIENT_STATS = {
	ITEM_MOD_STRENGTH_SHORT = "str", ITEM_MOD_AGILITY_SHORT = "agi", ITEM_MOD_STAMINA_SHORT = "sta",
	ITEM_MOD_INTELLECT_SHORT = "int", ITEM_MOD_SPIRIT_SHORT = "spi", RESISTANCE0_NAME = "armor",
	ITEM_MOD_HEALTH_SHORT = "health", ITEM_MOD_MANA_SHORT = "mana",
	ITEM_MOD_DAMAGE_PER_SECOND_SHORT = "dps",
	ITEM_MOD_ATTACK_POWER_SHORT = "ap", ITEM_MOD_RANGED_ATTACK_POWER_SHORT = "rap",
	ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = "sp",
	ITEM_MOD_SPELL_HEALING_DONE_SHORT = "heal",
	ITEM_MOD_MANA_REGENERATION_SHORT = "mp5", ITEM_MOD_POWER_REGEN0_SHORT = "mp5",
	ITEM_MOD_HEALTH_REGEN_SHORT = "hp5", ITEM_MOD_HEALTH_REGENERATION_SHORT = "hp5",
	ITEM_MOD_DEFENSE_SKILL_RATING_SHORT = "defense", -- 1 rating = 1 defense skill (combatratings)
	ITEM_MOD_BLOCK_VALUE_SHORT = "blockValue",
	-- Spell penetration is points of the target's resistance, not a rating
	-- (#4301).
	ITEM_MOD_SPELL_PENETRATION_SHORT = "spellPen",
}

-- A school bonus can have several client key spellings. Prefer Forever's
-- reported key when more than one spelling is present (#5334).
local SCHOOL_DAMAGE_KEY_PRIORITY = {}
local SCHOOL_DAMAGE_SUFFIXES = { "_SPELL_DAMAGE_DONE_SHORT", "_DAMAGE_SHORT", "_DAMAGE_DONE_SHORT" }
for school, stat in pairs({
	ARCANE = "spArcane", FIRE = "spFire", FROST = "spFrost",
	HOLY = "spHoly", NATURE = "spNature", SHADOW = "spShadow",
}) do
	for priority, suffix in ipairs(SCHOOL_DAMAGE_SUFFIXES) do
		local key = "ITEM_MOD_" .. school .. suffix
		CLIENT_STATS[key] = stat
		SCHOOL_DAMAGE_KEY_PRIORITY[key] = priority
	end
end
Gear.CLIENT_STATS = CLIENT_STATS

-- Forever's combat ratings: C_Item.GetItemStats gives an item's rating
-- points ("+14 critical strike rating" is 14), and Polestar's weights are per
-- 1%, so a rating is divided by the points per 1% of the client's own table
-- (gametables/combatratings.txt, build 1.60.1.70862: the same at every level).
-- Forever unifies hit and crit: a plain crit or hit rating counts for spells
-- too (the item data reads its ratings the same way).
-- key -> { Polestar keys, rating per 1% }
local RATINGS = {
	ITEM_MOD_CRIT_RATING_SHORT = { { "crit", "spellCrit" }, 14 },
	ITEM_MOD_CRIT_MELEE_RATING_SHORT = { { "crit" }, 14 },
	ITEM_MOD_CRIT_RANGED_RATING_SHORT = { { "crit" }, 14 },
	ITEM_MOD_CRIT_SPELL_RATING_SHORT = { { "spellCrit" }, 14 },
	ITEM_MOD_HIT_RATING_SHORT = { { "hit", "spellHit" }, 10 },
	ITEM_MOD_HIT_MELEE_RATING_SHORT = { { "hit" }, 10 },
	ITEM_MOD_HIT_RANGED_RATING_SHORT = { { "hit" }, 10 },
	ITEM_MOD_HIT_SPELL_RATING_SHORT = { { "spellHit" }, 10 },
	ITEM_MOD_HASTE_RATING_SHORT = { { "haste" }, 10 },
	ITEM_MOD_EXPERTISE_RATING_SHORT = { { "expertise" }, 10 },
	ITEM_MOD_ARMOR_PENETRATION_RATING_SHORT = { { "armorPen" }, 10 },
	ITEM_MOD_DODGE_RATING_SHORT = { { "dodge" }, 12 },
	ITEM_MOD_PARRY_RATING_SHORT = { { "parry" }, 15 },
	ITEM_MOD_BLOCK_RATING_SHORT = { { "block" }, 5 },
}
Gear.RATINGS = RATINGS

-- Polestar key -> rating points per 1% (crit 14, ...), for Pawn scales,
-- whose rating stats are per rating point (Pawn.lua).
local RATING_RATE = {}
for _, r in pairs(RATINGS) do
	for _, to in ipairs(r[1]) do RATING_RATE[to] = r[2] end
end
Gear.RATING_RATE = RATING_RATE

-- Stats the client always reports when it reports an item at all; for the
-- rest (equip bonuses) ItemDB fills what the client left out.
local BASE_STATS = { str = true, agi = true, sta = true, int = true, spi = true, armor = true, dps = true, health = true, mana = true }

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
-- item cannot change an answer (every item read goes through itemInfo).
-- Past ASKED_CAP the next arrival wipes as before, which starts it afresh.
local ASKED_CAP = 2000
local asked, askedCount = {}, 0

local function clientStats(link)
	if type(link) ~= "string" then return nil end
	local t = Client.ItemStats(link)
	if not t or next(t) == nil then return nil end
	local out
	local schoolPriorities
	for k, v in pairs(t) do
		if type(v) == "number" and readable(v) then
			local key, rating = CLIENT_STATS[k], RATINGS[k]
			if key then
				out = out or {}
				local priority = SCHOOL_DAMAGE_KEY_PRIORITY[k]
				if priority then
					schoolPriorities = schoolPriorities or {}
					if priority > (schoolPriorities[key] or 0) then
						out[key], schoolPriorities[key] = v, priority
					end
				else
					out[key] = (out[key] or 0) + v
				end
			elseif rating then
				out = out or {}
				for _, to in ipairs(rating[1]) do out[to] = (out[to] or 0) + v / rating[2] end
			end
		end
	end
	-- Combined spell power (damage and healing alike) adds to both. An item
	-- lists it apart from a damage-only or healing-only bonus, each a stat of
	-- its own: the client's item table gives Earthen Silk Slippers 18 combined
	-- and 6 damage, which is the 24 damage and 18 healing of its item data.
	local combined = t.ITEM_MOD_SPELL_POWER_SHORT
	if type(combined) == "number" and readable(combined) then
		out = out or {}
		out.sp = (out.sp or 0) + combined
		out.heal = (out.heal or 0) + combined
	end
	return out
end

-- -> info = { id, link, inv, req, quality, class, subclass, allow, unique, skill, skillRank, stats } | nil
local function buildInfo(link)
	local id = itemID(link)
	if not id then return nil end
	if not asked[id] then
		asked[id] = true
		askedCount = askedCount + 1
	end
	local rec = ns.ItemDB and ns.ItemDB.Get(id)
	local cstats = clientStats(link)
	local equipLoc, class, subclass, minLevel, quality = Client.ItemInfo(type(link) == "number" and ("item:" .. link) or link)
	local inv = (rec and rec.inv) or EQUIP_LOC[equipLoc or ""]
	if not (inv and SLOTS_OF[inv]) then return nil end
	if not (cstats or rec) then return nil end
	local stats = {}
	if cstats then
		for k, v in pairs(cstats) do stats[k] = v end
		if rec then
			for k, v in pairs(rec.stats) do
				if not BASE_STATS[k] and stats[k] == nil then stats[k] = v end
			end
		end
	else
		for k, v in pairs(rec.stats) do stats[k] = v end
	end
	return {
		id = id, link = link, inv = inv, quality = (rec and rec.quality) or quality,
		-- The client's required level wins whenever it answers, including 0.
		req = minLevel or (rec and rec.req) or 0,
		class = (rec and rec.class) or class, subclass = (rec and rec.subclass) or subclass,
		allow = rec and rec.allow or 0, unique = rec and rec.unique or false,
		skill = rec and rec.skill, skillRank = rec and rec.skillRank,
		stats = stats,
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
-- The character: class, level, spec, weights
---------------------------------------------------------------------------

local player = { class = nil, classID = nil, level = 1, race = nil, raceID = nil, faction = nil }
local specKey, specSource, specReport, weights, weightsInfo, weightMode, customLabel, customName, adjusted
local scoredBy -- "flbis" while Forever Leveling BiS's scores decide (resolveSpec)
local flbLabel -- the label of a spec of Forever Leveling BiS's that Polestar folds into its own (its Bear)
local scoredText = {} -- Gear.ScoredFor's text by `short`, for the spec resolved now
local weightTalents -- what the stat-turning talents added to the weights in use (withTalentStats)
local racial

-- The race's traits (Gear.RACIALS[raceID], a list) that apply to the class,
-- as one { weaponCrit, statMult }: the first weapon crit, the stat
-- multipliers multiplied together. nil when none applies.
local function racialFor(traits, classID)
	if type(traits) ~= "table" then return nil end
	local bit = classID and 2 ^ (classID - 1)
	local out
	for _, t in ipairs(traits) do
		if not t.classMask or (bit and floor(t.classMask / bit) % 2 == 1) then
			out = out or {}
			if t.weaponCrit and not out.weaponCrit then out.weaponCrit = t.weaponCrit end
			for k, m in pairs(t.statMult or {}) do
				out.statMult = out.statMult or {}
				out.statMult[k] = (out.statMult[k] or 1) * m
			end
		end
	end
	return out
end

local function refreshPlayer()
	local class, classID = Client.PlayerClass()
	player.class, player.classID = class, classID
	player.level = Client.PlayerLevel()
	player.race, player.raceID, player.faction = Client.PlayerRace()
	racial = player.raceID and racialFor(RACIALS[player.raceID], classID) or nil
end

function Gear.GetPlayer()
	if not player.class then refreshPlayer() end
	return player
end

function Gear.GetRacial()
	if not player.class then refreshPlayer() end
	return racial
end

-- Re-read class, level, race and faction (login, and tests).
function Gear.RefreshPlayer()
	refreshPlayer()
	Gear.Invalidate("spec")
end

local function normalized(name)
	if type(name) ~= "string" then return nil end
	return (name:lower():gsub("[^%a]", ""))
end

local function specByKey(class, key)
	local meta = CLASSES[class]
	if not meta then return nil end
	for i = 1, #meta.specs do
		if meta.specs[i].key == key then return meta.specs[i] end
	end
	return nil
end

local function specKeyOf(meta, name, index)
	local n = normalized(name)
	if n then
		for _, spec in ipairs(meta.specs) do
			for _, alias in ipairs(spec.names) do
				if n == alias then return spec.key end
			end
		end
	end
	local trees = meta.trees or #meta.specs
	return index and index <= trees and meta.specs[index] and meta.specs[index].key or nil
end

-- The spec whose column or tab has the most points: name first (enUS),
-- else its position. -> key | nil
local function mostPoints(meta, list)
	local best, bestPoints = nil, 0
	for i, col in ipairs(list) do
		if type(col.points) == "number" and col.points > bestPoints then
			local key = specKeyOf(meta, col.name, i)
			if key then best, bestPoints = key, col.points end
		end
	end
	return best
end

-- The first talent point comes at this level (Talents.lua's fallback: one a
-- level from 10): from here a character the client gives no talent config
-- has talents it has not loaded yet.
local TALENT_LEVEL = 10

-- Where the talent points are, by every way the client can say, in the
-- order Automatic trusts them: the ranks bought on the active spec group's
-- config, then on the client's active config (Client.TalentConfigs); the
-- column points the talent frame heads those configs with; the talent tabs;
-- the primary tree on clients with spec selection. The spec with the most
-- points picks; with none read, the class's levelling default (before the
-- first point, or while the client has not given the talents yet).
-- all: ask every reader (/polestar gear spec), not only up to the first with points.
-- -> key, source ("talents" | "default"), report:
--   { configs, group, groupConfig, activeConfig, loaded, ranks = { [config] = columns },
--     headers = { [config] = columns }, tabs = columns, primary = index,
--     reader = "ranks" | "headers" | "tabs" | "primary" | nil, config, pending }
--   (columns = { { name, points }, ... }; pending: the talents are not there to read yet: the client
--   says so, or from TALENT_LEVEL it gives no config)
function Gear.DetectSpec(class, classID, all)
	local meta = CLASSES[class]
	if not meta then return nil, "default", nil end
	local r = { ranks = {}, headers = {} }
	r.configs, r.group, r.groupConfig, r.activeConfig = Client.TalentConfigs()
	r.configs = type(r.configs) == "table" and r.configs or {}
	r.loaded = Client.TalentsLoaded()
	local key
	local function take(reader, list, config)
		local k = list and mostPoints(meta, list)
		if k and not key then key, r.reader, r.config = k, reader, config end
	end
	local trees = meta.trees or #meta.specs
	for _, config in ipairs(r.configs) do
		if key and not all then break end
		r.ranks[config] = Client.TalentRanks(config, trees)
		take("ranks", r.ranks[config], config)
	end
	for _, config in ipairs(r.configs) do
		if key and not all then break end
		r.headers[config] = Client.TreeColumns(config)
		take("headers", r.headers[config], config)
	end
	if all or not key then
		local tabs = {}
		for i = 1, Client.NumSpecs(classID) or trees do
			local name, points = Client.SpecInfo(i)
			tabs[i] = { name = name, points = points }
		end
		r.tabs = tabs
		take("tabs", tabs)
	end
	if all or not key then
		r.primary = Client.PrimarySpec(classID)
		local k = r.primary and specKeyOf(meta, (Client.SpecInfo(r.primary)), r.primary)
		if k and not key then key, r.reader = k, "primary" end
	end
	if key then return key, "talents", r end
	r.pending = r.loaded == false or (#r.configs == 0 and (player.level or 1) >= TALENT_LEVEL)
	return meta.default, "default", r
end

-- Melee weapon DPS for the specs whose weights leave it out: every caster, and
-- Druids. Low-level casters and Druids still fight with the weapon, so a staff
-- or dagger that hits harder counts. A tiebreaker: the stats that matter
-- outweigh it; a weight the spec has is never changed. Feral weighs weapon DPS
-- as the other melee specs do, 14 attack power per DPS (AP_PER_DPS): in
-- Forever, Cat, Bear and Dire Bear Form hit with the equipped weapon's DPS
-- (Blizzard's Forever Druid class deep dive; #731).
local MELEE_DPS = 0.01
local AP_PER_DPS = 14
local withMelee = setmetatable({}, { __mode = "k" }) -- weights -> weights with dps

local function withMeleeDps(w, class, key)
	if not w or w.dps ~= nil then return w end
	local c = withMelee[w]
	if not c then
		c = {}
		for k, v in pairs(w) do c[k] = v end
		c.dps = (class == "DRUID" and (key == "feral" or key == "feral_tank") and w.ap) and AP_PER_DPS * w.ap or MELEE_DPS
		withMelee[w] = c
	end
	return c
end

-- Polestar's formula weights (Weights.lua's header, docs/gear-weights.md), on
-- the band in use at the player's level: health and mana from Stamina's and
-- Intellect's weights. A formula whose input the spec does not weigh leaves
-- the value as it is. Cached per band and level.
local withFormula = setmetatable({}, { __mode = "k" }) -- band weights -> { [level] = weights }

local function withFormulaStats(w, class, level, source)
	if not w then return w end
	local byLevel = withFormula[w]
	if not byLevel then
		byLevel = {}
		withFormula[w] = byLevel
	end
	local c = byLevel[level]
	if c then return c end
	c = {}
	for k, v in pairs(w) do c[k] = v end
	-- PoleSim weighs melee AP and ranged AP separately. An item's plain
	-- Attack Power grants both; ranged-only AP keeps its own weight.
	if class == "HUNTER" and c.rap and source and source:match("^polesim:") then
		c.ap = (c.ap or 0) + c.rap
	end
	if (c.sta or 0) > 0 then c.health = c.sta / Gear.HEALTH_PER_STA end
	local perCrit = Gear.IntPerSpellCrit(class, level)
	if perCrit and (c.int or 0) > 0 then c.mana = math.max(0, c.int - (c.spellCrit or 0) / perCrit) / Gear.MANA_PER_INT end
	byLevel[level] = c
	return c
end

local MODE_LABELS = { dungeon = "Dungeon", questing = "Questing", healing = "Healing" }

function Gear.CanHeal(class)
	class = class or Gear.GetPlayer().class
	local meta = class and CLASSES[class]
	return meta and meta.canHeal == true or false
end

function Gear.GetMode(class)
	class = class or Gear.GetPlayer().class
	local m = class and ns.Get("gear.mode." .. class) or nil
	if m == "questing" then return "questing" end
	if m == "healing" and Gear.CanHeal(class) then return "healing" end
	return "dungeon"
end

function Gear.ModeLabel(mode)
	local label = MODE_LABELS[mode] or MODE_LABELS.dungeon
	return L[label]
end

local function bandsFor(class, key, mode)
	if mode == "questing" then
		local q = Gear.QUESTING_BANDS and Gear.QUESTING_BANDS[class] and Gear.QUESTING_BANDS[class][key]
		if q and #q > 0 then return q end
	elseif mode == "healing" then
		local h = Gear.HEALING_BANDS and Gear.HEALING_BANDS[class] and Gear.HEALING_BANDS[class][key]
		if h and #h > 0 then return h end
	end
	local d = Gear.WEIGHT_BANDS and Gear.WEIGHT_BANDS[class] and Gear.WEIGHT_BANDS[class][key]
	return d and #d > 0 and d or nil
end

-- The spec's weights at a level and weight mode ("dungeon" default, "questing",
-- or "healing"): the first band whose upTo covers the level (the last band
-- past the end), else the authored table; with the formula weights (health,
-- mana) and a melee DPS weight where the spec has none.
-- -> weights, info { source, note, upTo }
function Gear.WeightsFor(class, key, level, mode)
	level = tonumber(level) or 60
	mode = mode or "dungeon"
	local authored = WEIGHTS[class] and WEIGHTS[class][key]
	local bands = bandsFor(class, key, mode)
	if bands then
		local pick = bands[#bands]
		for i = 1, #bands do
			if level <= bands[i].upTo then
				pick = bands[i]
				break
			end
		end
		return withMeleeDps(withFormulaStats(pick.weights, class, level, pick.source), class, key), pick
	end
	local w = authored
	return withMeleeDps(withFormulaStats(w, class, level), class, key), w and { source = "polestar", upTo = 60 } or nil
end

-- Talents that turn one stat into another, which Polestar's weights' sources
-- could not see (Classic formulas and sims know no Forever talent): by class,
-- the talent's spell and ranks, and for the ranks bought the share of `from`
-- that counts as `into`. Polestar's built-in weights in use get `from` raised
-- by `into`'s weight times that share (a custom scale and Forever Leveling
-- BiS's weights are used as they are).
--   Mental Dexterity (Enhancement, 3 ranks): 33, 66 and 100% of Intellect as
--   attack power since Forever's 12 November 2026 hotfix (the client's hotfix
--   data, talent curve 85272; #2090), 50, 100 and 150% before.
local TALENT_STATS = {
	SHAMAN = { { spell = 415140, ranks = 3, from = "int", into = "ap", shares = { 0.33, 0.66, 1 } } },
}
Gear.TALENT_STATS = TALENT_STATS

-- The weights with the class's stat-turning talents counted, and what each
-- added ({ { spell, ranks, max, from, into, add } }, for /polestar gear spec).
-- The talents are read on the config the talent frame shows. -> weights, added
local function withTalentStats(w, class)
	local list = TALENT_STATS[class]
	if not (w and list) then return w, nil end
	local configs = Client.TalentConfigs()
	local config = type(configs) == "table" and configs[1] or nil
	if not config then return w, nil end
	local want = {}
	for _, t in ipairs(list) do want[t.spell] = true end
	local ranks = Client.TalentSpellRanks(config, want)
	local out, added = nil, nil
	for _, t in ipairs(list) do
		local r = math.min(ranks[t.spell] or 0, t.ranks)
		local add = (t.shares[r] or 0) * (w[t.into] or 0)
		if add > 0 then
			if not out then
				out = {}
				for k, v in pairs(w) do out[k] = v end
				added = {}
			end
			out[t.from] = (out[t.from] or 0) + add
			added[#added + 1] = { spell = t.spell, ranks = r, max = t.ranks, from = t.from, into = t.into, add = add }
		end
	end
	return out or w, added
end

local function resolveSpec()
	if not player.class then refreshPlayer() end
	local class = player.class
	specReport, customLabel, customName, weightTalents, adjusted, scoredBy, flbLabel = nil, nil, nil, nil, 0, nil, nil
	scoredText[true], scoredText[false] = nil, nil
	if not (class and WEIGHTS[class]) then
		specKey, specSource, weights, weightsInfo = nil, "default", nil, nil
		return
	end
	local chosen = ns.Get("gear.spec." .. class)
	local scale = Gear.Scales.FromSetting(class, chosen)
	if scale then
		specKey, specSource, weights = "custom:" .. scale.id, "custom", scale.weights
		weightsInfo = { source = "custom", note = scale.name }
		customLabel, customName = (L["Custom: %s"]):format(scale.name), scale.name
		return
	end
	if chosen and chosen ~= "auto" and WEIGHTS[class][chosen] then
		specKey, specSource = chosen, "setting"
	else
		-- Automatic: the spec Forever Leveling BiS scores for (its API version
		-- 2: the one picked in it, else its class's first), else the talents.
		local api = FLB.Version() or 0
		local picked, itsSpec, setup, itsLabel
		if api >= 2 then picked, itsSpec, setup, itsLabel = FLB.Spec(class) end
		if picked then
			specKey, specSource, flbLabel = picked, "flbis", itsLabel
		else
			specKey, specSource, specReport = Gear.DetectSpec(class, player.classID)
		end
		-- Automatic, with Forever Leveling BiS's scores (version 2): its gains
		-- and scores (compare, Gear.ScoreItem) and, where it answers, its
		-- weights wherever Gear weighs stats itself (pairing a one-hander with
		-- a bag shield, say).
		if api >= 2 then
			if FLB.HasGain() then scoredBy = "flbis" end
			local w, info = FLB.Weights(class, itsSpec, player.level, setup)
			if w then
				scoredBy = "flbis"
				weights, weightsInfo = withMeleeDps(w, class, specKey), info
				return
			end
		end
	end
	weightMode = Gear.GetMode(class)
	weights, weightsInfo = Gear.WeightsFor(class, specKey, player.level, weightMode)
	if not (weightsInfo and weightsInfo.includesTalents) then
		weights, weightTalents = withTalentStats(weights, class)
	end
	-- The player's own changes on top (Adjust.lua), whichever band is in use.
	adjusted = Gear.Adjust and Gear.Adjust.Count(class, specKey) or 0
	if adjusted > 0 and weights then
		weights = Gear.Adjust.Apply(weights, class, specKey)
		local info = {}
		for k, v in pairs(weightsInfo or {}) do info[k] = v end
		info.adjusted = adjusted
		weightsInfo = info
	end
end

-- Whether Forever Leveling BiS's answers apply (FLB.lua): its API usable at
-- version `min` or later (1: its bag arrows; 2: its gains, scores and spec)
-- while Stat weights is on Automatic.
function Gear.UsesFLB(min)
	if not specSource then resolveSpec() end
	if specSource == "setting" or specSource == "custom" then return false end
	return (FLB.Version() or 0) >= (min or 1)
end

function Gear.GetSpec()
	if not specSource then resolveSpec() end
	if specSource == "custom" then return specKey, customLabel, specSource end
	local spec = specKey and specByKey(player.class, specKey)
	local label = (specSource == "flbis" and flbLabel) or (spec and spec.label) or nil
	if label and adjusted > 0 then label = (L["%s (adjusted)"]):format(L[label]) end
	return specKey, label, specSource
end

function Gear.GetWeights()
	if not specSource then resolveSpec() end
	return weights
end

function Gear.GetWeightsInfo()
	if not specSource then resolveSpec() end
	return weightsInfo
end

-- The weights the advice scored with and where they came from, said under
-- it (Tooltip.lua; the guide window's reward pick; the reward panel's line):
-- "Scored for Arcane, from your talents". short: the spec alone ("Scored for
-- Arcane"). Made once per resolved spec (every tooltip asks).
-- -> text | nil (no weights for this class)
local function scoredFor(short, key, label, source)
	if source == "custom" then return (L["Scored with your custom weights: %s"]):format(customName or "") end
	local name = label and L[label] or key
	if scoredBy == "flbis" then
		if short then return L["Scored by Forever Leveling BiS"] end
		return (L["Scored by Forever Leveling BiS (%s)"]):format(name)
	end
	name = name .. " · " .. Gear.ModeLabel(weightMode)
	if short then return (L["Scored for %s"]):format(name) end
	if source == "setting" then return (L["Scored for %s, as chosen in Settings"]):format(name) end
	if source == "talents" then return (L["Scored for %s, from your talents"]):format(name) end
	if specReport and specReport.pending then return (L["Scored for %s until your talents load"]):format(name) end
	return (L["Scored for %s until you spend talent points"]):format(name)
end

function Gear.ScoredFor(short)
	local key, label, source = Gear.GetSpec()
	if not key then return nil end
	short = short and true or false
	local text = scoredText[short]
	if not text then
		text = scoredFor(short, key, label, source)
		scoredText[short] = text
	end
	return text
end

-- Settings > Questing > Rewards & gear, its Gear advice section (Stat weights
-- first) brought into view and lit: where the weights are chosen.
function Gear.ShowWeightsSetting()
	local UI = ns.UI
	if not (UI and UI.ShowOptions) then return end
	UI.ShowOptions("gear")
	local O = UI.Options
	if O and O.ShowSection then O.ShowSection("questing", L["Rewards & gear"], L["Gear advice"]) end
end

function Gear.PlayerLevel()
	return player.level
end

---------------------------------------------------------------------------
-- Scoring
---------------------------------------------------------------------------

-- How much the spec fights with this kind of weapon, 0 to 1: the weights' DPS
-- weight for its kind (melee `dps`, ranged `rdps`) against the larger of the
-- two. A Warrior's melee weapon is 1; a Hunter's is 0.5 against 6.5, since
-- the bow does the work and its crit weight is the bow's.
local function weaponShare(info, w)
	local melee, ranged = w.dps or 0, w.rdps or 0
	local top = melee > ranged and melee or ranged
	if top <= 0 then return 1 end
	return (RANGED_INV[info.inv] and ranged or melee) / top
end

-- Racial gear traits: `weaponCrit` adds its percent of crit (and spell
-- crit) to a weapon of a listed subclass, by how much the spec fights with
-- that weapon (weaponShare: an Orc Hunter's axe gets a twelfth of it, so a
-- 2.9 DPS axe no longer outscores a 6.0 DPS dagger, #833); `statMult` scales
-- a stat.
local function racialBonus(info, w, asOffhand)
	local r = racial
	if not r then return 0 end
	local s = 0
	local wc = r.weaponCrit
	if wc and info.class == 2 and not asOffhand and wc.subclasses[info.subclass] then
		s = s + ((w.crit or 0) + (w.spellCrit or 0)) * wc.pct * weaponShare(info, w)
	end
	local m = r.statMult
	if m then
		for k, mult in pairs(m) do
			local v = info.stats[k]
			if v then s = s + (w[k] or 0) * v * (mult - 1) end
		end
	end
	return s
end

local SCHOOLS = { spArcane = true, spFire = true, spFrost = true, spHoly = true, spNature = true, spShadow = true }

-- A spec's damage splits over its spell schools, so bonus damage to several
-- schools is worth at most its largest single bonus at the spell power weight
-- (or the largest school weight, for a scale with school weights only): +34
-- Fire and +34 Shadow is no better than +34 Spell Power to a Warlock (#1324).
local function schoolCap(w, top)
	local wTop = w.sp or 0
	for k in pairs(SCHOOLS) do
		local x = w[k] or 0
		if x > wTop then wTop = x end
	end
	return wTop * top
end

local function scoreWith(info, w, asOffhand)
	local s, school, top = 0, 0, 0
	for k, v in pairs(info.stats) do
		if k == "dps" then
			if RANGED_INV[info.inv] then
				s = s + (w.rdps or 0) * v
			elseif MELEE_INV[info.inv] then
				s = s + (asOffhand and (w.ohDps or (w.dps or 0) * OFFHAND_DPS) or (w.dps or 0)) * v
			end
		elseif SCHOOLS[k] then
			school = school + (w[k] or 0) * v
			if v > top then top = v end
		else
			s = s + (w[k] or 0) * v
		end
	end
	if school > 0 then
		local cap = schoolCap(w, top)
		if school > cap then school = cap end
	end
	return s + school + racialBonus(info, w, asOffhand)
end
Gear.ScoreWith = scoreWith

local function hasBit(mask, b)
	return floor(mask / b) % 2 == 1
end

local function canDualWield()
	local prof = PROFICIENCY[player.class]
	if prof and prof.dualWield and player.level >= prof.dualWield then return true end
	return Client.KnowsSpell(DUAL_WIELD_SPELL) and true or false
end

-- Whether this character's spec and weight mode use an off-hand weapon rather
-- than a shield: a Protection Warrior in Dungeon mode (with built-in weights)
-- keeps a shield in the off hand even after learning Dual Wield (#5928).
local function wantsDualWield()
	if not canDualWield() then return false end
	if player.class == "WARRIOR" and Gear.GetSpec() == "protection" and weightMode == "dungeon" and specSource ~= "custom" then
		return false
	end
	return true
end

-- Weapon subclass -> weapon skill line (SkillLine.db2). The class may be able
-- to train a weapon the character has not learned yet (weapon masters).
local WEAPON_SKILL = {
	[0] = 44, [1] = 172, [2] = 45, [3] = 46, [4] = 54, [5] = 160, [6] = 229, [7] = 43,
	[8] = 55, [10] = 136, [13] = 473, [15] = 173, [16] = 176, [18] = 226, [19] = 228,
}
Gear.WEAPON_SKILL = WEAPON_SKILL
-- line -> known; false when the client can't list weapon skills (then every
-- weapon the class can train counts, as before). Reset by invalidate().
local weaponSkills

local function listWeaponSkills()
	if weaponSkills == nil then
		weaponSkills = false
		local known, any = {}, false
		for _, id in pairs(WEAPON_SKILL) do
			if ns.Compat.GetSkillRank(id) then known[id], any = true, true end
		end
		-- Every character knows some weapon skill; none means no usable API.
		if any then weaponSkills = known end
	end
	return weaponSkills
end

local function knowsWeaponSkill(line)
	-- Fists use Unarmed's rank and may have no separate skill row. Weapon
	-- passives can be known through either of the client's spell APIs (#2309).
	if line == 473 and (ns.Compat.IsPlayerSpell(15590) or Client.KnowsSpell(15590)) then return true end
	local known = listWeaponSkills()
	return not known or known[line] == true
end

-- The profession lines Compat.GetSkillRank reads (Compat.SKILL_LINES). An
-- item's required skill (ItemDB's skill and skillRank, from ItemSparse's
-- RequiredSkill and RequiredSkillRank) on another line is not checked.
local PROFESSION_LINE = {}
for _, line in pairs(ns.Compat and ns.Compat.SKILL_LINES or {}) do PROFESSION_LINE[line] = true end

-- Whether the character has the profession at the rank (#5404). While the
-- client lists no skill at all (no API, or not loaded yet: no weapon skill
-- either) the item is not held back; SKILL_LINES_CHANGED asks again.
local function knowsProfession(line, rank)
	if not listWeaponSkills() then return true end
	local have = ns.Compat.GetSkillRank(line)
	return have ~= nil and have >= (rank or 0)
end

-- -> usable, reason, minLevel (the level it can first be worn)
local function usability(info)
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
		-- Miscellaneous (14): every one a player gets is a profession tool or a novelty (Skinning Knife,
		-- Mining Pick, Blacksmith Hammer, Arclight Spanner, Frying Pan), never a weapon to fight with (#1304).
		-- No reason, so its tooltip gets no gear line.
		if sub == 14 then return false, nil, minLevel end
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

function Gear.ScoreItem(link)
	local info = itemInfo(link)
	if not info then return nil end
	local w = Gear.GetWeights()
	if not w then return nil end
	if not usability(info) then return nil end
	local asOff = info.inv == 22 or info.inv == 14 or info.inv == 23
	-- Forever Leveling BiS's own score while its scores decide; none while it
	-- is pending (the item loading), rather than Polestar's for a moment.
	if scoredBy then
		-- nil while it is pending, or for what it does not count as gear
		local s, _, answered = FLB.Score(type(link) == "string" and link or info.id, asOff)
		if answered then return s end
	end
	return scoreWith(info, w, asOff)
end

---------------------------------------------------------------------------
-- What is worn, and what waits in the bags
---------------------------------------------------------------------------

local eqLink, eqInfo, eqScore = {}, {}, {}
local eqDirty = true
-- Per kind: best and second-best score and link ({ s1, l1, s2, l2 }).
local bagMain, bagOff = {}, {}
local bagDirty = true

local function refreshEquipped(w)
	if not eqDirty then return end
	for i = 1, #EQUIPPED_SLOTS do
		local slot = EQUIPPED_SLOTS[i]
		local link = Client.InventoryLink(slot)
		local info = link and itemInfo(link)
		eqLink[slot] = link or false
		eqInfo[slot] = info or false
		eqScore[slot] = info and scoreWith(info, w, slot == OFF) or 0
	end
	eqDirty = false
end

local function keepBest(t, link, s)
	if t[1] == nil or s > t[1] then
		t[3], t[4] = t[1], t[2]
		t[1], t[2] = s, link
	elseif t[3] == nil or s > t[3] then
		t[3], t[4] = s, link
	end
end

-- Best one-handed main hand and best off-hand piece in the bags (wearable
-- now), to pair with a one-hand candidate when a two-hander is worn.
local function refreshBags(w)
	if not bagDirty then return end
	bagDirty = false
	for i = 1, 4 do bagMain[i], bagOff[i] = nil, nil end
	if not ns.Get("gear.useBags") then return end
	local dw = wantsDualWield()
	for b = 0, 4 do
		for s = 1, Client.BagSlots(b) do
			local link = Client.BagLink(b, s)
			local info = link and itemInfo(link)
			if info then
				local ok, _, minLevel = usability(info)
				local inv = info.inv
				if ok and minLevel <= player.level then
					if inv == 13 or inv == 21 then keepBest(bagMain, link, scoreWith(info, w, false)) end
					if (OFFHAND_INV[inv] and (inv ~= 22 or dw)) or (inv == 13 and dw) then
						keepBest(bagOff, link, scoreWith(info, w, true))
					end
				end
			end
		end
	end
end

-- Best bag piece of a kind that is not the candidate itself.
local function bagBest(t, exceptLink)
	if t[1] and t[2] ~= exceptLink then return t[1] end
	return t[3] or 0
end

---------------------------------------------------------------------------
-- Comparison
---------------------------------------------------------------------------

-- twoHand: the worn piece it is weighed against is a two-hander, whichever
-- hand `slot` is (the tooltip names that, not the hand).
local function option(r, slot, old, new, empty, twoHand)
	local delta = new - old
	if r.delta == nil or delta > r.delta then
		r.slot, r.old, r.new, r.delta, r.empty = slot, old, new, delta, empty and true or false
		r.twoHand = twoHand or nil
	end
end

-- The least gain of Forever Leveling BiS's that reads as one: its gains are
-- in score points, shown at one decimal, so below 0.05 one reads as 0.0.
local FLB_GAIN = 0.05
Gear.FLB_GAIN = FLB_GAIN

-- Where an item can go, as compare weighs it, and so where Forever Leveling
-- BiS's gain may have put it: { slot, off (the item scored as an off hand),
-- worn = { { slot, off }, ... } (the worn pieces it takes the place of: both
-- hands for a two-hander; a worn two-hander for a piece for either hand) }.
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
		if inv == 13 or inv == 21 then out[#out + 1] = { slot = MAIN, off = false, worn = { { MAIN, false } } } end
		local dw = wantsDualWield()
		if (OFFHAND_INV[inv] and (inv ~= 22 or dw)) or (inv == 13 and dw) then
			out[#out + 1] = { slot = OFF, off = true, worn = { twoHander and { MAIN, false } or { OFF, true } } }
		end
		return out
	end
	return { { slot = slots[1], off = false, worn = { { slots[1], false } } } }
end

-- Forever Leveling BiS's scores at a place: the item's there (`new`) and the
-- worn pieces' it takes the place of (`old`, 0 for none, nil when it gives
-- one of them no score). -> new, old, empty, pending, answered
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

-- The least gain of Forever Leveling BiS's that reads as one: its gains are
-- in score points, shown at one decimal, so below 0.05 one reads as 0.0.
local FLB_GAIN = 0.05
Gear.FLB_GAIN = FLB_GAIN
-- How near its scores must come to its gain to say which worn piece the gain
-- was measured against.
local FLB_MATCH = 0.01

-- While Forever Leveling BiS's scores decide (its API version 2): its gain
-- (GetGain: in its score points, the number its tooltip shows) is the
-- upgrade amount. The worn piece it was measured against is the place where
-- its scores (ScoreItem: the item there less what it takes the place of) give
-- that gain: its slot is the result's (the ring or trinket it would replace,
-- the hand a one-hander goes in), its score `old`, and pct the gain's share
-- of it. With an empty slot, a worn piece it gives no score (or 0), or no
-- place its scores agree with, there is no share: pct nil ("+6.1 upgrade").
--   * Pending (the item, or the worn gear, loading): no amount and no score
--     yet, rather than Polestar's own for a moment; not cached, so asked
--     again once its answers change (its OnChanged) or the item's data
--     arrives (GET_ITEM_INFO_RECEIVED), both of which redo gear advice.
--   * No gain (it cannot be worn now, is not gear to it, or is lighter armor
--     while its Armor type is Class type): not for this character now, so no
--     line and no mark; an item for a later level gets its score against the
--     gear it would replace (the place it gains most at), for "upgrade at
--     level N".
--   * No answer from GetGain (an error, a value of another kind): Polestar's
--     own numbers for this item.
local function flbCompare(r, info, link)
	if type(link) ~= "string" then link = info.id end
	local gain, pending, answered = FLB.Gain(link)
	if not answered then return end
	local places = flbPlaces(info)
	for _, p in ipairs(places) do
		p.new, p.old, p.empty, p.pending = flbAt(link, p)
		pending = pending or p.pending
	end
	r.flbis = true
	if pending then
		r.pending = true
		r.score, r.old, r.new, r.delta, r.pct = nil, nil, nil, nil, nil
		return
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
		return
	end
	if at then
		r.slot, r.empty, r.score, r.old, r.new = at.slot, at.empty, at.new, at.old, at.old + gain
	else
		-- No place its scores agree with: its gain alone, at compare's slot.
		r.score, r.old, r.new = nil, nil, nil
		for _, p in ipairs(places) do
			if p.slot == r.slot then r.score = p.new end
		end
	end
	r.delta = gain
	r.pct = (r.old and r.old > 0 and not r.empty) and gain / r.old * 100 or nil
end

local function compare(link)
	local info = itemInfo(link)
	if not info then return nil end
	local w = Gear.GetWeights()
	if not w then return nil end
	local usable, reason, minLevel = usability(info)
	local r = { usable = usable, reason = reason, minLevel = minLevel, equipped = false }
	if not usable then return r end
	refreshEquipped(w)
	local inv = info.inv
	local slots = SLOTS_OF[inv]
	for i = 1, #slots do
		if eqLink[slots[i]] == link then
			r.equipped, r.slot = true, slots[i]
		end
	end
	local asOff = OFFHAND_INV[inv] or false
	r.score = scoreWith(info, w, asOff)
	if r.equipped then
		r.old, r.new, r.delta = eqScore[r.slot], eqScore[r.slot], 0
	elseif inv == 11 or inv == 12 then
		local a, b = slots[1], slots[2]
		local ia, ib = eqInfo[a], eqInfo[b]
		if info.unique and ia and ia.id == info.id then
			option(r, a, eqScore[a], r.score, false)
		elseif info.unique and ib and ib.id == info.id then
			option(r, b, eqScore[b], r.score, false)
		else
			-- the weaker ring/trinket goes; an empty slot is the weakest
			local slot = (not eqLink[a] and a) or (not eqLink[b] and b) or (eqScore[b] < eqScore[a] and b or a)
			option(r, slot, eqScore[slot], r.score, not eqLink[slot])
		end
	elseif inv == 17 then
		option(r, MAIN, eqScore[MAIN] + eqScore[OFF], r.score, not eqLink[MAIN] and not eqLink[OFF])
	elseif inv == 13 or inv == 21 or OFFHAND_INV[inv] then
		local main = eqInfo[MAIN]
		local twoHander = main and main.inv == 17
		if twoHander then refreshBags(w) end
		if inv == 13 or inv == 21 then
			if twoHander then
				option(r, MAIN, eqScore[MAIN], r.score + bagBest(bagOff, link), false, true)
			else
				option(r, MAIN, eqScore[MAIN], r.score, not eqLink[MAIN])
			end
		end
		local dw = wantsDualWield()
		if (OFFHAND_INV[inv] and (inv ~= 22 or dw)) or (inv == 13 and dw) then
			local asOffScore = OFFHAND_INV[inv] and r.score or scoreWith(info, w, true)
			if twoHander then
				option(r, OFF, eqScore[MAIN], asOffScore + bagBest(bagMain, link), false, true)
			else
				option(r, OFF, eqScore[OFF], asOffScore, not eqLink[OFF])
			end
		end
	else
		local slot = slots[1]
		option(r, slot, eqScore[slot], r.score, not eqLink[slot])
	end
	if r.old and r.old > 0 and not r.empty then r.pct = r.delta / r.old * 100 end
	if scoredBy and not r.equipped then flbCompare(r, info, link) end
	return r
end

function Gear.CompareToEquipped(link)
	if link == nil then return nil end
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
	-- Forever Leveling BiS's gain counts from where its tooltip shows one:
	-- +0.1 at one decimal (FLB_GAIN).
	local up = r.delta >= (r.flbis and FLB_GAIN or 0) and r.delta > 0 and (r.minLevel or 0) <= player.level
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
	if what == "spec" or what == "level" or what == "flbis" then specSource = nil end
	if what == "items" then
		for k in pairs(infoCache) do infoCache[k] = nil end
		infoCount = 0
		asked, askedCount = {}, 0
	end
	weaponSkills = nil
	if what ~= "bags" then eqDirty = true end
	bagDirty = true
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
ns.RegisterEvent("BAG_UPDATE_DELAYED", function() invalidate("bags") end)
ns.RegisterEvent("PLAYER_LEVEL_UP", onLevel)
ns.RegisterEvent("SKILL_LINES_CHANGED", function() invalidate("skills") end)
ns.RegisterEvent("SPELLS_CHANGED", function() invalidate("skills") end)
-- Item data arriving changes an answer only for an item one was built from.
ns.RegisterEvent("GET_ITEM_INFO_RECEIVED", function(_, id)
	id = tonumber(readable(id))
	if not id or asked[id] or askedCount >= ASKED_CAP then invalidate("items") end
end)
for _, ev in ipairs({ "PLAYER_TALENT_UPDATE", "ACTIVE_TALENT_GROUP_CHANGED", "CHARACTER_POINTS_CHANGED", "TRAIT_CONFIG_UPDATED" }) do
	ns.RegisterEvent(ev, function() invalidate("spec") end)
end

-- The talents can arrive, or change, after Automatic picked without one of
-- those events: just after login the client may have no config yet, and
-- its config list, the active config and the trees' currency report
-- themselves with their own events. On these Automatic reads the talents
-- again, once a frame however many arrive together, and redoes the advice
-- only when the pick (or whether the talents were there to read) changed.
local recheckQueued = false
local function recheck()
	recheckQueued = false
	if specSource ~= "talents" and specSource ~= "default" then return end -- not picked yet, or chosen
	local key, source, report = Gear.DetectSpec(player.class, player.classID)
	local pending = report and report.pending or false
	if key ~= specKey or source ~= specSource or pending ~= (specReport and specReport.pending or false) then invalidate("spec") end
end
local function queueRecheck()
	if recheckQueued then return end
	recheckQueued = true
	ns.After(0, recheck)
end
for _, ev in ipairs({ "TRAIT_CONFIG_LIST_UPDATED", "ACTIVE_COMBAT_CONFIG_CHANGED", "TRAIT_TREE_CURRENCY_INFO_UPDATED", "TRAIT_NODE_CHANGED", "PLAYER_ENTERING_WORLD" }) do
	ns.RegisterEvent(ev, queueRecheck)
end

ns.On("SETTING_CHANGED", function(path)
	if path == "" or path == "gear" or path == "ui" or path == "ui.mode" or (type(path) == "string" and path:sub(1, 5) == "gear.") then invalidate("spec") end
end)
ns.On("ITEMDB_LOADED", function() invalidate("items") end)

-- Login only reads class, level and race: no bag or ItemDB work. The item
-- data loads on the first comparison that needs it (ItemDB.Get).
ns.OnLogin(function()
	refreshPlayer()
	invalidate("spec")
	-- And again a little later, should the talents come with no event at all.
	ns.After(3, queueRecheck)
	ns.After(15, queueRecheck)
end)

---------------------------------------------------------------------------
-- /polestar gear [item link]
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

-- Forever Leveling BiS's gain in its score points, as its own tooltip shows
-- it ("+6.1"), with its share of what it replaces where that says something
-- ("+6.1 (+8%)"), and words past doubling ("+6.1 big upgrade").
-- -> text, outsized
function Gear.PointsText(delta, pct)
	local text = ("%+.1f"):format(delta)
	if pct and pct >= BIG then return text .. " " .. L["big upgrade"], true end
	if pct and math.abs(pct) >= 1 then text = text .. " (" .. (Gear.GainText(pct)) .. ")" end
	return text, false
end

-- Where the spec in use came from (Gear.GetSpec's source).
local SPEC_SOURCE = { setting = L["setting"], talents = L["talents"], default = L["default"], custom = L["custom"], flbis = "Forever Leveling BiS" }

-- /polestar gear spec: what each way of reading the talents found, and what
-- Automatic picks from it and why, for a player to paste into a report.
local READER = { ranks = L["ranks bought"], headers = L["column points"], tabs = L["talent tabs"], primary = L["primary tree"] }
local STAT_NAME = { int = L["Intellect"], ap = L["Attack power"] }

local function columnsText(meta, list)
	if not list then return L["nothing"] end
	local parts = {}
	for i, c in ipairs(list) do
		local spec = meta.specs[i]
		local name = c.name or (spec and L[spec.label]) or ("#" .. i)
		parts[#parts + 1] = tostring(name) .. " " .. (type(c.points) == "number" and c.points or "?")
	end
	return parts[1] and table.concat(parts, ", ") or L["nothing"]
end

function Gear.PrintSpecReport()
	local p = Gear.GetPlayer()
	local meta = p.class and CLASSES[p.class]
	if not (meta and WEIGHTS[p.class]) then
		ns.Print(L["Gear advice: no weights for this class"])
		return
	end
	local _, label, source = Gear.GetSpec()
	if label and source ~= "custom" then label = L[label] end
	local modeSuffix = (source ~= "custom" and not scoredBy) and (" · " .. Gear.ModeLabel(weightMode)) or ""
	ns.Print(L["Gear weights"] .. ": " .. tostring(label) .. modeSuffix .. " (" .. (SPEC_SOURCE[source] or tostring(source)) .. ")")
	local key, how, r = Gear.DetectSpec(p.class, p.classID, true)
	local function line(s) DEFAULT_CHAT_FRAME:AddMessage("  " .. s) end
	local none = L["none"]
	line(("%s: %s %s: %s, %s: %s%s"):format(L["Talent configs"], L["spec group"], tostring(r.group or none),
		tostring(r.groupConfig or none), L["active config"], tostring(r.activeConfig or none),
		r.loaded == false and (" (" .. L["not loaded yet"] .. ")") or ""))
	for _, config in ipairs(r.configs) do
		line(("%s, %s %s: %s"):format(READER.ranks, L["config"], config, columnsText(meta, r.ranks[config])))
		line(("%s, %s %s: %s"):format(READER.headers, L["config"], config, columnsText(meta, r.headers[config])))
	end
	line(("%s: %s"):format(L["Talent tabs"], columnsText(meta, r.tabs)))
	line(("%s: %s"):format(L["Primary tree"], r.primary and tostring(r.primary) or none))
	local spec = specByKey(p.class, key)
	local name = spec and L[spec.label] or tostring(key)
	if how == "talents" then
		local from = READER[r.reader] .. (r.config and (", " .. L["config"] .. " " .. r.config) or "")
		line((L["Automatic: %s, the most points (%s)"]):format(name, from))
	elseif r.pending then
		line((L["Automatic: %s, the class default until the talents load"]):format(name))
	else
		line((L["Automatic: %s, the class default (no talent points found)"]):format(name))
	end
	-- The talents that turn one stat into another, counted in the weights in use.
	for _, t in ipairs(weightTalents or {}) do
		line(("%s: %s %d/%d, %s +%.2f"):format(L["Talents in the weights"], Client.SpellName(t.spell) or ("#" .. t.spell),
			t.ranks, t.max, STAT_NAME[t.from] or t.from, t.add))
	end
	-- Forever Leveling BiS, when it is installed: what of it gear advice uses.
	if FLB.Installed and FLB.Installed() then
		local v = FLB.Version()
		local how = (not v and L["not used: off in Settings"]) or (scoredBy and L["its gains, scores and spec are used"])
			or (Gear.UsesFLB(1) and L["its bag arrows are used"]) or L["not used while Stat weights names a spec or custom weights"]
		line(v and (L["Forever Leveling BiS (API version %d): %s"]):format(v, how) or (L["Forever Leveling BiS: %s"]):format(how))
	end
end

-- /polestar gear scales: the custom scales for this class, the chosen one marked.
function Gear.PrintScales()
	local class = Gear.GetPlayer().class
	local list = class and Gear.Scales.List(class) or {}
	if #list == 0 then
		ns.Print(L["No custom scales yet. /polestar gear import adds one."])
		return
	end
	local chosen = class and Gear.Scales.Chosen(class)
	ns.Print(L["Custom scales"] .. ":")
	for i, sc in ipairs(list) do
		DEFAULT_CHAT_FRAME:AddMessage(("  %s%d. %s"):format(chosen == sc and ">" or " ", i, sc.name))
	end
end

ns.RegisterCommand("gear", function(rest)
	rest = rest or ""
	local sub, arg = rest:match("^(%a+)%s*(.-)%s*$")
	if sub == "scales" then
		if ns.UI and ns.UI.ShowScales then ns.UI.ShowScales() else Gear.PrintScales() end
		return
	elseif sub == "adjust" then
		if ns.UI and ns.UI.ShowAdjust then ns.UI.ShowAdjust() end
		return
	elseif sub == "import" then
		if arg ~= "" then
			local class = Gear.GetPlayer().class
			local ok, res = Gear.Scales.Import(arg, class)
			ns.Print(ok and Gear.Scales.Summary(res) or Gear.Scales.ErrorText(res))
		elseif ns.UI and ns.UI.ShowScaleImport then
			ns.UI.ShowScaleImport()
		end
		return
	elseif sub == "spec" then
		Gear.PrintSpecReport()
		return
	end
	local key, label, source = Gear.GetSpec()
	if not key then
		ns.Print(L["Gear advice: no weights for this class"])
		return
	end
	if label and source ~= "custom" then label = L[label] end
	if rest == nil or rest == "" then
		local modeSuffix = (source ~= "custom" and not scoredBy) and (" · " .. Gear.ModeLabel(weightMode)) or ""
		ns.Print(L["Gear weights"] .. ": " .. tostring(label) .. modeSuffix .. " (" .. (SPEC_SOURCE[source] or tostring(source)) .. ")")
		if scoredBy then DEFAULT_CHAT_FRAME:AddMessage("  " .. Gear.ScoredFor()) end
		DEFAULT_CHAT_FRAME:AddMessage("  " .. L["Choose them in Settings > Questing > Rewards & gear > Stat weights. /polestar gear spec: how Automatic picks them."])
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
		-- Forever Leveling BiS's gain in its score points, as its tooltip shows
		-- it; with no worn score its gain measures against, the gain alone.
		local gain = (r.flbis and (Gear.PointsText(r.delta, r.pct))) or (r.empty and L["empty slot"])
			or (r.pct and (Gear.GainText(r.pct))) or L["empty slot"]
		if r.flbis and not r.old then
			ns.Print(("%s: %s"):format(tostring(label), gain))
		else
			ns.Print(("%s: %.1f -> %.1f (%s)"):format(tostring(label), r.old or 0, r.new or 0, gain))
		end
	end
end, L["Gear advice: weights in use, or compare an item link"])
