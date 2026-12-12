-- Polestar_Skin_Celestial: "Celestial Warcraft Craft"
-- Midnight obsidian slate, forged dark-iron & antiqued brushed-brass ornate
-- 9-slice frames, celestial astrolabe headers, sculpted 3-slice gold & slate
-- buttons, and hand-painted Warcraft RPG icons. Preserves Polestar's native
-- in-game Warcraft zone maps and dungeon loading screen art everywhere.

local ADDON = "Polestar"
local Theme = Polestar and Polestar.Theme
if not (Theme and Theme.RegisterSkin and Theme.RegisterScheme and Theme.SkinBuilder and (Theme.API_VERSION or 0) >= 2) then return end

Theme.SkinBuilder("celestial", function()

local MEDIA = "Interface\\AddOns\\Polestar_Skins\\Skins\\Celestial\\Media\\"
local CHROME = MEDIA .. "Chrome\\"
local ICONS = MEDIA .. "Icons\\"
local WHITE = Theme.Media("white")

local min, max, floor, type, pairs, ipairs, tostring, rawget = math.min, math.max, math.floor, type, pairs, ipairs, tostring, rawget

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

-- Returns topInset, botInset, floating, flip when the Guide Window's horizontal
-- tab strip is shown so the ornate frame & background drop underneath the tabs
-- and the tabs float cleanly outside on top of the border.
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
-- Color Scheme & Palette Tokens (Midnight Obsidian + Brushed Brass)
---------------------------------------------------------------------------

local ok, msg = Theme.RegisterScheme("celestial", {
	api = 2,
	name = "Celestial",
	addon = ADDON,
	author = "Fitz",
	version = "0.3.0",
	desc = "Deep midnight obsidian, forged brushed-brass frames and painted Warcraft icons.",
	tokens = {
		bg        = "#0d121ff8",
		panel     = "#111829fa",
		panelAlt  = "#172034",
		sidebar   = "#090d17",
		footer    = "#0a0f1b",
		sky       = "#1b2747",
		text      = "#f6f2e8",
		textDim   = "#c9c6bc",
		textMuted = "#9498a8",
		ink       = "#cfd9f2",
		star      = "#f2dfa8cc",
		shade     = "#03050a",
		scrim     = "#060912",
		onAccent  = "#140f06",
		shadow    = "#020307cc",
		success   = "#5ce08b",
		warning   = "#f5bc4c",
		danger    = "#f56e6e",
		quest     = "#ffd978",
		npc       = "#8fc6ff",
		item      = "#cfaeff",
		place     = "#f5b284",
		object    = "#e0cfa8",
		rare      = "#ff8547",
		dungeon   = "#b08cff",
	},
	accent = "#e5b858",
	washes = {
		border    = 0.16,
		divider   = 0.12,
		hover     = 0.08,
		selected  = 0.11,
		progress  = 0.10,
		track     = 0.14,
		toggle    = 0.15,
		box       = 0.28,
		thumb     = 0.32,
		swatch    = 0.30,
		chip      = 0.09,
		watermark = 0.025,
		mover     = 0.08,
	},
})
check("scheme celestial", ok, msg)

---------------------------------------------------------------------------
-- Visual Primitives: 9-Slice Ornate Frame, Docked Open-Edge Trim, Slate Grain,
-- Celestial Astrolabe Overlay, and 3-Slice Sculpted Buttons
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

-- Subtle midnight stone/vellum grain over window & panel bodies.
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
	t:SetVertexColor(1, 1, 1, alpha or 0.34)
	t:Show()
end

-- Own window gradient board (leaves frame.psSkin.bg untouched for clean skin switching
-- and supports inset top/bottom when floating outer tabs sit above the ornate border).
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

-- Ornate dark-iron & antiqued brushed-brass 9-slice border drawn on a
-- non-interactive child overlay frame above child panes so sidebar/detail/header
-- panels never clip the corners or outer rails.
local function ornateFrame(frame, own, cornerSz, edgeThick, alpha, outset, topInset, botInset)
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
	local cs = cornerSz or 18
	local et = edgeThick or 5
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

-- Hide any legacy openRim textures (docked tab strips are now transparent
-- containers whose individual tabs float cleanly outside the ornate frame).
local function hideOpenRim(own)
	if own.openRim then
		for i = 1, 4 do own.openRim[i]:Hide() end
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
end

-- Celestial gold astrolabe anchored at TOPRIGHT of large Hub / Settings / Modal headers.
local function astrolabeHeader(frame, own, alpha)
	local t = own.astro
	if not t then
		t = frame:CreateTexture(nil, "BACKGROUND", nil, -3)
		t:SetTexture(CHROME .. "astrolabe")
		own.astro = t
	end
	local fw = (frame.GetWidth and frame:GetWidth()) or 0
	local fh = (frame.GetHeight and frame:GetHeight()) or 0
	if fw < 360 or fh < 200 then
		t:Hide()
		return
	end
	local w = min(440, max(240, floor(fw * 0.45)))
	local h = min(floor(w * 0.5), floor(fh * 0.34))
	t:ClearAllPoints()
	t:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -2, -2)
	t:SetSize(w, h)
	t:SetVertexColor(1, 1, 1, alpha or 0.52)
	t:Show()
