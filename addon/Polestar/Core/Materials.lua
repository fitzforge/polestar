-- Materials: a profession guide's materials, gathered or bought (docs/GUIDE_FORMAT.md, "Materials"). An item a
-- guide both gathers (`collect … gather`) and buys (`auction`) takes one way at a time: the player's pick for it
-- (the get step's ways, UI/GuideFrameKindCraft.lua), else gathered when the character can (the profession and rank
-- its `gather` names, the levels of the mobs it drops from, a farm no longer than Materials.LONG) and bought
-- otherwise; a paired guide gathers what its gathering skill gathers whenever the character has that skill (the
-- guide is there to level it). The Engine applies only the goals of the way an item takes (Engine.lua,
-- Own.materialApplies); the windows read the counts and prices here.
--
--   Materials.Way(guide, item, player[, farmMinutes]) -> "gather" | "buy", reason
--   Materials.Pick(guideId, item) -> "gather" | "buy" | nil: the player's pick for the item in that guide
--   Materials.SetWay(guideId, item, way | nil) -> true | false (MATERIALS_CHANGED, guideId; nil: back to the
--     automatic way)
--   Materials.BuyRows() -> the running guide's materials to buy, for the shopping list at the Auction House
--   Materials.Summary(guideId) -> { items, total, toGet, buy, gather, cost, priced } | nil: what a guide's
--     remaining materials come to before the guide is loaded (UI/Picker.lua's details card, #3649)
--   Materials.AuctionFrame() -> the open Auction House frame, or nil
--   Materials.CanSearch() -> whether the open Auction House supports a search
--   Materials.Search(item, count) -> true: opens a native or Auctionator search for the item and quantity (one native
--     search at a time: a click while one is out waits for it, the last click winning)
--   Materials.SearchWait() -> true while a native search is out or waits, or the Auction House's throttle is not
--     ready; Materials.SearchFailed(item) -> true when its search was dropped twice (MATERIALS_SEARCH on each change)
--   Materials.ToAuctionator(title, list) -> true: Auctionator's shopping list of { { item, name, count } }
--   Materials.Have(item) -> total, parts { bags, bank, mail, coming, alts = { { name, count } }, altsCounted }
--   Materials.Stored(item) -> bank, mail, coming: this character's, out of the bags
--   Materials.Nearest("mailbox" | "bank") -> place | nil: where the arrow fetches a material from
--   Materials.Index(guide) -> { [item] = { gather = { { goal, step } }, auction = { ... } } }
--   Materials.Price(item, count) -> copper | nil, info { each, age, source = "search" | "auctionator" | "broker" |
--     "profiteer" | "tsm", short }
--   Materials.NoteSearch(item, rows): rows { { price = unit copper, quantity } } a search the player made showed
--   Materials.Tracked() -> { [item] = true }: the materials counted
--   Materials.OwnCounts() -> { [item] = n } | nil: this character's (bags, bank, mail), for the Characters page
--
-- Reasons: "selfFound" (a Self-Found character has no Auction House), "noBuy" (nothing buys it in this guide),
-- "noGather" (nothing gathers it in this guide), "picked" (the player's pick), "skill" (the profession or rank its
-- gather way takes is missing, and the guide's earlier steps do not train or raise it), "low" (its mobs more than
-- Materials.LOW levels above the character), "past" (looted while levelling, cloth or meat, and the character
-- Materials.PAST levels beyond its mobs), "long" (farming what is still needed takes over Materials.LONG minutes),
-- "can" (the character can gather it), "paired" (a paired guide's gathering skill gathers it).
--
-- Counts: the bags live; the bank live while it is open, else as at the character's last visit (BANKFRAME_OPENED,
-- PLAYERBANKSLOTS_CHANGED, BANKFRAME_CLOSED; before the first, what the client reports); the mail as at the last
-- look at the inbox (MAIL_INBOX_UPDATE; cash-on-delivery mail left out), plus what the character bought at the
-- Auction House since (COMMODITY_PURCHASED, ITEM_PURCHASED: it comes by mail); the account's other characters of
-- this realm and faction from their Characters snapshot (Alts/Snapshot.lua, `mats`), shown always and counted only
-- with professions.altMaterials on (Fitz). The mail and the purchases count every item: Materials.Have is the one
-- count of what the character holds, the auction house buys' too (Quests/AuctionBuys.lua). The bank snapshot holds
-- the materials of the profession guides and of the guides in the tabs (Materials.Tracked), never the whole bank;
-- an item it does not hold reads what the client reports.
--
-- Prices: what the searches made through Polestar's shopping list showed (Materials.NoteSearch), the cheapest
-- listings, so a count is priced for that many, kept per auction house (realm and faction; the faction alone while
-- the client does not give the realm) for PRICE_DAYS; else the newer of Auctionator's (or Forever Price Broker's
-- Auctionator shim) and Forever Profiteer's (its own scans, its desktop app's hourly prices and Auctionator's, newest
-- first; Auctionator's whole-day age compared at its midpoint); else TSM's market value or minimum buyout (its public
-- API), which gives no age.
-- Shown with their age; they decide nothing.

local _, ns = ...
local Compat = ns.Compat
local pairs, ipairs, type, next, min, max = pairs, ipairs, type, next, math.min, math.max

local Materials = {}
ns.Materials = Materials

ns.RegisterDefaults("professions", {
	altMaterials = false, -- other characters' materials count toward what is still to get
})

