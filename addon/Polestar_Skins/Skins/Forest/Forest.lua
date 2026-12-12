-- Polestar_Skin_Forest: "Forest (Druid)"
-- Overgrown carved ancient oak, plush velvet moss cushions and lush foliage over charcoal-bark.
-- Includes bespoke 9-slice frame, 3-slice buttons, floating outer tabs,
-- unified Hub/Lookup right pane, bespoke Transparent Mode HUD (botanical),
-- crafted in-window alerts (While you're here / Looking ahead / Atlas cards),
-- and harmonious menu & Settings icon palette.

local ADDON = "Polestar"
local Theme = Polestar and Polestar.Theme
if not (Theme and Theme.RegisterSkin and Theme.RegisterScheme and Theme.SkinBuilder and (Theme.API_VERSION or 0) >= 2) then return end

Theme.SkinBuilder("forest", function()

local MEDIA = "Interface\\AddOns\\Polestar_Skins\\Skins\\Forest\\Media\\"
local CHROME = MEDIA .. "Chrome\\"
local ICONS = MEDIA .. "Icons\\"
local WHITE = Theme.Media("white")

local min, max, floor, ceil, type, pairs, ipairs, tostring, rawget = math.min, math.max, math.floor, math.ceil, type, pairs, ipairs, tostring, rawget

local function check(what, ok, msg)
	if not ok then
		print(("|cffff8040%s|r: %s refused: %s"):format(ADDON, what, tostring(msg)))
	end
end

local function isTransparent() return Polestar and Polestar.Get and Polestar.Get("ui.style") == "transparent" end
local function isAtlas() return Theme.LayoutId and Theme.LayoutId() == "atlas" end
local function isBarsBottom() return Polestar and Polestar.Get and Polestar.Get("ui.growUp") and Polestar.Get("ui.barsBottom") and true or false end

local function guideFrameInsets(frame)
	if not rawget(frame, "psGuideWindow") or frame.psBare or isTransparent() then return 0, 0, false, false end
	local strip = rawget(frame, "psStrip")
	if not (strip and strip.IsShown and strip:IsShown()) then return 0, 0, false, false end
	local sh = floor(((strip.GetHeight and strip:GetHeight()) or 0) + 0.5)
	if sh <= 1 then return 0, 0, false, false end
	local flip = isBarsBottom()
	return flip and 0 or sh, flip and sh or 0, true, flip
end

local ok, msg = Theme.RegisterScheme("forest", {
	api = 2,
	name = "Forest (Druid)",
	addon = ADDON,
	author = "Fitz",
	version = "0.2.0",
	desc = "Overgrown carved ancient oak, plush velvet moss cushions and lush foliage over charcoal-bark.",
	tokens = {
		bg        = "#12100ef8",
		panel     = "#191613fa",
		panelAlt  = "#231f1b",
		sidebar   = "#0c0a09",
		footer    = "#0e0c0a",
		sky       = "#1c1813",
		text      = "#f5f1e6",
		textDim   = "#c8beae",
		textMuted = "#948978",
		ink       = "#e2d9c8",
		star      = "#f5ecc4cc",
		shade     = "#050406",
		scrim     = "#08070a",
		onAccent  = "#161104",
		shadow    = "#020204cc",
		success   = "#66db8a",
		warning   = "#f0bc52",
		danger    = "#ec6c68",
		quest     = "#f5d05a",
		npc       = "#8fc4f8",
		item      = "#cbb0f8",
		place     = "#f0b480",
		object    = "#ddd2be",
		rare      = "#f58a50",
		dungeon   = "#b694f8",
	},
	accent = "#d9be5e",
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
check("scheme forest", ok, msg)

local CORNER_TC = {
	TOPLEFT     = { 0, 1, 0, 1 },
	TOPRIGHT    = { 1, 0, 0, 1 },
	BOTTOMLEFT  = { 0, 1, 1, 0 },
	BOTTOMRIGHT = { 1, 0, 1, 0 },
}

local function setGrad(tex, top, bot, orient)
	if tex.SetGradient and CreateColor then
		if orient == "HORIZONTAL" then
			tex:SetGradient("HORIZONTAL", CreateColor(top[1], top[2], top[3], top[4] or 1), CreateColor(bot[1], bot[2], bot[3], bot[4] or 1))
		else
			tex:SetGradient("VERTICAL", CreateColor(bot[1], bot[2], bot[3], bot[4] or 1), CreateColor(top[1], top[2], top[3], top[4] or 1))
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
	t:ClearAllPoints(); t:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -(topInset or 0)); t:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, botInset or 0)
	t:SetVertexColor(1, 1, 1, alpha or 0.30); t:Show()
end

local function windowBoard(frame, own, top, bot, topInset, botInset)
	if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
	local b = own.board
	if not b then b = frame:CreateTexture(nil, "BACKGROUND", nil, -7); b:SetTexture(WHITE); own.board = b end
	b:ClearAllPoints(); b:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -(topInset or 0)); b:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, botInset or 0)
	setGrad(b, top, bot); b:Show()
end

local function anchorShadow(frame, topInset, botInset)
	local s = rawget(frame, "psShadow")
	if not s then return end
	local out, drop = 18, 6
	s:ClearAllPoints()
	s:SetPoint("TOPLEFT", frame, "TOPLEFT", -out, out - drop - (topInset or 0))
	s:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", out, -out - drop + (botInset or 0))
	if (topInset or 0) > 0 or (botInset or 0) > 0 then s.psOut = nil end
end