end

-- 3-slice sculpted button plate ("btn-gold" or "btn-slate") with automatic
-- OnSizeChanged cap sizing so buttons painted before SetWidth still slice crisply!
local function layoutPlate(frame, set)
	local h = (frame.GetHeight and frame:GetHeight()) or 0
	local w = (frame.GetWidth and frame:GetWidth()) or 0
	if h <= 0 then h = 28 end
	if w <= 0 then w = 88 end
	local cap = max(6, min(14, floor(h * 0.40), floor(w * 0.24)))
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

-- Adaptive window painter: cleanly handles flagship hubs, modals, Guide Window,
-- Atlas stacked cards, docked TabStyles strips/edge tabs (psFootOf), and toasts!
local function paintWindow(frame, base, kit, isGuide, isToast)
	base(frame)
	local own = kit.store(frame)
	if frame.psBare then
		hideChrome(own)
		return kit.bare(frame)
	end

	local alpha = frame.psBgAlpha or (Theme.GroundAlpha and Theme.GroundAlpha()) or 0.96
	local br, bg_c, bb = Theme.Color("bg")
	local top = { min(1, br + 0.016), min(1, bg_c + 0.016), min(1, bb + 0.020), alpha }
	local bot = { max(0, br - 0.016), max(0, bg_c - 0.014), max(0, bb - 0.018), alpha }
	if type(frame.psBgColor) == "table" then
		local c = frame.psBgColor
		top = { c[1], c[2], c[3], alpha }
		bot = { max(0, c[1] - 0.025), max(0, c[2] - 0.025), max(0, c[3] - 0.035), alpha }
	end
	local topInset, botInset = guideFrameInsets(frame)

	-- 1. Docked tab strip (Atlas "strip" left column) & edge icon tabs ("edge"):
	-- For the Atlas left strip container (side 3/4): keep the container 100% bare so
	-- each individual tab floats cleanly off the left edge (zero container box around '+').
	-- For individual edge icon tabs (side 1/2): paint the matching sculpted floating tab
	-- directly (since TabStyles calls Theme.Repaint(b) on each edge tab after guideTab!).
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
				setGrad(tabBg, { 0.30, 0.22, 0.11, 0.96 }, { 0.082, 0.112, 0.180, 0.98 })
				rimOuter:SetVertexColor(0.96, 0.79, 0.38, 1)
				rimSideA:SetVertexColor(0.84, 0.66, 0.34, 0.90)
				rimSideB:SetVertexColor(0.84, 0.66, 0.34, 0.90)
			else
				setGrad(tabBg, { 0.080, 0.108, 0.172, 0.88 }, { 0.052, 0.070, 0.118, 0.92 })
				rimOuter:SetVertexColor(0.68, 0.54, 0.28, 0.54)
				rimSideA:SetVertexColor(0.68, 0.54, 0.28, 0.44)
				rimSideB:SetVertexColor(0.68, 0.54, 0.28, 0.44)
			end
			tabBg:Show(); rimOuter:Show(); rimSideA:Show(); rimSideB:Show()
		end
		return
	end

	-- Hide openRim if a frame is no longer docked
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

	slateGrain(frame, own, 0.30 * min(1, alpha), topInset, botInset)

	local fw = (frame.GetWidth and frame:GetWidth()) or 0
	local fh = (frame.GetHeight and frame:GetHeight()) or 0
	local isAtlasCard = (frame.psGuide and not rawget(frame, "psGuideWindow")) and true or false
	local shown = Theme.WindowBorder and Theme.WindowBorder()

	if shown ~= false and not frame.psNoBorder then
		kit.hideBorder(frame)
		if (fw > 0 and fw < 72) or (fh > 0 and fh < 26) then
			-- Tiny bars / compact handles: clean thin brass border only (no colliding corners)
			if own.ornate then
				if own.ornate.overlay then own.ornate.overlay:Hide() end
			end
			kit.border(frame, 0.76, 0.60, 0.32, 0.62 * min(1, alpha + 0.1))
		elseif isAtlasCard then
			-- Stacked Atlas cards (While you're here, Optional, Along the way, Journey,
			-- Dungeon Tracker cards, Heads-up): sleek slim brass corners & fine rails so
			-- cards stack harmoniously beside the main Guide Window without visual clutter.
			ornateFrame(frame, own, 14, 4, 0.94 * min(1, alpha + 0.12), 2, 0, 0)
		elseif isToast then
			ornateFrame(frame, own, 16, 4, 0.96 * min(1, alpha + 0.15), 2, 0, 0)
		elseif isGuide or frame.psGuide then
			ornateFrame(frame, own, 20, 5, 0.98 * min(1, alpha + 0.15), 2, topInset, botInset)
		else
			-- Full flagship windows (Hub, Settings, Welcome, What's New, Route Choice, Report):
			-- outset 3px so inner corner clasps clear top-right close 'x' buttons cleanly!
			ornateFrame(frame, own, 25, 7, 1.0 * min(1, alpha + 0.15), 3, 0, 0)
		end
	else
		if own.ornate then
			if own.ornate.overlay then own.ornate.overlay:Hide() end
		end
	end

	-- Celestial astrolabe overlay on big non-guide/non-toast windows (Hub, Settings, Modals)
	if not isGuide and not isToast and not frame.psGuide and not frame.psLight and Theme.ShowsBand() then
		astrolabeHeader(frame, own, 0.50 * min(1, alpha))
	elseif own.astro then
		own.astro:Hide()
	end
end

---------------------------------------------------------------------------
-- Painters for Every Polestar Surface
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
		kit.gradient(frame, { r + 0.014, g + 0.018, b + 0.025, a }, { r - 0.01, g - 0.01, b - 0.01, a })
		slateGrain(frame, own, 0.25)
		kit.border(frame, 0.72, 0.57, 0.30, frame.psMenu and 0.68 or 0.36)
	end,
	sidebar = function(frame, base, kit)
		base(frame)
		local own = kit.store(frame)
		local r, g, b, a = Theme.Color("sidebar")
		kit.gradient(frame, { r + 0.012, g + 0.015, b + 0.022, a }, { r, g, b, a })
		slateGrain(frame, own, 0.22)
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
		line:SetVertexColor(0.76, 0.60, 0.32, 0.40)
		line:Show()
	end,
	inset = function(frame, base, kit)
		base(frame)
		local r, g, b = Theme.Color("bg")
		kit.fill(frame):SetVertexColor(max(0, r - 0.016), max(0, g - 0.016), max(0, b - 0.018), 0.72)
		kit.border(frame, 0.68, 0.54, 0.28, 0.26)
	end,
	button = function(frame, base, kit)
		base(frame)
		local own = kit.store(frame)
		if frame.psPrimary then
			if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
			if rawget(frame, "psTopHi") then frame.psTopHi:Hide() end
			kit.hideBorder(frame)
			buttonPlate(frame, own, "btn-gold", 1)
			kit.hoverWash(frame)
		elseif frame.psTextButton and not frame.psDanger then
			if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
			kit.hideBorder(frame)
			buttonPlate(frame, own, "btn-slate", 0.98)
			kit.hoverWash(frame)
		elseif frame.psDanger then
			hidePlate(own)
			kit.gradient(frame, { 0.24, 0.08, 0.09, 0.92 }, { 0.14, 0.05, 0.06, 0.95 })
			kit.border(frame, 0.88, 0.36, 0.36, 0.65)
			kit.hoverWash(frame)
		else
			-- Cards, interactive quest rows, sidebar entries: sleek beveled obsidian + subtle brass rim
			hidePlate(own)
			local r, g, b = Theme.Color("panel")
			kit.gradient(frame, { r + 0.018, g + 0.022, b + 0.030, 0.92 }, { r, g, b, 0.94 })
			kit.border(frame, 0.72, 0.58, 0.32, 0.30)
			kit.hoverWash(frame)
		end
	end,
	tile = function(frame, base, kit)
		base(frame)
		local own = kit.store(frame)
		hidePlate(own)
		local r, g, b = Theme.Color("panel")
		kit.gradient(frame, { min(1, r + 0.024), min(1, g + 0.024), min(1, b + 0.028), 0.94 }, { max(0, r - 0.010), max(0, g - 0.010), max(0, b - 0.010), 0.96 })
		kit.border(frame, 0.78, 0.62, 0.34, 0.46)
		kit.hoverWash(frame)
	end,
	dropdown = function(frame, base, kit)
		base(frame)
		local r, g, b = Theme.Color("panel")
		kit.gradient(frame, { min(1, r + 0.014), min(1, g + 0.014), min(1, b + 0.016), 0.96 }, { max(0, r - 0.012), max(0, g - 0.012), max(0, b - 0.012), 0.98 })
		kit.border(frame, 0.72, 0.58, 0.32, 0.44)
		kit.hoverWash(frame)
	end,
	editbox = function(frame, base, kit)
		base(frame)
		local r, g, b = Theme.Color("bg")
		kit.fill(frame):SetVertexColor(max(0, r - 0.020), max(0, g - 0.020), max(0, b - 0.020), 0.92)
		if frame.psFocused then
			kit.border(frame, 0.90, 0.72, 0.36, 0.85)
		else
			kit.border(frame, 0.68, 0.54, 0.28, 0.38)
		end
	end,
	checkbox = function(frame, base, kit)
		base(frame)
		local box = frame.psSkin and frame.psSkin.box
		if box then
			if frame.psOnWorld then
				kit.fill(box):SetVertexColor(0.03, 0.04, 0.08, 0.26)
				kit.border(box, 0.86, 0.70, 0.36, 0.72)
			else
				kit.fill(box):SetVertexColor(0.038, 0.056, 0.105, 0.92)
				kit.border(box, 0.78, 0.62, 0.34, 0.65)
			end
		end
	end,
	tab = function(frame, base, kit)
		base(frame)
		local own = kit.store(frame)
		hidePlate(own)
		-- Clean borderless sub-tabs (Home / Browse / Current / Recent, Settings sub-tabs)
		-- with a gleaming burnished-gold bottom underline on the active tab.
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
			line:SetVertexColor(0.92, 0.74, 0.36, 1)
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
-- Guide Window, Atlas Layout, Tabs, Progress Bar, Rare Toast & Target List Hooks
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
		setGrad(bg, { 0.044, 0.062, 0.108, 0.44 }, { 0.044, 0.062, 0.108, 0.14 }, "HORIZONTAL")
		bar:SetVertexColor(0.90, 0.72, 0.34, 0.88); top:Hide()
	else
		setGrad(bg, { 0.105, 0.145, 0.235, 0.92 }, { 0.058, 0.080, 0.135, 0.96 }, "HORIZONTAL")
		bar:SetVertexColor(0.90, 0.72, 0.34, 0.96)
		top:SetVertexColor(0.78, 0.62, 0.34, 0.50); top:Show()
	end
	bg:Show(); bar:Show()
	if banner.Rule then banner.Rule:SetVertexColor(0.78, 0.62, 0.34, trans and 0.28 or 0.42) end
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
		setGrad(bg, { 0.16, 0.13, 0.08, 0.44 }, { 0.044, 0.062, 0.108, 0.12 }, "HORIZONTAL")
		bar:SetVertexColor(0.96, 0.78, 0.36, 0.92); top:Hide(); bot:Hide(); rt:Hide()
	else
		setGrad(bg, { 0.21, 0.17, 0.11, 0.92 }, { 0.072, 0.092, 0.145, 0.96 }, "HORIZONTAL")
		bar:SetVertexColor(0.96, 0.78, 0.36, 1)
		top:SetVertexColor(0.84, 0.66, 0.34, 0.56); top:Show()
		bot:SetVertexColor(0.76, 0.60, 0.32, 0.40); bot:Show()
		rt:SetVertexColor(0.76, 0.60, 0.32, 0.40); rt:Show()
	end
	bg:Show(); bar:Show()
end

-- Syncs floating-tab border inset AND live transparent-mode toggling across every
-- Guide Window sub-part (navBar, hdrRule/hdrGem, banner, here, tip, active row washes,
-- groove, and borderless '+' buttons on edge tabs) on the exact frame ApplyStyle runs!
local function syncGuideWindow(parts)
	local F = parts and parts.window
	if not F then return end
	local kit = Theme.SkinKit
	local own = kit.store(F)
	local trans = isTransparent() or F.psBare
	local topInset, botInset, floating = guideFrameInsets(F)
	if not trans then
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
	end
	if parts.strip and parts.strip.Rule and floating then
		parts.strip.Rule:Hide()
	end
	if parts.band then
		parts.band:SetAlpha(floating and 0 or 1)
	end
	-- Keep edge-tab '+' button clean & borderless just like Standard/Atlas strip
	if parts.tabEdge and parts.tabEdge.Add and parts.tabEdge.Add.Edges then
		for _, t in ipairs(parts.tabEdge.Add.Edges) do t:SetAlpha(0); t:Hide() end
	end
	-- Live Transparent toggle sync: hide all opaque boxes/rules immediately!
	if parts.nav then
		local nown = kit.store(parts.nav)
		if nown.navBar then nown.navBar:SetShown(not trans and not isAtlas()) end
	end
	if parts.person then
		local pown = kit.store(parts.person)
		if pown.hdrRule then
			if isAtlas() then pown.hdrRule:Hide()
			else
				pown.hdrRule:SetVertexColor(0.88, 0.72, 0.36, trans and 0.62 or 0.36)
				pown.hdrRule:Show()
			end
		end
		if pown.hdrGem then pown.hdrGem:SetShown(trans and not isAtlas()) end
	end
	if parts.banner then styleBanner(parts.banner, trans) end
	if parts.here then styleHere(parts.here, trans) end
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
	if type(parts.rows) == "table" then
		for _, r in ipairs(parts.rows) do
			local rown = kit.store(r)
			local active = r.psRowInfo and r.psRowInfo.current and not r.psRowInfo.done
			if rown.activeWash then rown.activeWash:SetShown(active and true or false) end
			if rown.activeTop then rown.activeTop:SetShown(active and not trans) end
			if rown.activeBot then rown.activeBot:SetShown(active and not trans) end
			if rown.activeBar then rown.activeBar:SetShown(active and true or false) end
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

local HOOKS = {
	guideTitle = function(nav, parts)
		local kit = Theme.SkinKit
		local own = kit.store(nav)
		local clean = isTransparent() or isAtlas()
		if clean then
			if own.navBar then own.navBar:Hide() end
			if isAtlas() and parts.rule then
				parts.rule:SetVertexColor(0.76, 0.60, 0.32, 0.28)
			end
			return
		end
		if parts.rule then
			parts.rule:SetVertexColor(0.78, 0.62, 0.34, 0.42)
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
		setGrad(bg, { min(1, r + 0.020), min(1, g + 0.020), min(1, b + 0.022), 0.84 }, { max(0, r - 0.012), max(0, g - 0.012), max(0, b - 0.012), 0.90 })
		bg:Show()
	end,

	guideTab = function(button, parts, active)
		local kit = Theme.SkinKit
		local own = kit.store(button)
		local style = parts and parts.style

		-- Transparent mode: clean bare floating tabs (zero opaque plates or boxes!)
		if isTransparent() then
			if own.tabBg then own.tabBg:Hide() end
			if own.tabRimT then own.tabRimT:Hide() end
			if own.tabRimL then own.tabRimL:Hide() end
			if own.tabRimR then own.tabRimR:Hide() end
			if own.iconTabGlow then own.iconTabGlow:Hide() end
			if parts and parts.bar and active then
				parts.bar:SetVertexColor(0.95, 0.78, 0.38, 1)
				parts.bar:Show()
			end
			return
		end

		-- Unified sculpted floating outer tabs across ALL 3 external styles:
		-- 1) Horizontal top/bottom strip ("underline" / nil)
		-- 2) Top/bottom icon tabs ("edge")
		-- 3) Atlas left vertical side tabs ("strip") — individual floating tabs sticking
		--    cleanly off the left side of the ornate border, matching Standard's tabs!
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
			-- Vertical left-docked floating tab (open on RIGHT where it joins the window border)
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
				setGrad(tabBg, { 0.30, 0.22, 0.11, 0.96 }, { 0.082, 0.112, 0.180, 0.98 }, "HORIZONTAL")
				rimOuter:SetVertexColor(0.96, 0.79, 0.38, 1)
				rimSideA:SetVertexColor(0.84, 0.66, 0.34, 0.90)
				rimSideB:SetVertexColor(0.84, 0.66, 0.34, 0.90)
			else
				setGrad(tabBg, { 0.080, 0.108, 0.172, 0.88 }, { 0.052, 0.070, 0.118, 0.92 }, "HORIZONTAL")
				rimOuter:SetVertexColor(0.68, 0.54, 0.28, 0.54)
				rimSideA:SetVertexColor(0.68, 0.54, 0.28, 0.44)
				rimSideB:SetVertexColor(0.68, 0.54, 0.28, 0.44)
			end
		else
			-- Horizontal top/bottom floating tab ("underline" or "edge")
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
				setGrad(tabBg, { 0.30, 0.22, 0.11, 0.96 }, { 0.082, 0.112, 0.180, 0.98 })
				rimOuter:SetVertexColor(0.96, 0.79, 0.38, 1)
				rimSideA:SetVertexColor(0.84, 0.66, 0.34, 0.90)
				rimSideB:SetVertexColor(0.84, 0.66, 0.34, 0.90)
			else
				setGrad(tabBg, { 0.080, 0.108, 0.172, 0.88 }, { 0.052, 0.070, 0.118, 0.92 })
				rimOuter:SetVertexColor(0.68, 0.54, 0.28, 0.54)
				rimSideA:SetVertexColor(0.68, 0.54, 0.28, 0.44)
				rimSideB:SetVertexColor(0.68, 0.54, 0.28, 0.44)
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
		local trans = isTransparent()
		if (trans or isAtlas()) and parts.nav then
			local nown = kit.store(parts.nav)
			if nown.navBar then nown.navBar:Hide() end
		end

		-- Brushed-brass hairline under step header (plus filigree center diamond gem in Transparent HUD)
		if parts.person then
			local pown = kit.store(parts.person)
			if isAtlas() or not view then
				if pown.hdrRule then pown.hdrRule:Hide() end
				if pown.hdrGem then pown.hdrGem:Hide() end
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
				rule:SetVertexColor(0.88, 0.72, 0.36, trans and 0.62 or 0.34)
				rule:Show()
				local gem = pown.hdrGem
				if not gem then
					gem = parts.person:CreateTexture(nil, "ARTWORK", nil, 2)
					gem:SetTexture(WHITE)
					gem:SetSize(4, 4)
					gem:SetPoint("CENTER", rule, "CENTER", 0, 0)
					pown.hdrGem = gem
				end
				gem:SetVertexColor(0.96, 0.80, 0.38, 0.94)
				gem:SetShown(trans)
			end
			if parts.person.Icon and not isAtlas() then
				parts.person.Icon:SetTexture(ICONS .. "icon-goto")
				parts.person.Icon:SetVertexColor(1, 1, 1, 1)
				parts.person.Icon:SetSize(18, 18)
			end
		end

		-- Step tip box: subtle dark-vellum inset card with antiqued-brass left rule
		-- (Standard layout only; Atlas styles its own indented tip on the timeline rail).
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
				tb:SetVertexColor(max(0, br - 0.014), max(0, bg_c - 0.014), max(0, bb - 0.016), 0.82)
				tr:SetVertexColor(0.78, 0.62, 0.34, 0.62)
				tb:Show()
				tr:Show()
			end
		end
	end,

	guidePerson = function(person, width, height)
		-- Let Atlas own its timeline header completely without interference!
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

		-- Hand-painted Warcraft RPG icons in true vivid color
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

		-- Active current goal: rich gilded-brass highlight band + left accent pillar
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
				setGrad(wash, { 0.54, 0.40, 0.15, 0.24 }, { 0.05, 0.07, 0.11, 0.04 }, "HORIZONTAL")
			else
				setGrad(wash, { 0.54, 0.40, 0.15, 0.30 }, { 0.18, 0.14, 0.09, 0.06 }, "HORIZONTAL")
			end
			bar:SetVertexColor(0.96, 0.78, 0.36, 1)
			topLine:SetVertexColor(0.84, 0.66, 0.32, 0.36)
			botLine:SetVertexColor(0.84, 0.66, 0.32, 0.24)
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
		rim:SetVertexColor(0.68, 0.54, 0.28, 0.42)
		rim:SetShown(not isTransparent())
		if line.Fill then
			line.Fill:SetTexture(CHROME .. "bar-gold")
			line.Fill:SetVertexColor(1, 1, 1, 1)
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
				setGrad(wash, { 0.54, 0.40, 0.15, 0.26 }, { 0.18, 0.14, 0.09, 0.04 }, "HORIZONTAL")
				wash:Show()
				if r.Bar then r.Bar:SetVertexColor(0.96, 0.78, 0.36, 1) end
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
			setGrad(glow, { 0.42, 0.22, 0.10, 0.28 }, { 0.08, 0.11, 0.18, 0 }, "VERTICAL")
			glow:Show()
			-- Overlay our hand-painted silver-dragon rare emblem over the ring/glyph
			-- (only for actual rare mobs — skip treasures/founder which swap textures)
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
				parts.ground:SetVertexColor(0.068, 0.092, 0.152, 0.94)
			end
			kit.border(button, hover and 0.94 or 0.72, hover and 0.76 or 0.58, hover and 0.38 or 0.32, hover and 0.90 or 0.52)
		elseif kind == "targetMark" then
			if parts and parts.icon then
				parts.icon:SetTexture(CHROME .. "emblem-compass")
				parts.icon:SetVertexColor(1, 1, 1, 1)
			end
			kit.border(button, 0.84, 0.66, 0.34, 0.82)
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
-- Register the Celestial Warcraft Craft Skin
---------------------------------------------------------------------------

