-- env: ui
-- Setup > Sounds (Polestar_Options/UI/Sounds.lua): "Polestar sounds" (ui.sounds, Core/Init.lua's
-- Polestar.PlaySound) and the sounds of the windows Polestar draws over the game, on the live UI as ui-game-menu.rs,
-- ui-guide-end.rs and qol-spells.rs play them: Polestar's button in the game menu clicked (UI/GameMenu.lua), a
-- guide's end (UI/GuideEnd.lua), a heads-up card (UI/ClassToast.lua). Each reads the sounds the client was asked to
-- play. The page's Language is checked with the guide window's (guide-window.lua); the other sounds' switches with
-- the features they sound for (arrow.lua, guide-whilehere.lua, alerts-rare.lua, ...).
local GE, CT
local function played(fn)
	local n = #stub.sounds
	fn()
	return #stub.sounds - n
end
local function menuClick()
	if PolestarPicker then PolestarPicker:Hide() end
	local n = played(function()
		GameMenuFrame:Show()
		stub.advance(0.1)
		PolestarGameMenuButton:Click()
		stub.advance(0.1)
		GameMenuFrame:Hide()
	end)
	if PolestarPicker then PolestarPicker:Hide() end
	return n
end
-- The end window opens only for the guide in the tab the player is in (UI/GuideEnd.lua's inFront).
local function guideEnd()
	local E = Polestar.Engine
	local get = E.GetGuide
	E.GetGuide = function() return { id = uistub.elwynn } end
	local n = played(function()
		GE.Show({ guideId = uistub.elwynn })
		stub.advance(0.1)
		GE.Hide()
	end)
	E.GetGuide = get
	return n
end
local function headsUp()
	return played(function()
		CT.ShowCard({ kind = "other", head = "H", title = "Other", act = { label = "Go", run = function() end } })
		stub.advance(0.1)
		CT.Hide()
		stub.advance(1)
	end)
end
return {
	setup = function()
		GE, CT = Polestar.UI.GuideEnd, Polestar.UI.ClassToast
		local E = Polestar.Engine
		E.GuideEnded = function() return false end
		E.NextGuide = function() return nil end
		E.GetRouteChoice = function() return nil end
	end,
	probes = {
		["ui.sounds"] = function() return { menuClick(), guideEnd(), headsUp() } end,
		["ui.gameMenuSound"] = menuClick,
		["ui.guideEndSound"] = guideEnd,
	},
}