local function layoutForestFrame(frame, ov, set)
	local fw = (ov.GetWidth and ov:GetWidth()) or 0
	if fw <= 1 then fw = (frame and frame.GetWidth and frame:GetWidth()) or 0 end
	local fh = (ov.GetHeight and ov:GetHeight()) or 0
	if fh <= 1 then
		local pfh = (frame and frame.GetHeight and frame:GetHeight()) or 0
		fh = max(0, pfh - (set.topInset or 0) - (set.botInset or 0))
	end
	local et, ro, a = set.et or 8, set.railOut or 2, set.alpha or 1
	local e = set.edges
	-- Run carved dark-oak beams cleanly underneath the chunky mossy corners so
	-- foliage organically grows over the wood frame with zero seams or gaps.
	local inset = max(2, floor(et * 0.4))
	local lenH = max(0, fw - inset * 2)
	local splitH = lenH > et * 36
	local nH = lenH > 0 and (splitH and 2 or 1) or 0
	for i = 1, max(nH, #e.top) do
		local t = e.top[i]
		local b = e.bot[i]
		if i <= nH then
			if not t then
				t = ov:CreateTexture(nil, "OVERLAY", nil, 4); t:SetTexture(CHROME .. "edge-h"); e.top[i] = t
				b = ov:CreateTexture(nil, "OVERLAY", nil, 4); b:SetTexture(CHROME .. "edge-h"); e.bot[i] = b
			end
			local segW = splitH and (lenH * 0.5) or lenH
			local x0 = inset + (i - 1) * segW
			local u0, u1 = (i == 2) and 1 or 0, (i == 2) and 0 or 1
			t:ClearAllPoints(); t:SetPoint("TOPLEFT", ov, "TOPLEFT", x0, ro); t:SetSize(segW, et); t:SetTexCoord(u0, u1, 0, 1); t:SetVertexColor(1, 1, 1, a); t:Show()
			b:ClearAllPoints(); b:SetPoint("BOTTOMLEFT", ov, "BOTTOMLEFT", x0, -ro); b:SetSize(segW, et); b:SetTexCoord(u0, u1, 1, 0); b:SetVertexColor(1, 1, 1, a); b:Show()
		else
			if t then t:Hide() end
			if b then b:Hide() end
		end
	end
	local lenV = max(0, fh - inset * 2)
	local splitV = lenV > et * 36
	local nV = lenV > 0 and (splitV and 2 or 1) or 0
	for i = 1, max(nV, #e.left) do
		local l = e.left[i]
		local r = e.right[i]
		if i <= nV then
			if not l then
				l = ov:CreateTexture(nil, "OVERLAY", nil, 4); l:SetTexture(CHROME .. "edge-v"); e.left[i] = l
				r = ov:CreateTexture(nil, "OVERLAY", nil, 4); r:SetTexture(CHROME .. "edge-v"); e.right[i] = r
			end
			local segH = splitV and (lenV * 0.5) or lenV
			local y0 = inset + (i - 1) * segH
			local v0, v1 = (i == 2) and 1 or 0, (i == 2) and 0 or 1
			l:ClearAllPoints(); l:SetPoint("TOPLEFT", ov, "TOPLEFT", -ro, -y0); l:SetSize(et, segH); l:SetTexCoord(0, 1, v0, v1); l:SetVertexColor(1, 1, 1, a); l:Show()
			r:ClearAllPoints(); r:SetPoint("TOPRIGHT", ov, "TOPRIGHT", ro, -y0); r:SetSize(et, segH); r:SetTexCoord(1, 0, v0, v1); r:SetVertexColor(1, 1, 1, a); r:Show()
		else
			if l then l:Hide() end
			if r then r:Hide() end
		end
	end
	-- Symmetrical hand-painted Druid oak-leaf & golden-bud crest on wide Hub/Settings top rail
	if set.crest then
		if set.showCrest and fw >= 460 then
			local cw = min(156, max(112, floor(fw * 0.16)))
			local ch = floor(cw * 0.5)
			set.crest:ClearAllPoints()
			set.crest:SetPoint("TOP", ov, "TOP", 0, floor(ch * 0.58))
			set.crest:SetSize(cw, ch)
			set.crest:SetVertexColor(1, 1, 1, a)
			set.crest:Show()
		else
			set.crest:Hide()
		end
	end
end

local function ornateFrame(frame, own, cornerSz, edgeThick, alpha, outset, topInset, botInset, showCrest)
	local set = own.ornate
	if not set then
		local ov = CreateFrame("Frame", nil, frame)
		if ov.EnableMouse then ov:EnableMouse(false) end
		local crest = ov:CreateTexture(nil, "OVERLAY", nil, 7)
		crest:SetTexture(CHROME .. "crest-top")
		crest:Hide()
		set = { overlay = ov, corners = {}, edges = { top = {}, bot = {}, left = {}, right = {} }, crest = crest }
		for corner, tc in pairs(CORNER_TC) do
			local c = ov:CreateTexture(nil, "OVERLAY", nil, 6); c:SetTexture(CHROME .. "corner"); c:SetTexCoord(tc[1], tc[2], tc[3], tc[4]); set.corners[corner] = c
		end
		if ov.HookScript then
			ov:HookScript("OnSizeChanged", function(self) if self:IsShown() then layoutForestFrame(frame, self, set) end end)
		end
		if frame.HookScript then
			frame:HookScript("OnSizeChanged", function() if ov:IsShown() then layoutForestFrame(frame, ov, set) end end)
		end
		own.ornate = set
	end
	local ov = set.overlay
	ov:ClearAllPoints(); ov:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -(topInset or 0)); ov:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, botInset or 0)
	ov:SetFrameLevel((frame:GetFrameLevel() or 0) + 40); ov:Show()
	local o, cs, et, a = outset or 7, cornerSz or 34, edgeThick or 8, alpha or 1
	local railOut = max(1, floor(et * 0.28))
	for corner, c in pairs(set.corners) do
		c:ClearAllPoints(); c:SetPoint(corner, ov, corner, corner:find("LEFT") and -o or o, corner:find("TOP") and o or -o)
		c:SetSize(cs, cs); c:SetVertexColor(1, 1, 1, a); c:Show()
	end
	set.et, set.railOut, set.alpha, set.topInset, set.botInset, set.showCrest = et, railOut, a, topInset or 0, botInset or 0, showCrest and true or false
	layoutForestFrame(frame, ov, set)
end

local function hideTransHud(own)
	if own.transTop then own.transTop:Hide() end
	if own.transTicks then
		for _, tk in ipairs(own.transTicks) do tk:Hide() end
	end
end

