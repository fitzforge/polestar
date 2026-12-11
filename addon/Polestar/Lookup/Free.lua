-- Free mode's door (#3701): the character's own quest log as a guide, in a
-- tab of its own (docs/ARCHITECTURE.md, "Free mode"). The mode itself is the
-- folder Polestar_FreeMode, loaded on demand: the first time Free mode starts,
-- or at ADDON_LOADED when a saved Free mode tab comes back (its planner kind,
-- below). Here: its settings, its command, the planner kind and what the guide
-- window asks before it is loaded; its own functions take these places as it
-- loads.
--
--   Free.GUIDE ; Free.ADDON
--   Free.IsGuide(id) -> bool ; Free.IsOn() -> bool   -- its guide; its tab open
--   Free.Load() -> true | nil, reason                -- Data.Pack(Free.ADDON)
--   Free.Start() / Free.Toggle()                      -- load, then the mode's own
--   Free.SetPick("balanced" | "near" | "xp")         -- setting free.pick
--   Free.Pick() -> rule ; Free.NextPick(rule?) -> rule ; Free.PickLabel(rule) -> text
--   Free.PickRule(rule) -> text                       -- one line on what an order does
--   Free.Why() -> text | nil                         -- why Free mode's first quest is first
--   Free.MenuItems() ; Free.RowItems(q) ; Free.ReturnTitle() ; Free.Stop()
--   Free.Pinned() ; Free.Pin(q, on)                   -- the quest Free mode takes first (the world map's click)
--   Free.Say(reason)                                  -- why it could not start, in chat
--   Free.State() -> CharState().free                  -- { pin, out = { [questID] = true }, skip = { [questID] = true } | nil, from = guideId }
--   Free.IsBackTarget(guideId) -> bool                -- a guide of a pack, not one Polestar builds
--
-- The way back: while any tab is active, the last guide of a pack the player
-- had in front is CharState().free.from, so turning Free mode off never goes
-- back to (or names) a tab Polestar built (the hand-in route, a dungeon's
-- pick-up run, a Lookup "Guide me").

local ADDON, ns = ...

local Lookup, L = ns.Lookup, ns.L
local Free = {}
ns.Free = Free

ns.RegisterDefaults("free", {
	-- "balanced": the XP for the trip, quests started and stops shared (Polestar_FreeMode/Order.lua);
	-- "near": the nearest quest first; "xp": the most XP a minute first
	pick = "balanced",
	hints = true, -- with no quest in the log to lead to, the zone with the most quests for your level first
	details = true, -- the XP of each hand-in and a collect's low drop rate on its line
	sound = true, -- the quest log's open and close sounds as the mode turns on and off (Polestar_FreeMode/Free.lua)
	-- Dungeon, raid and group quests: "party" (first only while a party member has it too, else after the
	-- quests one player does) or "normal" (ordered as any other)
	group = "party",
	-- Quests that reward an item on the player's Forever Leveling BiS wish list: a pick-up stop at the giver of the
	-- first one the character can take (Lookup/Wish.lua, through its API from 1.16.1; off: only the log's quests)
	wishlist = false,
	-- With wishlist on: a reward choice on the wish list is the one to take (Lookup/Wish.lua): the guide's reward
	-- line, the mark on the reward panel, and the auto-pick for those who turn it on (qol.rewardAutoPick)
	wishlistReward = true,
})

-- The orders, in the order the window's switch steps through them.
Free.ORDERS = { "balanced", "near", "xp" }
local ORDER_AT = { balanced = 1, near = 2, xp = 3 }

Free.ADDON = "Polestar_FreeMode"
Free.GUIDE = Lookup.GuideId("free", "log")

function Free.IsGuide(id) return id == Free.GUIDE end

-- Free mode's saved state for this character.
function Free.State()
	local s = ns.CharState()
	local f = s.free
	if type(f) ~= "table" then
		f = {}
		s.free = f
	end
	if type(f.out) ~= "table" then f.out = {} end
	return f
end

-- A guide of a pack (a leveling route, a class guide, an imported one), not
-- one Polestar builds as it goes (Lookup's "lookup/<kind>/<id>").
function Free.IsBackTarget(id)
	return type(id) == "string" and Lookup.ParseGuideId(id) == nil
end

ns.On("TABS_CHANGED", function(list, active)
	local t = type(list) == "table" and list[active] or nil
	if t and Free.IsBackTarget(t.guideId) then Free.State().from = t.guideId end
end)

function Free.IsOn()
	local E = ns.Engine
	return E ~= nil and E.TabIds ~= nil and E.TabIds()[Free.GUIDE] == true
end

-- The door's own functions: once the folder is loaded, its take their place.
local door = {}

function Free.Load()
	if Free.Build then return true end
	local _, why = ns.Data.Pack(Free.ADDON)
	if not Free.Build then return nil, why or "missing" end
	return true
end

function Free.Say(why)
	ns.Print((why == "combat" and L["Free mode starts after combat."])
		or (why == "tabs" and L["Six tabs is the limit. Close one to open another."])
		or L["Free mode can't start: its folder Polestar_FreeMode or the Codex is missing or turned off."])
end

-- Loads the folder, then runs its function `name`.
local function via(name, ...)
	local ok, why = Free.Load()
	if not ok then
		Free.Say(why)
		return nil, why
	end
	if Free[name] ~= door[name] then return Free[name](...) end
	return nil, "missing"
end

function door.Start() return via("Start") end
function door.Toggle() return via("Toggle") end
function door.Stop() end
function door.ReturnTitle() return nil end
-- The pinned quest is saved state (CharState().free.pin): readable before the folder loads.
function door.Pinned()
	local f = ns.CharState().free
	return type(f) == "table" and f.pin or nil
end
function door.Pin(q, on) return via("Pin", q, on) end
function door.RowItems() return nil end
function door.Why() return nil end
function door.MenuItems()
	if ns.LiteMode and ns.LiteMode() then return {} end
	return { { text = L["Turn on Free mode"], icon = "icon-freemode", tip = L["Your own quests, planned for you: pick up what you like, Polestar orders them and the arrow leads."],
		onClick = function() Free.Toggle() end } }
end
for k, fn in pairs(door) do Free[k] = fn end

-- The order in use: free.pick, else its default.
function Free.Pick()
	local v = ns.Get("free.pick")
	if ORDER_AT[v] then return v end
	return ns.GetBaseDefault("free.pick")
end

-- The order after `rule` (the one in use): balanced, nearest, most XP, round again.
function Free.NextPick(rule)
	local i = ORDER_AT[rule or Free.Pick()] or 1
	return Free.ORDERS[i % #Free.ORDERS + 1]
end

-- At the level cap XP is worth nothing: the third order ("xp") is the best
-- rewards a minute (gold, reputation, gear upgrades), and Balanced weighs
-- the rewards with the time (Polestar_FreeMode/Free.lua). Below it, as ever.
function Free.Maxed()
	local K, Lv = ns.Compat, ns.Levels
	local level = K.GetPlayerLevel and K.GetPlayerLevel() or (UnitLevel and UnitLevel("player")) or 1
	return Lv ~= nil and Lv.MAX_LEVEL ~= nil and level >= Lv.MAX_LEVEL
end

function Free.PickLabel(rule)
	if rule == "xp" then return Free.Maxed() and L["Best rewards first"] or L["Most XP a minute first"] end
	return (rule == "balanced" and L["Balanced"]) or L["Nearest first"]
end

-- What an order does, in one line (the page, under its switch).
function Free.PickRule(rule)
	local maxed = Free.Maxed()
	if rule == "balanced" then
		return maxed and L["The best trip first: rewards for the walk, quests started and stops shared."]
			or L["The best trip first: XP for the walk, quests started and stops shared."]
	end
	if rule == "xp" then
		return maxed and L["The best rewards (gold, reputation, gear upgrades) for each minute of walking and work first."]
			or L["The most XP for each minute of walking and work first."]
	end
	return L["The quest you reach soonest first, its neighbours after it."]
end

function Free.SetPick(rule)
	ns.Set("free.pick", ORDER_AT[rule] and rule or ns.GetBaseDefault("free.pick"))
end

Lookup.RegisterPlanner("free", function()
	local ok, why = Free.Load()
	if not ok then return nil, why end
	return Free.Build()
end)

ns.RegisterCommand("free", function(arg)
	local ok, why = Free.Load()
	if not ok then return Free.Say(why) end
	Free.Command(arg)
end, L["Free mode: follow your own quests (on, off, balanced, nearest, xp, rewards)"])
