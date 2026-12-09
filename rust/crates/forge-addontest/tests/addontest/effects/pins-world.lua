-- env: world
-- The Map pins page's presets (Polestar_Options/Nav/PinsOptions.lua; Nav/Pins.lua, Layers.lua) on the whole addon,
-- whose settings window registers them (pins.lua's nav environment loads the page alone, without the window): a
-- character in Elwynn with a goal 100 yd away and the world map open on Elwynn; the goal's pin as drawn.
local P
local wants -- Engine.TabNodeWants while the gathering markers' check stands in for it
local function target()
	stub.advance(0.1)
	stub.runMapFrame(WorldMapFrame, 0)
	for _, f in ipairs(P.GetWorldFrames("pins")) do
		if f.data and f.data.layer and f.data.layer.name == "nav.target" then return { f.width, f.glow ~= nil and f.glow:IsShown() } end
	end
	return false
end
return {
	setup = function()
		P = Polestar.Pins
		local w = stub.world
		w.addMap(1429, { name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 })
		w.moveTo(1429, 45, 50)
		Polestar.Nav.SetTarget(1429, 50, 50, "Goal")
		stub.worldMapID = 1429
		WorldMapFrame:Show()
		stub.advance(0.5)
	end,
	probes = {
		-- A preset card (Large): the goal's pin bigger.
		["Map pins:Presets"] = target,
		-- The gathering spawn markers (Nav/Nodes.lua): the kinds a gathering tab's step shows, none while off; a
		-- Skinning step's beast stands in for the tab's wants.
		["nav.gatherNodes"] = { probe = function()
				Polestar.Fire("STEP_CHANGED")
				stub.advance(0.1)
				return #Polestar.Nodes.Selected()
			end,
			prepare = function()
				wants = Polestar.Engine.TabNodeWants
				Polestar.Engine.TabNodeWants = function() return { { guideId = "test", wants = { { line = 393, beasts = { { npc = 2959, count = 1 } } } } } } end
			end,
			cleanup = function()
				Polestar.Engine.TabNodeWants = wants
				Polestar.Fire("STEP_CHANGED")
				stub.advance(0.1)
			end },
	},
}