local function showTransHud(frame, own)
	if not rawget(frame, "psGuideWindow") then return hideTransHud(own) end
	local mode = "botanical"
	local px = Theme.Pixel(frame)
	if mode == "glass" then
		local top = own.transTop
		if not top then top = frame:CreateTexture(nil, "OVERLAY", nil, 3); top:SetTexture(WHITE); own.transTop = top end
		top:ClearAllPoints(); top:SetPoint("TOPLEFT", frame, "TOPLEFT", 4, 0); top:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -4, 0); top:SetHeight(px)
		setGrad(top, { 0.480, 0.820, 0.480, 0.12 }, { 0.480, 0.820, 0.480, 0.72 }, "HORIZONTAL")
		top:Show()
	elseif mode == "tactical" then
		local ticks = own.transTicks
		if not ticks then
			ticks = {}
			for i = 1, 8 do
				local tk = frame:CreateTexture(nil, "OVERLAY", nil, 4); tk:SetTexture(WHITE); ticks[i] = tk
			end
			own.transTicks = ticks
		end
		local len, th = 10, max(1, px)
		local c = { 0.851, 0.745, 0.369, 0.78 }
		local pts = {
			{ "TOPLEFT", 0, 0, len, th }, { "TOPLEFT", 0, 0, th, len },
			{ "TOPRIGHT", 0, 0, len, th }, { "TOPRIGHT", 0, 0, th, len },
			{ "BOTTOMLEFT", 0, 0, len, th }, { "BOTTOMLEFT", 0, 0, th, len },
			{ "BOTTOMRIGHT", 0, 0, len, th }, { "BOTTOMRIGHT", 0, 0, th, len },
		}
		for i, p in ipairs(pts) do
			local tk = ticks[i]
			tk:ClearAllPoints(); tk:SetPoint(p[1], frame, p[1], p[2], p[3]); tk:SetSize(p[4], p[5])
			tk:SetVertexColor(c[1], c[2], c[3], c[4]); tk:Show()
		end
	end
end

local function hideChrome(own)
	if own.ornate then
		if own.ornate.overlay then own.ornate.overlay:Hide() end
		if own.ornate.crest then own.ornate.crest:Hide() end
		for _, c in pairs(own.ornate.corners) do c:Hide() end
		for _, list in pairs(own.ornate.edges) do
			for _, seg in ipairs(list) do seg:Hide() end
		end
	end
	if own.board then own.board:Hide() end; if own.slate then own.slate:Hide() end; if own.astro then own.astro:Hide() end
	if own.tabBg then own.tabBg:Hide() end; if own.tabRimT then own.tabRimT:Hide() end
	if own.tabRimL then own.tabRimL:Hide() end; if own.tabRimR then own.tabRimR:Hide() end
	hideTransHud(own)
end

local function headerOverlay(frame, own, alpha)
	local t = own.astro
	if not t then t = frame:CreateTexture(nil, "BACKGROUND", nil, -3); t:SetTexture(CHROME .. "overlay"); own.astro = t end
	local fw, fh = (frame.GetWidth and frame:GetWidth()) or 0, (frame.GetHeight and frame:GetHeight()) or 0
	if fw < 360 or fh < 200 then t:Hide(); return end
	local w = min(440, max(240, floor(fw * 0.45)))
	local h = min(floor(w * 0.5), floor(fh * 0.35))
	t:ClearAllPoints(); t:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -2, -2); t:SetSize(w, h); t:SetVertexColor(1, 1, 1, alpha or 0.44); t:Show()
end

local function layoutPlate(frame, set)
	local h, w = (frame.GetHeight and frame:GetHeight()) or 0, (frame.GetWidth and frame:GetWidth()) or 0
	if h <= 0 then h = 28 end; if w <= 0 then w = 88 end
	local cap = max(7, min(15, floor(h * 0.44), floor(w * 0.24)))
	set.l:SetWidth(cap); set.r:SetWidth(cap)
end

local function buttonPlate(frame, own, prefix, alpha)
	local set = own.plate
	if not set then
		set = { l = frame:CreateTexture(nil, "BACKGROUND", nil, -6), m = frame:CreateTexture(nil, "BACKGROUND", nil, -6), r = frame:CreateTexture(nil, "BACKGROUND", nil, -6) }
		set.l:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0); set.l:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 0, 0)
		set.r:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0); set.r:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
		set.m:SetPoint("TOPLEFT", set.l, "TOPRIGHT", 0, 0); set.m:SetPoint("BOTTOMRIGHT", set.r, "BOTTOMLEFT", 0, 0)
		own.plate = set
		if frame.HookScript then frame:HookScript("OnSizeChanged", function(self) if set.l:IsShown() then layoutPlate(self, set) end end) end
	end
	set.l:SetTexture(CHROME .. prefix .. "-l"); set.m:SetTexture(CHROME .. prefix .. "-m"); set.r:SetTexture(CHROME .. prefix .. "-r")
	layoutPlate(frame, set)
	local a = alpha or 1
	set.l:SetVertexColor(1, 1, 1, a); set.l:Show(); set.m:SetVertexColor(1, 1, 1, a); set.m:Show(); set.r:SetVertexColor(1, 1, 1, a); set.r:Show()
end

local function hidePlate(own)
	if own.plate then own.plate.l:Hide(); own.plate.m:Hide(); own.plate.r:Hide() end
end

