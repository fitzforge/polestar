-- Mode choice cards (Full Polestar vs Polestar Lite): shared by first-launch
-- Install (UI/Welcome.lua) and Settings (Setup > General, Polestar_Options).
-- Two side-by-side interactive cards (stacked on narrow widths) with a
-- night-sky miniature art stage, radio indicator, status chip, tagline and a
-- clear included / turned-off checklist so players see at a glance what each
-- mode gives them. Clicking a card applies ui.mode immediately; right-click
-- resets to Full Mode. All colours read Theme tokens and repaint live on skin
-- or scheme changes.

local ADDON, ns = ...
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local L = ns.L
local floor, max, min, rad = math.floor, math.max, math.min, math.rad

local Mode = {}
UI.Mode = Mode

-- Single source of truth for the two setups shown in Install and Settings.
Mode.SPECS = {
	{
		value = "full",
		title = L["Full Polestar"],
		badge = L["Recommended"],
		tagline = L["The full adventuring kit: routes, pathing, and every handy helper."],
		items = {
			{ on = true, text = L["Hand-tuned routes, live pathing and golden arrow"] },
			{ on = true, text = L["Auto-questing, action buttons and target helper"] },
			{ on = true, text = L["Gear advice, spell and rare alerts, Dynamic Questing"] },
		},
	},
	{
		value = "lite",
		title = L["Polestar Lite"],
		badge = L["Travel light"],
		tagline = L["Travel light: just the guide, the map, and the arrow pointing the way."],
		items = {
			{ on = true, text = L["Hand-tuned routes, live pathing and golden arrow"] },
			{ on = true, text = L["Clean map pins and terrain route lines"] },
			{ on = false, text = L["Zero popups, automation or extra clutter"] },
		},
	},
}

local CARD_GAP = 14
local STAGE_H = 66
local PAD = 14
local ITEM_GAP = 6
local ICON_SZ = 11
local ITEM_X = PAD + ICON_SZ + 8
local STACK_BELOW = 440

local function solid(parent, layer, sub)
	local t = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub or 0)
	t:SetTexture(Theme.Media("white"))
	return t
end

local function outline(c)
	c.psEdge = {}
	for i, pts in ipairs({ { "TOPLEFT", "TOPRIGHT" }, { "BOTTOMLEFT", "BOTTOMRIGHT" }, { "TOPLEFT", "BOTTOMLEFT" }, { "TOPRIGHT", "BOTTOMRIGHT" } }) do
		local e = solid(c, "BORDER", 2)
		e:SetPoint(pts[1], c, pts[1], 0, 0)
		e:SetPoint(pts[2], c, pts[2], 0, 0)
		c.psEdge[i] = e
	end
end

local function paintOutline(c, r, g, b, a)
	local px = Theme.Pixel(c)
	for i = 1, 4 do
		local e = c.psEdge[i]
		if i <= 2 then e:SetHeight(px) else e:SetWidth(px) end
		e:SetVertexColor(r, g, b, a)
	end
end

local function para(parent, role, color, spacing)
	local fs = W.Text(parent, role, color)
	fs:SetWordWrap(true)
	fs:SetSpacing(spacing or 2)
	fs:SetJustifyH("LEFT")
	fs:SetJustifyV("TOP")
	return fs
end

-- Full Mode miniature: Polestar emblem in its soft accent glow beside a neat
-- 2x2 grid of helper icon badges (arrow, target, gear upgrade, trainer).
local FULL_BADGES = {
	{ icon = "dart-gold", raw = true },
	{ icon = "qol-target", color = "accent" },
	{ icon = "qol-upgrade", color = "success" },
	{ icon = "icon-train", color = "text" },
}

