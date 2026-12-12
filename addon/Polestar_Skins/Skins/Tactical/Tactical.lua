-- Polestar_Skin_Tactical: "Tactical Expedition"
-- Chiseled dark gunmetal & angular carved-gold 9-slice frames, forged amber-gold
-- & brushed-steel 3-slice buttons, precision tactical compass reticle headers,
-- floating outer tabs, inline amber-gold progress meters on active kill/collect
-- goals, and a 5-segment tactical progress bar.
-- Preserves Polestar's native in-game Warcraft map and dungeon loading art.

local ADDON = "Polestar"
local Theme = Polestar and Polestar.Theme
if not (Theme and Theme.RegisterSkin and Theme.RegisterScheme and Theme.SkinBuilder and (Theme.API_VERSION or 0) >= 2) then return end

Theme.SkinBuilder("tactical", function()

local MEDIA = "Interface\\AddOns\\Polestar_Skins\\Skins\\Tactical\\Media\\"
local CHROME = MEDIA .. "Chrome\\"
local ICONS = MEDIA .. "Icons\\"
local WHITE = Theme.Media("white")

local min, max, floor, type, pairs, ipairs, tostring, tonumber, rawget =
	math.min, math.max, math.floor, type, pairs, ipairs, tostring, tonumber, rawget

local function check(what, ok, msg)
	if not ok then
		print(("|cffff8040%s|r: %s refused: %s"):format(ADDON, what, tostring(msg)))
	end
end

local function isTransparent()
	return Polestar and Polestar.Get and Polestar.Get("ui.style") == "transparent"
end

local function isAtlas()
	return Theme.LayoutId and Theme.LayoutId() == "atlas"
end

local function isBarsBottom()
	return Polestar and Polestar.Get and Polestar.Get("ui.growUp") and Polestar.Get("ui.barsBottom") and true or false
end

local function guideFrameInsets(frame)
	if not rawget(frame, "psGuideWindow") or frame.psBare or isTransparent() then
		return 0, 0, false, false
	end
	local strip = rawget(frame, "psStrip")
	if not (strip and strip.IsShown and strip:IsShown()) then
		return 0, 0, false, false
	end
	local sh = floor(((strip.GetHeight and strip:GetHeight()) or 0) + 0.5)
	if sh <= 1 then return 0, 0, false, false end
	local flip = isBarsBottom()
	return flip and 0 or sh, flip and sh or 0, true, flip
end

---------------------------------------------------------------------------
-- Color Scheme & Palette Tokens (Charcoal Gunmetal + Forged Amber-Gold)
---------------------------------------------------------------------------

local ok, msg = Theme.RegisterScheme("tactical", {
	api = 2,
	name = "Tactical Expedition",
	addon = ADDON,
	author = "Fitz",
	version = "0.1.0",
	desc = "Chiseled gunmetal & carved-gold frames, tactical reticle headers and inline goal meters.",
	tokens = {
		bg        = "#0d1015f8",
		panel     = "#131720fa",
		panelAlt  = "#1a202c",
		sidebar   = "#090b0f",
		footer    = "#0a0d12",
		sky       = "#1d2432",
		text      = "#f4f6fa",
		textDim   = "#c4cbd6",
		textMuted = "#8b94a4",
		ink       = "#ced6e3",
		star      = "#f5d78ccc",
		shade     = "#030406",
		scrim     = "#06080c",
		onAccent  = "#140e04",
		shadow    = "#020305cc",
		success   = "#5ae08a",
		warning   = "#f5bc42",
		danger    = "#f56c6c",
		quest     = "#ffdc78",
		npc       = "#8ac4ff",
		item      = "#cfaeff",
		place     = "#f5b280",
		object    = "#dce0e8",
		rare      = "#ff8547",
		dungeon   = "#b08cff",
	},
	accent = "#f0bc42",
	washes = {
		border    = 0.16,
		divider   = 0.12,
		hover     = 0.08,
		selected  = 0.11,
		progress  = 0.11,
		track     = 0.15,
		toggle    = 0.15,
		box       = 0.28,
		thumb     = 0.32,
		swatch    = 0.30,
		chip      = 0.09,
		watermark = 0.024,
		mover     = 0.08,
	},
})
check("scheme tactical", ok, msg)

---------------------------------------------------------------------------
-- Visual Primitives: Chiseled Gunmetal & Gold 9-Slice Frame, Reticle Header,
-- Forged Amber & Steel 3-Slice Buttons, Inline Row Meter, 5-Segment Gauge
---------------------------------------------------------------------------

local CORNER_TC = {
	TOPLEFT     = { 0, 1, 0, 1 },
	TOPRIGHT    = { 1, 0, 0, 1 },
	BOTTOMLEFT  = { 0, 1, 1, 0 },
	BOTTOMRIGHT = { 1, 0, 1, 0 },
}

local function setGrad(tex, top, bot, orient)
	if tex.SetGradient and CreateColor then
		if orient == "HORIZONTAL" then
			tex:SetGradient("HORIZONTAL",
				CreateColor(top[1], top[2], top[3], top[4] or 1),
				CreateColor(bot[1], bot[2], bot[3], bot[4] or 1))
		else
			tex:SetGradient("VERTICAL",
				CreateColor(bot[1], bot[2], bot[3], bot[4] or 1),
				CreateColor(top[1], top[2], top[3], top[4] or 1))
		end
	else
		tex:SetVertexColor(top[1], top[2], top[3], top[4] or 1)
	end
end

local function slateGrain(frame, own, alpha, topInset, botInset)
	local t = own.slate
	if not t then
		t = frame:CreateTexture(nil, "BACKGROUND", nil, -6)
		t:SetTexture(CHROME .. "slate-tile", "REPEAT", "REPEAT")
		if t.SetHorizTile then t:SetHorizTile(true) end
		if t.SetVertTile then t:SetVertTile(true) end
		own.slate = t
	end
	t:ClearAllPoints()
	t:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -(topInset or 0))
	t:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, botInset or 0)
	t:SetVertexColor(1, 1, 1, alpha or 0.28)
	t:Show()
end

local function windowBoard(frame, own, top, bot, topInset, botInset)
	if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
	local b = own.board
	if not b then
		b = frame:CreateTexture(nil, "BACKGROUND", nil, -7)
		b:SetTexture(WHITE)
		own.board = b
	end
	b:ClearAllPoints()
	b:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -(topInset or 0))
	b:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, botInset or 0)
	setGrad(b, top, bot)
	b:Show()
end

local function anchorShadow(frame, topInset, botInset)
	local s = rawget(frame, "psShadow")
	if not s then return end
	local out, drop = 18, 6
	s:ClearAllPoints()
	s:SetPoint("TOPLEFT", frame, "TOPLEFT", -out, out - drop - (topInset or 0))
	s:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", out, -out - drop + (botInset or 0))
	if (topInset or 0) > 0 or (botInset or 0) > 0 then
		s.psOut = nil
	end
end