-- Before 0.4.4 a guide asked how to get its materials (a card, a window, Options' default for new guides); the
-- get step's ways ask now, per material.
ns.RegisterMigration("materialsAskGone", function(s)
	if type(s.professions) == "table" then s.professions.materials = nil end
end)

-- LONG: minutes of farming past which a material is bought instead.
Materials.LOW, Materials.PAST, Materials.LONG = 2, 5, 45
local PRICE_DAYS = 14
local PRICE_ROWS = 40 -- listings kept per item, cheapest first: enough to price a bracket's cloth
local CALLER = "Polestar" -- the caller id Auctionator's API asks for

---------------------------------------------------------------------------
-- State
---------------------------------------------------------------------------

-- Per character: guides[guideId] = { ways = { [item] = way } }; the bank, mail and coming counts per item;
-- bankSeen once the bank was looked at.
local function state()
	local s = ns.CharState()
	local m = s.materials
	if type(m) ~= "table" then
		m = {}
		s.materials = m
	end
	if type(m.guides) ~= "table" then m.guides = {} end
	if type(m.bank) ~= "table" then m.bank = {} end
	if type(m.mail) ~= "table" then m.mail = {} end
	if type(m.coming) ~= "table" then m.coming = {} end
	return m
end

-- Saved before 0.4.4: a guide's way for every material (mode) and the card's Later (asked); only the picks stay.
ns.OnLogin(function()
	local g = state().guides
	for id, c in pairs(g) do
		if type(c) == "table" then c.mode, c.asked = nil, nil end
		if type(c) ~= "table" or type(c.ways) ~= "table" or next(c.ways) == nil then g[id] = nil end
	end
end)

-- Per account: prices[house][item] = { t = time seen, rows = { { p = unit copper, q = quantity } } }.
local function prices()
	local db = ns.DB()
	if type(db.materials) ~= "table" then db.materials = {} end
	if type(db.materials.prices) ~= "table" then db.materials.prices = {} end
	return db.materials.prices
end

local function refresh()
	local E = ns.Engine
	if E and E.RequestUpdate then E.RequestUpdate() end
end

---------------------------------------------------------------------------
-- The ways
---------------------------------------------------------------------------

-- A goal's material way: "gather" (`collect … gather`), "auction" or nil.
local function wayOf(goal)
	local way = (goal.t == "auction" and "auction") or (goal.t == "collect" and goal.gather and "gather") or nil
	if way and goal.item then return way end
	return nil
end

-- Gather goals whose profession and rank the guide's own earlier steps reach (`train <profession>` from rank 1,
-- `skill <profession> N` to N): the character has it by then, so Materials.CanGather does not ask for it yet.
-- Set by Materials.Index; weak, goals go with their steps.
local reachedByGuide = setmetatable({}, { __mode = "k" })

-- What the steps walked so far bring: known[skill line | lowercase profession name] = the highest rank reached.
local function raise(known, g)
	local rank = (g.t == "train" and 1) or (g.t == "skill" and type(g.level) == "number" and g.level) or nil
	if not rank then return end
	local keys = { g.skillLine or false, type(g.skill) == "string" and g.skill:lower() or false }
	-- A `skill` goal raises a profession the guide trained before it; alone it brings nothing.
	if g.t == "skill" and not ((keys[1] and known[keys[1]]) or (keys[2] and known[keys[2]])) then return end
	for _, key in ipairs(keys) do
		if key and (known[key] or 0) < rank then known[key] = rank end
	end
end

local function reaches(known, w)
	local have = max(w.skillLine and known[w.skillLine] or 0, type(w.skill) == "string" and known[w.skill:lower()] or 0)
	return have >= (w.rank or 1)
end

