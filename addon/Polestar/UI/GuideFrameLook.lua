-- How the guide window looks: the transparent style and the skins
-- (UI/GuideFrame.lua).

local ADDON, ns = ...
ns.UI.GuideFrame.Part(function(GF)
	local UI, Theme, W, Anim, floor, max, min = ns.UI, ns.Theme, ns.Widgets, ns.Anim, math.floor, math.max, math.min
	local transparent, placeCheck, CARD, twoLines, rows = GF.Transparent, GF.PlaceCheck, GF.CARD, GF.TwoLines, GF.rows
	-- Every goal row: the goals area's and the guide kinds' regions' (GF.NewGoalRow).
	local ROW_POOLS = { rows, GF.kindRows }
	local tabButtons, lines, texts, chrome = GF.tabs, GF.lines, GF.texts, GF.chrome

	-- The window's parts and sizes, handed over by the core (GF.Bind).
	local F, strip, nav, card, person, after, along, upnext, grip, band
	local banner, foot
	local PAD, NAV_H, PROG_H, ICON, TEXT_X, CHECK, ROW_PAD, UP_TOGGLE
	GF.Bind(function(p, m)
		F, strip, nav, card, person, after, along, upnext = p.F, p.strip, p.nav, p.card, p.person, p.after, p.along, p.upnext
		grip, band, banner, foot = p.grip, p.band, p.banner, p.foot
		PAD, NAV_H, PROG_H, ICON, TEXT_X, CHECK, ROW_PAD = m.PAD, m.NAV_H, m.PROG_H, m.ICON, m.TEXT_X, m.CHECK, m.ROW_PAD
		UP_TOGGLE = m.UP_TOGGLE
	end)

	---------------------------------------------------------------------------
	-- Transparent mode: chrome on hover
	---------------------------------------------------------------------------

	local watcher = CreateFrame("Frame")
	local hovering = false

	-- ui.barShown keeps a transparent window's tabs and step bar on screen (not the grip).
	-- A copy (the settings preview) shows them always: its title and tabs are part of what it previews.
	local function chromeAlpha(c)
		if not transparent() or hovering or not GF.live then return 1 end
		return (ns.Get("ui.barShown") and c ~= grip) and 1 or 0
	end

	local function fadeChrome(to)
		for i = 1, #chrome do
			local c = chrome[i]
			if to == 1 then
				Anim.To(c, "alpha", c:GetAlpha(), 1, Anim.FAST, "out")
			else
				Anim.To(c, "alpha", c:GetAlpha(), chromeAlpha(c), Anim.BASE, "out")
			end
		end
	end

	-- The cursor left: the transparent chrome fades, and the window to
	-- guideWindow.idleAlpha when the player set one.
	local function watch()
		-- Fixed or Automatic with Grow upward: the grip stands just over the window (GF.PlaceGrip); over it is over the window.
		if F:IsMouseOver(4, -4, -4, 4) or (GF.grip and GF.grip:IsMouseOver()) then return end
		-- The tabs a style draws outside the window (the side strip, the edge row) are the window too (#4687), and
		-- super compact's While you're here list (GF.HerePop).
		if GF.TabStyleMouseOver and GF.TabStyleMouseOver() then return end
		local pop = GF.here and GF.here.Pop
		if pop and pop:IsVisible() and pop:IsMouseOver() then return end
		hovering = false
		watcher:SetScript("OnUpdate", nil)
		if transparent() then fadeChrome(0) end
		if GF.Num("idleAlpha") < 1 then GF.ApplyAlpha(true) end
	end
	GF.Watch = watch

	-- The cursor reached the window (or one of its parts).
	function GF.HoverIn()
		if not F or hovering then return end
		hovering = true
		local fades = GF.Num("idleAlpha") < 1
		if transparent() then fadeChrome(1) end
		if transparent() or fades then watcher:SetScript("OnUpdate", ns.Safe(watch)) end
		if fades then GF.ApplyAlpha(true) end
	end

	function GF.IsHovering() return hovering end

	-- The guide's progress track: the house wash on the night ground; over the
	-- world (transparent) a stronger ink line, so the fill still reads as a
	-- share of a whole.
	local function paintTrack(t)
		local r, g, b, a = Theme.Wash("progress")
		t:SetVertexColor(r, g, b, transparent() and 0.15 or a)
	end

	-- The transparent style's backing (ui.backing). "dark": a scrim with no edge
	-- behind the body (GF.veil) and one behind the tabs and the navigator
	-- (band.Veil) that comes and goes with them, at GF.VEIL; both feather over
	-- GF.VEIL_FEATHER and cross-fade where they meet (placeBars), so the shown
	-- bar never leaves a seam. "soft" (the default): no box, only a light shade
	-- behind each string on screen (GF.PaintShades), the world showing between
	-- and around the lines. "none": the outlined text alone on the world.
	GF.VEIL = { dark = 0.68 }
	GF.VEIL_FEATHER = 20
	-- The dark backing's strength is the player's (guideWindow.veil).
	function GF.Backing()
		local backing = ns.Get("ui.backing")
		local v = transparent() and GF.VEIL[backing] or nil
		if v and backing == "dark" then v = GF.Num("veil") end
		return v
	end
	function GF.PaintVeil(s)
		Theme.PaintScrim(s, GF.Backing() or 0)
	end

	-- The soft backing: Theme.TextShade behind each string (on its parent, under
	-- it), its solid middle the text's own size at GF.SHADE and feathering out
	-- over GF.SHADE_FEATHER: wide to the sides, short above and below (inside
	-- the gap to the next line, clear of the scrolling goals' clipped edges).
	-- Sized again on a layout and, a frame
	-- later (GF.QueueShades: one OnUpdate, then none), when a string's text,
	-- width or shown state changes; a string's own alpha (the chrome's fade, a
	-- dimmed label) carries to its shade. GF.shades: string -> its shade.
	-- The string's alpha goes into the shade's vertex colour (GF.SHADE * alpha),
	-- never through SetAlpha: in the client a texture's alpha IS its vertex
	-- colour's alpha, so SetAlpha(1) on the parts drew them at full strength,
	-- a black box behind every line (#1684).
	GF.SHADE = 0.2
	GF.SHADE_FEATHER = { x = 30, y = 12 }
	GF.SHADE_INSET = { x = 10, y = 6 }
	GF.shades, GF.shadeHooked = {}, {}
	GF.shadeFrame = CreateFrame("Frame")
	function GF.SoftShade() return transparent() and ns.Get("ui.backing") == "soft" end

	function GF.ShadeText(fs, on)
		local s = GF.shades[fs]
		local text = fs:GetText()
		if not (on and fs:IsShown() and text and text ~= "") then
			if s and s.shown then
				s.shown = false
				for _, p in ipairs(s.parts) do p:Hide() end
			end
			return
		end
		if not s then
			s = Theme.TextShade(fs:GetParent(), GF.SHADE_FEATHER.x, GF.SHADE_FEATHER.y)
			GF.shades[fs] = s
		end
		-- The solid middle is the text less GF.SHADE_INSET on each side: the rise
		-- begins inside the text, so no edge of the shade shows as a line.
		local w, fw = fs:GetStringWidth(), fs:GetWidth()
		if fw and fw > 0 then w = min(w, fw) end
		local ix, iy = GF.SHADE_INSET.x, GF.SHADE_INSET.y
		local m = s.parts[1]
		m:ClearAllPoints()
		m:SetSize(max(1, w - 2 * ix), max(1, fs:GetStringHeight() - 2 * iy))
		local jh = fs.GetJustifyH and fs:GetJustifyH()
		local jv = fs.GetJustifyV and fs:GetJustifyV()
		local x = (jh == "RIGHT" and "RIGHT") or (jh == "CENTER" and "") or "LEFT"
		local y = (jv == "TOP" and "TOP") or (jv == "BOTTOM" and "BOTTOM") or ""
		local point = (y .. x ~= "") and (y .. x) or "CENTER"
		m:SetPoint(point, fs, point, x == "LEFT" and ix or x == "RIGHT" and -ix or 0, y == "TOP" and -iy or y == "BOTTOM" and iy or 0)
		local a = fs:GetAlpha() or 1
		Theme.PaintScrim(s, GF.Num("shade") * a)
		s.shown = true
		for _, p in ipairs(s.parts) do p:Show() end
	end

	function GF.QueueShades()
		if GF.shadesQueued or not (GF.shadesOn or GF.SoftShade()) then return end
		GF.shadesQueued = true
		GF.shadeFrame:SetScript("OnUpdate", ns.Hook("update GuideFrameLook GF.shadeFrame", function(self)
			self:SetScript("OnUpdate", nil)
			GF.shadesQueued = nil
			GF.PaintShades()
		end))
	end

	function GF.ShadeAlpha(fs, a)
		local s = GF.shades[fs]
		if s and s.shown then Theme.PaintScrim(s, GF.Num("shade") * (a or 1)) end
	end

	function GF.PaintShades()
		local on = GF.SoftShade()
		if not (on or GF.shadesOn) then return end
		GF.shadesOn = on
		for i = 1, #texts do
			local fs = texts[i]
			if on and not GF.shadeHooked[fs] then
				GF.shadeHooked[fs] = true
				for _, m in ipairs({ "SetText", "SetFormattedText", "SetWidth", "Show", "Hide", "SetShown" }) do
					if fs[m] then hooksecurefunc(fs, m, ns.Hook("hook " .. m .. " GuideFrameLook", GF.QueueShades)) end
				end
				hooksecurefunc(fs, "SetAlpha", ns.Hook("hook SetAlpha GuideFrameLook", GF.ShadeAlpha))
			end
			GF.ShadeText(fs, on)
		end
	end

	-- This window's own ground (guideWindow.bgColor, bgOpacity) painted again;
	-- unset, it follows every Polestar window's. GF.ApplyStyle's first part,
	-- alone for a live change (a slider dragged): no layout.
	function GF.ApplyGround()
		if not F then return end
		local r, g, b = GF.Rgb("bgColor")
		F.psBgColor = r and { r, g, b } or nil
		F.psBgAlpha = tonumber(ns.Get("guideWindow.bgOpacity"))
		Theme.Repaint(F)
	end

	-- The ground's opacity is Theme.GroundAlpha (ui.bgOpacity), read by the
	-- window skin itself; ui.bgOpacity changes land here to repaint it.
	function GF.ApplyStyle()
		if not F then return end
		local clear = transparent()
		-- Bare: the transparent style, and the pill bar while it stands on the world (GF.PillBare).
		F.psBare = clear or GF.PillBare()
		-- This window's own ground and border (guideWindow.border).
		F.psNoBorder = not GF.On("border") or nil
		GF.ApplyGround()
		local skin = Theme.SkinKey()
		band:SetShown(not clear and skin == "polestar" and not GF.Minimal())
		local backing = GF.Backing() and true or false
		GF.veil:SetShown(backing)
		band.Veil:SetShown(backing)
		W.Painter(GF.veil, GF.PaintVeil)
		W.Painter(band.Veil, GF.PaintVeil)
		nav.TitleBar:SetShown(not clear and skin == "hearth")
		nav.Close:Hide()
		-- A registered skin's own title (Theme.SkinHook "guideTitle"), after the
		-- house state above: it may show the title bar (`bar`) and the close
		-- square (`close`), hide the band and set `menuRight`, the menu's inset
		-- from the right edge (room for the close square). The rule then takes
		-- the bar's line (GF.PaintRule).
		local title = GF.TitleParts(nav.TitleBar, nav.Close, nav.Rule, band)
		if not clear then GF.Hook("guideTitle", nav, title) end
		nav.Menu:ClearAllPoints()
		nav.Menu:SetPoint("RIGHT", nav, "RIGHT", -(tonumber(title.menuRight) or 8), 0)
		GF.PaintRule(nav.Rule)
		-- Blizzard's damage meter header bar under the tabs; Forever's divider.
		Theme.KitStrip(strip, not clear)
		-- Forever's Tier 1 Quest Tracker primary header behind the navigator.
		local navKit = Theme.KitNav and Theme.KitNav(nav, not clear) or false
		-- The quest tracker's Tier 2 subheader behind the focus, unless the
		-- layout leaves it out (GF.Shows "kitHeader").
		Theme.KitHeader(person, not clear and GF.Shows("kitHeader", true))
		-- The hairlines between the window's parts (guideWindow.rules): shown or hidden, never SetAlpha (their
		-- strength is their colour's alpha, which SetAlpha replaces). The house look keeps them round the chrome and
		-- over the footer (the XP line, the banner) and lets the body's sections ("Then:", Along the way, Up next,
		-- the party) breathe on spacing (Theme.House "openSections"). The
		-- transparent window draws none: no fills or borders on the world.
		local rules = not clear and GF.On("rules")
		local sections = rules and not Theme.House("openSections")
		strip.Rule:SetShown(rules)
		nav.Rule:SetShown(rules and not navKit)
		for _, part in ipairs({ after, along, upnext.Toggle, GF.party }) do part.Rule:SetShown(sections) end
		GF.xp.Rule:SetShown(rules)
		banner.Rule:SetShown(rules)
		W.Painter(foot.Line.Track, paintTrack)
		if GF.here then W.Painter(GF.here.Panel, GF.PaintHerePanel) end
		if GF.PlayNext then GF.PlayNext.Style() end
		local outline = (GF.OnWorld and GF.OnWorld() or clear) and GF.Outline()
		for i = 1, #texts do Theme.SetOutline(texts[i], outline) end
		-- Tick boxes on the world: a scrim inside and an ink edge. The house
		-- look's lit goal goes with the ground (GF.PaintMark).
		if person.Mark.psLit then GF.PaintMark(person.Mark) end
		for _, pool in ipairs(ROW_POOLS) do
			for _, r in ipairs(pool) do
				r.Check.psOnWorld = clear
				Theme.Repaint(r.Check)
				if r.Mark.psLit then GF.PaintMark(r.Mark) end
			end
		end
		if not clear and GF.Num("idleAlpha") >= 1 then
			watcher:SetScript("OnUpdate", nil)
			hovering = false
		end
		for i = 1, #chrome do
			Anim.Stop(chrome[i], "alpha")
			chrome[i]:SetAlpha(chromeAlpha(chrome[i]))
		end
		GF.Layout()
	end

	-- A guideWindow.* setting changed (`key` without the section; nil: all of
	-- them, a reset): only what it touches is redrawn.
	GF.LOOK_STYLE = { tabStyle = true, outline = true, bgColor = true, bgOpacity = true, border = true, veil = true, shade = true, rules = true }
	GF.LOOK_PAINT = { targetBar = true, targetBarColor = true, targetBarWidth = true, progressColor = true }
	GF.LOOK_LATER = { stepAnim = true, animSpeed = true, foldAnim = true } -- read when they play
	GF.LOOK_HEADER = { lookupButton = true, settingsButton = true, quickSettingsButton = true, handInButton = true, chooseGuideButton = true }
	function GF.ApplyLook(key)
		if not F or (key and GF.LOOK_LATER[key]) then return end
		if key == "hideTaxi" then return GF.ApplyVisibility() end
		-- A header action moved between the header and the menu.
		if not key or GF.LOOK_HEADER[key] then GF.ApplyHeader() end
		-- The XP line and its pace part (#3304; #2371, #2379): the XP row's text
		-- read anew, also when every setting changes at once (a profile switch,
		-- Reset all).
		if key == "pace" or key == "xpLine" then return GF.UpdateXP() end
		if not key then GF.UpdateXP() end
		if key == "idleAlpha" or key == "combatAlpha" then
			-- The cursor may sit on a window that never watched it (Standard style).
			if key == "idleAlpha" and hovering and GF.Num("idleAlpha") < 1 then watcher:SetScript("OnUpdate", ns.Safe(watch)) end
			return GF.ApplyAlpha(false)
		end
		if not key or GF.LOOK_PAINT[key] then
			GF.PaintMark(person.Mark)
			for _, pool in ipairs(ROW_POOLS) do
				for _, r in ipairs(pool) do GF.PaintMark(r.Mark) end
			end
			GF.PaintProgressFill(foot.Line.Fill)
			if key then return end
		end
		if key and GF.LOOK_STYLE[key] then return GF.ApplyStyle() end
		GF.ApplySkin()
		if not key then
			GF.ApplyStyle()
			GF.ApplyAlpha(false)
		end
		if ns.IsLoggedIn() then GF.Render() end
	end
	---------------------------------------------------------------------------
	-- Skins (Polestar.Theme, "Skins"): Halo and Blizzard take the handoff's
	-- sizes (DIRECTION_B_HALO.md §3) and their own parts: Halo's gold rule under
	-- the navigator, Blizzard's title bar, framed tabs and the game's status bar.
	---------------------------------------------------------------------------

	-- The look the window was last dressed in: the skin in use and the look it is
	-- drawn from (a skin's variant may change that look while the skin stays).
	local skinShown

	-- Hearth's tab: the active one a plank standing on the mantel band (sky,
	-- lit a little at its top), its label in the firelit gold and the house
	-- accent bar along the seam; the others bare, in tabRest. The game's
	-- looks: their kit's tab art.
	function GF.PaintTab(b)
		-- The close button inside a tab outline that stands in from the sides;
		-- the game's looks set it, the glyph and the title after it on the
		-- middle of their tab's art.
		b.Close:ClearAllPoints()
		b.Close:SetPoint("RIGHT", b, "RIGHT", -3 - Theme.Metric("guideTabInset", 0), 0)
		local kit, mid = Theme.KitTab(b, b.psActive, nil, true, b.Close)
		-- The close at the skin's rest strength (a skin change while it rests).
		if not b:IsMouseOver() then b.Close:SetAlpha(GF.TabCloseRest()) end
		b.Icon:SetPoint("LEFT", b, "LEFT", 9, kit and mid or 0)
		local hearth = Theme.SkinKey() == "hearth"
		local f = rawget(b, "psFrameTex")
		if hearth and not f then
			f = b:CreateTexture(nil, "BACKGROUND", nil, -7)
			f:SetTexture(Theme.Media("white"))
			f:SetAllPoints(b)
			b.psFrameTex = f
		end
		if f then
			f:SetShown(hearth and b.psActive)
			local sky = { Theme.Color("sky") }
			local top, bottom = Theme.Shifted(sky, 0.16), Theme.Shifted(sky, 0.08)
			if f.SetGradient and CreateColor then
				f:SetGradient("VERTICAL", CreateColor(bottom[1], bottom[2], bottom[3], 1), CreateColor(top[1], top[2], top[3], 1))
			else
				f:SetVertexColor(top[1], top[2], top[3], 1)
			end
		end
		if hearth then
			b.Selected:Hide()
			b.Bar:SetShown(b.psActive)
			W.Color(b.Label, b.psActive and "title" or "tabRest")
		elseif kit then
			b.Selected:Hide()
			b.Bar:Hide()
			W.Color(b.Label, b.psActive and "title" or "tabRest")
		end
		-- A skin's own tab (Skin API 2, hooks.guideTab(button, parts, active)):
		-- after the house painted it, on every render of the strip and repaint.
		GF.Hook("guideTab", b, b.psParts, b.psActive)
	end

	-- The progress bar: the house and Halo's slim line with its percent right of
	-- it, or Blizzard's game status bar (Interface\TargetingFrame\UI-StatusBar),
	-- 14 high, the percent centred in it.
	local STATUS_BAR = "Interface\\TargetingFrame\\UI-StatusBar"
	local function footBar()
		local b = rawget(foot, "Status")
		if b then return b end
		b = CreateFrame("StatusBar", nil, foot)
		b:SetStatusBarTexture(STATUS_BAR)
		b:SetMinMaxValues(0, 1)
		b.Bg = b:CreateTexture(nil, "BACKGROUND")
		b.Bg:SetTexture(Theme.Media("white"))
		b.Bg:SetAllPoints(b)
		b.Bg:SetVertexColor(0, 0, 0, 0.75)
		Theme.Border(b, 0.42, 0.329, 0.125, 1)
		b.Pct = b:CreateFontString(nil, "OVERLAY")
		Theme.Font(b.Pct, "small")
		b.Pct:SetPoint("CENTER", b, "CENTER", 0, 0)
		b.Pct:SetTextColor(1, 1, 1, 1)
		foot.Status = b
		return b
	end

	-- Fill Blizzard's bar (GF.Layout sets the house line; this follows it).
	function GF.PaintStatus(frac, pctText)
		local b = rawget(foot, "Status")
		if not b or not b:IsShown() then return end
		b:SetValue(frac or 0)
		local t = b:GetStatusBarTexture()
		if Theme.Kit() then
			-- The game's looks colour their own fill (Theme.KitStatus).
		elseif t and t.SetGradient and CreateColor then
			t:SetGradient("VERTICAL", CreateColor(0.478, 0.345, 0, 1), CreateColor(0.91, 0.722, 0, 1))
		elseif t then
			t:SetVertexColor(0.91, 0.722, 0, 1)
		end
		b.Pct:SetText(pctText or "")
		b.Pct:SetShown(GF.On("progressPct"))
	end

	-- What the guideTitle hook gets (the live window and the Looks preview).
	function GF.TitleParts(bar, close, rule, band)
		return { bar = bar, close = close, rule = rule, band = band, menuRight = 8 }
	end

	-- The rule under the navigator: Halo's gold one; a title bar's line (Hearth's,
	-- or a skin's that shows the bar); the game's looks their separator.
	function GF.PaintRule(t)
		local k = Theme.SkinKey()
		if k == "halo" then
			t:SetVertexColor(Theme.Color("accentLine"))
		elseif k == "hearth" or nav.TitleBar:IsShown() then
			t:SetVertexColor(Theme.Color("titleLine"))
		elseif Theme.Kit() then
			t:SetVertexColor(Theme.Color("separator"))
		else
			t:SetVertexColor(Theme.Wash("divider"))
		end
		t:SetHeight(Theme.Pixel(nav))
	end

	function GF.ApplySkin()
		if not F then return end
		GF.ReadMetrics()
		GF.ApplyFonts()
		local skin = Theme.SkinKey()
		skinShown = Theme.SkinId() .. "/" .. skin
		Theme.Repaint(F)
		strip:SetHeight(GF.StripH())
		nav:SetHeight(NAV_H)
		foot:SetHeight(PROG_H)
		-- The navigator: ‹ › and the icon buttons at the skin's sizes.
		local nb, ni = Theme.Metric("guideNavBtn", 24), Theme.Metric("guideNavIcon", 14)
		for _, b in ipairs({ nav.Prev, nav.Next }) do
			b:SetSize(nb, nb)
			b.Icon:SetSize(ni, ni)
			W.SetFramed(b, "red")
		end
		-- Room between ‹ › and "28 / 36": Halo's 2, Blizzard's framed squares 4.
		local gap = Theme.Metric("guideNavGap", 0)
		nav.Steps.Count:SetPoint("LEFT", nav.Prev, "RIGHT", gap, 0)
		nav.Next:SetPoint("LEFT", nav.Steps.Count, "RIGHT", gap, 0)
		local iw, ih, ig = Theme.Metric("guideIconBtnW", 24), Theme.Metric("guideIconBtnH", 24), Theme.Metric("guideIcon", 14)
		-- The icon buttons right of Skip share the skin's sizes.
		for _, key in ipairs({ "Menu", "Lookup", "Report", "Nearby", "AllSteps", "Settings", "QuickSettings", "HandIn", "ChooseGuide" }) do
			local b = rawget(nav, key)
			if b then
				b:SetSize(iw, ih)
				b.Icon:SetSize(ig, ig)
				W.SetFramed(b, "icon")
			end
		end
		-- The banner's close: in the game's looks the card's (their close at the
		-- icon buttons' size; at its own 24 unit target it stood larger than
		-- anything round it); elsewhere that 24 unit target and 12 unit glyph.
		local kit = Theme.Kit()
		banner.Close:SetSize(kit and iw or 24, kit and ih or 24)
		banner.Close.Icon:SetSize(kit and ig or 12, kit and ig or 12)
		Theme.KitIconButton(banner.Close)
		nav.Skip:SetHeight(nb)
		-- Skip's plate as its neighbours' (Hearth's plank).
		W.SetPlated(nav.Skip, "icon")
		nav.Steps:SetHeight(nb)
		nav.Steps:SetPoint("LEFT", nav, "LEFT", PAD - 6, 0)
		-- Rules: Halo's gold one under the navigator; Hearth's title bar line; the
		-- game's looks their separator.
		W.Painter(nav.Rule, GF.PaintRule)
		-- Hearth: the person's name over a gold separator.
		person.Rule:SetShown(skin == "hearth")
		-- Recolour the focus title on skin change (gold under Forever, kind colour elsewhere).
		if person.psKind then
			W.Color(person.Name, (kit and kit.goldHeader) and "personName" or (person.psKind == "here" and "text" or (person.psKind == "object" and "object" or "npc")))
		end
		-- The focus parts at the skin's paddings; stop the accent mark above
		-- Forever's Tier 2 bottom bronze bar (+8) so it does not cross the rod.
		person.Mark:ClearAllPoints()
		person.Mark:SetPoint("TOPLEFT", person, "TOPLEFT", 0, -6)
		person.Mark:SetPoint("BOTTOMLEFT", person, "BOTTOMLEFT", 0, (kit and kit.headerSub) and 8 or 4)
		person.Icon:SetSize(ICON + 1, ICON + 1)
		person.Icon:SetPoint("TOPLEFT", person, "TOPLEFT", PAD - 1, -(11 + floor((GF.Num("titleSize") - 1) * 7 + 0.5)))
		person.Name:SetPoint("TOPLEFT", person, "TOPLEFT", TEXT_X, -10)
		card.Tip.Text:SetPoint("TOPLEFT", card.Tip, "TOPLEFT", TEXT_X, -6)
		card.Tip.Toggle:SetPoint("TOPLEFT", card.Tip, "TOPLEFT", PAD - 2, -3)
		for _, part in ipairs({ after, upnext.Toggle, GF.xp }) do
			part.Rule:SetPoint("TOPLEFT", part, "TOPLEFT", PAD, 0)
			part.Rule:SetPoint("TOPRIGHT", part, "TOPRIGHT", -PAD, 0)
		end
		after.Text:SetPoint("LEFT", after, "LEFT", PAD, 0)
		after.Count:SetPoint("RIGHT", after, "RIGHT", -PAD, 0)
		upnext.Toggle:SetHeight(UP_TOGGLE)
		upnext.Toggle.Label:SetPoint("LEFT", upnext.Toggle, "LEFT", PAD, 0)
		upnext.Toggle.Icon:SetPoint("RIGHT", upnext.Toggle, "RIGHT", -PAD, 0)
		GF.xp.Icon:SetPoint("LEFT", GF.xp, "LEFT", PAD, GF.xp.psRest and GF.XPROW.iconY or -1)
		GF.party.Icon:SetPoint("LEFT", GF.party, "LEFT", PAD, -1)
		banner.Icon:SetPoint("TOPLEFT", banner, "TOPLEFT", PAD, -10)
		banner.Text:SetPoint("TOPLEFT", banner, "TOPLEFT", PAD + 21, -9)
		for _, l in ipairs(lines) do
			local lh = CARD.lineH
			l.Icon:SetPoint("CENTER", l, "TOPLEFT", PAD + ICON / 2, -lh / 2)
			l.Text:SetPoint("TOPLEFT", l, "TOPLEFT", TEXT_X, -twoLines(l.Text, lh))
			l.Chevron:SetPoint("CENTER", l, "TOPRIGHT", -PAD - 5, -lh / 2)
		end
		for _, pool in ipairs(ROW_POOLS) do
			for _, r in ipairs(pool) do
				r.Icon:SetPoint("CENTER", r, "TOPLEFT", PAD + ICON / 2, -GF.GlyphY())
				r.Text:SetPoint("TOPLEFT", r, "TOPLEFT", TEXT_X, -4 - ROW_PAD)
				r.Check:SetSize(CHECK, CHECK)
				placeCheck(r)
				Theme.Repaint(r.Check)
			end
		end
		-- The progress bar: the game's status bar in Hearth and the game's looks.
		local bliz = Theme.GameSkin()
		foot.Line:SetHeight(GF.Num("progressHeight"))
		foot.Line:SetPoint("LEFT", foot, "LEFT", PAD, 0)
		foot.Pct:SetPoint("RIGHT", foot, "RIGHT", -PAD, 0)
		foot.Line:SetShown(not bliz)
		foot.Pct:SetShown(not bliz and GF.On("progressPct"))
		if bliz then
			local b = footBar()
			b:ClearAllPoints()
			local inset = Theme.Kit() and 10 or 0
			b:SetPoint("LEFT", foot, "LEFT", PAD + inset, 0)
			b:SetPoint("RIGHT", foot, "RIGHT", -PAD - inset, 0)
			b:SetHeight(Theme.Kit() and 12 or 14)
			b:Show()
			if Theme.KitStatus(b) then
				b.psKitDrawn = true
			elseif b.psKitDrawn then
				-- Back from a game look: Hearth's bar as footBar made it.
				b:SetStatusBarTexture(STATUS_BAR)
				b:GetStatusBarTexture():SetTexCoord(0, 1, 0, 1)
				b.Bg:SetTexture(Theme.Media("white"))
				b.Bg:SetTexCoord(0, 1, 0, 1)
				b.Bg:SetVertexColor(0, 0, 0, 0.75)
				Theme.Border(b, 0.42, 0.329, 0.125, 1)
				b.psKitDrawn = nil
			end
		elseif rawget(foot, "Status") then
			foot.Status:Hide()
		end
		-- The tabs, painted again in the skin.
		for _, b in ipairs(tabButtons) do
			b:SetHeight(GF.StripH())
			GF.PaintTab(b)
		end
		-- Sized with the bar's text (guideWindow.barTextSize); Along the way's
		-- label on its toggle's middle (guideWindow.upSize).
		nav.Skip:SetWidth(floor(7 + 11 + 5 + nav.Skip.Label:GetStringWidth() + 8 + 0.5))
		along.Label:SetPoint("LEFT", along, "TOPLEFT", PAD, -UP_TOGGLE / 2)
	end

	-- A skin chosen while the window shows (or a variant drawn from another look):
	-- its sizes, then a fresh layout. The live window's: a copy's host draws it.
	if GF.live then
		Theme.OnChanged(function()
			if F and skinShown and skinShown ~= Theme.SkinId() .. "/" .. Theme.SkinKey() then
				GF.ApplySkin()
				GF.ApplyStyle()
			end
		end)
	end
end)