-- Chiseled gunmetal & angular carved-gold 9-slice frame (exact 1:3.5 ratio).
local function tacticalFrame(frame, own, cornerSz, edgeThick, alpha, outset, topInset, botInset)
	local set = own.ornate
	if not set then
		local ov = CreateFrame("Frame", nil, frame)
		if ov.EnableMouse then ov:EnableMouse(false) end
		set = { overlay = ov, corners = {}, edges = {} }
		for corner, tc in pairs(CORNER_TC) do
			local c = ov:CreateTexture(nil, "OVERLAY", nil, 5)
			c:SetTexture(CHROME .. "corner")
			c:SetTexCoord(tc[1], tc[2], tc[3], tc[4])
			set.corners[corner] = c
		end
		local top = ov:CreateTexture(nil, "OVERLAY", nil, 4)
		top:SetTexture(CHROME .. "edge-h")
		local bot = ov:CreateTexture(nil, "OVERLAY", nil, 4)
		bot:SetTexture(CHROME .. "edge-h")
		bot:SetTexCoord(0, 1, 1, 0)
		local left = ov:CreateTexture(nil, "OVERLAY", nil, 4)
		left:SetTexture(CHROME .. "edge-v")
		local right = ov:CreateTexture(nil, "OVERLAY", nil, 4)
		right:SetTexture(CHROME .. "edge-v")
		right:SetTexCoord(1, 0, 0, 1)
		set.edges = { top = top, bot = bot, left = left, right = right }
		own.ornate = set
	end
	local ov = set.overlay
	ov:ClearAllPoints()
	ov:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -(topInset or 0))
	ov:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, botInset or 0)
	ov:SetFrameLevel((frame:GetFrameLevel() or 0) + 40)
	ov:Show()
	local o = outset or 2
	local cs = cornerSz or 21
	local et = edgeThick or 6
	local a = alpha or 1
	for corner, c in pairs(set.corners) do
		c:ClearAllPoints()
		local dx = corner:find("LEFT") and -o or o
		local dy = corner:find("TOP") and o or -o
		c:SetPoint(corner, ov, corner, dx, dy)
		c:SetSize(cs, cs)
		c:SetVertexColor(1, 1, 1, a)
		c:Show()
	end
	local span = cs - o
	local e = set.edges
	e.top:ClearAllPoints()
	e.top:SetPoint("TOPLEFT", ov, "TOPLEFT", span, o)
	e.top:SetPoint("TOPRIGHT", ov, "TOPRIGHT", -span, o)
	e.top:SetHeight(et)
	e.top:SetVertexColor(1, 1, 1, a)
	e.top:Show()

	e.bot:ClearAllPoints()
	e.bot:SetPoint("BOTTOMLEFT", ov, "BOTTOMLEFT", span, -o)
	e.bot:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT", -span, -o)
	e.bot:SetHeight(et)
	e.bot:SetVertexColor(1, 1, 1, a)
	e.bot:Show()

	e.left:ClearAllPoints()
	e.left:SetPoint("TOPLEFT", ov, "TOPLEFT", -o, -span)
	e.left:SetPoint("BOTTOMLEFT", ov, "BOTTOMLEFT", -o, span)
	e.left:SetWidth(et)
	e.left:SetVertexColor(1, 1, 1, a)
	e.left:Show()

	e.right:ClearAllPoints()
	e.right:SetPoint("TOPRIGHT", ov, "TOPRIGHT", o, -span)
	e.right:SetPoint("BOTTOMRIGHT", ov, "BOTTOMRIGHT", o, span)
	e.right:SetWidth(et)
	e.right:SetVertexColor(1, 1, 1, a)
	e.right:Show()
end

local function hideOpenRim(own)
	if own.openRim then
		for i = 1, 4 do own.openRim[i]:Hide() end
	end
end

local function hideTransHud(own)
	if own.transTicks then
		for _, tk in ipairs(own.transTicks) do tk:Hide() end
	end
end

local function showTransHud(frame, own)
	if not rawget(frame, "psGuideWindow") then return hideTransHud(own) end
	local ticks = own.transTicks
	if not ticks then
		ticks = {}
		for i = 1, 8 do
			local tk = frame:CreateTexture(nil, "OVERLAY", nil, 4)
			tk:SetTexture(WHITE)
			ticks[i] = tk
		end
		own.transTicks = ticks
	end
	local len, th = 10, max(1, Theme.Pixel(frame))
	local pts = {
		{ "TOPLEFT", 0, 0, len, th }, { "TOPLEFT", 0, 0, th, len },
		{ "TOPRIGHT", 0, 0, len, th }, { "TOPRIGHT", 0, 0, th, len },
		{ "BOTTOMLEFT", 0, 0, len, th }, { "BOTTOMLEFT", 0, 0, th, len },
		{ "BOTTOMRIGHT", 0, 0, len, th }, { "BOTTOMRIGHT", 0, 0, th, len },
	}
	for i, p in ipairs(pts) do
		local tk = ticks[i]
		tk:ClearAllPoints()
		tk:SetPoint(p[1], frame, p[1], p[2], p[3])
		tk:SetSize(p[4], p[5])
		tk:SetVertexColor(0.95, 0.76, 0.28, 0.80)
		tk:Show()
	end
end

local function hideChrome(own)
	if own.ornate then
		if own.ornate.overlay then own.ornate.overlay:Hide() end
		for _, c in pairs(own.ornate.corners) do c:Hide() end
		for _, e in pairs(own.ornate.edges) do e:Hide() end
	end
	if own.openRim then
		for i = 1, 4 do own.openRim[i]:Hide() end
	end
	if own.board then own.board:Hide() end
	if own.slate then own.slate:Hide() end
	if own.astro then own.astro:Hide() end
	if own.tabBg then own.tabBg:Hide() end
	if own.tabRimT then own.tabRimT:Hide() end
	if own.tabRimL then own.tabRimL:Hide() end
	if own.tabRimR then own.tabRimR:Hide() end
	hideTransHud(own)
end

local function reticleHeader(frame, own, alpha)
	local t = own.astro
	if not t then
		t = frame:CreateTexture(nil, "BACKGROUND", nil, -3)
		t:SetTexture(CHROME .. "overlay")
		own.astro = t
	end
	local fw = (frame.GetWidth and frame:GetWidth()) or 0
	local fh = (frame.GetHeight and frame:GetHeight()) or 0
	if fw < 360 or fh < 200 then
		t:Hide()
		return
	end
	local w = min(440, max(240, floor(fw * 0.46)))
	local h = min(floor(w * 0.5), floor(fh * 0.35))
	t:ClearAllPoints()
	t:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -2, -2)
	t:SetSize(w, h)
	t:SetVertexColor(1, 1, 1, alpha or 0.50)
	t:Show()
end

local function layoutPlate(frame, set)
	local h = (frame.GetHeight and frame:GetHeight()) or 0
	local w = (frame.GetWidth and frame:GetWidth()) or 0
	if h <= 0 then h = 28 end
	if w <= 0 then w = 88 end
	local cap = max(6, min(14, floor(h * 0.42), floor(w * 0.24)))
	set.l:SetWidth(cap)
	set.r:SetWidth(cap)
end

local function buttonPlate(frame, own, prefix, alpha)
	local set = own.plate
	if not set then
		set = {
			l = frame:CreateTexture(nil, "BACKGROUND", nil, -6),
			m = frame:CreateTexture(nil, "BACKGROUND", nil, -6),
			r = frame:CreateTexture(nil, "BACKGROUND", nil, -6),
		}
		set.l:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
		set.l:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 0, 0)
		set.r:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
		set.r:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
		set.m:SetPoint("TOPLEFT", set.l, "TOPRIGHT", 0, 0)
		set.m:SetPoint("BOTTOMRIGHT", set.r, "BOTTOMLEFT", 0, 0)
		own.plate = set
		if frame.HookScript then
			frame:HookScript("OnSizeChanged", function(self)
				if set.l:IsShown() then layoutPlate(self, set) end
			end)
		end
	end
	set.l:SetTexture(CHROME .. prefix .. "-l")
	set.m:SetTexture(CHROME .. prefix .. "-m")
	set.r:SetTexture(CHROME .. prefix .. "-r")
	layoutPlate(frame, set)

	local a = alpha or 1
	set.l:SetVertexColor(1, 1, 1, a); set.l:Show()
	set.m:SetVertexColor(1, 1, 1, a); set.m:Show()
	set.r:SetVertexColor(1, 1, 1, a); set.r:Show()
end

local function hidePlate(own)
	if own.plate then
		own.plate.l:Hide(); own.plate.m:Hide(); own.plate.r:Hide()
	end
