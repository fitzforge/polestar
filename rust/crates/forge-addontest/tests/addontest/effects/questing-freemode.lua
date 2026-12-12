-- env: world
-- codex: free-mode.json
-- The Questing page's Free mode section (Polestar_Options/Quests/Options.lua; Polestar_FreeMode/Free.lua) on the
-- Free mode fixture (free-mode.rs): a level 20 human holding Gnoll Trouble (100 yd east, 1,200 XP), Boar Hunt (400 yd
-- west, 2,400 XP) and Gnoll Ears (6 Gnoll Ears at 8%). What each row changes is what Free mode's tab lists.
local w, E, dungeons
local function free() return Polestar.Free end
-- Free mode's steps as its tab holds them: each step's title (a stop of several quests: its quests in order, the
-- names over their objectives), and each collect's note.
local function steps()
	local out = {}
	for i = 1, E.GetStepCount() do
		local v = E.GetStepView(i)
		local notes, heads = {}, {}
		for _, g in ipairs(v.goals) do
			if g.heading then heads[#heads + 1] = g.text end
			if g.note then notes[#notes + 1] = g.note end
			if g.rewards and g.rewards.xp then notes[#notes + 1] = g.rewards.xp .. " XP" end
		end
		local title = v.title .. (#heads > 0 and (": " .. table.concat(heads, ", ")) or "")
		out[#out + 1] = title .. (#notes > 0 and (" (" .. table.concat(notes, "; ") .. ")") or "")
	end
	return table.concat(out, " / ")
end
local function on()
	if not free().IsOn() then free().Start() end
	stub.advance(1)
end
-- Forever Leveling BiS's API as its version 6 gives it (Lookup/Wish.lua): item 8999, which the fixture's Codex does
-- not hold, on the wish list, its GetSources giving Merrow's Errand (7101, at Merrow Fields) as the quest for it.
local function wishAPI()
	stub.addonsLoaded.ForeverLevelingBiS = true
	ForeverLevelingBiS_API = { version = 6,
		GetWishLists = function() return { { name = "Wish list", open = true, account = false, items = { { id = 8999 } } } } end,
		GetWishList = function() return { { id = 8999 } } end,
		OnWishListChanged = function() end,
		GetSources = function(id) if id == 8999 then return { { type = "quest", id = 7101 } } end end }
end
local function noWishAPI() ForeverLevelingBiS_API, stub.addonsLoaded.ForeverLevelingBiS = nil, nil end
return {
	setup = function()
		w = stub.world
		E = Polestar.Engine
		w.addMap(9001, { name = "Hale's Reach", c = 0, left = 1000, right = -1000, top = 1000, bottom = -1000 })
		w.addMap(9002, { name = "Merrow Fields", c = 0, left = -1000, right = -3000, top = 1000, bottom = -1000 })
		w.setLevel(20)
		w.moveTo(9001, 50, 50)
		w.accept(7001, { { text = "Ridge Gnoll slain: 0/5", required = 5 } }, "Gnoll Trouble")
		w.accept(7002, { { text = "Boar Tusk: 0/4", required = 4, type = "item" } }, "Boar Hunt")
		w.accept(7005, { { text = "Gnoll Ear: 0/6", required = 6, type = "item" } }, "Gnoll Ears")
		stub.advance(1)
	end,
	probes = {
		-- The order: balanced or nearest first (the gnolls' stop, Gnoll Trouble and Gnoll Ears, then the boars) or the
		-- most XP a minute first (the boars).
		["free.pick"] = { value = "xp", prepare = on, probe = steps },
		-- With nothing in the log to lead to, the zone hint is the step (never ahead of the player's own quests).
		["free.hints"] = { prepare = function()
			-- Away from the camp's givers (standing at a hub, taking its quests is next, no hint).
			for _, q in ipairs({ 7001, 7002, 7005 }) do w.abandon(q) end
			w.moveTo(9002, 98, 98)
			on()
			free().Plan(true)
			stub.advance(1)
		end, cleanup = function()
			-- The quests back, at the camp; the next probe starts from a plan made with them.
			w.moveTo(9001, 50, 50)
			w.accept(7001, { { text = "Ridge Gnoll slain: 0/5", required = 5 } }, "Gnoll Trouble")
			w.accept(7002, { { text = "Boar Tusk: 0/4", required = 4, type = "item" } }, "Boar Hunt")
			w.accept(7005, { { text = "Gnoll Ear: 0/6", required = 6, type = "item" } }, "Gnoll Ears")
			stub.advance(1)
			free().Plan(true)
			stub.advance(1)
		end, probe = function()
			free().Plan(true)
			stub.advance(1)
			return steps()
		end },
		-- The hand-ins' XP and the Gnoll Ears' low drop rate.
		["free.details"] = { prepare = on, probe = steps },
		-- Turned on and off again: the quest log's open and close sounds, told from the others the stub's kits all
		-- answer 1 for by kits of their own (free-mode.rs).
		["free.sound"] = function()
			local kit = SOUNDKIT
			SOUNDKIT = { IG_QUEST_LOG_OPEN = 8441, IG_QUEST_LOG_CLOSE = 8451 }
			local function log()
				local n = 0
				for _, s in ipairs(stub.sounds) do if s == 8441 or s == 8451 then n = n + 1 end end
				return n
			end
			if free().IsOn() then free().Stop(); stub.advance(1) end
			local before = log()
			free().Start()
			stub.advance(1)
			free().Stop()
			stub.advance(1)
			SOUNDKIT = kit
			return log() - before
		end,
		-- Boar Hunt as a dungeon's quest (its Dungeons mark, stubbed here), by the most XP a minute (which puts it
		-- first): alone, Only first in a group puts it after the others; Order normally leaves it first.
		["free.group"] = { prepare = function()
			dungeons = Polestar.Dungeons
			Polestar.Dungeons = setmetatable({ QuestMark = function(q) if q == 7002 then return { key = "wailing-caverns" } end end,
				Get = function(key) return { key = key, name = "Wailing Caverns", kind = "dungeon" } end }, { __index = dungeons })
			Polestar.Set("free.pick", "xp")
			on()
		end, cleanup = function()
			Polestar.Dungeons = dungeons
			Polestar.Set("free.pick", "balanced")
			free().Plan(true)
			stub.advance(1)
		end, probe = function()
			free().Plan(true)
			stub.advance(1)
			return steps()
		end },
		-- The wished item's quest, Merrow's Errand, not in the log: a "Pick up" stop at its giver, or none.
		["free.wishlist"] = { prepare = function()
			wishAPI()
			on()
		end, cleanup = function()
			noWishAPI()
			free().Plan(true)
			stub.advance(1)
		end, probe = function()
			free().Plan(true)
			stub.advance(1)
			return steps()
		end },
		-- At a turn-in offering a choice: the wished one the pick (the reward panel's mark, auto-pick), or the one
		-- that sells for the most.
		["free.wishlistReward"] = { with = { ["free.wishlist"] = true }, prepare = wishAPI, cleanup = noWishAPI, probe = function()
			local order, why = Polestar.QoL.Rewards.Rank({ { index = 1, itemID = 9001, value = 500 }, { index = 2, itemID = 8999, value = 10 } })
			return table.concat(order, ",") .. " " .. tostring(why)
		end },
		-- The section's Open button opens the main window on Free mode's Main page, where Free mode is turned on and
		-- off; opening it turns nothing on.
		["Questing:Free mode"] = { press = true, prepare = function()
			if free().IsOn() then free().Stop() end
			if PolestarPicker then PolestarPicker:Hide() end
			-- The pages load with the mode (Free.Load); start from another page than Main.
			assert(free().Load())
			free().Page.SetPage("about")
			stub.advance(0.5)
		end, probe = function()
			local win = PolestarPicker
			local section = win and win:IsShown() and Polestar.UI.Picker.Section() or "closed"
			if section ~= "closed" then
				assert(section == "FreeMode", "the window opens on " .. tostring(section) .. ", not Free mode")
				assert(free().Page.Current() == "main", "Free mode opens on its " .. tostring(free().Page.Current()) .. " page, not Main")
				assert(not free().IsOn(), "opening Free mode's page turned it on")
			end
			return section .. " / " .. tostring(free().Page.Current()) .. " / " .. (free().IsOn() and "on" or "off")
		end },
	},
}