-- Per guide's steps (weak: steps a guide releases take theirs along): item -> { gather = { { goal, step } },
-- auction = { ... } }, the steps walked once. Built for the guides whose ways are asked (the running ones and the
-- windows'); Materials.Tracked takes only the items (itemSets) of the others.
local indexes = setmetatable({}, { __mode = "k" })
local itemSets = setmetatable({}, { __mode = "k" }) -- steps -> { [item] = true }, until their index is built
function Materials.Index(guide)
	local steps = guide and guide.steps
	if not steps then return {} end
	local ix = indexes[steps]
	if ix then return ix end
	ix = {}
	local known = {}
	for _, step in ipairs(steps) do
		for _, goal in ipairs(step.goals) do
			local way = wayOf(goal)
			if way then
				local w = way == "gather" and type(goal.gather) == "table" and goal.gather or nil
				if w and (w.skillLine or w.skill) and reaches(known, w) then reachedByGuide[goal] = true end
				local e = ix[goal.item]
				if not e then
					e = { gather = {}, auction = {} }
					ix[goal.item] = e
				end
				local list = e[way]
				list[#list + 1] = { goal = goal, step = step }
			end
		end
		-- What a step trains or raises counts from the step after it.
		for _, goal in ipairs(step.goals) do raise(known, goal) end
	end
	indexes[steps], itemSets[steps] = ix, nil
	return ix
end

-- The materials of a guide's steps, keys only: their index once built, else the items alone, walked once.
local function itemsOf(steps)
	local set = indexes[steps] or itemSets[steps]
	if set then return set end
	set = {}
	for _, step in ipairs(steps) do
		for _, goal in ipairs(step.goals) do
			if wayOf(goal) then set[goal.item] = true end
		end
	end
	itemSets[steps] = set
	return set
end

-- The first goal of `list` that is this character's (its step's and its own `only`).
local function firstFor(list, player)
	local matches = ns.Guides.Matches
	for _, e in ipairs(list) do
		if matches(e.step.only, player) and matches(e.goal.only, player) then return e.goal end
	end
	return nil
end

function Materials.SelfFound()
	local P = C_PlayerInfo
	if not (P and P.IsSelfFoundActive) then return false end
	local ok, v = pcall(P.IsSelfFoundActive)
	return ok and Compat.Readable(v) == true
end

-- Whether the character can take gather goal g's way now; else false and why ("skill" | "low" | "past"). A
-- profession and rank the guide itself trains or raises in an earlier step (Materials.Index walked its steps)
-- count as there: the character has them by the time the guide gets to g.
function Materials.CanGather(g, player)
	local w = type(g.gather) == "table" and g.gather or nil
	if not w then return true end
	if (w.skillLine or w.skill) and not reachedByGuide[g] and Compat.GetSkillRank and Compat.Supports("skill") then
		local rank = Compat.GetSkillRank(w.skillLine or w.skill)
		if (rank or 0) < (w.rank or 1) then return false, "skill" end
	end
	local level = player and player.level or 1
	if w.min and level < w.min - Materials.LOW then return false, "low" end
	-- A bag count with no place (cloth or meat looted while levelling) comes no more once the character is past
	-- its mobs; a farm spot stays one.
	if w.max and level > w.max + Materials.PAST and not g.x and not g.candidates then return false, "past" end
	return true
end

-- Whether gather goal g is what a paired guide (two skill lines, the gathering one first: docs/forge/professions.md)
-- gathers with its gathering skill. With no pick, that is gathered whenever the character has the skill: the guide
-- is there to level it too (the player's pick still buys it).
local function pairedGather(guide, g)
	local lines = type(guide.skillLines) == "table" and guide.skillLines
	local w = type(g.gather) == "table" and g.gather
	return lines and #lines >= 2 and w and w.skillLine ~= nil and w.skillLine == lines[1] or false
end

function Materials.Pick(guideId, item)
	local c = guideId and state().guides[guideId]
	local pick = type(c) == "table" and type(c.ways) == "table" and c.ways[item] or nil
	return (pick == "gather" or pick == "buy") and pick or nil
end

-- farmMinutes (optional): a function giving the minutes farming what is still needed takes (nil: not known); a
-- material whose farm is longer than Materials.LONG ("long") is bought when it can be.
function Materials.Way(guide, item, player, farmMinutes)
	local e = guide and item and Materials.Index(guide)[item]
	if not e then return "gather", "noBuy" end
	if Materials.SelfFound() then return "gather", "selfFound" end
	if not firstFor(e.auction, player) then return "gather", "noBuy" end
	local g = firstFor(e.gather, player)
	if not g then return "buy", "noGather" end
	local pick = Materials.Pick(guide.id, item)
	local can, why = Materials.CanGather(g, player)
	-- A gather pick holds only while the character has the profession: without it the gather way is not offered
	-- (Core/KindCraft.lua M.get), so an old pick would leave the step with no way shown.
	if pick and not (pick == "gather" and why == "skill") then return pick, "picked" end
	if pairedGather(guide, g) then
		-- The gathering is the guide's own: only a missing profession or rank buys it.
		if why == "skill" then return "buy", "skill" end
		return "gather", "paired"
	end
	if not can then return "buy", why end
	if type(farmMinutes) == "function" then
		local m = farmMinutes()
		if type(m) == "number" and m > Materials.LONG then return "buy", "long" end
	end
	return "gather", "can"
end

local function changed(guideId)
	ns.Fire("MATERIALS_CHANGED", guideId)
	local E = ns.Engine
	if E and E.RefreshMaterials then E.RefreshMaterials() end
end

function Materials.SetWay(guideId, item, way)
	if not (type(guideId) == "string" and type(item) == "number") or (way ~= nil and way ~= "gather" and way ~= "buy") then return false end
	local g = state().guides
	local c = g[guideId]
	if way then
		if type(c) ~= "table" then
			c = {}
			g[guideId] = c
		end
		if type(c.ways) ~= "table" then c.ways = {} end
		c.ways[item] = way
	elseif type(c) == "table" and type(c.ways) == "table" then
		c.ways[item] = nil
		if next(c.ways) == nil then g[guideId] = nil end
	end
	changed(guideId)
	return true
end

-- The other characters' counts change what is still to get in every guide.
ns.On("SETTING_CHANGED", function(path)
	if path == "professions.altMaterials" or path == "professions" or path == "" then changed(nil) end
end)

---------------------------------------------------------------------------
-- Counts
---------------------------------------------------------------------------

-- The profession guides' materials and those of the guides in the tabs (their steps are in), worked out again when
-- either changes.
local tracked
function Materials.Tracked()
	if tracked then return tracked end
	tracked = {}
	local G, E = ns.Guides, ns.Engine
	local tabs = E and E.TabIds and E.TabIds() or {}
	for _, h in ipairs(G and G.List and G.List() or {}) do
		local def = (h.category == "Professions" or tabs[h.id]) and G.Get(h.id)
		local steps = def and rawget(def, "steps")
		if steps then
			for item in pairs(itemsOf(steps)) do tracked[item] = true end
		end
	end
	return tracked
end
ns.On("GUIDES_REGISTERED", function() tracked = nil end)
ns.On("TABS_CHANGED", function() tracked = nil end)

local bankOpen = false

local function bagCount(item)
	return Compat.GetItemCount(item) or 0
end

local function liveBank(item, bags)
	return max(0, (Compat.GetItemCount(item, true) or 0) - (bags or bagCount(item)))
end

-- The bank: live while it is open or before the first visit; else the snapshot, and for an item it does not hold
-- (tracked only since), what the client reports.
local function stored(s, item, bags)
	local bank
	if not bankOpen and s.bankSeen then bank = s.bank[item] end
	if bank == nil then bank = liveBank(item, bags) end
	return bank, s.mail[item] or 0, s.coming[item] or 0
end

-- The bank as it is now, for every tracked item (0 kept: the snapshot holds the item).
local function takeBank()
	local s = state()
	local bank = {}
	for item in pairs(Materials.Tracked()) do bank[item] = liveBank(item) end
	s.bank, s.bankSeen = bank, true
end

-- The mail as the inbox lists it now, every item, cash on delivery left out; what was bought since the last look
-- is in it.
local function takeMail()
	if not (GetInboxNumItems and GetInboxHeaderInfo and GetInboxItem) then return end
	local mail = {}
	for i = 1, Compat.Readable(GetInboxNumItems()) or 0 do
		local _, _, _, _, _, cod, _, itemCount = GetInboxHeaderInfo(i)
		if (Compat.Readable(cod) or 0) == 0 and (Compat.Readable(itemCount) or 0) > 0 then
			for a = 1, ATTACHMENTS_MAX_RECEIVE or 16 do
				local _, id, _, count = GetInboxItem(i, a)
				id, count = Compat.Readable(id), Compat.Readable(count)
				if id and (count or 0) > 0 then mail[id] = (mail[id] or 0) + count end
			end
		end
	end
	local s = state()
	s.mail, s.coming = mail, {}
end

local function counted()
	refresh()
	ns.Fire("MATERIALS_COUNTS")
end

ns.RegisterEvent("BANKFRAME_OPENED", function()
	bankOpen = true
	takeBank()
	counted()
end)
ns.RegisterEvent("PLAYERBANKSLOTS_CHANGED", function()
	if not bankOpen then return end
	takeBank()
	counted()
end)
ns.RegisterEvent("BANKFRAME_CLOSED", function()
	if bankOpen then takeBank() end
	bankOpen = false
	counted()
end)
ns.RegisterEvent("MAIL_INBOX_UPDATE", function()
	takeMail()
	counted()
end)

-- Bought at the Auction House (any item): on its way by mail until the next look at the inbox.
local function bought(item, quantity)
	item = Compat.Readable(item)
	if type(item) ~= "number" then return end
	local coming = state().coming
	coming[item] = (coming[item] or 0) + max(1, Compat.Readable(quantity) or 1)
	counted()
end
ns.RegisterEvent("COMMODITY_PURCHASED", function(_, item, quantity) bought(item, quantity) end)
ns.RegisterEvent("ITEM_PURCHASED", function(_, item) bought(item, 1) end)

function Materials.Stored(item)
	return stored(state(), item)
end

-- The nearest "mailbox" or "bank" (a banker) for the arrow to fetch a material from (Nav/Nearby.lua): { id, name,
-- map, x, y, f, z } | nil (no navigation module, no such place on the player's side).
function Materials.Nearest(kind)
	local nav = ns.Nav
	local nearby = nav and nav.nearby
	if not (nearby and nearby.Find) then return nil end
	return (nearby.Find(kind))
end

-- A realm name or nil: "" (an entry written while the client read "" for it) is unknown.
local function known(realm)
	return type(realm) == "string" and realm ~= "" and realm or nil
end

-- The account's other characters of this realm and faction holding `item`: { { name, count } }, most first.
-- This realm: the client's, else the one saved on this character's entry (Alts keeps it when the client stops
-- giving it). An entry or a player whose realm is unknown matches any realm.
local function altsWith(item)
	local A = ns.Alts
	local out = {}
	if not (A and A.List and A.Enabled and A.Enabled()) then return out end
	local info = Compat.GetPlayerInfo()
	local list = A.List()
	local mine = known(info.realm)
	if not mine then
		for _, e in ipairs(list) do
			if A.IsCurrent(e) then mine = known(e.realm) end
		end
	end
	for _, e in ipairs(list) do
		local n = type(e.mats) == "table" and e.mats[item]
		local realm = known(e.realm)
		if type(n) == "number" and n > 0 and not A.IsCurrent(e) and e.faction == info.faction and (not realm or not mine or realm == mine) then
			out[#out + 1] = { name = e.name or e.key, count = n }
		end
	end
	table.sort(out, function(a, b) return a.count > b.count end)
	return out
end

function Materials.Have(item)
	local bags = bagCount(item)
	local bank, mail, coming = stored(state(), item, bags)
	local parts = { bags = bags, bank = bank, mail = mail, coming = coming, alts = altsWith(item) }
	local total = parts.bags + bank + mail + coming
	parts.altsCounted = ns.Get("professions.altMaterials") and true or false
	if parts.altsCounted then
		for _, a in ipairs(parts.alts) do total = total + a.count end
	end
	return total, parts
end

function Materials.OwnCounts()
	local tracked = Materials.Tracked()
	if not next(tracked) then return nil end
	local s, out = state(), nil
	for item in pairs(tracked) do
		local bags = bagCount(item)
		local bank, mail, coming = stored(s, item, bags)
		local n = bags + bank + mail + coming
		if n > 0 then
			out = out or {}
			out[item] = n
		end
	end
	return out
end

---------------------------------------------------------------------------
-- Prices
---------------------------------------------------------------------------

-- An auction house's key: "Realm-Faction", or the faction alone while the client does not give the realm
-- (Compat.RealmName).
local function house()
	local info = Compat.GetPlayerInfo()
	local faction = info.faction or "?"
	return info.realm and (info.realm .. "-" .. faction) or faction
end

-- With the realm unknown, the prices kept as "Realm-Faction" move to the faction's key once, when exactly one realm
-- has them for this faction; with several, none moves (they age out). "-Faction", kept while the client read "" for
-- the realm, always moves. An item's newer price wins.
local function claimPrices()
	if Compat.RealmName() then return end
	local all, to = prices(), house()
	local suffix = "-" .. to
	local blank, realmed = nil, {}
	for k, items in pairs(all) do
		if type(k) == "string" and type(items) == "table" and k:sub(-#suffix) == suffix then
			if k == suffix then blank = k else realmed[#realmed + 1] = k end
		end
	end
	local from = {}
	if #realmed == 1 then from[1] = realmed[1] end
	if blank then from[#from + 1] = blank end
	for _, k in ipairs(from) do
		local dest = type(all[to]) == "table" and all[to] or {}
		all[to] = dest
		for item, rec in pairs(all[k]) do
			local held = dest[item]
			if type(rec) == "table" and (type(held) ~= "table" or (rec.t or 0) > (held.t or 0)) then dest[item] = rec end
		end
		all[k] = nil
	end
end

function Materials.NoteSearch(item, rows)
	if type(item) ~= "number" or type(rows) ~= "table" then return end
	local list = {}
	for _, r in ipairs(rows) do
		local p, q = Compat.Readable(r.price), Compat.Readable(r.quantity)
		if type(p) == "number" and p > 0 and type(q) == "number" and q > 0 then list[#list + 1] = { p = p, q = q } end
	end
	table.sort(list, function(a, b) return a.p < b.p end)
	for i = #list, PRICE_ROWS + 1, -1 do list[i] = nil end
	local all = prices()
	local h = house()
	all[h] = all[h] or {}
	all[h][item] = #list > 0 and { t = Compat.Now(), rows = list } or nil
	refresh()
	ns.Fire("MATERIALS_PRICES", item)
end

local TSM_SOURCES = { "DBMarket", "DBMinBuyout" }

local function addonLoaded(name)
	local fn = C_AddOns and C_AddOns.IsAddOnLoaded
	if not fn then return nil end
	return fn(name) and true or false
end

-- Auctionator's price of one, its age in seconds (its days since the scan), and its source
-- ("auctionator", or "broker" when Forever Price Broker provides the shim without Auctionator), or nil.
local function auctionator(item)
	local api = Auctionator and Auctionator.API and Auctionator.API.v1
	if not (api and api.GetAuctionPriceByItemID) then return nil end
	local source = (addonLoaded("Auctionator") == false and addonLoaded("ForeverBagValue")) and "broker" or "auctionator"
	local ok, price = pcall(api.GetAuctionPriceByItemID, CALLER, item)
	if not (ok and type(price) == "number" and price > 0) then return nil end
	local days
	if api.GetAuctionAgeByItemID then
		local okAge, d = pcall(api.GetAuctionAgeByItemID, CALLER, item)
		days = okAge and type(d) == "number" and d or nil
	end
	return price, days and days * 86400 or nil, source
end

-- Forever Profiteer's lowest listing at this faction's auction house and its age in seconds, or nil (also when a
-- newer snapshot lists none: quantity 0). It has no public API; Market.Current is the call its own windows price with.
local function profiteer(item)
	local market = type(ForeverProfiteer) == "table" and type(ForeverProfiteer.Market) == "table" and ForeverProfiteer.Market
	if not (market and type(market.Current) == "function") then return nil end
	local ok, price, quantity, age = pcall(market.Current, item)
	if not (ok and type(price) == "number" and price > 0) or quantity == 0 then return nil end
	return price, type(age) == "number" and age or nil
end

-- TSM's market value of one, or its minimum buyout when it has no market value (its public API), or nil.
local function tsm(item)
	local api = type(TSM_API) == "table" and TSM_API
	if not (api and type(api.GetCustomPriceValue) == "function") then return nil end
	local itemString = "i:" .. item
	for _, source in ipairs(TSM_SOURCES) do
		local ok, price = pcall(api.GetCustomPriceValue, source, itemString)
		if ok and type(price) == "number" and price > 0 then return price end
	end
	return nil
end

function Materials.Price(item, count)
	count = max(1, count or 1)
	local h = prices()[house()]
	local rec = h and h[item]
	local now = Compat.Now()
	if type(rec) == "table" and type(rec.rows) == "table" and rec.rows[1] and now - (rec.t or 0) <= PRICE_DAYS * 86400 then
		local total, left = 0, count
		for _, r in ipairs(rec.rows) do
			local take = min(left, r.q)
			total, left = total + take * r.p, left - take
			if left <= 0 then break end
		end
		return total, { each = rec.rows[1].p, age = now - rec.t, source = "search", short = left > 0 and left or nil }
	end
	-- The newer of Auctionator's and Forever Profiteer's; one with no age loses to one with an age.
	-- Auctionator reports whole days (0 = sometime in the last 24 h), so compare it at the midpoint
	-- of its day (age + 12 h) against Forever Profiteer's exact seconds.
	local each, age, source = auctionator(item)
	local atrCompare = age and (age + 43200) or nil
	local fp, fpAge = profiteer(item)
	if fp and (not each or (fpAge and (not atrCompare or fpAge < atrCompare))) then each, age, source = fp, fpAge, "profiteer" end
	if not each then
		each = tsm(item)
		source = "tsm"
	end
	if each then return each * count, { each = each, age = age, source = source } end
	return nil
end

-- Auctionator updates its cached prices when scans or searches finish.
local auctionatorWatched
local function watchAuctionator()
	if auctionatorWatched then return end
	local api = Auctionator and Auctionator.API and Auctionator.API.v1
	if not (api and api.RegisterForDBUpdate) then return end
	auctionatorWatched = pcall(api.RegisterForDBUpdate, CALLER, function()
		refresh()
		ns.Fire("MATERIALS_PRICES")
	end)
	if auctionatorWatched then ns.Fire("MATERIALS_PRICES") end
end

ns.OnLogin(watchAuctionator)
ns.RegisterEvent("ADDON_LOADED", function(_, name)
	if name == "Auctionator" then ns.After(0, watchAuctionator) end
end)

-- Prices older than PRICE_DAYS are forgotten at login, after the move to the realm-less key.
ns.OnLogin(function()
	claimPrices()
	local cutoff = Compat.Now() - PRICE_DAYS * 86400
	for _, items in pairs(prices()) do
		if type(items) == "table" then
			for item, rec in pairs(items) do
				if type(rec) ~= "table" or (rec.t or 0) < cutoff then items[item] = nil end
			end
		end
	end
end)

-- A list to buy for Auctionator, while it is installed: its shopping list `title` searching each item by its exact
-- name in the client's language, with the count to buy (its public API). list: { { item, name, count } }. -> true
-- when the list was made.
function Materials.ToAuctionator(title, list)
	local api = Auctionator and Auctionator.API and Auctionator.API.v1
	if not (api and api.CreateShoppingList and api.ConvertToSearchString) then return false end
	local terms = {}
	for _, e in ipairs(list) do
		local name = Compat.GetItemName(e.item) or e.name
		local ok, term = pcall(api.ConvertToSearchString, CALLER, { searchString = name, isExact = true, quantity = e.count })
		if ok and type(term) == "string" then terms[#terms + 1] = term end
	end
	if #terms == 0 then return false end
	return (pcall(api.CreateShoppingList, CALLER, title, terms))
end

function Materials.AuctionatorLoaded()
	local api = Auctionator and Auctionator.API and Auctionator.API.v1
	return api and api.CreateShoppingList and true or false
end

---------------------------------------------------------------------------
-- The shopping list at the Auction House (UI/AuctionBuys.lua shows these under the quest items)
---------------------------------------------------------------------------

-- The running guide's materials to buy, the earliest section first: { { guide, guideTitle, section, item, name,
-- toBuy, need, have, price, info } }, from Engine.MaterialRows: each still to get whose way is Buy.
function Materials.BuyRows()
	local out = {}
	local E = ns.Engine
	local g = E and E.GetGuide and E.GetGuide()
	if not (g and E.MaterialRows) or Materials.SelfFound() then return out end
	for _, sec in ipairs(E.MaterialRows()) do
		for _, row in ipairs(sec.items) do
			if row.way == "buy" and row.toGet > 0 then
				out[#out + 1] = { guide = g.id, guideTitle = g.title, section = sec.title, item = row.item, name = row.name, toBuy = row.toGet,
					need = row.need, have = row.held, price = row.price, info = row.info }
			end
		end
	end
	return out
end

-- What a profession guide's materials come to (what the character still needs),
-- before the guide is loaded (UI/Picker.lua's details card, #3649). Peeks the
-- guide's steps and releases them when done. -> nil if the guide has no
-- remaining material goals, else { items = { { item, name, need, have, toGet,
-- way, price, info } }, total, toGet, buy, gather, cost, priced }.
function Materials.Summary(guideId)
	local G = ns.Guides
	local def = guideId and G and G.Get and G.Get(guideId)
	if type(def) ~= "table" then return nil end
	local steps, fresh = G.Peek(guideId)
	if type(steps) ~= "table" then
		G.Unpeek(guideId, fresh)
		return nil
	end
	local okP, player = pcall(Compat.GetPlayerInfo)
	player = okP and type(player) == "table" and player or {}
	local sections = def.sections
	local hasSkill = Compat.GetSkillRank and Compat.Supports and Compat.Supports("skill")
	local bySec, order = {}, {}
	for _, step in ipairs(steps) do
		local n = step.section or 0
		local sec = n > 0 and sections and sections[n] or nil
		local passed = false
		if sec and hasSkill then
			local rank = Compat.GetSkillRank(sec.skillLine or sec.skill) or 0
			if sec.to and rank >= sec.to then passed = true end
		end
		if not passed and G.Matches(step.only, player) and type(step.goals) == "table" then
			for _, goal in ipairs(step.goals) do
				local item = goal.item
				if item and (goal.t == "auction" or goal.gather) and G.Matches(goal.only, player) then
					local e = bySec[n]
					if not e then
						e = { n = n, items = {}, at = {} }
						bySec[n] = e
						order[#order + 1] = e
					end
					local row = e.at[item]
					if not row then
						row = { item = item, name = goal.itemName or Compat.GetItemName(item) or ("#" .. item), need = 0 }
						e.at[item] = row
						e.items[#e.items + 1] = row
						row.way = Materials.Way(def, item, player)
					end
					local count = goal.count or 1
					if goal.t == "auction" then
						row.buy, row.need = true, count
					elseif not row.buy then
						row.need = max(row.need, count)
					end
				end
			end
		end
	end
	if #order == 0 then
		G.Unpeek(guideId, fresh)
		return nil
	end
	table.sort(order, function(a, b) return a.n < b.n end)
	local held, items, byItem = {}, {}, {}
	for _, e in ipairs(order) do
		for _, row in ipairs(e.items) do
			local item = row.item
			if held[item] == nil then held[item] = (Materials.Have(item)) end
			local take = min(held[item], row.need)
			held[item] = held[item] - take
			local toGet = row.need - take
			local agg = byItem[item]
			if not agg then
				agg = { item = item, name = row.name, need = 0, have = 0, toGet = 0, way = row.way }
				byItem[item] = agg
				items[#items + 1] = agg
			end
			agg.need = agg.need + row.need
			agg.have = agg.have + take
			agg.toGet = agg.toGet + toGet
		end
	end
	G.Unpeek(guideId, fresh)
	local toGetN, buyN, gatherN, cost, priced = 0, 0, 0, 0, 0
	for _, agg in ipairs(items) do
		if agg.toGet > 0 then
			toGetN = toGetN + 1
			if agg.way == "buy" then
				buyN = buyN + 1
				local price, info = Materials.Price(agg.item, agg.toGet)
				agg.price, agg.info = price, info
				if price and not (info and info.short) then
					cost, priced = cost + price, priced + 1
				end
			else
				gatherN = gatherN + 1
			end
		end
	end
	return { items = items, total = #items, toGet = toGetN, buy = buyN, gather = gatherN, cost = cost, priced = priced }
end

-- Searching. Materials.Search opens the game's own buy view of an item at the open Auction House (as a click on it
-- in the game's browse list does) and fills in the count to buy once its listings are there; buying stays the
-- game's Buy Now, the player's own click. What a search shows is kept as the item's prices (Materials.NoteSearch):
-- the searches Polestar opened and those the player makes for a tracked material.
-- In gamepad mode (ns.GamepadUI) the game's gamepad managers take taint from an addon that drives the Auction House
-- window (its buy view, its quantity event), and the controller's own actions are then blocked (#3700). There the
-- search is only the game's browse query for the item's name: the window fills its list from its own event, and
-- the player picks the result and the count.
-- The server throttles the Auction House's queries (C_AuctionHouse.IsThrottledMessageSystemReady and the
-- AUCTION_HOUSE_THROTTLED_* events, which name no query): a query sent too soon is queued, and one queued behind
-- another is dropped. So one Polestar search is out at a time, sent only while the throttle is ready; a click
-- meanwhile waits (the last one wins) and goes once the search is answered and the throttle ready again. A
-- search dropped before it went out is sent again once; dropped again, its row says so (Materials.SearchFailed).
-- One unanswered after SEARCH_TIMEOUT seconds is let go, so the Search buttons never stay locked. Only a click
-- sends anything: nothing here queries on its own.
Materials.SEARCH_TIMEOUT = 5

local searching = {} -- item -> the count to fill in when its listings come
local keyWait -- an item whose auction key the client is still loading
local pending -- the search out: { item, count, resent, browse (gamepad), wire (went out), token }
local waiting -- a click while one was out: { item, count, resent }
local failed = {} -- item -> true: its search was dropped twice
local token = 0

local function shown(frame)
	return type(frame) == "table" and frame.IsShown and frame:IsShown()
end

function Materials.AuctionFrame()
	if shown(AuctionHouseFrame) then return AuctionHouseFrame end
	if shown(AuctionFrame) then return AuctionFrame end
end

local function nativeSearch()
	local AH = C_AuctionHouse
	if not (shown(AuctionHouseFrame) and AH and AH.MakeItemKey and AH.GetItemKeyInfo) then return false end
	if ns.GamepadUI() then return AH.SendBrowseQuery ~= nil end
	return AuctionHouseFrame.SelectBrowseResult ~= nil
end

local function auctionatorSearch()
	if ns.GamepadUI() then return nil end
	local api = Auctionator and Auctionator.API and Auctionator.API.v1
	return api and api.MultiSearchAdvanced
end

function Materials.CanSearch()
	return not not (nativeSearch() or (Materials.AuctionFrame() and auctionatorSearch()))
end

local function ready()
	local AH = C_AuctionHouse
	return not (AH and AH.IsThrottledMessageSystemReady) or AH.IsThrottledMessageSystemReady() and true or false
end

function Materials.SearchWait()
	return nativeSearch() and (pending ~= nil or waiting ~= nil or not ready()) or false
end

function Materials.SearchFailed(item)
	return failed[item] == true
end

local function changed()
	ns.Fire("MATERIALS_SEARCH")
end

local function openItem(item)
	local AH = C_AuctionHouse
	local key = AH.MakeItemKey(item)
	local info = AH.GetItemKeyInfo(key)
	if not info then
		keyWait = item
		return
	end
	keyWait = nil
	if ns.GamepadUI() then
		searching[item] = nil
		local order = Enum and Enum.AuctionHouseSortOrder
		AH.SendBrowseQuery({ searchString = info.itemName or "", sorts = { { sortOrder = order and order.Price or 0, reverseSort = false } },
			filters = {}, itemClassFilters = {} })
		return
	end
	-- The window asks for an item's listings when its buy view comes up. One already up only takes the new item and
	-- waits on "Searching..." for listings nobody asked for: there it is asked as the view's refresh button does.
	local F, ctx = AuctionHouseFrame, AuctionHouseSearchContext
	local up = shown(info.isCommodity and F.CommoditiesBuyFrame or F.ItemBuyFrame)
	F:SelectBrowseResult({ itemKey = key, minPrice = 0, totalQuantity = 0 })
	if up and ctx and F.RefreshSearchResults then
		F:RefreshSearchResults(info.isCommodity and ctx.BuyCommodities or ctx.BuyItems, key)
	end
end

local send

-- The click that waited goes once nothing of ours is out and the throttle is ready.
local function pump()
	if pending or not waiting or not ready() or not nativeSearch() then return end
	local w = waiting
	waiting = nil
	send(w.item, w.count, w.resent)
end

-- Our search answered (or let go): the next one may go.
local function settle()
	pending = nil
	pump()
	changed()
end

function send(item, count, resent)
	token = token + 1
	local mine = token
	failed[item] = nil
	searching[item] = count
	pending = { item = item, count = count, resent = resent, browse = ns.GamepadUI(), token = mine }
	ns.After(Materials.SEARCH_TIMEOUT, function()
		if not (pending and pending.token == mine) then return end
		searching[item], keyWait = nil, nil
		settle()
	end)
	openItem(item)
	changed()
end

function Materials.Search(item, count)
	if type(item) ~= "number" or not Materials.AuctionFrame() then return false end
	count = max(1, count or 1)
	if nativeSearch() then
		if pending or not ready() then
			waiting = { item = item, count = count }
			changed()
		else
			send(item, count)
		end
		return true
	end
	local search, name = auctionatorSearch(), Compat.GetItemName(item)
	if not (search and name) then return false end
	return (pcall(search, CALLER, { { searchString = name, isExact = true, quantity = count } }))
end

-- The listings of our search's item came.
local function answered(item)
	if pending and not pending.browse and pending.item == item then settle() end
end

-- A stackable's listings (COMMODITY_SEARCH_RESULTS_UPDATED): priced per unit, cheapest first; then the count to buy
-- of a search Polestar opened, through the window's own quantity event (its buy panel and its list both take it).
ns.RegisterEvent("COMMODITY_SEARCH_RESULTS_UPDATED", function(_, item)
	item = Compat.Readable(item)
	answered(item)
	local AH = C_AuctionHouse
	if type(item) ~= "number" or not AH or not (searching[item] or Materials.Tracked()[item]) then return end
	local rows = {}
	for i = 1, Compat.Readable(AH.GetNumCommoditySearchResults(item)) or 0 do
		local r = AH.GetCommoditySearchResultInfo(item, i)
		if type(r) == "table" then rows[#rows + 1] = { price = r.unitPrice, quantity = r.quantity } end
	end
	Materials.NoteSearch(item, rows)
	local want = searching[item]
	if not want then return end
	searching[item] = nil
	local F, M = AuctionHouseFrame, AuctionHouseFrameMixin
	local event = M and M.Event and M.Event.CommoditiesQuantitySelectionChanged
	if event and F and F.TriggerEvent then
		ns.After(0, function()
			if not ns.GamepadUI() and nativeSearch() then F:TriggerEvent(event, want) end
		end)
	end
end)

-- Another item's listings (ITEM_SEARCH_RESULTS_UPDATED: a pattern, gear): each listing's buyout over its count.
ns.RegisterEvent("ITEM_SEARCH_RESULTS_UPDATED", function(_, key)
	local item = type(key) == "table" and Compat.Readable(key.itemID) or nil
	answered(item)
	local AH = C_AuctionHouse
	if type(item) ~= "number" or not AH or not (searching[item] or Materials.Tracked()[item]) then return end
	searching[item] = nil
	local rows = {}
	for i = 1, Compat.Readable(AH.GetNumItemSearchResults(key)) or 0 do
		local r = AH.GetItemSearchResultInfo(key, i)
		local q = type(r) == "table" and max(1, Compat.Readable(r.quantity) or 1)
		local buyout = q and Compat.Readable(r.buyoutAmount)
		if buyout then rows[#rows + 1] = { price = math.floor(buyout / q), quantity = q } end
	end
	Materials.NoteSearch(item, rows)
end)

-- The gamepad's browse query answered.
ns.RegisterEvent("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", function()
	if pending and pending.browse then settle() end
end)

ns.RegisterEvent("ITEM_KEY_ITEM_INFO_RECEIVED", function(_, item)
	if keyWait and Compat.Readable(item) == keyWait and nativeSearch() then openItem(keyWait) end
end)

-- The throttle. We send only while it is ready, so the message that goes out while ours is pending is ours, the
-- answer after it too (an item with no listings may bring no results event), and a message dropped before ours
-- went out was ours.
ns.RegisterEvent("AUCTION_HOUSE_THROTTLED_MESSAGE_SENT", function()
	if pending then pending.wire = true end
	changed()
end)
ns.RegisterEvent("AUCTION_HOUSE_THROTTLED_MESSAGE_RESPONSE_RECEIVED", function()
	if pending and pending.wire then settle() end
end)
ns.RegisterEvent("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED", function()
	if not pending or pending.wire then return end
	local p = pending
	pending, searching[p.item], keyWait = nil, nil, nil
	if p.resent then
		failed[p.item] = true
	elseif not waiting then
		waiting = { item = p.item, count = p.count, resent = true }
	end
	settle()
end)
ns.RegisterEvent("AUCTION_HOUSE_THROTTLED_SYSTEM_READY", function()
	pump()
	changed()
end)

ns.RegisterEvent("AUCTION_HOUSE_CLOSED", function()
	searching, keyWait, pending, waiting, failed = {}, nil, nil, nil, {}
	changed()
end)

-- Drop per-steps indexes when Guides.Release frees a deferred guide's steps
-- (Lua 5.1 weak-keyed tables do not collect entries whose values reference steps/goals).
ns.On("GUIDE_RELEASED", function(_, oldSteps)
	indexes[oldSteps] = nil
	itemSets[oldSteps] = nil
end)
