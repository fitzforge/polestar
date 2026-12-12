-- The profession and reputation kinds' regions in the guide window (docs/DESIGN.md, "The Guide Window"; the
-- contract in docs/ARCHITECTURE.md, "Guide kind regions"; the models in Core/KindCraft.lua).
--
-- Profession: steps a first-timer follows, drawn as the leveling view's goal rows (GF.NewGoalRow). The slim skill
-- line on top ("Blacksmithing 12 / 75", "Not learned yet"; a paired guide's two such lines stacked, gathering first,
-- in every mode and layout, as its single guides draw theirs); then the step: a train, learn, buy or go-to step is
-- the step's own rows (UI/GuideFrameRegions.lua, "step"); a get step is "Get 200 Rough Stone 64/200" with a row
-- per way its goals allow, picked like an option (a radio mark), each with one button ("Guide me"; the Auction
-- House's "Buy list" at an open Auction House, else "Guide me" too, the arrow to the nearest auctioneer of the
-- character's side: a longer label cut the way's own words) and
-- a short line ("Wool Cloth from Blackrock Grunt  ·  about 25 min for the rest", "136 more, about 14s at your last
-- search"). A way that gathers in areas (Mine it, Gather it, Kill and skin it), taken, lists up to three of them under
-- it, best first and marked: the area's name ("Best" after it), "12 veins  ·  safe from 8  ·  4 min" and a small
-- Guide me (the player's pick, kept by the Engine); with none safe yet "No safe veins yet  ·  Durotar from level 8";
-- with the pick mined out "Try Bael'dun Digsite next" first. A gathering step that levels the skill ("areas")
-- shows its skill goal's row and the same rows under its way; under the areas, which kinds' spawns the maps show
-- and their switch;
-- a craft step is "Craft Rough Sharpening Stone until 35" with the recipe's icon, the client's skill-up arrow,
-- "about 42 to go" and Open <Profession> (the window's one secure button). Under it one folded row, the shopping
-- list: the section's materials, have / need, and "Buy the whole list"; its line's button opens the whole list's
-- window (UI/AuctionBuys.lua). Reputation: the standing meter, the turn-in
-- card, More reputation.
--
-- Compact mode: the skill line, the step's rows without the ways' rows (a gathering row: one line, its area's pin,
-- name and minutes), no shopping list. Every colour is a Theme
-- token; the rows are the goals area's own, so each look paints them its own way; the shopping list's rows go to
-- the skin's guideKindRow hook and the meter to guideMeter. Nothing here builds a string while the window is being
-- resized: `paint` writes the text on a render, `layout` measures and anchors.

local ADDON, ns = ...
ns.UI.GuideFrame.Part(function(GF)
	local UI, Theme, W, L = ns.UI, ns.Theme, ns.Widgets, ns.L
	local ceil, floor, max, min, format = math.ceil, math.floor, math.max, math.min, string.format
	-- No-break spaces before the dot: a wrapped line ends on the dot, never starts with it.
	local DOT = "\194\160\194\160\194\183  "
	-- The addons a price can come from (Materials.Price's source), by their own names.
	local PRICE_FROM = { auctionator = "Auctionator", broker = "Forever Price Broker", profiteer = "Forever Profiteer", tsm = "TSM" }
	local PAD, TEXT_X = 14, 38
	GF.Bind(function(_, m) PAD, TEXT_X = m.PAD, m.TEXT_X end)

	local function E() return GF.Engine() end
	local function M() return ns.Materials end
	local function KC() return ns.KindCraft end
	local function C() return ns.Compat end
	local function hexed(token, text) return "|c" .. Theme.Hex(token) .. tostring(text) .. "|r" end
	local function itemHex(item, text)
		local q = C().GetItemQuality and C().GetItemQuality(item)
		local hx = q and q >= 2 and C().ItemQualityHex and C().ItemQualityHex(q) or Theme.Hex("item")
		return "|c" .. hx .. tostring(text) .. "|r"
	end
	local function guideId()
		local e = E()
		local g = e and e.GetGuide and e.GetGuide()
		return g and g.id
	end
	local function narrow(width) return width < 300 end
	local function stepShown()
		local e = E()
		return e and e.GetStepIndex and e.GetStepIndex()
	end

	local function glyph(parent, verb, size, color)
		local t = parent:CreateTexture(nil, "ARTWORK")
		t:SetTexture(Theme.VerbIcon(verb))
		t:SetSize(size or 14, size or 14)
		W.Color(t, color or "textDim")
		return t
	end

	-- An item tile: its icon in a 1px edge of its quality (textMuted below Uncommon); the game's tooltip,
	-- Shift-click links it.
	local function tile(parent, size)
		local b = CreateFrame("Button", nil, parent)
		b:SetSize(size, size)
		-- Not a gamepad stop: its row is.
		b.psPadSkip = true
		b.Edge = b:CreateTexture(nil, "BORDER")
		b.Edge:SetTexture(Theme.Media("white"))
		b.Edge:SetAllPoints(b)
		b.Icon = b:CreateTexture(nil, "ARTWORK")
		b.Icon:SetPoint("TOPLEFT", b, "TOPLEFT", 1, -1)
		b.Icon:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -1, 1)
		b.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		b:SetScript("OnEnter", function(self) if self.psItem then W.ItemTip(self, self.psItem) end end)
		b:SetScript("OnLeave", function(self) W.TipHide(self) end)
		b:SetScript("OnClick", ns.Hook("click GuideFrameKindCraft b", function(self) if self.psItem and IsModifiedClick and IsModifiedClick("CHATLINK") then W.ItemClick(self.psItem) end end))
		return b
	end
	local function setTile(b, item, verb)
		b.psItem = item
		local icon = item and C().ItemIcon and C().ItemIcon(item)
		if icon then
			b.Icon:SetTexture(icon)
			b.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
			b.Icon:SetVertexColor(1, 1, 1, 1)
			W.Uncolor(b.Icon)
		else
			b.Icon:SetTexture(Theme.VerbIcon(verb or "craft"))
			b.Icon:SetTexCoord(0, 1, 0, 1)
			W.Color(b.Icon, "textDim")
		end
		local q = item and C().GetItemQuality and C().GetItemQuality(item)
		if q and q >= 2 and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[q] then
			local t = ITEM_QUALITY_COLORS[q]
			W.Uncolor(b.Edge)
			b.Edge:SetVertexColor(t.r, t.g, t.b, 0.9)
		else
			W.Color(b.Edge, "border")
		end
	end

	-- In the transparent window the cards draw no ground, as the window draws none.
	local function bareIn(frame)
		-- So does a card a layout set on a card of its own (psHosted: GF.LayoutRegions), never a card in a card.
		local host = frame:GetParent()
		local want = (GF.Transparent() or (host and host.psHosted)) and true or nil
		if frame.psBare ~= want then
			frame.psBare = want
			Theme.Repaint(frame)
		end
	end

	-- The 2px accent bar of the card the step works on.
	local function accentBar(parent)
		local t = parent:CreateTexture(nil, "ARTWORK", nil, 2)
		t:SetTexture(Theme.Media("white"))
		t:SetWidth(2)
		t:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, 0)
		t:SetPoint("BOTTOMLEFT", parent, "BOTTOMLEFT", 0, 0)
		W.Color(t, "accent")
		return t
	end

	-- A meter's bar: the track, the stretch still to go lit at 30 % of the accent, the fill.
	local function meterBar(parent, h)
		local bar = CreateFrame("Frame", nil, parent)
		bar:SetHeight(h)
		bar.Track = bar:CreateTexture(nil, "BACKGROUND")
		bar.Track:SetTexture(Theme.Media("white"))
		bar.Track:SetAllPoints(bar)
		W.Painter(bar.Track, function(t) t:SetVertexColor(Theme.Wash("progress")) end)
		bar.Seg = bar:CreateTexture(nil, "BORDER")
		bar.Seg:SetTexture(Theme.Media("white"))
		W.Color(bar.Seg, "accent", 0.3)
		bar.Fill = bar:CreateTexture(nil, "ARTWORK")
		bar.Fill:SetTexture(Theme.Media("white"))
		W.Color(bar.Fill, "accent")
		return bar
	end
	local function placeBar(bar, w, frac, seg, done)
		bar:SetWidth(max(1, w))
		local fw = max(0.01, w * min(1, max(0, frac or 0)))
		bar.Fill:ClearAllPoints()
		bar.Fill:SetPoint("TOPLEFT", bar, "TOPLEFT", 0, 0)
		bar.Fill:SetPoint("BOTTOMLEFT", bar, "BOTTOMLEFT", 0, 0)
		bar.Fill:SetWidth(fw)
		-- Under 2% the fill would be a lone dot beside the name ("Mining •———" at rank 1), read as a bullet: none.
		bar.Fill:SetShown((frac or 0) >= 0.02)
		W.Color(bar.Fill, done and "success" or "accent")
		local a, b = seg and seg[1] or 0, seg and seg[2] or 0
		bar.Seg:ClearAllPoints()
		if b > a then
			bar.Seg:SetPoint("TOPLEFT", bar, "TOPLEFT", floor(w * a + 0.5), 0)
			bar.Seg:SetPoint("BOTTOMLEFT", bar, "BOTTOMLEFT", floor(w * a + 0.5), 0)
			bar.Seg:SetWidth(max(0.01, w * (b - a)))
			bar.Seg:Show()
		else
			bar.Seg:Hide()
		end
	end

	-- Leads the arrow to a goal of step s (index gi): the step is looked at first when it is not the one shown.
	local function guideTo(s, gi)
		local e = E()
		if not (e and s) then return end
		if e.GetStepIndex and e.GetStepIndex() ~= s and e.Goto then e.Goto(s) end
		if gi and e.AimGoal then e.AimGoal(s, gi) end
		if ns.Nav and ns.Nav.ReleaseTarget then ns.Nav.ReleaseTarget() end
		if GF.UpdateTargets then GF.UpdateTargets() end
	end

	-- A goal row of a region (GF.NewGoalRow). Its first few units take no mouse: side tabs stand over the window's
	-- left edge (UI/TabStyles), and a step's rows here sit high in the window, beside them.
	local EDGE = 4
	local SPAWN_SWITCH = 0.8 -- the spawns line's switch, of a settings row's
	local function regionRow(f)
		local r = GF.NewGoalRow(f)
		r:SetHitRectInsets(EDGE, 0, 0, 0)
		return r
	end

	-- A region's button at a goal row's right edge, in the middle of the row, with room above and below it (a look's
	-- button may take the mouse a little past its edges); the row's text wraps clear of it, and a count column (the
	-- row's own or a skin's) stands left of it (GF.MeasureRow reads `psButtonRight`).
	local function rowButton(row, b, width)
		b:ClearAllPoints()
		b:SetPoint("RIGHT", row, "RIGHT", -PAD, 0)
		local shown = b:IsShown()
		row.psButtonRight = shown and (PAD + b:GetWidth() + 8) or nil
		local h = GF.MeasureRow(row, width)
		return shown and max(h, floor(b:GetHeight() + 16 + 0.5)) or h
	end
	-- A button that gave way to its glyph (fitButton) back to its label.
	local function unfit(b)
		if not b.psFitIcon then return end
		b.psFitIcon, b.psTip = nil, nil
		b.Label:Show()
		if b.psFitGlyph then b.psFitGlyph:Hide() end
		W.SetButtonText(b, b.Label:GetText())
	end
	-- An area row's sub-line (r.psSubs, fullest first): the first that keeps one line beside the row's button as it is
	-- now, else the first that keeps two, else the last (its words wrap).
	local function pickSub(row, b, width)
		local subs = row.psSubs
		if not (subs and subs[1] and row.Sub:IsShown()) then return end
		local two
		for _, s in ipairs(subs) do
			UI.SetCounted(row.Sub, s)
			rowButton(row, b, width)
			local lh, h = row.Sub:GetLineHeight(), row.Sub:GetStringHeight()
			if not (lh and lh > 0) or h <= lh * 1.5 then return end
			if not two and h <= lh * 2.5 then two = s end
		end
		UI.SetCounted(row.Sub, two or subs[#subs])
	end
	-- rowButton for a labelled button that gives way: where its label would push the row's text past two lines, its
	-- sub-line past its own lines (one, or one per line it was given), or cut a one-line text (`oneLine`), it shows
	-- the glyph `icon` alone (a Media/UI name) with `tip` as its tooltip; `force`: the glyph alone whatever the room
	-- (a list whose other row gave way: its buttons stay alike). Measured, never by mode.
	-- GF.FitButton(row, b, width, icon, tip, oneLine, force) -> the row's height, and true when it shows the glyph.
	local function fitButton(row, b, width, icon, tip, oneLine, force)
		unfit(b)
		local h = rowButton(row, b, width)
		if not b:IsShown() then return h, false end
		local over = force
		if not over then
			local lh = row.Text:GetLineHeight()
			over = (lh and lh > 0 and row.Text:GetStringHeight() > lh * 2.5) or (oneLine and row.Text:IsTruncated())
		end
		local sub = row.Sub and row.Sub:IsShown() and row.Sub or nil
		if not over and sub then
			local sh, lines = sub:GetLineHeight(), select(2, (sub:GetText() or ""):gsub("\n", "")) + 1
			over = sh and sh > 0 and sub:GetStringHeight() > sh * (lines + 0.5)
		end
		if not over then return h, false end
		local g = b.psFitGlyph
		if not g then
			g = b:CreateTexture(nil, "OVERLAY")
			g:SetSize(14, 14)
			g:SetPoint("CENTER", b, "CENTER", 0, 0)
			b.psFitGlyph = g
		end
		g:SetTexture(Theme.Media(icon))
		W.Color(g, "buttonText")
		g:Show()
		b.Label:Hide()
		b.psFitIcon, b.psTip = true, tip
		b:SetWidth(30)
		return rowButton(row, b, width), true
	end
	GF.FitButton = fitButton

	---------------------------------------------------------------------------
	-- Meter: the skill (one slim line; a paired guide's two) or the standing
	---------------------------------------------------------------------------

	-- A meter line's name: its whole width (unbounded, rounded up: a width a hair under the text cuts its last
	-- letter), beside a bar of BAR_MIN or more when the line has room for both; else the bar gives way, and the
	-- name keeps whole up to `room` (what is left of the line before the numbers). -> the name's width, the bar's
	-- (0: none)
	local BAR_MIN = 24
	local function nameAndBar(fs, shared, room)
		local full = ceil(fs:GetUnboundedStringWidth())
		if full + BAR_MIN <= shared then return full, shared - full end
		return min(full, max(40, room)), 0
	end

	-- The skill line's numbers: the current one larger ("title" over "label"); in super compact both as the goal
	-- rows' count column ("goal" at the goal size, as "0/43" under it), "Not learned yet" in the label's.
	local function numberFont(fs, role, k)
		if fs.psRole ~= role then
			fs.psRole = role
			Theme.Font(fs, role)
		end
		Theme.SetFontScale(fs, k)
	end
	local function numberFonts(r)
		local small = GF.Minimal()
		local k = small and GF.Num("goalSize") or 1
		numberFont(r.Value, small and "goal" or "title", k)
		local frac = small and (r.Max:GetText() or ""):find("^/")
		numberFont(r.Max, frac and "goal" or "label", frac and k or 1)
	end
	-- The numbers' right edge, and the value's lift over the smaller cap: in super compact the goal rows' count
	-- column's edge (measureRow, PAD - 4), one font.
	local function numRight() return GF.Minimal() and PAD - 4 or PAD end
	local function valueLift() return GF.Minimal() and 0 or 1 end
	-- A slim line of a paired guide's skill, as the single guide's line: its glyph, name, bar, rank / max.
	local function pairRow(parent)
		local r = CreateFrame("Frame", nil, parent)
		r.Glyph = glyph(r, "skill", 14)
		r.Name = W.Text(r, "name", "skill")
		r.Value = W.Text(r, "title", "text")
		r.Max = W.Text(r, "label", "textDim")
		r.Bar = meterBar(r, 3)
		return r
	end
	-- What a paired guide's meter says: a line each.
	local function paintPair(f, m)
		for i, sub in ipairs(m.pair) do
			local r = f.PairRows[i]
			UI.SetArtOrGlyph(r.Glyph, UI.ProfessionIcon(sub.skillLine), "icon-skill", sub.done and "success" or "textDim")
			W.Color(r.Name, sub.nameKind or "skill")
			local learned = sub.learned ~= false
			r.Name:SetText(sub.name or "")
			r.Value:SetText(learned and tostring(sub.value) or "")
			-- "N/M" as every count, never "1 / 75".
			r.Max:SetText(learned and ("/" .. tostring(sub.max)) or L["Not learned yet"])
			GF.Hook("guideMeter", f, { kind = sub.kind, frac = sub.frac, bar = r.Bar, pair = i })
		end
	end
	-- The two lines in every mode (the single guide's line is the same in compact mode).
	local function layoutPair(f, m, width)
		local textX = PAD + 22
		-- The lines that draw a bar share their columns: names, then the bars, then the ranks, so the bars line up. A
		-- skill not learned yet draws no bar: "Not learned yet" at its right. The names keep whole (measured unbounded,
		-- rounded up) beside bars of BAR_MIN or more; where the line is too short for both, the bars give way.
		local full, maxW, valW, notW, learned = 0, 0, 0, 0, false
		for i, r in ipairs(f.PairRows) do
			numberFonts(r)
			full = max(full, ceil(r.Name:GetUnboundedStringWidth()))
			if m.pair[i].learned ~= false then
				learned = true
				maxW = max(maxW, r.Max:GetStringWidth())
				valW = max(valW, r.Value:GetStringWidth())
			else
				notW = max(notW, ceil(r.Max:GetUnboundedStringWidth()))
			end
		end
		local nameW = min(full, max(40, width - PAD - textX - 8 - max(notW, learned and maxW + 3 + valW or 0)))
		local rowH, y = 26, 0
		for i, r in ipairs(f.PairRows) do
			local sub = m.pair[i]
			r:ClearAllPoints()
			r:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -y)
			r:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, -y)
			r:SetHeight(rowH)
			r.Glyph:ClearAllPoints()
			r.Glyph:SetPoint("LEFT", r, "LEFT", PAD, 0)
			r.Name:ClearAllPoints()
			r.Name:SetPoint("LEFT", r, "LEFT", textX, 0)
			r.Name:SetWidth(nameW)
			r.Max:ClearAllPoints()
			r.Max:SetPoint("RIGHT", r, "RIGHT", -numRight(), -1)
			r.Value:ClearAllPoints()
			r.Value:SetPoint("RIGHT", r.Max, "LEFT", 0, valueLift())
			local bx = textX + nameW + 10
			local bw = width - PAD - maxW - valW - 3 - 10 - bx
			r.Bar:ClearAllPoints()
			r.Bar:SetPoint("LEFT", r, "LEFT", bx, 0)
			r.Bar:SetShown(bw >= BAR_MIN and sub.learned ~= false)
			placeBar(r.Bar, bw, sub.frac, nil, false)
			y = y + rowH
		end
		return y
	end

	GF.RegisterRegion("meter", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Glyph = glyph(f, "skill", 14)
			-- The window's own strings: outlined on the world, where super compact sets the line over the goal.
			f.Name = GF.Text(f, "name", "skill")
			f.Value = GF.Text(f, "title", "text")
			f.Max = GF.Text(f, "label", "textDim")
			f.Rank = W.Text(f, "label", "textDim")
			f.Bar = meterBar(f, 3)
			f.Line = W.Text(f, "small", "textDim")
			-- A paired guide's two skills: two slim lines, the single's.
			f.PairRows = { pairRow(f), pairRow(f) }
			for _, r in ipairs(f.PairRows) do r:Hide() end
			return f
		end,
		model = function(view, kind)
			local e = E()
			return e and e.KindModel and e.KindModel("meter", view, kind)
		end,
		paint = function(f, m, mode)
			f.psModel = m
			-- One skill's widgets, or a paired guide's (the single's go quiet).
			local pair = m.pair ~= nil
			if f.psPair ~= pair then
				f.psPair = pair
				for _, w in ipairs({ f.Glyph, f.Name, f.Value, f.Max }) do w:SetShown(not pair) end
				if pair then
					f.Rank:Hide()
					f.Bar:Hide()
					f.Line:Hide()
				end
				for _, r in ipairs(f.PairRows) do r:SetShown(pair) end
			end
			if pair then
				paintPair(f, m)
				return
			end
			-- A skill wears its profession's own icon (UI.ProfessionIcon: Mining's pickaxe), a standing the glyph.
			local art = m.kind == "skill" and UI.ProfessionIcon(m.skillLine) or nil
			UI.SetArtOrGlyph(f.Glyph, art, m.kind == "rep" and "icon-rep" or "icon-skill", m.done and "success" or "textDim")
			W.Color(f.Name, m.nameKind or "skill")
			if m.kind == "skill" and m.learned == false then
				f.Name:SetText(m.name or "")
				f.Value:SetText("")
				f.Max:SetText(L["Not learned yet"])
			elseif m.kind == "rep" then
				f.Name:SetText((mode == "compact" and m.known and m.rank) or m.name or "")
				f.Value:SetText(m.known and ns.Thousands(m.value) or tostring(m.value or ""))
				f.Max:SetText(m.known and ("/ " .. ns.Thousands(m.max)) or "")
			else
				f.Name:SetText(m.name or "")
				f.Value:SetText(tostring(m.value))
				-- "N/M" as every count (its current number larger), never "1 / 75".
				f.Max:SetText("/" .. tostring(m.max))
			end
			f.Rank:SetText(m.kind == "rep" and m.rank or "")
			local ln = m.line or {}
			local text = ""
			if m.kind == "rep" and m.known then
				if m.done and m.rank then
					text = format(L["%s reached"], m.rank)
				elseif ln.reached and ln.target then
					text = format(L["%s reached"], ln.target)
				elseif ln.next and ln.turnins then
					text = format(L["%s to %s  \194\183  about %d turn-ins"], ns.Thousands(ln.toNext), ln.next, ln.turnins)
				elseif ln.next then
					text = format(L["%s to %s"], ns.Thousands(ln.toNext), ln.next)
				end
			end
			f.Line:SetText(text)
			f.Line:SetShown(mode ~= "compact" and text ~= "")
			GF.Hook("guideMeter", f, { kind = m.kind, frac = m.frac, seg = m.seg, bar = f.Bar })
		end,
		layout = function(f, m, width, mode)
			if m.pair then return layoutPair(f, m, width, mode) end
			-- Super compact: a plain line over the goal (GF.LiftRegions), as the journey's: the glyph, the name, the
			-- value and the cap at the right; under it the bar the whole width, from the glyph to the right edge.
			if GF.StarInRow() then
				local h = 24
				numberFonts(f)
				f.Glyph:ClearAllPoints()
				f.Glyph:SetPoint("LEFT", f, "TOPLEFT", PAD, -h / 2)
				f.Name:ClearAllPoints()
				f.Name:SetPoint("LEFT", f, "TOPLEFT", PAD + 22, -h / 2)
				f.Max:ClearAllPoints()
				f.Max:SetPoint("RIGHT", f, "TOPRIGHT", -PAD, -h / 2)
				f.Value:ClearAllPoints()
				f.Value:SetPoint("RIGHT", f.Max, "LEFT", m.kind == "skill" and 0 or -3, 0)
				f.Name:SetWidth(max(40, width - PAD - 22 - PAD - f.Max:GetStringWidth() - f.Value:GetStringWidth() - 13))
				f.Max:Show()
				f.Rank:Hide()
				f.Line:Hide()
				f.Bar:ClearAllPoints()
				f.Bar:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, -h)
				f.Bar:SetShown(m.learned ~= false)
				placeBar(f.Bar, width - 2 * PAD, m.frac, m.seg, m.done or (m.line and m.line.reached))
				return h + 3 + 3
			end
			local x = PAD
			f.Glyph:ClearAllPoints()
			f.Name:ClearAllPoints()
			f.Value:ClearAllPoints()
			f.Max:ClearAllPoints()
			f.Rank:ClearAllPoints()
			f.Bar:ClearAllPoints()
			numberFonts(f)
			local maxW = f.Max:GetStringWidth()
			local valW = f.Value:GetStringWidth()
			local rankW = (f.Rank:GetText() or "") ~= "" and f.Rank:GetStringWidth() + 6 or 0
			local textX = x + 22
			local done = m.done or (m.line and m.line.reached)
			-- The skill is one slim line in every mode: its name, a bar, the value and the cap.
			if mode == "compact" or m.kind == "skill" then
				local h = 26
				f.Glyph:SetPoint("LEFT", f, "TOPLEFT", x, -h / 2)
				f.Name:SetPoint("LEFT", f, "TOPLEFT", textX, -h / 2)
				f.Max:SetPoint("RIGHT", f, "TOPRIGHT", -numRight(), -h / 2 - 1)
				f.Value:SetPoint("RIGHT", f.Max, "LEFT", m.kind == "skill" and 0 or -3, valueLift())
				-- The name and the bar share what the numbers leave (a gap of 10 after each).
				local shared = width - PAD - maxW - valW - 3 - 10 - textX - 10
				local nameW, bw = nameAndBar(f.Name, shared, shared + 12)
				f.Name:SetWidth(nameW)
				f.Max:Show()
				f.Rank:Hide()
				local bx = textX + nameW + 10
				f.Bar:SetPoint("LEFT", f, "TOPLEFT", bx, -h / 2)
				f.Bar:SetShown(bw > 0 and m.learned ~= false)
				placeBar(f.Bar, bw, m.frac, m.seg, done)
				f.Line:Hide()
				return h
			end
			f.Glyph:SetPoint("TOPLEFT", f, "TOPLEFT", x, -12)
			f.Name:SetPoint("TOPLEFT", f, "TOPLEFT", textX, -9)
			f.Max:SetPoint("TOPRIGHT", f, "TOPRIGHT", -PAD, -12)
			-- The name keeps whole: where the rank and the numbers leave it too little room, the cap ("/ 3,000")
			-- gives way first (the line under the bar says what is left to the next rank), then the rank.
			local full = ceil(f.Name:GetUnboundedStringWidth())
			local room = width - textX - PAD - maxW - valW - rankW - 12
			local showMax, showRank = true, rankW > 0
			if full > room then showMax, room = false, room + maxW + 3 end
			if full > room and showRank then showRank, room = false, room + rankW end
			f.Max:SetShown(showMax)
			f.Value:SetPoint("BOTTOMRIGHT", f.Max, showMax and "BOTTOMLEFT" or "BOTTOMRIGHT", showMax and -3 or 0, 0)
			f.Rank:SetPoint("BOTTOMRIGHT", f.Value, "BOTTOMLEFT", -6, 0)
			f.Rank:SetShown(showRank)
			f.Name:SetWidth(max(40, min(full, room)))
			local bw = width - textX - PAD
			f.Bar:SetPoint("TOPLEFT", f, "TOPLEFT", textX, -31)
			f.Bar:Show()
			placeBar(f.Bar, bw, m.frac, m.seg, done)
			local h = 31 + 3
			if f.Line:IsShown() then
				f.Line:ClearAllPoints()
				f.Line:SetPoint("TOPLEFT", f, "TOPLEFT", textX, -(h + 6))
				f.Line:SetWidth(bw)
				h = h + 6 + f.Line:GetStringHeight()
			end
			return floor(h + 8 + 0.5)
		end,
	})

	---------------------------------------------------------------------------
	-- The craft step's row
	---------------------------------------------------------------------------

	-- The recipe's colour as the client's own profession window marks it: its skill-up arrows (Blizzard_Professions'
	-- recipe list: Professions-Icon-Skill-High for orange, -Medium for yellow, -Low for green; none for grey). Where
	-- the client has no such art, our chevron in the colour's token. The arrows are 13 x 15, their size in the client's
	-- atlas table (UiTextureAtlasMember), as its recipe list draws them, inline after the recipe's name.
	local COLOUR_TOKEN = { orange = "craftOrange", yellow = "craftYellow", green = "craftGreen", grey = "craftGrey" }
	local SKILL_UP = { orange = "Professions-Icon-Skill-High", yellow = "Professions-Icon-Skill-Medium", green = "Professions-Icon-Skill-Low" }
	local SKILL_UP_W, SKILL_UP_H = 13, 15
	local function skillUpAtlas(colour)
		local atlas = SKILL_UP[colour]
		return atlas and C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo(atlas) and atlas or nil
	end
	-- "" for grey / no colour.
	local function skillUpMarkup(colour)
		if not SKILL_UP[colour] then return "" end
		local atlas = skillUpAtlas(colour)
		if atlas then return format("|A:%s:%d:%d|a", atlas, SKILL_UP_H, SKILL_UP_W) end
		local r, g, b = Theme.Color(COLOUR_TOKEN[colour])
		return format("|T%s:12:12:0:0:64:64:0:64:0:64:%d:%d:%d|t", Theme.Media("chevron-up"), floor(r * 255 + 0.5), floor(g * 255 + 0.5), floor(b * 255 + 0.5))
	end
	GF.KindSkillUp = skillUpMarkup

	-- What the arrow means, a line of the craft row's tooltip in the arrow's colour (goalTooltip's `colourNote`): the
	-- row hovers as its recipe, the arrow with it. A literal key each (the translations' check finds only those).
	local function colourNote(colour)
		local text = colour == "orange" and L["Orange: every craft gives a point"] or colour == "yellow" and L["Yellow: most crafts give a point"]
			or colour == "green" and L["Green: few crafts give a point"] or nil
		return text and { text, Theme.Color(COLOUR_TOKEN[colour]) } or nil
	end

	-- Open <Profession>. What shows on the row is an ordinary button (`row.psOpen`, painted and laid out with the
	-- row); the click is a secure spell button's (the window's only one) that lives outside the window's frame tree,
	-- as the name targets' do (UI/NameTargets.lua): under a holder the client hides in combat, placed over the row's
	-- button in UIParent's own coordinates out of combat, so the window moves, hides and repaints freely in a fight.
	-- The live window's alone; a copy's button does nothing.
	local secure, holder
	local function locked() return InCombatLockdown and InCombatLockdown() end
	local function secureButton()
		if secure or not GF.live or locked() then return secure end
		holder = CreateFrame("Frame", nil, UIParent, "SecureHandlerStateTemplate")
		holder:SetSize(1, 1)
		if RegisterStateDriver then RegisterStateDriver(holder, "visibility", "[combat] hide; show") end
		secure = CreateFrame("Button", "PolestarOpenProfession", holder, "SecureActionButtonTemplate")
		secure:RegisterForClicks("AnyUp", "AnyDown")
		secure:SetAttribute("type", "spell")
		secure:Hide()
		-- Its look is the row's button under it: the hover lights that one.
		-- Without its words (the narrow and compact window) the icon says what it opens.
		secure:SetScript("OnEnter", function(self)
			local v = self.psSlot
			if not v then return end
			v.psLit = true
			W.Color(v.Label, "text")
			if v.psIconOnly and v.psSpell then W.Tooltip(self, GF.TooltipAnchor and GF.TooltipAnchor() or "ANCHOR_RIGHT", format(L["Open %s"], v.psSpell)) end
		end)
		secure:SetScript("OnLeave", function(self)
			local v = self.psSlot
			if v then v.psLit = nil; W.Color(v.Label, "buttonText") end
			W.HideTooltip(self)
		end)
		return secure
	end
	-- The secure button over the row's (`slot`), or hidden. Out of combat only.
	local function placeSecure(slot)
		if locked() then return end
		local b = secureButton()
		if not b then return end
		if not (slot and slot:IsVisible() and slot.psSpell) or (slot.GetEffectiveAlpha and slot:GetEffectiveAlpha() <= 0) then
			b:Hide()
			return
		end
		if b:GetAttribute("spell") ~= slot.psSpell then b:SetAttribute("spell", slot.psSpell) end
		b.psSlot = slot
		local left, top = slot:GetLeft(), slot:GetTop()
		if not (left and top) then b:Hide(); return end
		local scale = slot:GetEffectiveScale() / UIParent:GetEffectiveScale()
		local width, height = slot:GetWidth() * scale, slot:GetHeight() * scale
		left, top = left * scale, top * scale
		if b.psLeft ~= left or b.psTop ~= top or b.psWidth ~= width or b.psHeight ~= height then
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top)
			b:SetSize(width, height)
			b.psLeft, b.psTop, b.psWidth, b.psHeight = left, top, width, height
		end
		local strata, level = slot:GetFrameStrata(), slot:GetFrameLevel() + 2
		if b:GetFrameStrata() ~= strata then b:SetFrameStrata(strata) end
		if b:GetFrameLevel() ~= level then b:SetFrameLevel(level) end
		if not b:IsShown() then b:Show() end
	end
	-- Its row gone (Polestar hidden, the window closed, the step changed) while a fight kept it from moving: it goes
	-- once it can, never waiting over nothing. Hiding Polestar out of combat hides it at once (the row's OnHide).
	if GF.live then
		local function settle()
			if secure and secure:IsShown() and not locked() and not (secure.psSlot and secure.psSlot:IsVisible()) then secure:Hide() end
		end
		ns.On("POLESTAR_HIDDEN", settle)
		ns.RegisterEvent("PLAYER_REGEN_ENABLED", settle)
	end
	-- The row's button: built with the row; its text, its spell, shown or not.
	local function openSlot(parent)
		local b = CreateFrame("Button", nil, parent)
		b:SetHeight(22)
		b.Label = W.Text(b, "label", "buttonText")
		b.Label:SetPoint("CENTER", b, "CENTER", 0, 0)
		b.Icon = b:CreateTexture(nil, "ARTWORK")
		b.Icon:SetSize(16, 16)
		b.Icon:SetPoint("CENTER", b, "CENTER", 0, 0)
		b.psTextButton = true
		Theme.Skin(b, "button")
		-- A click is the secure button's over it; with the gamepad, A clicks that one through an override
		-- binding (UI/GamepadGuide.lua), never from code.
		b:SetScript("OnClick", ns.Hook("click GuideFrameKindCraft b", function() end))
		-- The mouse goes to the secure button over it, never to this one.
		b:EnableMouse(false)
		b.psPadRedirect = GF.live and "PolestarOpenProfession" or nil
		-- It follows the window as it moves (a few times a second while it shows), out of combat.
		b:SetScript("OnUpdate", ns.Hook("update GuideFrameKindCraft b", function(self, elapsed)
			self.psWait = (self.psWait or 0) - elapsed
			if self.psWait > 0 then return end
			self.psWait = 0.2
			if GF.live then placeSecure(self) end
		end))
		b:SetScript("OnHide", function(self) if GF.live and secure and secure.psSlot == self then placeSecure(nil) end end)
		return b
	end
	local function setOpen(b, spell, show, iconOnly)
		if show and spell then
			b.psSpell = spell
			b.Label:SetText(format(L["Open %s"], spell))
			b.Label:SetShown(not iconOnly)
			b.psIconOnly = iconOnly and true or nil
			-- The profession's own icon (its spell's, once learned); our anvil only where the client gives none.
			local icon = iconOnly and C().SpellIcon and C().SpellIcon(spell)
			if icon then
				b.Icon:SetTexture(icon)
				b.Icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
				W.Uncolor(b.Icon)
				b.Icon:SetVertexColor(1, 1, 1, 1)
			else
				b.Icon:SetTexture(Theme.VerbIcon("craft"))
				b.Icon:SetTexCoord(0, 1, 0, 1)
				W.Color(b.Icon, "buttonText")
			end
			b.Icon:SetShown(iconOnly)
			b:SetWidth(iconOnly and 30 or floor(b.Label:GetStringWidth() + 2 * Theme.Metric("buttonPad", 16) + 0.5))
			b:Show()
		else
			b.psSpell = nil
			b:Hide()
		end
	end

	-- A skill goal's row in a profession guide: `text` the step's action ("Mine Copper and Tin", KindCraft's
	-- GatherTitle with no "until 125": the count says it), its count ("20/125") in the row's count column (paintRow's
	-- goal.countText), never inline where a wrapped line could split it from its words; no bar of its own under the
	-- skill line's. The row's own view (r.psSkillGoal), reading the goal's fields. `art`: an icon a region gives it
	-- (GF.GoalIcon). -> the view to paint
	function GF.SkillRowGoal(r, gv, art, text)
		local g = r.psSkillGoal
		if not g then
			g = { psMeta = {} }
			r.psSkillGoal = g
		end
		g.psMeta.__index = gv
		setmetatable(g, g.psMeta)
		local p = gv.progress
		g.progress = false
		g.countText = p and p.max and format("%d/%d", min(p.cur or 0, p.max), p.max) or nil
		g.countFull = p and p.max and (p.cur or 0) >= p.max or nil
		g.art = art
		g.text = text
		if text then g.subjectKind = false else g.subjectKind = nil end
		return g
	end
	-- A gathering step's action row (KindCraft's `title`, `where`, `item`): the step's action in its title's words, the
	-- count, what it yields as its icon (the profession's own icon is the skill line's alone), the title's facts on the
	-- line under it and where its spell is ("Fishing: Professions tab (K by default)") in its tooltip (GF.SpellWhere):
	-- the card's header, which would say it all again, steps aside (GuideFrame.lua). A paired gathering step draws a row
	-- per skill (the areas region's `m.rows`); only while a skill's kinds are not known yet is it one row in the step's
	-- title words (`m.goals`: both goal views), counting each skill on a line of its own, "31/50" over "20/50", a count
	-- met in the success colour while the other is still to go, both met the whole column.
	function GF.PaintGatherRow(r, gv, m, title)
		local icon = m.item and C().ItemIcon and C().ItemIcon(m.item) or nil
		local g = GF.SkillRowGoal(r, gv, icon, m.title)
		if m.goals and #m.goals > 1 then
			local parts, all = {}, true
			for i, v in ipairs(m.goals) do
				local p = v.progress
				local met = v.status == "done" or (p and p.max and (p.cur or 0) >= p.max) or false
				local text = p and p.max and format("%d/%d", min(p.cur or 0, p.max), p.max) or (met and "\226\156\147" or "-")
				parts[i] = met and ("|c" .. Theme.Hex("success") .. text .. "|r") or text
				all = all and met
			end
			g.countText = table.concat(parts, "\n")
			g.countFull = all or nil
		end
		GF.PaintGoalRow(r, g, true, title)
		local facts, hint = GF.SpellWhere(m.where)
		r.psWhereTip = hint
		if facts and not r.Sub:IsShown() then
			UI.SetCounted(r.Sub, facts)
			r.Sub:Show()
		end
	end

	GF.RegisterRegion("stretch", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Row = regionRow(f)
			f.Row.psOpen = openSlot(f.Row)
			f.Row.psGoal = {}
			return f
		end,
		model = function(view, kind)
			local e = E()
			return e and e.KindModel and e.KindModel("stretch", view, kind)
		end,
		paint = function(f, m)
			f.psModel = m
			local r = f.Row
			-- A skill-only step's row (KindCraft's skillRow): the step's action, "Mine Copper and Tin until 125  20/125",
			-- wearing what it yields (GF.PaintGatherRow); no Open button.
			if m.skill then
				GF.PaintGatherRow(r, m.skill, m, true)
				r.psOpenOn = false
				return
			end
			-- The craft's own goal view, never the skill goal's the row may have shown before.
			local g = r.psCraft or {}
			r.psCraft = g
			g.t, g.index, g.status = "craft", m.goalIndex, m.done and "done" or "active"
			g.subject, g.subjectKind, g.item, g.spell = m.name, m.item and "item" or "spell", m.item, m.recipe
			-- "Craft Rough Sharpening Stone  ^" with the skill toward the stretch's end ("1/25") in the count column:
			-- the text never says "until 25" too. The caret: the recipe's difficulty now (the client's skill-up colour).
			local mark = not m.done and skillUpMarkup(m.colour) or ""
			-- Two no-break spaces: the arrow wraps with the recipe's last word, never alone on a line of its own.
			g.text = format(L["Craft %s"], m.name) .. (mark ~= "" and "\194\160\194\160" .. mark or "")
			g.colourNote = mark ~= "" and colourNote(m.colour) or nil
			g.countText = m.moveOn and format("%d/%d", min(m.rank or 0, m.moveOn), m.moveOn) or nil
			g.countFull = m.done or (m.moveOn and (m.rank or 0) >= m.moveOn) or nil
			-- The row wears the recipe's icon (its item's, else its spell's) and hovers as it: GF.GoalIcon, GF.RecipeSpell.
			GF.PaintGoalRow(r, g, not m.done, true)
			-- About how many crafts the skill still takes to the move-on (whatever made its points so far), then
			-- "M made" once the recipe's casts were counted; before the skill is learned, that it comes first.
			local sub
			if m.learned == false and m.spell then
				sub = format(L["Learn %s first"], m.spell)
			elseif not m.done then
				local left = m.left and m.left > 0 and format(L["about %d to go"], m.left) or nil
				local made = m.made and m.made > 0 and format(L["%d made"], m.made) or nil
				sub = left and made and (left .. DOT .. made) or left or made
			end
			UI.SetCounted(r.Sub, sub or "")
			r.Sub:SetShown(sub ~= nil)
			r.psOpenOn = m.learned ~= false and not m.done
		end,
		layout = function(f, m, width, mode)
			local r = f.Row
			local iconOnly = mode == "compact" or narrow(width)
			setOpen(r.psOpen, m.spell, r.psOpenOn, iconOnly)
			local h = rowButton(r, r.psOpen, width)
			-- The button's label never pushes the row's text past two lines ("Craft Rough / Sharpening Stone / until
			-- 25" beside "Open Blacksmithing"): measured, it gives way to the profession's icon alone.
			local lh = r.Text:GetLineHeight()
			if not iconOnly and r.psOpenOn and lh and lh > 0 and r.Text:GetStringHeight() > lh * 2.5 then
				setOpen(r.psOpen, m.spell, r.psOpenOn, true)
				h = rowButton(r, r.psOpen, width)
			end
			r:SetHeight(h)
			r:ClearAllPoints()
			r:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
			r:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)
			r:Show()
			return h
		end,
	})

	---------------------------------------------------------------------------
	-- A get step: "Get 200 Rough Stone" and its ways
	---------------------------------------------------------------------------

	-- Sets a material's way (Materials.SetWay): "buy" | "gather".
	local function setWay(item, way)
		local Mt, id = M(), guideId()
		if Mt and id then Mt.SetWay(id, item, way) end
	end

	-- Whether an open Auction House can take a search (Materials.CanSearch: the game's own window or Auctionator's):
	-- the Auction House way's button then reads Buy list and starts it.
	local function searchable()
		local Mt = M()
		return Mt and Mt.CanSearch and Mt.CanSearch() and Mt.Search and true or false
	end

	-- Puts `count` of item on the buy list: the game's search at an open Auction House, Auctionator's list when it
	-- is installed, and Polestar's own list at the Auction House (UI/AuctionBuys.lua). -> true when it searched.
	local function buyList(list)
		local Mt = M()
		if not (Mt and list[1]) then return false end
		if searchable() then
			Mt.Search(list[1].item, list[1].count)
			return true
		end
		if Mt.AuctionatorLoaded and Mt.AuctionatorLoaded() and Mt.ToAuctionator then
			local e = E()
			local g = e and e.GetGuide and e.GetGuide()
			Mt.ToAuctionator(g and g.title or "Polestar", list)
		end
		if UI.AuctionBuys and UI.AuctionBuys.CheckGuide then UI.AuctionBuys.CheckGuide(guideId()) end
		return false
	end

	-- A way's words, a literal key each (the translations' check finds only those).
	local function wayText(w)
		if w.way == "buy" then return L["Buy it at the Auction House"] end
		if w.way == "vendor" then return w.npc and format(L["Buy it from %s"], hexed("npc", w.npc)) or L["Buy it from a vendor"] end
		if w.way == "bank" then return L["Take it from your bank"] end
		if w.way == "mail" then return L["Take it from your mail"] end
		local v = w.verb
		if v == "mine" then return L["Mine it"] end
		if v == "herb" then return L["Gather it"] end
		if v == "skin" then return L["Kill and skin it"] end
		if v == "fish" then return L["Fish it"] end
		if v == "disenchant" then return L["Disenchant green armour"] end
		if v == "make" then return L["Make it"] end
		return L["Farm it"]
	end

	-- Gathering areas (Core/KindCraft.lua KC.Areas; docs/GUIDE_FORMAT.md "Gathering areas"). An area's line, one line at
	-- the default width: the herbs, ores or pools it has (KC.AreaKinds: "Stranglekelp, underwater"), how many nodes are
	-- up at once (beasts: the creatures by name, two at most, and their levels), the level it is safe from, how far it
	-- is ("Copper and Tin Veins · 12 veins · safe from 8 · 4 min", "Durotar Tigers and Scorpids, level 6-9 · safe from
	-- 9 · 4 min", "you're here"); `long` (its tooltip, which names the kinds on a line of their own) counts the beasts
	-- too: "About 138 beasts, level 6-9 · … · 4 min away". A literal key each.
	local function beastNames(a)
		local N, names = ns.Nodes, {}
		for _, npc in ipairs(type(a.beasts) == "table" and a.beasts or {}) do
			-- Names first, else (an English client) the spawn data's name (Nodes.KindName).
			local s = N and N.KindName and N.KindName(-npc)
			if s and s ~= "" then names[#names + 1] = s end
		end
		if #names == 0 then return nil end
		if #names == 1 then return names[1] end
		if #names == 2 then return format(L["%s and %s"], names[1], names[2]) end
		return format(L["%s and %d more"], names[1], #names - 1)
	end
	local function areaCount(verb, a, long)
		local n = tonumber(a.count)
		if verb == "skin" then
			local lv = a.levels
			local names = not long and beastNames(a)
			if names then
				if lv and lv.min and lv.max and lv.max > lv.min then return format(L["%s, level %d-%d"], names, lv.min, lv.max) end
				if lv and lv.min then return format(L["%s, level %d"], names, lv.min) end
				return names
			end
			if not n then return nil end
			n = floor(n + 0.5)
			local one = n == 1
			if lv and lv.min and lv.max and lv.max > lv.min then
				return one and format(L["1 beast, level %d-%d"], lv.min, lv.max) or format(L["%d beasts, level %d-%d"], n, lv.min, lv.max)
			end
			if lv and lv.min then return one and format(L["1 beast, level %d"], lv.min) or format(L["%d beasts, level %d"], n, lv.min) end
			return one and L["1 beast"] or format(L["%d beasts"], n)
		end
		if not n then return nil end
		n = floor(n + 0.5)
		if verb == "herb" then return n == 1 and L["1 herb"] or format(L["%d herbs"], n) end
		-- A paired gathering step's area (KC.Areas `pair`): its herbs and veins up at once together, the herbs first as
		-- the guide's title (Herbalism + Mining).
		if verb == "pair" then return format(L["%d herbs and veins"], n) end
		if verb == "fish" then return n == 1 and L["1 pool"] or format(L["%d pools"], n) end
		return n == 1 and L["1 vein"] or format(L["%d veins"], n)
	end
	local function areaWhere(a, long)
		if a.here then return L["you're here"] end
		if not a.minutes then return nil end
		if a.minutes < 1 then return L["under a minute"] end
		return format(long and L["%d min away"] or L["%d min"], floor(a.minutes + 0.5))
	end
	local function areaSub(verb, a, long)
		local parts = {}
		if a.kinds and not long then parts[1] = a.kinds.words end
		local count = areaCount(verb, a, long)
		if count then parts[#parts + 1] = long and format(L["About %s"], count) or count end
		if a.safeFrom and a.safeFrom > 1 then parts[#parts + 1] = format(L["safe from %d"], a.safeFrom) end
		parts[#parts + 1] = areaWhere(a, long)
		return parts[1] and table.concat(parts, DOT) or nil
	end
	-- An area row's sub-lines, fullest first, for the row to keep the first that fits (pickSub): the line as said
	-- (areaSub); then without the count or the beasts' names (a Skinning area keeps its levels: "level 6-9 · safe from
	-- 8 · 2 min"); then without "safe from" too ("level 6-9 · 2 min", "12 veins · 4 min"). An area that names its kinds
	-- keeps them and how far, dropping the count, then "safe from": "Stranglekelp, underwater · 4 min", then the first
	-- and how many more ("Silverleaf and 5 more · 12 min"); none of them on one line, the first on two (pickSub).
	local function areaSubs(verb, a)
		local full = areaSub(verb, a)
		if not full then return nil end
		local out = { full }
		local function add(...)
			local parts = {}
			for i = 1, select("#", ...) do
				local p = select(i, ...)
				if p then parts[#parts + 1] = p end
			end
			local s = parts[1] and table.concat(parts, DOT) or nil
			if s and s ~= out[#out] then out[#out + 1] = s end
		end
		local safe = a.safeFrom and a.safeFrom > 1 and format(L["safe from %d"], a.safeFrom) or nil
		-- Keep the warning even on a narrow window when the quest water is above the player (#6167).
		if a.aboveLevel then
			add(safe)
			return out
		end
		local where = areaWhere(a)
		local short = areaCount(verb, a)
		if verb == "skin" then
			local lv = a.levels
			short = nil
			if lv and lv.min and lv.max and lv.max > lv.min then short = format(L["level %d-%d"], lv.min, lv.max)
			elseif lv and lv.min then short = format(L["level %d"], lv.min) end
			add(short, safe, where)
		end
		local k = a.kinds
		if k then
			-- Its kinds and how far stay: what the area has is what the row is for.
			add(k.words, safe, where)
			add(k.words, where)
			add(k.short, where)
		else
			add(short, where)
		end
		return out
	end
	-- No area safe at the character's level yet: that there is none, and which zone opens first at which level (every
	-- kind alike: "No safe veins yet  ·  Durotar from level 8"), fullest first for the row to keep the first that holds
	-- one line (psSubs: then "No safe veins yet  ·  from level 8", the zone left to the tooltip, then "No safe veins
	-- yet"); a water the rank still keeps: from which skill.
	local function areaSafeTexts(areas)
		if areas.skillFrom then return { format(areas.verb == "skin" and L["Beasts open at Skinning %d"] or L["A water opens at Fishing %d"], areas.skillFrom) } end
		local none = areas.pair and L["No safe herbs or veins yet"] or areas.verb == "fish" and L["No safe water yet"] or areas.verb == "herb" and L["No safe herbs yet"] or areas.verb == "skin" and L["No safe beasts yet"] or L["No safe veins yet"]
		local level = none .. DOT .. format(L["from level %d"], areas.safeFrom)
		if not areas.safeZone then return { level, none } end
		return { none .. DOT .. format(L["%s from level %d"], areas.safeZone, areas.safeFrom), level, none }
	end
	local function areaSafeText(areas)
		return areaSafeTexts(areas)[1]
	end
	-- A way's sub-lines while none of its areas is safe yet (areaSafeTexts), else nil.
	local function safeSubs(w)
		return w.way == "gather" and w.areas and (w.areas.safeFrom or w.areas.skillFrom) and areaSafeTexts(w.areas) or nil
	end
	-- The area the pick left mined out: "Ox Hill is mined out for now".
	local function areaOutText(areas)
		local out = areas.out
		-- Open ground: "Near Razor Hill, Durotar, is mined out for now".
		local place, zone, near = KC().AreaParts(out.fromC)
		if near then
			if areas.verb == "herb" then return format(L["Near %s, %s, is picked clean for now"], place, zone) end
			if areas.verb == "skin" then return format(L["Near %s, %s, is hunted out for now"], place, zone) end
			return format(L["Near %s, %s, is mined out for now"], place, zone)
		end
		if areas.verb == "herb" then return format(L["%s is picked clean for now"], out.name) end
		if areas.verb == "skin" then return format(L["%s is hunted out for now"], out.name) end
		return format(L["%s is mined out for now"], out.name)
	end

	-- A way's short line: where and how long (a farm), what is left and its price (the Auction House, counting the
	-- bank and the mail), where (a vendor). A gathering area way: with no area safe yet, which zone opens first and at
	-- which level ("No safe veins yet  ·  Durotar from level 8"); not the way taken, its best area and how far
	-- (taken, its rows say it).
	-- `toGet`: what the bags still lack.
	-- `lone`: the way folded into the item's row, whose count column says what is left: its price alone.
	local function waySub(w, toGet, lone)
		local areas = w.areas
		if areas then
			if areas.safeFrom or areas.skillFrom then return areaSafeText(areas) end
			local best = not w.current and areas.list[1]
			if not best then return nil end
			local where = areaSub(nil, { here = best.here, minutes = best.minutes })
			return where and (best.name .. DOT .. where) or best.name
		end
		local parts = {}
		if w.way == "buy" then
			local n = w.toGet or toGet
			-- A price from another addon names it; Polestar's own is "at your last search".
			local from = w.copper and PRICE_FROM[w.priceFrom]
			local money = w.copper and ns.MoneyText(w.copper)
			if lone then
				parts[1] = n > 0 and money and (from and format(L["about %s from %s"], money, from)
					or format(L["about %s at your last search"], money)) or nil
			elseif n > 0 then
				parts[1] = money and (from and format(L["%s more, about %s from %s"], ns.Thousands(n), money, from)
					or format(L["%s more, about %s at your last search"], ns.Thousands(n), money))
					or format(L["%s more"], ns.Thousands(n))
			end
		else
			if w.levels then parts[#parts + 1] = format(L["Requires Level %d-%d"], w.levels[1], w.levels[2]) end
			local zone = w.map and UI.MapName(w.map)
			if (w.way == "gather" or w.way == "bank") and w.npc then parts[#parts + 1] = hexed("npc", w.npc) end
			if zone then parts[#parts + 1] = zone end
			if w.minutes and toGet > 0 then
				parts[#parts + 1] = w.minutes <= 90 and format(L["about %d min for the rest"], w.minutes) or (w.rate and format(L["about %d an hour"], w.rate)) or nil
			end
		end
		return parts[1] and table.concat(parts, DOT) or nil
	end

	-- A way row's radio mark: a ring, a dot in it while it is the way taken; the others' rings step back.
	local function radio(r, on)
		local dot = r.psDot
		if not dot then
			dot = r:CreateTexture(nil, "OVERLAY")
			dot:SetTexture(Theme.Media("circle"))
			dot:SetSize(6, 6)
			dot:SetPoint("CENTER", r.Icon, "CENTER", 0, 0)
			r.psDot = dot
		end
		r.Icon:SetTexture(Theme.Media("ring"))
		W.Color(r.Icon, on and "accent" or "textMuted")
		W.Color(dot, "accent")
		dot:SetShown(on)
	end
	local function noRadio(r) if r.psDot then r.psDot:Hide() end end
	-- An area row's mark: the guide's location pin (a place, not an option), filled in the accent for the area the
	-- arrow leads to (the player's pick), its outline stepped back for the others and for the next to try. Every look
	-- paints it through its own tokens.
	local function pin(r, on)
		noRadio(r)
		r.Icon:SetTexture(Theme.Media(on and "icon-goto" or "icon-goto-open"))
		r.Icon:SetTexCoord(0, 1, 0, 1)
		W.Color(r.Icon, on and "accent" or "textMuted")
	end

	-- The ways' and areas' tooltips (GF.NewGoalRow's psTipFn): what the row's short line says, whole, with what it is
	-- for and what a click does. A way: its words, the item, the vendor, where, and its line (what is left and the
	-- price at the Auction House, the farm's time, the best area and how far); an area: its name, what its nodes give,
	-- the herbs, ores or pools it has (all of them: "Herbs  Stranglekelp, underwater"), about how many are up (beasts:
	-- their levels), the level it is safe from and how far it is (or the area left mined out, for the next to try).
	local function tipAnchor() return GF.TooltipAnchor and GF.TooltipAnchor() or "ANCHOR_RIGHT" end
	local function wayTip(r)
		local w, e = r.psWay, r.psItem
		if not w then return end
		local lines = {}
		if e and e.item then lines[#lines + 1] = { left = L["Item"], right = itemHex(e.item, e.name or "") } end
		if w.way == "vendor" and w.npc then lines[#lines + 1] = { left = L["NPC"], right = hexed("npc", w.npc) } end
		local zone = not w.areas and w.map and UI.MapName(w.map)
		if zone then lines[#lines + 1] = { left = L["Location"], right = zone } end
		local sub = waySub(w, e and max(0, (e.need or 0) - (e.have or 0)) or 0)
		if sub then lines[#lines + 1] = { sub, Theme.Color("textDim") } end
		if w.way ~= "buy" or not searchable() then lines[#lines + 1] = { L["Click to point the arrow here"], Theme.Accent() } end
		W.Tooltip(r, tipAnchor(), wayText(w), lines)
	end
	local function areaTip(r)
		local areas, a = r.psAreas, r.psAreaEntry
		if not (areas and a) then return end
		local lines = {}
		if areas.what then lines[#lines + 1] = { left = L["Item"], right = hexed("item", areas.what) } end
		if a.kinds and not a.out then lines[#lines + 1] = { left = a.kinds.label, right = a.kinds.all } end
		local sub = a.out and areaOutText(areas) or areaSub(areas.pair and "pair" or areas.verb, a, true)
		if sub then lines[#lines + 1] = { sub, Theme.Color("textDim") } end
		if r.psArea then lines[#lines + 1] = { L["Click to point the arrow here"], Theme.Accent() } end
		W.Tooltip(r, tipAnchor(), r.psAreaName or a.name or "", lines)
	end

	-- A way picked: the item takes it (Materials' pick), and the arrow leads to its goal.
	local function pick(r)
		local w, e = r.psWay, r.psItem
		if not (w and e) then return end
		if (w.way == "gather" or w.way == "buy") and not w.current then setWay(e.item, w.way) end
		local s = stepShown()
		if s then guideTo(s, w.goalIndex) end
	end

	-- An area picked (its row or Guide me; the mined-out line's next): the Engine keeps the pick for the character's
	-- guide step (Engine.PickArea), the item takes the gathering way in a get step, and the arrow leads there.
	local function pickArea(r)
		local areas, i = r.psAreas, r.psArea
		if not (areas and i) then return end
		local e = E()
		if e and e.PickArea then e.PickArea(areas.step, areas.goalIndex, i) end
		local w, it = r.psWay, r.psItem
		if w and it and w.way == "gather" and not w.current then setWay(it.item, "gather") end
		guideTo(areas.step, areas.goalIndex)
	end
	local function areaRow(f, i)
		local r = f.Areas[i]
		if r then return r end
		r = regionRow(f)
		r:SetScript("OnClick", ns.Hook("click GuideFrameKindCraft r", pickArea))
		r.psPadLabel = L["Guide me"]
		r.psTipFn = areaTip
		-- The small borderless button: every row keeps one, and the column steps back behind the rows' text.
		r.psButton = W.Button(r, L["Guide me"], function() pickArea(r) end, { height = 20, ghost = true })
		-- One line: the name gives way ("…") before "Best", which never wraps alone (layoutList).
		r.Text:SetWordWrap(false)
		r.psBest = W.Text(r, "small", "accent")
		r.psBest:SetText(L["Best"])
		r.psBest:Hide()
		f.Areas[i] = r
		return r
	end
	-- The rows of a gathering area goal's choices onto f.List, from f.Areas[n + 1], indented `x`: the mined-out line
	-- first ("Try Bael'dun Digsite next", its Guide me the pick of that one), then up to three areas, best first and
	-- marked, each with the location pin (the arrow's own filled). `only` (compact): one line, the arrow's area's pin,
	-- name and how far ("Red Cloud Mesa · 4 min"), no button (the row's click guides). `way`, `item`: a get step's
	-- way. -> n
	local function paintAreas(f, n, areas, x, only, way, item)
		local list, t = f.List, way and "collect" or "skill"
		-- `entry`: the area the row stands for (its tooltip), `name` its name.
		local function row(text, sub, i, entry, name)
			n = n + 1
			local r = areaRow(f, n)
			local g = r.psGoal
			if type(g) ~= "table" or g.psKind ~= "area" then g = { psKind = "area" } end
			g.t, g.index, g.status, g.text = t, areas.goalIndex, "active", text
			GF.PaintGoalRow(r, g, false)
			UI.SetCounted(r.Sub, sub or "")
			r.Sub:SetShown(sub ~= nil)
			r.psAreas, r.psArea, r.psWay, r.psItem, r.psIndent = areas, i, way, item, x
			r.psAreaEntry, r.psAreaName, r.psSubs = entry, name, nil
			W.SetButtonText(r.psButton, L["Guide me"])
			r.psButton:SetShown(i ~= nil and not only)
			r.psBest:Hide()
			list[#list + 1] = r
			return r
		end
		if only then
			local a
			for _, e in ipairs(areas.list) do
				if e.current then a = e break end
			end
			a = a or areas.list[1]
			if not a then return n end
			local where = areaWhere(a)
			local r = row(where and (a.name or "") .. DOT .. where or (a.name or ""), nil, a.i, a, a.name)
			pin(r, true)
			W.Color(r.Text, "text")
			return n
		end
		local out = areas.out
		if out and out.next then
			-- Open ground mid-sentence: "Try near Razor Hill, Durotar, next"; a named subzone as it is.
			local place, zone, near = KC().AreaParts(out.nextC)
			local text = near and format(L["Try near %s, %s, next"], place, zone) or format(L["Try %s next"], out.next)
			local r = row(text, areaOutText(areas), out.i, { out = true }, text)
			pin(r, false)
			W.Color(r.Text, "text")
		end
		local marked = #areas.list > 1
		for _, a in ipairs(areas.list) do
			local subs = areaSubs(areas.pair and "pair" or areas.verb, a)
			local r = row(a.name or "", subs and subs[1], a.i, a, a.name)
			r.psSubs = subs
			r.psBest:SetShown(a.best and marked and true or false)
			pin(r, a.current and true or false)
			W.Color(r.Text, a.current and "text" or "textDim")
		end
		return n
	end
	-- The node spawn markers' line under a gathering step's areas (Nav/Nodes.lua, Nodes.StepLine): which spawns the
	-- map and the minimap show, in the first of its words that fits one line (layoutList: "Copper spawns on your map
	-- and minimap", else "Ore spawns on your map and minimap", else "Ore spawns on your map"; off: "Copper spawns
	-- hidden"), on the rows' text column with no glyph, and the house switch in the count column: this guide's own
	-- spawns (Nodes.GuideSet, kept per character: Mining off leaves Herbalism's herbs). With nav.gatherNodes off in
	-- Settings, the master, the switch shows its state greyed and says so on hover. Indented `x`; none in compact mode.
	-- -> whether it was listed (f.psSpawns hides otherwise).
	local function shownId()
		local e = E()
		local G = e and e.GetGuide and e.GetGuide()
		return G and G.id or nil
	end
	local function setSpawns(on)
		local N = ns.Nodes
		if N and N.GuideSet and ns.Get("nav.gatherNodes") ~= false then N.GuideSet(shownId(), on) end
	end
	local function getSpawns()
		local N = ns.Nodes
		return N and N.GuideOn and N.GuideOn(shownId()) or false
	end
	-- The master's own words under it: the setting to turn back on.
	local function offInSettings(row)
		W.Tooltip(row, tipAnchor(), L["Off in Settings"], { { L["Show node spawns for my gathering guides"], Theme.Color("textDim") } })
	end
	local function paintSpawns(f, x, compact)
		local N = ns.Nodes
		local line = not compact and N and N.StepLine and N.StepLine(stepShown()) or nil
		local r = f.psSpawns
		if not line then
			if r then r:Hide() end
			return false
		end
		if not r then
			r = regionRow(f)
			r.psButton = W.Switch(r, getSpawns, setSpawns, L["Show this guide's node spawns"])
			-- Smaller than a settings row's: it sits beside a small note, not a label.
			r.psButton:SetScale(SPAWN_SWITCH)
			r.psSwitch = true
			-- One line: at the narrowest window its shortest words give way ("…"), the switch stays.
			r.Text:SetWordWrap(false)
			f.psSpawns = r
		end
		local g = r.psGoal
		if type(g) ~= "table" or g.psKind ~= "spawns" then g = { psKind = "spawns" } end
		g.t, g.index, g.status, g.text = "note", 0, "active", line.texts[1]
		-- The master off in Settings: the switch greyed, the row says why on hover.
		local master = line.master ~= false
		r.psTipFn = not master and offInSettings or nil
		GF.PaintGoalRow(r, g, false)
		r.psTexts = line.texts
		-- A note under the areas (small, muted), its words where the rows' words start: no mark of its own.
		r.Icon:Hide()
		Theme.Font(r.Text, "small")
		W.Color(r.Text, "textDim")
		r.Text:SetAlpha(master and 1 or 0.5)
		r.Sub:SetShown(false)
		r.psIndent = x
		r.psButton:SetEnabled(master)
		r.psButton:SetAlpha(master and 1 or 0.45)
		r.psButton.psTip = master and L["Show this guide's node spawns"] or L["Off in Settings"]
		r.psButton:Refresh()
		f.List[#f.List + 1] = r
		return true
	end
	-- The spawns line at a width: its switch where the list's counts end (a row's "10/65": the look's count column),
	-- centred on its one line, and the first of its words (r.psTexts, longest first) that fits beside it; the last
	-- gives way ("…"). -> the row's height
	local function layoutSpawns(f, r, width)
		local edge = PAD - 4
		for _, o in ipairs(f.List) do
			if o ~= r and o:IsShown() then
				if o.psSkinCount and o.psSkinCount:IsShown() then edge = o.psSkinCountInset or edge break end
				if o.psCountCol and o.psCountCol:IsShown() then break end
			end
		end
		local b = r.psButton
		-- Its anchor's offset is in its own (smaller) units: the edge in the row's.
		local k = b:GetScale() or 1
		b:ClearAllPoints()
		b:SetPoint("RIGHT", r, "RIGHT", -edge / k, 0)
		r.psButtonRight = edge + b:GetWidth() * k + 8
		local texts = r.psTexts or {}
		r.Text:SetText(texts[1] or "")
		local h = GF.MeasureRow(r, width)
		local room = r.Text:GetWidth()
		for i = 1, #texts do
			r.Text:SetText(texts[i])
			if i == #texts or ceil(r.Text:GetUnboundedStringWidth()) <= room then break end
		end
		-- One small line beside the switch: no taller than they take, the line on the switch's middle (a goal row's
		-- least height left 17 px under the line, the switch in the middle and the line at the top).
		local th, bh = r.Text:GetStringHeight(), b:GetHeight() * k
		local rh = ceil(max(th + 8, bh + 4))
		local p, rel, rp, x = r.Text:GetPoint(1)
		if p then r.Text:SetPoint(p, rel, rp, x, -floor((rh - th) / 2 + 0.5)) end
		return rh
	end

	-- A region's rows, each under the one before, indented by its psIndent; a row with a button wraps clear of it.
	local function layoutList(f, width)
		-- A row's Guide me (or Buy list) gives way to its glyph before the row passes two lines or its sub-line its
		-- one (fitButton; an area's name, one line, before it is cut); where one row's does, every row's does, so
		-- the list's buttons stay alike. The spawns line keeps its switch: its words give way.
		local force = false
		for _ = 1, 2 do
			local y, glyph = 0, false
			for _, r in ipairs(f.List) do
				local x = r.psIndent or 0
				local b = r.psButton
				local h
				if r.psMeasure then
					h = r:psMeasure(width - x)
				elseif b and not r.psSwitch and b.Label then
					local g
					-- An area's sub-line: the fullest that fits beside its labelled button (pickSub), then the button
					-- gives way only if none does, and the sub-line is picked again for the room the glyph leaves.
					if r.psSubs then
						unfit(b)
						pickSub(r, b, width - x)
					end
					h, g = fitButton(r, b, width - x, "icon-goto", b.Label:GetText(), r.psBest ~= nil, force)
					if g and r.psSubs then
						pickSub(r, b, width - x)
						h = rowButton(r, b, width - x)
					end
					glyph = glyph or g
				elseif b and r.psSwitch then
					h = layoutSpawns(f, r, width - x)
				elseif b then
					-- A control with no label to give way: its room alone.
					h = rowButton(r, b, width - x)
				else
					r.psButtonRight = nil
					if r.psSubs then UI.SetCounted(r.Sub, r.psSubs[1]) end
					h = GF.MeasureRow(r, width - x)
					-- A row with no button and sub-lines to pick from (the skill goal with no area safe yet): the fullest
					-- that keeps one line.
					for k = 2, #(r.psSubs or {}) do
						local lh = r.Sub:GetLineHeight()
						if not (lh and lh > 0) or r.Sub:GetStringHeight() <= lh * 1.5 then break end
						UI.SetCounted(r.Sub, r.psSubs[k])
						h = GF.MeasureRow(r, width - x)
					end
				end
				-- An area's "Best" right after its name, which gives way first.
				local best = r.psBest
				if best and best:IsShown() then
					local bw = ceil(best:GetUnboundedStringWidth())
					r.Text:SetWidth(min(ceil(r.Text:GetUnboundedStringWidth()) + 1, max(24, r.Text:GetWidth() - bw - 6)))
					best:ClearAllPoints()
					best:SetPoint("LEFT", r.Text, "RIGHT", 6, 0)
				end
				r:SetHeight(h)
				r:ClearAllPoints()
				r:SetPoint("TOPLEFT", f, "TOPLEFT", x, -y)
				r:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, -y)
				r:Show()
				y = y + h
			end
			if force or not glyph then return floor(y + 0.5) end
			force = true
		end
	end

	-- The item's row: a goal row as the step's own (a click leads the arrow to the goal that applies).
	local function itemRow(f, i)
		f.Items[i] = f.Items[i] or regionRow(f)
		return f.Items[i]
	end
	-- "Pick one way": the first line of an item's ways, on their text column, over the first way (never a second
	-- line under the item's row). GF.PickLabel(f, i): region f's i-th (f.Picks), laid out by a list that reads
	-- psMeasure (layoutList); its text set by the caller.
	local function pickLabel(f, i)
		-- rawget: a frame whose missing keys answer (a test stub's) must not pass for one with labels.
		local picks = rawget(f, "Picks")
		if not picks then picks = {}; f.Picks = picks end
		local l = picks[i]
		if l then return l end
		l = CreateFrame("Frame", nil, f)
		l.Text = W.Text(l, "small", "textMuted")
		l.psMeasure = function(self, w)
			self.Text:ClearAllPoints()
			self.Text:SetPoint("TOPLEFT", self, "TOPLEFT", TEXT_X, -6)
			self.Text:SetWidth(max(40, w - TEXT_X - PAD))
			return floor(6 + self.Text:GetStringHeight() + 0.5)
		end
		picks[i] = l
		return l
	end
	GF.PickLabel = pickLabel
	local function bagWarnRow(f)
		local r = rawget(f, "BagWarn")
		if r then return r end
		r = CreateFrame("Frame", nil, f)
		r.Icon = glyph(r, "note", 12, "warning")
		r.Text = W.Text(r, "small", "warning")
		r.Text:SetWordWrap(true)
		r.psMeasure = function(self, w)
			self.Icon:ClearAllPoints()
			self.Icon:SetPoint("TOPLEFT", self, "TOPLEFT", PAD + 2, -7)
			self.Text:ClearAllPoints()
			self.Text:SetPoint("TOPLEFT", self, "TOPLEFT", TEXT_X, -6)
			self.Text:SetWidth(max(40, w - TEXT_X - PAD))
			return floor(6 + self.Text:GetStringHeight() + 4)
		end
		f.BagWarn = r
		return r
	end
	-- A way's row: a click picks it; its button leads the arrow there ("Guide me") or puts it on the buy list: the
	-- search at an open Auction House, else ("Guide me") the arrow to the nearest auctioneer.
	local function wayRow(f, i)
		local r = f.Ways[i]
		if r then return r end
		r = regionRow(f)
		r:SetScript("OnClick", ns.Hook("click GuideFrameKindCraft r", pick))
		r.psPadLabel = L["Guide me"]
		r.psTipFn = wayTip
		r.psButton = W.Button(r, "", function()
			local w, e = r.psWay, r.psItem
			if not (w and e) then return end
			if w.way == "buy" then
				setWay(e.item, "buy")
				if not buyList({ { item = e.item, name = e.name, count = w.toGet or max(0, e.need - e.have) } }) then pick(r) end
			else
				pick(r)
			end
		end, { height = 22 })
		f.Ways[i] = r
		return r
	end

	GF.RegisterRegion("get", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Items, f.Ways, f.Areas, f.Picks, f.List = {}, {}, {}, {}, {}
			return f
		end,
		model = function(view, kind)
			local e = E()
			return e and e.KindModel and e.KindModel("get", view, kind)
		end,
		paint = function(f, m, mode)
			local list = f.List
			for i = #list, 1, -1 do list[i] = nil end
			local ni, nw, na, np = 0, 0, 0, 0
			local compact = mode == "compact"
			for _, e in ipairs(m.items) do
				local open = not compact and not e.done
				-- A lone way is no choice: the item's row is its row ("Get 140 Copper Ore", what the way adds on the
				-- line under it: "Buy it from Trak'gen · Orgrimmar", "Durotar loop on your map", nothing over areas),
				-- its click and button the way's, its areas right under it; never a second row saying it again.
				local lone = open and #e.ways == 1 and e.ways[1] or nil
				local r
				if lone then
					nw = nw + 1
					r = wayRow(f, nw)
				else
					ni = ni + 1
					r = itemRow(f, ni)
				end
				-- The item's row: what to get, the count once.
				local g = r.psGoal
				if type(g) ~= "table" or g.psKind ~= "get" then g = { psKind = "get" } end
				g.t, g.index, g.status = "collect", e.goalIndex, e.done and "done" or "active"
				-- "Get Rough Stone" with "0/198" in the count column: the number once.
				g.text = format(L["Get %s"], e.name)
				g.subject, g.subjectKind, g.item = e.name, "item", e.item
				g.progress = { cur = e.have, max = e.need, kind = "count" }
				-- The first item's row is the step's title (GF.TitleRow).
				GF.PaintGoalRow(r, g, not e.done, #list == 0)
				r.psIndent = 0
				list[#list + 1] = r
				if lone then
					noRadio(r)
					-- It hovers as its item (the goal row's tooltip), not as a way among others.
					r.psTipFn = nil
					local w = lone
					local where = waySub(w, max(0, e.need - e.have), true)
					local sub = where
					if w.way ~= "gather" then sub = where and (wayText(w) .. DOT .. where) or wayText(w) end
					UI.SetCounted(r.Sub, sub or "")
					r.Sub:SetShown(sub ~= nil)
					r.psSubs = safeSubs(w)
					r.psSubTip = r.psSubs and r.psSubs[1] or nil
					r.psWay, r.psItem = w, e
					local listed = w.areas and w.current and not w.areas.safeFrom
					W.SetButtonText(r.psButton, w.way == "buy" and searchable() and L["Buy list"] or L["Guide me"])
					r.psButton:SetShown((w.way == "buy" or w.map ~= nil or w.npc ~= nil) and not listed)
					if listed then na = paintAreas(f, na, w.areas, 16, false, w, e) end
				else
					local choices = open and #e.ways > 1
					r.Sub:SetText("")
					r.psSubs, r.psSubTip = nil, nil
					r.Sub:Hide()
					if choices then
						np = np + 1
						local l = pickLabel(f, np)
						l.Text:SetText(L["Pick one way"])
						l.psIndent = 16
						list[#list + 1] = l
					end
				end
				-- A row per way, picked like an option (a radio mark); each leads the arrow there.
				if open and not lone then
					for _, w in ipairs(e.ways) do
						nw = nw + 1
						local wr = wayRow(f, nw)
						wr.psTipFn = wayTip
						local wg = wr.psGoal
						if type(wg) ~= "table" or wg.psKind ~= "way" then wg = { psKind = "way" } end
						-- A farm is a kill (its glyph the kill's).
						wg.t, wg.index, wg.status = w.way == "gather" and (w.verb == "farm" and "kill" or "collect") or "buy", w.goalIndex, "active"
						wg.text = wayText(w)
						wg.art = nil
						GF.PaintGoalRow(wr, wg, false)
						radio(wr, w.current)
						W.Color(wr.Text, w.current and "text" or "textDim")
						local sub = waySub(w, max(0, e.need - e.have))
						UI.SetCounted(wr.Sub, sub or "")
						wr.Sub:SetShown(sub ~= nil)
						wr.psSubs = safeSubs(w)
						wr.psWay, wr.psItem, wr.psIndent = w, e, 16
						-- The way taken to gather in areas lists them under it, and they carry the Guide me buttons.
						local listed = w.areas and w.current and not w.areas.safeFrom
						W.SetButtonText(wr.psButton, w.way == "buy" and searchable() and L["Buy list"] or L["Guide me"])
						wr.psButton:SetShown((w.way == "buy" or w.map ~= nil) and not listed)
						list[#list + 1] = wr
						if listed then na = paintAreas(f, na, w.areas, 32, false, w, e) end
					end
				end
				-- Compact: the gathering way picked shows its area's one line under the item (no way rows).
				if compact and not e.done then
					for _, w in ipairs(e.ways) do
						if w.areas and (w.current or #e.ways == 1) and not (w.areas.safeFrom or w.areas.skillFrom) then
							na = paintAreas(f, na, w.areas, 16, true, w, e)
							break
						end
					end
				end
			end
			-- The gathering way taken: its spawn markers' line and switch under the areas (none for a material bought).
			paintSpawns(f, 16, compact)
			local bs = m.bagShort
			if bs and bs.need and bs.free ~= nil then
				local bw = bagWarnRow(f)
				local text
				if bs.free == 0 then
					text = bs.need == 1 and L["Needs 1 bag slot (bags are full)"] or format(L["Needs %d bag slots (bags are full)"], bs.need)
				else
					text = format(L["Needs %d bag slots (%d free)"], bs.need, bs.free)
				end
				bw.Text:SetText(text)
				bw.psIndent = 0
				bw:Show()
				list[#list + 1] = bw
			elseif rawget(f, "BagWarn") then
				f.BagWarn:Hide()
			end
			for i = ni + 1, #f.Items do f.Items[i]:Hide() end
			for i = nw + 1, #f.Ways do f.Ways[i]:Hide() end
			for i = na + 1, #f.Areas do f.Areas[i]:Hide() end
			for i = np + 1, #f.Picks do f.Picks[i]:Hide() end
		end,
		layout = function(f, _, width) return layoutList(f, width) end,
	})

	-- A specialisation choice, or a guide's choice of ways (its `way` goals: their item icons, no giver), is KindCraft's
	-- `choice`.
	-- A specialisation choice (KindCraft's `choice`): the step's title, then the ways group: "Pick one way" (its first
	-- line, GF.PickLabel), a row per specialisation (its own spell icon, its name, what it gives on the one line under
	-- it) with a small ghost Guide me to its giver (giving way to its glyph as every list's: layoutList), the way of
	-- not choosing yet (the Skip glyph), and the step's note once under the group (how lasting the pick is). A click on
	-- a row picks it (Engine.ToggleGoal: kept per character, for every guide of the profession, until one is learned;
	-- clicked again, taken back): the pick wears the accent dot and the others step back. A learned one keeps its mark
	-- and the rows no longer change it. Compact: the title and the rows, without the sub-lines, buttons or note.
	local function choiceToggle(r)
		local e, s, gi = E(), r.psStep, r.psGoalIndex
		if e and e.ToggleGoal and s and gi and not r.psLocked then e.ToggleGoal(s, gi) end
	end
	local function choiceTip(r)
		local o = r.psOption
		if not o then return end
		local lines = {}
		if o.note then lines[#lines + 1] = { o.note, Theme.Color("textDim") } end
		if o.npc then lines[#lines + 1] = { left = L["NPC"], right = hexed("npc", o.npcName or o.npc) } end
		local zone = o.map and UI.MapName(o.map)
		if zone then lines[#lines + 1] = { left = L["Location"], right = zone } end
		if not r.psLocked then lines[#lines + 1] = { L["Click to pick it"], Theme.Accent() } end
		W.Tooltip(r, tipAnchor(), o.name or "", lines)
	end
	local function choiceRow(f, i)
		local r = f.Rows[i]
		if r then return r end
		r = regionRow(f)
		r:SetScript("OnClick", ns.Hook("click GuideFrameKindCraft r", choiceToggle))
		r.psPadLabel = L["Guide me"]
		r.psButton = W.Button(r, L["Guide me"], function() if r.psStep and r.psGoalIndex then guideTo(r.psStep, r.psGoalIndex) end end,
			{ ghost = true, height = 20 })
		f.Rows[i] = r
		return r
	end
	-- The pick's mark on a specialisation's own icon: the accent dot at its lower right corner.
	local function pickDot(r, on)
		local dot = r.psDot
		if not dot then
			dot = r:CreateTexture(nil, "OVERLAY")
			dot:SetTexture(Theme.Media("circle"))
			dot:SetSize(6, 6)
			r.psDot = dot
		end
		dot:ClearAllPoints()
		dot:SetPoint("CENTER", r.Icon, "BOTTOMRIGHT", -1, 1)
		W.Color(dot, "accent")
		dot:SetShown(on)
	end
	GF.RegisterRegion("choice", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Head = regionRow(f)
			f.Rows, f.Picks, f.List = {}, {}, {}
			return f
		end,
		model = function(view, kind)
			local e = E()
			return e and e.KindModel and e.KindModel("choice", view, kind)
		end,
		paint = function(f, m, mode)
			local list = f.List
			for i = #list, 1, -1 do list[i] = nil end
			local compact = mode == "compact"
			local known, picked = false, m.skip and m.skip.on or false
			for _, o in ipairs(m.options) do
				if o.state == "known" then known = true end
				if o.state == "known" or o.state == "picked" then picked = true end
			end
			local head = f.Head
			local hg = head.psGoal
			if type(hg) ~= "table" or hg.psKind ~= "choice" then hg = { psKind = "choice" } end
			hg.t, hg.status, hg.text = "task", picked and "done" or "active", m.title or ""
			GF.PaintGoalRow(head, hg, not picked, true)
			noRadio(head)
			head.Sub:SetShown(false)
			head.psIndent = 0
			list[1] = head
			local np = 0
			-- A line of the group on the ways' text column: "Pick one way", and the note under the group, whole on up to
			-- two lines (the row rule's two).
			local function label(text)
				np = np + 1
				local l = pickLabel(f, np)
				l.Text:SetWordWrap(true)
				if l.Text.SetMaxLines then l.Text:SetMaxLines(2) end
				l.Text:SetText(text)
				l.psIndent = 16
				list[#list + 1] = l
			end
			if not known and not compact then label(L["Pick one way"]) end
			local n = 0
			local function row(g, sub, on, gi)
				n = n + 1
				local r = choiceRow(f, n)
				g.index, g.status = gi, "active"
				GF.PaintGoalRow(r, g, false)
				W.Color(r.Text, (on or not picked) and "text" or "textDim")
				UI.SetCounted(r.Sub, (not compact and sub) or "")
				r.Sub:SetShown(not compact and sub ~= nil)
				r.psStep, r.psGoalIndex, r.psLocked, r.psIndent = m.step, gi, known, 16
				list[#list + 1] = r
				return r
			end
			for i, o in ipairs(m.options) do
				local on = o.state == "picked" or o.state == "known"
				local g = f.Rows[i] and f.Rows[i].psGoal
				if type(g) ~= "table" or g.psKind ~= "spec" then g = { psKind = "spec" } end
				-- The goal's own kind: a spec's spell icon, a way's item icon (GF.GoalIcon), its name as the label.
				g.t, g.spell, g.item, g.text, g.subject, g.subjectKind = o.kind or "spec", o.spell, o.item, o.name or "", nil, false
				local r = row(g, o.note, on, o.goalIndex)
				noRadio(r)
				r.Icon:SetAlpha((on or not picked) and 1 or 0.5)
				pickDot(r, on)
				r.psOption, r.psTipFn = o, choiceTip
				W.SetButtonText(r.psButton, L["Guide me"])
				r.psButton:SetShown(o.map ~= nil and not known and not compact)
			end
			if m.skip and not known then
				local g = f.Rows[n + 1] and f.Rows[n + 1].psGoal
				if type(g) ~= "table" or g.psKind ~= "skip" then g = { psKind = "skip" } end
				g.t, g.text = "task", m.skip.text or ""
				local r = row(g, nil, m.skip.on, m.skip.goalIndex)
				-- Not choosing yet is a choice like the others: the header Skip's glyph where they wear their icons,
				-- muted (the accent once it is the pick), no radio mark.
				noRadio(r)
				r.Icon:SetTexture(Theme.Media("skip"))
				r.Icon:SetTexCoord(0, 1, 0, 1)
				W.Color(r.Icon, m.skip.on and "accent" or "textMuted")
				r.Icon:SetAlpha(1)
				r.psOption, r.psTipFn = nil, nil
				r.psButton:Hide()
			end
			for i = n + 1, #f.Rows do f.Rows[i]:Hide() end
			if m.note and not compact then label(m.note) end
			for i = np + 1, #f.Picks do f.Picks[i]:Hide() end
		end,
		layout = function(f, _, width) return layoutList(f, width) end,
	})

	-- A gathering step that levels the skill in areas (KindCraft's `areas`): one action row, the step's own words with
	-- the count and what it yields ("Mine Copper and Tin until 125  20/125", the ore's icon: GF.PaintGatherRow; with no
	-- area safe yet, from which level one is, under it), then the areas, which carry the Guide me buttons. No way row:
	-- gathering is the only way. A paired gathering step (`m.rows`, Herbalism + Mining): one action row per skill, the
	-- herbs' first, each with its own words, icon and count ("Gather Peacebloom and Silverleaf  3/15", "Mine Copper
	-- 5/15"), each with its own checkbox from the start, as any step of several goals: ticking a row marks that skill's
	-- goal done (for that goal alone), and the step is done once both are (ticked or reached). Compact: the action rows
	-- and the arrow's area.
	GF.RegisterRegion("areas", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Goal = regionRow(f)
			f.Goal2 = regionRow(f)
			f.Areas, f.List = {}, {}
			return f
		end,
		model = function(view, kind)
			local e = E()
			return e and e.KindModel and e.KindModel("areas", view, kind)
		end,
		paint = function(f, m, mode)
			f.psModel = m
			local list, areas = f.List, m.areas
			for i = #list, 1, -1 do list[i] = nil end
			local rows = m.rows and #m.rows == 2 and m.rows[1].goal and m.rows[2].goal and m.rows or nil
			local r = f.Goal
			if rows then
				local first, second = rows[1].goal, rows[2].goal
				GF.PaintGatherRow(r, first, { title = rows[1].title, item = rows[1].item, where = m.where }, true)
				r.psIndent, r.psSubs, r.psSubTip = 0, nil, nil
				list[1] = r
				r = f.Goal2
				GF.PaintGatherRow(r, second, { title = rows[2].title, item = rows[2].item })
				r:Show()
			else
				f.Goal2:Hide()
				GF.PaintGatherRow(r, m.goal, m, true)
			end
			-- With no area safe yet, from which level one is: under the last action row, over the areas.
			if areas.safeFrom or areas.skillFrom then
				r.psSubs = areaSafeTexts(areas)
				UI.SetCounted(r.Sub, r.psSubs[1])
				r.Sub:Show()
			else
				r.psSubs = nil
			end
			-- The whole line in its tooltip, whatever part of it the row keeps.
			r.psSubTip = r.psSubs and r.psSubs[1] or nil
			r.psIndent = 0
			list[#list + 1] = r
			local na = paintAreas(f, 0, areas, 16, mode == "compact")
			paintSpawns(f, 16, mode == "compact")
			for i = na + 1, #f.Areas do f.Areas[i]:Hide() end
		end,
		layout = function(f, _, width) return layoutList(f, width) end,
	})

	---------------------------------------------------------------------------
	-- An Enchanting guide's disenchanting step: its skill row and its ways
	---------------------------------------------------------------------------

	-- KindCraft's `disenchant` (QoL/DisenchantBag.lua): the step's action, "Disenchant green items until 20  4/20" (no bar:
	-- the skill line above says the skill; 4/20 in the count column), where its spell is under it, "Pick one way", then a row per
	-- way, picked like an option (a radio mark): Disenchant greens you have ("3 in your bags", none: "None in your
	-- bags" with the goal's note on where greens come from), and while it is the way taken, the first few of them
	-- (the item's icon and name in its quality's colour, the first marked as the one the quest item button and the
	-- step key disenchant) and "and 2 more"; Buy cheap greens at the Auction House (its note, Guide me: the arrow to
	-- the nearest auctioneer of the character's side, Nearby.Go); Skip (a click ticks its task: the step is done).
	-- Compact: the skill row and how many greens the bags hold.
	local DE_SPELL = 13262
	local function deWayText(w)
		if w.text and w.text ~= "" then return w.text end
		if w.way == "disenchant" then return L["Disenchant greens you have"] end
		if w.way == "auction" then return L["Buy cheap greens at the Auction House"] end
		return L["Skip"]
	end
	local function deCount(m)
		return m.count > 0 and format(L["%d in your bags"], m.count) or L["None in your bags"]
	end
	local function deSub(w, m)
		if w.way == "disenchant" then
			local n = deCount(m)
			return m.count == 0 and w.note and w.note ~= "" and (n .. DOT .. w.note) or n
		end
		return w.note ~= "" and w.note or nil
	end
	-- A way picked: Disenchant greens you have and the Auction House are kept (DisenchantBag.SetWay) and the arrow
	-- leads to the goal; Skip ticks its task too, which ends the step.
	local function dePick(r)
		local w, m = r.psWay, r.psDE
		local DB, id = ns.DisenchantBag, guideId()
		if not (w and m and DB and id) then return end
		DB.SetWay(id, w.way)
		if w.way == "skip" then
			local e = E()
			if e and e.ToggleGoal and not (e.GoalDone and e.GoalDone(m.step, w.goalIndex)) then e.ToggleGoal(m.step, w.goalIndex) end
		elseif GF.Render then
			GF.Render()
		end
	end
	local function deGuide()
		local Nearby = ns.Nav and ns.Nav.nearby
		if Nearby and Nearby.Go then Nearby.Go("auction") end
	end
	local function deTip(r)
		local w, m = r.psWay, r.psDE
		if not (w and m) then return end
		local lines = {}
		local sub = deSub(w, m)
		if sub then lines[#lines + 1] = { sub, Theme.Color("textDim") } end
		if w.way == "disenchant" and m.count > 0 then lines[#lines + 1] = { L["Your item button and step key disenchant the first one."], Theme.Accent() } end
		if w.way == "auction" then lines[#lines + 1] = { L["Guide me leads the arrow to the nearest auctioneer."], Theme.Accent() } end
		if w.way == "skip" then lines[#lines + 1] = { L["Click to skip the step."], Theme.Accent() } end
		W.Tooltip(r, tipAnchor(), deWayText(w), lines)
	end
	local function deItemTip(r)
		local e = r.psEntry
		if e then W.ItemTip(r, e.link or e.item, nil, tipAnchor()) end
	end
	local function deWayRow(f, i)
		local r = f.Ways[i]
		if r then return r end
		r = regionRow(f)
		r:SetScript("OnClick", ns.Hook("click GuideFrameKindCraft r", dePick))
		r.psTipFn = deTip
		r.psButton = W.Button(r, L["Guide me"], function() dePick(r); deGuide() end, { height = 22 })
		r.psPadLabel = L["Guide me"]
		f.Ways[i] = r
		return r
	end
	local function deItemRow(f, i)
		local r = f.Items[i]
		if r then return r end
		r = regionRow(f)
		r.psTipFn = deItemTip
		r:SetScript("OnClick", ns.Hook("click GuideFrameKindCraft r", function(self) local e = self.psEntry; if e then W.ItemClick(e.link or e.item) end end))
		f.Items[i] = r
		return r
	end

	GF.RegisterRegion("disenchant", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Goal = regionRow(f)
			f.Goal:SetScript("OnClick", ns.Hook("click GuideFrameKindCraft f.Goal", function() local m = f.psModel; if m then guideTo(m.step, m.goalIndex) end end))
			f.Ways, f.Items, f.Picks, f.List = {}, {}, {}, {}
			return f
		end,
		model = function(view, kind)
			local e = E()
			return e and e.KindModel and e.KindModel("disenchant", view, kind)
		end,
		paint = function(f, m, mode)
			f.psModel = m
			local list = f.List
			for i = #list, 1, -1 do list[i] = nil end
			local compact = mode == "compact"
			local r = f.Goal
			-- The step's action, "Disenchant green items" with 4/20 in the count column (KindCraft's `title`), no bar: the
			-- skill line above says the skill (GF.SkillRowGoal's `text`, as a gathering step's action row). Untitled: the
			-- skill goal.
			local text = m.title or (L["Raise"] .. " " .. tostring(m.skill) .. " " .. format(L["to %d"], m.level))
			GF.PaintGoalRow(r, GF.SkillRowGoal(r, m.goal, C().SpellIcon and C().SpellIcon(DE_SPELL), text), true, true)
			local choices = not compact and #m.ways > 1
			-- Where the spell is (the title's " · " rest) goes in the row's tooltip (GF.SpellWhere: the hint; any facts
			-- before it stay on the line under it); compact: how many greens the bags hold.
			local facts, hint = GF.SpellWhere(m.where)
			r.psWhereTip = hint
			local sub = compact and deCount(m) or facts or nil
			UI.SetCounted(r.Sub, sub or "")
			r.Sub:SetShown(sub ~= nil)
			r.psIndent = 0
			list[1] = r
			local nw, ni, np = 0, 0, 0
			if not compact then
				-- "Pick one way": the first line of the ways, on their text column (GF.PickLabel, as a get step's).
				if choices then
					np = 1
					local l = GF.PickLabel(f, 1)
					l.Text:SetText(L["Pick one way"])
					l.psIndent = 16
					list[#list + 1] = l
				end
				for _, w in ipairs(m.ways) do
					nw = nw + 1
					local wr = deWayRow(f, nw)
					local wg = wr.psGoal
					if type(wg) ~= "table" or wg.psKind ~= "deWay" then wg = { psKind = "deWay" } end
					wg.t, wg.index, wg.status, wg.text = w.way == "auction" and "buy" or "collect", w.goalIndex, "active", deWayText(w)
					wg.art = nil
					GF.PaintGoalRow(wr, wg, false)
					if choices then radio(wr, w.current) else noRadio(wr) end
					W.Color(wr.Text, w.current and "text" or "textDim")
					local ws = deSub(w, m)
					UI.SetCounted(wr.Sub, ws or "")
					wr.Sub:SetShown(ws ~= nil)
					wr.psWay, wr.psDE, wr.psIndent = w, m, 16
					wr.psButton:SetShown(w.way == "auction")
					list[#list + 1] = wr
					-- The greens the bags hold, under their way while it is taken: the first is the one the buttons cast on.
					if w.way == "disenchant" and w.current then
						for k, e in ipairs(m.items) do
							ni = ni + 1
							local ir = deItemRow(f, ni)
							local ig = ir.psGoal
							if type(ig) ~= "table" or ig.psKind ~= "deItem" then ig = { psKind = "deItem" } end
							ig.t, ig.index, ig.status = "collect", w.goalIndex, "active"
							ig.text = itemHex(e.item, e.name)
							ig.art = e.icon or (C().ItemIcon and C().ItemIcon(e.item))
							GF.PaintGoalRow(ir, ig, false)
							noRadio(ir)
							local is = k == 1 and L["Next \194\183 click its icon on your screen"] or nil
							UI.SetCounted(ir.Sub, is or "")
							ir.Sub:SetShown(is ~= nil)
							ir.psEntry, ir.psIndent = e, 32
							list[#list + 1] = ir
						end
						if m.more > 0 then
							ni = ni + 1
							local mr = deItemRow(f, ni)
							local mg = mr.psGoal
							if type(mg) ~= "table" or mg.psKind ~= "deItem" then mg = { psKind = "deItem" } end
							mg.t, mg.index, mg.status, mg.art = "collect", w.goalIndex, "active", nil
							mg.text = format(L["and %d more"], m.more)
							GF.PaintGoalRow(mr, mg, false)
							noRadio(mr)
							W.Color(mr.Text, "textDim")
							mr.Sub:Hide()
							mr.psEntry, mr.psIndent = nil, 32
							list[#list + 1] = mr
						end
					end
				end
			end
			for i = nw + 1, #f.Ways do f.Ways[i]:Hide() end
			for i = ni + 1, #f.Items do f.Items[i]:Hide() end
			for i = np + 1, #f.Picks do f.Picks[i]:Hide() end
		end,
		layout = function(f, _, width) return layoutList(f, width) end,
	})

	---------------------------------------------------------------------------
	-- The shopping list: one folded row
	---------------------------------------------------------------------------

	-- Opened per guide while the session lasts; folded at first.
	local openOf = {}

	-- A material's row: the whole row hovers as its item (the game's tooltip, what the bags, bank and mail hold of
	-- what the section asks under it); Shift-click links it.
	local function shopEnter(self)
		if not self.psItem then return end
		W.ItemTip(self, self.psItem, function(tip)
			if self.psCount and W.TooltipLines then
				tip:AddLine(" ")
				W.TooltipLines(tip, { { left = L["Progress"], right = self.psCount } })
			end
		end, GF.TooltipAnchor and GF.TooltipAnchor() or nil)
	end
	local function shopRow(f, i)
		local row = f.Rows[i]
		if row then return row end
		row = CreateFrame("Button", nil, f)
		row:SetHitRectInsets(EDGE, 0, 0, 0)
		W.Hover(row, 0.6)
		row.Tile = tile(row, 18)
		row.Name = W.Text(row, "label", "item")
		row.Count = W.Text(row, "number", "text")
		row:SetScript("OnEnter", shopEnter)
		row:SetScript("OnLeave", function(self) W.TipHide(self) end)
		row:SetScript("OnClick", ns.Hook("click GuideFrameKindCraft row", function(self) if self.psItem and IsModifiedClick and IsModifiedClick("CHATLINK") then W.ItemClick(self.psItem) end end))
		f.Rows[i] = row
		return row
	end

	GF.RegisterRegion("shopping", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Rule = W.Divider(f)
			f.Head = CreateFrame("Button", nil, f)
			f.Head:SetHitRectInsets(EDGE, 0, 0, 0)
			W.Hover(f.Head, 0.6)
			f.Head.Chev = f.Head:CreateTexture(nil, "ARTWORK")
			f.Head.Chev:SetSize(10, 10)
			W.Color(f.Head.Chev, "textDim")
			f.Head.Text = W.Text(f.Head, "label", "textDim")
			f.Head.Text:SetText(L["Shopping list"])
			f.Head.Right = W.Text(f.Head, "small", "textDim")
			-- The whole shopping list in its own window (UI/AuctionBuys.lua: what is still to buy, with counts and
			-- prices, and the arrow to an auctioneer), folded or open (#4274).
			f.Head.Open = W.IconButton(f.Head, "icon-buy", 22, L["Open the shopping list"], function()
				if UI.AuctionBuys and UI.AuctionBuys.Show then UI.AuctionBuys.Show() end
			end, 14)
			-- Folded or opened: the rows are written on a render (paint), so the card is filled again, not only laid out.
			f.Head:SetScript("OnClick", ns.Hook("click GuideFrameKindCraft f.Head", function()
				local id = guideId() or ""
				openOf[id] = not openOf[id] or nil
				if GF.Refill then GF.Refill() end
			end))
			f.Rows = {}
			f.Buy = W.Button(f, L["Buy the whole list"], function()
				local m = f.psModel
				if not m then return end
				for _, b in ipairs(m.buy) do setWay(b.item, "buy") end
				buyList(m.buy)
				if UI.AuctionBuys and UI.AuctionBuys.Show then UI.AuctionBuys.Show() end
			end, { height = 22 })
			return f
		end,
		-- None in compact, nor for a guide that levels one gathering profession (GuideKinds: its tools are steps).
		model = function(view, kind)
			if GF.Compact() or not GF.KindHas("shoppingList") then return nil end
			local e = E()
			local m = e and e.KindModel and e.KindModel("shopping", view, kind)
			-- A section with nothing to get shows no list at all, never "0 / 0".
			return m and m.rows[1] and m or nil
		end,
		paint = function(f, m)
			f.psModel = m
			local open = openOf[guideId() or ""] and true or false
			f.psOpen = open
			f.Head.Text:SetText(L["Shopping list"])
			-- What is left to get, in words ("2 to buy"), then "All bought" in the success colour: a bare "0 / 2"
			-- says nothing before a row is read.
			local left = #m.rows - m.met
			f.Head.Right:SetText(left > 0 and format(L["%d to buy"], left) or L["All bought"])
			W.Color(f.Head.Right, left > 0 and "textDim" or "success")
			f.Head.Chev:SetTexture(Theme.Media(open and "chevron-up" or "chevron-down"))
			local n = 0
			if open then
				for _, r in ipairs(m.rows) do
					n = n + 1
					local row = shopRow(f, n)
					setTile(row.Tile, r.item, r.way == "buy" and "buy" or "collect")
					local met = r.have >= r.need
					-- A met row steps back: its name out of its item colour into textMuted, its count in success.
					row.Name:SetText(met and r.name or itemHex(r.item, r.name))
					W.Color(row.Name, met and "textMuted" or "item")
					row.Count:SetText(format("%s/%s", ns.Thousands(r.have), ns.Thousands(r.need)))
					W.Color(row.Count, met and "success" or "textDim")
					row.psItem, row.psCount = r.item, row.Count:GetText()
					GF.Hook("guideKindRow", row, r.item, { kind = "supply", done = met, current = false, way = r.way })
				end
			end
			for i = n + 1, #f.Rows do f.Rows[i]:Hide() end
			f.psN = n
			f.Buy:SetShown(open and m.buy[1] ~= nil)
		end,
		layout = function(f, _, width)
			local y = 6
			f.Rule:ClearAllPoints()
			f.Rule:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, -y)
			f.Rule:SetPoint("TOPRIGHT", f, "TOPRIGHT", -PAD, -y)
			y = y + 2
			local hh = 26
			local h = f.Head
			h:ClearAllPoints()
			h:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -y)
			h:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, -y)
			h:SetHeight(hh)
			h.Chev:ClearAllPoints()
			h.Chev:SetPoint("LEFT", h, "LEFT", PAD + 2, 0)
			h.Open:ClearAllPoints()
			h.Open:SetPoint("RIGHT", h, "RIGHT", -PAD + 4, 0)
			h.Right:ClearAllPoints()
			h.Right:SetPoint("RIGHT", h.Open, "LEFT", -4, 0)
			h.Text:ClearAllPoints()
			h.Text:SetPoint("LEFT", h, "LEFT", TEXT_X, 0)
			h.Text:SetWidth(max(40, width - TEXT_X - PAD - h.Open:GetWidth() - h.Right:GetStringWidth() - 12))
			y = y + hh
			local rh = 24
			for i = 1, f.psN or 0 do
				local row = f.Rows[i]
				row:ClearAllPoints()
				row:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -y)
				row:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, -y)
				row:SetHeight(rh)
				row.Tile:ClearAllPoints()
				row.Tile:SetPoint("LEFT", row, "LEFT", TEXT_X - 24, 0)
				row.Count:ClearAllPoints()
				row.Count:SetPoint("RIGHT", row, "RIGHT", -PAD, 0)
				row.Name:ClearAllPoints()
				row.Name:SetPoint("LEFT", row, "LEFT", TEXT_X, 0)
				row.Name:SetWidth(max(40, width - TEXT_X - PAD - row.Count:GetStringWidth() - 8))
				row:Show()
				y = y + rh
			end
			if f.Buy:IsShown() then
				f.Buy:ClearAllPoints()
				f.Buy:SetPoint("TOPLEFT", f, "TOPLEFT", TEXT_X, -(y + 4))
				y = y + 4 + f.Buy:GetHeight() + 4
			end
			return floor(y + 4 + 0.5)
		end,
	})

	---------------------------------------------------------------------------
	-- Reputation: the turn-in card and More reputation
	---------------------------------------------------------------------------

	GF.RegisterRegion("turnin", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Card = CreateFrame("Frame", nil, f)
			f.Card.psCard = true
			Theme.Skin(f.Card, "button")
			f.Bar = accentBar(f.Card)
			f.Glyph = glyph(f.Card, "turnin", 16, "accent")
			f.Name = W.Text(f.Card, "goal", "quest")
			f.Chip = W.Chip(f.Card)
			f.What = W.Text(f.Card, "small", "textDim")
			f.Who = W.Text(f.Card, "small", "textDim")
			f.Rule = W.Divider(f.Card)
			f.Ready = W.Text(f.Card, "label", "success")
			f.Check = glyph(f.Card, "complete", 13, "success")
			f.Check:SetTexture(Theme.Media("check"))
			f.Go = W.Button(f.Card, L["Guide me"], function()
				local m = f.psModel
				if m then guideTo(m.step, m.goalIndex) end
			end, { height = 24, primary = true })
			-- Compact
			f.Line = W.Text(f, "goal", "quest")
			f.LineGlyph = glyph(f, "turnin", 14, "accent")
			f.LineRight = W.Text(f, "number", "success")
			return f
		end,
		model = function(view, kind)
			local e = E()
			return e and e.KindModel and e.KindModel("turnin", view, kind)
		end,
		paint = function(f, m)
			f.psModel = m
			bareIn(f.Card)
			f.Name:SetText(m.title)
			if m.repeatable then W.SetChip(f.Chip, L["Repeatable"]) else f.Chip:Hide() end
			local parts = {}
			for _, it in ipairs(m.items) do parts[#parts + 1] = format(L["%d %s"], it.count, itemHex(it.item, it.name)) end
			local what = format(L["%s a turn-in"], table.concat(parts, " + "))
			if m.rep then what = what .. DOT .. format(L["+%d reputation"], m.rep) end
			f.What:SetText(what)
			local where = m.map and UI.MapName(m.map)
			f.Who:SetText((m.npc and hexed("npc", m.npc) or "") .. (m.npc and where and DOT or "") .. (where or ""))
			if m.ready > 0 then
				f.Ready:SetText(format(L["Turn in %d now"], m.ready))
				W.Color(f.Ready, "success")
				f.Check:Show()
				f.Go:Show()
			else
				local sh = m.short
				f.Ready:SetText(sh and format(L["Next turn-in: %d more %s"], sh.count, itemHex(sh.item, sh.name)) or "")
				W.Color(f.Ready, "textDim")
				f.Check:Hide()
				f.Go:Hide()
			end
			f.Line:SetText(m.title)
			-- Compact: what the line is for at its right, how many are ready or how many items more.
			if m.ready > 0 then
				f.LineRight:SetText(format(L["%d ready"], m.ready))
				W.Color(f.LineRight, "success")
			else
				f.LineRight:SetText(m.short and format(L["%d more"], m.short.count) or "")
				W.Color(f.LineRight, "textDim")
			end
		end,
		layout = function(f, m, width, mode)
			local compact = mode == "compact"
			f.Card:SetShown(not compact)
			for _, r in ipairs({ f.Line, f.LineGlyph, f.LineRight }) do r:SetShown(compact) end
			if compact then
				local h = 24
				f.LineGlyph:ClearAllPoints()
				f.LineGlyph:SetPoint("LEFT", f, "TOPLEFT", PAD, -h / 2)
				f.LineRight:ClearAllPoints()
				f.LineRight:SetPoint("RIGHT", f, "TOPRIGHT", -PAD, -h / 2)
				f.Line:ClearAllPoints()
				f.Line:SetPoint("LEFT", f, "TOPLEFT", PAD + 22, -h / 2)
				f.Line:SetWidth(max(40, width - PAD * 2 - 22 - f.LineRight:GetStringWidth() - 8))
				return h
			end
			local cx, cw, inner = PAD - 4, width - (PAD - 4) * 2, 12
			f.Card:ClearAllPoints()
			f.Card:SetPoint("TOPLEFT", f, "TOPLEFT", cx, -4)
			f.Card:SetWidth(cw)
			f.Glyph:ClearAllPoints()
			f.Glyph:SetPoint("TOPLEFT", f.Card, "TOPLEFT", inner, -12)
			local tx = inner + 26
			local chipW = f.Chip:IsShown() and f.Chip:GetWidth() + 8 or 0
			f.Chip:ClearAllPoints()
			f.Chip:SetPoint("TOPRIGHT", f.Card, "TOPRIGHT", -inner, -10)
			f.Name:ClearAllPoints()
			f.Name:SetPoint("TOPLEFT", f.Card, "TOPLEFT", tx, -10)
			f.Name:SetWidth(max(40, cw - tx - inner - chipW))
			f.What:ClearAllPoints()
			f.What:SetPoint("TOPLEFT", f.Name, "BOTTOMLEFT", 0, -4)
			f.What:SetWidth(max(40, cw - tx - inner))
			f.Who:ClearAllPoints()
			f.Who:SetPoint("TOPLEFT", f.What, "BOTTOMLEFT", 0, -3)
			f.Who:SetWidth(max(40, cw - tx - inner))
			local y = 10 + f.Name:GetStringHeight() + 4 + f.What:GetStringHeight() + 3 + f.Who:GetStringHeight() + 10
			local shown = (f.Ready:GetText() or "") ~= ""
			f.Rule:SetShown(shown)
			f.Ready:SetShown(shown)
			if shown then
				f.Rule:ClearAllPoints()
				f.Rule:SetPoint("TOPLEFT", f.Card, "TOPLEFT", inner, -y)
				f.Rule:SetPoint("TOPRIGHT", f.Card, "TOPRIGHT", -inner, -y)
				local mid = y + 16
				f.Check:ClearAllPoints()
				f.Check:SetPoint("LEFT", f.Card, "TOPLEFT", inner, -mid)
				f.Ready:ClearAllPoints()
				f.Ready:SetPoint("LEFT", f.Card, "TOPLEFT", f.Check:IsShown() and inner + 20 or inner, -mid)
				local bw = 0
				if f.Go:IsShown() then
					f.Go:ClearAllPoints()
					f.Go:SetPoint("RIGHT", f.Card, "TOPRIGHT", -inner, -mid)
					bw = f.Go:GetWidth() + 8
				end
				f.Ready:SetWidth(max(40, cw - inner * 2 - bw - (f.Check:IsShown() and 20 or 0)))
				y = y + 32 + 4
			end
			f.Card:SetHeight(y)
			return floor(y + 12 + 0.5)
		end,
	})

	GF.RegisterRegion("more", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Head = W.Text(f, "heading", "text")
			f.Head:SetText(L["More reputation"])
			f.Rows = {}
			return f
		end,
		model = function(view, kind)
			local e = E()
			local m = e and e.KindModel and e.KindModel("more", view, kind)
			-- Compact lists none of it, but the goals its rows stand for still leave the card.
			if m and GF.Compact() then
				if not (m.covers and m.covers[1]) then return nil end
				return { covers = m.covers }
			end
			return m
		end,
		paint = function(f, m)
			f.Head:SetText(L["More reputation"])
			for i, q in ipairs(m) do
				local row = f.Rows[i]
				if not row then
					row = CreateFrame("Button", nil, f)
					row.Glyph = glyph(row, "accept", 12)
					row.Name = W.Text(row, "label", "quest")
					row.Right = W.Text(row, "small", "textDim")
					row:SetScript("OnClick", ns.Hook("click GuideFrameKindCraft row", function(self) if self.psStep then guideTo(self.psStep, self.psGoal) end end))
					f.Rows[i] = row
				end
				row.psStep, row.psGoal = q.step, q.goalIndex
				row.Name:SetText(q.title)
				local right
				if q.from then
					right = format(L["from %s"], q.from)
				else
					local bits = { q.rep and format(q.once and L["+%d once"] or L["+%d each"], q.rep) or (q.once and L["once"] or L["repeats"]) }
					if q.progress and q.progress.max then bits[#bits + 1] = format(L["%d / %d"], q.progress.cur or 0, q.progress.max) end
					right = table.concat(bits, DOT)
				end
				row.Right:SetText(right)
				W.Color(row.Name, q.from and "textDim" or "quest")
				W.Color(row.Glyph, q.current and "accent" or "textDim")
				GF.Hook("guideKindRow", row, q.quest, { kind = "more", done = false, current = q.current and true or false })
				row:Show()
			end
			for i = #m + 1, #f.Rows do f.Rows[i]:Hide() end
			f.psN = #m
		end,
		layout = function(f, _, width, mode)
			if mode == "compact" then return 0 end
			local y = 6
			f.Head:ClearAllPoints()
			f.Head:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, -y)
			y = y + f.Head:GetStringHeight() + 6
			local rh = 22
			for i = 1, f.psN or 0 do
				local row = f.Rows[i]
				row:ClearAllPoints()
				row:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -y)
				row:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, -y)
				row:SetHeight(rh)
				row.Glyph:ClearAllPoints()
				row.Glyph:SetPoint("LEFT", row, "LEFT", PAD + 1, 0)
				row.Right:ClearAllPoints()
				row.Right:SetPoint("RIGHT", row, "RIGHT", -PAD, 0)
				row.Name:ClearAllPoints()
				row.Name:SetPoint("LEFT", row, "LEFT", PAD + 22, 0)
				row.Name:SetWidth(max(40, width - PAD * 2 - 22 - row.Right:GetStringWidth() - 8))
				y = y + rh
			end
			return floor(y + 6 + 0.5)
		end,
	})

	-- Repaint on what changes the models without a step change: the ways, prices, crafts made, bags.
	if GF.live then
		local function again() if GF.Render then GF.Render() end end
		ns.On("MATERIALS_CHANGED", again)
		ns.On("MATERIALS_PRICES", again)
		ns.On("KIND_CRAFT_MADE", again)
		-- The bags' greens and the way picked on a disenchanting step (QoL/DisenchantBag.lua).
		ns.On("DISENCHANT_BAG_CHANGED", function() if GF.RegionShown("disenchant") then again() end end)
		-- The areas: their ranking, the arrow's area, the mined-out line (Engine's AREA_CHANGED).
		ns.On("AREA_CHANGED", function() if GF.RegionShown("get") or GF.RegionShown("areas") then again() end end)
		-- Bag space on a get step (#3650): freeing or filling unrelated bag slots skips Engine's ItemsChanged check.
		ns.RegisterEvent("BAG_UPDATE_DELAYED", function()
			if not GF.RegionShown("get") then return end
			local m = GF.RegionModel("get")
			local was = m and m.bagShort
			local now = m and KC() and KC().BagShortage and KC().BagShortage(m.items)
			if (was and was.need) ~= (now and now.need) or (was and was.free) ~= (now and now.free) then
				again()
			end
		end)
		-- Open <Profession> (secure) shows or hides only out of combat: once the fight ends.
		ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
			if secure and secure.psSlot then placeSecure(secure.psSlot) end
			if GF.RegionShown("stretch") then again() end
		end)
		-- The Auction House way's button: Buy list while an Auction House is open, else Guide me
		-- (a frame later: the game's window shows or hides on the same event).
		local function auction() if GF.RegionShown("get") then ns.After(0, again) end end
		ns.RegisterEvent("AUCTION_HOUSE_SHOW", auction)
		ns.RegisterEvent("AUCTION_HOUSE_CLOSED", auction)
	end
end)