local function paintFloatingTab(frame, own, active, flip, sideStrip, isEdge)
	local tabBg, rimOuter, rimSideA, rimSideB = own.tabBg, own.tabRimT, own.tabRimL, own.tabRimR
	if not tabBg then
		tabBg = frame:CreateTexture(nil, "BACKGROUND", nil, -5); tabBg:SetTexture(WHITE); own.tabBg = tabBg
		rimOuter = frame:CreateTexture(nil, "BORDER", nil, 2); rimOuter:SetTexture(WHITE); own.tabRimT = rimOuter
		rimSideA = frame:CreateTexture(nil, "BORDER", nil, 2); rimSideA:SetTexture(WHITE); own.tabRimL = rimSideA
		rimSideB = frame:CreateTexture(nil, "BORDER", nil, 2); rimSideB:SetTexture(WHITE); own.tabRimR = rimSideB
	end
	local px = Theme.Pixel(frame)
	if sideStrip then
		local recess = active and 0 or 3
		tabBg:ClearAllPoints(); tabBg:SetPoint("TOPLEFT", frame, "TOPLEFT", recess, -1); tabBg:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 1, 1)
		rimOuter:ClearAllPoints(); rimOuter:SetPoint("TOPLEFT", tabBg, "TOPLEFT", 0, 0); rimOuter:SetPoint("BOTTOMLEFT", tabBg, "BOTTOMLEFT", 0, 0); rimOuter:SetWidth(active and max(2, px * 2) or px)
		rimSideA:ClearAllPoints(); rimSideA:SetPoint("TOPLEFT", tabBg, "TOPLEFT", 0, 0); rimSideA:SetPoint("TOPRIGHT", tabBg, "TOPRIGHT", 0, 0); rimSideA:SetHeight(px)
		rimSideB:ClearAllPoints(); rimSideB:SetPoint("BOTTOMLEFT", tabBg, "BOTTOMLEFT", 0, 0); rimSideB:SetPoint("BOTTOMRIGHT", tabBg, "BOTTOMRIGHT", 0, 0); rimSideB:SetHeight(px)
	else
		local bh = (frame.GetHeight and frame:GetHeight()) or 28
		local padX = isEdge and 0 or 2
		local recess = (active or isEdge) and 0 or (bh <= 20 and 2 or 3)
		tabBg:ClearAllPoints(); tabBg:SetPoint("TOPLEFT", frame, "TOPLEFT", padX, flip and 0 or -recess); tabBg:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -padX, flip and recess or 0)
		rimOuter:ClearAllPoints()
		if flip then
			rimOuter:SetPoint("BOTTOMLEFT", tabBg, "BOTTOMLEFT", 0, 0); rimOuter:SetPoint("BOTTOMRIGHT", tabBg, "BOTTOMRIGHT", 0, 0)
		else
			rimOuter:SetPoint("TOPLEFT", tabBg, "TOPLEFT", 0, 0); rimOuter:SetPoint("TOPRIGHT", tabBg, "TOPRIGHT", 0, 0)
		end
		rimOuter:SetHeight(active and max(2, px * 2) or px)
		rimSideA:ClearAllPoints(); rimSideA:SetPoint("TOPLEFT", tabBg, "TOPLEFT", 0, 0); rimSideA:SetPoint("BOTTOMLEFT", tabBg, "BOTTOMLEFT", 0, 0); rimSideA:SetWidth(px)
		rimSideB:ClearAllPoints(); rimSideB:SetPoint("TOPRIGHT", tabBg, "TOPRIGHT", 0, 0); rimSideB:SetPoint("BOTTOMRIGHT", tabBg, "BOTTOMRIGHT", 0, 0); rimSideB:SetWidth(px)
	end
	local orient = sideStrip and "HORIZONTAL" or "VERTICAL"
	if active then
		setGrad(tabBg, { 0.186, 0.164, 0.110, 0.96 }, { 0.084, 0.075, 0.066, 0.98 }, orient)
		rimOuter:SetVertexColor(0.480, 0.820, 0.480, 1)
		rimSideA:SetVertexColor(0.560, 0.440, 0.280, 0.90)
		rimSideB:SetVertexColor(0.560, 0.440, 0.280, 0.90)
	else
		setGrad(tabBg, { 0.084, 0.075, 0.066, 0.90 }, { 0.048, 0.043, 0.038, 0.94 }, orient)
		rimOuter:SetVertexColor(0.560, 0.440, 0.280, 0.54)
		rimSideA:SetVertexColor(0.560, 0.440, 0.280, 0.42)
		rimSideB:SetVertexColor(0.560, 0.440, 0.280, 0.42)
	end
	tabBg:Show(); rimOuter:Show(); rimSideA:Show(); rimSideB:Show()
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
	local top = { min(1, br + 0.016), min(1, bg_c + 0.016), min(1, bb + 0.018), alpha }
	local bot = { max(0, br - 0.018), max(0, bg_c - 0.016), max(0, bb - 0.018), alpha }
	if type(frame.psBgColor) == "table" then
		local c = frame.psBgColor
		top = { c[1], c[2], c[3], alpha }
		bot = { max(0, c[1] - 0.025), max(0, c[2] - 0.022), max(0, c[3] - 0.020), alpha }
	end

	local footOf = rawget(frame, "psFootOf")
	if type(footOf) == "function" then
		hideChrome(own); kit.bare(frame)
		local side = footOf()
		if side == 1 or side == 2 then
			paintFloatingTab(frame, own, rawget(frame, "psActive") and true or false, side == 1, false, true)
		end
		return
	end

	hideTransHud(own)
	local topInset, botInset = guideFrameInsets(frame)
	if rawget(frame, "psGuideWindow") then
		windowBoard(frame, own, top, bot, topInset, botInset)
		anchorShadow(frame, topInset, botInset)
	else
		if own.board then own.board:Hide() end
		kit.gradient(frame, top, bot)
	end
	slateGrain(frame, own, 0.30 * min(1, alpha), topInset, botInset)

	local fw, fh = (frame.GetWidth and frame:GetWidth()) or 0, (frame.GetHeight and frame:GetHeight()) or 0
	local isAtlasCard = (frame.psGuide and not rawget(frame, "psGuideWindow")) and true or false
	local shown = Theme.WindowBorder and Theme.WindowBorder()
	if shown ~= false and not frame.psNoBorder then
		kit.hideBorder(frame)
		if (fw > 0 and fw < 72) or (fh > 0 and fh < 26) then
			if own.ornate and own.ornate.overlay then own.ornate.overlay:Hide() end
			kit.border(frame, 0.560, 0.440, 0.280, 0.64 * min(1, alpha + 0.1))
		elseif isAtlasCard then
			ornateFrame(frame, own, 22, 6, 0.98 * min(1, alpha + 0.12), 5, 0, 0, false)
		elseif isToast then
			ornateFrame(frame, own, 28, 7, 1.0 * min(1, alpha + 0.15), 6, 0, 0, false)
		elseif isGuide or frame.psGuide then
			ornateFrame(frame, own, 34, 8, 1.0 * min(1, alpha + 0.15), 7, topInset, botInset, false)
		else
			ornateFrame(frame, own, 46, 11, 1.0 * min(1, alpha + 0.15), 9, 0, 0, true)
		end
	else
		if own.ornate and own.ornate.overlay then own.ornate.overlay:Hide() end
	end

	if not isGuide and not isToast and not frame.psGuide and not frame.psLight and Theme.ShowsBand() then
		headerOverlay(frame, own, 0.42 * min(1, alpha))
	elseif own.astro then
		own.astro:Hide()
	end
end

