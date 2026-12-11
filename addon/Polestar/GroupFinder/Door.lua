-- Polestar Group Finder: the entry points on Polestar.GroupFinder
-- (Quests/GroupFinder.lua lists them).

local ns = select(2, ...).GroupFinder.Private
local L = ns.L
local P = ns.P
local GroupFinder = P.GroupFinder

local function isLite()
	return P.LiteMode and P.LiteMode() and true or false
end

GroupFinder.Show = function()
	if isLite() then return end
	ns.UI.Show()
end
GroupFinder.Hide = function() ns.UI.Hide() end
GroupFinder.Toggle = function()
	if isLite() then
		ns.UI.Hide()
		return
	end
	ns.UI.Toggle()
end

-- Find a group: with the finder off, the panel says so (Turn on). `questID`:
-- that quest alone.
GroupFinder.Search = function(questID)
	if isLite() then return end
	if not ns.Get("enabled") then
		ns.Print(L["The group finder is off. Turn it on in its panel or in Polestar's settings."])
		ns.UI.Show()
		return
	end
	ns.Comm.Search(questID)
end

GroupFinder.Announce = function()
	if isLite() then return end
	ns.Announce.Send()
end
-- A goal row's button, a quest menu's row: the panel, and a search for that quest.
GroupFinder.FindFor = function(questID)
	if isLite() then return end
	ns.UI.Show()
	GroupFinder.Search(questID)
end
GroupFinder.Hello = function()
	if isLite() then return end
	ns.Hello()
end
GroupFinder.Goodbye = function()
	if isLite() then return end
	ns.Goodbye()
end

-- /polestar finder [search | stop | announce | on | off | test | reset | debug]
GroupFinder.Command = function(arg)
	if isLite() then
		ns.Print(L["Group Finder is off in Lite Mode. Use /polestar full to switch back to Full Mode."])
		return
	end
	local cmd = (arg or ""):lower():match("^%s*(%S*)")
	if cmd == "" then
		ns.UI.Toggle()
	elseif cmd == "search" then
		GroupFinder.Search()
	elseif cmd == "stop" then
		ns.Comm.StopSearch()
	elseif cmd == "announce" then
		ns.Announce.Send()
	elseif cmd == "on" or cmd == "off" then
		ns.SetEnabled(cmd == "on")
	elseif cmd == "test" then
		ns.Channels.Test()
	elseif cmd == "reset" then
		ns.Set("panelPos", false)
		ns.UI.Place()
	elseif cmd == "debug" then
		ns.Set("debug", not ns.Get("debug"))
		ns.Print(ns.Get("debug") and L["Debug on: the finder's traffic and the hidden chat notices show in chat."] or L["Debug off."])
	else
		ns.Print(L["/polestar finder: the panel. Also: search, stop, announce, on, off, test, reset, debug."])
	end
end

-- A message as it would be said now, with your quests (Options' Group Finder page, while loaded).
GroupFinder.PreviewText = function(text) return ns.Messages.Preview(text) end
GroupFinder.HasSampleQuests = function() return #ns.Messages.SampleIds() > 0 end

-- What the effect checks and tests read (rust/crates/forge-addontest effects/groupfinder.lua,
-- tests/group-finder.test.js): the live finder, never its settings.
GroupFinder.Found = function()
	local out = {}
	for _, e in ipairs(ns.Matcher.List()) do out[#out + 1] = e.name end
	return out
end
GroupFinder.Private = ns

GroupFinder.loaded = true
ns.Start()
