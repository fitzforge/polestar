-- env: atlas
-- The Guide window page's settings only the Atlas layout draws (the "ui" environment with the Atlas layout
-- loaded and picked): Journey style, read off where the layout places the Journey card.
local J
-- Whether the layout leaves the Journey card showing: it hides it in the foot style, where the chips stand for it.
-- The card is shown before it is handed over, as the window's Journey shows itself before the layout places it.
local function journeyShown()
	J:Show()
	Polestar.ThemeInternal.LAYOUTS.atlas.hooks.guidePlace("journey", J, 300, 40)
	return J:IsShown()
end
return {
	setup = function()
		Polestar.Theme.SetLayout("atlas")
		uistub.openTabs({ { uistub.elwynn, 3 } }, 1)
		J = CreateFrame("Frame", nil, PolestarGuideFrame)
		J:SetHeight(40)
	end,
	settle = 0.3,
	probes = {
		["guideWindow.journeyStyle"] = { value = "foot", probe = journeyShown },
		-- Where the cards' stack hangs (#4269): its first point, on the window's top edge or under its foot.
		["guideWindow.cardsPlace"] = { value = "below", probe = function()
			Polestar.UI.GuideFrame.Render()
			local s = _G.PolestarGuideFrameCards
			return s and s:GetPoint(1) or false
		end },
		-- Fold finished goals (#4450): the layout's answer whether done goals keep their rows in full mode.
		["guideWindow.foldDone"] = function() return Polestar.UI.GuideFrame.Shows("done", false) end,
		-- The Layout cards (Essentials), from Polestar's own layout: Atlas picked, the window drawn through it; a
		-- right-click goes back to Default. Atlas installed as the release ships it: in the AddOns list, our skins'
		-- folder's TOC naming its layout and preset card (ui-layout-card.rs), so the row has its card.
		["Guide window:Layout"] = {
			prepare = function()
				stub.addons[#stub.addons + 1] = { name = "Polestar_Skins", title = "Polestar Skins" }
				stub.addonMeta["Polestar_Skins"] = { ["X-Polestar-Layout"] = "atlas", ["X-Polestar-Layout-Preset"] = "atlas = Atlas" }
				Polestar.Theme.SetLayout()
			end,
			probe = function() return { Polestar.Theme.LayoutId() or false, Polestar.UI.GuideFrame.Shows("done", false) } end,
			cleanup = function() Polestar.Theme.SetLayout("atlas") end },
		-- The Optional card: the step's Tough Wolf Meat made optional, on the card above the window, or back among the
		-- window's goal rows. A goal's own fields change only with its step, which draws the window whole (the
		-- layout's guideRender fills the card), so the window is drawn again after the change.
		["guideWindow.optional"] = {
			prepare = function()
				uistub.goal(3, 4).optional = true
				Polestar.UI.GuideFrame.Render()
			end,
			probe = function()
				local GF = Polestar.UI.GuideFrame
				local inWindow = false
				for _, r in ipairs(GF.rows) do
					if r:IsShown() and r.psGoal and r.psGoal.index == 4 then inWindow = true end
				end
				local s = _G.PolestarGuideFrameCards
				local c = s and s.opt
				local row = c and c:IsShown() and c.Rows[1]
				return { inWindow, row and row:IsShown() and row._goal and row._goal.index or false }
			end,
			cleanup = function()
				uistub.goal(3, 4).optional = nil
				Polestar.UI.GuideFrame.Render()
			end },
	},
}