local PAINT = {
	window = function(f, b, k) paintWindow(f, b, k, f.psGuide, f.psLight) end,
	guide  = function(f, b, k) paintWindow(f, b, k, true, false) end,
	toast  = function(f, b, k) paintWindow(f, b, k, false, true) end,
	panel = function(frame, base, kit)
		base(frame); local own = kit.store(frame)
		if frame.psBare then hideChrome(own); return kit.bare(frame) end
		local r, g, b, a = Theme.Color(frame.psMenu and "menuBg" or "panel")
		kit.gradient(frame, { r + 0.014, g + 0.013, b + 0.012, a }, { r - 0.008, g - 0.007, b - 0.006, a })
		slateGrain(frame, own, 0.24)
		kit.border(frame, 0.560, 0.440, 0.280, frame.psMenu and 0.68 or 0.36)
	end,
	sidebar = function(frame, base, kit)
		base(frame); local own = kit.store(frame)
		local r, g, b, a = Theme.Color("sidebar")
		kit.gradient(frame, { r + 0.011, g + 0.010, b + 0.010, a }, { r, g, b, a })
		slateGrain(frame, own, 0.22)
		local line = own.sideRule
		if not line then line = frame:CreateTexture(nil, "BORDER", nil, 3); line:SetTexture(WHITE); own.sideRule = line end
		line:ClearAllPoints(); line:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0); line:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
		line:SetWidth(Theme.Pixel(frame)); line:SetVertexColor(0.560, 0.440, 0.280, 0.40); line:Show()
	end,
	inset = function(frame, base, kit)
		base(frame)
		local r, g, b = Theme.Color("bg")
		kit.fill(frame):SetVertexColor(max(0, r - 0.018), max(0, g - 0.018), max(0, b - 0.018), 0.80)
		kit.border(frame, 0.560, 0.440, 0.280, 0.32)
	end,
	button = function(frame, base, kit)
		base(frame); local own = kit.store(frame)
		if frame.psPrimary then
			if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
			if rawget(frame, "psTopHi") then frame.psTopHi:Hide() end
			kit.hideBorder(frame); buttonPlate(frame, own, "btn-primary", 1); kit.hoverWash(frame)
		elseif frame.psTextButton and not frame.psDanger then
			if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
			kit.hideBorder(frame); buttonPlate(frame, own, "btn-secondary", 0.98); kit.hoverWash(frame)
		elseif frame.psDanger then
			hidePlate(own); kit.gradient(frame, { 0.26, 0.08, 0.08, 0.92 }, { 0.14, 0.04, 0.04, 0.95 }); kit.border(frame, 0.88, 0.36, 0.34, 0.65); kit.hoverWash(frame)
		else
			hidePlate(own)
			local r, g, b = Theme.Color("panel")
			kit.gradient(frame, { r + 0.016, g + 0.015, b + 0.014, 0.92 }, { r, g, b, 0.95 })
			kit.border(frame, 0.560, 0.440, 0.280, 0.34); kit.hoverWash(frame)
		end
	end,
	tile = function(frame, base, kit)
		base(frame); hidePlate(kit.store(frame))
		local r, g, b = Theme.Color("panel")
		kit.gradient(frame, { min(1, r + 0.026), min(1, g + 0.024), min(1, b + 0.024), 0.94 }, { max(0, r - 0.010), max(0, g - 0.010), max(0, b - 0.010), 0.96 })
		kit.border(frame, 0.560, 0.440, 0.280, 0.48); kit.hoverWash(frame)
	end,
	dropdown = function(frame, base, kit)
		base(frame)
		local r, g, b = Theme.Color("panel")
		kit.gradient(frame, { min(1, r + 0.014), min(1, g + 0.014), min(1, b + 0.014), 0.96 }, { max(0, r - 0.012), max(0, g - 0.012), max(0, b - 0.012), 0.98 })
		kit.border(frame, 0.560, 0.440, 0.280, 0.44); kit.hoverWash(frame)
	end,
	editbox = function(frame, base, kit)
		base(frame)
		local r, g, b = Theme.Color("bg")
		kit.fill(frame):SetVertexColor(max(0, r - 0.022), max(0, g - 0.022), max(0, b - 0.022), 0.92)
		if frame.psFocused then kit.border(frame, 0.480, 0.820, 0.480, 0.86) else kit.border(frame, 0.560, 0.440, 0.280, 0.40) end
	end,
	checkbox = function(frame, base, kit)
		base(frame)
		local box = frame.psSkin and frame.psSkin.box
		if box then
			if frame.psOnWorld then kit.fill(box):SetVertexColor(0.04, 0.04, 0.05, 0.28); kit.border(box, 0.480, 0.820, 0.480, 0.72)
			else
				local r, g, b = Theme.Color("bg")
				kit.fill(box):SetVertexColor(max(0, r - 0.016), max(0, g - 0.016), max(0, b - 0.016), 0.92)
				kit.border(box, 0.560, 0.440, 0.280, 0.68)
			end
		end
	end,
	tab = function(frame, base, kit)
		base(frame); local own = kit.store(frame); hidePlate(own)
		if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
		kit.hideBorder(frame)
		local line = own.tabLine
		if not line then
			line = frame:CreateTexture(nil, "OVERLAY", nil, 2); line:SetTexture(WHITE)
			line:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 2, 0); line:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 0); line:SetHeight(2); own.tabLine = line
		end
		if frame.psSelected then line:SetVertexColor(0.480, 0.820, 0.480, 1); line:Show() else line:Hide() end
		kit.hoverWash(frame)
	end,
	close = function(frame, base, kit)
		base(frame); kit.hideBorder(frame)
		if frame.psSkin and frame.psSkin.bg then frame.psSkin.bg:Hide() end
		kit.hoverWash(frame)
	end,
}

local PAINTED_GOAL_ICONS = {
	kill = ICONS .. "icon-kill", collect = ICONS .. "icon-collect", accept = ICONS .. "icon-accept",
	turnin = ICONS .. "icon-turnin", goto = ICONS .. "icon-goto", dungeon = ICONS .. "icon-dungeon",
}

-- Crafted Looking Ahead / Notice Banner (Standard inline & Transparent)
local function styleBanner(banner, trans)
	if not (banner and banner.IsShown and banner:IsShown()) then return end
	local kit, bown = Theme.SkinKit, Theme.SkinKit.store(banner)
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
		setGrad(bg, { 0.048, 0.043, 0.038, 0.42 }, { 0.048, 0.043, 0.038, 0.14 }, "HORIZONTAL")
		bar:SetVertexColor(0.851, 0.745, 0.369, 0.85); top:Hide()
	else
		setGrad(bg, { 0.148, 0.167, 0.130, 0.90 }, { 0.058, 0.053, 0.053, 0.94 }, "HORIZONTAL")
		bar:SetVertexColor(0.851, 0.745, 0.369, 0.95)
		top:SetVertexColor(0.560, 0.440, 0.280, 0.48); top:Show()
	end
	bg:Show(); bar:Show()
	if banner.Rule then banner.Rule:SetVertexColor(0.560, 0.440, 0.280, trans and 0.28 or 0.42) end
