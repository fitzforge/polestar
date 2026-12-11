-- The guide window's XP and party lines (UI/GuideFrame.lua).

local ADDON, ns = ...
ns.UI.GuideFrame.Part(function(GF)
	local UI, Theme, W, L = ns.UI, ns.Theme, ns.Widgets, ns.L
	local Engine, Derived, whenReady = GF.Engine, GF.Derived, GF.WhenReady

	-- The window's parts and sizes, handed over by the core (GF.Bind).
	local PAD
	GF.Bind(function(p, m)
		PAD = m.PAD
	end)

	-- Where the character stands against the guide (the window's Pace line:
	-- the live window's is Core/Levels.lua's Levels.Pace), in one line; stats: the
	-- QoL tracker's, whose XP an hour turns XP short into grinding time.
	-- "Behind" only past GF.PACE_SLACK levels short of the route's
	-- target (Fitz, 0.3.6: a few bars short read as a warning and players thought
	-- they were behind); within it, on pace. On pace: "On pace for level 14 by
	-- step 32"; at the guide's end, the level the route gets you to ("level 22.4
	-- by step 97"). Behind, with a `level` goal ahead that grinds it: "Behind by
	-- 2.4 levels: step 32 grinds to level 14 (≈12m)", said plainly. Behind with
	-- none, in the warning colour: "Behind by 2.4 levels for level 24 by step 21:
	-- grind ≈1h 10m before then" (or "and no grind step ahead"). "≈" is "~" in a
	-- face without it (Theme.Approx, #1906). It never names a quest or its level
	-- (Fitz, #3438). nil without a target ahead or the Codex.
	GF.PACE_SLACK = 1
	function GF.PaceText(stats)
		local d = Derived()
		local pace = d.Pace and d.Pace()
		if not pace then return nil end
		local E = Engine()
		local Q = ns.QoL
		local rate = type(stats) == "table" and type(stats.rate) == "number" and stats.rate > 0 and stats.rate or nil
		-- The time a grind takes, "about" (Theme.Approx: "≈12m", or "~12m" in a face without "≈").
		local function grind(xp)
			if not (rate and type(xp) == "number" and xp > 0 and Q and Q.Duration) then return nil end
			return Theme.Approx() .. Q.Duration(xp / rate * 3600)
		end
		local level = pace.target % 1 == 0 and string.format("%d", pace.target) or ns.Decimal(pace.target, 1)
		local stepNo = UI.StepNo(pace.step, E)
		local behind = (pace.short or 0) > GF.PACE_SLACK
		if not behind then
			-- At a guide's end there is no goal to meet, only the level the route
			-- gets you to: say that one, which a character already at the guide's
			-- top passes (15-21 at 21: "level 22.4", never "level 21").
			if pace.kind == "end" and type(pace.reach) == "number" and pace.reach > pace.target then level = GF.LevelText(pace.reach) end
			return string.format(L["On pace for level %s by step %d"], level, stepNo)
		end
		local by = string.format(L["%s levels"], ns.Decimal(pace.short, 1))
		local time = grind(pace.xp)
		if pace.kind == "goal" then
			-- The guide grinds it at that step: said plainly, not as a warning.
			return time and string.format(L["Behind by %s: step %d grinds to level %s (%s)"], by, stepNo, level, time)
				or string.format(L["Behind by %s: step %d grinds to level %s"], by, stepNo, level)
		end
		local text = time and string.format(L["Behind by %s for level %s by step %d: grind %s before then"], by, level, stepNo, time)
			or string.format(L["Behind by %s for level %s by step %d, and no grind step ahead"], by, level, stepNo)
		return "|c" .. Theme.Hex("warning") .. text .. "|r"
	end

	-- XP pace from the QoL tracker and the route's pace (GF.PaceText), as the
	-- window's lines give them (XPStats, Pace and RestParts). Hidden when
	-- both are off, at max level, or before there is anything to show.
	-- The XP row's height at `width`: its line, on a second line when the row
	-- can't hold it ("On pace for level 24.9 by s…" read cut at the window's
	-- default width in every look), and Boosted Rest's line under it. Its
	-- one line's height is GF.Space "xpRow"; the room its line has, GF.Space
	-- "xpRoom" (a layout that sets the text elsewhere or adds to it).
	function GF.XPHeight(width)
		local xp = GF.xp
		local h = GF.Space("xpRow", GF.XPROW.h) + (xp.psRest and GF.XPROW.restH or 0)
		local room = GF.Space("xpRoom", (width or 0) - PAD * 2 - 11 - 7, width or 0)
		if xp.psLine and room > 0 then
			local w
			if xp.psTextSet == xp.psLine and xp.Text.GetText and xp.Text:GetText() == xp.psShownText then
				w = W.TextWidth(xp.Text)
			else
				w = W.TextWidth(xp.Text, xp.psLine)
				xp.psTextSet = xp.psLine
				xp.psShownText = xp.Text.GetText and xp.Text:GetText() or xp.psLine
			end
			if w > room then h = h + math.floor(xp.Text:GetLineHeight() + 0.5) end
		end
		return h
	end

	-- Tooltip summary for the XP row, computed lazily on hover so UpdateXP stays
	-- off the hot path and OnShow never leaves the tooltip stale.
	function GF.XPSummary(stats)
		local Q = ns.QoL
		if not (Q and Q.XP and Q.XP.Summary) then return nil end
		if stats == nil then
			local d = Derived()
			if d.XPStats then stats = d.XPStats() end
		end
		local ok, summary = pcall(Q.XP.Summary, stats)
		return ok and summary or nil
	end

	-- A profession guide's skill line (Engine.SkillBar), in the XP row's place:
	-- "Tailoring 87 / 150  ·  next stretch to 100", then the first step ahead
	-- the character's level holds back: "step 29 needs level 35 (Artisan
	-- Tailoring)". A paired guide says both skills ("Skinning 72 / 150  ·  Leatherworking 51 / 75"), the
	-- stretch of the crafting one. nil with no profession skill in the guide.
	function GF.SkillText()
		local E = Engine()
		local first, second
		if E and E.SkillBar then first, second = E.SkillBar() end
		if not first then return nil end
		local C, Nearby = ns.Compat, ns.Nav and ns.Nav.nearby
		local parts = {}
		for _, b in ipairs({ first, second }) do
			local name = (Nearby and Nearby.ProfessionName and Nearby.ProfessionName(b.line)) or (C.GetSkillLineName and C.GetSkillLineName(b.line)) or nil
			local have = b.max and b.max > 0 and string.format(L["%d / %d"], b.rank, b.max) or tostring(b.rank)
			parts[#parts + 1] = name and (name .. " " .. have) or have
		end
		local nextTo = (second or first).next
		if nextTo then parts[#parts + 1] = string.format(L["next stretch to %d"], nextTo) end
		local g = first.gate or (second and second.gate)
		if g then
			local stepNo = UI.StepNo(g.step, E)
			parts[#parts + 1] = g.title and string.format(L["step %d needs level %d (%s)"], stepNo, g.level, g.title)
				or string.format(L["step %d needs level %d"], stepNo, g.level)
		end
		return table.concat(parts, "  \194\183  ")
	end

	function GF.UpdateXP(stats)
		if not GF.xp then return end
		local d, Q = Derived(), ns.QoL
		if stats == nil and d.XPStats then stats = d.XPStats() end
		local parts = {}
		-- A profession guide's skill line first (GF.SkillText), where its kind
		-- has one (Core/Guides.lua, GuideKinds).
		-- The kind's skill meter (UI/GuideFrameKindCraft.lua) says it instead while it shows.
		local skill = GF.KindHas("skillBar") and GF.SkillInRow() and GF.SkillText()
		if skill then parts[#parts + 1] = skill end
		local lite = ns.LiteMode and ns.LiteMode()
		-- The XP line (XP an hour, time to level, the pace) unless turned off
		-- (guideWindow.xpLine, #3304) or the guide's kind has none; Boosted
		-- Rest keeps its own line.
		local xpLine = not lite and GF.KindHas("xp", "xpLine")
		if xpLine and type(stats) == "table" and not stats.maxed and Q then
			local short = Q.XP and Q.XP.Short
			if type(stats.rate) == "number" and stats.rate > 0 and short then
				parts[#parts + 1] = string.format(L["%s XP/h"], short(stats.rate))
			end
			if type(stats.timeToLevel) == "number" and Q.Duration then
				parts[#parts + 1] = string.format(L["%s to level"], Q.Duration(stats.timeToLevel))
			end
		end
		local restLine
		if not lite and not (type(stats) == "table" and stats.maxed) then
			-- The pace line, unless turned off (guideWindow.pace, #2371, #2379).
			local pace = xpLine and GF.KindHas("pace", "pace") and GF.PaceText(stats)
			if pace then parts[#parts + 1] = pace end
			-- Boosted Rest and the sleeping bag (QoL/Rest.lua): empty while its
			-- setting is off or there is nothing to say.
			local rest = d.RestParts and d.RestParts()
			if rest and #rest > 0 then restLine = table.concat(rest, "  \194\183  ") end
		end
		local xp = GF.xp
		local line = #parts > 0 and table.concat(parts, "  \194\183  ") or nil
		-- Its own line under the XP line; alone, in the XP line's place.
		if not line then line, restLine = restLine, nil end
		local had, hadRest = xp.psHas, xp.psRest ~= nil
		local sameLine = line == xp.psLine
		local sameRest = restLine == xp.psRest
		xp.psHas, xp.psRest = line ~= nil, restLine
		if line then
			xp.psStats = stats
			if not sameLine or xp.psTextSet ~= line then
				xp.Text:SetText(line)
				xp.psTextSet = line
				xp.psShownText = xp.Text.GetText and xp.Text:GetText() or line
				xp.psLine = line
			end
		else
			xp.psLine, xp.psStats, xp.psTextSet, xp.psShownText = nil, nil, nil, nil
		end
		if not sameRest then
			xp.Rest:SetText(restLine or "")
			xp.Rest:SetShown(restLine ~= nil)
		end
		local width = (GF.frame and GF.frame:GetWidth() or xp:GetWidth()) or 0
		local curH = xp:GetHeight() or 0
		local rowH = GF.Space("xpRow", GF.XPROW.h)
		local room = GF.Space("xpRoom", width - PAD * 2 - 11 - 7, width)
		local lineH = xp.Text.GetLineHeight and xp.Text:GetLineHeight() or 0
		if had == xp.psHas and hadRest == (restLine ~= nil) and sameLine and sameRest
			and xp.psHeight and math.abs(xp.psHeight - curH) <= 0.5
			and xp.psMeasuredW and math.abs(width - xp.psMeasuredW) <= 0.5
			and xp.psRowH == rowH and xp.psRoom and math.abs(room - xp.psRoom) <= 0.5
			and xp.psLineH == lineH then
			return
		end
		-- At the window's width, as the layout measures it (GF.Layout): the row's own is the window's once laid out
		-- but 0 before, and where the two disagreed every update laid the whole window out again.
		local h = GF.XPHeight(width)
		xp.psHeight, xp.psMeasuredW, xp.psRowH, xp.psRoom, xp.psLineH = h, width, rowH, room, lineH
		if had ~= xp.psHas or hadRest ~= (restLine ~= nil) or math.abs(h - curH) > 0.5 then
			xp:SetHeight(h)
			xp.Icon:SetPoint("LEFT", xp, "LEFT", PAD, restLine and GF.XPROW.iconY or -1)
			GF.Layout()
		end
	end

	if GF.live then
		ns.On("QOL_XP_UPDATED", whenReady(function(stats) GF.UpdateXP(stats) end))
		ns.On("QOL_REST_UPDATED", whenReady(function() GF.UpdateXP() end))
		ns.On("MODE_CHANGED", whenReady(function() GF.UpdateXP(); GF.UpdateParty() end))
		ns.OnLogin(function() GF.UpdateXP() end)
		ns.On("STEP_CHANGED", whenReady(function() GF.UpdateXP() end))
		-- A profession guide's skill line follows the skill.
		ns.RegisterEvent("SKILL_LINES_CHANGED", whenReady(function() GF.UpdateXP() end))
	end

	-- The party line (Quests/Party.lua, Party.StepLine): hidden without one;
	-- "Go on without them" at its end while the group waits on the step. With
	-- the party panel open (it shows who is where) only the wait stays, in
	-- every layout: this is the one place the line is made. psState: what in
	-- it needs the player (a card the player closed in the Atlas layout reads it).
	function GF.UpdateParty()
		if not GF.party then return end
		local P = ns.Party
		local panel = UI.PartyPanel and UI.PartyPanel.Frame and UI.PartyPanel.Frame()
		local text, holding, state
		if P and P.StepLine then text, holding, state = P.StepLine(panel ~= nil and panel:IsShown()) end
		local was, wasHolding = GF.party.psText, GF.party.psHolding
		GF.party.psText, GF.party.psHolding, GF.party.psState = text, holding and true or false, state
		if text then GF.party.Text:SetText(text) end
		local goOn = GF.party.GoOn
		goOn:SetShown(holding and true or false)
		GF.party.Text:SetPoint("RIGHT", holding and goOn or GF.party, holding and "LEFT" or "RIGHT", holding and -8 or -PAD, 0)
		-- A new line may also bring a closed card back (Atlas), so it lays out too.
		if was ~= text or wasHolding ~= GF.party.psHolding then GF.Layout() end
	end
	if GF.live then
		for _, msg in ipairs({ "PARTY_PROGRESS", "STEP_CHANGED", "STEP_UPDATED", "GUIDE_CHANGED", "PARTY_PANEL_TOGGLED" }) do
			ns.On(msg, whenReady(function() GF.UpdateParty() end))
		end
	end
end)