local function buildFullArt(stage)
	local art = CreateFrame("Frame", nil, stage)
	art:SetAllPoints(stage)
	art.Glow = W.Tex(art, "BORDER", "glow", nil, 1)
	art.Glow:SetSize(76, 76)
	art.Emblem = W.Tex(art, "ARTWORK", "emblem", "accent")
	art.Emblem:SetSize(28, 28)
	art.Badges = {}
	for i, b in ipairs(FULL_BADGES) do
		local pill = CreateFrame("Frame", nil, art)
		pill:SetSize(22, 22)
		pill.Bg = solid(pill, "BACKGROUND", -4)
		pill.Bg:SetAllPoints(pill)
		outline(pill)
		pill.Icon = W.Tex(pill, "ARTWORK", b.icon, b.raw and nil or b.color)
		pill.Icon:SetSize(13, 13)
		pill.Icon:SetPoint("CENTER", pill, "CENTER", 0, 0)
		pill.psRaw = b.raw
		art.Badges[i] = pill
	end
	art.Layout = function(w)
		-- Emblem on the left of centre, 2x2 badge cluster beside it.
		local clusterW = 22 * 2 + 6
		local totalW = 28 + 18 + clusterW
		local x0 = floor((w - totalW) / 2)
		art.Emblem:ClearAllPoints()
		art.Emblem:SetPoint("CENTER", art, "LEFT", x0 + 14, 0)
		art.Glow:ClearAllPoints()
		art.Glow:SetPoint("CENTER", art.Emblem, "CENTER", 0, 0)
		local gx = x0 + 28 + 18
		local gy = floor((STAGE_H - (22 * 2 + 6)) / 2)
		for i, pill in ipairs(art.Badges) do
			local col, row = (i - 1) % 2, floor((i - 1) / 2)
			pill:ClearAllPoints()
			pill:SetPoint("TOPLEFT", art, "TOPLEFT", gx + col * 28, -(gy + row * 28))
		end
	end
	art.Paint = function(selected)
		local ar, ag, ab = Theme.Accent()
		art.Glow:SetVertexColor(ar, ag, ab, selected and 0.34 or 0.16)
		local br, bg, bb = Theme.Color("bg")
		for _, pill in ipairs(art.Badges) do
			pill.Bg:SetVertexColor(br, bg, bb, 0.92)
			if selected then
				paintOutline(pill, ar, ag, ab, 0.45)
			else
				paintOutline(pill, Theme.Wash("border"))
			end
		end
	end
	return art
end

-- Lite Mode miniature: a calm curved dotted path leading to a glowing goal
-- point, with the gold compass dart angled cleanly along the way.
local LITE_PATH = {
	{ 0.12, 0.70 }, { 0.20, 0.65 }, { 0.28, 0.59 }, { 0.36, 0.53 },
	{ 0.45, 0.48 }, { 0.54, 0.46 }, { 0.63, 0.42 }, { 0.72, 0.37 },
	{ 0.80, 0.32 }, { 0.88, 0.26 },
}

