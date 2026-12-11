-- Super compact's goal bar (UI/GuideFrame.lua): the window drawn bare and each goal of the step on a ground of its
-- own over the world, edged in the live goal's accent fading to grey across it; the parts around it plain text.
-- The Pill bar switch (ui.minimalPill) rounds that ground into a pill; off, its corners are square.

local ADDON, ns = ...
ns.UI.GuideFrame.Part(function(GF)
	local Theme, W, floor, min, pairs, ipairs = ns.Theme, ns.Widgets, math.floor, math.min, pairs, ipairs
	local WHITE, DISC = Theme.Media("white"), Theme.Media("disc-64")
	local QUARTER = { TOPLEFT = { 0, 0.5, 0, 0.5 }, TOPRIGHT = { 0.5, 1, 0, 0.5 }, BOTTOMLEFT = { 0, 0.5, 0.5, 1 }, BOTTOMRIGHT = { 0.5, 1, 0.5, 1 } }
	GF.PILL_R = 12 -- the corners' radius: a one-line goal (24 px) is a whole pill
	GF.PILL_GAP = 4 -- between two pills

	function GF.PillOn() return GF.Minimal() end
	-- The goal's ground rounded (ui.minimalPill), else square.
	function GF.PillRound() return GF.PillOn() and ns.Get("ui.minimalPill") and true or false end
	-- The window draws no ground of its own while the pills stand on the world: a step's goals. The other states
	-- (no guide, the guide's end, the step list) keep the window's ground.
	function GF.PillBare()
		if not GF.PillOn() or GF.State() ~= "steps" then return false end
		local SL = ns.UI.StepList
		return not (SL and SL.On and SL.On())
	end

	-- A rounded shape on frame f: four quarter discs, the bands between them and the middle, none overlapping (a
	-- see-through colour never doubles).
	local function shape(f, sub)
		local s = { c = {} }
		for corner, tc in pairs(QUARTER) do
			local t = f:CreateTexture(nil, "BACKGROUND", nil, sub)
			t:SetTexture(DISC)
			t:SetTexCoord(tc[1], tc[2], tc[3], tc[4])
			s.c[corner] = t
		end
		for _, k in ipairs({ "top", "bottom", "mid" }) do
			local t = f:CreateTexture(nil, "BACKGROUND", nil, sub)
			t:SetTexture(WHITE)
			s[k] = t
		end
		return s
	end
	-- The shape `i` px in from f's edges, its corners R round (round), or square.
	local function place(s, f, R, i, h, round)
		local c = R - i
		if s.psRound ~= round then
			s.psRound = round
			for _, t in pairs(s.c) do t:SetTexture(round and DISC or WHITE) end
		end
		for corner, t in pairs(s.c) do
			t:ClearAllPoints()
			t:SetSize(c, c)
			t:SetPoint(corner, f, corner, corner:find("LEFT") and i or -i, corner:find("TOP") and -i or i)
		end
		s.top:ClearAllPoints()
		s.top:SetPoint("TOPLEFT", f, "TOPLEFT", R, -i)
		s.top:SetPoint("TOPRIGHT", f, "TOPRIGHT", -R, -i)
		s.top:SetHeight(c)
		s.bottom:ClearAllPoints()
		s.bottom:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", R, i)
		s.bottom:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -R, i)
		s.bottom:SetHeight(c)
		s.mid:ClearAllPoints()
		s.mid:SetPoint("TOPLEFT", f, "TOPLEFT", i, -R)
		s.mid:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -i, R)
		s.psFlat = h < R * 2 + 1
	end
	local function show(s, on)
		for _, t in pairs(s.c) do t:SetShown(on) end
		s.top:SetShown(on)
		s.bottom:SetShown(on)
		s.mid:SetShown(on and not s.psFlat)
	end
	-- l, r: the colours at the left and the right edge ({ r, g, b, a }).
	local function tint(s, l, r)
		for corner, t in pairs(s.c) do
			local c = corner:find("LEFT") and l or r
			t:SetVertexColor(c[1], c[2], c[3], c[4])
		end
		for _, t in ipairs({ s.top, s.bottom, s.mid }) do
			if t.SetGradient and CreateColor then
				t:SetVertexColor(1, 1, 1, 1)
				t:SetGradient("HORIZONTAL", CreateColor(l[1], l[2], l[3], l[4]), CreateColor(r[1], r[2], r[3], r[4]))
			else
				t:SetVertexColor((l[1] + r[1]) / 2, (l[2] + r[2]) / 2, (l[3] + r[3]) / 2, (l[4] + r[4]) / 2)
			end
		end
	end
	-- The rim: the accent on a lit pill (the live goal), else the muted text colour, fading to the muted colour
	-- at a third of its strength. The ground: the window's, a touch of the accent at a lit pill's left.
	local function paint(p)
		local mr, mg, mb = Theme.Color("textMuted")
		local a = Theme.GroundAlpha()
		local gr, gg, gb = Theme.Color("bg")
		if p.lit then
			local ar, ag, ab = Theme.Accent()
			local tr, tg, tb = Theme.AccentGround(0.16)
			tint(p.rim, { ar, ag, ab, 0.95 }, { mr, mg, mb, 0.35 })
			tint(p.ground, { tr, tg, tb, a }, { gr, gg, gb, a })
		else
			tint(p.rim, { mr, mg, mb, 0.55 }, { mr, mg, mb, 0.3 })
			tint(p.ground, { gr, gg, gb, a }, { gr, gg, gb, a })
		end
	end

	-- Frame f on a pill (on), lit for the live goal, or off it. Called when f is laid out: the corners follow its
	-- height then.
	function GF.Pill(f, on, lit)
		local p = rawget(f, "psPill")
		if not on then
			if p then
				show(p.rim, false)
				show(p.ground, false)
			end
			return
		end
		if not p then
			p = { rim = shape(f, -8), ground = shape(f, -7) }
			f.psPill = p
			W.Painter(p.rim.mid, function() paint(p) end)
		end
		local h = f:GetHeight()
		local R = min(GF.PILL_R, floor(h / 2))
		local round = GF.PillRound()
		place(p.rim, f, R, 0, h, round)
		place(p.ground, f, R, 1, h, round)
		lit = lit and true or false
		if p.lit ~= lit then
			p.lit = lit
			paint(p)
		end
		show(p.rim, true)
		show(p.ground, true)
	end
end)