end

local function paintWindow(frame, base, kit, isGuide, isToast)
	base(frame)
	local own = kit.store(frame)
	if frame.psBare then
		hideChrome(own)
		if isTransparent() and rawget(frame, "psGuideWindow") then showTransHud(frame, own) end
		return kit.bare(frame)
	end

	local alpha = frame.psBgAlpha or (Theme.GroundAlpha and Theme.GroundAlpha()) or 0.96
	local br, bg_c, bb = Theme.Color("bg")
	local top = { min(1, br + 0.018), min(1, bg_c + 0.018), min(1, bb + 0.020), alpha }
	local bot = { max(0, br - 0.014), max(0, bg_c - 0.014), max(0, bb - 0.016), alpha }
	if type(frame.psBgColor) == "table" then
		local c = frame.psBgColor
		top = { c[1], c[2], c[3], alpha }
		bot = { max(0, c[1] - 0.025), max(0, c[2] - 0.025), max(0, c[3] - 0.030), alpha }
	end

	local topInset, botInset = guideFrameInsets(frame)

	local footOf = rawget(frame, "psFootOf")
	if type(footOf) == "function" then
		hideChrome(own)
		hideOpenRim(own)
		kit.bare(frame)
		local side = footOf()
		if side == 1 or side == 2 then
			local flip = side == 1
			local active = rawget(frame, "psActive") and true or false
			local px = Theme.Pixel(frame)
			local tabBg = own.tabBg
			local rimOuter = own.tabRimT
			local rimSideA = own.tabRimL
			local rimSideB = own.tabRimR
			if not tabBg then
				tabBg = frame:CreateTexture(nil, "BACKGROUND", nil, -5)
				tabBg:SetTexture(WHITE); own.tabBg = tabBg
				rimOuter = frame:CreateTexture(nil, "BORDER", nil, 2)
				rimOuter:SetTexture(WHITE); own.tabRimT = rimOuter
				rimSideA = frame:CreateTexture(nil, "BORDER", nil, 2)
				rimSideA:SetTexture(WHITE); own.tabRimL = rimSideA
				rimSideB = frame:CreateTexture(nil, "BORDER", nil, 2)
				rimSideB:SetTexture(WHITE); own.tabRimR = rimSideB
			end
			tabBg:ClearAllPoints()
			tabBg:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
			tabBg:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
			rimOuter:ClearAllPoints()
			if flip then
				rimOuter:SetPoint("BOTTOMLEFT", tabBg, "BOTTOMLEFT", 0, 0)
				rimOuter:SetPoint("BOTTOMRIGHT", tabBg, "BOTTOMRIGHT", 0, 0)
			else
				rimOuter:SetPoint("TOPLEFT", tabBg, "TOPLEFT", 0, 0)
				rimOuter:SetPoint("TOPRIGHT", tabBg, "TOPRIGHT", 0, 0)
			end
			rimOuter:SetHeight(active and max(2, px * 2) or px)
			rimSideA:ClearAllPoints()
			rimSideA:SetPoint("TOPLEFT", tabBg, "TOPLEFT", 0, 0)
			rimSideA:SetPoint("BOTTOMLEFT", tabBg, "BOTTOMLEFT", 0, 0)
			rimSideA:SetWidth(px)
			rimSideB:ClearAllPoints()
			rimSideB:SetPoint("TOPRIGHT", tabBg, "TOPRIGHT", 0, 0)
			rimSideB:SetPoint("BOTTOMRIGHT", tabBg, "BOTTOMRIGHT", 0, 0)
			rimSideB:SetWidth(px)
			if active then
				setGrad(tabBg, { 0.25, 0.21, 0.13, 0.96 }, { 0.095, 0.112, 0.145, 0.98 })
				rimOuter:SetVertexColor(0.96, 0.77, 0.28, 1)
				rimSideA:SetVertexColor(0.84, 0.68, 0.30, 0.90)
				rimSideB:SetVertexColor(0.84, 0.68, 0.30, 0.90)
			else
				setGrad(tabBg, { 0.088, 0.102, 0.132, 0.88 }, { 0.056, 0.066, 0.088, 0.92 })
				rimOuter:SetVertexColor(0.58, 0.62, 0.70, 0.52)
				rimSideA:SetVertexColor(0.58, 0.62, 0.70, 0.42)
				rimSideB:SetVertexColor(0.58, 0.62, 0.70, 0.42)
			end
			tabBg:Show(); rimOuter:Show(); rimSideA:Show(); rimSideB:Show()
		end
		return
	end

	if own.openRim then
		for i = 1, 4 do own.openRim[i]:Hide() end
	end

	if rawget(frame, "psGuideWindow") then
		windowBoard(frame, own, top, bot, topInset, botInset)
		anchorShadow(frame, topInset, botInset)
	else
		if own.board then own.board:Hide() end
		kit.gradient(frame, top, bot)
	end

	slateGrain(frame, own, 0.28 * min(1, alpha), topInset, botInset)

	local fw = (frame.GetWidth and frame:GetWidth()) or 0
	local fh = (frame.GetHeight and frame:GetHeight()) or 0
	local isAtlasCard = (frame.psGuide and not rawget(frame, "psGuideWindow")) and true or false
	local shown = Theme.WindowBorder and Theme.WindowBorder()

	if shown ~= false and not frame.psNoBorder then
		kit.hideBorder(frame)
		if (fw > 0 and fw < 72) or (fh > 0 and fh < 26) then
			if own.ornate and own.ornate.overlay then own.ornate.overlay:Hide() end
			kit.border(frame, 0.78, 0.64, 0.30, 0.64 * min(1, alpha + 0.1))
		elseif isAtlasCard then
			-- Exact 1:3.5 ratio -> cs=14, et=4
			tacticalFrame(frame, own, 14, 4, 0.96 * min(1, alpha + 0.12), 2, 0, 0)
		elseif isToast then
			tacticalFrame(frame, own, 18, 5, 0.98 * min(1, alpha + 0.15), 2, 0, 0)
		elseif isGuide or frame.psGuide then
			tacticalFrame(frame, own, 21, 6, 1.0 * min(1, alpha + 0.15), 2, topInset, botInset)
		else
			tacticalFrame(frame, own, 28, 8, 1.0 * min(1, alpha + 0.15), 3, 0, 0)
		end
	else
		if own.ornate and own.ornate.overlay then own.ornate.overlay:Hide() end
	end

	if not isGuide and not isToast and not frame.psGuide and not frame.psLight and Theme.ShowsBand() then
		reticleHeader(frame, own, 0.50 * min(1, alpha))
	elseif own.astro then
		own.astro:Hide()
	end
end

---------------------------------------------------------------------------
-- Surface Painters
---------------------------------------------------------------------------