end

-- Crafted While You're Here panel (Standard inline & Transparent)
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
		setGrad(bg, { 0.150, 0.132, 0.082, 0.42 }, { 0.048, 0.043, 0.038, 0.12 }, "HORIZONTAL")
		bar:SetVertexColor(0.480, 0.820, 0.480, 0.92)
		top:Hide(); bot:Hide(); rt:Hide()
	else
		setGrad(bg, { 0.220, 0.194, 0.125, 0.92 }, { 0.060, 0.053, 0.048, 0.96 }, "HORIZONTAL")
		bar:SetVertexColor(0.480, 0.820, 0.480, 1)
		top:SetVertexColor(0.560, 0.440, 0.280, 0.56); top:Show()
		bot:SetVertexColor(0.560, 0.440, 0.280, 0.42); bot:Show()
		rt:SetVertexColor(0.560, 0.440, 0.280, 0.42); rt:Show()
	end
	bg:Show(); bar:Show()
end

local function syncGuideWindow(parts)
	local F = parts and parts.window
	if not F then return end
	local kit, own = Theme.SkinKit, Theme.SkinKit.store(F)
	local trans = isTransparent() or F.psBare
	local topInset, botInset, floating = guideFrameInsets(F)
	if not trans then
		hideTransHud(own)
		if own.board then own.board:ClearAllPoints(); own.board:SetPoint("TOPLEFT", F, "TOPLEFT", 0, -topInset); own.board:SetPoint("BOTTOMRIGHT", F, "BOTTOMRIGHT", 0, botInset) end
		if own.slate then own.slate:ClearAllPoints(); own.slate:SetPoint("TOPLEFT", F, "TOPLEFT", 0, -topInset); own.slate:SetPoint("BOTTOMRIGHT", F, "BOTTOMRIGHT", 0, botInset) end
		if own.ornate and own.ornate.overlay then own.ornate.overlay:ClearAllPoints(); own.ornate.overlay:SetPoint("TOPLEFT", F, "TOPLEFT", 0, -topInset); own.ornate.overlay:SetPoint("BOTTOMRIGHT", F, "BOTTOMRIGHT", 0, botInset); own.ornate.topInset, own.ornate.botInset = topInset or 0, botInset or 0; layoutForestFrame(F, own.ornate.overlay, own.ornate) end
		anchorShadow(F, topInset, botInset)
	else
		showTransHud(F, own)
	end
	if parts.strip and parts.strip.Rule and floating then parts.strip.Rule:Hide() end
	if parts.band then parts.band:SetAlpha(floating and 0 or 1) end
	if parts.tabEdge and parts.tabEdge.Add and parts.tabEdge.Add.Edges then
		for _, t in ipairs(parts.tabEdge.Add.Edges) do t:SetAlpha(0); t:Hide() end
	end
	if parts.nav then local nown = kit.store(parts.nav); if nown.navBar then nown.navBar:SetShown(not trans and not isAtlas()) end end
	if parts.person then
		local pown = kit.store(parts.person)
		if pown.hdrRule then
			if isAtlas() then pown.hdrRule:Hide()
			else
				pown.hdrRule:SetVertexColor(0.480, 0.820, 0.480, trans and 0.62 or 0.40)
				pown.hdrRule:Show()
			end
		end
		if pown.hdrGem then pown.hdrGem:SetShown(trans and not isAtlas() and ("botanical" == "filigree" or "botanical" == "botanical")) end
	end
	if parts.tip then
		local town = kit.store(parts.tip)
		if trans or isAtlas() then
			if town.tipBg then town.tipBg:Hide() end; if town.tipRule then town.tipRule:Hide() end
		else
			if town.tipBg then town.tipBg:Show() end; if town.tipRule then town.tipRule:Show() end
		end
	end
	if parts.banner then styleBanner(parts.banner, trans) end
	if parts.here then styleHere(parts.here, trans) end
	if type(parts.rows) == "table" then
		for _, r in ipairs(parts.rows) do
			local rown = kit.store(r)
			local active = r.psRowInfo and r.psRowInfo.current and not r.psRowInfo.done
			if rown.activeWash then
				if trans then
					rown.activeWash:SetShown(active and ("botanical" == "glass" or "botanical" == "filigree" or "botanical" == "tactical"))
				else
					rown.activeWash:SetShown(active)
				end
			end
			if rown.activeTop then rown.activeTop:SetShown(active and not trans) end
			if rown.activeBot then rown.activeBot:SetShown(active and not trans) end
			if rown.activeBar then rown.activeBar:SetShown(active and true or false) end
		end
	end
	if parts.line then local lown = kit.store(parts.line); if lown.groove then lown.groove:SetShown(not trans) end end
	if parts.journey and type(parts.journey.Rows) == "table" then
		for _, r in ipairs(parts.journey.Rows) do local rown = kit.store(r); if rown.legWash and trans then rown.legWash:Hide() end end
	end
end

