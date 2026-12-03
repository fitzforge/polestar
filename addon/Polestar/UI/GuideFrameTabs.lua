-- The guide window's tab strip: one tab per open guide (UI/GuideFrame.lua).

local ADDON, ns = ...
ns.UI.GuideFrame.Part(function(GF)
	local UI, Theme, W, L, floor, max, min = ns.UI, ns.Theme, ns.Widgets, ns.L, math.floor, math.max, math.min
	local Engine, T, tabButtons = GF.Engine, GF.Text, GF.tabs
	local Anim = ns.Anim

	-- The window's parts and sizes, handed over by the core (GF.Bind).
	local F, strip
	local viewport, track, leftArrow, rightArrow
	local TAB_H, TAB_MAX_W
	GF.Bind(function(p, m)
		F, strip = p.F, p.strip
		TAB_H, TAB_MAX_W = m.TAB_H, m.TAB_MAX_W
	end)
	local compact = GF.Compact

	-- Compact mode keeps the strip, slim, while two guides or more are open
	-- (GF.StripShown): each tab its glyph, its title and its close, New tab at
	-- the strip's right; one guide open, the navigator names it and no strip
	-- shows.
	local SLIM_H = 18
	local slim = compact
	function GF.StripH() return slim() and min(SLIM_H, TAB_H) or TAB_H end

	---------------------------------------------------------------------------
	-- Tab strip
	---------------------------------------------------------------------------

	-- counts: with each tab's done and total (Engine.GetTabs), which only a tab's
	-- tooltip shows: the strip leaves them out on its every repaint.
	local function tabsOf(E, counts)
		if not (E and E.GetTabs) then return nil, nil end
		local ok, tabs, active = pcall(E.GetTabs, counts)
		if not ok or type(tabs) ~= "table" then return nil, nil end
		return tabs, active
	end

	local function tabMenu(self)
		local E = Engine()
		local i = self.psIndex
		local tabs = tabsOf(E) or {}
		local vertical = self.psStyle == "strip" -- side-strip tabs stack top to bottom
		local items = {
			-- The picker loads into the active tab, so this tab becomes the active one first.
			{ text = L["Choose guide"], icon = "search", onClick = function()
				if E.SelectTab and not self.psActive then E.SelectTab(i) end
				UI.ShowPicker()
			end },
			{ text = L["Close tab"], icon = "close", onClick = function() E.CloseTab(i) end },
			{ text = vertical and L["Move up"] or L["Move left"], icon = vertical and "chevron-up" or "chevron-left", disabled = i <= 1, onClick = function() E.MoveTab(i, i - 1) end },
			{ text = vertical and L["Move down"] or L["Move right"], icon = vertical and "chevron-down" or "chevron-right", disabled = i >= #tabs, onClick = function() E.MoveTab(i, i + 1) end },
		}
		local reopen = GF.ReopenItem()
		if reopen then table.insert(items, 3, reopen) end
		W.ShowMenu(self, items, self.psMenuAt or { point = "TOPLEFT", relPoint = "BOTTOMLEFT", x = 0, y = -2 })
	end

	-- A tab's clicks and tooltip, for every tab style's buttons (UI/TabStyles/TabStyles.lua):
	-- the button carries psIndex, psActive, psTitle, psMeta and psExperimental.
	local function tabClick(self, button)
		local E = Engine()
		if not E then return end
		if button == "RightButton" then return tabMenu(self) end
		if button == "MiddleButton" and E.CloseTab then return E.CloseTab(self.psIndex) end
		if E.SelectTab and not self.psActive then E.SelectTab(self.psIndex) end
	end

	-- The tab strip's tooltips (a tab's, its close, New tab) open above their
	-- owner, and under it where the screen's top would cut them: the game
	-- pushes a tooltip that does not fit above down over its owner (#4369).
	local function tipFitsAbove(owner)
		local top, screenTop = owner:GetTop(), UIParent:GetTop()
		if not (top and screenTop and GameTooltip) then return true end
		return top * owner:GetEffectiveScale() + GameTooltip:GetHeight() * GameTooltip:GetEffectiveScale()
			<= screenTop * UIParent:GetEffectiveScale()
	end
	local function tipAbove(owner, title, lines)
		W.Tooltip(owner, "ANCHOR_TOP", title, lines)
		if not tipFitsAbove(owner) then W.Tooltip(owner, "ANCHOR_BOTTOM", title, lines) end
	end
	-- A W.IconButton's own tooltip (psTip, which W.SimpleTip opens above it), from its psOnEnter.
	local function iconTipAbove(b)
		if b.psTip and not tipFitsAbove(b) then W.Tooltip(b, "ANCHOR_BOTTOM", b.psTip, b.psTipLines) end
	end
	GF.TipAbove, GF.IconTipAbove = tipAbove, iconTipAbove

	local function tabTip(self, anchor)
		local lines = {}
		if self.psMeta and self.psMeta ~= "" then lines[#lines + 1] = self.psMeta end
		-- One of Polestar's experimental guides: in the chip's purple.
		if self.psExperimental then lines[#lines + 1] = { L["Experimental"], Theme.Color("experimental") } end
		local t = (tabsOf(Engine(), true) or {})[self.psIndex]
		local total = t and (t.total or t.stepCount)
		if t and t.done and total and total > 0 then lines[#lines + 1] = string.format(L["%d of %d steps done"], t.done, total) end
		lines[#lines + 1] = { L["Right-click for tab options"], Theme.Accent() }
		if (anchor or "ANCHOR_TOP") == "ANCHOR_TOP" then
			tipAbove(self, self.psTitle or "", lines)
		else
			W.Tooltip(self, anchor, self.psTitle or "", lines)
		end
		GF.HoverIn()
	end
	GF.TabMenu, GF.TabClick, GF.TabTip = tabMenu, tabClick, tabTip

	-- A tab's label: the title, then its level range in a dimmer string. The
	-- range tells same-named guides apart, so it keeps its width and the title
	-- truncates, clear of the close button at the right (TAB_CLOSE_PAD; a skin's
	-- guideTabClosePad).
	-- Too narrow for the range and a few letters of the title, the range
	-- gives way: a range with no name tells nothing. With no room at all,
	-- the tab is its glyph alone.
	local TAB_TEXT_X = 27 -- the label's left edge: the glyph's inset, width and gap
	local TAB_RANGE_GAP = 4
	local TAB_TITLE_MIN = 36 -- a few letters and the ellipsis
	local TAB_CLOSE_PAD = 20
	-- The close button at rest: faint, so players find it; in full under the
	-- pointer (a skin's guideTabCloseRest). The slim strip's smaller glyph
	-- rests stronger, so it still reads as a close.
	local TAB_CLOSE_REST, SLIM_CLOSE_REST = 0.35, 0.55
	local function closeRest()
		local rest = Theme.Metric("guideTabCloseRest", TAB_CLOSE_REST)
		return slim() and max(SLIM_CLOSE_REST, rest) or rest
	end
	GF.TabCloseRest = closeRest
	local function layoutTab(b)
		-- A skin whose tab outline stands in from the tab's sides (WoW Forever's,
		-- metric guideTabInset) keeps the close button and the text inside it.
		local room = b:GetWidth() - TAB_TEXT_X - Theme.Metric("guideTabClosePad", TAB_CLOSE_PAD) - Theme.Metric("guideTabInset", 0)
		local rangeW = b.psRange and (floor(b.Range:GetStringWidth() + 1) + TAB_RANGE_GAP) or 0
		local fits = rangeW + min(b.psTitleW, TAB_TITLE_MIN) <= room
		local titleW = max(0, min(b.psTitleW, room - (fits and rangeW or 0)))
		b.Label:SetShown(titleW >= 1)
		if titleW >= 1 then b.Label:SetWidth(titleW) end
		b.Range:SetShown(b.psRange and fits or false)
		b.Range:ClearAllPoints()
		b.Range:SetPoint("LEFT", b.Icon, "RIGHT", 6 + (titleW >= 1 and titleW + TAB_RANGE_GAP or 0), 0)
	end

	-- With ui.growUp and ui.barsBottom the tab strip and navigator sit at the
	-- bottom, by the edge the window is pinned to, with the progress foot above
	-- the navigator. Otherwise the order runs strip, navigator, body, foot.
	local function barsBottom()
		return ns.Get("ui.growUp") and ns.Get("ui.barsBottom") and true or false
	end

	local CHEVRON_W, WHEEL_STEP = 18, 48
	local function scrollTo(want, animate)
		local target = max(0, min(viewport.psLimit, want))
		local from = viewport:GetHorizontalScroll() or 0
		viewport.psGoal = target
		W.SetIconState(leftArrow, false, target > 0)
		W.SetIconState(rightArrow, false, target < viewport.psLimit)
		Anim.To(viewport, "value", from, target, animate and from ~= target and Anim.FAST or 0, "out")
	end

	local function wheel(_, delta)
		if viewport.psLimit > 0 then scrollTo(viewport.psGoal - delta * WHEEL_STEP, true) end
	end

	local function makeStrip()
		viewport = CreateFrame("ScrollFrame", nil, strip)
		if viewport.SetClipsChildren then viewport:SetClipsChildren(true) end
		viewport:SetScript("OnMouseWheel", wheel)
		viewport.psLimit, viewport.psGoal = 0, 0
		viewport.psOnValue = function(self, value) self:SetHorizontalScroll(value) end
		track = CreateFrame("Frame", nil, viewport)
		track:SetSize(1, 1)
		track:SetPoint("TOPLEFT", viewport, "TOPLEFT")
		viewport:SetScrollChild(track)
		leftArrow = W.IconButton(strip, "chevron-left", CHEVRON_W, L["Move left"], function()
			scrollTo(viewport.psGoal - max(WHEEL_STEP, viewport:GetWidth() - 32), true)
		end, 10)
		rightArrow = W.IconButton(strip, "chevron-right", CHEVRON_W, L["Move right"], function()
			scrollTo(viewport.psGoal + max(WHEEL_STEP, viewport:GetWidth() - 32), true)
		end, 10)
		strip:SetScript("OnMouseWheel", wheel)
		strip.ScrollViewport, strip.ScrollLeft, strip.ScrollRight = viewport, leftArrow, rightArrow
	end

	local function tabButton(i)
		local b = tabButtons[i]
		if b then return b end
		b = CreateFrame("Button", nil, strip)
		b:SetHeight(TAB_H)
		b:RegisterForClicks("LeftButtonUp", "RightButtonUp", "MiddleButtonUp")
		b.Selected = b:CreateTexture(nil, "BACKGROUND")
		b.Selected:SetTexture(Theme.Media("white"))
		b.Selected:SetAllPoints(b)
		W.Painter(b.Selected, function(t) t:SetVertexColor(Theme.Wash("hover")) end)
		W.Hover(b, 0.7)
		b.Bar = b:CreateTexture(nil, "OVERLAY")
		b.Bar:SetTexture(Theme.Media("white"))
		b.Bar:SetHeight(2)
		local edge = barsBottom() and "TOP" or "BOTTOM"
		b.Bar:SetPoint(edge .. "LEFT", b, edge .. "LEFT", 0, 0)
		b.Bar:SetPoint(edge .. "RIGHT", b, edge .. "RIGHT", 0, 0)
		W.Color(b.Bar, "accent")
		b.Icon = b:CreateTexture(nil, "ARTWORK")
		b.Icon:SetSize(12, 12)
		b.Icon:SetPoint("LEFT", b, "LEFT", 9, 0)
		b.Label = GF.SizeAs(T(b, "small", "textDim"), "bar")
		b.Label:SetPoint("LEFT", b.Icon, "RIGHT", 6, 0)
		b.Range = GF.SizeAs(T(b, "small", "textMuted"), "bar")
		b.Close = W.IconButton(b, "close", 16, L["Close tab"], function(self)
			local E = Engine()
			if E and E.CloseTab then E.CloseTab(self:GetParent().psIndex) end
		end, 9)
		b.Close:SetPoint("RIGHT", b, "RIGHT", -3, 0)
		-- The game's looks draw a tab's close art at one size (Theme.KitIconButton).
		b.Close.psTabClose = true
		Theme.KitIconButton(b.Close)
		b.Close:SetAlpha(closeRest())
		b.Close.psOnEnter = function(c) c:SetAlpha(1); iconTipAbove(c) end
		b.Close.psOnLeave = function(c) if not c:GetParent():IsMouseOver() then c:SetAlpha(closeRest()) end end
		b:SetScript("OnMouseWheel", wheel)
		b.Close:SetScript("OnMouseWheel", wheel)
		-- Its parts for a skin's hooks.guideTab (Skin API 2), made once.
		b.psParts = { selected = b.Selected, bar = b.Bar, label = b.Label, range = b.Range, icon = b.Icon, close = b.Close }
		b:SetScript("OnClick", tabClick)
		b:SetScript("OnEnter", function(self)
			self.Close:SetAlpha(1)
			tabTip(self, "ANCHOR_TOP")
		end)
		b:SetScript("OnLeave", function(self)
			if not self.Close:IsMouseOver() then self.Close:SetAlpha(closeRest()) end
			W.HideTooltip(self)
		end)
		tabButtons[i] = b
		return b
	end

	-- A tab's glyph (chrome, the house style): a planned guide's own (UI.GuideGlyph, where the addon has it), a
	-- profession guide's (UI.ProfessionGlyph; a paired guide's carries the second profession as a corner badge),
	-- else its guide's category glyph, as the picker draws it.
	local function tabIcon(t, guide)
		local own = UI.GuideGlyph and UI.GuideGlyph(t.guideId)
		if own then return own end
		guide = guide or (ns.Guides and ns.Guides.Get and ns.Guides.Get(t.guideId)) or nil
		return UI.ProfessionGlyph(guide) or UI.CategoryIcon(guide or t.category, true)
	end

	-- A tab's facts on its button `b`, from the tab `t` (Engine.GetTabs):
	-- psTitle, psMeta, psExperimental, psRange ("(1-10)" or nil) and psIcon (a media name).
	function GF.TabFacts(b, t)
		b.psTitle = t.title or t.guideId
		-- The tab's guide as the registry knows it, else as the tab gives it
		-- (a copy's sample tab, which no registry holds).
		local G = ns.Guides
		local guide = G and G.Get and G.Get(t.guideId) or (t.minLevel and t) or nil
		b.psMeta = guide and UI.GuideMeta(guide) or nil
		b.psExperimental = G and G.IsExperimental and G.IsExperimental(guide) or nil
		local lv = guide and UI.GuideRange(guide)
		b.psRange = lv and ("(" .. lv .. ")") or nil
		b.psIcon = tabIcon(t, guide)
	end

	-- A tab's glyph (texture t of tab b), in the accent on the active tab.
	function GF.PaintTabIcon(t, b, active)
		t:SetTexture(Theme.Media(b.psIcon))
		W.Color(t, active and "accent" or "textMuted")
	end

	-- The underline style's strip (guideWindow.tabStyle "underline"); the
	-- other styles draw in UI/TabStyles (GF.RenderTabStyle).
	function GF.RenderTabs()
		if not F then return end
		if not viewport then makeStrip() end
		local tabs, active = tabsOf(Engine())
		local n = tabs and #tabs or 0
		strip.psCount = n
		-- The room left of New tab (strip.Add): after the last tab, or the
		-- slim strip's right end.
		local thin = slim()
		local tabH = GF.StripH()
		local addW = thin and tabH or 24
		local avail = F:GetWidth() - 2 - addW - (thin and 4 or 6)
		-- The active tab gets the room to read its title; the rest share the remainder.
		local share = n > 0 and floor(avail / n) or 0
		local activeW, otherW = share, share
		if n >= 2 and active then
			activeW = min(TAB_MAX_W, max(share, floor(avail * (n == 2 and 0.55 or 0.42))))
			otherW = floor((avail - activeW) / (n - 1))
		end
		activeW, otherW = min(TAB_MAX_W, activeW), min(TAB_MAX_W, otherW)
		local minTab = thin and 108 or 116
		local overflowing = GF.Docked() and n > 2 and n * minTab > avail
		local viewW = max(1, avail - (overflowing and 2 * CHEVRON_W or 0))
		if GF.Docked() and n > 2 and not overflowing then
			activeW = min(activeW, avail - minTab * (n - 1))
			otherW = min(TAB_MAX_W, floor((avail - activeW) / (n - 1)))
		end
		local viewChanged = viewport:GetWidth() ~= viewW
		viewport:ClearAllPoints()
		viewport:SetPoint("BOTTOMLEFT", strip, "BOTTOMLEFT", 1 + (overflowing and CHEVRON_W or 0), 0)
		viewport:SetSize(viewW, tabH)
		leftArrow:SetPoint("RIGHT", viewport, "LEFT", 0, 0)
		rightArrow:SetPoint("LEFT", viewport, "RIGHT", 0, 0)
		leftArrow:SetShown(overflowing)
		rightArrow:SetShown(overflowing)
		viewport:EnableMouseWheel(overflowing)
		strip:EnableMouseWheel(overflowing)
		local tabParent = overflowing and track or strip
		local x, activeStart, activeEnd = overflowing and 0 or 1, nil, nil
		for i = 1, n do
			local t = tabs[i]
			local b = tabButton(i)
			b.psIndex = i
			b.psActive = i == active
			GF.TabFacts(b, t)
			-- The slim strip (compact mode) leaves out the levels.
			if thin then b.psRange = nil end
			b.Label:SetText(b.psTitle)
			b.Label:SetWidth(0) -- unbound, to measure the whole title
			b.psTitleW = floor(b.Label:GetStringWidth() + 1)
			b:SetHeight(tabH)
			b.Range:SetText(b.psRange or "")
			W.Color(b.Label, b.psActive and "text" or "textMuted")
			W.Color(b.Range, b.psActive and "textDim" or "textMuted")
			GF.PaintTabIcon(b.Icon, b, b.psActive)
			b.Selected:SetShown(b.psActive and not GF.Transparent())
			b.Bar:SetShown(b.psActive)
			GF.PaintTab(b)
			local w = b.psActive and activeW or otherW
			if overflowing then w = min(viewW, b.psActive and minTab + 22 or minTab) end
			-- A lone tab takes the room its title and range need, up to the strip,
			-- in every look: never "The Barre…" beside an empty strip.
			if n == 1 then
				local need = TAB_TEXT_X + b.psTitleW + (b.psRange and floor(b.Range:GetStringWidth() + 1) + TAB_RANGE_GAP or 0)
					+ Theme.Metric("guideTabClosePad", TAB_CLOSE_PAD) + Theme.Metric("guideTabInset", 0)
				w = min(avail, max(w, need))
			end
			b:SetWidth(w)
			layoutTab(b)
			b:ClearAllPoints()
			if b:GetParent() ~= tabParent then b:SetParent(tabParent) end
			b:SetPoint("BOTTOMLEFT", tabParent, "BOTTOMLEFT", x, 0)
			b:EnableMouseWheel(overflowing)
			b.Close:EnableMouseWheel(overflowing)
			if b.psActive then activeStart, activeEnd = x, x + w end
			x = x + w
			b:Show()
		end
		for i = n + 1, #tabButtons do tabButtons[i]:Hide() end
		track:SetSize(max(viewW, x), tabH)
		if viewport.UpdateScrollChildRect then viewport:UpdateScrollChildRect() end
		local limit = overflowing and max(0, x - viewW) or 0
		local previous = viewport.psLimit
		viewport.psLimit = limit
		local selected = active and tabs and tabs[active] and tabs[active].guideId
		local follow = viewport.psSelected ~= selected or viewport.psActiveIndex ~= active or viewChanged or limit ~= previous
		viewport.psSelected, viewport.psActiveIndex = selected, active
		local target = min(limit, viewport.psGoal)
		if follow and limit > 0 and activeStart then
			if activeStart < target then target = activeStart
			elseif activeEnd > target + viewW then target = activeEnd - viewW end
		end
		if follow or viewport.psGoal ~= target then scrollTo(target, not viewChanged and previous > 0 and limit > 0) end
		strip.Add:ClearAllPoints()
		strip.Add:SetSize(addW, addW)
		if thin or overflowing then
			strip.Add:SetPoint("RIGHT", strip, "BOTTOMRIGHT", -3, tabH / 2)
		else
			strip.Add:SetPoint("LEFT", strip, "BOTTOMLEFT", x + 2, tabH / 2)
		end
		local full = n >= 6
		W.SetIconState(strip.Add, false, not full)
		strip.Add.psTip = full and L["Six tabs is the limit"] or L["Open a guide in a new tab"]
	end

	-- The open tabs as menu entries: each guide with its levels, the one in
	-- view checked; a click switches to it. Then New tab and Reopen closed tab.
	function GF.TabListItems()
		local E = Engine()
		local tabs, active = tabsOf(E)
		local items, G = {}, ns.Guides
		for i, t in ipairs(tabs or {}) do
			local guide = G and G.Get and G.Get(t.guideId) or (t.minLevel and t) or nil
			local lv = guide and UI.GuideRange(guide)
			local text = (t.title or t.guideId) .. (lv and ("  |c" .. Theme.Hex("textMuted") .. "(" .. lv .. ")|r") or "")
			items[#items + 1] = { text = text, icon = tabIcon(t, guide), checked = i == active,
				onClick = function() if E.SelectTab and i ~= active then E.SelectTab(i) end end }
		end
		items[#items + 1] = { separator = true }
		local n = tabs and #tabs or 0
		items[#items + 1] = { text = L["Open in new tab"], icon = "plus", disabled = not (E and E.OpenTab) or n >= (E.MAX_TABS or 6),
			onClick = function() UI.ShowPicker({ newTab = true }) end }
		local reopen = GF.ReopenItem and GF.ReopenItem()
		if reopen then items[#items + 1] = reopen end
		return items
	end

	function GF.TabsOf(E) return tabsOf(E) end

	GF.BarsBottom = barsBottom
end)
