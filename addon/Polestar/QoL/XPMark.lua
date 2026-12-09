-- The guide's level on the game's XP bar (qol.xpTargetMark): a thin accent
-- tick and the level the guide expects you to reach before it moves on
-- (Engine.LevelTarget: its first `level N` goal for this character from the
-- step shown, N above your level, or a point inside your level not reached
-- yet). A whole level's tick sits at the right end of this level's bar:
-- "Guide: 12" when the target is the next level, "Guide: 14 (4 levels)"
-- when it lies further on. A point inside this level (`level 12.4`) puts the
-- tick at that share of the bar ("Guide: 40% of this level"); one inside a
-- later level stays at the end ("Guide: 14 (40%)").
--
--   Polestar.QoL.XPMark.Label(level, target[, frac]) -> text | nil   -- pure; nil: no mark
--   Polestar.QoL.XPMark.Refresh()                            -- show, move or hide the mark now
--   Polestar.QoL.XPMark.frame                                -- the mark, once made
--
-- The game's XP bar (Blizzard_StatusTrackingBar: the experience bar of
-- StatusTrackingBarManager's containers) is only read, never changed: the
-- mark is a frame of Polestar's made under the bar shown (CreateFrameUnder,
-- docs/ARCHITECTURE.md, "Frames under the game's UI"), so it fades, hides and
-- resizes with it, and takes no mouse (the bar's own tooltip stays). No XP
-- bar shown (another addon replaced or hid it, the maximum level), no guide
-- or no target: no mark. The tick's width and colour and the label's size,
-- outline and whether it shows are the player's (trackers.xp.*, Options >
-- Trackers).

local ADDON, ns = ...
local L = ns.L
local QoL = ns.QoL
local readable = ns.Compat.Readable

local type, max, format = type, math.max, string.format

local Mark = {}
QoL.XPMark = Mark

local TICK = 2        -- tick width
local OVERHANG = 2    -- the tick stands this far above and below the bar
local GAP = 3         -- between the label and the tick

function Mark.Label(level, target, frac)
	if type(level) ~= "number" or type(target) ~= "number" or target < level then return nil end
	local pct = type(frac) == "number" and frac > 0 and frac < 1 and math.floor(frac * 100 + 0.5) or nil
	if target == level then return pct and format(L["Guide: %d%% of this level"], pct) or nil end
	if pct then return format(L["Guide: %d (%d%%)"], target, pct) end
	if target == level + 1 then return format(L["Guide: %d"], target) end
	return format(L["Guide: %d (%d levels)"], target, target - level)
end

-- FlareUI's own XP bar (FlareUI_XPBar.Left while showing XP), or nil.
local function flareXPBar()
	local flare = _G.FlareUI_XPBar
	local left = type(flare) == "table" and flare.Left
	if not (type(left) == "table" and flare.IsShown and flare:IsShown() and left.IsShown and left:IsShown()) then return nil end
	local info = left.info
	if type(info) == "table" and info.kind ~= nil and info.kind ~= "xp" then return nil end
	return left
end

-- The experience bar shown on screen (Blizzard's, or FlareUI's when Blizzard's
-- is hidden), or nil. A shown bar under a hidden parent (Alt+Z / another UI)
-- is returned only when no visible XP bar exists, so Mark.Refresh keeps state.
local function xpBar()
	local hidden
	local info = StatusTrackingBarInfo
	local exp = type(info) == "table" and type(info.BarsEnum) == "table" and info.BarsEnum.Experience
	local manager = StatusTrackingBarManager
	local containers = exp and type(manager) == "table" and manager.barContainers
	if type(containers) == "table" then
		for i = 1, #containers do
			local bars = containers[i].bars
			local bar = type(bars) == "table" and bars[exp]
			if type(bar) == "table" and type(bar.StatusBar) == "table" and bar.IsShown and bar:IsShown() then
				if not bar.IsVisible or bar:IsVisible() then return bar end
				hidden = hidden or bar
			end
		end
	end
	local flare = flareXPBar()
	if flare then
		if not flare.IsVisible or flare:IsVisible() then return flare end
		hidden = flare
	end
	return hidden
end
Mark.Bar = xpBar

-- PLAYER_LEVEL_UP's level: UnitLevel can lag the event.
local levelSeen = 0

local function playerLevel()
	return max(readable(UnitLevel and UnitLevel("player")) or 0, levelSeen)
end

local frame

-- Its look (Options > Trackers > XP bar, UI/Looks/Trackers.lua): the tick's
-- width and colour, the label shown or not, its size and outline.
local function look(prop, fallback)
	local TR = ns.UI and ns.UI.Trackers
	local v = TR and TR.Get("xp", prop)
	if v == nil then return fallback end
	return v
end

local function paint(m)
	m = m or frame
	local T = ns.Theme
	if not (m and T and T.Accent) then return end
	local r, g, b = T.Accent()
	local own = look("tickColor", false)
	if type(own) == "table" and tonumber(own[1]) then r, g, b = own[1], own[2], own[3] end
	m.Tick:SetVertexColor(r, g, b, 1)
	m.Tick:SetWidth(math.max(1, tonumber(look("tickWidth", TICK)) or TICK))
	m.Label:SetTextColor(r, g, b, 1)
	m.Label:SetShown(look("label", true) ~= false)
	if T.SetOutline then T.SetOutline(m.Label, look("outline", true) ~= false) end
	if T.SetFontScale then T.SetFontScale(m.Label, tonumber(look("labelSize", 1)) or 1) end
end