local PAINT = {
	window = function(frame, base, kit)
		paintWindow(frame, base, kit, frame.psGuide, frame.psLight)
	end,
	guide = function(frame, base, kit)
		paintWindow(frame, base, kit, true, false)
	end,
	toast = function(frame, base, kit)
		paintWindow(frame, base, kit, false, true)
	end,
	panel = function(frame, base, kit)
		base(frame)
		local own = kit.store(frame)
		if frame.psBare then
			hideChrome(own)
			return kit.bare(frame)
		end
		local r, g, b, a = Theme.Color(frame.psMenu and "menuBg" or "panel")
		kit.gradient(frame, { r + 0.015, g + 0.018, b + 0.022, a }, { r - 0.008, g - 0.008, b - 0.010, a })
		slateGrain(frame, own, 0.22)
		kit.border(frame, 0.62, 0.66, 0.74, frame.psMenu and 0.64 or 0.34)
	end,
	sidebar = function(frame, base, kit)
		base(frame)
		local own = kit.store(frame)
		local r, g, b, a = Theme.Color("sidebar")
		kit.gradient(frame, { r + 0.012, g + 0.014, b + 0.018, a }, { r, g, b, a })
		slateGrain(frame, own, 0.20)
		local line = own.sideRule
		if not line then
			line = frame:CreateTexture(nil, "BORDER", nil, 3)
			line:SetTexture(WHITE)
			own.sideRule = line
		end
		line:ClearAllPoints()
		line:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
		line:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
		line:SetWidth(Theme.Pixel(frame))
		line:SetVertexColor(0.76, 0.62, 0.28, 0.38)
		line:Show()
	end,
	inset = function(frame, base, kit)
		base(frame)
		local r, g, b = Theme.Color("bg")
		kit.fill(frame):SetVertexColor(max(0, r - 0.016), max(0, g - 0.016), max(0, b - 0.018), 0.76)
		kit.border(frame, 0.58, 0.62, 0.70, 0.28)
	end,
	button = function(frame, base, kit)
		base(frame)
		local own = kit.store(frame)
		if frame.psPrimary then
			if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
			if rawget(frame, "psTopHi") then frame.psTopHi:Hide() end
			kit.hideBorder(frame)
			buttonPlate(frame, own, "btn-primary", 1)
			kit.hoverWash(frame)
		elseif frame.psTextButton and not frame.psDanger then
			if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
			kit.hideBorder(frame)
			buttonPlate(frame, own, "btn-secondary", 0.98)
			kit.hoverWash(frame)
		elseif frame.psDanger then
			hidePlate(own)
			kit.gradient(frame, { 0.25, 0.08, 0.09, 0.92 }, { 0.14, 0.04, 0.05, 0.95 })
			kit.border(frame, 0.88, 0.36, 0.36, 0.65)
			kit.hoverWash(frame)
		else
			hidePlate(own)
			local r, g, b = Theme.Color("panel")
			kit.gradient(frame, { r + 0.018, g + 0.020, b + 0.025, 0.92 }, { r, g, b, 0.95 })
			kit.border(frame, 0.58, 0.62, 0.70, 0.30)
			kit.hoverWash(frame)
		end
	end,
	tile = function(frame, base, kit)
		base(frame)
		local own = kit.store(frame)
		hidePlate(own)
		local r, g, b = Theme.Color("panel")
		kit.gradient(frame, { min(1, r + 0.024), min(1, g + 0.024), min(1, b + 0.026), 0.94 }, { max(0, r - 0.010), max(0, g - 0.010), max(0, b - 0.010), 0.96 })
		kit.border(frame, 0.78, 0.64, 0.30, 0.46)
		kit.hoverWash(frame)
	end,
	dropdown = function(frame, base, kit)
		base(frame)
		local r, g, b = Theme.Color("panel")
		kit.gradient(frame, { min(1, r + 0.014), min(1, g + 0.014), min(1, b + 0.016), 0.96 }, { max(0, r - 0.012), max(0, g - 0.012), max(0, b - 0.012), 0.98 })
		kit.border(frame, 0.62, 0.66, 0.74, 0.44)
		kit.hoverWash(frame)
	end,
	editbox = function(frame, base, kit)
		base(frame)
		local r, g, b = Theme.Color("bg")
		kit.fill(frame):SetVertexColor(max(0, r - 0.018), max(0, g - 0.018), max(0, b - 0.018), 0.92)
		if frame.psFocused then
			kit.border(frame, 0.94, 0.74, 0.28, 0.88)
		else
			kit.border(frame, 0.58, 0.62, 0.70, 0.38)
		end
	end,
	checkbox = function(frame, base, kit)
		base(frame)
		local box = frame.psSkin and frame.psSkin.box
		if box then
			if frame.psOnWorld then
				kit.fill(box):SetVertexColor(0.03, 0.04, 0.06, 0.25)
				kit.border(box, 0.88, 0.72, 0.34, 0.74)
			else
				kit.fill(box):SetVertexColor(0.042, 0.050, 0.068, 0.92)
				kit.border(box, 0.78, 0.64, 0.30, 0.66)
			end
		end
	end,
	tab = function(frame, base, kit)
		base(frame)
		local own = kit.store(frame)
		hidePlate(own)
		if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
		kit.hideBorder(frame)
		local line = own.tabLine
		if not line then
			line = frame:CreateTexture(nil, "OVERLAY", nil, 2)
			line:SetTexture(WHITE)
			line:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 2, 0)
			line:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 0)
			line:SetHeight(2)
			own.tabLine = line
		end
		if frame.psSelected then
			line:SetVertexColor(0.95, 0.76, 0.28, 1)
			line:Show()
		else
			line:Hide()
		end
		kit.hoverWash(frame)
	end,
	close = function(frame, base, kit)
		base(frame)
		kit.hideBorder(frame)
		if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
		kit.hoverWash(frame)
	end,
}

---------------------------------------------------------------------------
-- Guide Window, Floating Outer Tabs, Inline Kill/Collect Meter & 5-Segment Gauge
---------------------------------------------------------------------------

local PAINTED_GOAL_ICONS = {
	kill    = ICONS .. "icon-kill",
	collect = ICONS .. "icon-collect",
	accept  = ICONS .. "icon-accept",
	turnin  = ICONS .. "icon-turnin",
	goto    = ICONS .. "icon-goto",
	dungeon = ICONS .. "icon-dungeon",
}

local function styleBanner(banner, trans)
	if not (banner and banner.IsShown and banner:IsShown()) then return end
	local bown = Theme.SkinKit.store(banner)
	if isAtlas() then
		if bown.craftBg then bown.craftBg:Hide() end
		if bown.craftBar then bown.craftBar:Hide() end
		if bown.craftTop then bown.craftTop:Hide() end
		return
	end
	if banner.Fill then banner.Fill:SetAlpha(0) end
	local bg, bar, top = bown.craftBg, bown.craftBar, bown.craftTop
	if not bg then
		bg = banner:CreateTexture(nil, "BACKGROUND", nil, -3); bg:SetTexture(WHITE)
		bg:SetPoint("TOPLEFT", banner, "TOPLEFT", 6, -3); bg:SetPoint("BOTTOMRIGHT", banner, "BOTTOMRIGHT", -6, 3); bown.craftBg = bg
		bar = banner:CreateTexture(nil, "ARTWORK", nil, 2); bar:SetTexture(WHITE)
		bar:SetPoint("TOPLEFT", bg, "TOPLEFT", 0, 0); bar:SetPoint("BOTTOMLEFT", bg, "BOTTOMLEFT", 0, 0); bar:SetWidth(2); bown.craftBar = bar
		top = banner:CreateTexture(nil, "BORDER", nil, 2); top:SetTexture(WHITE)
		top:SetPoint("TOPLEFT", bg, "TOPLEFT", 0, 0); top:SetPoint("TOPRIGHT", bg, "TOPRIGHT", 0, 0); top:SetHeight(1); bown.craftTop = top
	end
	if trans then
		setGrad(bg, { 0.046, 0.055, 0.072, 0.46 }, { 0.046, 0.055, 0.072, 0.16 }, "HORIZONTAL")
		bar:SetVertexColor(0.95, 0.76, 0.28, 0.90); top:Hide()
	else
		setGrad(bg, { 0.115, 0.132, 0.175, 0.92 }, { 0.062, 0.074, 0.098, 0.96 }, "HORIZONTAL")
		bar:SetVertexColor(0.95, 0.76, 0.28, 0.96)
		top:SetVertexColor(0.62, 0.66, 0.74, 0.46); top:Show()
	end
	bg:Show(); bar:Show()
	if banner.Rule then banner.Rule:SetVertexColor(0.62, 0.66, 0.74, trans and 0.28 or 0.40) end
end

