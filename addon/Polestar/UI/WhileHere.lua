-- The "While you're here" toast (PolestarWhileHereToast). The guide window
-- shows Dynamic Questing's suggestions in its "While you're here" panel under
-- the step, in every mode and style (UI/GuideFrame.lua, GF.FillHere;
-- Core/Engine.lua, Engine.GetWhileHereList). While the window is
-- hidden, a new line comes as this one small card near the top of
-- the screen instead (with behavior.whileHereToast and behavior.whileHerePopups
-- on; off, only the panel lists it): the accent edge and the verb's glyph, "While you're
-- here" in the accent, then what to do and how far. In the house look it
-- wears the alerts' anatomy instead (Nav/Alerts.lua's banner): the night
-- band, the glyph in a ring, "While you're here · 15 yd" over what to do,
-- the rim's light. Once per line: it slides
-- down into place as it fades in (Anim.BASE, strong ease-out) and leaves back
-- up, faster (Anim.FAST), after SECONDS (held while the cursor is on it) or as
-- soon as the line goes. Left-click leads the arrow there
-- (Engine.AimWhileHere), right-click dismisses it around here (twice: for the zone)
-- (Engine.DismissWhileHere). Under ui.reduceMotion it only fades (Anim).
--
-- Each new line also plays a soft chime (with behavior.whileHereSound; a
-- line coming back counts as new, one already up never chimes again; at
-- least SOUND_EVERY seconds apart, so several at once chime once, on the game's sound effects channel), as
-- the minimap's mark pings (Nav/Layers.lua, Pins `ping`), so the player knows
-- to glance at it. Media/Sounds/while-here.ogg, "star twinkle", was made for
-- Polestar: synthesized, no third-party source. Three quick rising glass-bell
-- notes, E6, G#6 and B6, 75 ms apart, each with bell partials at 1, 2.76 and
-- 5.4 times its pitch, a light reverb; 0.9 s with a soft fade, mono, peak
-- -12 dB. Regenerate it with tools/sounds/while-here-chime.py.
--
-- It has no look of its own: it wears the theme and the shared toast style
-- (UI/Toasts.lua, `shared`), the house look's band included. Whether it shows
-- (behavior.whileHereToast, behavior.whileHerePopups), how long it stays (toasts.whilehere.seconds, both on
-- the Guide page's Dynamic Questing section) and its place
-- (toasts.whilehere.point, the movers) are the player's; it lines up with the
-- other alerts while they stack.
--
--   UI.WhileHereToast.Show(view), .Hide(), .Chime(), .frame (once built),
--   .Size() -> its width and least height in the look in use (the movers' box),
--   .NewCard(parent), .FillCard(card, view): a sandbox toast for the settings'
--   preview (Alerts & toasts > Guide window), .SOUND: its chime's file

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L

local T = {}
UI.WhileHereToast = T

local WIDTH, HEIGHT, PAD = 320, 46, 12
-- The house look's toast (Theme.House "toastBand"): HOUSE_W wide, at least
-- HOUSE_H tall, its glyph in a RING-wide ring HOUSE_PAD in, the text from
-- HOUSE_X; the line wraps onto a second one rather than being cut.
local HOUSE_W, HOUSE_H, HOUSE_PAD, RING = 360, 56, 16, 32
local HOUSE_X = HOUSE_PAD + RING + 12

function T.Size()
	if Theme.House("toastBand") then return HOUSE_W, HOUSE_H end
	return WIDTH, HEIGHT
end

local TOP_Y = -150
local SECONDS = 8
local DIST = { round = 5 }

local SOUND = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Sounds\\while-here.ogg"
T.SOUND = SOUND
local SOUND_EVERY = 5
local soundAt = -math.huge

local f
local shownKey -- the `appeared` serial of the line the toast shows (it stays when another step's copy of the objective takes the line over)
local seen = 0 -- the newest line's `appeared` chimed for (Engine serials only grow)
local token = 0 -- the current show; a timer or fade of an older one does nothing

-- The toast's line's place in Engine.GetWhileHereList (its rows change
-- order), else 1.
local function shownIndex()
	local E = ns.Engine
	local list = E and E.GetWhileHereList and E.GetWhileHereList() or {}
	for i, v in ipairs(list) do
		if shownKey and v.appeared == shownKey then return i end
	end
	return 1
end

-- Whether the guide window shows the line itself (compact included).
local function windowShows()
	local GF = UI.GuideFrame
	local F = GF and GF.frame
	return F ~= nil and F:IsVisible()
end

-- The toasts' module (UI/Toasts.lua): its line of alerts and the shared look.
local function looks() return UI.Toasts end

-- The house look's toast over the card, made on its first showing there:
-- the night header filling it (W.Night), the glyph in its ring, "While
-- you're here · 15 yd" over the line, the rim's light. Hidden in the other
-- looks, which keep the card's own edge, glyph and lines.
local function houseBand(c)
	local b = CreateFrame("Frame", nil, c)
	b:SetPoint("TOPLEFT", c, "TOPLEFT", 1, -1)
	b:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", -1, 1)
	b.Night, b.Haze, b.Band = W.Night(b, { height = HOUSE_H, sub = -6 }, true)
	b.Ring = W.Tex(b, "ARTWORK", "qol-ring", "accent")
	b.Ring:SetSize(RING, RING)
	b.Ring:SetPoint("LEFT", c, "LEFT", HOUSE_PAD, 0)
	b.Icon = W.Tex(b, "OVERLAY", nil, "accent")
	b.Icon:SetSize(16, 16)
	b.Icon:SetPoint("CENTER", b.Ring, "CENTER", 0, 0)
	b.Head = W.Text(b, "small", "accent")
	b.Text = W.Text(b, "body", "text")
	b.Text:SetWordWrap(true)
	b.Text:SetMaxLines(2)
	b.Text:SetWidth(HOUSE_W - HOUSE_X - HOUSE_PAD)
	b.Text:SetPoint("TOPLEFT", b.Head, "BOTTOMLEFT", 0, -4)
	-- The rim on the toast's own top edge, as the alerts', gone with the band.
	local lit = CreateFrame("Frame", nil, b)
	lit:SetAllPoints(c)
	W.Rim(lit, { height = HOUSE_H })
	c.psHouse = b
	return b
end

-- The toast for its line (c.psLine) in the look in use: in the house look
-- the distance rides the header in textDim, the line wraps onto a second
-- one, the toast HOUSE_W wide; else 0.3.7's card, the distance ending the
-- line. Either grows to hold the header and the line.
local function layout(c)
	local house = Theme.House("toastBand")
	local b = c.psHouse or (house and houseBand(c))
	if b then b:SetShown(house) end
	for _, r in ipairs({ c.Edge, c.Icon, c.Head, c.Text }) do r:SetShown(not house) end
	local v = c.psLine
	if not v then return end
	local icon, s, dist = Theme.VerbIcon(v.here == "turnin" and "turnin" or v.t), UI.HereText(v), v.yards and ns.FormatDistance(v.yards, DIST)
	if house then
		b.Icon:SetTexture(icon)
		b.Head:SetText(dist and (L["While you're here"] .. "  \194\183  |c" .. Theme.Hex("textDim") .. dist .. "|r") or L["While you're here"])
		b.Text:SetText(s)
		local block = b.Head:GetStringHeight() + 4 + b.Text:GetStringHeight()
		local h = math.max(HOUSE_H, math.ceil(block + 24))
		c:SetSize(HOUSE_W, h)
		b.Head:ClearAllPoints()
		b.Head:SetPoint("TOPLEFT", c, "TOPLEFT", HOUSE_X, -math.floor((h - block) / 2 + 0.5))
		b.Band:SetTexCoord(Theme.BandCoords(HOUSE_W - 2, h - 2))
	else
		c.Icon:SetTexture(icon)
		c.Text:SetText(dist and (s .. "  \194\183  " .. dist) or s)
		c:SetSize(WIDTH, math.max(HEIGHT, math.ceil(c.Head:GetStringHeight() + c.Text:GetStringHeight() + 22)))
	end
end

-- The toast, drawn into `parent` (the live one, build; with `sandbox`, the
-- settings' preview's, out of the line of alerts).
local function newToast(parent, name, sandbox)
	local c = CreateFrame("Button", name, parent)
	c:SetSize(WIDTH, HEIGHT)
	-- A toast: the game's looks give it the guide window's light frame.
	c.psLight = true
	Theme.Skin(c, "window")
	c.Edge = W.Tex(c, "ARTWORK", nil, "accent")
	c.Edge:SetPoint("TOPLEFT", c, "TOPLEFT", 1, -1)
	c.Edge:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 1, 1)
	c.Edge:SetWidth(2)
	c.Icon = c:CreateTexture(nil, "ARTWORK")
	c.Icon:SetSize(16, 16)
	W.Color(c.Icon, "accent")
	c.Icon:SetPoint("LEFT", c, "LEFT", PAD + 2, 0)
	c.Head = W.Text(c, "small", "accent")
	c.Head:SetPoint("TOPLEFT", c, "TOPLEFT", PAD + 2 + 16 + 10, -8)
	c.Head:SetText(L["While you're here"])
	c.Text = W.Text(c, "label", "text")
	c.Text:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", PAD + 2 + 16 + 10, 8)
	c.Text:SetWidth(WIDTH - (PAD + 2 + 16 + 10) - PAD)
	local TS = looks()
	if TS then
		-- The shared look; the toast grows to hold both lines.
		TS.Attach("whilehere", c, { shared = true, sandbox = sandbox, hide = not sandbox and function() T.Hide() end or nil, relayout = layout })
	end
	return c
end

function T.NewCard(parent) return newToast(parent, nil, true) end

-- The card drawn for line v (Engine.GetWhileHereList's row) in the look in use.
function T.FillCard(c, v)
	c.psLine = v
	layout(c)
end

-- Its own place (toasts.whilehere.point: the movers), else near the top of
-- the screen; or its place in the line of alerts while they stack.
local function ownPlace()
	local p = ns.Get("toasts.whilehere.point")
	if type(p) ~= "table" or type(p[1]) ~= "string" then p = { "TOP", 0, TOP_Y } end
	Anim.Anchor(f, p[1], UIParent, p[1], tonumber(p[2]) or 0, tonumber(p[3]) or 0)
end

local function place()
	local TS = looks()
	if TS and TS.Place("whilehere", f, ownPlace) then return end
	ownPlace()
end

local function build()
	f = newToast(ns.UIParent, "PolestarWhileHereToast")
	f:SetFrameStrata("HIGH")
	f:SetClampedToScreen(true)
	f:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	place()
	f:SetScript("OnClick", ns.Hook("click WhileHere f", function(_, button)
		local E = ns.Engine
		if not E then return end
		if button == "RightButton" then
			if E.DismissWhileHere then E.DismissWhileHere(shownIndex()) end
		elseif E.AimWhileHere then
			-- Over a point picked by hand too, as the card's row.
			if E.AimWhileHere(shownIndex()) and ns.Nav and ns.Nav.ReleaseTarget then ns.Nav.ReleaseTarget() end
			T.Hide()
		end
	end))
	f:SetScript("OnEnter", function(self)
		W.Tooltip(self, "ANCHOR_BOTTOM", L["While you're here"], {
			{ L["Click to point the arrow here"], Theme.Accent() },
			{ L["Right-click: not now, around here (twice: for the rest of this zone)."], Theme.Color("textDim") },
		})
	end)
	f:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
	f:Hide()
	T.frame = f
end

local function expire(mine)
	if mine ~= token or not (f and f:IsShown()) then return end
	if f:IsMouseOver() then
		ns.After(2, function() expire(mine) end)
		return
	end
	T.Hide()
end

-- How long it stays (toasts.whilehere.seconds), else SECONDS.
local function seconds()
	local TS = looks()
	local v = TS and tonumber(TS.Get("whilehere", "seconds"))
	return v and v > 0 and v or SECONDS
end

function T.Show(v)
	if not f then build() end
	token = token + 1
	local mine = token
	f.psLine = v
	layout(f)
	local was = f:IsShown()
	place()
	f:Show()
	local TS = looks()
	if TS then
		TS.Enter("whilehere", f, 8, Anim.BASE, was and f:GetAlpha() or 0)
	else
		Anim.To(f, "alpha", was and f:GetAlpha() or 0, 1, Anim.BASE, "out")
		Anim.To(f, "offset", 8, 0, Anim.BASE, "out")
	end
	ns.After(seconds(), function() expire(mine) end)
end

function T.Hide()
	if not (f and f:IsShown()) then return end
	token = token + 1
	local mine = token
	local function gone()
		if mine == token then f:Hide() end
	end
	local TS = looks()
	if TS then
		TS.Leave("whilehere", f, 6, Anim.FAST, gone)
		return
	end
	Anim.To(f, "offset", 0, 6, Anim.FAST, "out")
	Anim.To(f, "alpha", f:GetAlpha(), 0, Anim.FAST, "out", gone)
end

-- The chime for a new line, unless off, Polestar is hidden or paused, or
-- one played less than SOUND_EVERY seconds ago, or the popups outside the
-- guide window are off (behavior.whileHerePopups). True when it played.
function T.Chime()
	if not (ns.Get("behavior.whileHereSound") and ns.Get("behavior.whileHerePopups") and PlaySoundFile) or ns.Hidden() or ns.PauseHides("nagging") then return false end
	local now = GetTime()
	if now - soundAt < SOUND_EVERY then return false end
	soundAt = now
	ns.PlaySoundFile(SOUND, "SFX")
	return true
end

-- A line that appears (a new `appeared`, also one coming back after a dismiss,
-- an expiry or a walk away) chimes, wherever it sits among the rows, and is
-- the toast's while the window is hidden. A line the toast shows follows its
-- count; once it goes, so does the toast.
ns.On("WHILE_HERE_CHANGED", function()
	if ns.LiteMode and ns.LiteMode() then
		shownKey = nil
		T.Hide()
		return
	end
	local E = ns.Engine
	local list = E and E.GetWhileHereList and E.GetWhileHereList() or {}
	local new, cur = nil, nil
	for _, v in ipairs(list) do
		if (v.appeared or 0) > seen and (not new or v.appeared > new.appeared) then new = v end
		if shownKey and v.appeared == shownKey then cur = v end
	end
	if not new then
		if cur then
			if f and f:IsShown() then
				f.psLine = cur
				layout(f)
			end
		else
			shownKey = nil
			T.Hide()
		end
		return
	end
	seen = new.appeared
	if not ns.IsLoggedIn() then return end
	T.Chime()
	-- Hidden or paused, Polestar keeps no toast for later: the window's panel lists the line when it is back.
	-- Nor with the toast or the popups turned off (behavior.whileHereToast, behavior.whileHerePopups).
	if not ns.Get("behavior.whileHereToast") or not ns.Get("behavior.whileHerePopups") or windowShows() or ns.Hidden() or ns.PauseHides("nagging") then return end
	shownKey = new.appeared
	T.Show(new)
end)

-- Hiding Polestar takes the toast down at once.
ns.On("POLESTAR_HIDDEN", function(hidden)
	if not (hidden and f and f:IsShown()) then return end
	token = token + 1
	shownKey = nil
	f:Hide()
end)

-- So does pausing.
ns.On("POLESTAR_PAUSED", function()
	if not (ns.PauseHides("nagging") and f and f:IsShown()) then return end
	token = token + 1
	shownKey = nil
	f:Hide()
end)

-- Moved from elsewhere (reset, the movers): the toast on screen follows.
-- Turned off: the toast on screen goes.
ns.On("SETTING_CHANGED", function(path)
	if not (f and f:IsShown()) then return end
	if (path == "behavior.whileHereToast" or path == "behavior.whileHerePopups" or path == "behavior" or path == "")
		and not (ns.Get("behavior.whileHereToast") and ns.Get("behavior.whileHerePopups")) then
		token = token + 1
		shownKey = nil
		f:Hide()
		return
	end
	if path == "toasts.whilehere.point" or path == "toasts" or path == "" then place() end
end)

-- Another look while it shows: laid out again in that one.
Theme.OnChanged(function()
	if f and f:IsShown() then layout(f) end
end)