-- The tick at `share` of the bar from its left (nil: the right end).
local function place(share, m)
	m = m or frame
	local tick = m.Tick
	local x = share and -(1 - share) * (m:GetWidth() or 0) or 0
	tick:ClearAllPoints()
	tick:SetPoint("TOPRIGHT", m, "TOPRIGHT", x, OVERHANG)
	tick:SetPoint("BOTTOMRIGHT", m, "BOTTOMRIGHT", x, -OVERHANG)
end

-- The mark's parts on m: the live one (under the game's bar) or a sandbox
-- one over the options' preview bar (Mark.NewDemo).
local function dress(m)
	local T = ns.Theme
	local tick = m:CreateTexture(nil, "OVERLAY")
	tick:SetTexture(T and T.Media and T.Media("white") or nil)
	tick:SetWidth(TICK)
	local label = m:CreateFontString(nil, "OVERLAY")
	if T and T.Font then T.Font(label, "small") end
	if T and T.SetOutline then T.SetOutline(label, true) end
	label:SetJustifyH("RIGHT")
	label:SetPoint("RIGHT", tick, "LEFT", -GAP, 0)
	m.Tick, m.Label = tick, label
	place(nil, m)
	-- The bar resized (a new layout, a scale change): the share's tick follows.
	m:SetScript("OnSizeChanged", ns.Hook("size XPMark m", function(self) place(self.share, self) end))
	paint(m)
	return m
end

local function build(bar)
	frame = dress(ns.CreateFrameUnder("Frame", nil, bar))
	Mark.frame = frame
	return frame
end

-- A sandbox mark over `bar` (the options' preview of an XP bar), showing
-- `text` at `share` of it (nil: the end).
function Mark.NewDemo(bar)
	local m = CreateFrame("Frame", nil, bar)
	m:SetAllPoints(bar)
	return dress(m)
end
function Mark.FillDemo(m, text, share)
	paint(m)
	m.Label:SetText(text)
	m.share = share
	place(share, m)
end
Mark.Paint = paint

-- Over the bar's fill and frame art, as its own text is (OverlayFrame on
-- Blizzard's bar; above border, text holder and split pip on FlareUI_XPBar.Left).
local function attach(bar)
	if not frame then build(bar) end
	if frame.bar ~= bar then
		frame.bar = bar
		frame:SetParent(bar)
		frame:ClearAllPoints()
		frame:SetAllPoints(type(bar.StatusBar) == "table" and bar.StatusBar or bar)
	end
	frame:SetFrameStrata(bar.GetFrameStrata and bar:GetFrameStrata() or "MEDIUM")
	local over = type(bar.OverlayFrame) == "table" and bar.OverlayFrame or nil
	local level = over and over.GetFrameLevel and (over:GetFrameLevel() + 1) or ((bar:GetFrameLevel() or 1) + 4)
	frame:SetFrameLevel(level)
	return frame
end

local schedule
local hookedFlare = {}
local function hookFlare()
	local flare = _G.FlareUI_XPBar
	if type(flare) ~= "table" then return end
	if flare.HookScript and not hookedFlare[flare] then
		hookedFlare[flare] = true
		flare:HookScript("OnShow", function() schedule() end)
	end
	local left = flare.Left
	if type(left) == "table" and left.HookScript and not hookedFlare[left] then
		hookedFlare[left] = true
		left:HookScript("OnShow", function() schedule() end)
	end
end

function Mark.Refresh()
	hookFlare()
	local text, share
	-- No bar: nothing to mark.
	local shown = xpBar()
	if not shown then
		if frame then frame:Hide() end
		return
	end
	-- A bar that is shown but not on screen (Alt+Z hides UIParent; a UI addon parents it to a hidden frame):
	-- no step scan, and the mark is left as it is. It's the bar's child, so it can't show, and it comes
	-- back with the bar (its label one refresh out of date at worst).
	if not (shown.IsVisible and shown:IsVisible()) then
		if frame and frame.bar ~= shown then frame:Hide() end
		return
	end
	if QoL.On("xpTargetMark") and not ns.Hidden() then
		local level = playerLevel()
		local cap = readable(GetMaxPlayerLevel and GetMaxPlayerLevel())
		local E = ns.Engine
		if level > 0 and not (cap and level >= cap) and E and E.LevelTarget then
			local target, _, frac = E.LevelTarget(level)
			text = Mark.Label(level, target, frac)
			if text and target == level then share = frac end
		end
	end
	local bar = text and xpBar()
	if not bar then
		if frame then frame:Hide() end
		return
	end
	attach(bar).Label:SetText(text)
	if frame.share ~= share then
		frame.share = share
		place(share)
	end
	frame:Show()
end

-- Next frame, after the game's bar and the engine took the same events.
schedule = QoL.Coalesce(Mark.Refresh)

ns.RegisterEvent("PLAYER_LEVEL_UP", function(_, level)
	levelSeen = readable(level) or levelSeen
	schedule()
end)
QoL.WhileOn("xpTargetMark", "PLAYER_XP_UPDATE", schedule)
QoL.WhileOn("xpTargetMark", "PLAYER_ENTERING_WORLD", schedule)
QoL.OnStep(schedule)
ns.OnLogin(schedule)
ns.On("SETTING_CHANGED", function(path)
	if path == "qol.xpTargetMark" or path == "qol" or path == "" then schedule() end
	if (path == "" or path == "trackers" or path:sub(1, 12) == "trackers.xp.") and frame then paint() end
end)
-- Hidden: no mark (Polestar.Hidden); back with Polestar.
ns.On("POLESTAR_HIDDEN", schedule)
if ns.Theme and ns.Theme.OnChanged then ns.Theme.OnChanged(function() paint() end) end