ok, msg = Theme.RegisterSkin("celestial", {
	api = 2,
	name = "Celestial",
	addon = ADDON,
	author = "Fitz",
	version = "0.3.0",
	desc = "Midnight obsidian, forged antiqued brushed-brass frames and painted Warcraft icons.",
	base = "polestar",
	scheme = "celestial",
	font = "opensans",
	textShadow = { 1, -1, 0.9 },
	shadow = { size = 18, drop = 6, alpha = 0.72 },
	tokens = {
		title        = "#f8eed5",
		windowBorder = "#d4aa5a99",
		accent       = "#e5b858",
		accent2      = "#8fc6ff",
		icon         = "#c2ab7c",
		iconHover    = "#f5dc96",
		navRest      = "#c9d2e4",
		tabRest      = "#a9b4c9",
		buttonText   = "#f4efe4",
		glow         = "#f2c86b",
		pinRing      = "#e5b858",
		pinFill      = "#e5b858",
		pane         = "#10162500",
		menuBg       = "#111829fa",
		divider      = "#c49c5434",
		separator    = "#c49c543c",
		rowLine      = "#c49c541f",
		accentLine   = "#e5b85866",
		chipAccent   = "#e5b8582b",
		padSelect    = "#e5b85826",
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
check("skin celestial", ok, msg)

end)