local HOOKS = {
	guideTitle = function(nav, parts)
		local own = Theme.SkinKit.store(nav)
		if isTransparent() or isAtlas() then
			if own.navBar then own.navBar:Hide() end
			if isAtlas() and parts.rule then parts.rule:SetVertexColor(0.560, 0.440, 0.280, 0.28) end
			return
		end
		if parts.rule then parts.rule:SetVertexColor(0.560, 0.440, 0.280, 0.44); parts.rule:Show() end
		local bg = own.navBar
		if not bg then
			bg = nav:CreateTexture(nil, "BACKGROUND", nil, -4); bg:SetTexture(WHITE)
			bg:SetPoint("TOPLEFT", nav, "TOPLEFT", 2, 0); bg:SetPoint("BOTTOMRIGHT", nav, "BOTTOMRIGHT", -2, 0); own.navBar = bg
		end
		local r, g, b = Theme.Color("panel")
		setGrad(bg, { min(1, r + 0.020), min(1, g + 0.018), min(1, b + 0.018), 0.84 }, { max(0, r - 0.014), max(0, g - 0.014), max(0, b - 0.014), 0.90 }); bg:Show()
	end,
	guideTab = function(button, parts, active)
		local own, style = Theme.SkinKit.store(button), parts and parts.style
		if isTransparent() then
			if own.tabBg then own.tabBg:Hide() end; if own.tabRimT then own.tabRimT:Hide() end
			if own.tabRimL then own.tabRimL:Hide() end; if own.tabRimR then own.tabRimR:Hide() end
			if parts and parts.bar and active then parts.bar:SetVertexColor(0.480, 0.820, 0.480, 1); parts.bar:Show() end
			return
		end
		if parts and parts.selected then parts.selected:Hide() end
		if parts and parts.bar then parts.bar:Hide() end
		paintFloatingTab(button, own, active, isBarsBottom(), style == "strip", style == "edge")
	end,
	guideLayout = function(parts) syncGuideWindow(parts) end,
	guideHere = function(here) styleHere(here, isTransparent()) end,
	guideRender = function(view, parts)
		if not parts then return end
		local kit = Theme.SkinKit
		syncGuideWindow(parts)
		local trans = isTransparent()
		if parts.person then
			local pown = kit.store(parts.person)
			if isAtlas() or not view then
				if pown.hdrRule then pown.hdrRule:Hide() end
				if pown.hdrGem then pown.hdrGem:Hide() end
			else
				local rule = pown.hdrRule
				if not rule then
					rule = parts.person:CreateTexture(nil, "ARTWORK", nil, 1); rule:SetTexture(WHITE)
					rule:SetPoint("BOTTOMLEFT", parts.person, "BOTTOMLEFT", 8, 0); rule:SetPoint("BOTTOMRIGHT", parts.person, "BOTTOMRIGHT", -8, 0); rule:SetHeight(1); pown.hdrRule = rule
				end
				rule:SetVertexColor(0.480, 0.820, 0.480, trans and 0.62 or 0.38); rule:Show()
				local gem = pown.hdrGem
				if not gem then
					gem = parts.person:CreateTexture(nil, "ARTWORK", nil, 2); gem:SetTexture(WHITE)
					gem:SetSize(4, 4); gem:SetPoint("CENTER", rule, "CENTER", 0, 0); pown.hdrGem = gem
				end
				gem:SetVertexColor(0.480, 0.820, 0.480, 0.92)
				gem:SetShown(trans and ("botanical" == "filigree" or "botanical" == "botanical"))
			end
			if parts.person.Icon and not isAtlas() then
				parts.person.Icon:SetTexture(ICONS .. "icon-goto"); parts.person.Icon:SetVertexColor(1, 1, 1, 1); parts.person.Icon:SetSize(18, 18)
			end
		end
		if parts.tip then
			local town = kit.store(parts.tip)
			if trans or isAtlas() then
				if town.tipBg then town.tipBg:Hide() end; if town.tipRule then town.tipRule:Hide() end; kit.hideBorder(parts.tip)
			else
				local tb, tr = town.tipBg, town.tipRule
				if not tb then
					tb = parts.tip:CreateTexture(nil, "BACKGROUND", nil, -5); tb:SetTexture(WHITE)
					tb:SetPoint("TOPLEFT", parts.tip, "TOPLEFT", 8, -2); tb:SetPoint("BOTTOMRIGHT", parts.tip, "BOTTOMRIGHT", -8, 2); town.tipBg = tb
					tr = parts.tip:CreateTexture(nil, "ARTWORK", nil, 1); tr:SetTexture(WHITE)
					tr:SetPoint("TOPLEFT", tb, "TOPLEFT", 0, 0); tr:SetPoint("BOTTOMLEFT", tb, "BOTTOMLEFT", 0, 0); tr:SetWidth(2); town.tipRule = tr
				end
				local br, bg_c, bb = Theme.Color("bg")
				tb:SetVertexColor(max(0, br - 0.015), max(0, bg_c - 0.015), max(0, bb - 0.015), 0.84)
				tr:SetVertexColor(0.480, 0.820, 0.480, 0.72); tb:Show(); tr:Show()
			end
		end
	end,
	guidePerson = function(person)
		if isAtlas() then return nil end
		if person.Icon then person.Icon:SetTexture(ICONS .. "icon-goto"); person.Icon:SetVertexColor(1, 1, 1, 1); person.Icon:SetSize(18, 18) end
		return nil
	end,
	guideRow = function(row, goal, info)
		local own = Theme.SkinKit.store(row)
		if row.Icon then
			if info.done then row.Icon:SetTexture(ICONS .. "icon-check"); row.Icon:SetVertexColor(1, 1, 1, 0.88); row.Icon:SetSize(15, 15)
			elseif goal and PAINTED_GOAL_ICONS[goal.t] then row.Icon:SetTexture(PAINTED_GOAL_ICONS[goal.t]); row.Icon:SetVertexColor(1, 1, 1, info.skipped and 0.45 or 1); row.Icon:SetSize(16, 16) end
		end
		local wash, bar, topLine, botLine = own.activeWash, own.activeBar, own.activeTop, own.activeBot
		if info.current and not info.done then
			if not wash then
				wash = row:CreateTexture(nil, "BACKGROUND", nil, -3); wash:SetTexture(WHITE); wash:SetPoint("TOPLEFT", row, "TOPLEFT", 2, -1); wash:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -2, 1); own.activeWash = wash
				bar = row:CreateTexture(nil, "ARTWORK", nil, 2); bar:SetTexture(WHITE); bar:SetPoint("TOPLEFT", row, "TOPLEFT", 2, -1); bar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 2, 1); bar:SetWidth(3); own.activeBar = bar
				topLine = row:CreateTexture(nil, "BORDER", nil, 2); topLine:SetTexture(WHITE); topLine:SetPoint("TOPLEFT", row, "TOPLEFT", 2, -1); topLine:SetPoint("TOPRIGHT", row, "TOPRIGHT", -2, -1); topLine:SetHeight(1); own.activeTop = topLine
				botLine = row:CreateTexture(nil, "BORDER", nil, 2); botLine:SetTexture(WHITE); botLine:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 2, 1); botLine:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -2, 1); botLine:SetHeight(1); own.activeBot = botLine
			end
			local trans = isTransparent()
			if trans then
				setGrad(wash, { 0.468, 0.410, 0.203, 0.24 }, { 0.048, 0.043, 0.038, 0.04 }, "HORIZONTAL")
			else
				setGrad(wash, { 0.443, 0.387, 0.192, 0.28 }, { 0.084, 0.075, 0.066, 0.06 }, "HORIZONTAL")
			end
			bar:SetVertexColor(0.480, 0.820, 0.480, 1)
			topLine:SetVertexColor(0.560, 0.440, 0.280, 0.36); botLine:SetVertexColor(0.560, 0.440, 0.280, 0.22)
			bar:Show()
			wash:SetShown((not trans) or ("botanical" == "glass" or "botanical" == "filigree" or "botanical" == "tactical"))
			topLine:SetShown(not trans); botLine:SetShown(not trans)
		else
			if wash then wash:Hide() end; if bar then bar:Hide() end; if topLine then topLine:Hide() end; if botLine then botLine:Hide() end
		end
	end,
	guideProgress = function(foot)
		local line = foot and foot.Line
		if not line then return end
		local own = Theme.SkinKit.store(line)
		local rimTex = own.groove
		if not rimTex then
			rimTex = line:CreateTexture(nil, "BACKGROUND", nil, -6); rimTex:SetTexture(WHITE)
			rimTex:SetPoint("TOPLEFT", line, "TOPLEFT", -1, 1); rimTex:SetPoint("BOTTOMRIGHT", line, "BOTTOMRIGHT", 1, -1); own.groove = rimTex
		end
		rimTex:SetVertexColor(0.560, 0.440, 0.280, 0.44); rimTex:SetShown(not isTransparent())
		if line.Fill then line.Fill:SetTexture(CHROME .. "bar-fill"); line.Fill:SetVertexColor(1, 1, 1, 1) end
	end,
	guideJourney = function(journey)
		if not (journey and type(journey.Rows) == "table") then return end
		for _, r in ipairs(journey.Rows) do
			local rown = Theme.SkinKit.store(r)
			local isActive = r.Bar and r.Bar.IsShown and r.Bar:IsShown()
			if isActive and not isTransparent() then
				local wash = rown.legWash
				if not wash then
					wash = r:CreateTexture(nil, "BACKGROUND", nil, -3); wash:SetTexture(WHITE)
					wash:SetPoint("TOPLEFT", r, "TOPLEFT", 2, -1); wash:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", -2, 1); rown.legWash = wash
				end
				setGrad(wash, { 0.408, 0.358, 0.177, 0.24 }, { 0.084, 0.075, 0.066, 0.04 }, "HORIZONTAL"); wash:Show()
				if r.Bar then r.Bar:SetVertexColor(0.480, 0.820, 0.480, 1) end
			elseif rown.legWash then
				rown.legWash:Hide()
			end
		end
	end,
	toast = function(frame, kind, parts)
		if not frame then return end
		local own = Theme.SkinKit.store(frame)
		ornateFrame(frame, own, 27, 14, 1, 6, 0, 0)
		if kind == "rare" then
			local glow = own.rareGlow
			if not glow then
				glow = frame:CreateTexture(nil, "BACKGROUND", nil, -4); glow:SetTexture(WHITE)
				glow:SetPoint("TOPLEFT", frame, "TOPLEFT", 2, -2); glow:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -2, -2); glow:SetHeight(48); own.rareGlow = glow
			end
			setGrad(glow, { 0.383, 0.335, 0.166, 0.28 }, { 0.048, 0.043, 0.038, 0 }, "VERTICAL"); glow:Show()
			if frame.Ring and frame.Head then
				local dragon = own.rareDragon
				if not dragon then
					dragon = frame.Head:CreateTexture(nil, "OVERLAY", nil, 3); dragon:SetTexture(CHROME .. "rare-dragon")
					dragon:SetSize(40, 40); dragon:SetPoint("CENTER", frame.Ring, "CENTER", 0, 0); own.rareDragon = dragon
				end
				local facts = frame.Facts and frame.Facts.GetText and frame.Facts:GetText() or ""
				if facts:lower():find("rare", 1, true) ~= nil then
					frame.Ring:SetAlpha(0); if frame.Glyph then frame.Glyph:SetAlpha(0) end; dragon:SetVertexColor(1, 1, 1, 1); dragon:Show()
				else
					frame.Ring:SetAlpha(1); if frame.Glyph then frame.Glyph:SetAlpha(1) end; dragon:Hide()
				end
			end
		end
	end,
	actionButton = function(button, kind, parts, hover)
		local kit = Theme.SkinKit
		if kind == "targetRow" then
			if parts and parts.ground then parts.ground:SetVertexColor(0.084, 0.075, 0.066, 0.94) end
			kit.border(button, hover and 0.480 or 0.560, hover and 0.820 or 0.440, hover and 0.480 or 0.280, hover and 0.92 or 0.54)
		elseif kind == "targetMark" then
			if parts and parts.icon then parts.icon:SetTexture(CHROME .. "emblem-compass"); parts.icon:SetVertexColor(1, 1, 1, 1) end
			kit.border(button, 0.480, 0.820, 0.480, 0.82)
		elseif kind == "launcher" and parts and parts.icon then
			parts.icon:SetTexture(CHROME .. "emblem-compass"); parts.icon:SetVertexColor(1, 1, 1, 1)
		end
	end,
}