local function styleHere(here, trans)
	if not here then return end
	local hown = Theme.SkinKit.store(here)
	if isAtlas() then
		if hown.craftBg then hown.craftBg:Hide() end
		if hown.craftBar then hown.craftBar:Hide() end
		if hown.craftTop then hown.craftTop:Hide() end
		if hown.craftBot then hown.craftBot:Hide() end
		if hown.craftRight then hown.craftRight:Hide() end
		return
	end
	local hb = here.Body or here
	if here.Panel then here.Panel:SetAlpha(0) end
	if here.Edge then here.Edge:SetAlpha(0) end
	local bg, bar, top, bot, rt = hown.craftBg, hown.craftBar, hown.craftTop, hown.craftBot, hown.craftRight
	if not bg then
		bg = hb:CreateTexture(nil, "BACKGROUND", nil, -3); bg:SetTexture(WHITE)
		bg:SetPoint("TOPLEFT", hb, "TOPLEFT", 6, -2); bg:SetPoint("BOTTOMRIGHT", hb, "BOTTOMRIGHT", -6, 2); hown.craftBg = bg
		bar = hb:CreateTexture(nil, "ARTWORK", nil, 3); bar:SetTexture(WHITE)
		bar:SetPoint("TOPLEFT", bg, "TOPLEFT", 0, 0); bar:SetPoint("BOTTOMLEFT", bg, "BOTTOMLEFT", 0, 0); bar:SetWidth(3); hown.craftBar = bar
		top = hb:CreateTexture(nil, "BORDER", nil, 2); top:SetTexture(WHITE)
		top:SetPoint("TOPLEFT", bg, "TOPLEFT", 0, 0); top:SetPoint("TOPRIGHT", bg, "TOPRIGHT", 0, 0); top:SetHeight(1); hown.craftTop = top
		bot = hb:CreateTexture(nil, "BORDER", nil, 2); bot:SetTexture(WHITE)
		bot:SetPoint("BOTTOMLEFT", bg, "BOTTOMLEFT", 0, 0); bot:SetPoint("BOTTOMRIGHT", bg, "BOTTOMRIGHT", 0, 0); bot:SetHeight(1); hown.craftBot = bot
		rt = hb:CreateTexture(nil, "BORDER", nil, 2); rt:SetTexture(WHITE)
		rt:SetPoint("TOPRIGHT", bg, "TOPRIGHT", 0, 0); rt:SetPoint("BOTTOMRIGHT", bg, "BOTTOMRIGHT", 0, 0); rt:SetWidth(1); hown.craftRight = rt
	end
	if trans then
		setGrad(bg, { 0.16, 0.14, 0.08, 0.44 }, { 0.046, 0.055, 0.072, 0.14 }, "HORIZONTAL")
		bar:SetVertexColor(0.96, 0.77, 0.28, 0.94); top:Hide(); bot:Hide(); rt:Hide()
	else
		setGrad(bg, { 0.20, 0.17, 0.10, 0.92 }, { 0.078, 0.092, 0.118, 0.96 }, "HORIZONTAL")
		bar:SetVertexColor(0.96, 0.77, 0.28, 1)
		top:SetVertexColor(0.84, 0.68, 0.30, 0.56); top:Show()
		bot:SetVertexColor(0.62, 0.66, 0.74, 0.36); bot:Show()
		rt:SetVertexColor(0.62, 0.66, 0.74, 0.36); rt:Show()
	end
	bg:Show(); bar:Show()
end

local function syncGuideWindow(parts)
	local F = parts and parts.window
	if not F then return end
	local kit = Theme.SkinKit
	local own = kit.store(F)
	local trans = isTransparent() or F.psBare
	local topInset, botInset, floating = guideFrameInsets(F)
	if not trans then
		hideTransHud(own)
		if own.board then
			own.board:ClearAllPoints()
			own.board:SetPoint("TOPLEFT", F, "TOPLEFT", 0, -topInset)
			own.board:SetPoint("BOTTOMRIGHT", F, "BOTTOMRIGHT", 0, botInset)
		end
		if own.slate then
			own.slate:ClearAllPoints()
			own.slate:SetPoint("TOPLEFT", F, "TOPLEFT", 0, -topInset)
			own.slate:SetPoint("BOTTOMRIGHT", F, "BOTTOMRIGHT", 0, botInset)
		end
		if own.ornate and own.ornate.overlay then
			own.ornate.overlay:ClearAllPoints()
			own.ornate.overlay:SetPoint("TOPLEFT", F, "TOPLEFT", 0, -topInset)
			own.ornate.overlay:SetPoint("BOTTOMRIGHT", F, "BOTTOMRIGHT", 0, botInset)
		end
		anchorShadow(F, topInset, botInset)
	else
		showTransHud(F, own)
	end
	if parts.strip and parts.strip.Rule and floating then
		parts.strip.Rule:Hide()
	end
	if parts.band then
		parts.band:SetAlpha(floating and 0 or 1)
	end
	if parts.tabEdge and parts.tabEdge.Add and parts.tabEdge.Add.Edges then
		for _, t in ipairs(parts.tabEdge.Add.Edges) do t:SetAlpha(0); t:Hide() end
	end
	-- Live Transparent toggle sync
	if parts.nav then
		local nown = kit.store(parts.nav)
		if nown.navBar then nown.navBar:SetShown(not trans and not isAtlas()) end
	end
	if parts.person then
		local pown = kit.store(parts.person)
		if pown.hdrRule then pown.hdrRule:SetShown(not trans and not isAtlas()) end
	end
	if parts.tip then
		local town = kit.store(parts.tip)
		if trans or isAtlas() then
			if town.tipBg then town.tipBg:Hide() end
			if town.tipRule then town.tipRule:Hide() end
		else
			if town.tipBg then town.tipBg:Show() end
			if town.tipRule then town.tipRule:Show() end
		end
	end
	if parts.banner then styleBanner(parts.banner, trans) end
	if parts.here then styleHere(parts.here, trans) end
	if type(parts.rows) == "table" then
		for _, r in ipairs(parts.rows) do
			local rown = kit.store(r)
			local active = r.psRowInfo and r.psRowInfo.current and not r.psRowInfo.done
			local hasMeter = rown.meterTrack and rown.meterTrack:IsShown()
			if rown.activeWash then rown.activeWash:SetShown(active and true or false) end
			if rown.activeTop then rown.activeTop:SetShown(active and not trans) end
			if rown.activeBot then rown.activeBot:SetShown(active and not trans and not hasMeter) end
			if rown.activeBar then rown.activeBar:SetShown(active and true or false) end
			if rown.meterTrack and hasMeter then
				rown.meterTrack:SetVertexColor(0.06, 0.08, 0.11, trans and 0.22 or 0.88)
			end
		end
	end
	if parts.line then
		local lown = kit.store(parts.line)
		if lown.groove then lown.groove:SetShown(not trans) end
	end
	if parts.journey and type(parts.journey.Rows) == "table" then
		for _, r in ipairs(parts.journey.Rows) do
			local rown = kit.store(r)
			if rown.legWash and trans then rown.legWash:Hide() end
		end
	end
end

local function updateRowMeterWidth(row, own)
	if not (own.meterTrack and own.meterFill and own.meterTrack:IsShown()) then return end
	local frac = own.meterFrac or 0
	local w = (row.GetWidth and row:GetWidth()) or 0
	local trackW = max(24, w - 7)
	own.meterFill:SetWidth(max(1, floor(trackW * min(1, max(0, frac)) + 0.5)))
	own.meterFill:SetShown(frac > 0)
end

