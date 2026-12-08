-- The Characters page's Leveling view (its "Leveling" tab: alts.view
-- "leveling"): the play time each character spent on each level, from the
-- levels each one copies into its snapshot (Snapshot.lua, Alts.Leveling).
--
-- A grouped bar chart: one group per level, one bar per character in its
-- class colour (a second character of one class in a lighter or darker
-- shade), the time axis fitted to the levels shown. As many levels as fit at
-- a readable bar width are shown; the arrows page through the rest, the last
-- page full and ending on the last level. "All levels" lays levels 1 to 60 side
-- by side over the whole plot, bars packed tight, one hover per level. "Total
-- time" draws in the bars' place one line per character
-- through its play time to the end of each level, on that axis: over the bars
-- the two scales would read as one. Under the chart the characters to show
-- (the first MAX_SHOWN ticked; the others a tick away; dimmed with no level in
-- view) and, for the levels shown, a column per character with one: its time,
-- kills and quests, the quickest whole level marked.
-- Hovering a bar (its whole column) names the character, level, time, kills,
-- quests and total. Characters with no level saved are named in a note.
-- A character picked in the sidebar (LV.Focus) is ticked, in the last shown
-- one's place when MAX_SHOWN are, and the chart pages to its levels unless
-- one is in view; while it is in view (Render's focus) the others' bars and
-- lines fade, its name and table column stand out.
--
--   LV.Render(parent, width, list, y, focus) -> y below the view (View.lua's Render)
--   LV.Focus(key) -> the next Render ticks it and pages to it
--   LV.Hide()

local ADDON, ns = ...
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local Alts = ns.Alts
local L = ns.L
local max, min, floor, ceil, ipairs, pairs, format = math.max, math.min, math.floor, math.ceil, ipairs, pairs, string.format

if not (UI and W and W.SHELL and Alts) then return end

local totals = false -- chart modes for this session; no saved setting
local wide = false

local HEAD_H = 28 -- the pager and the switch above the chart
local PLOT_H = 180
local AXIS_W = 56 -- the time labels left of the plot
local AXIS_H = 20 -- the level labels under it
local BAR_W, BAR_MIN, BAR_GAP, GROUP_GAP = 12, 6, 1, 10
local MIN_LEVELS = 5 -- bars narrow down to BAR_MIN before fewer levels than this fit
local TICKS = 4
local CAP = 60 -- the level cap: "All levels" spans 1 to this
local WIDE_GAP = 3 -- at most, between levels in "All levels"
local MAX_SHOWN = 4 -- leave room for times, kills and quests in the table
local LEGEND_H = 22
local ROW_H = 34 -- a table row: the time, kills and quests under it
local LEVEL_COL = 56
local COL_MAX = 140
local DASH = "\226\128\147"
-- Time axis steps: the smallest that covers the tallest bar in TICKS.
local STEPS = { 60, 120, 300, 600, 900, 1200, 1800, 3600, 5400, 7200, 10800, 14400, 21600, 28800, 43200, 86400, 172800, 345600 }
-- A shade per visible character of the same class, including white (Priest).
local SHADES = { 1, 0.64, 0.82, 0.48 }

local LV = {}
UI.AltsLeveling = LV

local view
local picked = {} -- [key] = true | false: ticked or unticked this session
local first = 1 -- the index in the shown levels of the first level on the page
local want -- LV.Focus's character, for the next Render
local FADE = 0.3 -- the others' alpha while one is focused

local function duration(s) return ns.QoL.Duration(s) end

local function hex(c, text)
	return format("|cff%02x%02x%02x%s|r", floor(c[1] * 255 + 0.5), floor(c[2] * 255 + 0.5), floor(c[3] * 255 + 0.5), text)
end

-- Each character's colour by key, from the order of the characters with levels.
local function colours(chars)
	local out, n = {}, {}
	for _, e in ipairs(chars) do
		local r, g, b
		if e.class then r, g, b = Theme.ClassColor(e.class) end -- nil would give the player's colour
		if not r then r, g, b = Theme.Accent() end
		local c = e.class or ""
		local k = picked[e.key] and (n[c] or 0) + 1 or 1
		if picked[e.key] then n[c] = k end
		local dim = SHADES[k]
		out[e.key] = { r * dim, g * dim, b * dim }
	end
	return out
end

local function axis(top)
	for _, s in ipairs(STEPS) do
		if top <= s * TICKS then return s, max(1, ceil(top / s)) end
	end
	local s = STEPS[#STEPS]
	return s, ceil(top / s)
end

local function repaint()
	local AV = UI.AltsSection
	if AV and AV.Repaint then AV.Repaint() end
end

local function page(d)
	first = first + d * (view.perPage or 1) -- Render clamps it
	repaint()
end

local function pick(key, on)
	if on and not picked[key] and view.selectedCount >= MAX_SHOWN then return end
	picked[key] = on and true or false
	repaint()
end

local function pooled(list, i, make)
	local o = list[i]
	if not o then
		o = make()
		list[i] = o
	end
	return o
end

local function barEnter(self)
	self.Hi:Show()
	local s, e = self.psSplit, self.psEntry
	local lines = {
		format(L["Level %d"], self.psLevel) .. (s.partial and L[" (partial)"] or ""),
		{ left = L["Time"], right = duration(s.seconds) },
		{ left = L["Kills"], right = tostring(s.kills or 0) },
		{ left = L["Quests"], right = tostring(s.quests or 0) },
	}
	lines[#lines + 1] = { left = L["Recorded total"], right = duration(self.psTotal) }
	W.Tooltip(self, "ANCHOR_RIGHT", hex(self.psColour, e.name or "?"), lines)
end

local function barLeave(self)
	self.Hi:Hide()
	W.HideTooltip(self)
end

-- "All levels": a level's whole slot, every character in view with its time.
local function levelEnter(self)
	self.Hi:Show()
	local lvl, lines = self.psLevel, {}
	for _, e in ipairs(view.hover) do
		local s = e.splits[lvl]
		if s then
			lines[#lines + 1] = { left = hex(view.colour[e.key], e.name or "?"), right = duration(s.seconds) .. (s.partial and " *" or "") }
		end
	end
	W.Tooltip(self, "ANCHOR_RIGHT", format(L["Level %d"], lvl), lines)
end

local function build(parent)
	view = CreateFrame("Frame", nil, parent)
	view.Prev = W.IconButton(view, "chevron-left", 22, L["Earlier levels"], function() page(-1) end)
	view.Prev:SetPoint("TOPLEFT", view, "TOPLEFT", 0, -3)
	view.Range = W.Text(view, "small", "textDim")
	view.Next = W.IconButton(view, "chevron-right", 22, L["Later levels"], function() page(1) end)
	view.TotalsText = W.Text(view, "small", "text")
	view.TotalsText:SetPoint("TOPRIGHT", view, "TOPRIGHT", 0, -7)
	view.TotalsText:SetText(L["Total time"])
	view.Totals = W.Checkbox(view, function(c)
		totals = c:GetChecked() and true or false
		repaint()
	end)
	view.Totals:SetPoint("RIGHT", view.TotalsText, "LEFT", -6, 0)
	view.AllText = W.Text(view, "small", "text")
	view.AllText:SetPoint("RIGHT", view.Totals, "LEFT", -16, 0)
	view.AllText:SetText(L["All levels"])
	view.All = W.Checkbox(view, function(c)
		wide = c:GetChecked() and true or false
		repaint()
	end)
	view.All:SetPoint("RIGHT", view.AllText, "LEFT", -6, 0)
	view.Plot = CreateFrame("Frame", nil, view)
	view.Plot:SetPoint("TOPLEFT", view, "TOPLEFT", AXIS_W, -(HEAD_H + 8))
	view.Plot:SetHeight(PLOT_H)
	view.Base = W.Divider(view.Plot)
	view.Base:SetPoint("BOTTOMLEFT", view.Plot, "BOTTOMLEFT", 0, 0)
	view.Base:SetPoint("BOTTOMRIGHT", view.Plot, "BOTTOMRIGHT", 0, 0)
	view.grid, view.ticks, view.bars, view.hits, view.xlabels, view.lines, view.dots, view.legend, view.rows = {}, {}, {}, {}, {}, {}, {}, {}, {}
	view.Note = W.Text(view, "note", "textDim")
	view.Note:SetWordWrap(true)
	view.Note:SetJustifyV("TOP")
	view.Empty = W.Text(view, "note", "textMuted")
	view.Empty:SetWordWrap(true)
	view.Empty:SetJustifyV("TOP")
	view.Empty:SetPoint("TOPLEFT", view, "TOPLEFT", 0, -8)
	-- The focused character's table column (Render's focus), shaded.
	view.FocusCol = view:CreateTexture(nil, "BACKGROUND")
	view.FocusCol:SetTexture(Theme.Media("white"))
	W.Painter(view.FocusCol, function(t) t:SetVertexColor(Theme.Wash("selected")) end)
	view.FocusCol:Hide()
	view.Head = CreateFrame("Frame", nil, view)
	view.Head.Level = W.Text(view.Head, "small", "textDim")
	view.Head.Level:SetPoint("LEFT", view.Head, "LEFT", 0, 0)
	view.Head.Level:SetText(L["Level"])
	view.Head.names = {}
	view.Head.Rule = W.Divider(view.Head)
	view.Head.Rule:SetPoint("BOTTOMLEFT", view.Head, "BOTTOMLEFT", 0, 0)
	view.Head.Rule:SetPoint("BOTTOMRIGHT", view.Head, "BOTTOMRIGHT", 0, 0)
end

local function newBar()
	local b = CreateFrame("Button", nil, view.Plot)
	b.Hi = W.Tex(b, "BACKGROUND", "white")
	b.Hi:SetAllPoints(b)
	b.Hi:SetVertexColor(1, 1, 1, 0.08)
	b.Hi:Hide()
	b.Fill = W.Tex(b, "ARTWORK", "white")
	b.Fill:SetPoint("BOTTOMLEFT", b, "BOTTOMLEFT", 0, 0)
	b.Fill:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", 0, 0)
	b:SetScript("OnEnter", barEnter)
	b:SetScript("OnLeave", barLeave)
	return b
end

local function newHit()
	local h = newBar()
	h.Fill:Hide()
	h:SetFrameLevel(view.Plot:GetFrameLevel() + 2)
	h:SetScript("OnEnter", levelEnter)
	return h
end

local function newLegend()
	local it = CreateFrame("Button", nil, view)
	it:SetHeight(LEGEND_H)
	it.Check = W.Checkbox(it, function(c) pick(it.psKey, c:GetChecked()) end)
	it.Check:SetPoint("LEFT", it, "LEFT", 0, 0)
	it.Swatch = W.Tex(it, "ARTWORK", "white")
	it.Swatch:SetSize(10, 10)
	it.Swatch:SetPoint("LEFT", it.Check, "RIGHT", 6, 0)
	it.Name = W.Text(it, "small", "text")
	it.Name:SetPoint("LEFT", it.Swatch, "RIGHT", 4, 0)
	it:SetScript("OnClick", function(self) pick(self.psKey, not self.psOn) end)
	return it
end

local function newRow()
	local r = CreateFrame("Frame", nil, view)
	r:SetHeight(ROW_H)
	r.Level = W.Text(r, "small", "textDim")
	r.Level:SetPoint("TOPLEFT", r, "TOPLEFT", 0, -4)
	r.times, r.subs = {}, {}
	return r
end

local function cell(r, k)
	local t = r.times[k]
	if not t then
		t = W.Text(r, "small", "text")
		r.times[k] = t
		r.subs[k] = W.Text(r, "caption", "textDim")
	end
	return t, r.subs[k]
end

local function hideFrom(list, n)
	for i = n + 1, #list do list[i]:Hide() end
end

function LV.Hide()
	if view then view:Hide() end
end


function LV.Focus(key) want = key end

function LV.Render(parent, width, list, y, focus)
	if not view then build(parent); LV.frame = view end
	view:ClearAllPoints()
	view:SetPoint("TOPLEFT", parent, "TOPLEFT", W.SHELL.pad, -y)
	view:SetWidth(width)
	view:Show()

	local all = Alts.Leveling(list)
	local on = {}
	for i, e in ipairs(all.chars) do
		local p = picked[e.key]
		if p == nil then
			p = #on < MAX_SHOWN and i <= MAX_SHOWN
			picked[e.key] = p
		end
		if p and #on < MAX_SHOWN then on[#on + 1] = e else picked[e.key] = false end
	end
	view.selectedCount = #on
	-- A sidebar pick (LV.Focus): tick it, in the last shown one's place when
	-- MAX_SHOWN are, and page to it below.
	local jump
	if want then
		for _, e in ipairs(all.chars) do
			if e.key == want then jump = e end
		end
		if jump and not picked[want] then
			if #on >= MAX_SHOWN then picked[on[#on].key] = false end
			picked[want] = true
			on = {}
			for _, e in ipairs(all.chars) do
				if picked[e.key] and #on < MAX_SHOWN then on[#on + 1] = e end
			end
			view.selectedCount = #on
		end
		want = nil
	end
	local data = #on == #all.chars and all or Alts.Leveling(on)
	local colour = colours(all.chars)
	local missing = {}
	for i, e in ipairs(all.missing) do missing[i] = e.name or "?" end

	local any = #all.chars > 0
	for _, f in ipairs({ view.Prev, view.Next, view.Range, view.Totals, view.TotalsText, view.All, view.AllText, view.Plot, view.Head }) do f:SetShown(any) end
	view.Empty:SetShown(not any)
	if not any then
		view.Empty:SetWidth(width)
		view.Empty:SetText(L["No levels saved yet. A character saves each level when it reaches the next, with the XP tracker on (Settings > Quality of Life > Leveling), and shows here once it has logged in on this version."])
		hideFrom(view.legend, 0)
		hideFrom(view.rows, 0)
		hideFrom(view.ticks, 0)
		hideFrom(view.xlabels, 0)
		hideFrom(view.hits, 0)
		view.FocusCol:Hide()
		local h = 8 + floor(view.Empty:GetStringHeight() + 0.5)
		view.Note:ClearAllPoints()
		if #missing > 0 then
			view.Note:SetPoint("TOPLEFT", view, "TOPLEFT", 0, -(h + 8))
			view.Note:SetWidth(width)
			view.Note:SetText(format(L["No levels saved: %s."], table.concat(missing, ", ")))
			view.Note:Show()
			h = h + 8 + floor(view.Note:GetStringHeight() + 0.5)
		else
			view.Note:Hide()
		end
		view:SetHeight(h)
		return y + h + 8
	end

	-- The levels along the x axis (cols) and in the table (rowsLv). Paged: as
	-- many as fit at BAR_W, narrower down to BAR_MIN before fewer than
	-- MIN_LEVELS fit, the last page full. All levels: 1 to CAP, tight.
	local levels = data.levels
	local plotW = width - AXIS_W - 8
	local cols, rowsLv, bw, gap = {}, levels, BAR_W, BAR_GAP
	local pager = false
	if wide then
		for l = 1, max(CAP, levels[#levels] or 0) do cols[l] = l end
	else
		local function group(w) return max(1, #data.chars) * (w + BAR_GAP) - BAR_GAP + GROUP_GAP end
		while bw > BAR_MIN and floor(plotW / group(bw)) < MIN_LEVELS do bw = bw - 1 end
		local per = max(1, floor(plotW / group(bw)))
		view.perPage = per
		if jump then
			local at, seen = min(max(1, first), max(1, #levels - per + 1)), false
			for j = at, min(#levels, at + per - 1) do
				if jump.splits[levels[j]] then seen = true end
			end
			if not seen then
				for j, l in ipairs(levels) do
					if jump.splits[l] then first = j break end
				end
			end
		end
		first = min(max(1, first), max(1, #levels - per + 1))
		for j = first, min(#levels, first + per - 1) do cols[#cols + 1] = levels[j] end
		rowsLv = cols
		pager = #levels > per
		view.Prev:SetEnabled(first > 1)
		view.Next:SetEnabled(first + per - 1 < #levels)
	end
	-- The characters with a level on the x axis: a bar slot and a table column each.
	local inCols, vis, visKey = {}, {}, {}
	for _, l in ipairs(cols) do inCols[l] = true end
	for k, e in ipairs(data.chars) do
		for l in pairs(e.splits) do
			if inCols[l] then
				vis[#vis + 1] = k
				visKey[e.key] = true
				break
			end
		end
	end
	local n = #vis
	local fk = focus and visKey[focus] and focus or nil
	view.focusKey = fk
	local slot = plotW / max(1, #cols)
	if wide then
		gap = 0
		bw = (slot - min(WIDE_GAP, slot / 4)) / max(1, n)
	end
	view.Prev:SetShown(pager)
	view.Next:SetShown(pager)
	view.Range:ClearAllPoints()
	if pager then
		view.Range:SetPoint("LEFT", view.Prev, "RIGHT", 4, 0)
		view.Next:ClearAllPoints()
		view.Next:SetPoint("LEFT", view.Range, "RIGHT", 4, 0)
	else
		view.Range:SetPoint("TOPLEFT", view, "TOPLEFT", 0, -7)
	end
	local range = ""
	if #cols > 0 then range = #cols == 1 and format(L["Level %d"], cols[1]) or format(L["Levels %d\226\128\147%d"], cols[1], cols[#cols]) end
	view.Range:SetText(range)
	view.Totals:SetChecked(totals)
	view.All:SetChecked(wide)
	view.Plot:SetWidth(plotW)

	-- The time axis: the tallest bar (or total) in view.
	local top = 0
	for _, k in ipairs(vis) do
		local e = data.chars[k]
		for _, lvl in ipairs(cols) do
			local v = totals and data.totals[k][lvl] or (not totals and e.splits[lvl] and e.splits[lvl].seconds)
			if v and v > top then top = v end
		end
	end
	local step, nTicks = axis(top)
	local ymax = step * nTicks
	for t = 0, nTicks do
		local yy = floor(PLOT_H * t / nTicks + 0.5)
		local label = pooled(view.ticks, t + 1, function() return W.Text(view, "caption", "textDim") end)
		label:ClearAllPoints()
		label:SetPoint("RIGHT", view.Plot, "BOTTOMLEFT", -6, yy)
		label:SetText(t == 0 and "0" or duration(step * t))
		label:Show()
		if t > 0 then
			local g = pooled(view.grid, t, function() return W.Divider(view.Plot, false, 0.5) end)
			g:ClearAllPoints()
			g:SetPoint("BOTTOMLEFT", view.Plot, "BOTTOMLEFT", 0, yy)
			g:SetPoint("BOTTOMRIGHT", view.Plot, "BOTTOMRIGHT", 0, yy)
			g:Show()
		end
	end
	hideFrom(view.ticks, nTicks + 1)
	hideFrom(view.grid, nTicks)

	-- Bars (or the totals' points). Paged: each bar's column a hover target;
	-- all levels: each level's slot.
	local inner = n * (bw + gap) - gap
	local nb, nl, nd, nh, nx = 0, 0, 0, 0, 0
	local every = slot * 5 >= 24 and 5 or 10 -- all levels: a label every few
	local prev = {} -- [k] = x, y, level of the character's last point in view
	view.hover, view.colour = {}, colour
	for _, k in ipairs(vis) do view.hover[#view.hover + 1] = data.chars[k] end
	for j, lvl in ipairs(cols) do
		local gx = (j - 1) * slot + (slot - inner) / 2
		if not wide or lvl == 1 or lvl % every == 0 then
			nx = nx + 1
			local xl = pooled(view.xlabels, nx, function() return W.Text(view, "caption", "textDim") end)
			xl:ClearAllPoints()
			xl:SetPoint("TOP", view.Plot, "BOTTOMLEFT", (j - 0.5) * slot, -4)
			xl:SetText(tostring(lvl))
			xl:Show()
		end
		local has = false
		for pos, k in ipairs(vis) do
			local e = data.chars[k]
			local s = e.splits[lvl]
			if s then
				has = true
				local c = colour[e.key]
				local x = gx + (pos - 1) * (bw + gap)
				nb = nb + 1
				local b = pooled(view.bars, nb, newBar)
				b:ClearAllPoints()
				b:SetPoint("BOTTOMLEFT", view.Plot, "BOTTOMLEFT", x, 0)
				b:SetSize(bw, PLOT_H)
				b.psSplit, b.psEntry, b.psLevel, b.psColour, b.psTotal = s, e, lvl, c, data.totals[k][lvl]
				b:EnableMouse(not wide)
				local fa = (fk and e.key ~= fk) and FADE or 1
				b.Fill:SetVertexColor(c[1], c[2], c[3], (s.partial and 0.45 or 1) * fa)
				b.Fill:SetHeight(max(1, (s.seconds or 0) / ymax * PLOT_H))
				b.Fill:SetShown(not totals)
				b:Show()
				if totals then
					local px, py = x + bw / 2, data.totals[k][lvl] / ymax * PLOT_H
					nd = nd + 1
					local d = pooled(view.dots, nd, function() return W.Tex(view.Plot, "OVERLAY", "white") end)
					d:ClearAllPoints()
					d:SetSize(wide and 3 or 5, wide and 3 or 5)
					d:SetPoint("CENTER", view.Plot, "BOTTOMLEFT", px, py)
					d:SetVertexColor(c[1], c[2], c[3], fa)
					d:Show()
					local p = prev[k]
					if p and p[3] == lvl - 1 then
						nl = nl + 1
						local ln = pooled(view.lines, nl, function()
							local l = view.Plot:CreateLine(nil, "ARTWORK")
							l:SetTexture(Theme.Media("white"))
							l:SetThickness(2)
							return l
						end)
						ln:SetStartPoint("BOTTOMLEFT", view.Plot, p[1], p[2])
						ln:SetEndPoint("BOTTOMLEFT", view.Plot, px, py)
						ln:SetVertexColor(c[1], c[2], c[3], fa)
						ln:Show()
					end
					if not p then p = {}; prev[k] = p end
					p[1], p[2], p[3] = px, py, lvl
				end
			end
		end
		if wide and has then
			nh = nh + 1
			local h = pooled(view.hits, nh, newHit)
			h:ClearAllPoints()
			h:SetPoint("BOTTOMLEFT", view.Plot, "BOTTOMLEFT", (j - 1) * slot, 0)
			h:SetSize(slot, PLOT_H)
			h.psLevel = lvl
			h:Show()
		end
	end
	hideFrom(view.bars, nb)
	hideFrom(view.hits, nh)
	hideFrom(view.lines, nl)
	hideFrom(view.dots, nd)
	hideFrom(view.xlabels, nx)

	-- The characters: ticked ones in the chart and the table.
	local yy = HEAD_H + 8 + PLOT_H + AXIS_H + 8
	local x, dimmed = 0, false
	for i, e in ipairs(all.chars) do
		local it = pooled(view.legend, i, newLegend)
		local c = colour[e.key]
		local isOn = picked[e.key]
		if isOn == nil then isOn = i <= MAX_SHOWN end
		it.psKey, it.psOn = e.key, isOn
		it.Check:SetChecked(isOn)
		it:SetEnabled(isOn or n < MAX_SHOWN)
		it.Check:SetEnabled(isOn or n < MAX_SHOWN)
		it.Swatch:SetVertexColor(c[1], c[2], c[3], 1)
		it.Name:SetText(e.name or "?")
		W.Color(it.Name, e.key == fk and "accent" or ((isOn and not visKey[e.key]) and "textMuted" or "text"))
		if isOn and not visKey[e.key] then dimmed = true end
		local w = 18 + 6 + 10 + 4 + floor(it.Name:GetStringWidth() + 0.5) + 16
		if x > 0 and x + w > width then
			x = 0
			yy = yy + LEGEND_H
		end
		it:ClearAllPoints()
		it:SetPoint("TOPLEFT", view, "TOPLEFT", x, -yy)
		it:SetWidth(w)
		it:Show()
		x = x + w
	end
	hideFrom(view.legend, #all.chars)
	yy = yy + LEGEND_H + 6

	-- The note: who has no levels, what the marks mean.
	local notes = {}
	if #all.chars > MAX_SHOWN then notes[#notes + 1] = format(L["Compare up to %d characters. Untick one to choose another."], MAX_SHOWN) end
	if #data.chars == 0 then notes[#notes + 1] = L["Tick a character to show it."] end
	if dimmed then notes[#notes + 1] = L["A dimmed name has no level saved in this range."] end
	if #missing > 0 then notes[#notes + 1] = format(L["No levels saved: %s."], table.concat(missing, ", ")) end
	local partial = false
	for _, k in ipairs(vis) do
		for _, lvl in ipairs(cols) do
			local s = data.chars[k].splits[lvl]
			if s and s.partial then partial = true end
		end
	end
	if partial then notes[#notes + 1] = L["* partial: the tracker started partway through that level; a paler bar."] end
	if totals then notes[#notes + 1] = L["Total time counts each character's saved levels from its first."] end
	view.Note:ClearAllPoints()
	if #notes > 0 then
		view.Note:SetPoint("TOPLEFT", view, "TOPLEFT", 0, -yy)
		view.Note:SetWidth(width)
		view.Note:SetText(table.concat(notes, "\n"))
		view.Note:Show()
		yy = yy + floor(view.Note:GetStringHeight() + 0.5) + 10
	else
		view.Note:Hide()
	end

	-- The table: the levels in view with one saved, a column per character in view.
	local cw = n > 0 and min(COL_MAX, floor((width - LEVEL_COL) / n)) or 0
	local head = view.Head
	head:SetShown(n > 0)
	local headY
	if n > 0 then
		headY = yy
		head:ClearAllPoints()
		head:SetPoint("TOPLEFT", view, "TOPLEFT", 0, -yy)
		head:SetSize(width, 22)
		for p, k in ipairs(vis) do
			local e = data.chars[k]
			local fs = pooled(head.names, p, function() return W.Text(head, "small", "text") end)
			fs:ClearAllPoints()
			fs:SetPoint("LEFT", head, "LEFT", LEVEL_COL + (p - 1) * cw, 0)
			fs:SetWidth(cw - 6)
			fs:SetText(hex(colour[e.key], e.name or "?"))
			fs:Show()
		end
		hideFrom(head.names, n)
		yy = yy + 22 + 2
	end
	local nr = 0
	local focusP
	for _, lvl in ipairs(n > 0 and rowsLv or {}) do
		nr = nr + 1
		local r = pooled(view.rows, nr, newRow)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", view, "TOPLEFT", 0, -yy)
		r:SetWidth(width)
		r.Level:SetText(tostring(lvl))
		local fast = data.fastest[lvl]
		for p, k in ipairs(vis) do
			local e = data.chars[k]
			if e.key == fk then focusP = p end
			local t, sub = cell(r, p)
			t:ClearAllPoints()
			t:SetPoint("TOPLEFT", r, "TOPLEFT", LEVEL_COL + (p - 1) * cw, -4)
			t:SetWidth(cw - 6)
			sub:ClearAllPoints()
			sub:SetPoint("TOPLEFT", t, "BOTTOMLEFT", 0, -2)
			sub:SetWidth(cw - 6)
			local s = e.splits[lvl]
			local text
			if s then
				text = duration(s.seconds) .. (s.partial and " *" or "")
				sub:SetText(format(L["%d kills \194\183 %d quests"], s.kills or 0, s.quests or 0))
			else
				text = DASH
				sub:SetText("")
			end
			t:SetText(text)
			W.Color(t, fast == k and "accent" or (s and "text" or "textMuted"))
			t:Show()
			sub:Show()
		end
		for k = n + 1, #r.times do
			r.times[k]:Hide()
			r.subs[k]:Hide()
		end
		r:Show()
		yy = yy + ROW_H
	end
	hideFrom(view.rows, nr)
	-- The focused character's table column, shaded from its name down.
	if focusP and headY then
		view.FocusCol:ClearAllPoints()
		view.FocusCol:SetPoint("TOPLEFT", view, "TOPLEFT", LEVEL_COL + (focusP - 1) * cw - 4, -headY)
		view.FocusCol:SetSize(cw, yy - headY)
		view.FocusCol:Show()
	else
		view.FocusCol:Hide()
	end

	view:SetHeight(yy)
	return y + yy + 8
end