ok, msg = Theme.RegisterSkin("forest", {
	api = 2,
	name = "Forest (Druid)",
	addon = ADDON,
	author = "Fitz",
	version = "0.2.0",
	desc = "Overgrown carved ancient oak, plush velvet moss cushions and lush foliage over charcoal-bark.",
	base = "polestar",
	scheme = "forest",
	font = "opensans",
	textShadow = { 1, -1, 0.88 },
	shadow = { size = 18, drop = 6, alpha = 0.72 },
	tokens = {
		title        = "#f5ecc4",
		windowBorder = "#d9be5e88",
		accent       = "#d9be5e",
		accent2      = "#88c488",
		icon         = "#96b894",
		iconHover    = "#edd884",
		navRest      = "#c8beae",
		tabRest      = "#948978",
		buttonText   = "#f5f1e6",
		glow         = "#d9be5e",
		pinRing      = "#d9be5e",
		pinFill      = "#88c488",
		pane         = "#14121000",
		menuBg       = "#191613fa",
		divider      = "#d9be5e30",
		separator    = "#d9be5e3c",
		rowLine      = "#d9be5e1c",
		accentLine   = "#d9be5e66",
		chipAccent   = "#d9be5e2b",
		padSelect    = "#d9be5e24",
	},
	media = {
		medallion = CHROME .. "emblem-compass",
		arrow3d = CHROME .. "arrow3d",
		arrow3dSpec = CHROME .. "arrow3d-spec",
		arrowParticle = CHROME .. "arrow-particle",
	},
	arrowFx = "fall",
	paint = PAINT,
	hooks = HOOKS,
})
check("skin forest", ok, msg)

end)
