-- The Forever Leveling BiS wish list (setting free.wishlist): the items on the
-- player's wish lists, and the quests that reward them, so Free mode can lead
-- to those quests' givers before they are in the log (Polestar_FreeMode/
-- Free.lua's pick-up rows), and, with free.wishlistReward, a wished reward
-- choice is the one to take (Gear/Picks.lua's QuestPick, QoL/Rewards.lua's
-- Rank). In the core, not the load-on-demand Free mode folder, as the reward
-- picks ask before Free mode ever starts.
--
-- Everything is asked of the copy of Forever Leveling BiS the player runs,
-- through its public API (the global ForeverLevelingBiS_API, version 6, from
-- Forever Leveling BiS 1.16.1; its reference:
-- https://github.com/thunder426/ForeverLevelingBiS-API), as Gear/FLB.lua asks
-- its weights: nothing of that addon is copied into Polestar. Every call is
-- guarded (pcall, a type check of each answer). Without the API's wish lists
-- (Forever Leveling BiS missing or older) there is no wished item.
--   GetWishLists() -> { { name, open, account, items = { { id, itemString?, by? }, ... } }, ... }
--       every list the character sees (GetWishList() alone, the open list's
--       items, when it has no GetWishLists)
--   OnWishListChanged(func): func() after a list changes (an item starred,
--       taken off or got, a list made, renamed, deleted or switched to)
--   GetSources(item) -> { { type = "quest", id = questID, ... }, ... } | nil
--       where the item comes from, for the player's faction
-- Which quest gives an item is Polestar's own Codex (an item's `sources` of
-- type quest); for an item the Codex gives no quest source, the API's
-- GetSources (a quest the Codex does not hold still leads nowhere: Free.lua
-- builds its steps from the Codex).
--
--   Wish.Available() -> bool              -- the API offers the wish lists
--   Wish.Items() -> { itemID, ... }      -- every list the character sees, ids ascending
--   Wish.Signature() -> string            -- the ids as one string (a plan reads it)
--   Wish.Quests() -> { [questID] = { { id, name }, ... } }
--       the quests that reward a wished item the character does not have yet
--       (in the bags, the bank or worn), each with those items
--   Wish.RewardPick() -> bool             -- free.wishlist and free.wishlistReward on
--   Wish.IsWished(itemID) -> bool         -- on a wish list (the ids kept until a list changes:
--                                            the reward marks ask per choice, per redraw)
-- Fires WISHLIST_CHANGED when the API's OnWishListChanged says a list changed.

local ADDON, ns = ...

local type, pairs, ipairs, pcall, tonumber, tostring = type, pairs, ipairs, pcall, tonumber, tostring
local sort, concat = table.sort, table.concat

local Wish = {}
ns.FreeWish = Wish

local GLOBAL = "ForeverLevelingBiS_API"

local function api()
	local t = _G[GLOBAL]
	return type(t) == "table" and t or nil
end

function Wish.Available()
	local t = api()
	return t ~= nil and (type(t.GetWishLists) == "function" or type(t.GetWishList) == "function")
end

-- Adds the item ids of a list's items to the set `into`.
local function addItems(items, into)
	if type(items) ~= "table" then return end
	for _, e in ipairs(items) do
		local id = tonumber(type(e) == "table" and e.id or nil)
		if id and id > 0 then into[id] = true end
	end
end

local function readItems()
	local set, t = {}, api()
	if t and type(t.GetWishLists) == "function" then
		local ok, lists = pcall(t.GetWishLists)
		if ok and type(lists) == "table" then
			for _, list in ipairs(lists) do
				if type(list) == "table" then addItems(list.items, set) end
			end
		end
	elseif t and type(t.GetWishList) == "function" then
		local ok, items = pcall(t.GetWishList)
		if ok then addItems(items, set) end
	end
	return set
end

function Wish.Items()
	local out = {}
	for id in pairs(readItems()) do out[#out + 1] = id end
	sort(out)
	return out
end

function Wish.Signature()
	local ids = Wish.Items()
	for i, id in ipairs(ids) do ids[i] = tostring(id) end
	return concat(ids, ":")
end

function Wish.RewardPick()
	return (ns.Get("free.wishlist") and ns.Get("free.wishlistReward")) and true or false
end

-- The wished ids as a set, until a list changes, and the API table they were
-- read from (another, or the API appearing late, reads them again).
local wishedSet, wishedFrom

-- The API's OnWishListChanged, listened to once per API table: the ids are
-- read again, and WISHLIST_CHANGED tells Free mode and the reward marks.
local listening = setmetatable({}, { __mode = "k" })
local function listen()
	local t = api()
	if not (t and type(t.OnWishListChanged) == "function") or listening[t] then return end
	listening[t] = true
	pcall(t.OnWishListChanged, function()
		wishedSet = nil
		ns.Fire("WISHLIST_CHANGED")
	end)
end

function Wish.IsWished(id)
	id = tonumber(id)
	if not id then return false end
	local t = api()
	if not wishedSet or wishedFrom ~= t then
		wishedSet, wishedFrom = readItems(), t
		listen()
	end
	return wishedSet[id] == true
end
-- Forever Leveling BiS loads first (Polestar's OptionalDeps); at login its API is there.
listen()
if ns.OnLogin then ns.OnLogin(listen) end

-- Whether the character has the item already: in the bags or the bank, or worn.
-- (Forever Leveling BiS takes an item off its lists once it is got; this also
-- covers one already had when it was starred.)
local function owned(id)
	local K = ns.Compat
	if K.GetItemCount and (K.GetItemCount(id, true) or 0) > 0 then return true end
	if K.IsItemEquipped and K.IsItemEquipped(id) then return true end
	return false
end

-- An item's name in the client's language: the client's (an item it has
-- cached), else a pack name while Polestar shows another language, else the
-- Codex's.
local function itemName(id, item)
	local N = ns.Names
	if N and N.Localised() then
		local name = ns.Compat.GetItemName(id) or N.Cached("item", id)
		if name then return name end
	end
	return item.name or ("#" .. id)
end

-- The quests the Codex gives item `id` from -> { questID, ... }.
local function codexQuests(item)
	local out = {}
	for _, src in ipairs(item and type(item.sources) == "table" and item.sources or {}) do
		local q = src.type == "quest" and tonumber(src.quest)
		if q then out[#out + 1] = q end
	end
	return out
end

-- The quests the API's GetSources gives item `id` from -> { questID, ... }
-- (none while it does not offer GetSources, or its answer is not a list).
local function apiQuests(id)
	local out = {}
	local t = api()
	if not (t and type(t.GetSources) == "function") then return out end
	local ok, sources = pcall(t.GetSources, id)
	if not (ok and type(sources) == "table") then return out end
	for _, src in ipairs(sources) do
		local q = type(src) == "table" and src.type == "quest" and tonumber(src.id)
		if q and q > 0 then out[#out + 1] = q end
	end
	return out
end

function Wish.Quests()
	local C = ns.Codex
	local out = {}
	if not (C and C.IsLoaded and C.IsLoaded()) then return out end
	for _, id in ipairs(Wish.Items()) do
		if not owned(id) then
			local item = C.Item(id)
			local quests = codexQuests(item)
			if #quests == 0 then quests = apiQuests(id) end
			local name = item and itemName(id, item) or ns.Compat.GetItemName(id) or ("#" .. id)
			for _, q in ipairs(quests) do
				local list = out[q] or {}
				out[q] = list
				-- (an item can be both a choice and a fixed reward of one quest)
				if not (#list > 0 and list[#list].id == id) then list[#list + 1] = { id = id, name = name } end
			end
		end
	end
	return out
end
