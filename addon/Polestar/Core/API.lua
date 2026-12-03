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

local ADDON, ns = ...

local API = { version = 1 }
local tooltipOwner, tooltipOwns

API.TooltipPresentation = { version = 1 }

function API.TooltipPresentation.SetOwner(owner, owns)
	if type(owner) ~= "string" or type(owns) ~= "function"
		or (tooltipOwner and tooltipOwner ~= owner) then return false end
	tooltipOwner, tooltipOwns = owner, owns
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

-- Expose specific controls, with the same validation and profile as Options.
local controls = {
	["skip-grey-quests"] = "behavior.skipGrey",
	["accept-guide-quests"] = "behavior.autoAccept",
	["turn-in-guide-quests"] = "behavior.autoTurnin",
	["arrow-to-follower"] = "nav.arrowToFollower",
	["compact-guide"] = "ui.compact",
}
API.controlsVersion = 1

function API.GetControl(id)
	local path = controls[id]
	if path then return ns.Get(path), ns.GetDefault(path) end
end

function API.SetControl(id, value)
	local path = controls[id]
	if not path or type(value) ~= "boolean" or ns.Dispatching() then return false end
	if ns.Get(path) ~= value then ns.Set(path, value) end
	return ns.Get(path) == value
end

function API.WatchControls(fn)
	if type(fn) ~= "function" then return nil end
	return ns.On("SETTING_CHANGED", function(changed)
		for id, path in pairs(controls) do
			if changed == "" or changed == path or path:sub(1, #changed + 1) == changed .. "." then
				fn(id, ns.Get(path))
			end
		end
	end)
end

function API.OpenOptions()
	ns.Fire("SHOW_OPTIONS")
end