local HOOKS = {
	guideTitle = function(nav, parts)
		local kit = Theme.SkinKit
		local own = kit.store(nav)
		local clean = isTransparent() or isAtlas()
		if clean then
			if own.navBar then own.navBar:Hide() end
			if isAtlas() and parts.rule then
				parts.rule:SetVertexColor(0.68, 0.72, 0.80, 0.26)
			end
			return
		end
		if parts.rule then
			parts.rule:SetVertexColor(0.76, 0.62, 0.28, 0.42)
			parts.rule:Show()
		end
		local bg = own.navBar
		if not bg then
			bg = nav:CreateTexture(nil, "BACKGROUND", nil, -4)
			bg:SetTexture(WHITE)
			bg:SetPoint("TOPLEFT", nav, "TOPLEFT", 2, 0)
			bg:SetPoint("BOTTOMRIGHT", nav, "BOTTOMRIGHT", -2, 0)
			own.navBar = bg
		end
		local r, g, b = Theme.Color("panel")
		setGrad(bg, { min(1, r + 0.020), min(1, g + 0.020), min(1, b + 0.022), 0.86 }, { max(0, r - 0.012), max(0, g - 0.012), max(0, b - 0.012), 0.90 })
		bg:Show()
	end,

	guideTab = function(button, parts, active)
		local kit = Theme.SkinKit
		local own = kit.store(button)
		local style = parts and parts.style
		if isTransparent() then
			if own.tabBg then own.tabBg:Hide() end
			if own.tabRimT then own.tabRimT:Hide() end
			if own.tabRimL then own.tabRimL:Hide() end
			if own.tabRimR then own.tabRimR:Hide() end
			if own.iconTabGlow then own.iconTabGlow:Hide() end
			if parts and parts.bar and active then
				parts.bar:SetVertexColor(0.96, 0.78, 0.30, 1)
				parts.bar:Show()
			end
			return
		end

		if own.iconTabGlow then own.iconTabGlow:Hide() end
		if parts and parts.selected then parts.selected:Hide() end
		if parts and parts.bar then parts.bar:Hide() end

		local tabBg = own.tabBg
		local rimOuter = own.tabRimT
		local rimSideA = own.tabRimL
		local rimSideB = own.tabRimR
		if not tabBg then
			tabBg = button:CreateTexture(nil, "BACKGROUND", nil, -5)
			tabBg:SetTexture(WHITE)
			own.tabBg = tabBg

			rimOuter = button:CreateTexture(nil, "BORDER", nil, 2)
			rimOuter:SetTexture(WHITE)
			own.tabRimT = rimOuter

			rimSideA = button:CreateTexture(nil, "BORDER", nil, 2)
			rimSideA:SetTexture(WHITE)
			own.tabRimL = rimSideA

			rimSideB = button:CreateTexture(nil, "BORDER", nil, 2)
			rimSideB:SetTexture(WHITE)
			own.tabRimR = rimSideB
		end

		local px = Theme.Pixel(button)
		if style == "strip" then
			local recess = active and 0 or 3
			tabBg:ClearAllPoints()
			tabBg:SetPoint("TOPLEFT", button, "TOPLEFT", recess, -1)
			tabBg:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", 1, 1)

			rimOuter:ClearAllPoints()
			rimOuter:SetPoint("TOPLEFT", tabBg, "TOPLEFT", 0, 0)
			rimOuter:SetPoint("BOTTOMLEFT", tabBg, "BOTTOMLEFT", 0, 0)
			rimOuter:SetWidth(active and max(2, px * 2) or px)

			rimSideA:ClearAllPoints()
			rimSideA:SetPoint("TOPLEFT", tabBg, "TOPLEFT", 0, 0)
			rimSideA:SetPoint("TOPRIGHT", tabBg, "TOPRIGHT", 0, 0)
			rimSideA:SetHeight(px)

			rimSideB:ClearAllPoints()
			rimSideB:SetPoint("BOTTOMLEFT", tabBg, "BOTTOMLEFT", 0, 0)
			rimSideB:SetPoint("BOTTOMRIGHT", tabBg, "BOTTOMRIGHT", 0, 0)
			rimSideB:SetHeight(px)

			if active then
				setGrad(tabBg, { 0.25, 0.21, 0.13, 0.96 }, { 0.095, 0.112, 0.145, 0.98 }, "HORIZONTAL")
				rimOuter:SetVertexColor(0.96, 0.77, 0.28, 1)
				rimSideA:SetVertexColor(0.84, 0.68, 0.30, 0.90)
				rimSideB:SetVertexColor(0.84, 0.68, 0.30, 0.90)
			else
				setGrad(tabBg, { 0.088, 0.102, 0.132, 0.88 }, { 0.056, 0.066, 0.088, 0.92 }, "HORIZONTAL")
				rimOuter:SetVertexColor(0.58, 0.62, 0.70, 0.52)
				rimSideA:SetVertexColor(0.58, 0.62, 0.70, 0.42)
				rimSideB:SetVertexColor(0.58, 0.62, 0.70, 0.42)
			end
		else
			local flip = isBarsBottom()
			local bh = (button.GetHeight and button:GetHeight()) or 28
			local isEdge = style == "edge"
			local padX = isEdge and 0 or 2
			local recess = (active or isEdge) and 0 or (bh <= 20 and 2 or 3)
			local topY = flip and 0 or -recess
			local botY = flip and recess or 0

			tabBg:ClearAllPoints()
			tabBg:SetPoint("TOPLEFT", button, "TOPLEFT", padX, topY)
			tabBg:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -padX, botY)

			rimOuter:ClearAllPoints()
			if flip then
				rimOuter:SetPoint("BOTTOMLEFT", tabBg, "BOTTOMLEFT", 0, 0)
				rimOuter:SetPoint("BOTTOMRIGHT", tabBg, "BOTTOMRIGHT", 0, 0)
			else
				rimOuter:SetPoint("TOPLEFT", tabBg, "TOPLEFT", 0, 0)
				rimOuter:SetPoint("TOPRIGHT", tabBg, "TOPRIGHT", 0, 0)
			end
			rimOuter:SetHeight(active and max(2, px * 2) or px)

			rimSideA:ClearAllPoints()
			rimSideA:SetPoint("TOPLEFT", tabBg, "TOPLEFT", 0, 0)
			rimSideA:SetPoint("BOTTOMLEFT", tabBg, "BOTTOMLEFT", 0, 0)
			rimSideA:SetWidth(px)

			rimSideB:ClearAllPoints()
			rimSideB:SetPoint("TOPRIGHT", tabBg, "TOPRIGHT", 0, 0)
			rimSideB:SetPoint("BOTTOMRIGHT", tabBg, "BOTTOMRIGHT", 0, 0)
			rimSideB:SetWidth(px)

			if active then
				setGrad(tabBg, { 0.25, 0.21, 0.13, 0.96 }, { 0.095, 0.112, 0.145, 0.98 })
				rimOuter:SetVertexColor(0.96, 0.77, 0.28, 1)
				rimSideA:SetVertexColor(0.84, 0.68, 0.30, 0.90)
				rimSideB:SetVertexColor(0.84, 0.68, 0.30, 0.90)
			else
				setGrad(tabBg, { 0.088, 0.102, 0.132, 0.88 }, { 0.056, 0.066, 0.088, 0.92 })
				rimOuter:SetVertexColor(0.58, 0.62, 0.70, 0.52)
				rimSideA:SetVertexColor(0.58, 0.62, 0.70, 0.42)
				rimSideB:SetVertexColor(0.58, 0.62, 0.70, 0.42)
			end
		end
		tabBg:Show(); rimOuter:Show(); rimSideA:Show(); rimSideB:Show()
	end,

	guideLayout = function(parts)
		syncGuideWindow(parts)
	end,

	guideHere = function(here)
		styleHere(here, isTransparent())
	end,

	guideRender = function(view, parts)
		if not parts then return end
		local kit = Theme.SkinKit
		syncGuideWindow(parts)

		if (isTransparent() or isAtlas()) and parts.nav then
			local nown = kit.store(parts.nav)
			if nown.navBar then nown.navBar:Hide() end
		end

		if parts.person then
			local pown = kit.store(parts.person)
			if isTransparent() or isAtlas() or not view then
				if pown.hdrRule then pown.hdrRule:Hide() end
			else
				local rule = pown.hdrRule
				if not rule then
					rule = parts.person:CreateTexture(nil, "ARTWORK", nil, 1)
					rule:SetTexture(WHITE)
					rule:SetPoint("BOTTOMLEFT", parts.person, "BOTTOMLEFT", 8, 0)
					rule:SetPoint("BOTTOMRIGHT", parts.person, "BOTTOMRIGHT", -8, 0)
					rule:SetHeight(1)
					pown.hdrRule = rule
				end
				rule:SetVertexColor(0.76, 0.62, 0.28, 0.36)
				rule:Show()
			end
			if parts.person.Icon and not isAtlas() then
				parts.person.Icon:SetTexture(ICONS .. "icon-goto")
				parts.person.Icon:SetVertexColor(1, 1, 1, 1)
				parts.person.Icon:SetSize(18, 18)
			end
		end

		if parts.tip then
			local town = kit.store(parts.tip)
			if isTransparent() or isAtlas() then
				if town.tipBg then town.tipBg:Hide() end
				if town.tipRule then town.tipRule:Hide() end
				kit.hideBorder(parts.tip)
			else
				local tb = town.tipBg
				local tr = town.tipRule
				if not tb then
					tb = parts.tip:CreateTexture(nil, "BACKGROUND", nil, -5)
					tb:SetTexture(WHITE)
					tb:SetPoint("TOPLEFT", parts.tip, "TOPLEFT", 8, -2)
					tb:SetPoint("BOTTOMRIGHT", parts.tip, "BOTTOMRIGHT", -8, 2)
					town.tipBg = tb

					tr = parts.tip:CreateTexture(nil, "ARTWORK", nil, 1)
					tr:SetTexture(WHITE)
					tr:SetPoint("TOPLEFT", tb, "TOPLEFT", 0, 0)
					tr:SetPoint("BOTTOMLEFT", tb, "BOTTOMLEFT", 0, 0)
					tr:SetWidth(2)
					town.tipRule = tr
				end
				local br, bg_c, bb = Theme.Color("bg")
				tb:SetVertexColor(max(0, br - 0.014), max(0, bg_c - 0.014), max(0, bb - 0.016), 0.84)
				tr:SetVertexColor(0.92, 0.74, 0.28, 0.68)
				tb:Show()
				tr:Show()
			end
		end
	end,

	guidePerson = function(person, width, height)
		if isAtlas() then return nil end
		if person.Icon then
			person.Icon:SetTexture(ICONS .. "icon-goto")
			person.Icon:SetVertexColor(1, 1, 1, 1)
			person.Icon:SetSize(18, 18)
		end
		return nil
	end,

	guideRow = function(row, goal, info)
		local kit = Theme.SkinKit
		local own = kit.store(row)

		if row.Icon then
			if info.done then
				row.Icon:SetTexture(ICONS .. "icon-check")
				row.Icon:SetVertexColor(1, 1, 1, 0.88)
				row.Icon:SetSize(15, 15)
			elseif goal and PAINTED_GOAL_ICONS[goal.t] then
				row.Icon:SetTexture(PAINTED_GOAL_ICONS[goal.t])
				row.Icon:SetVertexColor(1, 1, 1, info.skipped and 0.45 or 1)
				row.Icon:SetSize(16, 16)
			end
		end

		-- Active current goal: high-contrast tactical gunmetal-amber highlight + left pillar
		local wash = own.activeWash
		local bar = own.activeBar
		local topLine = own.activeTop
		local botLine = own.activeBot
		if info.current and not info.done then
			if not wash then
				wash = row:CreateTexture(nil, "BACKGROUND", nil, -3)
				wash:SetTexture(WHITE)
				wash:SetPoint("TOPLEFT", row, "TOPLEFT", 2, -1)
				wash:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -2, 1)
				own.activeWash = wash

				bar = row:CreateTexture(nil, "ARTWORK", nil, 2)
				bar:SetTexture(WHITE)
				bar:SetPoint("TOPLEFT", row, "TOPLEFT", 2, -1)
				bar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 2, 1)
				bar:SetWidth(3)
				own.activeBar = bar

				topLine = row:CreateTexture(nil, "BORDER", nil, 2)
				topLine:SetTexture(WHITE)
				topLine:SetPoint("TOPLEFT", row, "TOPLEFT", 2, -1)
				topLine:SetPoint("TOPRIGHT", row, "TOPRIGHT", -2, -1)
				topLine:SetHeight(1)
				own.activeTop = topLine

				botLine = row:CreateTexture(nil, "BORDER", nil, 2)
				botLine:SetTexture(WHITE)
				botLine:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 2, 1)
				botLine:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -2, 1)
				botLine:SetHeight(1)
				own.activeBot = botLine
			end
			local trans = isTransparent()
			if trans then
				setGrad(wash, { 0.48, 0.36, 0.12, 0.22 }, { 0.06, 0.08, 0.11, 0.06 }, "HORIZONTAL")
			else
				setGrad(wash, { 0.48, 0.36, 0.12, 0.30 }, { 0.14, 0.16, 0.22, 0.08 }, "HORIZONTAL")
			end
			bar:SetVertexColor(0.96, 0.77, 0.28, 1)
			topLine:SetVertexColor(0.84, 0.68, 0.30, 0.40)
			botLine:SetVertexColor(0.84, 0.68, 0.30, 0.26)
			bar:Show()
			wash:Show()
			topLine:SetShown(not trans)
			botLine:SetShown(not trans)
		else
			if wash then wash:Hide() end
			if bar then bar:Hide() end
			if topLine then topLine:Hide() end
			if botLine then botLine:Hide() end
		end

		-- Signature Tactical Feature: inline amber-gold progress meter along the
		-- bottom edge of active kill/collect rows (works in both Standard & Atlas!)
		local cur, mx
		if info.current and not info.done and not (row.psBar and row.psBar.IsShown and row.psBar:IsShown()) then
			if goal and type(goal.progress) == "table" and goal.progress.max and goal.progress.max > 0 then
				cur, mx = goal.progress.cur or 0, goal.progress.max
			elseif goal and type(goal.have) == "number" and type(goal.need) == "number" and goal.need > 0 then
				cur, mx = goal.have, goal.need
			else
				local src = type(row.psCountText) == "string" and row.psCountText
					or (row.Text and row.Text.GetText and row.Text:GetText())
				if type(src) == "string" then
					local clean = src:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
					local a, b = clean:match("(%d+)%s*/%s*(%d+)")
					if a and b and tonumber(b) > 0 then
						cur, mx = tonumber(a), tonumber(b)
					end
				end
			end
		end

		if cur and mx and mx > 0 then
			if botLine then botLine:Hide() end
			if not own.meterTrack then
				local tr = row:CreateTexture(nil, "ARTWORK", nil, 2)
				tr:SetTexture(WHITE)
				tr:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 5, 1)
				tr:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -2, 1)
				tr:SetHeight(2)
				own.meterTrack = tr

				local fl = row:CreateTexture(nil, "ARTWORK", nil, 3)
				fl:SetTexture(CHROME .. "bar-fill")
				fl:SetPoint("TOPLEFT", tr, "TOPLEFT", 0, 0)
				fl:SetPoint("BOTTOMLEFT", tr, "BOTTOMLEFT", 0, 0)
				own.meterFill = fl

				if row.HookScript then
					row:HookScript("OnSizeChanged", function(self)
						updateRowMeterWidth(self, own)
					end)
				end
			end
			own.meterFrac = min(1, max(0, cur / mx))
			own.meterTrack:SetVertexColor(0.06, 0.08, 0.11, isTransparent() and 0.22 or 0.88)
			own.meterTrack:Show()
			own.meterFill:SetVertexColor(1, 1, 1, 1)
			updateRowMeterWidth(row, own)
		else
			if own.meterTrack then own.meterTrack:Hide() end
			if own.meterFill then own.meterFill:Hide() end
		end
	end,

	guideProgress = function(foot, frac)
		local line = foot and foot.Line
		if not line then return end
		local kit = Theme.SkinKit
		local own = kit.store(line)
		local rim = own.groove
		if not rim then
			rim = line:CreateTexture(nil, "BACKGROUND", nil, -6)
			rim:SetTexture(WHITE)
			rim:SetPoint("TOPLEFT", line, "TOPLEFT", -1, 1)
			rim:SetPoint("BOTTOMRIGHT", line, "BOTTOMRIGHT", 1, -1)
			own.groove = rim
		end
		rim:SetVertexColor(0.62, 0.66, 0.74, 0.44)
		rim:SetShown(not isTransparent())
		if line.Fill then
			line.Fill:SetTexture(CHROME .. "bar-fill")
			line.Fill:SetVertexColor(1, 1, 1, 1)
		end

		-- Signature Tactical Feature: 5-segment tactical progress bar (4 crisp dark-iron dividers)
		local segs = own.segments
		if not segs then
			segs = {}
			for i = 1, 4 do
				local t = line:CreateTexture(nil, "OVERLAY", nil, 4)
				t:SetTexture(WHITE)
				t:SetWidth(2)
				segs[i] = t
			end
			own.segments = segs
		end
		local w = (line.GetWidth and line:GetWidth()) or 0
		if w >= 50 then
			for i = 1, 4 do
				local t = segs[i]
				local x = floor(w * (i / 5) + 0.5)
				t:ClearAllPoints()
				t:SetPoint("TOPLEFT", line, "TOPLEFT", x - 1, 0)
				t:SetPoint("BOTTOMLEFT", line, "BOTTOMLEFT", x - 1, 0)
				t:SetVertexColor(0.05, 0.06, 0.08, 0.92)
				t:Show()
			end
		else
			for i = 1, 4 do segs[i]:Hide() end
		end
	end,

	guideJourney = function(journey)
		if not (journey and type(journey.Rows) == "table") then return end
		local kit = Theme.SkinKit
		for _, r in ipairs(journey.Rows) do
			local rown = kit.store(r)
			local isActive = r.Bar and r.Bar.IsShown and r.Bar:IsShown()
			if isActive and not isTransparent() then
				local wash = rown.legWash
				if not wash then
					wash = r:CreateTexture(nil, "BACKGROUND", nil, -3)
					wash:SetTexture(WHITE)
					wash:SetPoint("TOPLEFT", r, "TOPLEFT", 2, -1)
					wash:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", -2, 1)
					rown.legWash = wash
				end
				setGrad(wash, { 0.48, 0.36, 0.12, 0.26 }, { 0.14, 0.16, 0.22, 0.05 }, "HORIZONTAL")
				wash:Show()
				if r.Bar then r.Bar:SetVertexColor(0.96, 0.77, 0.28, 1) end
			elseif rown.legWash then
				rown.legWash:Hide()
			end
		end
	end,

	toast = function(frame, kind, parts)
		local kit = Theme.SkinKit
		local own = kit.store(frame)
		if kind == "rare" then
			local glow = own.rareGlow
			if not glow then
				glow = frame:CreateTexture(nil, "BACKGROUND", nil, -4)
				glow:SetTexture(WHITE)
				glow:SetPoint("TOPLEFT", frame, "TOPLEFT", 2, -2)
				glow:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -2, -2)
				glow:SetHeight(48)
				own.rareGlow = glow
			end
			setGrad(glow, { 0.42, 0.24, 0.10, 0.28 }, { 0.07, 0.08, 0.11, 0 }, "VERTICAL")
			glow:Show()
			if frame.Ring and frame.Head then
				local dragon = own.rareDragon
				if not dragon then
					dragon = frame.Head:CreateTexture(nil, "OVERLAY", nil, 3)
					dragon:SetTexture(CHROME .. "rare-dragon")
					dragon:SetSize(40, 40)
					dragon:SetPoint("CENTER", frame.Ring, "CENTER", 0, 0)
					own.rareDragon = dragon
				end
				local facts = frame.Facts and frame.Facts.GetText and frame.Facts:GetText() or ""
				local isRareMob = facts:lower():find("rare", 1, true) ~= nil
				if isRareMob then
					frame.Ring:SetAlpha(0)
					if frame.Glyph then frame.Glyph:SetAlpha(0) end
					dragon:SetVertexColor(1, 1, 1, 1)
					dragon:Show()
				else
					frame.Ring:SetAlpha(1)
					if frame.Glyph then frame.Glyph:SetAlpha(1) end
					dragon:Hide()
				end
			end
		end
	end,

	actionButton = function(button, kind, parts, hover)
		local kit = Theme.SkinKit
		local own = kit.store(button)
		if kind == "targetRow" then
			if parts and parts.ground then
				parts.ground:SetVertexColor(0.078, 0.092, 0.118, 0.94)
			end
			kit.border(button, hover and 0.96 or 0.62, hover and 0.77 or 0.66, hover and 0.28 or 0.74, hover and 0.92 or 0.50)
		elseif kind == "targetMark" then
			if parts and parts.icon then
				parts.icon:SetTexture(CHROME .. "emblem-compass")
				parts.icon:SetVertexColor(1, 1, 1, 1)
			end
			kit.border(button, 0.92, 0.74, 0.28, 0.84)
		elseif kind == "launcher" then
			if parts and parts.icon then
				parts.icon:SetTexture(CHROME .. "emblem-compass")
				parts.icon:SetVertexColor(1, 1, 1, 1)
			end
		end
		if own then own.active = true end
	end,
}

