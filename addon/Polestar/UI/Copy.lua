-- A small window holding text to copy (a position from /polestar where, a
-- link): the band with a title, a read-only copy box with the text selected
-- and focused, and how to copy it. The ✕ and Escape close it.
-- UI.ShowCopy(title, text, opts), or SHOW_COPY(title, text) from Core.
-- opts: { icon = media name shown before the title, iconColor = palette
-- name (default text), hint = the line above the box }; the Polestar
-- Discord's invite comes with its mark (UI/Report.lua).
--
-- Built on first use; colours are Theme tokens only.

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L

local WIDTH = 360
local PAD = 24
local HEAD_H = 56

local F

local function build()
	F = CreateFrame("Frame", "PolestarCopy", ns.UIParent)
	F:SetFrameStrata("DIALOG")
	F:SetToplevel(true)
	F:SetClampedToScreen(true)
	F:EnableMouse(true)
	F:SetMovable(true)
	F:SetWidth(WIDTH)
	F:SetPoint("CENTER", UIParent, "CENTER", 0, 120)
	F:Hide()
	Theme.Skin(F, "window")

	local head = CreateFrame("Frame", nil, F)
	head:SetPoint("TOPLEFT", F, "TOPLEFT", 1, -1)
	head:SetPoint("TOPRIGHT", F, "TOPRIGHT", -1, -1)
	head:SetHeight(HEAD_H)
	ns.DragWindow(head, F)
	F.Head = head
	F.Band = Theme.Band(head, "BACKGROUND", -5)
	F.Band:SetAllPoints(head)
	F.Band:SetTexCoord(Theme.BandCoords(WIDTH - 2, HEAD_H))
	-- The house window's light: the gold rim over a faint haze in the band.
	W.Haze(head, { width = WIDTH * 0.9, height = HEAD_H })
	W.Rim(F, { width = WIDTH * 0.7 })
	F.Close = W.IconButton(head, "close", 28, L["Close"], function() F:Hide() end, 14)
	F.Close:SetPoint("TOPRIGHT", head, "TOPRIGHT", -12, -14)
	W.FrameClose(F, F.Close)
	F.Icon = head:CreateTexture(nil, "ARTWORK")
	F.Icon:SetSize(28, 28)
	F.Icon:SetPoint("LEFT", head, "LEFT", PAD - 2, 0)
	F.Icon:Hide()
	F.Title = W.Text(head, "title", "text")
	F.Title:SetPoint("RIGHT", F.Close, "LEFT", -8, 0)
	F.Title:SetJustifyH("LEFT")
	F.Title:SetWordWrap(false)

	F.Hint = W.Text(F, "note", "textDim")
	F.Hint:SetPoint("TOPLEFT", F, "TOPLEFT", PAD, -(HEAD_H + 12))
	F.Hint:SetWidth(WIDTH - PAD * 2)
	F.Hint:SetJustifyH("LEFT")
	F.Hint:SetWordWrap(true)

	F:SetScript("OnShow", function(self) Anim.To(self, "alpha", 0, 1, Anim.FAST, "out") end)
	ns.CloseOnEscape("PolestarCopy")
	if ns.Gamepad and ns.Gamepad.Register then ns.Gamepad.Register(F, {}) end
end

-- One line (a link): a box of one line, which scrolls sideways. F.Box is
-- the box showing, this one or the scrolled one.
local function single()
	local b = rawget(F, "Single")
	if not b then
		b = W.CopyBox(F, { lines = 1 })
		b:SetWidth(WIDTH - PAD * 2)
		-- Escape in the box closes the window (the text is copied by then).
		b:SetScript("OnEscapePressed", function() F:Hide() end)
		F.Single = b
	end
	return b
end

-- More lines (a perf report, the login times): a box as tall as its text
-- wraps to, measured in its font at its inner width, in a well that shows
-- at most VIEW_MAX of it and scrolls the rest, as the report window's box
-- (UI/Report.lua). It was a box of one row per line break, which a long
-- line's wrapped rows ran out of, past the window's edge.
local VIEW_MAX = 300
local function scrolled()
	local b = rawget(F, "Long")
	if b then return b end
	F.Well = CreateFrame("Frame", nil, F)
	F.Well:SetWidth(WIDTH - PAD * 2)
	F.Scroll = W.Scroll(F.Well)
	F.Scroll:SetAllPoints(F.Well)
	b = W.ScrollChild(F.Scroll, W.CopyBox(F.Scroll, { lines = 2, well = F.Well }))
	b:SetWidth(WIDTH - PAD * 2)
	b:SetScript("OnEscapePressed", function() F:Hide() end)
	F.Well:EnableMouse(true)
	F.Well:SetScript("OnMouseUp", function() W.SelectCopy(b) end)
	-- Hidden, never alpha 0 (UI/Report.lua's measure, #1753).
	F.Measure = W.Text(F, "label", "text")
	F.Measure:SetWidth(WIDTH - PAD * 2 - 20)
	F.Measure:SetJustifyH("LEFT")
	F.Measure:SetWordWrap(true)
	F.Measure:SetNonSpaceWrap(true)
	F.Measure:Hide()
	F.Long = b
	return b
end

function UI.ShowCopy(title, text, opts)
	if not F then build() end
	opts = opts or {}
	text = text or ""
	local lines = 1
	for _ in text:gmatch("\n") do lines = lines + 1 end
	F.Title:SetText(title or "")
	F.Title:ClearAllPoints()
	F.Title:SetPoint("RIGHT", F.Close, "LEFT", -8, 0)
	if opts.icon then
		F.Icon:SetTexture(Theme.Media(opts.icon))
		W.Color(F.Icon, opts.iconColor or "text")
		F.Icon:Show()
		F.Title:SetPoint("LEFT", F.Icon, "RIGHT", 10, 0)
	else
		F.Icon:Hide()
		F.Title:SetPoint("LEFT", F.Head, "LEFT", PAD, 0)
	end
	F.Hint:SetText(opts.hint or L["Selected for you: copy it with Ctrl+C (Cmd+C on a Mac), then press Escape."])
	local b, shown
	if lines == 1 then
		b = single()
		if rawget(F, "Well") then F.Well:Hide() end
		shown = b
	else
		b = scrolled()
		if rawget(F, "Single") then F.Single:Hide() end
		F.Measure:SetText(text)
		local content = math.floor(math.max(F.Measure:GetStringHeight(), lines * 16) + 16 + 0.5)
		local view = math.min(content, VIEW_MAX)
		b:SetHeight(content)
		F.Well:SetHeight(view)
		W.SetScrollContent(F.Scroll, content, view)
		shown = F.Well
	end
	shown:ClearAllPoints()
	shown:SetPoint("TOPLEFT", F.Hint, "BOTTOMLEFT", 0, -10)
	shown:Show()
	b:Show()
	F.Box = b
	W.SetCopyText(b, text)
	if shown == F.Well then W.ScrollTo(F.Scroll, 0) end
	F:SetHeight(HEAD_H + 12 + F.Hint:GetStringHeight() + 10 + shown:GetHeight() + PAD)
	F:Show()
	F:Raise()
	W.SelectCopy(b)
end

ns.On("SHOW_COPY", function(title, text) UI.ShowCopy(title, text) end)