local function buildLiteArt(stage)
	local art = CreateFrame("Frame", nil, stage)
	art:SetAllPoints(stage)
	art.Dots = {}
	for i = 1, #LITE_PATH do
		local d = W.Tex(art, "ARTWORK", "circle", nil, 0)
		if i == 1 then
			d:SetSize(7, 7)
		elseif i == #LITE_PATH then
			d:SetSize(10, 10)
		else
			d:SetSize(5, 5)
		end
		art.Dots[i] = d
	end
	art.GoalGlow = W.Tex(art, "BORDER", "glow", nil, 1)
	art.GoalGlow:SetSize(42, 42)
	art.DartGlow = W.Tex(art, "BORDER", "glow", nil, 1)
	art.DartGlow:SetSize(68, 68)
	art.Dart = W.Tex(art, "OVERLAY", "dart-gold")
	art.Dart:SetSize(32, 32)
	art.Dart:SetTexCoord(0, 1, 0, 1)
	art.Dart:SetRotation(rad(-32))
	art.Layout = function(w)
		for i, pt in ipairs(LITE_PATH) do
			local d = art.Dots[i]
			d:ClearAllPoints()
			d:SetPoint("CENTER", art, "TOPLEFT", floor(pt[1] * w + 0.5), -floor(pt[2] * STAGE_H + 0.5))
		end
		art.GoalGlow:ClearAllPoints()
		art.GoalGlow:SetPoint("CENTER", art.Dots[#LITE_PATH], "CENTER", 0, 0)
		art.Dart:ClearAllPoints()
		art.Dart:SetPoint("CENTER", art.Dots[5], "CENTER", 0, 1)
		art.DartGlow:ClearAllPoints()
		art.DartGlow:SetPoint("CENTER", art.Dart, "CENTER", 0, 0)
	end
	art.Paint = function(selected)
		local ar, ag, ab = Theme.Accent()
		local tr, tg, tb = Theme.Color("text")
		for i, d in ipairs(art.Dots) do
			if i == 1 then
				d:SetVertexColor(tr, tg, tb, selected and 0.9 or 0.65)
			elseif i == #LITE_PATH then
				d:SetVertexColor(ar, ag, ab, 1)
			else
				d:SetVertexColor(ar, ag, ab, selected and 0.85 or 0.5)
			end
		end
		art.GoalGlow:SetVertexColor(ar, ag, ab, selected and 0.45 or 0.2)
		art.DartGlow:SetVertexColor(ar, ag, ab, selected and 0.3 or 0.14)
	end
	return art
end

local function buildCard(parent, spec, index, opts, onPick)
	local c = CreateFrame("Button", nil, parent)
	c.psValue = spec.value
	c.psPick = spec.value
	c.psSpec = spec
	c.Bg = solid(c, "BACKGROUND", -7)
	c.Bg:SetAllPoints(c)
	c.Fill = solid(c, "BACKGROUND", -6)
	c.Fill:SetAllPoints(c)
	W.Hover(c)
	outline(c)

	-- 2px accent underline along the foot when selected (no side-stripe).
	c.Sel = solid(c, "OVERLAY", 2)
	c.Sel:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 0, 0)
	c.Sel:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", 0, 0)
	c.Sel:SetHeight(2)
	W.Color(c.Sel, "accent")

	-- Top night-sky miniature stage.
	local stage = CreateFrame("Frame", nil, c)
	stage:SetPoint("TOPLEFT", c, "TOPLEFT", 8, -8)
	stage:SetPoint("TOPRIGHT", c, "TOPRIGHT", -8, -8)
	stage:SetHeight(STAGE_H)
	if stage.SetClipsChildren then stage:SetClipsChildren(true) end
	stage.Ground = solid(stage, "BACKGROUND", -7)
	stage.Ground:SetAllPoints(stage)
	stage.Stars = stage:CreateTexture(nil, "BACKGROUND", nil, -6)
	stage.Stars:SetTexture(Theme.Media("band-stars"))
	stage.Stars:SetAllPoints(stage)
	outline(stage)
	stage.Art = spec.value == "lite" and buildLiteArt(stage) or buildFullArt(stage)
	if opts and opts.numbered then
		c.Key = W.Text(stage, "caption", "textMuted")
		c.Key:SetPoint("TOPRIGHT", stage, "TOPRIGHT", -7, -5)
		c.Key:SetText(tostring(index))
	end
	c.Stage = stage

	-- Radio ring + dot, Title, status/role Chip, Tagline.
	c.Ring = W.Tex(c, "ARTWORK", "skin-ring", nil, 0)
	c.Ring:SetSize(19, 19)
	c.Dot = W.Tex(c, "ARTWORK", "circle", "accent", 2)
	c.Dot:SetSize(7, 7)
	c.Dot:SetPoint("CENTER", c.Ring, "CENTER", 0, 0)
	c.Title = W.Text(c, "title", "text")
	c.Title:SetJustifyH("LEFT")
	c.Title:SetWordWrap(false)
	c.Title:SetText(spec.title)
	c.Chip = W.Chip(c)
	c.Tagline = para(c, "note", "textDim", 2)
	c.Tagline:SetText(spec.tagline)

	c.Rule = W.Divider(c)

	-- Feature list rows.
	c.Rows = {}
	for i, item in ipairs(spec.items) do
		local icon = W.Tex(c, "ARTWORK", item.on and "check" or "cross")
		icon:SetSize(ICON_SZ, ICON_SZ)
		local text = para(c, "small", item.on and "text" or "textMuted", 2)
		text:SetText(item.text)
		c.Rows[i] = { icon = icon, text = text, on = item.on }
	end

	c:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	c:SetScript("OnClick", ns.Hook("click Mode card", function(self, button)
		local want = button == "RightButton" and "full" or self.psValue
		onPick(want, button)
	end))
	return c
end

-- The title beside its chip, or, when the chip would cut it short, the title's whole width with the chip under it.
-- -> true when the chip goes under the title
local function fitTitle(c, width)
	local availW = max(40, width - (PAD + 14 + 8) - PAD)
	local chipW = c.Chip:IsShown() and (c.Chip:GetWidth() + 8) or 0
	local below = chipW > 0 and W.TextWidth(c.Title) + chipW > availW
	c.Title:SetWidth(below and availW or max(40, availW - chipW))
	return below
end

local function paintCard(c, selected)
	c.psSelected = selected
	local pr, pg, pb = Theme.Color("panel")
	c.Bg:SetVertexColor(pr, pg, pb, 1)
	c.Fill:SetVertexColor(Theme.Wash("selected"))
	c.Fill:SetShown(selected)
	c.Dot:SetShown(selected)
	c.Sel:SetShown(selected)

	local ar, ag, ab = Theme.Accent()
	if selected then
		paintOutline(c, ar, ag, ab, 1)
		c.Ring:SetVertexColor(ar, ag, ab)
	else
		paintOutline(c, Theme.Wash("border"))
		c.Ring:SetVertexColor(Theme.Color("textMuted"))
	end

	local sr, sg, sb = Theme.Color("scrim")
	c.Stage.Ground:SetVertexColor(sr, sg, sb, 1)
	local shR, shG, shB = Theme.Color("shade")
	paintOutline(c.Stage, shR, shG, shB, 0.65)
	local stR, stG, stB = Theme.Color("star")
	c.Stage.Stars:SetVertexColor(stR, stG, stB, selected and 0.6 or 0.38)
	c.Stage.Art.Paint(selected)

	W.Color(c.Title, selected and "text" or "textDim")
	W.Color(c.Tagline, selected and "textDim" or "textMuted")
	if rawget(c, "Key") then W.Color(c.Key, selected and "accent" or "textMuted") end
	if selected then
		W.SetChip(c.Chip, c.psSpec.badge, "accent")
	else
		W.SetChip(c.Chip, c.psSpec.badge, "textMuted")
	end
	local w = c:GetWidth() or 0
	if w > 0 then fitTitle(c, w) end

	local sucR, sucG, sucB = Theme.Color("success")
	local mutR, mutG, mutB = Theme.Color("textMuted")
	for _, row in ipairs(c.Rows) do
		if row.on then
			row.icon:SetVertexColor(sucR, sucG, sucB, selected and 1 or 0.72)
			W.Color(row.text, selected and "text" or "textDim")
		else
			row.icon:SetVertexColor(mutR, mutG, mutB, selected and 0.75 or 0.5)
			W.Color(row.text, "textMuted")
		end
	end
end

local function layoutCard(c, width)
	c:SetWidth(width)
	local stageW = max(80, width - 16)
	c.Stage.Stars:SetTexCoord(0.32, 0.32 + stageW / Theme.BAND_W, 0.2, 0.2 + STAGE_H / Theme.BAND_H)
	c.Stage.Art.Layout(stageW)

	local y = 8 + STAGE_H + 12
	local titleX = PAD + 14 + 8
	c.Ring:ClearAllPoints()
	c.Ring:SetPoint("CENTER", c, "TOPLEFT", PAD + 7, -(y + 9))
	c.Title:ClearAllPoints()
	c.Title:SetPoint("TOPLEFT", c, "TOPLEFT", titleX, -y)
	local below = fitTitle(c, width)
	y = y + max(18, floor(c.Title:GetStringHeight() + 0.5))
	c.Chip:ClearAllPoints()
	if below then
		c.Chip:SetPoint("TOPLEFT", c, "TOPLEFT", titleX, -(y + 4))
		y = y + 4 + W.CHIP_H
	else
		c.Chip:SetPoint("RIGHT", c, "TOPRIGHT", -PAD, -(8 + STAGE_H + 12 + 9))
	end
	y = y + 5

	c.Tagline:ClearAllPoints()
	c.Tagline:SetPoint("TOPLEFT", c, "TOPLEFT", PAD, -y)
	c.Tagline:SetWidth(max(40, width - PAD * 2))
	y = y + floor(c.Tagline:GetStringHeight() + 0.5) + 10

	c.Rule:ClearAllPoints()
	c.Rule:SetPoint("TOPLEFT", c, "TOPLEFT", PAD, -y)
	c.Rule:SetPoint("TOPRIGHT", c, "TOPRIGHT", -PAD, -y)
	y = y + 10

	local rowW = max(40, width - ITEM_X - PAD)
	for i, row in ipairs(c.Rows) do
		row.text:SetWidth(rowW)
		local lh = row.text:GetLineHeight() or 12
		local th = floor(row.text:GetStringHeight() + 0.5)
		row.icon:ClearAllPoints()
		row.icon:SetPoint("CENTER", c, "TOPLEFT", PAD + ICON_SZ / 2, -(y + lh / 2))
		row.text:ClearAllPoints()
		row.text:SetPoint("TOPLEFT", c, "TOPLEFT", ITEM_X, -y)
		y = y + max(ICON_SZ + 2, th) + (i < #c.Rows and ITEM_GAP or 0)
	end
	return y + PAD
end

-- Build a reusable two-card Mode picker inside `parent`.
-- opts:
--   onChange(mode)   called after ui.mode changes
--   note             optional function(mode) -> string shown under the cards
-- Returns a frame with :Layout(width) -> height and :Refresh().
function Mode.Create(parent, opts)
	opts = opts or {}
	local host = CreateFrame("Frame", nil, parent)
	host.Cards = {}

	local function onPick(want, button)
		local cur = ns.Mode and ns.Mode() or "full"
		if want ~= cur then
			ns.Set("ui.mode", want)
		end
		host:Refresh()
		if opts.onChange then opts.onChange(want, button) end
	end

	for i, spec in ipairs(Mode.SPECS) do
		host.Cards[i] = buildCard(host, spec, i, opts, onPick)
	end

	if opts.note then
		host.Note = para(host, "note", "textDim", 3)
		host.psNoteFn = opts.note
	end

	function host:Refresh()
		local cur = ns.Mode and ns.Mode() or "full"
		for _, c in ipairs(self.Cards) do
			paintCard(c, c.psValue == cur)
		end
		if self.psNoteFn and self.Note then
			local txt = self.psNoteFn(cur)
			self.Note:SetText(txt or "")
			self.Note:SetShown(txt ~= nil and txt ~= "")
		end
	end

	function host:Layout(width)
		self:SetWidth(width)
		self:Refresh()
		local stacked = width < STACK_BELOW
		local y = 0
		if stacked then
			for i, c in ipairs(self.Cards) do
				local h = layoutCard(c, width)
				c:ClearAllPoints()
				c:SetPoint("TOPLEFT", self, "TOPLEFT", 0, -y)
				c:SetHeight(h)
				y = y + h + (i < #self.Cards and CARD_GAP or 0)
			end
		else
			local cw = floor((width - CARD_GAP) / 2)
			local h1 = layoutCard(self.Cards[1], cw)
			local h2 = layoutCard(self.Cards[2], cw)
			local h = max(h1, h2)
			for i, c in ipairs(self.Cards) do
				c:ClearAllPoints()
				c:SetPoint("TOPLEFT", self, "TOPLEFT", (i - 1) * (cw + CARD_GAP), 0)
				c:SetHeight(h)
			end
			y = h
		end
		if self.psNoteFn and self.Note and self.Note:IsShown() then
			y = y + 12
			self.Note:ClearAllPoints()
			self.Note:SetPoint("TOPLEFT", self, "TOPLEFT", 0, -y)
			self.Note:SetWidth(width)
			y = y + floor(self.Note:GetStringHeight() + 0.5)
		end
		self:SetHeight(max(1, y))
		return y
	end

	W.Painter(host, function(self) self:Refresh() end)
	return host
end
