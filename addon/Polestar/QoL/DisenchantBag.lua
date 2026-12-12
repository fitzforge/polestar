-- The green items an Enchanter can break now, for the Enchanting guides'
-- "Disenchant green items until 20" step (Enchanting, Tailoring +
-- Enchanting): the bags' uncommon (green) weapons and armour that
-- Disenchant takes, the step's ways (disenchant the greens you have, buy
-- cheap ones at the Auction House, skip), and the cast the quest item button
-- and the step key offer for the first of them (QoL/Buttons.lua).
--
--   DisenchantBag.Scan() -> { entry, ... }   the bags' greens, by item level; read again
--       after a bag, gear, skill or item-cache change. entry = { bag, slot, item, link, name, icon, quality, level }
--   DisenchantBag.Eligible(bag, slot, rank) -> entry | nil, why   one slot ("quality", "kind", "level", "quest",
--       "skill", "upgrade", "better", "pending")
--   DisenchantBag.SkillFor(level) -> the Enchanting skill an item of that item level takes
--   DisenchantBag.Macro(entry) -> "/cast Disenchant\n/use <bag> <slot>" (the spell's name in the client's language)
--   DisenchantBag.Holds(entry) -> whether its slot still holds that item (the buttons' PreClick checks it)
--   DisenchantBag.Step(guide, s) -> { skill, auction, skip } goal indexes | nil   a disenchanting step: a `skill
--       <Enchanting> N "<words>" either` goal beside its `either` tasks (the Auction House's, then the way out)
--   DisenchantBag.Way(guideId, count) -> "disenchant" | "auction" | "skip"   the way taken: the player's pick,
--       else Disenchant greens you have while the bags hold any, the way out without (free; the step stays until the
--       player clicks it, the step's completion is its skill or that tick)
--   DisenchantBag.SetWay(guideId, way)   the player's pick, per character (QoL.State().disenchantWays)
--   DisenchantBag.Offer(view, raw) -> entry | nil   what the item button and the step key disenchant now: the current
--       step is a disenchanting step whose skill goal is open, its way is Disenchant greens you have, the character
--       knows Disenchant and is not on a flight
--
-- An item counts when it is in the bags (never worn: the worn slots are not read), uncommon (green, quality 2: the
-- step says greens, and a rare or epic broken by a click is a costly mistake),
-- a weapon or armour (item class 2 or 4: the client's ItemDisenchantLoot covers only those), of item level 5 or more
-- (the table's first band), not a quest's item and not bound to a quest (C_Container.GetContainerItemQuestInfo,
-- bindType 4), within the character's Enchanting skill (SkillFor: Classic's per-item requirement, 1 to item level 20
-- and 25 more every 5 levels; ASSUMED for Forever, whose client table leaves the requirement to the server), and not
-- rated an upgrade by Polestar's gear advice (Gear.IsUpgrade or Gear.FillsEmptySlot: the bag arrow's "upgrade"); a
-- soulbound one also not when it is better at all than what is worn (Gear.CompareToEquipped's delta above 0, under
-- the upgrade threshold too). An answer the gear advice has not got yet (`pending`) leaves the item out until it
-- has. Fires DISENCHANT_BAG_CHANGED when the list may have changed.
--
-- Client: C_Container (QoL.Client.SlotInfo, SlotQuest), C_Item.GetItemInfo/GetItemInfoInstant (Compat.ItemKind,
-- ItemLevel, ItemBinding), the Enchanting skill (Compat.GetSkillRank), Disenchant's name (Compat.SpellName).

local ADDON, ns = ...
local QoL = ns.QoL
local Client = QoL.Client

local type, ipairs, floor, min, format, sort = type, ipairs, math.floor, math.min, string.format, table.sort

local DB = {}
QoL.DisenchantBag = DB
ns.DisenchantBag = DB

DB.SPELL = 13262 -- Disenchant
DB.LINE = 333 -- Enchanting
DB.LIST = 3 -- the items the step names before "and N more"

local function C() return ns.Compat end

-- Classic's requirement: item level 20 and below at any skill, then 25 more for every 5 item levels (21-25: 25,
-- 56-60: 200, 61-65: 225), up to 300. UNVERIFIED for Forever: its client table (ItemDisenchantLoot) leaves the skill
-- to the server; an in-game check is a green above the skill refused with "requires Enchanting N".
function DB.SkillFor(level)
	if type(level) ~= "number" or level <= 20 then return 1 end
	return min(300, 25 * (floor((level - 21) / 5) + 1))
end

local function rankNow()
	local G = C().GetSkillRank
	return G and G(DB.LINE) or nil
end

-- Polestar's gear advice on a bag item: "upgrade" (Gear.IsUpgrade or Gear.FillsEmptySlot), "better" (soulbound and
-- better than what is worn at all), "pending" (not answered yet), or nil. No gear advice: nil.
local function gearSays(link, bound)
	local G = ns.Gear
	if not (G and G.IsEnabled and G.IsEnabled() and G.CompareToEquipped) then return nil end
	local r = G.CompareToEquipped(link)
	if type(r) ~= "table" then return nil end
	if r.pending then return "pending" end
	if (G.IsUpgrade and G.IsUpgrade(link)) or (G.FillsEmptySlot and G.FillsEmptySlot(link)) then return "upgrade" end
	if bound and r.usable and type(r.delta) == "number" and r.delta > 0 then return "better" end
	return nil
end

local waiting = {} -- items asked of the server: their arrival reads the bags again

function DB.Eligible(bag, slot, rank)
	local info = Client.SlotInfo(bag, slot)
	local id = type(info) == "table" and info.itemID
	if type(id) ~= "number" then return nil, "empty" end
	local Cm = C()
	local quality = info.quality or Cm.GetItemQuality(id)
	if quality ~= 2 then return nil, "quality" end
	if not QoL.DisenchantKind(id) then return nil, "kind" end
	local link = info.hyperlink
	local level = Cm.ItemLevel(type(link) == "string" and link or id)
	local bind = Cm.ItemBinding(id)
	if not level or not bind then
		waiting[id] = true
		Cm.RequestItem(id)
		return nil, "pending"
	end
	if level < 5 then return nil, "level" end
	if bind == 4 or Client.SlotQuest(bag, slot) then return nil, "quest" end
	if DB.SkillFor(level) > (rank or 0) then return nil, "skill" end
	local says = gearSays(type(link) == "string" and link or ("item:" .. id), info.isBound == true)
	if says then return nil, says end
	return { bag = bag, slot = slot, item = id, link = link, name = info.itemName or Cm.GetItemName(id) or ("item:" .. id),
		icon = info.iconFileID or Cm.ItemIcon(id), quality = quality, level = level }
end

local function before(a, b)
	if a.level ~= b.level then return a.level < b.level end
	if a.bag ~= b.bag then return a.bag < b.bag end
	return a.slot < b.slot
end

local list -- the last scan, until something changes
function DB.Scan()
	if list then return list end
	local entries = {}
	list = entries -- An item-data event can invalidate the cache while Eligible runs.
	local rank = rankNow()
	if not rank then return entries end
	for bag = 0, Client.NumBags() do
		if not Client.IsReagentBag(bag) then
			for slot = 1, Client.NumSlots(bag) do
				local e = DB.Eligible(bag, slot, rank)
				if e then entries[#entries + 1] = e end
			end
		end
	end
	sort(entries, before)
	return entries
end

-- Only a list someone read is dropped and announced: away from a disenchanting step nothing scans, so the bag, gear,
-- skill and spell events that come and go all the time never wake the buttons or the window for it.
local function changed()
	if not list then return end
	list = nil
	ns.Fire("DISENCHANT_BAG_CHANGED")
end
DB.Invalidate = changed

function DB.Holds(e)
	if type(e) ~= "table" then return false end
	local info = Client.SlotInfo(e.bag, e.slot)
	if not (type(info) == "table" and info.itemID == e.item) then return false end
	return e.link == nil or info.hyperlink == e.link
end

function DB.Macro(e)
	local name = C().SpellName(DB.SPELL) or "Disenchant"
	return format("/cast %s\n/use %d %d", name, e.bag, e.slot)
end

---------------------------------------------------------------------------
-- The step and its ways
---------------------------------------------------------------------------

local function enchantingSkill(goal)
	return goal.t == "skill" and (goal.skillLine == DB.LINE or goal.skill == "Enchanting")
end

function DB.Step(guide, s)
	local step = type(guide) == "table" and guide.steps and guide.steps[s]
	if not (step and step.goals) then return nil end
	local skill, tasks = nil, {}
	for gi, goal in ipairs(step.goals) do
		if goal.either then
			if enchantingSkill(goal) and goal.text and not skill then
				skill = gi
			elseif goal.t == "task" then
				tasks[#tasks + 1] = gi
			end
		end
	end
	if not (skill and tasks[1]) then return nil end
	-- The way out is the last task; the Auction House's the one before it.
	return { skill = skill, auction = tasks[2] and tasks[1] or nil, skip = tasks[#tasks] }
end

local function ways()
	local s = QoL.State()
	if type(s.disenchantWays) ~= "table" then s.disenchantWays = {} end
	return s.disenchantWays
end

local WAYS = { disenchant = true, auction = true, skip = true }
function DB.SetWay(guideId, way)
	if type(guideId) ~= "string" or (way ~= nil and not WAYS[way]) then return false end
	ways()[guideId] = way
	ns.Fire("DISENCHANT_BAG_CHANGED")
	return true
end

function DB.Way(guideId, count)
	local pick = type(guideId) == "string" and ways()[guideId]
	if WAYS[pick] then return pick end
	return (count or 0) > 0 and "disenchant" or "skip"
end

function DB.Offer(view)
	if not (type(view) == "table" and view.index and view.goals) then return nil end
	if UnitOnTaxi and UnitOnTaxi("player") then return nil end
	local E = ns.Engine
	local G = E and E.GetGuide and E.GetGuide()
	local st = G and DB.Step(G, view.index)
	if not st then return nil end
	local gv = view.goals[st.skill]
	if not (gv and (gv.status == "active" or gv.status == "pending")) then return nil end
	if not C().IsSpellKnown(DB.SPELL) then return nil end
	local items = DB.Scan()
	if DB.Way(G.id, #items) ~= "disenchant" then return nil end
	return items[1]
end

-- What changes the list: the bags (a loot, a disenchant, an item moved or put on), the worn gear and the advice on
-- it, the skill, an item the client had not cached arriving.
for _, e in ipairs({ "BAG_UPDATE_DELAYED", "PLAYER_EQUIPMENT_CHANGED", "SKILL_LINES_CHANGED", "LEARNED_SPELL_IN_TAB", "SPELLS_CHANGED" }) do
	ns.RegisterEvent(e, changed)
end
ns.RegisterEvent("GET_ITEM_INFO_RECEIVED", function(_, id)
	if id and waiting[id] then
		waiting[id] = nil
		changed()
	end
end)
ns.On("GEAR_UPDATED", changed)
