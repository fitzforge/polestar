-- The dungeon kind's regions in the guide window (UI/GuideFrameRegions.lua;
-- docs/DESIGN.md, "The Guide Window"), outside the dungeon. Their models:
-- Core/KindDungeon.lua. What the Dungeons hub already says (the level range, the
-- group, the best level) and what the step list holds (every pick-up step, a missing
-- key, the way in with the instance count) is not repeated here.
--
--   brief     the dungeon's picture (its loading screen, Dungeons.Art; else the
--             entrance's zone painting) with its name
--   ready     one line, only while the character is under the dungeon's floor:
--             "Level 15: come back at 18"
--   skipped   one line, only while the plan leaves out a quest the player skipped (or whose
--             chain's start they skipped): "Left out: you skipped them", their count in the count
--             column, Review opening the list, each quest (the quest glyph) with its Unskip it
--   runs      only on the step the pick-up guide opened at, while its plan opens a chain that
--             needs another run: "One run: 7 quests" with its XP in the right-hand column ("24k XP"),
--             then a line a chain, most XP first ("“The Fate of the Kingdom” needs a second run",
--             "+9k XP" in the column; its quests in the tooltip), four at most: past four, three and
--             "2 more chains" (the rest in its tooltip)
--   (step)    the step's own header and goal rows, as the leveling view shows
--             them (GF.REGIONS' "step"): a prerequisite's accept and kills, a
--             page quest's work out in the world (Dungeons.OutsideWork), the key
--             or attunement still missing, the way in
-- Compact: one line each. The regions' own rows are goal-like (24px) and painted
-- as goal rows; a skin's guideKindRow hook dresses each (info.kind "ready" | "skipped" | "runs" | "nextrun").
-- The hand-in trip (the "handin" kind: GF.REGIONS.handin, the step, then this):
--   nextrun   on the stop that offers a quest done in another run, under its turn-in, standing for its
--             accept until the player chooses: "This chain continues in another run", a line a chain,
--             Pick it up for my next run (+2 quests, about 9k XP) and I'm done with this dungeon; once
--             left out, "Left out: “…”" with Unskip it (info.option "pick" | "done" | "left").
--             Compact: the head and the options' labels.

local ADDON, ns = ...
ns.UI.GuideFrame.Part(function(GF)
	local Theme, W, L = ns.Theme, ns.Widgets, ns.L
	local floor, max, format = math.floor, math.max, string.format
	local ROW = 24
	local ART_H = 86

	local PAD, ICON, TEXT_X = 14, 15, 39
	GF.Bind(function(_, m) PAD, ICON, TEXT_X = m.PAD, m.ICON, m.TEXT_X end)

	local function D() return ns.Dungeons end
	local function E() return GF.Engine() end
	local function model(id) return function(view, kind) local En = E(); return En and En.KindModel and En.KindModel(id, view, kind) or nil end end
	local function col(token, text) return "|c" .. Theme.Hex(token) .. tostring(text) .. "|r" end
	local function hook(row, item, info) if GF.Hook then GF.Hook("guideKindRow", row, item, info) end end

	-- A goal-like row: glyph, text, a right-hand figure and the 2px accent bar of the row the step works on.
	local function row(parent)
		local r = CreateFrame("Frame", nil, parent)
		r:SetHeight(ROW)
		r.Icon = W.Tex(r, "ARTWORK")
		r.Text = W.Text(r, "goal", "text")
		r.Right = W.Text(r, "number", "text")
		r.Right:SetJustifyH("RIGHT")
		r.Bar = W.Tex(r, "ARTWORK", nil, "accent")
		r.Bar:SetWidth(2)
		r.Bar:Hide()
		return r
	end
	-- Lays r out `width` wide from y, one line. -> its height
	local function place(r, parent, y, width)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -y)
		r:SetPoint("TOPRIGHT", parent, "TOPRIGHT", 0, -y)
		r.Icon:SetSize(ICON, ICON)
		r.Icon:ClearAllPoints()
		r.Icon:SetPoint("CENTER", r, "TOPLEFT", PAD + ICON / 2, -ROW / 2)
		r.Right:ClearAllPoints()
		r.Right:SetPoint("RIGHT", r, "TOPRIGHT", -PAD, -ROW / 2)
		local rw = r.Right:GetText() and r.Right:GetText() ~= "" and floor(r.Right:GetStringWidth() + 0.5) + 8 or 0
		r.Text:ClearAllPoints()
		r.Text:SetPoint("LEFT", r, "TOPLEFT", TEXT_X, -ROW / 2)
		r.Text:SetWidth(max(20, width - TEXT_X - PAD - rw))
		r:SetHeight(ROW)
		r.Bar:ClearAllPoints()
		r.Bar:SetPoint("TOPLEFT", r, "TOPLEFT", 0, 0)
		r.Bar:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 0, 0)
		r:Show()
		return ROW
	end
	local function glyph(r, media, token)
		r.Icon:SetTexture(Theme.Media(media))
		W.Color(r.Icon, token)
	end

	---------------------------------------------------------------------------
	-- brief
	---------------------------------------------------------------------------

	GF.RegisterRegion("brief", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			local ZA = ns.UI.ZoneArt
			-- The picture sits back so the name and the step lead: 60% desaturated (ZoneArt's own
			-- 20% leaves a loading screen loud) and a deep fade under the name.
			f.Art = ZA.Create(f, 300, ART_H, "bg", 0.9)
			f.Art.psDesat = 0.6
			f.Art:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
			f.Name = W.Text(f.Art.Over, "display", "text")
			Theme.SetShadow(f.Name, true)
			-- Compact: one line.
			f.Line = row(f)
			return f
		end,
		model = model("brief"),
		paint = function(f, m, mode)
			f.Name:SetText(m.name)
			if mode == "compact" then
				glyph(f.Line, "icon-dungeon", "dungeon")
				f.Line.Text:SetText(m.name)
				f.Line.Right:SetText("")
				hook(f.Line, m, { kind = "ready", current = false })
			end
			-- The picture once per dungeon (a width change redraws its crop in layout).
			if f.psKey ~= m.key then
				f.psKey = m.key
				f.psPic = m.art
				f.psW = nil
			end
		end,
		layout = function(f, m, width, mode)
			local compact = mode == "compact"
			f.Art:SetShown(not compact)
			if compact then return place(f.Line, f, 0, width) end
			f.Line:Hide()
			local a = f.Art
			if f.psW ~= width then
				f.psW = width
				a:SetSize(width, ART_H)
				a.psW, a.psH = width, ART_H
				local ZA = ns.UI.ZoneArt
				local d = D().Get(m.key)
				local e = d and d.entrance
				if not (f.psPic and ZA.Picture(a, f.psPic)) then ZA.Paint(a, e and e.map or (d and d.zone), e and e.x, e and e.y, 1) end
			end
			f.Name:ClearAllPoints()
			f.Name:SetPoint("BOTTOMLEFT", a, "BOTTOMLEFT", PAD, 12)
			f.Name:SetWidth(width - 2 * PAD)
			return ART_H + 8
		end,
	})

	---------------------------------------------------------------------------
	-- ready
	---------------------------------------------------------------------------

	-- The model is there only under the dungeon's floor.
	GF.RegisterRegion("ready", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Level = row(f)
			return f
		end,
		model = model("ready"),
		paint = function(f, m)
			glyph(f.Level, "icon-level", "warning")
			f.Level.Text:SetText(col("warning", format(L["Level %d: come back at %d"], m.level, m.floor)))
			f.Level.Right:SetText("")
			hook(f.Level, m, { kind = "ready", done = false })
		end,
		layout = function(f, m, width)
			return place(f.Level, f, 0, width)
		end,
	})

	---------------------------------------------------------------------------
	-- skipped
	---------------------------------------------------------------------------

	-- Brings a quest back (Engine.SkipQuest off: the quest itself, or the skipped start of its chain), and
	-- builds the dungeon's pick-up guide again where it is the open one: the quest's steps are in it.
	local function unskip(r)
		local En = E()
		if not (r.psBy and En and En.SkipQuest) then return end
		En.SkipQuest(r.psBy, false)
		local g = En.GetGuide and En.GetGuide()
		local Dg = D()
		if Dg and Dg.PickUp and r.psKey and g and g.id == "lookup/pickup/" .. r.psKey then Dg.PickUp(r.psKey) end
		GF.Update()
	end

	-- One line while the plan leaves out a quest the player skipped: "Left out: you skipped them", how many
	-- in the right-hand count column, and Review, which opens the list (kept by the window, folded on a new
	-- dungeon): each quest, what it comes after when its chain's start is the skip, and Unskip it.
	GF.RegisterRegion("skipped", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			local h = CreateFrame("Button", nil, f)
			f.Head = h
			h.Icon = W.Tex(h, "ARTWORK")
			h.Text = W.Text(h, "goal", "text")
			h.Text:SetWordWrap(true)
			h.Right = W.Text(h, "label", "accent")
			h.Count = W.Text(h, "number", "textMuted")
			h.Count:SetJustifyH("RIGHT")
			h.Chevron = W.Tex(h, "ARTWORK", nil, "textMuted")
			W.Hover(h, 0.7)
			h:SetScript("OnClick", function() f.psOpen = not f.psOpen; GF.Update() end)
			f.Rows = {}
			return f
		end,
		model = model("skipped"),
		paint = function(f, m, mode)
			if f.psKey ~= m.key then f.psKey, f.psOpen = m.key, false end
			local h = f.Head
			glyph(h, "skip", "textMuted")
			h.Text:SetText(L["Left out: you skipped them"])
			h.Count:SetText(tostring(m.count))
			h.Right:SetText(L["Review"])
			h.Chevron:SetTexture(Theme.Media(f.psOpen and "chevron-up" or "chevron-down"))
			hook(h, m, { kind = "skipped", current = false })
			for i, it in ipairs(m.items) do
				local r = f.Rows[i]
				if not r then
					r = row(f)
					r.Sub = W.Text(r, "small", "textMuted")
					r.Link = W.Link(r, L["Unskip it"], function() unskip(r) end)
					r.Link.psTip = nil
					f.Rows[i] = r
				end
				r.psBy, r.psKey = it.by, m.key
				-- The quest glyph (the leveling "left out here" list's), not the head's skip glyph again.
				r.Icon:SetTexture(Theme.VerbIcon("accept"))
				W.Color(r.Icon, "textMuted")
				r.Text:SetText(col("quest", ns.Quoted(it.title) or it.title or ""))
				r.Sub:SetText(it.byTitle and col("textMuted", format(L["After %s"], ns.Quoted(it.byTitle) or it.byTitle)) or "")
				r.psTwo = it.byTitle ~= nil
				W.SetLinkText(r.Link, L["Unskip it"])
				hook(r, it, { kind = "skipped", current = false })
			end
			f.psRows = #m.items
			for i = f.psRows + 1, #f.Rows do f.Rows[i]:Hide() end
		end,
		layout = function(f, m, width)
			local h = f.Head
			h:ClearAllPoints()
			h:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
			h:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)
			h.Icon:SetSize(ICON, ICON)
			h.Icon:ClearAllPoints()
			h.Icon:SetPoint("TOPLEFT", h, "TOPLEFT", PAD, -(ROW - ICON) / 2)
			h.Chevron:SetSize(12, 12)
			h.Chevron:ClearAllPoints()
			h.Chevron:SetPoint("TOPRIGHT", h, "TOPRIGHT", -PAD, -(ROW - 12) / 2)
			h.Right:ClearAllPoints()
			h.Right:SetPoint("RIGHT", h.Chevron, "LEFT", -6, 0)
			local rw = floor(h.Right:GetStringWidth() + 0.5)
			h.Count:ClearAllPoints()
			h.Count:SetPoint("RIGHT", h.Right, "LEFT", -10, 0)
			local cw = floor(h.Count:GetStringWidth() + 0.5)
			h.Text:ClearAllPoints()
			h.Text:SetPoint("TOPLEFT", h, "TOPLEFT", TEXT_X, -5)
			h.Text:SetWidth(max(20, width - TEXT_X - PAD - 12 - 6 - rw - 10 - cw - 8))
			local hh = max(ROW, floor(h.Text:GetStringHeight() + 0.5) + 10)
			h:SetHeight(hh)
			h:Show()
			local y = hh
			for i = 1, f.psRows or 0 do
				local r = f.Rows[i]
				r:SetShown(f.psOpen and true or false)
				if f.psOpen then
					r:ClearAllPoints()
					r:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -y)
					r:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, -y)
					r.Icon:SetSize(ICON, ICON)
					r.Icon:ClearAllPoints()
					r.Icon:SetPoint("CENTER", r, "TOPLEFT", PAD + ICON / 2, -ROW / 2)
					r.Link:ClearAllPoints()
					r.Link:SetPoint("RIGHT", r, "TOPRIGHT", -PAD, -ROW / 2)
					r.Text:ClearAllPoints()
					r.Text:SetPoint("LEFT", r, "TOPLEFT", TEXT_X, -ROW / 2)
					r.Text:SetWidth(max(20, width - TEXT_X - PAD - r.Link:GetWidth() - 8))
					local rh = ROW
					r.Sub:SetShown(r.psTwo and true or false)
					if r.psTwo then
						r.Sub:ClearAllPoints()
						r.Sub:SetPoint("TOPLEFT", r, "TOPLEFT", TEXT_X, -(ROW - 4))
						r.Sub:SetWidth(max(20, width - TEXT_X - PAD))
						rh = ROW - 4 + floor(r.Sub:GetStringHeight() + 0.5) + 4
					end
					r:SetHeight(rh)
					y = y + rh
				end
			end
			return y
		end,
	})

	---------------------------------------------------------------------------
	-- runs
	---------------------------------------------------------------------------

	-- What one run does, quieter than the step under it (context, not a thing to do), then a line a chain that
	-- needs another run, small, the quest's title in the quest colour: a small table, the words on the left and
	-- the XP in a right-hand column of their own (so a figure never breaks across lines: "about / 11k XP"),
	-- muted. A chain's line wraps to two lines at most (compact: one); its tooltip says its quests and XP in
	-- words. Most XP first; four chains at most, past four the first three and "N more chains", whose tooltip
	-- lists the rest.
	local SHOW_CHAINS = 4
	local function tipAnchor() return GF.TooltipAnchor and GF.TooltipAnchor() or "ANCHOR_RIGHT" end
	local function runsTip(l)
		local t = l.psTip
		if t then W.Tooltip(l, tipAnchor(), t.title, t.lines) end
	end
	local function runsLine(f, i)
		local l = f.Lines[i]
		if l then return l end
		l = CreateFrame("Frame", nil, f)
		l.Text = W.Text(l, "small", "textDim")
		l.Text:SetWordWrap(true)
		l.Text:SetJustifyH("LEFT")
		l.Fig = W.Text(l, "small", "textMuted")
		l.Fig:SetJustifyH("RIGHT")
		l:EnableMouse(true)
		l:SetScript("OnEnter", runsTip)
		l:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
		f.Lines[i] = l
		return l
	end
	local function byXp(a, b) return (a.xp or 0) > (b.xp or 0) end
	-- A chain's line that would leave one word alone on its second line ("“The Princess's Surprise” needs a
	-- second / run"), or that does not fit compact's one line, keeps its words and cuts its title instead
	-- ("“The Princess's Surp…” needs a second run"); its tooltip has it whole. A line that needs its two lines
	-- for more than one word keeps them.
	local CHAR = "[%z\1-\127\194-\244][\128-\191]*"
	local function chainText(c, title)
		return col("textDim", (ns.KindDungeon.RunLine(c, col("quest", ns.Quoted(title) or title))))
	end
	local function plain(s) return (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
	local function fitTitle(l, tw)
		local c = l.psChain
		if not c then return end
		local fs, room = l.Text, tw - 1
		local full = chainText(c, c.title or "")
		if W.TextWidth(fs, full) <= room then return end
		if l.psMax ~= 1 then
			local head = plain(full):match("^(.*)%s%S+$")
			if not head or W.TextWidth(fs, head) > room then fs:SetText(full); return end
		end
		local chars = {}
		for ch in (c.title or ""):gmatch(CHAR) do chars[#chars + 1] = ch end
		local lo, hi, best = 4, #chars - 1, nil
		while lo <= hi do
			local mid = floor((lo + hi) / 2)
			local t = chainText(c, table.concat(chars, "", 1, mid):gsub("%s+$", "") .. "\226\128\166")
			if W.TextWidth(fs, t) <= room then best, lo = t, mid + 1 else hi = mid - 1 end
		end
		fs:SetText(best or full)
	end
	GF.RegisterRegion("runs", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Head = row(f)
			f.Head.Fig = W.Text(f.Head, "small", "textMuted")
			f.Head.Fig:SetJustifyH("RIGHT")
			f.Lines, f.psChains = {}, {}
			return f
		end,
		model = model("runs"),
		paint = function(f, m, mode)
			local KD = ns.KindDungeon
			local h = f.Head
			local head, fig = KD.RunHead(m.one)
			f.psHead = head ~= nil
			if head then
				glyph(h, "icon-dungeon", "dungeon")
				-- Compact folds the art to a line of its own with this glyph right above: said once (the head reads
				-- under the dungeon's name, on its text column).
				h.Icon:SetShown(mode ~= "compact")
				h.Text:SetText(col("textDim", head))
				h.Text:SetMaxLines(1)
				h.Right:SetText("")
				h.Fig:SetText(fig or "")
				hook(h, m, { kind = "runs", current = false })
			end
			local chains = f.psChains
			for i = #chains, 1, -1 do chains[i] = nil end
			for i, c in ipairs(m.chains) do chains[i] = c end
			table.sort(chains, byXp)
			local shown = #chains > SHOW_CHAINS and SHOW_CHAINS - 1 or #chains
			local lines = mode == "compact" and 1 or 2
			local function quoted(c) return ns.Quoted(c.title) or c.title or "" end
			for i = 1, shown do
				local c, l = chains[i], runsLine(f, i)
				local text, cf = KD.RunLine(c, col("quest", quoted(c)))
				l.Text:SetText(col("textDim", text))
				l.Text:SetMaxLines(lines)
				l.Fig:SetText(cf or "")
				l.psChain, l.psMax = c, lines
				-- The whole line (its title cut to keep it on one line, or the line cut at two), then its quests and XP.
				l.psTip = { title = quoted(c), lines = { (KD.RunLine(c, quoted(c))), KD.RunFacts(c) } }
			end
			local n = shown
			if shown < #chains then
				-- The rest: their count, their XP together, each in the tooltip as its own line reads.
				n = n + 1
				local l, xp, tip = runsLine(f, n), 0, {}
				for i = shown + 1, #chains do
					local c = chains[i]
					xp = xp + (c.xp or 0)
					local text, cf = KD.RunLine(c, quoted(c))
					tip[#tip + 1] = cf and { left = text, right = cf } or text
				end
				local more = format(L["%d more chains"], #chains - shown)
				l.Text:SetText(col("textMuted", more))
				l.Text:SetMaxLines(1)
				l.Fig:SetText(KD.RunFig(xp) or "")
				l.psTip, l.psChain = { title = more, lines = tip }, nil
			end
			f.psLines = n
			for i = n + 1, #f.Lines do f.Lines[i]:Hide() end
		end,
		layout = function(f, m, width)
			local y = 0
			local h = f.Head
			if f.psHead then
				y = place(h, f, 0, width)
				h.Fig:ClearAllPoints()
				h.Fig:SetPoint("RIGHT", h, "TOPRIGHT", -PAD, -ROW / 2)
				local fw = h.Fig:GetText() ~= "" and floor(h.Fig:GetStringWidth() + 0.5) + 8 or 0
				h.Text:SetWidth(max(20, width - TEXT_X - PAD - fw))
			else
				h:Hide()
			end
			for i = 1, f.psLines or 0 do
				local l = f.Lines[i]
				local top = y + (i == 1 and 1 or 3)
				l:ClearAllPoints()
				l:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -top)
				l:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, -top)
				l.Fig:ClearAllPoints()
				l.Fig:SetPoint("TOPRIGHT", l, "TOPRIGHT", -PAD, 0)
				local fw = l.Fig:GetText() ~= "" and floor(l.Fig:GetStringWidth() + 0.5) + 8 or 0
				l.Text:ClearAllPoints()
				l.Text:SetPoint("TOPLEFT", l, "TOPLEFT", TEXT_X, 0)
				l.Text:SetWidth(max(20, width - TEXT_X - PAD - fw))
				fitTitle(l, max(20, width - TEXT_X - PAD - fw))
				local lh = floor(l.Text:GetStringHeight() + 0.5)
				l:SetHeight(lh)
				l:Show()
				y = top + lh
			end
			return y + 6
		end,
	})

	---------------------------------------------------------------------------
	-- nextrun (the hand-in trip's "handin" kind)
	---------------------------------------------------------------------------

	-- An option row: the whole row is the button (the profession choice's grammar), 16 in, its glyph, its label
	-- and, for Pick, a small line under it of what picking gives.
	local OPT = 16
	local function option(f, onClick)
		local r = CreateFrame("Button", nil, f)
		r.Icon = W.Tex(r, "ARTWORK")
		r.Text = W.Text(r, "goal", "text")
		r.Text:SetWordWrap(true)
		if r.Text.SetMaxLines then r.Text:SetMaxLines(2) end
		r.Sub = W.Text(r, "small", "textMuted")
		W.Hover(r, 0.7)
		r:SetScript("OnClick", onClick)
		r:SetScript("OnEnter", W.SimpleTip)
		r:SetScript("OnLeave", W.HideTip)
		return r
	end
	local function act(fn)
		return function(r)
			local KD, m = ns.KindDungeon, r:GetParent().psModel
			if m then fn(KD, m) end
			GF.Update()
		end
	end

	-- On the stop that offers a quest done in another run, under its turn-in: "This chain continues in another
	-- run", a line a chain ("“The Fate of the Kingdom” is done inside Blackrock Depths."), then Pick it up for
	-- my next run (what it gives under it) and I'm done with this dungeon (this chain, for another dungeon's).
	-- It stands for the quest's accept until one is chosen: Pick shows the accept again, Done leaves the
	-- chain out ("Left out: “…”", with Unskip it). Compact: the head and the options' labels.
	GF.RegisterRegion("nextrun", {
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Head = row(f)
			f.Lines, f.Left = {}, {}
			f.Pick = option(f, act(function(KD, m) KD.PickNextRun(m) end))
			f.Done = option(f, act(function(KD, m) KD.LeaveNextRun(m) end))
			return f
		end,
		model = model("nextrun"),
		paint = function(f, m, mode)
			local KD = ns.KindDungeon
			local compact = mode == "compact"
			f.psModel = m
			local open = #m.open > 0
			local h = f.Head
			if open then
				glyph(h, "icon-dungeon", "dungeon")
				h.Text:SetText(L["This chain continues in another run"])
				h.Right:SetText("")
				hook(h, m, { kind = "nextrun", current = true })
			end
			for i, c in ipairs(m.open) do
				local l = f.Lines[i]
				if not l then
					l = W.Text(f, "small", "textDim")
					l:SetWordWrap(true)
					l:SetJustifyH("LEFT")
					if l.SetMaxLines then l:SetMaxLines(2) end
					f.Lines[i] = l
				end
				l:SetText(col("textDim", KD.NextRunLine(c, col("quest", ns.Quoted(c.title) or c.title or ""))))
			end
			f.psLines = compact and 0 or #m.open
			for i = f.psLines + 1, #f.Lines do f.Lines[i]:Hide() end
			local p, d = f.Pick, f.Done
			p.Icon:SetTexture(Theme.VerbIcon("accept"))
			W.Color(p.Icon, "quest")
			p.Text:SetText(L["Pick it up for my next run"])
			p.Sub:SetText(open and KD.RunFacts(m) or "")
			p.psSub = not compact
			-- A poster or another object gives it: "here" (the stop's header names it already).
			p.psTip, p.psTipLines = m.object and L["Take it here now."] or format(L["Take it from %s now."], col("npc", m.npc or "")), nil
			p.psPadLabel = L["Pick it up for my next run"]
			glyph(d, "skip", "textMuted")
			local doneLabel = m.other and L["I'm done with this chain"] or L["I'm done with this dungeon"]
			d.Text:SetText(doneLabel)
			d.psTip, d.psTipLines = L["You can bring it back in the pick-up guide."], nil
			d.psPadLabel = doneLabel
			if open then
				hook(p, m, { kind = "nextrun", option = "pick", current = false })
				hook(d, m, { kind = "nextrun", option = "done", current = false })
			end
			for i, c in ipairs(m.left) do
				local r = f.Left[i]
				if not r then
					r = row(f)
					r.Link = W.Link(r, L["Unskip it"], function()
						local En = E()
						if r.psQuest and En and En.SkipQuest then En.SkipQuest(r.psQuest, false) end
						GF.Update()
					end)
					r.Link.psTip = nil
					f.Left[i] = r
				end
				r.psQuest = c.quest
				glyph(r, "skip", "textMuted")
				r.Text:SetText(col("textMuted", format(L["Left out: %s"], col("quest", ns.Quoted(c.title) or c.title or ""))))
				r.Right:SetText("")
				W.SetLinkText(r.Link, L["Unskip it"])
				hook(r, c, { kind = "nextrun", option = "left", current = false })
			end
			for i = #m.left + 1, #f.Left do f.Left[i]:Hide() end
		end,
		layout = function(f, m, width)
			-- A row of the region whose words may need two lines (the head at 260, "Left out: “…”" beside
			-- Unskip it): its text from the row's top, the row as tall as they are; never cut at one line.
			local function wrapRow(r, y, rw)
				place(r, f, y, width)
				r.Text:SetWordWrap(true)
				if r.Text.SetMaxLines then r.Text:SetMaxLines(2) end
				r.Text:ClearAllPoints()
				r.Text:SetPoint("TOPLEFT", r, "TOPLEFT", TEXT_X, -5)
				r.Text:SetWidth(max(20, width - TEXT_X - PAD - rw))
				local rh = max(ROW, floor(r.Text:GetStringHeight() + 0.5) + 10)
				r:SetHeight(rh)
				return rh
			end
			local y = 0
			local open = #m.open > 0
			f.Head:SetShown(open)
			f.Pick:SetShown(open)
			f.Done:SetShown(open)
			if open then
				y = wrapRow(f.Head, 0, 0)
				for i = 1, f.psLines or 0 do
					local l = f.Lines[i]
					l:ClearAllPoints()
					l:SetPoint("TOPLEFT", f, "TOPLEFT", TEXT_X, -y)
					l:SetWidth(max(20, width - TEXT_X - PAD))
					l:Show()
					y = y + floor(l:GetStringHeight() + 0.5) + 4
				end
				for _, r in ipairs({ f.Pick, f.Done }) do
					local tw = max(20, width - TEXT_X - OPT - PAD)
					r:ClearAllPoints()
					r:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -y)
					r:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, -y)
					r.Icon:SetSize(ICON, ICON)
					r.Icon:ClearAllPoints()
					r.Icon:SetPoint("TOPLEFT", r, "TOPLEFT", PAD + OPT, -(ROW - ICON) / 2)
					r.Text:ClearAllPoints()
					r.Text:SetPoint("TOPLEFT", r, "TOPLEFT", TEXT_X + OPT, -5)
					r.Text:SetWidth(tw)
					local rh = max(ROW, floor(r.Text:GetStringHeight() + 0.5) + 10)
					local sub = r.psSub and r.Sub:GetText() ~= nil and r.Sub:GetText() ~= ""
					r.Sub:SetShown(sub and true or false)
					if sub then
						r.Sub:ClearAllPoints()
						r.Sub:SetPoint("TOPLEFT", r, "TOPLEFT", TEXT_X + OPT, -(rh - 4))
						r.Sub:SetWidth(tw)
						rh = rh - 4 + floor(r.Sub:GetStringHeight() + 0.5) + 4
					end
					r:SetHeight(rh)
					y = y + rh
				end
			end
			for i = 1, #m.left do
				local r = f.Left[i]
				y = y + wrapRow(r, y, r.Link:GetWidth() + 8)
				r.Link:ClearAllPoints()
				r.Link:SetPoint("RIGHT", r, "TOPRIGHT", -PAD, -ROW / 2)
			end
			return y + 4
		end,
	})
end)
