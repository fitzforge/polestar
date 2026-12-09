-- Polestar.API: what other addons may build on (docs/API.md). Every call that
-- doc lists keeps its arguments, returns and messages while API.version stays
-- the same; a release that changes one in a way that breaks a caller raises
-- the version by one. The calls it lists outside this table keep their places
-- (Polestar.Lookup.RegisterPlanner, Polestar.RegisterGuide, ...), and the
-- test that pins them all is forge-addontest's api.rs.
--
--   API.version -> 1
--   API.HeadsUpLine(owner, fn | nil) -> true | false
--       add, replace or remove an addon's dungeon heads-up line provider
--   API.ReplaceSteps(guideId, steps) -> true | false, reason
--       a registered guide takes `steps` in place and for the session: same
--       id, same tab, the player's place, done steps and skips kept
--       (Engine.ReplaceSteps). Refused from inside a Polestar message
--       handler ("busy"): the GUIDE_CHANGED it fires would call it again.
--   API.IsItemNeeded(itemID) -> true | false
--       a quest in the log, or one ahead in the running guide, still asks
--       for the item (QuestDB.IsItemNeeded, Quests/BagMarks.lua: what
--       Polestar's own bag marks and item guards go by). For a bag, vendor
--       or auction addon to ask before the player parts with the item.
--       false also while the quest database is not there to say.
--   API.PaintBagButton(button, bag, slot, link)
--       Polestar's marks for the item in a bag slot, on another addon's
--       item button (Core/BagSlots.lua, Slots.Paint): called by a bag
--       window Polestar has no hook or extension point for, each time it
--       fills or empties the button.

local ADDON, ns = ...

local API = { version = 1 }
ns.API = API

function API.ReplaceSteps(guideId, steps)
	if ns.Dispatching() then return false, "busy" end
	return ns.Engine.ReplaceSteps(guideId, steps)
end

-- One provider per addon owner; registering again replaces it, nil removes it.
local headsUpLines = {}
function API.HeadsUpLine(owner, fn)
	if type(owner) ~= "string" or owner == "" or (fn ~= nil and type(fn) ~= "function") then return false end
	headsUpLines[owner] = fn
	return true
end

-- Providers are isolated: one addon's error cannot prevent the card or the
-- other addons' lines from showing. Order stays stable across reloads.
function ns.DungeonHeadsUpLines(key)
	local owners, lines = {}, {}
	for owner in pairs(headsUpLines) do owners[#owners + 1] = owner end
	table.sort(owners)
	for _, owner in ipairs(owners) do
		local ok, line = pcall(headsUpLines[owner], key)
		if ok and type(line) == "string" and line ~= "" then
			line = line:match("^[^\r\n]+")
			if line then lines[#lines + 1] = line end
		end
	end
	return lines
end

function API.IsItemNeeded(itemID)
	local Q = ns.QuestDB
	if type(itemID) ~= "number" or not (Q and Q.IsItemNeeded) then return false end
	return Q.IsItemNeeded(itemID) and true or false
end

function API.PaintBagButton(button, bag, slot, link)
	local Slots = ns.BagSlots
	if type(button) ~= "table" or not (Slots and Slots.Paint) then return end
	Slots.Paint(button, bag, slot, link)
end
