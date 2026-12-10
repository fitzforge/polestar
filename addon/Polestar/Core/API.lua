-- Polestar.API: what other addons may build on (docs/API.md). Every call that
-- doc lists keeps its arguments, returns and messages while API.version stays
-- the same; a release that changes one in a way that breaks a caller raises
-- the version by one. The calls it lists outside this table keep their places
-- (Polestar.Lookup.RegisterPlanner, Polestar.RegisterGuide, ...), and the
-- test that pins them all is forge-addontest's api.rs.
--
--   API.version -> 1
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
-- An external tooltip presenter may cover individual tooltips or line kinds.
local tooltipOwner, tooltipOwns
API.TooltipPresentation = { version = 1 }

function API.TooltipPresentation.SetOwner(owner, owns)
	if type(owner) ~= "string" or owner == "" or (tooltipOwner and tooltipOwner ~= owner)
		or (owns ~= nil and type(owns) ~= "function") then return false end
	tooltipOwner, tooltipOwns = owns and owner or nil, owns
	return true
end

function API.TooltipPresentation.Owns(tip, kind)
	if not tooltipOwns then return false end
	local ok, owns = pcall(tooltipOwns, tip, kind)
	return ok and owns == true
end

ns.API = API

function API.ReplaceSteps(guideId, steps)
	if ns.Dispatching() then return false, "busy" end
	return ns.Engine.ReplaceSteps(guideId, steps)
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