---------------------------------------------------------------------------
-- Register the Tactical Expedition Skin
---------------------------------------------------------------------------

ok, msg = Theme.RegisterSkin("tactical", {
	api = 2,
	name = "Tactical Expedition",
	addon = ADDON,
	author = "Fitz",
	version = "0.1.0",
	desc = "Chiseled gunmetal & carved-gold frames, tactical reticle headers and inline goal meters.",
	base = "polestar",
	scheme = "tactical",
	font = "inter",
	textShadow = { 1, -1, 0.9 },
	shadow = { size = 18, drop = 6, alpha = 0.74 },
	tokens = {
		title        = "#f6f8fc",
		windowBorder = "#9ca4b499",
		accent       = "#f0bc42",
		accent2      = "#8ac4ff",
		icon         = "#b5b09a",
		iconHover    = "#ffd875",
		navRest      = "#cfd3d8",
		tabRest      = "#a3a9b3",
		buttonText   = "#eff2f7",
		glow         = "#f7cc5e",
		pinRing      = "#f0bc42",
		pinFill      = "#f0bc42",
		pane         = "#12151c00",
		menuBg       = "#131720fa",
		divider      = "#8d96a834",
		separator    = "#8d96a83e",
		rowLine      = "#8d96a820",
		accentLine   = "#f0bc4266",
		chipAccent   = "#f0bc422b",
		padSelect    = "#f0bc4226",
	},
	media = {
		medallion = CHROME .. "emblem-compass",
		arrow3d = CHROME .. "arrow3d",
		arrow3dSpec = CHROME .. "arrow3d-spec",
		arrowParticle = CHROME .. "arrow-particle",
	},
	arrowFx = "twinkle_add",
	paint = PAINT,
	hooks = HOOKS,
})
check("skin tactical", ok, msg)

end)
