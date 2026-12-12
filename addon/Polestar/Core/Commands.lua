-- Slash commands and key binding labels. Init.lua owns the /polestar
-- dispatcher; every command registers here or in its module, after the
-- locale file, so its help line is read in the client's language.
-- Bindings.xml (addon root) calls into the functions below.

local ADDON, ns = ...

local L = ns.L
local Engine = ns.Engine

-- Options > Keybindings lists them in a "Polestar" section of their own
-- (Bindings.xml's category, the Recorder's too), whose rows are only ~22
-- characters wide: short names. None has searchTags: after login the game
-- builds the Options search's list of bindings and reads each tag's global
-- outside securecallfunction (Blizzard_SettingsDefinitions_Frame/
-- Keybindings.lua, CreateSearchableSettings), so a tag global of ours
-- tainted every search, and the game blocked the Discord sign-in row's
-- C_Discord.IsUserOAuthed() in its results, blaming Polestar or the
-- Recorder (#1996, #2207). The search finds a binding by its name.
BINDING_NAME_POLESTAR_TOGGLE = L["Toggle guide window"]
BINDING_NAME_POLESTAR_HIDE = L["Hide/show Polestar"]
BINDING_NAME_POLESTAR_NEXT = L["Next step"]
BINDING_NAME_POLESTAR_PREV = L["Previous step"]
BINDING_NAME_POLESTAR_FOCUS = L["Browse guide (gamepad)"]
BINDING_NAME_POLESTAR_MENU = L["Open the guide menu"]
BINDING_NAME_POLESTAR_GOTO = L["Go to a place"]
BINDING_NAME_POLESTAR_OPTIONS = L["Open Polestar settings"]
BINDING_NAME_POLESTAR_REPORT = L["Report a problem"]
BINDING_NAME_POLESTAR_NEXT_WAYPOINT = L["Next waypoint"]
BINDING_NAME_POLESTAR_PREV_WAYPOINT = L["Previous waypoint"]
BINDING_NAME_POLESTAR_REOPEN_TAB = L["Reopen closed tab"]
BINDING_NAME_POLESTAR_PAUSE = L["Pause the guide"]
-- The item under the cursor (QoL/Marks.lua, Marks.Press).
BINDING_NAME_POLESTAR_MARK_JUNK = L["Mark as junk"]
BINDING_NAME_POLESTAR_MARK_KEEP = L["Mark to keep"]
-- Labels for the QoL secure buttons' CLICK bindings (QoL/Buttons.lua). The
-- client looks these names up as globals; they contain spaces and a colon,
-- so they can only be set through _G.
_G["BINDING_NAME_CLICK PolestarQuestItemButton:LeftButton"] = L["Use quest item"]
_G["BINDING_NAME_CLICK PolestarTargetButton:LeftButton"] = L["Target quest mob"]
_G["BINDING_NAME_CLICK PolestarTargetButton:RightButton"] = L["Target and ping"]
_G["BINDING_NAME_CLICK PolestarRareButton:LeftButton"] = L["Target rare"]
_G["BINDING_NAME_CLICK PolestarHearthButton:LeftButton"] = L["Use Hearthstone"]
_G["BINDING_NAME_CLICK PolestarStepButton:LeftButton"] = L["Use the step button"]
_G["BINDING_NAME_CLICK PolestarStepButton:RightButton"] = L["Step button and ping"]
_G["BINDING_NAME_CLICK PolestarTravelButton:LeftButton"] = L["Use the travel button"]
_G["BINDING_NAME_CLICK PolestarBagButton:LeftButton"] = L["Delete cheapest junk"]

-- Entry points for Bindings.xml (and Polestar's gamepad chords, UI/Gamepad.lua).
-- A key that opens a window brings a hidden Polestar back first (the toggle
-- of the guide window does it in UI/UI.lua's TOGGLE_FRAME). -> true when it did
local function unhide()
	if not ns.Hidden() then return false end
	ns.SetHidden(false)
	return true
end
ns.Bindings = {
	Toggle = function() ns.Fire("TOGGLE_FRAME") end,
	Hide = function() ns.ToggleHidden() end,
	Next = function() Engine.Next() end,
	Prev = function() Engine.Prev() end,
	Focus = function() unhide(); ns.Fire("TOGGLE_FOCUS") end,
	-- A window open out of sight comes back with Polestar: shown, not toggled shut.
	Menu = function() ns.Fire(unhide() and "SHOW_PICKER" or "TOGGLE_PICKER") end,
	GoTo = function() if ns.LiteMode and ns.LiteMode() then return end; ns.Fire(unhide() and "SHOW_GOTO" or "TOGGLE_GOTO") end,
	Options = function() ns.Fire(unhide() and "SHOW_OPTIONS" or "TOGGLE_OPTIONS") end,
	Report = function() unhide(); ns.Fire("SHOW_REPORT") end,
	-- The arrow to the step's next or previous place: spawn spot, else goal.
	NextWaypoint = function() Engine.CycleWaypoint(1) end,
	PrevWaypoint = function() Engine.CycleWaypoint(-1) end,
	ReopenTab = function() ns.RunCommand("reopen") end,
	-- Pause or resume (Core/Pause.lua); it leaves hiding as it is.
	Pause = function() ns.TogglePaused() end,
	-- Junk or keep mark on the item under the cursor, or off again.
	MarkJunk = function() if ns.LiteMode and ns.LiteMode() then return end; local M = ns.QoL and ns.QoL.Marks; if M then M.Press("junk") end end,
	MarkKeep = function() if ns.LiteMode and ns.LiteMode() then return end; local M = ns.QoL and ns.QoL.Marks; if M then M.Press("keep") end end,
}

local function needGuide()
	if Engine.GetGuide() then return true end
	ns.Print(L["No guide selected. Use /polestar guides to pick one."])
	return false
end

ns.RegisterCommand("show", function() ns.Fire("SHOW_FRAME") end, L["Show the guide window"])
-- Quiet: it toggles the hidden state itself (Polestar.SetHidden).
ns.RegisterCommand("hide", function(rest)
	if (rest or ""):lower() == "arrow" then
		ns.SetHideKeepsArrow(not ns.HideKeepsArrow())
		ns.Print(ns.HideKeepsArrow() and L["Hiding Polestar keeps the arrow."] or L["Hiding Polestar hides the arrow too."])
		return
	end
	ns.ToggleHidden()
	if ns.Hidden() then ns.Print(L["Polestar is hidden: /polestar hide or the minimap button shows it again."]) end
end, L["Hide or show everything Polestar shows (hide arrow: keep the arrow when hidden)"], true)
ns.RegisterCommand("guides", function() ns.Fire("SHOW_PICKER") end, L["Choose a guide"])
ns.RegisterCommand("options", function(rest) ns.Fire("SHOW_OPTIONS", rest ~= "" and rest or nil) end, L["Open settings"])
-- A question in the player's own words: the settings open with it in their
-- search box and its dropdown on the settings it finds (/ps ask too).
ns.RegisterCommand("ask", function(rest) ns.Fire("SHOW_OPTIONS", nil, rest or "") end, L["Find a setting by asking, such as: how do I hide the arrow?"])
-- `/polestar toggle <setting>` and `/polestar set <setting> on|off`: any
-- switch of Polestar's, by its key, for a macro or a key bind. Switches only:
-- a slider's range and a choice's values are the settings window's to check.
-- The keys are those the report lists among the settings you changed
-- (UI/Report.lua). Quiet: they set, and say what they did.
local ON = { on = true, ["true"] = true, ["1"] = true, yes = true }
local OFF = { off = true, ["false"] = true, ["0"] = true, no = true }
local SET_USAGE = L["Usage: /polestar toggle <setting>, or /polestar set <setting> on or off. A switch, by the key /polestar report lists among the settings you changed."]
local function isSwitch(key)
	return type(ns.Get(key)) == "boolean" and ns.GetDefault(key) ~= nil
end
local function saySwitch(key)
	ns.Print((L["%s: %s"]):format(key, ns.Get(key) and L["on"] or L["off"]))
end
local function refuse(key)
	if ns.GetDefault(key) == nil then ns.Print((L["No setting '%s'."]):format(key))
	else ns.Print((L["%s is not a switch: set it in the settings window."]):format(key)) end
end
ns.RegisterCommand("toggle", function(rest)
	local key = (rest or ""):match("^%s*([%w_%.%-]+)%s*$")
	if not key then return ns.Print(SET_USAGE) end
	if not isSwitch(key) then return refuse(key) end
	ns.Set(key, not ns.Get(key))
	saySwitch(key)
end, L["Switch a setting off or on by its key (a macro, a key bind)"], true)
ns.RegisterCommand("set", function(rest)
	local key, value = (rest or ""):match("^%s*([%w_%.%-]+)%s*(%S*)%s*$")
	if not key then return ns.Print(SET_USAGE) end
	if not isSwitch(key) then return refuse(key) end
	if value == "" then return saySwitch(key) end
	value = value:lower()
	if not (ON[value] or OFF[value]) then return ns.Print(SET_USAGE) end
	ns.Set(key, ON[value] and true or false)
	saySwitch(key)
end, L["Set a switch on or off by its key; with no value, say how it is"], true)
ns.RegisterCommand("debug", function()
	ns.debug = not ns.debug
	ns.Print(L["Debug output"], ns.debug and L["on"] or L["off"])
end, L["Toggle debug output"], true)

ns.RegisterCommand("next", function()
	if needGuide() then Engine.Next() end
end, L["Look at the next step (skips nothing)"])

ns.RegisterCommand("prev", function()
	if needGuide() then Engine.Prev() end
end, L["Look at the step before"])

ns.RegisterCommand("skip", function()
	if not needGuide() then return end
	-- Through the window's skip, which asks first before a grind that leaves you behind (#4948).
	local GF = ns.UI and ns.UI.GuideFrame
	local done
	if GF and GF.SkipStep then done = GF.SkipStep() else done = Engine.Skip() end
	if not done then ns.Print(L["Nothing to skip: the guide has no step open."]) end
end, L["Skip the step shown, for good (the window offers the undo)"])

-- Both clear the guide's marks: `reset` the ones from the last quest progress on (#1764), `resetall` all of them (#4111).
ns.RegisterCommand("reset", function()
	if not needGuide() then return end
	Engine.ResetProgress()
	ns.Print(L["Cleared ticks, skips and the step you were looking at for this guide."])
end, L["Clear ticks and skips for the current guide"])

ns.RegisterCommand("resetall", function()
	if not needGuide() then return end
	Engine.ResetProgress(true)
	ns.Print(L["Cleared every tick, skip and saved step for this guide. It starts at the first quest you can take."])
end, L["Reset everything: clear every tick and skip for the current guide, also those before your last quest progress"])

ns.RegisterCommand("guide", function(rest)
	local id = rest and rest:match("^%s*(%S+)")
	if not id then
		local g = Engine.GetGuide()
		ns.Print(g and (L["Current guide: %s (%s)"]):format(g.title, ns.EscapeText(g.id)) or L["No guide selected."])
		return
	end
	-- Guide ids are lower-case; an exact match still wins.
	local g = ns.Guides.Get(id) or ns.Guides.Get(id:lower())
	if not g then
		ns.Print((L["Unknown guide '%s'."]):format(id))
		return
	end
	Engine.SetGuide(g.id)
	ns.Print((L["Guide: %s"]):format(g.title))
end, L["Switch to a guide by id"])

ns.RegisterCommand("status", function()
	local g = Engine.GetGuide()
	if not g then
		ns.Print(L["No guide selected."])
		return
	end
	local done, total = Engine.GetProgress()
	local i = Engine.GetStepIndex()
	if not i then
		ns.Print((L["%s: complete (%d/%d steps)."]):format(g.title, done, total))
		return
	end
	local view = Engine.GetStepView(i)
	ns.Print((L["%s: step %d of %d (%d/%d done)"]):format(g.title, (Engine.StepNumber(i)), Engine.StepTotal(), done, total))
	for _, goal in ipairs(view.goals) do
		if goal.status ~= "na" then
			local mark = goal.status == "done" and "|cff4fd1c5[x]|r " or "[ ] "
			local progress = goal.progress and (" (%d/%d)"):format(goal.progress.cur, goal.progress.max) or ""
			DEFAULT_CHAT_FRAME:AddMessage("  " .. mark .. goal.text .. progress)
			if goal.progress and goal.objectiveLines and #goal.objectiveLines > 1 then
				for _, o in ipairs(goal.objectiveLines) do
					DEFAULT_CHAT_FRAME:AddMessage(("      %s (%d/%d)"):format(o.text, o.cur, o.max))
				end
			end
		end
	end
end, L["Show the current guide and step"], true)

ns.RegisterCommand("tabs", function()
	local list, active = Engine.GetTabs()
	if #list == 0 then
		ns.Print(L["No guide selected."])
		return
	end
	ns.Print(L["Open guides:"])
	for i, t in ipairs(list) do
		local mark = i == active and "|cff4fd1c5>|r " or "  "
		local state = t.complete and L["complete"] or (L["step %d of %d"]):format(t.stepNumber or t.stepIndex or 0, t.stepTotal or t.stepCount)
		DEFAULT_CHAT_FRAME:AddMessage(("%s%d. %s  |cff8a8f98%s|r"):format(mark, i, t.title, state))
	end
end, L["List the open guide tabs"], true)

ns.RegisterCommand("tab", function(rest)
	local n = tonumber(rest and rest:match("^%s*(%d+)"))
	local list = Engine.GetTabs()
	if not n or not list[n] then
		ns.Print((L["No tab %s; %d open."]):format(tostring(rest ~= "" and rest or "?"), #list))
		return
	end
	Engine.SelectTab(n)
end, L["Switch to guide tab <n>"])

ns.RegisterCommand("close", function()
	local _, active = Engine.GetTabs()
	if active == 0 then
		ns.Print(L["No guide selected."])
		return
	end
	Engine.CloseTab(active)
end, L["Close the current guide tab"])

-- The last tab closed, back where it was (Engine.ReopenClosedTab).
ns.RegisterCommand("reopen", function()
	if Engine.ReopenClosedTab() then return end
	local closed = Engine.ClosedTabs()
	ns.Print(#closed == 0 and L["No closed tab to reopen."] or L["Six tabs is the limit. Close one to open another."])
end, L["Reopen the last guide tab you closed"])

ns.RegisterCommand("path", function()
	if not Engine.OfferRouteChoice() then
		ns.Print(L["No choice of route here: this guide has one way on."])
	end
end, L["Choose (or change) where to level next"])

-- Install (UI/Welcome.lua): every page, whenever asked; `welcome`, its name
-- before, still opens it.
local function showInstall() ns.Fire("SHOW_WELCOME") end
ns.RegisterCommand("install", showInstall, L["Set Polestar up again, a page at a time (Install)"])
ns.RegisterCommand("welcome", showInstall, L["Opens Install, as /polestar install does"])

ns.RegisterCommand("whatsnew", function()
	ns.Fire("SHOW_WHATSNEW")
end, L["Show what's new in this version"])

-- Where the player stands as guide lines (ns.WhereLines, Core/Compat.lua),
-- printed with a hint for other goals (`@x,y live`), and shown in a box to
-- copy (UI/Copy.lua).
ns.RegisterCommand("where", function()
	local lines, xy = ns.WhereLines()
	if not lines then
		ns.Print(L["No position here: the game gives none in instances and on some maps."])
		return
	end
	for i = 1, #lines do ns.Print(lines[i]) end
	ns.Print((L["For another goal, add %s"]):format("@" .. xy))
	ns.Fire("SHOW_COPY", L["Your position"], table.concat(lines, "\n"))
end, L["Print your map and position as guide lines"])

local function liteUnavailable()
	if not (ns.LiteMode and ns.LiteMode()) then return false end
	ns.Print(L["This feature is off in Lite Mode. Switch to Full Mode in Settings or with /polestar full."])
	return true
end
ns.RegisterCommand("questlog", function() if not liteUnavailable() then ns.Fire("SHOW_QUEST_ROOM") end end, L["List the quests in your log the route never hands in"])
ns.RegisterCommand("upgrades", function() if not liteUnavailable() then ns.Fire("SHOW_UPGRADES") end end, L["List gear upgrades ahead on your route"])

local function setMode(mode)
	local lite = mode == "lite"
	if ns.LiteMode() == lite then
		ns.Print(lite and L["Polestar is already in Lite Mode (routes, guide window, pathing, Dungeons and Attunements)."]
			or L["Polestar is already in Full Mode."])
		return
	end
	ns.SetLiteMode(lite)
	ns.Print(lite and L["Switched to Lite Mode: routes, the guide window, pathing, Dungeons and Attunements are on. Switch back anytime with /polestar full or in Settings."]
		or L["Switched to Full Mode: all quality-of-life features, alerts and extras are back on."])
end
ns.RegisterCommand("lite", function() setMode("lite") end, L["Switch to Lite Mode (routes, guide window, pathing, Dungeons and Attunements)"], true)
ns.RegisterCommand("full", function() setMode("full") end, L["Switch to Full Mode (all features and quality of life)"], true)
ns.RegisterCommand("mode", function(rest)
	local arg = (rest or ""):match("^%s*(%S*)"):lower()
	if arg == "lite" then return setMode("lite") end
	if arg == "full" then return setMode("full") end
	ns.Print(ns.LiteMode() and L["Mode: Lite Mode (routes, guide window, pathing, Dungeons and Attunements). Use /polestar full to switch."]
		or L["Mode: Full Mode (all features). Use /polestar lite to switch."])
end, L["Show or switch mode (lite | full)"], true)

ns.RegisterCommand("report", function() ns.Fire("SHOW_REPORT") end, L["Report a problem with the step on screen"])
ns.RegisterCommand("discord", function() ns.Fire("SHOW_DISCORD") end, L["The invite to the Polestar Discord"])

-- What Polestar's addons hold in memory, as the client counts it, before and
-- after a full garbage collection: a debug aid for reports. The client's
-- figure carries the garbage an addon made that the collector has not freed
-- yet; what is left after the collection is what the addon keeps.
local function memoryNames()
	local A = C_AddOns or {}
	local count, info, loaded = A.GetNumAddOns or GetNumAddOns, A.GetAddOnInfo or GetAddOnInfo, A.IsAddOnLoaded or IsAddOnLoaded
	local names = { ADDON }
	if not (count and info and loaded) then return names end
	for i = 1, count() or 0 do
		local name = info(i)
		if type(name) == "string" and name ~= ADDON and name:find("^Polestar_") and loaded(name) then names[#names + 1] = name end
	end
	return names
end

local function readMemory(names, into)
	UpdateAddOnMemoryUsage()
	local total = 0
	for i, name in ipairs(names) do
		into[i] = GetAddOnMemoryUsage(name) or 0
		total = total + into[i]
	end
	return total
end

local function megabytes(kib) return ("%.2f MB"):format(kib / 1024) end

ns.RegisterCommand("memory", function()
	if not (UpdateAddOnMemoryUsage and GetAddOnMemoryUsage) then return end
	local names, before, after = memoryNames(), {}, {}
	local b = readMemory(names, before)
	collectgarbage("collect")
	local a = readMemory(names, after)
	ns.Print(L["Memory before and after a full garbage collection (what is left is what Polestar keeps):"])
	for i, name in ipairs(names) do
		if before[i] > 0 or after[i] > 0 then
			DEFAULT_CHAT_FRAME:AddMessage(("  %s  %s -> %s"):format(name, megabytes(before[i]), megabytes(after[i])))
		end
	end
	DEFAULT_CHAT_FRAME:AddMessage("  " .. (L["All of Polestar: %s -> %s (%s was garbage)"]):format(megabytes(b), megabytes(a), megabytes(math.max(0, b - a))))
end, L["Show Polestar's memory before and after a full garbage collection"], true)

ns.RegisterCommand("packs", function() ns.Fire("SHOW_OPTIONS", "guidepacks") end, L["Open the Community guides page"])
ns.RegisterCommand("gamepad", function() ns.Fire("SHOW_OPTIONS", "gamepad") end, L["Open the Gamepad page: button names and bindings"])
