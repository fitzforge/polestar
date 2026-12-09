-- The next-zone card: the guide to play next as a card over its zone's
-- painting (UI.ZoneArt, framed on where it starts, behind the whole card
-- under a scrim from the left, as the Dungeons page's header), its name and
-- levels, why it is next, what it holds and its Start (Fitz, 2026-12-06). One component, two places: the
-- guide window's Guide complete page (UI/GuideFramePlayNext.lua) and Guides ›
-- Home's Play next under the active tab's card (UI/Picker.lua), there one
-- step quieter than that card (`quiet`). A route choice shows as the same
-- card with the recommended way's painting and Choose your path.
--
--   NextCard.Create(parent, opts) -> card
--     opts = { quiet, text = a FontString maker (GF.Text: outlined while the
--       guide window is transparent), button = Button frame (the card
--       itself clickable: the guide menu's selection) }
--   NextCard.Set(card, m)
--     m = { zone, fx, fy, index (the night sky's stretch where no painting),
--       eyebrow, title, range ("29–31"), why, facts, after ("Then: ..."),
--       primary = { label, action }, secondary = { label, action } | nil }
--   NextCard.Layout(card, width) -> height   (the caller places it)
--   NextCard.Style(card, bare)   bare: no panel (the transparent window), a light scrim instead
--
-- Colours are Theme tokens only; the painting is the player's own client's.

local ADDON, ns = ...
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local floor, max, min = math.floor, math.max, math.min

local NC = {}
UI.NextCard = NC

local PAD = 14
local BUTTON_H = 22
local MIN_H = { normal = 112, quiet = 96 } -- the card's least height: room for the painting
local MAX_TITLE_LINES = 3

local function shadow(fs)
	W.Painter(fs, function(t)
		local r, g, b = Theme.Color("shade")
		t:SetShadowOffset(0, -1)
		t:SetShadowColor(r, g, b, 0.85)
	end)
	return fs
end

local function run(b) if b.psAction then b.psAction() end end

function NC.Create(parent, opts)
	opts = opts or {}
	local T = opts.text or W.Text
	local c = CreateFrame(opts.button and "Button" or "Frame", nil, parent)
	c.psQuiet = opts.quiet or nil
	Theme.Skin(c, "panel")
	-- The transparent window's ground (NC.Style): a light scrim over the world.
	c.Ground = c:CreateTexture(nil, "BACKGROUND")
	c.Ground:SetTexture(Theme.Media("white"))
	c.Ground:SetAllPoints(c)
	c.Ground:Hide()
	c.Art = UI.ZoneArt.Create(c, 10, 10, "panel", 0.5)
	c.Art:SetPoint("TOPLEFT", c, "TOPLEFT", 1, -1)
	c.Art.psZoom = 1.6
	-- Above the painting: the poster's scrim and every text and button.
	c.Front = CreateFrame("Frame", nil, c)
	c.Front:SetAllPoints(c)
	c.Front:SetFrameLevel(c.Art.Over:GetFrameLevel() + 1)
	c.Scrim = c.Front:CreateTexture(nil, "BACKGROUND")
	c.Scrim:SetTexture(Theme.Media("white"))
	c.Scrim:SetPoint("TOPLEFT", c, "TOPLEFT", 1, -1)
	c.Scrim:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", -1, 1)
	W.Painter(c.Scrim, function(t)
		local r, g, b = Theme.Color("panel")
		local from, to = 0.94, c.psQuiet and 0.62 or 0.42
		if t.SetGradient and CreateColor then
			t:SetVertexColor(1, 1, 1, 1)
			t:SetGradient("HORIZONTAL", CreateColor(r, g, b, from), CreateColor(r, g, b, to))
		else
			t:SetVertexColor(r, g, b, (from + to) / 2)
		end
	end)
	c.Eyebrow = shadow(T(c.Front, "caption", "accent"))
	c.Title = shadow(T(c.Front, "title", "text"))
	c.Title:SetWordWrap(true)
	if c.Title.SetMaxLines then c.Title:SetMaxLines(MAX_TITLE_LINES) end
	c.Why = T(c.Front, "small", "textDim")
	c.Why:SetWordWrap(true)
	c.Facts = T(c.Front, "small", "textMuted")
	c.After = T(c.Front, "small", "textMuted")
	c.After:SetWordWrap(true)
	if c.After.SetMaxLines then c.After:SetMaxLines(2) end
	c.Primary = W.Button(c.Front, "", run, { primary = true, height = BUTTON_H })
	c.Primary.psDefault = true -- a gamepad starts here (UI/GamepadGuide.lua)
	c.Secondary = W.Button(c.Front, "", run, { height = BUTTON_H, icon = "plus" })
	c.Secondary:Hide()
	c:Hide()
	return c
end

-- The name with its levels after it, muted: one string, so a long name wraps
-- with its levels.
local function titleText(m)
	if not m.range then return m.title or "" end
	return (m.title or "") .. " |c" .. Theme.Hex("textMuted") .. "(" .. m.range .. ")|r"
end

function NC.Set(c, m)
	c.psModel = m
	c.Eyebrow:SetText(m.eyebrow and ns.Upper(m.eyebrow) or "")
	c.Title:SetText(titleText(m))
	c.Why:SetText(m.why or "")
	c.Facts:SetText(m.facts or "")
	c.After:SetText(m.after or "")
	local p, s = m.primary, m.secondary
	W.SetButtonText(c.Primary, p and p.label or "")
	c.Primary.psAction = p and p.action or nil
	c.Primary:SetShown(p ~= nil)
	if s then
		W.SetButtonText(c.Secondary, s.label)
		c.Secondary.psAction = s.action
	end
	c.Secondary:SetShown(s ~= nil)
	c.psPainted = nil -- painted again by the next layout
	c:Show()
end

-- A text placed at x, y (down from the card's top), tw wide. -> the y under it
local function put(fs, x, y, tw)
	fs:ClearAllPoints()
	fs:SetWidth(tw)
	fs:SetPoint("TOPLEFT", fs:GetParent(), "TOPLEFT", x, -y)
	if (fs:GetText() or "") == "" then
		fs:Hide()
		return y
	end
	fs:Show()
	return y + math.ceil(fs:GetStringHeight())
end

local function paint(c, aw, ah)
	local m = c.psModel or {}
	local key = aw .. "x" .. ah .. ":" .. tostring(m.zone)
	if c.psPainted == key then return end
	c.psPainted = key
	c.Art:SetSize(aw, ah)
	c.Art.psW, c.Art.psH = aw, ah
	c.psArt = UI.ZoneArt.Paint(c.Art, m.zone, m.fx, m.fy, m.index or 1)
end

-- The buttons at the card's bottom right, y down from its top. -> their total width
local function buttons(c, y, width)
	local x, w = width - PAD, 0
	for _, b in ipairs({ c.Primary, c.Secondary }) do
		if b:IsShown() then
			b:ClearAllPoints()
			b:SetPoint("TOPRIGHT", c, "TOPLEFT", x, -y)
			x = x - b:GetWidth() - 6
			w = w + b:GetWidth() + 6
		end
	end
	return max(0, w - 6)
end

function NC.Layout(c, width)
	if not c:IsShown() then return 0 end
	c:SetWidth(width)
	local quiet = c.psQuiet and "quiet" or "normal"
	local tw = width - PAD * 2
	local bw = (c.Primary:IsShown() and c.Primary:GetWidth() or 0) + (c.Secondary:IsShown() and (c.Secondary:GetWidth() + 6) or 0)
	c.Art:SetAlpha(c.psQuiet and 0.55 or 0.85)
	local y = 12
	y = put(c.Eyebrow, PAD, y, tw)
	if c.Eyebrow:IsShown() then y = y + 4 end
	y = put(c.Title, PAD, y, tw) + 4
	y = put(c.Why, PAD, y, tw)
	-- The facts beside the buttons when both fit on the line, else above them.
	local factsW = c.Facts:GetText() ~= "" and math.ceil(c.Facts:GetStringWidth()) or 0
	local after = c.After:GetText() ~= ""
	if after then y = put(c.After, PAD, y + 2, tw) end
	local beside = factsW + 12 + bw <= tw and not after
	if not beside then
		y = put(c.Facts, PAD, y + 2, tw)
		factsW = 0
	end
	-- The buttons (and the facts beside them) on the card's bottom line.
	local foot = bw > 0 and BUTTON_H or (beside and factsW > 0 and 14 or 0)
	local h = max(floor(y + (foot > 0 and 8 + foot or 0) + 12 + 0.5), MIN_H[quiet])
	local by = h - 12 - foot
	if bw > 0 then buttons(c, by, width) end
	if beside then
		c.Facts:ClearAllPoints()
		c.Facts:SetWidth(max(20, tw - bw - 12))
		c.Facts:SetPoint("LEFT", c, "TOPLEFT", PAD, -(by + foot / 2))
		c.Facts:SetShown(factsW > 0)
	end
	paint(c, width - 2, h - 2)
	c:SetHeight(h)
	return h
end

function NC.Style(c, bare)
	c.psBare = bare or nil
	Theme.Repaint(c)
	c.Ground:SetShown(bare and true or false)
	if bare then
		local r, g, b = Theme.Color("scrim")
		c.Ground:SetVertexColor(r, g, b, Theme.House("clearShade") or 0.35)
	end
end
