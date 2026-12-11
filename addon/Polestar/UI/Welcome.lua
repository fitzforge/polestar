-- Install: a Polestar window, 620 wide and centred, that sets Polestar up
-- for a character it has not seen before, a page at a time. It grew out of
-- the welcome, whose names the code and the saved flags keep (this file,
-- UI.Welcome, the frame PolestarWelcome, SHOW_WELCOME, welcomeSeen). Each
-- page opens under its own hero (the night sky: a gradient, the faint haze,
-- the starlit band); the page below on the 32 edge; a footer with quiet
-- Use defaults on Step 1 (Back on Steps 2+, quiet Change setup on Welcome
-- back), the stop's name over the step dots in the middle (not buttons),
-- and a clear primary Continue > button on every choice step (Start playing >
-- or Finish on the last page). The gold rim (W.Rim) runs along the window's
-- top. Each choice writes its real setting the moment it is made and shows
-- it on a live preview stage (mini-HUD, Elwynn Forest route map, guide
-- window preview), so nothing waits for the last page and nothing needs a
-- reload; the X (and Escape) leaves every setting as it is.
--
-- The pages, in order:
--   1. welcome (Setup): a 188px hero with the start zone's painting
--      engraved faintly into the night, the Little Dipper leading to the
--      emblem in its glow and beam, the wordmark and tagline centred under
--      it; Hello, <name>; two spacious Full Polestar vs Polestar Lite cards
--      (UI/Mode.lua). Picking Polestar Lite trims Install to 4 steps
--      (Setup -> Pathing -> Look & layout -> Start); Full Polestar walks
--      all 6 steps.
--   2. playstyle (How you level, Full Polestar only): Guided Routes vs
--      Free Mode visual preview cards (Core/Automation.lua). When Guided
--      Routes is active, a compact Group quests (Ask / Do / Skip) and
--      Dungeons (Skip / Ask / Run, while ns.dungeonRoute is on) control
--      strip sits cleanly underneath.
--   3. helpers (Helpers, Full Polestar only): a live interactive mini-HUD
--      preview stage on top (mini guide card with Extra Tools icons and
--      Quest Automation badges, live Target Helper switching between Target
--      List / Single Button / Off, Alerts & Advice chip, While You're Here
--      nearby chip) over 4 clean horizontal switch rows (all ON by default,
--      reversible) and a compact Target helper segmented control.
--   4. route (Pathing, both Full Polestar and Polestar Lite): live
--      interactive Elwynn Forest map demo (Northshire Abbey to Westfall
--      bridge) showing Fastest / Balanced (Recommended) / Roads with a
--      dashed ghost of the previous route and Line / Dots / Sparkles live
--      route line previews.
--   5. look (Look & layout, both Full Polestar and Polestar Lite): a large
--      live Guide Window preview that switches visibly between Atlas
--      (Recommended) and Standard layouts and Standard vs Transparent
--      window style, beside prominent Layout cards, Colour schemes (for
--      Polestar), built-in + skin-pack look thumbnails, Window style strip
--      and gamepad button names when a gamepad is active.
--   6. finish (Start / Welcome back): the suggested guide on its start-zone
--      painting; compact Class Spec selector (Full + Gear on); summary rows
--      with Change links (5 in Full, 3 in Lite) and Start playing >. On a
--      later character of the same account, opens straight here as a rich
--      1-screen Welcome back card with synced-setup pills, per-character
--      Class Spec picker, quiet Change setup on the left and Start playing >
--      on the right.
--
-- Per character: PolestarCharDB.welcomeSeen, Install's version (SEEN).
-- A new character (ns.IsNewCharacter: no saved PolestarCharDB when Polestar
-- loaded) gets 0, so Install is due; a character with saved data and no
-- flag gets SEEN without seeing it, so nobody who already plays gets it
-- unasked. At login it opens while the character's flag is below SEEN, and
-- opening it sets the flag, so a /reload or a logout with it still up does
-- not bring it back; a due Install that never opened (a logout in combat or
-- under the route choice) stays due for the next login.
--
-- Per account: PolestarDB.welcomeSeen, the account has had its Install.
-- Any close (Finish, Start playing, Community guides, X, Escape) sets both
-- flags. The beta notice's old flag (betaNoticeSeen) is dropped.

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L
local floor, max, min, sqrt, cos, sin, rad = math.floor, math.max, math.min, math.sqrt, math.cos, math.sin, math.rad
local atan2 = math.atan2 or math.atan

local WEL = {}
UI.Welcome = WEL

local SEEN = 1 -- Install's version; a later one raises it
local WIDTH = 620
local PAD = 32
local CW = WIDTH - PAD * 2 -- the page's width (556)
local INNER = WIDTH - 2 -- inside the window's 1px edge (618)
local EDGE = PAD - 1 -- the 32 edge, in hero coordinates
local HELLO_H = 188 -- the first page's hero
local START_H = 172 -- the last page's hero
local BAND_H = 128 -- the band at 1:1
local BAND_SHIFT = 180 / 1024 -- the stretch of the band the heroes show
local BOTTOM = 22 -- under a page's last line
local FOOT_H = 56
local FOOT_PAD = 24
local DELAY = 2 -- seconds after login, so the world and the other windows settle first
local OUT = 0.11 -- a page leaving fades this long
local MARGIN = 24 -- kept free round the window when it scales itself down to fit the screen

local F -- the window
local current = "welcome" -- the page shown (its key)
local pending -- nil | "login" | "asked", waiting for combat, cinematic or route choice
local stepping -- hidden to make way for the route choice or a fight, not closed
local full = true -- this showing has every page (false: a later character's Welcome back)
local unasked = false -- opened by itself at login: a gamepad waits to be asked
local hookedRC

local function inCombat()
	return InCombatLockdown and InCombatLockdown() or false
end

local function inCinematic()
	return (InCinematic and InCinematic()) or (IsInCinematicScene and IsInCinematicScene()) or false
end

local function seen()
	return (tonumber(ns.CharState().welcomeSeen) or 0) >= SEEN
end

local function accountSeen()
	return (tonumber(ns.DB().welcomeSeen) or 0) >= SEEN
end

local function routeChoiceUp()
	local RC = UI.RouteChoice
	return RC and RC.IsShown and RC.IsShown() or false
end

local function house()
	return Theme.SkinKey() == "polestar"
end

local function colored(name, text)
	return "|c" .. Theme.Hex(name) .. text .. "|r"
end

local function cmd(text)
	return colored("text", text)
end

local function known(s)
	return type(s) == "string" and s ~= "" and s or nil
end

local function para(parent, role, color, width, spacing)
	local fs = W.Text(parent, role, color)
	fs:SetWidth(width)
	fs:SetWordWrap(true)
	fs:SetSpacing(spacing or 3)
	fs:SetJustifyH("LEFT")
	fs:SetJustifyV("TOP")
	return fs
end

local function place(region, x, y)
	region:ClearAllPoints()
	region:SetPoint("TOPLEFT", region:GetParent(), "TOPLEFT", x, -y)
end

local function solid(parent, layer, sub)
	local t = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub or 0)
	t:SetTexture(Theme.Media("white"))
	return t
end

local function vgrad(t, r1, g1, b1, a1, r2, g2, b2, a2)
	if t.SetGradient and CreateColor then
		t:SetVertexColor(1, 1, 1, 1)
		t:SetGradient("VERTICAL", CreateColor(r2, g2, b2, a2), CreateColor(r1, g1, b1, a1))
	else
		t:SetVertexColor(r1, g1, b1, (a1 + a2) / 2)
	end
end

local function hgrad(t, r1, g1, b1, a1, r2, g2, b2, a2)
	if W.Gradient then return W.Gradient(t, r1, g1, b1, a1, r2, g2, b2, a2) end
	if t.SetGradient and CreateColor then
		t:SetVertexColor(1, 1, 1, 1)
		t:SetGradient("HORIZONTAL", CreateColor(r1, g1, b1, a1), CreateColor(r2, g2, b2, a2))
	else
		t:SetVertexColor(r2, g2, b2, (a1 + a2) / 2)
	end
end

local function accentHi()
	if W.AccentHi then return W.AccentHi() end
	return Theme.Accent()
end

local function outline(c)
	c.psEdge = {}
	for i, pts in ipairs({ { "TOPLEFT", "TOPRIGHT" }, { "BOTTOMLEFT", "BOTTOMRIGHT" }, { "TOPLEFT", "BOTTOMLEFT" }, { "TOPRIGHT", "BOTTOMRIGHT" } }) do
		local e = solid(c, "BORDER", 2)
		e:SetPoint(pts[1], c, pts[1], 0, 0)
		e:SetPoint(pts[2], c, pts[2], 0, 0)
		c.psEdge[i] = e
	end
end

local function paintOutline(c, r, g, b, a)
	local px = Theme.Pixel(c)
	for i = 1, 4 do
		local e = c.psEdge[i]
		if i <= 2 then e:SetHeight(px) else e:SetWidth(px) end
		e:SetVertexColor(r, g, b, a)
	end
end

local function segment(t, parent, ax, ay, bx, by, thick)
	local dx, dy = bx - ax, by - ay
	t:SetTexCoord(0, 1, 0, 1)
	t:SetSize(max(1, sqrt(dx * dx + dy * dy)), thick)
	t:ClearAllPoints()
	t:SetPoint("CENTER", parent, "TOPLEFT", (ax + bx) / 2, -(ay + by) / 2)
	t:SetRotation(-atan2(dy, dx))
end

local function chevron(b)
	local c = b:CreateTexture(nil, "ARTWORK")
	c:SetTexture(Theme.Media("chevron-right"))
	c:SetSize(11, 11)
	b.psChevron = c
	W.Painter(c, function(t)
		if b.Label.GetTextColor then t:SetVertexColor(b.Label:GetTextColor()) end
	end)
end

local function setChevronText(b, text)
	W.SetButtonText(b, text)
	b:SetWidth(b:GetWidth() + 16)
	b.psLabelX = -8
	b.Label:SetPoint("CENTER", b, "CENTER", -8, 0)
	b.psChevron:ClearAllPoints()
	b.psChevron:SetPoint("LEFT", b.Label, "RIGHT", 5, 0)
	if b.Label.GetTextColor then b.psChevron:SetVertexColor(b.Label:GetTextColor()) end
end

local function close()
	if F then F:Hide() end
end

local function oneOf(path, list, default)
	local v = ns.Get(path)
	for _, x in ipairs(list) do if v == x then return v end end
	return default
end

---------------------------------------------------------------------------
-- The night: gradient, haze, band; the emblem; the Little Dipper
---------------------------------------------------------------------------

local function night(h, sky, height, opts)
	local n = {}
	n.Ground = solid(h, "BACKGROUND", -8)
	n.Ground:SetAllPoints(h)
	n.Band = Theme.Band(sky, "BACKGROUND", -5)
	n.Band:SetPoint("TOPLEFT", sky, "TOPLEFT", 0, 0)
	n.Band:SetPoint("TOPRIGHT", sky, "TOPRIGHT", 0, 0)
	n.Band:SetHeight(min(BAND_H, height))
	local x0, x1, y0, y1 = Theme.BandCoords(INNER, min(BAND_H, height))
	n.Band:SetTexCoord(x0 + BAND_SHIFT, x1 + BAND_SHIFT, y0, y1)
	n.Band:SetAlpha(opts.band or 0.7)
	if W.Haze then
		n.Haze = W.Haze(sky, { width = floor(INNER * 1.2), height = floor(height * 0.75), sub = -6 })
		n.Haze:SetAlpha(opts.haze or 1)
	end
	W.Painter(n.Ground, function(t)
		t:SetShown(house())
		local tr, tg, tb = Theme.Color("scrim")
		local br, bg, bb = Theme.Color(opts.bottom or "bg")
		vgrad(t, tr, tg, tb, 1, br, bg, bb, 1)
	end)
	return n
end

local function emblem(parent, size, x, y, bloom, beamH)
	local e = W.Tex(parent, "ARTWORK", "emblem", "accent")
	e:SetSize(size, size)
	e:SetPoint("CENTER", parent, "TOPLEFT", x, -y)
	local glow = W.Tex(parent, "BORDER", "glow", nil, 3)
	glow:SetSize(bloom, bloom)
	glow:SetPoint("CENTER", e, "CENTER", 0, 0)
	local beam = solid(parent, "BORDER", 4)
	beam:SetSize(1, beamH)
	beam:SetPoint("BOTTOM", e, "TOP", 0, -4)
	W.Painter(glow, function(t)
		local r, g, b = Theme.Accent()
		t:SetVertexColor(r, g, b, house() and 0.3 or 0.12)
		local hr, hg, hb = accentHi()
		beam:SetShown(house())
		vgrad(beam, r, g, b, 0, hr, hg, hb, 0.7)
	end)
	return e
end

local dipper
do
	local DIPPER = {
		{ 0, 0, 0 }, { 62, -24, 1.6 }, { 114, -34, 1.5 }, { 162, -27, 1.5 },
		{ 236, -52, 2.2 }, { 262, -10, 1.9 }, { 196, 13, 1.3 },
	}
	local LINKS = { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 }, { 5, 6 }, { 6, 7 }, { 7, 4 } }

	function dipper(parent, ox, oy, scale, deg)
		local a = rad(deg or 0)
		local c, s = cos(a), sin(a)
		local pts = {}
		for i, st in ipairs(DIPPER) do
			local x, y = st[1], st[2]
			pts[i] = { ox + (x * c - y * s) * scale, oy + (x * s + y * c) * scale }
			if st[3] > 0 then
				local halo = W.Tex(parent, "BORDER", "glow", nil, 1)
				halo:SetSize(st[3] * 6, st[3] * 6)
				halo:SetPoint("CENTER", parent, "TOPLEFT", pts[i][1], -pts[i][2])
				local core = W.Tex(parent, "BORDER", "circle", nil, 2)
				core:SetSize(max(2, st[3] * 2), max(2, st[3] * 2))
				core:SetPoint("CENTER", halo, "CENTER", 0, 0)
				W.Painter(halo, function(t)
					local r, g, b = Theme.Color("star")
					t:SetVertexColor(r, g, b, 0.3)
					core:SetVertexColor(r, g, b, 1)
				end)
			end
		end
		for _, link in ipairs(LINKS) do
			local p, q = pts[link[1]], pts[link[2]]
			local t = solid(parent, "BORDER", 0)
			segment(t, parent, p[1], p[2], q[1], q[2], 1)
			W.Painter(t, function(tex)
				tex:SetHeight(Theme.Pixel(parent))
				local r, g, b = Theme.Color("star")
				tex:SetVertexColor(r, g, b, 0.28)
			end)
		end
	end
end

---------------------------------------------------------------------------
-- Suggested guide helpers
---------------------------------------------------------------------------

local function playerInfo()
	local C = ns.Compat
	local ok, info = pcall(C.GetPlayerInfo)
	return ok and type(info) == "table" and info or {}
end

local function suggested()
	local G = ns.Guides
	local id = G and G.Suggest and G.Suggest()
	local g = id and G.Get and G.Get(id)
	if g and known(g.title) then return id, g end
	return nil
end

local function nameOf(...)
	for i = 1, select("#", ...) do
		local s = known((select(i, ...)))
		if s and not s:find("{", 1, true) then return s end
	end
	return nil
end

local SCAN = 40
local function sampleGoal(g)
	for si, step in ipairs(g and g.steps or {}) do
		if si > SCAN then break end
		for _, goal in ipairs(step.goals or {}) do
			if (goal.t == "collect" or goal.t == "kill") and not goal.only then
				local N = ns.Names
				local name = nameOf(N and N.Item(goal.item), goal.itemName, N and N.Npc(goal.npc), goal.target, goal.subject)
				local n = tonumber(goal.count) or (type(goal.progress) == "table" and tonumber(goal.progress.max))
				if name and n and n > 1 then return goal.t, name, n end
			end
		end
	end
	return nil
end

local function forWhom(g)
	local info = playerInfo()
	local race, class = known(UI.RaceName(info.race)), known(UI.ClassName(info.class))
	local level = tonumber(info.level)
	local who
	if race or class then
		who = race and class and (race .. " " .. class) or race or class
		if level then who = (L["level %d %s"]):format(level, who) end
	elseif level then
		who = (L["level %d character"]):format(level)
	end
	local zone = known((ns.Compat.GetZoneText()))
	if zone and g.title:lower():find(zone:lower(), 1, true) then zone = nil end
	if who and zone then return (L["Your first guide, for your %s in %s"]):format(who, zone) end
	if who then return (L["Your first guide, for your %s"]):format(who) end
	if zone then return (L["Your first guide, in %s"]):format(zone) end
	return L["Your first guide"]
end

-- Gear advice stat weights for the character's class (gear.spec.<CLASS>).
local function gearClass()
	local G = ns.Gear
	local class = G and G.Client and G.Client.PlayerClass and G.Client.PlayerClass()
	local meta = class and G.CLASSES and G.CLASSES[class]
	if meta and meta.specs and #meta.specs > 0 and ns.GetDefault("gear.spec." .. class) ~= nil then return class, meta end
	return nil
end

local function gearChoices()
	local class, meta = gearClass()
	if not class then return {} end
	local out = { { value = "auto", label = L["Automatic"] } }
	for _, spec in ipairs(meta.specs) do out[#out + 1] = { value = spec.key, label = L[spec.label] } end
	local cur = ns.Get("gear.spec." .. class)
	local id = type(cur) == "string" and cur:match("^custom:(.+)$")
	local Scales = id and ns.Gear.Scales
	for _, scale in ipairs(Scales and Scales.List and Scales.List(class) or {}) do
		if tostring(scale.id) == id then out[#out + 1] = { value = cur, label = scale.name } end
	end
	return out
end

local function gearSpecShown()
	if ns.LiteMode and ns.LiteMode() then return false end
	if ns.GetDefault("gear.enabled") ~= nil and ns.Get("gear.enabled") == false then return false end
	return gearClass() ~= nil
end

local function dungeonsShown()
	local E = ns.Engine
	return ns.dungeonRoute and ns.GetDefault("behavior.dungeons") ~= nil and E ~= nil and E.GuideDungeons ~= nil and next(E.GuideDungeons() or {}) ~= nil
end

local function groupQuestsShown()
	return ns.GetDefault("behavior.groupQuests") ~= nil
end

---------------------------------------------------------------------------
-- Segmented pill control (Group quests, Dungeons, Targeting, Class Spec)
-- Clean inline bar with a label + live hint on the left and a unified
-- segmented pill track on the right (no side-stripes, no nested cards).
---------------------------------------------------------------------------

local SEG_H = 26

local function paintSegBtn(b)
	local seg = b.psSeg
	local on = seg.spec.get() == b.psValue
	b.psSelected = on
	local ar, ag, ab = Theme.Accent()
	local game = Theme.GameSkin and Theme.GameSkin()
	b.Fill:SetShown(on)
	if on then
		if game then
			b.Fill:SetVertexColor(Theme.Wash("selected"))
			W.Color(b.Label, "accent")
		else
			b.Fill:SetVertexColor(ar, ag, ab, 1)
			W.Color(b.Label, "onAccent")
		end
	else
		W.Color(b.Label, "textDim")
	end
end

local function paintSeg(seg)
	paintOutline(seg.Track, Theme.Wash("border"))
	local pr, pg, pb = Theme.Color("panel")
	seg.Track.Bg:SetVertexColor(pr, pg, pb, 1)
	local divR, divG, divB, divA = Theme.Wash("divider")
	for i, d in ipairs(seg.Divs) do
		d:SetVertexColor(divR, divG, divB, divA)
	end
	for _, b in ipairs(seg.Buttons) do
		if b:IsShown() then paintSegBtn(b) end
	end
	local hint = rawget(seg, "Hint")
	if hint and seg.spec.hint then
		local txt = seg.spec.hint(seg.spec.get())
		hint:SetText(txt or "")
		hint:SetShown(txt ~= nil and txt ~= "")
	end
end

local function segControl(parent, spec)
	local seg = CreateFrame("Frame", nil, parent)
	seg:SetWidth(CW)
	seg.spec = spec
	seg.Label = W.Text(seg, "label", "text")
	seg.Label:SetJustifyH("LEFT")
	seg.Label:SetWordWrap(false)
	seg.Label:SetText(spec.label or "")
	if spec.hint then
		seg.Hint = para(seg, "small", "textMuted", 220, 2)
	end
	local track = CreateFrame("Frame", nil, seg)
	track:SetHeight(SEG_H)
	track.Bg = solid(track, "BACKGROUND", -7)
	track.Bg:SetAllPoints(track)
	outline(track)
	seg.Track = track
	seg.Buttons = {}
	seg.Divs = {}
	W.Painter(seg, paintSeg)
	F.Segs[#F.Segs + 1] = seg
	return seg
end

local function laySeg(seg, y, shown)
	local choices = shown and seg.spec.choices() or {}
	shown = shown and #choices > 0
	seg:SetShown(shown)
	if not shown then return y end
	if seg.spec.labelFn then seg.Label:SetText(seg.spec.labelFn()) end
	local n = #choices
	-- Size each button cleanly from its label, equal width per segment.
	local maxW = 54
	for i, ch in ipairs(choices) do
		local b = seg.Buttons[i]
		if not b then
			b = CreateFrame("Button", nil, seg.Track)
			b.psSeg = seg
			b:SetHeight(SEG_H - 2)
			b.Fill = solid(b, "BACKGROUND", -5)
			b.Fill:SetAllPoints(b)
			W.Hover(b)
			b.Label = W.Text(b, "small", "textDim")
			b.Label:SetPoint("CENTER", b, "CENTER", 0, 0)
			b.Label:SetWordWrap(false)
			b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
			b:SetScript("OnClick", ns.Hook("click Welcome seg", function(self, button)
				local sp = self.psSeg.spec
				if button == "RightButton" then sp.set(nil) else sp.set(self.psValue) end
				paintSeg(self.psSeg)
				if sp.onChange then sp.onChange(sp.get()) end
			end))
			seg.Buttons[i] = b
		end
		b.psValue = ch.value
		b.Label:SetText(ch.label)
		maxW = max(maxW, floor(W.TextWidth(b.Label) + 20 + 0.5))
	end
	for i = n + 1, #seg.Buttons do seg.Buttons[i]:Hide() end

	local stacked = seg.spec.stacked or (n * maxW + 2 > CW * 0.62)
	local bw = stacked and floor((CW - 2) / n) or min(maxW, floor((CW * 0.58 - 2) / n))
	local trackW = bw * n + 2
	seg.Track:SetWidth(trackW)

	for i = 1, n do
		local b = seg.Buttons[i]
		b:SetWidth(i == n and (trackW - 2 - (n - 1) * bw) or bw)
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", seg.Track, "TOPLEFT", 1 + (i - 1) * bw, -1)
		b:Show()
		if i < n then
			local d = seg.Divs[i]
			if not d then
				d = solid(seg.Track, "BORDER", 1)
				d:SetWidth(1)
				seg.Divs[i] = d
			end
			d:ClearAllPoints()
			d:SetPoint("TOPLEFT", seg.Track, "TOPLEFT", 1 + i * bw, -4)
			d:SetPoint("BOTTOMLEFT", seg.Track, "BOTTOMLEFT", 1 + i * bw, 4)
			d:Show()
		end
	end
	for i = n, #seg.Divs do seg.Divs[i]:Hide() end

	paintSeg(seg)

	local hint = rawget(seg, "Hint")
	local h
	if stacked then
		place(seg.Label, 0, 0)
		local ly = seg.Label:GetStringHeight() + 6
		if hint and hint:IsShown() then
			hint:SetWidth(CW)
			place(hint, 0, seg.Label:GetStringHeight() + 2)
			ly = seg.Label:GetStringHeight() + 2 + hint:GetStringHeight() + 8
		end
		seg.Track:ClearAllPoints()
		seg.Track:SetPoint("TOPLEFT", seg, "TOPLEFT", 0, -ly)
		h = ly + SEG_H
	else
		local leftW = max(80, CW - trackW - 14)
		seg.Label:SetWidth(leftW)
		local lh = seg.Label:GetStringHeight()
		local hintH = 0
		if hint and hint:IsShown() then
			hint:SetWidth(leftW)
			hintH = 2 + hint:GetStringHeight()
		end
		local textH = lh + hintH
		h = max(SEG_H, textH)
		local ty = floor((h - textH) / 2 + 0.5)
		place(seg.Label, 0, ty)
		if hint and hint:IsShown() then
			place(hint, 0, ty + lh + 2)
		end
		seg.Track:ClearAllPoints()
		seg.Track:SetPoint("RIGHT", seg, "RIGHT", 0, 0)
	end
	seg:SetHeight(h)
	place(seg, 0, y)
	return y + h
end

---------------------------------------------------------------------------
-- Pages: build(P) once; layout(P) -> heroH, bodyH on every show.
---------------------------------------------------------------------------

local PAGES = {}
local pageList, go, jump, render -- forward

local SIDE_X, SIDE_Y = INNER - 64 - 20, 62
local CHERO_TEXT_W = CW - 92

local function compactHero(h, title, sub, withDipper)
	h.Sky = CreateFrame("Frame", nil, h)
	h.Sky:SetAllPoints(h)
	h.Night = night(h, h.Sky, 148, { haze = 0.8, band = 0.6, bottom = "bg" })
	if withDipper then dipper(h.Sky, INNER - 200, 50, 0.62, -8) end
	emblem(h.Sky, 38, SIDE_X, SIDE_Y, 114, 42)
	h.Title = para(h.Sky, "hero", "text", CHERO_TEXT_W, 2)
	h.Title:SetText(title)
	h.Sub = para(h.Sky, "body", "textDim", CHERO_TEXT_W, 3)
	h.Sub:SetText(sub)
end

local function layoutCompactHero(h)
	place(h.Title, EDGE, 34)
	local y = 34 + h.Title:GetStringHeight() + 6
	place(h.Sub, EDGE, y)
	return y + h.Sub:GetStringHeight() + 18
end

-- Choice showcase cards (Step 2 How you level) --------------------------------

local PICK_GAP, MEDIA_H = 14, 82

local function paintPick(c)
	local on = c.psGroup.chosen() == c.psPick
	c.psSelected = on
	c.Fill:SetShown(on)
	c.Sel:SetShown(on)
	c.Dot:SetShown(on)
	local ar, ag, ab = Theme.Accent()
	if on then
		paintOutline(c, ar, ag, ab, 1)
		c.Ring:SetVertexColor(ar, ag, ab)
	else
		paintOutline(c, Theme.Wash("border"))
		c.Ring:SetVertexColor(Theme.Color("textMuted"))
	end
	c.Sel:SetVertexColor(ar, ag, ab, 1)
	W.Color(c.Key, on and "accent" or "textMuted")
	W.Color(c.Title, on and "text" or "textDim")
	W.Color(c.Desc, on and "textDim" or "textMuted")
	if c.psBadge and rawget(c, "Chip") then
		W.SetChip(c.Chip, c.psBadge, on and "accent" or "textMuted")
	end
end

local function pick(c)
	local pk = c.psGroup
	if pk.onCardClick then return pk.onCardClick(c) end
	pk.choose(c.psPick)
	for _, o in ipairs(pk.cards) do paintPick(o) end
end

local function pickCard(p, pk, w, spec)
	local c = CreateFrame("Button", nil, p)
	c:SetWidth(w)
	c.psGroup, c.psPick, c.psBadge = pk, spec.value, spec.badge
	W.Fill(c, "panel", "BACKGROUND", -7)
	c.Fill = solid(c, "BACKGROUND", -6)
	c.Fill:SetAllPoints(c)
	W.Hover(c)
	outline(c)
	local m = CreateFrame("Frame", nil, c)
	m:SetPoint("TOPLEFT", c, "TOPLEFT", 8, -8)
	m:SetPoint("TOPRIGHT", c, "TOPRIGHT", -8, -8)
	m:SetHeight(MEDIA_H)
	if m.SetClipsChildren then m:SetClipsChildren(true) end
	m.Ground = solid(m, "BACKGROUND", -7)
	m.Ground:SetAllPoints(m)
	m.Stars = m:CreateTexture(nil, "BACKGROUND", nil, -6)
	m.Stars:SetTexture(Theme.Media("band-stars"))
	m.Stars:SetAllPoints(m)
	outline(m)
	m.Art = CreateFrame("Frame", nil, m)
	m.Art:SetSize(w - 16, MEDIA_H)
	m.Art:SetPoint("CENTER", m, "CENTER", 0, 0)
	c.Media = m
	c.Key = W.Text(m, "caption", "textMuted")
	c.Key:SetPoint("TOPRIGHT", m, "TOPRIGHT", -7, -5)
	c.Key:SetText(tostring(#pk.cards + 1))
	c.Ring = W.Tex(c, "ARTWORK", "skin-ring", nil, 0)
	c.Ring:SetSize(19, 19)
	c.Dot = W.Tex(c, "ARTWORK", "circle", "accent", 2)
	c.Dot:SetSize(7, 7)
	c.Dot:SetPoint("CENTER", c.Ring, "CENTER", 0, 0)
	if spec.badge then c.Chip = W.Chip(c) end
	c.Title = W.Text(c, "title", "text")
	c.Title:SetJustifyH("LEFT")
	c.Title:SetWordWrap(false)
	c.Title:SetText(spec.name)
	c.Desc = para(c, "note", "textMuted", w - 28, 3)
	c.Desc:SetText(spec.desc)
	c.Sel = solid(c, "OVERLAY", 2)
	c.Sel:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 0, 0)
	c.Sel:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", 0, 0)
	c.Sel:SetHeight(2)
	c:SetScript("OnClick", ns.Hook("click Welcome c", pick))
	W.Painter(c, function(self)
		self.Fill:SetVertexColor(Theme.Wash("selected"))
		local sr, sg, sb = Theme.Color("shade")
		paintOutline(self.Media, sr, sg, sb, 0.65)
		local r, g, b = Theme.Color("scrim")
		self.Media.Ground:SetVertexColor(r, g, b, 1)
		local tr, tg, tb = Theme.Color("star")
		self.Media.Stars:SetVertexColor(tr, tg, tb, 0.5)
		paintPick(self)
	end)
	pk.cards[#pk.cards + 1] = c
	return c
end

local function layPicks(pk, y)
	local n = #pk.cards
	local w = floor((CW - PICK_GAP * (n - 1)) / n)
	local pad = 14
	local titleX = pad + 14 + 8
	local bodyH = 0
	for _, c in ipairs(pk.cards) do
		paintPick(c)
		local chip = rawget(c, "Chip")
		local chipW = chip and chip:IsShown() and (chip:GetWidth() + 8) or 0
		c.Title:SetWidth(max(40, w - titleX - pad - chipW))
		c.Desc:SetWidth(max(40, w - pad * 2))
		local h = max(18, floor(c.Title:GetStringHeight() + 0.5)) + 6 + floor(c.Desc:GetStringHeight() + 0.5)
		bodyH = max(bodyH, h)
	end
	local cardH = 8 + MEDIA_H + 12 + bodyH + pad
	for i, c in ipairs(pk.cards) do
		place(c, (i - 1) * (w + PICK_GAP), y)
		c:SetSize(w, cardH)
		c.Media.Stars:SetTexCoord(0.4, 0.4 + (w - 16) / Theme.BAND_W, 0.2, 0.2 + MEDIA_H / Theme.BAND_H)
		local ty = 8 + MEDIA_H + 12
		c.Ring:ClearAllPoints()
		c.Ring:SetPoint("CENTER", c, "TOPLEFT", pad + 7, -(ty + 9))
		c.Title:ClearAllPoints()
		c.Title:SetPoint("TOPLEFT", c, "TOPLEFT", titleX, -ty)
		local chip = rawget(c, "Chip")
		if chip then
			chip:ClearAllPoints()
			chip:SetPoint("RIGHT", c, "TOPRIGHT", -pad, -(ty + 9))
		end
		c.Desc:ClearAllPoints()
		c.Desc:SetPoint("TOPLEFT", c, "TOPLEFT", pad, -(ty + max(18, floor(c.Title:GetStringHeight() + 0.5)) + 6))
	end
	return y + cardH
end

-- Mode & Play Style helpers ---------------------------------------------------

local function isLite()
	return ns.LiteMode ~= nil and ns.LiteMode()
end

local function modeName()
	return isLite() and L["Polestar Lite"] or L["Full Polestar"]
end

local picked

local function styleNow()
	return picked or ns.Automation.StyleOf()
end

local function isFreeStyle()
	return not isLite() and styleNow() == "free"
end

local function styleName(value)
	if value == "guided" then return L["Guided Routes"] end
	if value == "free" then return L["Free Mode"] end
	return L["Your own mix"]
end

local function rerenderLive()
	if F and F:IsShown() and not F.psRendering then
		F.psRendering = true
		local ok, err = pcall(render)
		F.psRendering = nil
		if not ok then error(err, 0) end
	end
end

-- Play Style miniature artworks -----------------------------------------------

local MINI_NAME_X = 12 + 11 + 6
local GUIDED_RIGHT = 60
local function goalMini(m, right)
	local box = CreateFrame("Frame", nil, m)
	box:SetPoint("TOPLEFT", m, "TOPLEFT", 10, -24)
	box:SetPoint("TOPRIGHT", m, "TOPRIGHT", -right, -24)
	box:SetHeight(34)
	W.Fill(box, "bg", "BACKGROUND", -5)
	outline(box)
	W.Painter(box, function(self) paintOutline(self, Theme.Wash("border")) end)
	box.Glyph = W.Tex(box, "ARTWORK", "icon-collect", "accent")
	box.Glyph:SetSize(11, 11)
	box.Glyph:SetPoint("CENTER", box, "TOPLEFT", 12 + 5.5, -13)
	box.Count = W.Text(box, "caption", "success")
	box.Count:SetPoint("RIGHT", box, "TOPRIGHT", -8, -13)
	box.Name = W.Text(box, "small", "item")
	box.Name:SetJustifyH("LEFT")
	box.Name:SetWordWrap(true)
	box.Name:SetMaxLines(2)
	box.Line = CreateFrame("Frame", nil, box)
	box.Line:SetPoint("TOPLEFT", box, "TOPLEFT", 12, -24)
	box.Line:SetPoint("TOPRIGHT", box, "TOPRIGHT", -8, -24)
	box.Line:SetHeight(3)
	box.Line.Track = solid(box.Line, "BACKGROUND", 0)
	box.Line.Track:SetAllPoints(box.Line)
	W.Painter(box.Line.Track, function(t) t:SetVertexColor(Theme.Wash("track")) end)
	box.Line.Fill = solid(box.Line, "ARTWORK", 0)
	box.Line.Fill:SetPoint("TOPLEFT", box.Line, "TOPLEFT", 0, 0)
	box.Line.Fill:SetPoint("BOTTOMLEFT", box.Line, "BOTTOMLEFT", 0, 0)
	W.Color(box.Line.Fill, "success")
	return box
end

local function paintGoalMini(box, g, boxW)
	local kind, name, n = sampleGoal(g)
	if not kind then kind, name, n = "collect", L["Supplies"], 5 end
	local cur = max(1, floor(n * 0.6))
	box.Glyph:SetTexture(Theme.Media(kind == "kill" and "icon-kill" or "icon-collect"))
	box.Name:SetText(name)
	W.Color(box.Name, kind == "kill" and "npc" or "item")
	box.Count:SetText(cur .. "/" .. n)
	box.Name:SetWidth(max(30, boxW - MINI_NAME_X - 8 - W.TextWidth(box.Count) - 6))
	local one = box.Name:GetLineHeight()
	local extra = max(0, floor(box.Name:GetStringHeight() - one + 0.5))
	box.Name:ClearAllPoints()
	box.Name:SetPoint("TOPLEFT", box, "TOPLEFT", MINI_NAME_X, -(13 - floor(one / 2 + 0.5)))
	box:SetHeight(34 + extra)
	box.Line:SetPoint("TOPLEFT", box, "TOPLEFT", 12, -(24 + extra))
	box.Line:SetPoint("TOPRIGHT", box, "TOPRIGHT", -8, -(24 + extra))
	box.Line.Fill:SetWidth(max(1, (boxW - 20) * cur / n))
end

local function dartMini(m)
	local d = W.Tex(m, "ARTWORK", "dart-gold")
	d:SetSize(34, 34)
	d:SetTexCoord(0, 1, 0, 1)
	d:SetRotation(rad(30))
	d:SetPoint("CENTER", m, "RIGHT", -GUIDED_RIGHT / 2, 0)
	return d
end

local FREE_PINS = { { 0.12, 0.66 }, { 0.36, 0.3 }, { 0.62, 0.64 }, { 0.87, 0.34 } }
local function freeMini(m, mw)
	for i, pt in ipairs(FREE_PINS) do
		local x, y = pt[1] * mw, pt[2] * MEDIA_H
		if i > 1 then
			local px, py = FREE_PINS[i - 1][1] * mw, FREE_PINS[i - 1][2] * MEDIA_H
			local k = floor(sqrt((x - px) ^ 2 + (y - py) ^ 2) / 7)
			for j = 2, k - 2 do
				local dot = W.Tex(m, "BORDER", "circle", nil, 1)
				dot:SetSize(2, 2)
				dot:SetPoint("CENTER", m, "TOPLEFT", px + (x - px) * j / k, -(py + (y - py) * j / k))
				W.Painter(dot, function(t)
					local r, g, b = Theme.Accent()
					t:SetVertexColor(r, g, b, 0.6)
				end)
			end
		end
		local glow = W.Tex(m, "BORDER", "glow", nil, 2)
		glow:SetSize(28, 28)
		glow:SetPoint("CENTER", m, "TOPLEFT", x, -y)
		W.Painter(glow, function(t)
			local r, g, b = Theme.Color("quest")
			t:SetVertexColor(r, g, b, 0.32)
		end)
		local mark = W.Tex(m, "ARTWORK", "icon-accept", "quest")
		mark:SetSize(14, 14)
		mark:SetPoint("CENTER", glow, "CENTER", 0, 0)
	end
end

-- 1. Setup (Full Polestar vs Polestar Lite) -----------------------------------

PAGES[#PAGES + 1] = {
	key = "welcome",
	stop = function() return L["Setup"] end,
	shown = function() return full end,
	build = function(P)
		local h = P.Hero
		h:SetHeight(HELLO_H)
		-- The start zone's painting, engraved faintly into the night sky.
		h.Art = UI.ZoneArt.Create(h, INNER, HELLO_H, "bg")
		h.Art:SetPoint("TOPLEFT", h, "TOPLEFT", 0, 0)
		h.Art.psZoom = 1.15
		h.Art.psDesat = 0.85
		h.Art.Fade:Hide()
		h.Art.Top:Hide()
		h.Art.Rule:Hide()
		h.Sky = CreateFrame("Frame", nil, h)
		h.Sky:SetAllPoints(h)
		h.Sky:SetFrameLevel(h.Art.Over:GetFrameLevel() + 1)
		h.Night = night(h, h.Sky, HELLO_H, { band = 0.55 })
		h.Dark = solid(h.Sky, "BACKGROUND", -7)
		h.Dark:SetPoint("TOPLEFT", h.Sky, "TOPLEFT", 0, 0)
		h.Dark:SetPoint("TOPRIGHT", h.Sky, "TOPRIGHT", 0, 0)
		h.Dark:SetHeight(floor(HELLO_H * 0.5))
		h.Under = solid(h.Sky, "BORDER", -2)
		h.Under:SetPoint("BOTTOMLEFT", h.Sky, "BOTTOMLEFT", 0, 0)
		h.Under:SetPoint("BOTTOMRIGHT", h.Sky, "BOTTOMRIGHT", 0, 0)
		h.Under:SetHeight(96)
		W.Painter(h.Under, function(t)
			local r, g, b = Theme.Color("bg")
			vgrad(t, r, g, b, 0, r, g, b, 1)
			local sr, sg, sb = Theme.Color("scrim")
			vgrad(h.Dark, sr, sg, sb, 0.65, sr, sg, sb, 0)
			local kr, kg, kb = Theme.Color("sky")
			h.Art.psTint = { min(1, kr * 1.85), min(1, kg * 1.85), min(1, kb * 1.85) }
		end)
		local cx = floor(INNER / 2)
		dipper(h.Sky, cx + 16, 62, 0.9, 0)
		emblem(h.Sky, 54, cx, 62, 156, 62)
		h.Word = W.Tex(h.Sky, "ARTWORK", "wordmark", "text")
		h.Word:SetSize(144, 18)
		h.Word:SetPoint("CENTER", h.Sky, "TOPLEFT", cx, -118)
		h.Tagline = W.Text(h.Sky, "note", "textDim")
		h.Tagline:SetWidth(CW)
		h.Tagline:SetJustifyH("CENTER")
		h.Tagline:SetText(L["Leveling guides for World of Warcraft: Forever"])
		h.Tagline:SetPoint("TOP", h.Sky, "TOPLEFT", cx, -138)

		local p = P.Body
		p.Title = para(p, "hero", "text", CW, 2)
		p.Ask = para(p, "body", "textDim", CW)
		p.Ask:SetText(L["Choose your setup. You can switch anytime in Settings."])
		if UI.Mode then
			p.Picker = UI.Mode.Create(p, {
				numbered = true,
				onChange = function()
					rerenderLive()
				end,
			})
			F.ModePicker = p.Picker
			local pk = {
				key = "welcome",
				cards = p.Picker.Cards,
				onCardClick = function(c) c:Click("LeftButton") end,
			}
			for _, c in ipairs(p.Picker.Cards) do c.psGroup = pk end
			F.Picks.welcome = pk
		end
	end,
	layout = function(P)
		local h, p = P.Hero, P.Body
		local id, g = suggested()
		local painted = false
		if g and house() then
			local fx, fy
			local E = ns.Engine
			if E and E.GuideFocus then fx, fy = E.GuideFocus(id) end
			painted = UI.ZoneArt.Paint(h.Art, g.zone, fx, fy, 1) and true or false
		end
		h.Art:SetShown(painted)
		h.Art:SetAlpha(0.72)
		h.Dark:SetShown(painted)

		local name = known(playerInfo().name)
		p.Title:SetText(name and (L["Hello, %s"]):format(name) or L["Welcome to Polestar"])
		place(p.Title, 0, 0)
		local y = p.Title:GetStringHeight() + 4
		place(p.Ask, 0, y)
		y = y + p.Ask:GetStringHeight() + 14
		if p.Picker then
			place(p.Picker, 0, y)
			y = y + p.Picker:Layout(CW)
		end
		return HELLO_H, y
	end,
	title = function(P) return P.Body.Title:GetText() end,
}

-- 2. How you level + Group Quests & Dungeons strip (Full Polestar only) -------

PAGES[#PAGES + 1] = {
	key = "playstyle",
	stop = function() return L["How you level"] end,
	shown = function() return full and not isLite() end,
	build = function(P)
		compactHero(P.Hero, L["How do you want to level?"],
			L["Follow a step-by-step route, or pick your own quests as you go."], true)
		local p = P.Body
		local A = ns.Automation
		local pk = { key = "playstyle", cards = {}, chosen = styleNow,
			choose = function(v)
				picked = v
				A.ApplyStyle(v)
				rerenderLive()
			end }
		F.Picks.playstyle = pk
		local w = floor((CW - PICK_GAP * (#A.STYLES - 1)) / #A.STYLES)
		for _, s in ipairs(A.STYLES) do
			local desc = s.value == "free"
				and L["Pick your own quests and Polestar plans the order. Quest chat stays yours."]
				or L["Step-by-step leveling routes. Polestar accepts and turns in guide quests automatically."]
			local c = pickCard(p, pk, w, {
				value = s.value,
				name = styleName(s.value),
				badge = s.value == "guided" and L["Recommended"] or nil,
				desc = desc,
			})
			if s.value == "free" then
				freeMini(c.Media.Art, w - 16)
			else
				c.Goal = goalMini(c.Media.Art, GUIDED_RIGHT)
				c.psGoalW = w - 16 - 10 - GUIDED_RIGHT
				dartMini(c.Media.Art)
			end
		end

		p.StripRule = W.Divider(p)
		F.GroupQuests = segControl(p, {
			label = L["Group quests"],
			hint = function(v)
				if v == "do" then return L["Includes every elite and group quest in your route."] end
				if v == "skip" then return L["Solo: leaves group quests out of your route."] end
				return L["Asks when you reach an elite or group quest."]
			end,
			get = function() return oneOf("behavior.groupQuests", { "ask", "do", "skip" }, "ask") end,
			set = function(v) ns.Set("behavior.groupQuests", v) end,
			choices = function()
				return {
					{ value = "ask", label = L["Ask"] },
					{ value = "do", label = L["Do"] },
					{ value = "skip", label = L["Skip"] },
				}
			end,
		})
		F.Dungeons = segControl(p, {
			label = L["Dungeons in route"],
			hint = function(v)
				if v == "run" then return L["Picks up dungeon quests and sends you to the door."] end
				if v == "ask" then return L["Asks before routing you into each dungeon."] end
				return L["Solo route: skips dungeon runs while leveling."]
			end,
			get = function() return oneOf("behavior.dungeons", { "skip", "ask", "run" }, "skip") end,
			set = function(v) ns.Set("behavior.dungeons", v) end,
			choices = function()
				return {
					{ value = "skip", label = L["Skip"] },
					{ value = "ask", label = L["Ask"] },
					{ value = "run", label = L["Run"] },
				}
			end,
		})
	end,
	layout = function(P)
		local heroH = layoutCompactHero(P.Hero)
		local p = P.Body
		local _, g = suggested()
		for _, c in ipairs(F.Picks.playstyle.cards) do
			if rawget(c, "Goal") then paintGoalMini(c.Goal, g, c.psGoalW) end
		end
		local y = layPicks(F.Picks.playstyle, 0)
		local guided = not isFreeStyle()
		local showGQ = guided and groupQuestsShown()
		local showDG = guided and dungeonsShown()
		local showStrip = showGQ or showDG
		p.StripRule:SetShown(showStrip)
		if showStrip then
			y = y + 16
			p.StripRule:ClearAllPoints()
			p.StripRule:SetPoint("TOPLEFT", p, "TOPLEFT", 0, -y)
			p.StripRule:SetPoint("TOPRIGHT", p, "TOPRIGHT", 0, -y)
			y = y + 14
			if showGQ then
				y = laySeg(F.GroupQuests, y, true)
			else
				laySeg(F.GroupQuests, y, false)
			end
			if showDG then
				y = laySeg(F.Dungeons, showGQ and (y + 12) or y, true)
			else
				laySeg(F.Dungeons, y, false)
			end
		else
			laySeg(F.GroupQuests, y, false)
			laySeg(F.Dungeons, y, false)
		end
		return heroH, y
	end,
	title = function(P) return P.Hero.Title:GetText() end,
}

-- 3. Helpers & Targeting (Live Mini-HUD + 4 Horizontal Switch Rows) -----------

local function normEntry(e)
	if type(e) == "string" then return e, true, false end
	return e.key, e.on, e.off
end

-- The four helper groups, all ON by default in Full Polestar:
--   1. Quest Automation  : auto-accept, auto-turn-in and quest item buttons
--   2. Alerts & Advice   : 1-click anti-popup switch (spell ranks, trainer, riding, gear & rare popups)
--   3. While You're Here : dynamic nearby quests and vendor stops along your path
--   4. Extra Tools       : Lookup, Dungeons, Group Finder and map extras
local HELPERS = {
	{
		id = "automation",
		icon = "icon-accept",
		entries = {
			"behavior.autoAccept", "behavior.autoTurnin", "behavior.closeSkipped",
			"qol.skipGossip", "qol.stepGossip", "qol.instantQuestText",
			"qol.itemButton",
		},
	},
	{
		id = "alerts",
		icon = "flag",
		entries = {
			"qol.oldRanks", "qol.levelUpSpells", "qol.trainerPanel",
			{ key = "behavior.trainReminder", on = "2", off = "off" },
			"qol.ridingReminder", "gear.enabled", "qol.wearOffer",
			"qol.rewardHighlight", "rares.enabled", "behavior.offerClassQuests",
			"dungeons.headsUp", "nav.alerts",
		},
	},
	{
		id = "whileHere",
		icon = "icon-goto",
		entries = {
			"behavior.whileHere", "behavior.whileHereVendors",
			"behavior.whileHereTurnins", "behavior.whileHereFlights",
		},
	},
	{
		id = "extras",
		icon = "icon-group",
		entries = {
			"lookup.enabled", "dungeons.enabled", "groupFinder.enabled",
			"maps.zoneLevels", "maps.coords", "maps.flightTimer",
			"maps.instances", { key = "maps.reveal", on = "tint", off = "off" },
		},
	},
}

local function helperWords()
	return {
		{ L["Quest Automation"], L["Auto-accept, auto-turn-in and quest item buttons."] },
		{ L["Alerts & Advice"], L["Silences spell rank, trainer, riding, gear and rare popups in one click."] },
		{ L["While You're Here"], L["Dynamic nearby quests and vendor stops along your path."] },
		{ L["Extra Tools"], L["Lookup, Dungeons, Group Finder and map extras."] },
	}
end

local function helperShown(h)
	for _, spec in ipairs(h.entries) do
		local k = normEntry(spec)
		if ns.GetDefault(k) ~= nil then return true end
	end
	return false
end

local function helpersShown()
	for _, h in ipairs(HELPERS) do
		if helperShown(h) then return true end
	end
	return false
end

local function helperOn(h)
	local checked = 0
	for _, spec in ipairs(h.entries) do
		local k, _, off = normEntry(spec)
		local def = ns.GetDefault(k)
		if def ~= nil and def ~= off then
			checked = checked + 1
			if ns.Get(k) == off then return false end
		end
	end
	return checked > 0
end

local function helperById(id)
	for _, h in ipairs(HELPERS) do
		if h.id == id then return h end
	end
end

local function setHelper(h, on)
	ns.Batch(function()
		for _, spec in ipairs(h.entries) do
			local k, onVal, offVal = normEntry(spec)
			local def = ns.GetDefault(k)
			if def ~= nil then
				if on then
					if def ~= offVal then ns.Set(k, onVal) end
				else
					ns.Set(k, offVal)
				end
			end
		end
	end)
end

local function helpersCount()
	local on, n = 0, 0
	for _, h in ipairs(HELPERS) do
		if helperShown(h) then
			n = n + 1
			if helperOn(h) then on = on + 1 end
		end
	end
	return on, n
end

-- Targeting mode (Target List | Single Button | Off)
local function targetModeShown()
	return ns.GetDefault("qol.targetButton") ~= nil
end

local function targetModeGet()
	if not targetModeShown() then return "list" end
	if not ns.Get("qol.targetButton") then return "off" end
	if ns.Get("qol.targetSimple") then return "simple" end
	return "list"
end

local function targetModeSet(v)
	if not targetModeShown() then return end
	v = v or "list"
	ns.Batch(function()
		if v == "off" then
			ns.Set("qol.targetButton", false)
		elseif v == "simple" then
			ns.Set("qol.targetButton", true)
			if ns.GetDefault("qol.targetSimple") ~= nil then ns.Set("qol.targetSimple", true) end
		else
			ns.Set("qol.targetButton", true)
			if ns.GetDefault("qol.targetSimple") ~= nil then ns.Set("qol.targetSimple", false) end
		end
	end)
end

local function targetModeLabel(v)
	if v == "simple" then return L["Single Button"] end
	if v == "off" then return L["Off"] end
	return L["Target List"]
end

-- Live Mini-HUD Preview Stage for Step 3 --------------------------------------

local HUD_H = 128

local function buildHudStage(p)
	local s = CreateFrame("Frame", nil, p)
	s:SetSize(CW, HUD_H)
	if s.SetClipsChildren then s:SetClipsChildren(true) end
	s.Ground = solid(s, "BACKGROUND", -7)
	s.Ground:SetAllPoints(s)
	s.Stars = s:CreateTexture(nil, "BACKGROUND", nil, -6)
	s.Stars:SetTexture(Theme.Media("band-stars"))
	s.Stars:SetAllPoints(s)
	s.Stars:SetTexCoord(0.15, 0.15 + CW / Theme.BAND_W, 0.25, 0.25 + HUD_H / Theme.BAND_H)
	outline(s)

	-- Left-Top: Mini Guide Window card (shows Extra Tools icons + Quest Automation badge & quest-item button)
	local gw = CreateFrame("Frame", nil, s)
	gw:SetSize(252, 62)
	gw:SetPoint("TOPLEFT", s, "TOPLEFT", 14, -12)
	gw.Bg = solid(gw, "BACKGROUND", -5)
	gw.Bg:SetAllPoints(gw)
	outline(gw)
	gw.HeadBg = solid(gw, "BACKGROUND", -4)
	gw.HeadBg:SetPoint("TOPLEFT", gw, "TOPLEFT", 1, -1)
	gw.HeadBg:SetPoint("TOPRIGHT", gw, "TOPRIGHT", -1, -1)
	gw.HeadBg:SetHeight(19)
	gw.HeadTitle = W.Text(gw, "caption", "text")
	gw.HeadTitle:SetPoint("LEFT", gw.HeadBg, "LEFT", 8, 0)
	gw.HeadTitle:SetText(ns.Names.Or("area", 87, "Goldshire"))
	-- Extra Tools header icon cluster (Lookup, Dungeons, Group Finder)
	gw.Extras = CreateFrame("Frame", nil, gw)
	gw.Extras:SetPoint("RIGHT", gw.HeadBg, "RIGHT", -6, 0)
	gw.Extras:SetSize(46, 14)
	gw.ExtraIcons = {}
	for i, ic in ipairs({ "icon-goto", "icon-group", "icon-level" }) do
		local t = W.Tex(gw.Extras, "ARTWORK", ic, "accent")
		t:SetSize(10, 10)
		t:SetPoint("RIGHT", gw.Extras, "RIGHT", -((3 - i) * 14), 0)
		gw.ExtraIcons[i] = t
	end
	-- Goal line inside mini guide card
	gw.GoalIcon = W.Tex(gw, "ARTWORK", "icon-kill", "accent")
	gw.GoalIcon:SetSize(11, 11)
	gw.GoalIcon:SetPoint("TOPLEFT", gw, "TOPLEFT", 8, -26)
	gw.GoalText = W.Text(gw, "small", "text")
	gw.GoalText:SetPoint("LEFT", gw.GoalIcon, "RIGHT", 6, 0)
	gw.GoalText:SetText(L["Kill"] .. " " .. ns.Names.Or("npc", 257, "Kobold Worker"))
	gw.GoalCount = W.Text(gw, "caption", "success")
	gw.GoalCount:SetPoint("TOPRIGHT", gw, "TOPRIGHT", -8, -26)
	gw.GoalCount:SetText("3/8")
	-- Quest Automation live strip inside guide card: [Auto] chip + miniature [Item] button
	gw.AutoTag = CreateFrame("Frame", nil, gw)
	gw.AutoTag:SetSize(74, 15)
	gw.AutoTag:SetPoint("BOTTOMLEFT", gw, "BOTTOMLEFT", 8, 6)
	gw.AutoTag.Bg = solid(gw.AutoTag, "BACKGROUND", -3)
	gw.AutoTag.Bg:SetAllPoints(gw.AutoTag)
	outline(gw.AutoTag)
	gw.AutoTag.Text = W.Text(gw.AutoTag, "caption", "accent")
	gw.AutoTag.Text:SetPoint("CENTER", gw.AutoTag, "CENTER", 0, 0)
	gw.AutoTag.Text:SetText(L["Auto-accept"])

	gw.ItemBtn = CreateFrame("Frame", nil, gw)
	gw.ItemBtn:SetSize(66, 15)
	gw.ItemBtn:SetPoint("LEFT", gw.AutoTag, "RIGHT", 6, 0)
	gw.ItemBtn.Bg = solid(gw.ItemBtn, "BACKGROUND", -3)
	gw.ItemBtn.Bg:SetAllPoints(gw.ItemBtn)
	outline(gw.ItemBtn)
	gw.ItemBtn.Icon = W.Tex(gw.ItemBtn, "ARTWORK", "icon-collect", "accent")
	gw.ItemBtn.Icon:SetSize(9, 9)
	gw.ItemBtn.Icon:SetPoint("LEFT", gw.ItemBtn, "LEFT", 5, 0)
	gw.ItemBtn.Text = W.Text(gw.ItemBtn, "caption", "text")
	gw.ItemBtn.Text:SetPoint("LEFT", gw.ItemBtn.Icon, "RIGHT", 4, 0)
	gw.ItemBtn.Text:SetText(L["Item btn"])
	s.Guide = gw

	-- Right-Top: Live Target Helper area (switches cleanly between Target List, Single Button, and Off)
	local tgt = CreateFrame("Frame", nil, s)
	tgt:SetSize(262, 62)
	tgt:SetPoint("TOPRIGHT", s, "TOPRIGHT", -14, -12)
	tgt.Bg = solid(tgt, "BACKGROUND", -5)
	tgt.Bg:SetAllPoints(tgt)
	outline(tgt)
	tgt.Head = W.Text(tgt, "caption", "textMuted")
	tgt.Head:SetPoint("TOPLEFT", tgt, "TOPLEFT", 10, -6)
	tgt.Head:SetText(L["Target helper"])

	-- Target List view (2 compact target rows)
	local tlist = CreateFrame("Frame", nil, tgt)
	tlist:SetPoint("TOPLEFT", tgt, "TOPLEFT", 10, -20)
	tlist:SetPoint("BOTTOMRIGHT", tgt, "BOTTOMRIGHT", -10, 6)
	tlist.Rows = {}
	local mobs = {
		{ name = ns.Names.Or("npc", 257, "Kobold Worker"), count = "3/8" },
		{ name = ns.Names.Or("npc", 6, "Kobold Vermin"), count = "6/10" },
	}
	for i, mob in ipairs(mobs) do
		local r = CreateFrame("Frame", nil, tlist)
		r:SetSize(242, 16)
		r:SetPoint("TOPLEFT", tlist, "TOPLEFT", 0, -((i - 1) * 19))
		r.Bg = solid(r, "BACKGROUND", -4)
		r.Bg:SetAllPoints(r)
		r.Icon = W.Tex(r, "ARTWORK", "qol-target", i == 1 and "accent" or "textDim")
		r.Icon:SetSize(10, 10)
		r.Icon:SetPoint("LEFT", r, "LEFT", 5, 0)
		r.Name = W.Text(r, "caption", i == 1 and "text" or "textDim")
		r.Name:SetPoint("LEFT", r.Icon, "RIGHT", 6, 0)
		r.Name:SetText(mob.name)
		r.Count = W.Text(r, "caption", "success")
		r.Count:SetPoint("RIGHT", r, "RIGHT", -6, 0)
		r.Count:SetText(mob.count)
		tlist.Rows[i] = r
	end
	tgt.List = tlist

	-- Single Button view (one square hotkey button + target nameplate)
	local tbtn = CreateFrame("Frame", nil, tgt)
	tbtn:SetPoint("TOPLEFT", tgt, "TOPLEFT", 10, -21)
	tbtn:SetPoint("BOTTOMRIGHT", tgt, "BOTTOMRIGHT", -10, 6)
	tbtn.Box = CreateFrame("Frame", nil, tbtn)
	tbtn.Box:SetSize(32, 32)
	tbtn.Box:SetPoint("LEFT", tbtn, "LEFT", 4, 0)
	tbtn.Box.Bg = solid(tbtn.Box, "BACKGROUND", -3)
	tbtn.Box.Bg:SetAllPoints(tbtn.Box)
	outline(tbtn.Box)
	tbtn.Box.Icon = W.Tex(tbtn.Box, "ARTWORK", "qol-target", "accent")
	tbtn.Box.Icon:SetSize(16, 16)
	tbtn.Box.Icon:SetPoint("CENTER", tbtn.Box, "CENTER", 0, 0)
	tbtn.Box.Key = W.Text(tbtn.Box, "caption", "text")
	tbtn.Box.Key:SetPoint("TOPRIGHT", tbtn.Box, "TOPRIGHT", -3, -2)
	tbtn.Box.Key:SetText("T")
	tbtn.Plate = W.Text(tbtn, "small", "npc")
	tbtn.Plate:SetPoint("LEFT", tbtn.Box, "RIGHT", 10, 5)
	tbtn.Plate:SetText(ns.Names.Or("npc", 257, "Kobold Worker"))
	tbtn.Sub = W.Text(tbtn, "caption", "textMuted")
	tbtn.Sub:SetPoint("LEFT", tbtn.Box, "RIGHT", 10, -7)
	tbtn.Sub:SetText(L["Click or press key to cycle"])
	tbtn:Hide()
	tgt.Simple = tbtn

	-- Off view
	tgt.OffText = W.Text(tgt, "note", "textMuted")
	tgt.OffText:SetPoint("CENTER", tgt, "CENTER", 0, -6)
	tgt.OffText:SetText(L["Target helper hidden"])
	tgt.OffText:Hide()
	s.Target = tgt

	-- Left-Bottom: Alerts & Advice floating chip
	local al = CreateFrame("Frame", nil, s)
	al:SetSize(252, 32)
	al:SetPoint("BOTTOMLEFT", s, "BOTTOMLEFT", 14, 12)
	al.Bg = solid(al, "BACKGROUND", -5)
	al.Bg:SetAllPoints(al)
	outline(al)
	al.Icon = W.Tex(al, "ARTWORK", "qol-upgrade", "success")
	al.Icon:SetSize(14, 14)
	al.Icon:SetPoint("LEFT", al, "LEFT", 10, 0)
	al.Text = W.Text(al, "small", "text")
	al.Text:SetPoint("LEFT", al.Icon, "RIGHT", 8, 0)
	al.Text:SetPoint("RIGHT", al, "RIGHT", -8, 0)
	al.Text:SetWordWrap(false)
	al.Text:SetJustifyH("LEFT")
	al.Text:SetText(L["New spell rank · Gear upgrade"])
	s.Alerts = al

	-- Right-Bottom: While You're Here nearby chip
	local wh = CreateFrame("Frame", nil, s)
	wh:SetSize(262, 32)
	wh:SetPoint("BOTTOMRIGHT", s, "BOTTOMRIGHT", -14, 12)
	wh.Bg = solid(wh, "BACKGROUND", -5)
	wh.Bg:SetAllPoints(wh)
	outline(wh)
	wh.Icon = W.Tex(wh, "ARTWORK", "icon-accept", "quest")
	wh.Icon:SetSize(13, 13)
	wh.Icon:SetPoint("LEFT", wh, "LEFT", 10, 0)
	wh.Text = W.Text(wh, "small", "text")
	wh.Text:SetPoint("LEFT", wh.Icon, "RIGHT", 8, 0)
	wh.Text:SetPoint("RIGHT", wh, "RIGHT", -8, 0)
	wh.Text:SetWordWrap(false)
	wh.Text:SetJustifyH("LEFT")
	wh.Text:SetText(L["While you're here · Vendor 80 yd"])
	s.WhileHere = wh

	return s
end

local function paintHudStage(s)
	if not s then return end
	local sr, sg, sb = Theme.Color("scrim")
	s.Ground:SetVertexColor(sr, sg, sb, 1)
	local str, stg, stb = Theme.Color("star")
	s.Stars:SetVertexColor(str, stg, stb, 0.35)
	paintOutline(s, Theme.Wash("border"))

	local ar, ag, ab = Theme.Accent()
	local pr, pg, pb = Theme.Color("panel")
	local br, bg, bb = Theme.Color("bg")

	local autoOn = helperOn(helperById("automation"))
	local alertsOn = helperOn(helperById("alerts"))
	local whOn = helperOn(helperById("whileHere"))
	local extrasOn = helperOn(helperById("extras"))
	local tMode = targetModeGet()

	-- Guide card + Extra Tools + Quest Automation badges
	local gw = s.Guide
	gw.Bg:SetVertexColor(br, bg, bb, 0.94)
	gw.HeadBg:SetVertexColor(pr, pg, pb, 0.95)
	paintOutline(gw, Theme.Wash("border"))
	gw.Extras:SetAlpha(extrasOn and 1 or 0.16)
	for _, ic in ipairs(gw.ExtraIcons) do
		W.Color(ic, extrasOn and "accent" or "textMuted")
	end
	gw.AutoTag:SetAlpha(autoOn and 1 or 0.25)
	gw.AutoTag.Bg:SetVertexColor(pr, pg, pb, 0.9)
	gw.AutoTag.Text:SetText(autoOn and L["Auto-accept"] or L["Manual"])
	W.Color(gw.AutoTag.Text, autoOn and "accent" or "textMuted")
	if autoOn then
		paintOutline(gw.AutoTag, ar, ag, ab, 0.7)
	else
		paintOutline(gw.AutoTag, Theme.Wash("border"))
	end
	gw.ItemBtn:SetAlpha(autoOn and 1 or 0.22)
	gw.ItemBtn.Bg:SetVertexColor(pr, pg, pb, 0.9)
	if autoOn then
		paintOutline(gw.ItemBtn, ar, ag, ab, 0.6)
	else
		paintOutline(gw.ItemBtn, Theme.Wash("border"))
	end

	-- Target Helper area
	local tgt = s.Target
	tgt.Bg:SetVertexColor(br, bg, bb, tMode == "off" and 0.45 or 0.94)
	if tMode == "off" then
		paintOutline(tgt, Theme.Wash("border"))
		tgt.List:Hide()
		tgt.Simple:Hide()
		tgt.OffText:Show()
		tgt.Head:SetAlpha(0.45)
	elseif tMode == "simple" then
		paintOutline(tgt, ar, ag, ab, 0.6)
		tgt.List:Hide()
		tgt.Simple:Show()
		tgt.OffText:Hide()
		tgt.Head:SetAlpha(1)
		tgt.Simple.Box.Bg:SetVertexColor(pr, pg, pb, 1)
		paintOutline(tgt.Simple.Box, ar, ag, ab, 0.85)
	else
		paintOutline(tgt, ar, ag, ab, 0.6)
		tgt.List:Show()
		tgt.Simple:Hide()
		tgt.OffText:Hide()
		tgt.Head:SetAlpha(1)
		for i, r in ipairs(tgt.List.Rows) do
			r.Bg:SetVertexColor(Theme.Wash(i == 1 and "selected" or "hover"))
		end
	end

	-- Alerts & Advice chip
	local al = s.Alerts
	al.Bg:SetVertexColor(pr, pg, pb, alertsOn and 0.96 or 0.42)
	al:SetAlpha(alertsOn and 1 or 0.34)
	if alertsOn then
		paintOutline(al, ar, ag, ab, 0.6)
		al.Text:SetText(L["New spell rank · Gear upgrade"])
		W.Color(al.Text, "text")
		W.Color(al.Icon, "success")
	else
		paintOutline(al, Theme.Wash("border"))
		al.Text:SetText(L["Alerts & popups silenced"])
		W.Color(al.Text, "textMuted")
		W.Color(al.Icon, "textMuted")
	end

	-- While You're Here chip
	local wh = s.WhileHere
	wh.Bg:SetVertexColor(pr, pg, pb, whOn and 0.96 or 0.42)
	wh:SetAlpha(whOn and 1 or 0.34)
	if whOn then
		paintOutline(wh, ar, ag, ab, 0.6)
		wh.Text:SetText(L["While you're here · Vendor 80 yd"])
		W.Color(wh.Text, "text")
		W.Color(wh.Icon, "quest")
	else
		paintOutline(wh, Theme.Wash("border"))
		wh.Text:SetText(L["Nearby quests & stops off"])
		W.Color(wh.Text, "textMuted")
		W.Color(wh.Icon, "textMuted")
	end

	s.psState = {
		automation = autoOn,
		alerts = alertsOn,
		whileHere = whOn,
		extras = extrasOn,
		target = tMode,
	}
end

-- Horizontal tactile switch row (NO side-stripes, NO 2x2 card grid) ----------

local SWITCH_W, SWITCH_H = 34, 18
local ROW_PAD_Y = 9
local ROW_TEXT_X = 10 + 18 + 12

local function paintSwitchRow(r)
	local on = helperOn(r.psHelper)
	r.psOn = on
	W.Color(r.Icon, on and "accent" or "textMuted")
	W.Color(r.Name, on and "text" or "textDim")
	W.Color(r.Desc, on and "textDim" or "textMuted")
	r.State:SetText(on and L["On"] or L["Off"])
	W.Color(r.State, on and "accent" or "textMuted")
	if on then
		local ar, ag, ab = Theme.Accent()
		r.Track:SetColor(ar, ag, ab, 1)
		local tr, tg, tb = Theme.Color("onAccent")
		r.Thumb:SetVertexColor(tr, tg, tb, 1)
		r.Thumb:ClearAllPoints()
		r.Thumb:SetPoint("RIGHT", r.Track, "RIGHT", -3, 0)
	else
		local wr, wg, wb, wa = Theme.Wash("toggle")
		r.Track:SetColor(wr, wg, wb, max(0.35, wa or 0.35))
		local mr, mg, mb = Theme.Color("textMuted")
		r.Thumb:SetVertexColor(mr, mg, mb, 0.9)
		r.Thumb:ClearAllPoints()
		r.Thumb:SetPoint("LEFT", r.Track, "LEFT", 3, 0)
	end
end

local function helperSwitchRow(p, h, name, desc)
	local r = CreateFrame("Button", nil, p)
	r:SetWidth(CW)
	r.psHelper = h
	W.Hover(r)
	r.Rule = W.Divider(r)
	r.Rule:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 0, 0)
	r.Rule:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", 0, 0)
	r.Icon = W.Tex(r, "ARTWORK", h.icon, "accent")
	r.Icon:SetSize(18, 18)
	r.Name = W.Text(r, "label", "text")
	r.Name:SetJustifyH("LEFT")
	r.Name:SetWordWrap(false)
	r.Name:SetText(name)
	r.Desc = para(r, "note", "textDim", CW - ROW_TEXT_X - SWITCH_W - 44, 2)
	r.Desc:SetText(desc)
	r.State = W.Text(r, "caption", "textMuted")
	r.Track = W.Pill(r, SWITCH_W, SWITCH_H)
	r.Thumb = W.Tex(r.Track, "ARTWORK", "circle", nil, 2)
	r.Thumb:SetSize(12, 12)
	r:SetScript("OnClick", ns.Hook("click Welcome helperRow", function(self)
		setHelper(self.psHelper, not helperOn(self.psHelper))
	end))
	W.Painter(r, paintSwitchRow)
	return r
end

local function laySwitchRow(r, y)
	r:SetWidth(CW)
	r.State:SetText(L["Off"])
	local sw = max(W.TextWidth(r.State), 22)
	local textW = max(80, CW - ROW_TEXT_X - SWITCH_W - sw - 22)
	r.Name:SetWidth(textW)
	r.Desc:SetWidth(textW)
	local nameH = r.Name:GetStringHeight()
	local descH = r.Desc:GetStringHeight()
	local h = max(46, floor(ROW_PAD_Y + nameH + 2 + descH + ROW_PAD_Y + 0.5))
	r:SetHeight(h)
	local top = floor((h - (nameH + 2 + descH)) / 2 + 0.5)
	r.Icon:ClearAllPoints()
	r.Icon:SetPoint("LEFT", r, "LEFT", 10, 0)
	r.Name:ClearAllPoints()
	r.Name:SetPoint("TOPLEFT", r, "TOPLEFT", ROW_TEXT_X, -top)
	r.Desc:ClearAllPoints()
	r.Desc:SetPoint("TOPLEFT", r.Name, "BOTTOMLEFT", 0, -2)
	r.Track:ClearAllPoints()
	r.Track:SetPoint("RIGHT", r, "RIGHT", -8, 0)
	r.State:ClearAllPoints()
	r.State:SetPoint("RIGHT", r.Track, "LEFT", -8, 0)
	paintSwitchRow(r)
	place(r, 0, y)
	return y + h
end

PAGES[#PAGES + 1] = {
	key = "helpers",
	stop = function() return L["Helpers"] end,
	shown = function() return full and not isLite() and helpersShown() end,
	build = function(P)
		compactHero(P.Hero, L["Helpers & targeting"],
			L["Everything starts on. Flip any switch to see what changes on screen."], true)
		local p = P.Body
		F.HelpersPage = p
		p.Stage = buildHudStage(p)
		F.HudStage = p.Stage
		F.Tiles = {}
		local words = helperWords()
		for i, h in ipairs(HELPERS) do
			F.Tiles[i] = helperSwitchRow(p, h, words[i][1], words[i][2])
		end
		F.TargetMode = segControl(p, {
			label = L["Target helper"],
			hint = function(v)
				if v == "simple" then return L["One square button cycling step targets."] end
				if v == "off" then return L["Hidden. Your step keybind still targets."] end
				return L["One-click rows for your step's mobs and NPCs."]
			end,
			get = targetModeGet,
			set = targetModeSet,
			onChange = function() paintHudStage(F.HudStage) end,
			choices = function()
				return {
					{ value = "list", label = L["Target List"] },
					{ value = "simple", label = L["Single Button"] },
					{ value = "off", label = L["Off"] },
				}
			end,
		})
	end,
	layout = function(P)
		local heroH = layoutCompactHero(P.Hero)
		local p = P.Body
		place(p.Stage, 0, 0)
		paintHudStage(p.Stage)
		local y = HUD_H + 10
		local lastShown
		for _, r in ipairs(F.Tiles) do
			local on = helperShown(r.psHelper)
			r:SetShown(on)
			if on then
				r.Rule:Show()
				y = laySwitchRow(r, y)
				lastShown = r
			end
		end
		if targetModeShown() then
			y = y + 12
			y = laySeg(F.TargetMode, y, true)
		else
			if lastShown then lastShown.Rule:Hide() end
			laySeg(F.TargetMode, y, false)
		end
		return heroH, y
	end,
	title = function(P) return P.Hero.Title:GetText() end,
}

-- 4. Pathing (Live Elwynn Forest map + Route style + Route line) --------------
-- Shown for BOTH Full Polestar (Step 4) and Polestar Lite (Step 2).

local SCHEME_GAP, PREVIEW_H, SCHEME_NAME_H = 12, 42, 22
local NAV_MEDIA = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Nav\\"
local MAP_H = 154

local ROUTE_STYLES_UI = {
	{ "fastest", L["Fastest"], L["Shortest path over hills and through camps."] },
	{ "balanced", L["Balanced"], L["Uses nearby roads, cuts across open ground."], true },
	{ "roads", L["Roads"], L["Stays on main roads and paths where possible."] },
}

local function routeStyle()
	local s = ns.Get("nav.routeStyle")
	if s == "fastest" or s == "roads" then return s end
	return "balanced"
end

local function routeStyleName(s)
	s = s or routeStyle()
	if s == "fastest" then return L["Fastest"] end
	if s == "roads" then return L["Roads"] end
	return L["Balanced"]
end

local function routeColour()
	local R = ns.RouteLines
	local tint = R and R.DOT_COLORS and R.DOT_COLORS[ns.Get("nav.dotColor")]
	if tint then return tint[1], tint[2], tint[3] end
	local r, g, b = Theme.Color("arrow")
	return r, g, b
end

-- Route line cards (Line | Dots | Sparkles)
local buildLines, layLines, paintLook
do
	local LOOK_PATH = { 0.07, 0.74, 0.22, 0.52, 0.38, 0.44, 0.54, 0.58, 0.7, 0.62, 0.84, 0.42, 0.93, 0.28 }
	local LOOK_POINTS = #LOOK_PATH / 2
	local LOOK_DOT_GAP, LOOK_SPARKLES, LOOK_FLOW, LOOK_TICK = 8, 6, 10, 1 / 20

	local function lookPoint(c, i)
		return LOOK_PATH[i * 2 - 1] * c.psW, LOOK_PATH[i * 2] * PREVIEW_H
	end

	local function lookAlong(c, d)
		local ax, ay = lookPoint(c, 1)
		for i = 2, LOOK_POINTS do
			local bx, by = lookPoint(c, i)
			local len = sqrt((bx - ax) ^ 2 + (by - ay) ^ 2)
			if d <= len then
				local t = len > 0 and d / len or 0
				return ax + (bx - ax) * t, ay + (by - ay) * t
			end
			d = d - len
			ax, ay = bx, by
		end
		return ax, ay
	end

	local function lookLength(c)
		local total = 0
		local ax, ay = lookPoint(c, 1)
		for i = 2, LOOK_POINTS do
			local bx, by = lookPoint(c, i)
			total = total + sqrt((bx - ax) ^ 2 + (by - ay) ^ 2)
			ax, ay = bx, by
		end
		return total
	end

	local function centre(t, c, x, y)
		t:ClearAllPoints()
		t:SetPoint("CENTER", c.Look, "TOPLEFT", x, -y)
	end

	local function drawSparkles(c, now)
		local still = Anim and Anim.Reduced and Anim.Reduced()
		local spacing = c.psLength / LOOK_SPARKLES
		local shift = still and spacing / 2 or (now * LOOK_FLOW) % spacing
		for k, t in ipairs(c.Marks) do
			local x, y = lookAlong(c, (k - 1) * spacing + shift)
			centre(t, c, x, y)
			t:SetAlpha(still and 0.85 or 0.55 + 0.45 * sin(now * 3 + k * 1.7))
		end
	end

	local function lookTick(self, elapsed)
		local c = self:GetParent()
		c.psElapsed = (c.psElapsed or 0) + elapsed
		if c.psElapsed < LOOK_TICK then return end
		c.psElapsed = 0
		drawSparkles(c, GetTime and GetTime() or 0)
	end

	local function lookCard(p, style)
		local c = CreateFrame("Button", nil, p)
		W.Hover(c)
		outline(c)
		c.psStyle = style
		c.psValue = style
		c.Look = CreateFrame("Frame", nil, c)
		c.Look:SetPoint("TOPLEFT", c, "TOPLEFT", 5, -5)
		c.Look:SetPoint("TOPRIGHT", c, "TOPRIGHT", -5, -5)
		c.Look:SetHeight(PREVIEW_H)
		c.Ground = solid(c.Look, "BACKGROUND", 0)
		c.Ground:SetAllPoints(c.Look)
		c.Marks, c.Shadows = {}, {}
		if style == "line" then
			for i = 1, LOOK_POINTS - 1 do
				c.Shadows[i] = c.Look:CreateLine(nil, "ARTWORK", nil, 0)
				c.Shadows[i]:SetTexture(NAV_MEDIA .. "line-soft")
				c.Shadows[i]:SetThickness(9)
				c.Marks[i] = c.Look:CreateLine(nil, "ARTWORK", nil, 1)
				c.Marks[i]:SetColorTexture(1, 1, 1, 1)
				c.Marks[i]:SetThickness(3)
			end
		elseif style == "sparkle" then
			for i = 1, LOOK_SPARKLES do
				local t = c.Look:CreateTexture(nil, "ARTWORK", nil, 1)
				t:SetTexture(NAV_MEDIA .. "sparkle")
				t:SetBlendMode("ADD")
				t:SetSize(12, 12)
				c.Marks[i] = t
			end
			c.Look:SetScript("OnUpdate", ns.Hook("update Welcome c.Look", lookTick))
		end
		c.Start = W.Tex(c.Look, "OVERLAY", "circle", nil, 0)
		c.Start:SetSize(7, 7)
		c.Goal = W.Tex(c.Look, "OVERLAY", "circle", nil, 0)
		c.Goal:SetSize(10, 10)
		c.Sel = solid(c, "OVERLAY", 2)
		c.Sel:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 0, 0)
		c.Sel:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", 0, 0)
		c.Sel:SetHeight(2)
		c.Name = W.Text(c, "label", "textDim")
		c.Name:SetPoint("TOPLEFT", c.Look, "BOTTOMLEFT", 3, 0)
		c.Name:SetPoint("TOPRIGHT", c.Look, "BOTTOMRIGHT", -3, 0)
		c.Name:SetHeight(SCHEME_NAME_H)
		c.Name:SetJustifyH("LEFT")
		c.Name:SetWordWrap(false)
		c:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		c:SetScript("OnClick", ns.Hook("click Welcome lineStyle", function(self, button)
			if button == "RightButton" then ns.Set("nav.lineStyle", nil) else ns.Set("nav.lineStyle", self.psStyle) end
		end))
		return c
	end

	function paintLook(c)
		if not c.psW then return end
		local r, g, b = routeColour()
		local s1, s2, s3 = Theme.Color("scrim")
		c.Ground:SetVertexColor(Theme.Color("sidebar"))
		if c.psStyle == "line" then
			for i = 1, LOOK_POINTS - 1 do
				local ax, ay = lookPoint(c, i)
				local bx, by = lookPoint(c, i + 1)
				c.Shadows[i]:SetStartPoint("TOPLEFT", c.Look, ax, -ay)
				c.Shadows[i]:SetEndPoint("TOPLEFT", c.Look, bx, -by)
				c.Marks[i]:SetStartPoint("TOPLEFT", c.Look, ax, -ay)
				c.Marks[i]:SetEndPoint("TOPLEFT", c.Look, bx, -by)
				c.Shadows[i]:SetVertexColor(s1, s2, s3, 0.75)
				c.Marks[i]:SetVertexColor(r, g, b, 1)
			end
		elseif c.psStyle == "dots" then
			local n = floor(c.psLength / LOOK_DOT_GAP) + 1
			for i = 1, n do
				local t = c.Marks[i]
				if not t then
					t = W.Tex(c.Look, "ARTWORK", "circle", nil, 1)
					t:SetSize(4, 4)
					c.Marks[i] = t
				end
				centre(t, c, lookAlong(c, (i - 1) * LOOK_DOT_GAP))
				t:SetVertexColor(r, g, b, 1)
				t:Show()
			end
			for i = n + 1, #c.Marks do c.Marks[i]:Hide() end
		else
			for _, t in ipairs(c.Marks) do t:SetVertexColor(r, g, b, 1) end
			drawSparkles(c, GetTime and GetTime() or 0)
		end
		centre(c.Start, c, lookPoint(c, 1))
		c.Start:SetVertexColor(Theme.Color("text"))
		centre(c.Goal, c, lookPoint(c, LOOK_POINTS))
		c.Goal:SetVertexColor(Theme.Accent())
		local cur = ns.Get("nav.lineStyle")
		if cur ~= "dots" and cur ~= "sparkle" then cur = "line" end
		local on = cur == c.psStyle
		c.psSelected = on
		local ar, ag, ab = Theme.Accent()
		c.Sel:SetShown(on)
		c.Sel:SetVertexColor(ar, ag, ab, 1)
		if on then
			paintOutline(c, ar, ag, ab, 1)
		else
			paintOutline(c, Theme.Wash("border"))
		end
		W.Color(c.Name, on and "text" or "textDim")
	end

	local DEFAULT_LINE_CHOICES = {
		{ value = "line", label = L["Line"] },
		{ value = "dots", label = L["Dots"] },
		{ value = "sparkle", label = L["Sparkles"] },
	}

	function buildLines(p)
		F.Lines = {}
		local R = ns.RouteLines
		local choices = (R and R.STYLE_CHOICES) or DEFAULT_LINE_CHOICES
		p.LineTitle = para(p, "label", "text", CW, 2)
		p.LineTitle:SetText(L["Route line style"])
		for i, ch in ipairs(choices) do
			local c = lookCard(p, ch.value)
			c.Name:SetText(ch.label)
			F.Lines[i] = c
		end
	end

	function layLines(p, y)
		if #F.Lines == 0 then return y end
		place(p.LineTitle, 0, y)
		y = y + p.LineTitle:GetStringHeight() + 8
		local count = #F.Lines
		local lw = floor((CW - SCHEME_GAP * (count - 1)) / count)
		for i, c in ipairs(F.Lines) do
			c:SetSize(lw, 5 + PREVIEW_H + SCHEME_NAME_H)
			c.psW = lw - 10
			c.psLength = lookLength(c)
			place(c, (i - 1) * (lw + SCHEME_GAP), y)
			if not c.psPainted then
				c.psPainted = true
				W.Painter(c, paintLook)
			else
				paintLook(c)
			end
		end
		return y + 5 + PREVIEW_H + SCHEME_NAME_H
	end
end

-- Route style cards (3 side-by-side: Fastest | Balanced [Recommended] | Roads)
local function paintRouteStyleCard(c)
	local on = routeStyle() == c.psStyle
	c.psSelected = on
	c.Fill:SetShown(on)
	c.Sel:SetShown(on)
	c.Dot:SetShown(on)
	local ar, ag, ab = Theme.Accent()
	if on then
		paintOutline(c, ar, ag, ab, 1)
		c.Ring:SetVertexColor(ar, ag, ab)
	else
		paintOutline(c, Theme.Wash("border"))
		c.Ring:SetVertexColor(Theme.Color("textMuted"))
	end
	c.Sel:SetVertexColor(ar, ag, ab, 1)
	W.Color(c.Name, on and "text" or "textDim")
	W.Color(c.Desc, on and "textDim" or "textMuted")
	if c.psChip then W.SetChip(c.psChip, L["Recommended"], on and "accent" or "textMuted") end
end

local function routeStyleCard(p, st)
	local c = CreateFrame("Button", nil, p)
	W.Fill(c, "panel", "BACKGROUND", -7)
	c.Fill = solid(c, "BACKGROUND", -6)
	c.Fill:SetAllPoints(c)
	W.Hover(c)
	outline(c)
	c.Sel = solid(c, "OVERLAY", 2)
	c.Sel:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 0, 0)
	c.Sel:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", 0, 0)
	c.Sel:SetHeight(2)
	c.psStyle = st[1]
	c.psValue = st[1]
	c.Ring = W.Tex(c, "ARTWORK", "skin-ring", nil, 0)
	c.Ring:SetSize(18, 18)
	c.Dot = W.Tex(c, "ARTWORK", "circle", "accent", 2)
	c.Dot:SetSize(7, 7)
	c.Dot:SetPoint("CENTER", c.Ring, "CENTER", 0, 0)
	c.Name = W.Text(c, "label", "text")
	c.Name:SetJustifyH("LEFT")
	c.Name:SetWordWrap(false)
	c.Name:SetText(st[2])
	c.Desc = para(c, "small", "textMuted", 140, 2)
	c.Desc:SetText(st[3])
	if st[4] then c.psChip = W.Chip(c) end
	c:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	c:SetScript("OnClick", ns.Hook("click Welcome routeStyle", function(self, button)
		if button == "RightButton" then ns.Set("nav.routeStyle", nil) else ns.Set("nav.routeStyle", self.psStyle) end
	end))
	W.Painter(c, function(self)
		self.Fill:SetVertexColor(Theme.Wash("selected"))
		paintRouteStyleCard(self)
	end)
	return c
end

-- Live Elwynn Forest Route Map Demo (Northshire Abbey -> Westfall bridge)
local routeMap, paintMap, redrawRoute, restyleRoute
do
	local DEMO_MAP, DEMO_GOAL = 1429, 1436
	local DEMO = {
		fastest = { yards = 1359, 48.17, 42.26, 47.52, 43.81, 47.3, 44.3, 47.07, 44.79, 46.35, 46.23, 46.12, 46.72, 45.93, 47.24, 45.79, 47.67, 45.65, 48.22, 45.61, 48.8, 45.61, 49.1, 45.56, 49.68, 45.42, 50.22, 45.3, 50.52, 45.08, 51.02, 44.81, 51.44, 34.53, 64.88, 34.23, 65.26, 33.91, 65.62, 19.66, 81.05 },
		balanced = { yards = 1519, 48.17, 42.26, 47.99, 42.61, 47.82, 42.98, 47.67, 43.36, 47.65, 43.41, 47.5, 43.85, 47.32, 44.28, 47.1, 44.75, 46.87, 45.17, 46.77, 45.35, 46.51, 45.81, 46.25, 46.26, 46.16, 46.42, 45.93, 46.88, 45.76, 47.38, 45.67, 47.91, 45.71, 48.43, 45.82, 48.95, 45.95, 49.45, 46.11, 50.0, 46.28, 50.51, 46.33, 50.66, 46.41, 51.19, 46.3, 51.71, 41.82, 62.81, 41.6, 63.3, 41.34, 63.76, 37.5, 69.78, 37.26, 70.24, 37.08, 70.77, 36.87, 71.6, 36.75, 72.16, 36.68, 72.75, 36.6, 73.34, 36.49, 73.91, 36.47, 73.99, 36.3, 74.53, 36.09, 75.04, 36.06, 75.11, 35.8, 75.56, 35.49, 75.92, 35.37, 76.03, 35.03, 76.34, 34.68, 76.64, 34.48, 76.8, 34.12, 77.06, 33.74, 77.24, 33.32, 77.4, 32.93, 77.52, 32.54, 77.59, 32.13, 77.65, 31.74, 77.69, 31.34, 77.74, 30.84, 77.8, 30.44, 77.82, 30.04, 77.78, 29.84, 77.75, 29.44, 77.69, 29.04, 77.64, 28.84, 77.6, 28.44, 77.55, 28.05, 77.49, 27.84, 77.45, 27.44, 77.41, 27.05, 77.39, 26.75, 77.39, 26.35, 77.41, 25.95, 77.45, 25.65, 77.49, 25.25, 77.55, 24.85, 77.6, 24.65, 77.64, 24.26, 77.73, 23.87, 77.88, 23.73, 77.95, 23.35, 78.14, 22.97, 78.32, 22.74, 78.42, 22.36, 78.61, 21.98, 78.82, 21.73, 78.97, 21.37, 79.22, 21.02, 79.51, 20.9, 79.62, 20.57, 79.96, 20.25, 80.32, 19.66, 81.05 },
		roads = { yards = 1596, 48.17, 42.26, 47.99, 42.61, 47.82, 42.98, 47.67, 43.36, 47.65, 43.41, 47.5, 43.85, 47.32, 44.28, 47.1, 44.75, 46.87, 45.17, 46.77, 45.35, 46.51, 45.81, 46.25, 46.26, 46.16, 46.42, 45.93, 46.88, 45.76, 47.38, 45.67, 47.91, 45.71, 48.43, 45.82, 48.95, 45.95, 49.45, 46.11, 50.0, 46.28, 50.51, 46.33, 50.66, 46.51, 51.2, 46.69, 51.73, 46.73, 51.86, 46.89, 52.41, 47.0, 52.98, 47.08, 53.6, 47.11, 54.19, 47.07, 54.78, 46.98, 55.36, 46.93, 55.57, 46.79, 56.13, 46.63, 56.67, 46.59, 56.8, 46.39, 57.32, 46.17, 57.82, 46.14, 57.9, 45.92, 58.4, 45.73, 58.92, 45.69, 59.05, 45.49, 59.56, 45.25, 60.04, 45.17, 60.17, 44.9, 60.62, 44.63, 61.05, 44.49, 61.25, 44.21, 61.68, 43.93, 62.1, 43.8, 62.3, 43.52, 62.73, 43.25, 63.18, 43.17, 63.32, 42.92, 63.78, 42.68, 64.26, 42.65, 64.33, 42.4, 64.8, 42.13, 65.24, 42.1, 65.3, 41.79, 65.65, 41.43, 65.85, 41.31, 65.89, 40.92, 66.01, 40.53, 66.14, 40.31, 66.2, 39.92, 66.32, 39.53, 66.43, 39.31, 66.5, 38.92, 66.62, 38.53, 66.76, 38.47, 66.79, 38.14, 66.96, 37.82, 67.22, 37.55, 67.55, 37.33, 67.96, 37.14, 68.42, 36.98, 68.91, 36.85, 69.47, 36.78, 70.03, 36.77, 70.21, 36.74, 70.81, 36.73, 71.41, 36.73, 71.56, 36.71, 72.15, 36.68, 72.75, 36.6, 73.34, 36.49, 73.91, 36.47, 73.99, 36.3, 74.53, 36.09, 75.04, 36.06, 75.11, 35.8, 75.56, 35.49, 75.92, 35.37, 76.03, 35.03, 76.34, 34.68, 76.64, 34.48, 76.8, 34.12, 77.06, 33.74, 77.24, 33.32, 77.4, 32.93, 77.52, 32.54, 77.59, 32.13, 77.65, 31.74, 77.69, 31.34, 77.74, 30.84, 77.8, 30.44, 77.82, 30.04, 77.78, 29.84, 77.75, 29.44, 77.69, 29.04, 77.64, 28.84, 77.6, 28.44, 77.55, 28.05, 77.49, 27.84, 77.45, 27.44, 77.41, 27.05, 77.39, 26.75, 77.39, 26.35, 77.41, 25.95, 77.45, 25.65, 77.49, 25.25, 77.55, 24.85, 77.6, 24.65, 77.64, 24.26, 77.73, 23.87, 77.88, 23.73, 77.95, 23.35, 78.14, 22.97, 78.32, 22.74, 78.42, 22.36, 78.61, 21.98, 78.82, 21.73, 78.97, 21.37, 79.22, 21.02, 79.51, 20.9, 79.62, 20.57, 79.96, 20.25, 80.32, 19.66, 81.05 },
	}
	local ROUTE_STYLES = { "fastest", "balanced", "roads" }
	local LAYER_W = 1002
	local REPLAY, GHOST_FADE, GHOST_ALPHA = 1.6, 0.9, 0.55
	local TRAIL_W, GHOST_W, GHOST_ON, GHOST_OFF = 2.4, 1.3, 2.5, 3
	local WALKS_H, WALKS_X = 0.82, 0.3

	local function walkBounds()
		local x0, y0, x1, y1 = 100, 100, 0, 0
		for _, s in ipairs(ROUTE_STYLES) do
			local w = DEMO[s]
			for i = 1, #w, 2 do
				x0, x1 = min(x0, w[i]), max(x1, w[i])
				y0, y1 = min(y0, w[i + 1]), max(y1, w[i + 1])
			end
		end
		return x0, y0, x1, y1
	end

	local function poolLine(parent, set, i, sub, soft)
		local l = set[i]
		if not l then
			l = parent:CreateLine(nil, "ARTWORK", nil, sub)
			if soft then l:SetTexture(NAV_MEDIA .. "line-soft") else l:SetColorTexture(1, 1, 1, 1) end
			set[i] = l
		end
		return l
	end

	local function stretches(pts, from, to, on, off, fn)
		local at, k = 0, 0
		local nextOn, nextOff = from, on and from + on or to
		for i = 1, #pts - 3, 2 do
			local ax, ay, bx, by = pts[i], pts[i + 1], pts[i + 2], pts[i + 3]
			local len = sqrt((bx - ax) ^ 2 + (by - ay) ^ 2)
			while len > 0 and nextOn < at + len and nextOn < to do
				local s0 = max(nextOn, at)
				local s1 = min(nextOff, at + len, to)
				if s1 > s0 then
					k = k + 1
					local t0, t1 = (s0 - at) / len, (s1 - at) / len
					fn(k, ax + (bx - ax) * t0, ay + (by - ay) * t0, ax + (bx - ax) * t1, ay + (by - ay) * t1)
				end
				if s1 < nextOff then break end
				if not on then break end
				nextOn = nextOff + off
				nextOff = nextOn + on
			end
			at = at + len
		end
		return k
	end

	local function hideFrom(set, n)
		for i = n + 1, #set do set[i]:Hide() end
	end

	local function lineAt(l, parent, ax, ay, bx, by)
		l:SetStartPoint("TOPLEFT", parent, ax, -ay)
		l:SetEndPoint("TOPLEFT", parent, bx, -by)
		l:Show()
	end

	local SEG_MIN = 8
	local function spaced(pts)
		local n = #pts
		if n <= 4 then return pts end
		local out = { pts[1], pts[2] }
		for i = 3, n - 3, 2 do
			if sqrt((pts[i] - out[#out - 1]) ^ 2 + (pts[i + 1] - out[#out]) ^ 2) >= SEG_MIN then
				out[#out + 1], out[#out + 2] = pts[i], pts[i + 1]
			end
		end
		if #out > 2 and sqrt((pts[n - 1] - out[#out - 1]) ^ 2 + (pts[n] - out[#out]) ^ 2) < SEG_MIN then
			out[#out - 1], out[#out] = pts[n - 1], pts[n]
		else
			out[#out + 1], out[#out + 2] = pts[n - 1], pts[n]
		end
		return out
	end

	local function lineStyle()
		local s = ns.Get("nav.lineStyle")
		if s == "dots" or s == "sparkle" then return s end
		return "line"
	end
	local DOT_GAP, STAR_GAP = 9, 22

	local function along(pts, to, gap, fn)
		local at, k, nextAt = 0, 0, gap / 2
		for i = 1, #pts - 3, 2 do
			local ax, ay, bx, by = pts[i], pts[i + 1], pts[i + 2], pts[i + 3]
			local len = sqrt((bx - ax) ^ 2 + (by - ay) ^ 2)
			while len > 0 and nextAt <= at + len and nextAt <= to do
				local t = (nextAt - at) / len
				k = k + 1
				fn(k, ax + (bx - ax) * t, ay + (by - ay) * t)
				nextAt = nextAt + gap
			end
			at = at + len
		end
		return k
	end

	local function poolTex(parent, set, i, media, size)
		local t = set[i]
		if not t then
			t = parent:CreateTexture(nil, "ARTWORK", nil, 2)
			t:SetTexture(media)
			t:SetSize(size, size)
			set[i] = t
		end
		return t
	end

	local function drawTrail(m, share)
		m.psShare = share
		local pts = m.psPts and m.psPts[m.psStyle]
		if not pts then return end
		local u, f = m.psUnit, m.Trail
		local look, to = lineStyle(), m.psLen[m.psStyle] * share
		local r, g, b = Theme.Color("scrim")
		local cr, cg, cb = routeColour()
		local n = 0
		if look == "line" then
			n = stretches(pts, 0, to, nil, nil, function(k, ax, ay, bx, by)
				local glow = poolLine(f, m.TrailGlow, k, 0, true)
				glow:SetThickness(max(5, TRAIL_W * u * 3))
				glow:SetVertexColor(r, g, b, 0.8)
				lineAt(glow, f, ax, ay, bx, by)
				local core = poolLine(f, m.TrailCore, k, 1)
				core:SetThickness(max(2, TRAIL_W * u))
				core:SetVertexColor(cr, cg, cb, 1)
				lineAt(core, f, ax, ay, bx, by)
			end)
		end
		hideFrom(m.TrailGlow, n)
		hideFrom(m.TrailCore, n)
		n = 0
		if look ~= "line" then
			local media, size, gap = Theme.Media("circle"), 4, DOT_GAP
			if look == "sparkle" then media, size, gap = NAV_MEDIA .. "sparkle", 12, STAR_GAP end
			n = along(pts, to, gap, function(k, x, y)
				local t = poolTex(f, m.TrailMarks, k, media, size)
				t:SetTexture(media)
				t:SetSize(size, size)
				t:ClearAllPoints()
				t:SetPoint("CENTER", f, "TOPLEFT", x, -y)
				t:SetVertexColor(cr, cg, cb, look == "sparkle" and (k % 3 == 0 and 0.6 or 0.95) or 1)
				t:Show()
			end)
		end
		hideFrom(m.TrailMarks, n)
		local arrived = share >= 0.995
		if arrived then m.EndFill:SetVertexColor(Theme.Accent()) else m.EndFill:SetVertexColor(Theme.Color("sidebar")) end
	end

	local function drawRoads(m)
		local u, s, ghost = m.psUnit, m.psStyle, m.psGhost
		local r, g, b = Theme.Color("scrim")
		local n = 0
		if ghost and ghost ~= s then
			local gp = m.psPts[ghost]
			n = stretches(gp, 0, m.psLen[ghost], max(SEG_MIN, GHOST_ON * u), max(5, GHOST_OFF * u), function(k, ax, ay, bx, by)
				local sh = poolLine(m.Ghost, m.GhostShadow, k, 0, true)
				sh:SetThickness(max(3, GHOST_W * u * 2.5))
				sh:SetVertexColor(r, g, b, 0.6)
				lineAt(sh, m.Ghost, ax, ay, bx, by)
				local l = poolLine(m.Ghost, m.GhostLines, k, 1)
				l:SetThickness(max(1.5, GHOST_W * u))
				l:SetVertexColor(1, 1, 1, 0.75)
				lineAt(l, m.Ghost, ax, ay, bx, by)
			end)
		end
		hideFrom(m.GhostLines, n)
		hideFrom(m.GhostShadow, n)
	end

	function restyleRoute(m)
		if m and m.psPts then drawTrail(m, m.psShare or 1) end
	end

	local function noteWalk(m)
		local C = ns.Compat
		local goal = C and C.MapName and C.MapName(DEMO_GOAL) or "Westfall"
		m.Note:SetText(L["Go to"] .. " " .. colored("place", goal) .. " \194\183 " .. (L["%d yd"]):format(DEMO[m.psStyle].yards))
	end

	local function legs(m)
		m.StartFill:SetVertexColor(Theme.Accent())
		m.StartRing:SetVertexColor(1, 0.965, 0.87, 1)
		m.EndRing:SetVertexColor(1, 1, 1, 0.7)
	end

	function routeMap(p)
		local m = CreateFrame("Frame", nil, p)
		m:SetSize(CW, MAP_H)
		m.Art = UI.ZoneArt.Create(m, CW, MAP_H, "bg")
		m.Art:SetPoint("TOPLEFT", m, "TOPLEFT", 0, 0)
		m.Art.psZoom = 1
		m.Art.psFocusY = MAP_H / 2
		m.Art.Fade:Hide()
		m.Art.Rule:Hide()
		m.Draw = CreateFrame("Frame", nil, m)
		m.Draw:SetAllPoints(m)
		m.Draw:SetFrameLevel(m.Art.Over:GetFrameLevel() + 1)
		local d = m.Draw
		m.Vig1 = solid(d, "BACKGROUND", -4)
		m.Vig1:SetPoint("TOPRIGHT", d, "TOPRIGHT", 0, 0)
		m.Vig1:SetPoint("BOTTOMRIGHT", d, "BOTTOMRIGHT", 0, 0)
		m.Vig1:SetWidth(floor(CW * 0.34))
		m.Vig2 = solid(d, "BACKGROUND", -4)
		m.Vig2:SetPoint("TOPRIGHT", m.Vig1, "TOPLEFT", 0, 0)
		m.Vig2:SetPoint("BOTTOMRIGHT", m.Vig1, "BOTTOMLEFT", 0, 0)
		m.Vig2:SetWidth(floor(CW * 0.2))
		for _, k in ipairs({ "Ghost", "Trail" }) do
			m[k] = CreateFrame("Frame", nil, d)
			m[k]:SetAllPoints(d)
		end
		m.GhostLines, m.GhostShadow, m.TrailCore, m.TrailGlow, m.TrailMarks = {}, {}, {}, {}, {}
		m.psOnValue = function(self, v) drawTrail(self, 1 - (1 - v) ^ 3) end
		local top = CreateFrame("Frame", nil, d)
		top:SetAllPoints(d)
		m.Start = CreateFrame("Frame", nil, top)
		m.Start:SetSize(9, 9)
		m.StartRing = W.Tex(m.Start, "OVERLAY", "circle", nil, 0)
		m.StartRing:SetAllPoints(m.Start)
		m.StartFill = W.Tex(m.Start, "OVERLAY", "circle", nil, 1)
		m.StartFill:SetSize(7, 7)
		m.StartFill:SetPoint("CENTER", m.Start, "CENTER", 0, 0)
		m.End = CreateFrame("Frame", nil, top)
		m.End:SetSize(11, 11)
		m.EndRing = W.Tex(m.End, "OVERLAY", "circle", nil, 0)
		m.EndRing:SetAllPoints(m.End)
		m.EndFill = W.Tex(m.End, "OVERLAY", "circle", nil, 1)
		m.EndFill:SetSize(9, 9)
		m.EndFill:SetPoint("CENTER", m.End, "CENTER", 0, 0)
		m.Place = W.Text(top, "display", "text")
		m.Place:SetPoint("TOPRIGHT", d, "TOPRIGHT", -14, -12)
		m.Place:SetWidth(floor(CW * 0.4))
		m.Place:SetJustifyH("RIGHT")
		m.Place:SetWordWrap(false)
		m.Note = para(top, "note", "textDim", floor(CW * 0.4), 2)
		m.Note:SetJustifyH("RIGHT")
		m.Note:SetPoint("TOPRIGHT", m.Place, "BOTTOMRIGHT", 0, -4)
		outline(m)
		W.Painter(m, function(self)
			local s1, s2, s3 = Theme.Color("scrim")
			hgrad(self.Vig1, s1, s2, s3, 0.35, s1, s2, s3, 0.85)
			hgrad(self.Vig2, s1, s2, s3, 0, s1, s2, s3, 0.35)
			legs(self)
			if self.psPts then
				drawRoads(self)
				drawTrail(self, self.psShare or 1)
			end
			paintOutline(self, Theme.Wash("border"))
		end)
		return m
	end

	function paintMap(m)
		local x0, y0, x1, y1 = walkBounds()
		local fx, fy = (x0 + x1) / 2, (y0 + y1) / 2
		m.Art.psZoom = 1
		local painted = UI.ZoneArt.Paint(m.Art, DEMO_MAP, fx, fy, 3) and true or false
		local cv = painted and m.Art.psCanvas
		if cv then
			m.Art.psZoom = max(1, MAP_H * WALKS_H / max(1, (y1 - y0) * cv[4] / 100))
			painted = UI.ZoneArt.Paint(m.Art, DEMO_MAP, fx, fy, 3) and true or false
			cv = painted and m.Art.psCanvas
			if cv then
				painted = UI.ZoneArt.Paint(m.Art, DEMO_MAP, fx + (CW * (0.5 - WALKS_X)) / cv[3] * 100, fy, 3) and true or false
				cv = painted and m.Art.psCanvas
			end
		end
		local sx, sy, ox, oy
		if cv then
			sx, sy, ox, oy = cv[3] / 100, cv[4] / 100, cv[1], cv[2]
		else
			local k = MAP_H * WALKS_H / (y1 - y0)
			sx, sy = k * 1.5, k
			ox, oy = CW * WALKS_X - fx * sx, MAP_H / 2 - fy * sy
		end
		m.psUnit = sx * 100 / LAYER_W
		m.psPts, m.psLen = {}, {}
		for _, s in ipairs(ROUTE_STYLES) do
			local w, pts, len = DEMO[s], {}, 0
			for i = 1, #w, 2 do
				local n = #pts
				pts[n + 1], pts[n + 2] = ox + w[i] * sx, oy + w[i + 1] * sy
				if n > 0 then len = len + sqrt((pts[n + 1] - pts[n - 1]) ^ 2 + (pts[n + 2] - pts[n]) ^ 2) end
			end
			pts = spaced(pts)
			len = 0
			for i = 3, #pts - 1, 2 do len = len + sqrt((pts[i] - pts[i - 2]) ^ 2 + (pts[i + 1] - pts[i - 1]) ^ 2) end
			m.psPts[s], m.psLen[s] = pts, len
		end
		local pts = m.psPts.balanced
		m.Start:ClearAllPoints()
		m.Start:SetPoint("CENTER", m.Draw, "TOPLEFT", pts[1], -pts[2])
		m.End:ClearAllPoints()
		m.End:SetPoint("CENTER", m.Draw, "TOPLEFT", pts[#pts - 1], -pts[#pts])
		m.psStyle, m.psGhost = routeStyle(), nil
		Anim.Stop(m, "value")
		m.Ghost:SetAlpha(GHOST_ALPHA)
		legs(m)
		drawRoads(m)
		drawTrail(m, 1)
		local C = ns.Compat
		m.Place:SetText(C and C.MapName and C.MapName(DEMO_MAP) or "Elwynn Forest")
		noteWalk(m)
	end

	function redrawRoute(m)
		if not (m and m.psPts) then return end
		local s = routeStyle()
		if s == m.psStyle then return end
		m.psGhost, m.psStyle = m.psStyle, s
		noteWalk(m)
		drawRoads(m)
		if Anim.Reduced() then
			m.Ghost:SetAlpha(GHOST_ALPHA)
			Anim.Stop(m, "value")
			drawTrail(m, 1)
			return
		end
		Anim.To(m.Ghost, "alpha", 1, GHOST_ALPHA, GHOST_FADE, "out")
		Anim.To(m, "value", 0, 1, REPLAY, "linear")
	end
end

PAGES[#PAGES + 1] = {
	key = "route",
	stop = function() return L["Pathing"] end,
	shown = function() return full end,
	build = function(P)
		compactHero(P.Hero, L["Pathing"],
			L["How the arrow walks you across terrain, and how routes draw on your maps."], true)
		local p = P.Body
		p.Map = routeMap(p)
		F.RouteMap = p.Map
		F.Styles = {}
		for i, st in ipairs(ROUTE_STYLES_UI) do
			F.Styles[i] = routeStyleCard(p, st)
		end
		buildLines(p)
	end,
	layout = function(P)
		local heroH = layoutCompactHero(P.Hero)
		local p = P.Body
		place(p.Map, 0, 0)
		paintMap(p.Map)
		local y = MAP_H + 12
		local gap = 10
		local n = #F.Styles
		local cw = floor((CW - gap * (n - 1)) / n)
		local pad = 10
		local maxH = 0
		for _, c in ipairs(F.Styles) do
			paintRouteStyleCard(c)
			c:SetWidth(cw)
			local textX = pad + 14 + 6
			c.Name:SetWidth(max(40, cw - textX - pad))
			c.Desc:SetWidth(max(40, cw - pad * 2))
			local headH = max(16, floor(c.Name:GetStringHeight() + 0.5))
			local chipH = c.psChip and (W.CHIP_H + 4) or 0
			local ch = pad + headH + chipH + 4 + floor(c.Desc:GetStringHeight() + 0.5) + pad
			maxH = max(maxH, ch)
		end
		for i, c in ipairs(F.Styles) do
			local textX = pad + 14 + 6
			place(c, (i - 1) * (cw + gap), y)
			c:SetHeight(maxH)
			local headH = max(16, floor(c.Name:GetStringHeight() + 0.5))
			c.Ring:ClearAllPoints()
			c.Ring:SetPoint("CENTER", c, "TOPLEFT", pad + 7, -(pad + headH / 2))
			c.Name:ClearAllPoints()
			c.Name:SetPoint("LEFT", c, "TOPLEFT", textX, -(pad + headH / 2))
			local dy = pad + headH + 4
			if c.psChip then
				c.psChip:ClearAllPoints()
				c.psChip:SetPoint("TOPLEFT", c, "TOPLEFT", pad, -dy)
				dy = dy + W.CHIP_H + 4
			end
			c.Desc:ClearAllPoints()
			c.Desc:SetPoint("TOPLEFT", c, "TOPLEFT", pad, -dy)
		end
		y = y + maxH + 14
		y = layLines(p, y)
		return heroH, y
	end,
	title = function(P) return P.Hero.Title:GetText() end,
}

-- Option and scheme cards (Look & layout page — ZERO left side-stripes) -------

local OPTION_GAP, OPTION_PER_ROW, OPTION_PAD = 10, 4, 10
local OPTION_TEXT_X = OPTION_PAD + 14 + 8

local function paintOption(c)
	local on = c.psGroup.spec.get() == c.psValue
	c.psSelected = on
	c.Fill:SetShown(on)
	c.Dot:SetShown(on)
	c.Sel:SetShown(on)
	local ar, ag, ab = Theme.Accent()
	if on then
		paintOutline(c, ar, ag, ab, 1)
		c.Ring:SetVertexColor(ar, ag, ab)
	else
		paintOutline(c, Theme.Wash("border"))
		c.Ring:SetVertexColor(Theme.Color("textMuted"))
	end
	c.Sel:SetVertexColor(ar, ag, ab, 1)
	W.Color(c.Name, on and "text" or "textDim")
	W.Color(c.Desc, on and "textDim" or "textMuted")
	if c.psBadge and rawget(c, "Chip") then
		W.SetChip(c.Chip, c.psBadge, on and "accent" or "textMuted")
	end
end

local function optionCard(g)
	local c = CreateFrame("Button", nil, g.parent)
	c.psGroup = g
	W.Fill(c, "panel", "BACKGROUND", -7)
	c.Fill = solid(c, "BACKGROUND", -6)
	c.Fill:SetAllPoints(c)
	W.Hover(c)
	outline(c)
	c.Ring = W.Tex(c, "ARTWORK", "skin-ring", nil, 0)
	c.Ring:SetSize(19, 19)
	c.Dot = W.Tex(c, "ARTWORK", "circle", "accent", 2)
	c.Dot:SetSize(7, 7)
	c.Dot:SetPoint("CENTER", c.Ring, "CENTER", 0, 0)
	c.Sel = solid(c, "OVERLAY", 2)
	c.Sel:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 0, 0)
	c.Sel:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", 0, 0)
	c.Sel:SetHeight(2)
	c.Chip = W.Chip(c)
	c.Chip:Hide()
	c.Name = W.Text(c, "label", "text")
	c.Name:SetJustifyH("LEFT")
	c.Name:SetJustifyV("TOP")
	c.Name:SetWordWrap(true)
	c.Desc = para(c, "note", "textMuted", 100, 2)
	c:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	c:SetScript("OnClick", ns.Hook("click Welcome optCard", function(self, button)
		local spec = self.psGroup.spec
		if button == "RightButton" then spec.set(nil) else spec.set(self.psValue) end
		for _, o in ipairs(self.psGroup.cards) do paintOption(o) end
	end))
	W.Painter(c, function(self)
		self.Fill:SetVertexColor(Theme.Wash("selected"))
		if self.psValue ~= nil then paintOption(self) end
	end)
	return c
end

local function optionGroup(p, spec)
	local g = { spec = spec, parent = p, cards = {} }
	g.Title = para(p, "label", "text", CW, 2)
	g.Title:SetText(spec.title)
	if spec.note then
		g.Note = para(p, "small", "textMuted", CW, 2)
		g.Note:SetText(spec.note)
	end
	F.Groups[#F.Groups + 1] = g
	return g
end

local function layGroup(g, y, shown, x0, width)
	x0 = x0 or 0
	width = width or CW
	local list = shown and g.spec.choices() or {}
	shown = shown and #list > 0
	g.Title:SetShown(shown)
	if g.Note then g.Note:SetShown(shown) end
	for i = shown and #list + 1 or 1, #g.cards do g.cards[i]:Hide() end
	if not shown then return y end
	g.Title:SetWidth(width)
	place(g.Title, x0, y)
	y = y + g.Title:GetStringHeight() + 4
	if g.Note then
		g.Note:SetWidth(width)
		place(g.Note, x0, y)
		y = y + g.Note:GetStringHeight() + 4
	end
	y = y + 4
	local perRow = g.spec.rows and 1 or min(OPTION_PER_ROW, #list)
	local cw = floor((width - OPTION_GAP * (perRow - 1)) / perRow)
	local textX = g.spec.rows and OPTION_TEXT_X or OPTION_PAD
	local gap = g.spec.rows and 6 or OPTION_GAP
	local rowTop, rowH = y, 0
	for i, ch in ipairs(list) do
		local c = g.cards[i] or optionCard(g)
		g.cards[i] = c
		c.psValue = ch.value
		c.psBadge = ch.badge
		c.Chip:SetShown(ch.badge ~= nil)
		if ch.badge then W.SetChip(c.Chip, ch.badge, "accent") end
		local chipW = ch.badge and (c.Chip:GetWidth() + 6) or 0
		c.Name:SetText(ch.name)
		local availW = max(40, cw - OPTION_TEXT_X - OPTION_PAD)
		local badgeBelow = ch.badge and (W.TextWidth(c.Name) + chipW > availW)
		c.Name:SetWidth(badgeBelow and availW or max(40, availW - chipW))
		c.Desc:SetText(ch.desc or "")
		c.Desc:SetWidth(max(40, cw - textX - OPTION_PAD))
		c.Desc:SetShown(ch.desc ~= nil)
		local nameH = c.Name:GetStringHeight()
		c.Name:ClearAllPoints()
		c.Name:SetPoint("TOPLEFT", c, "TOPLEFT", OPTION_TEXT_X, -OPTION_PAD)
		local afterNameY = OPTION_PAD + nameH
		if ch.badge then
			c.Chip:ClearAllPoints()
			if badgeBelow then
				c.Chip:SetPoint("TOPLEFT", c, "TOPLEFT", OPTION_TEXT_X, -(afterNameY + 4))
				afterNameY = afterNameY + 4 + W.CHIP_H
			else
				c.Chip:SetPoint("RIGHT", c, "TOPRIGHT", -OPTION_PAD, -(OPTION_PAD + nameH / 2))
			end
		end
		c.Ring:ClearAllPoints()
		local _, size = c.Name:GetFont()
		c.Desc:ClearAllPoints()
		c.Desc:SetPoint("TOPLEFT", c, "TOPLEFT", textX, -(afterNameY + 3))
		c.psH = afterNameY + (ch.desc and (3 + c.Desc:GetStringHeight()) or 0) + OPTION_PAD
		if g.spec.rows then
			c.Ring:SetPoint("CENTER", c, "LEFT", OPTION_PAD + 7, 0)
		else
			c.Ring:SetPoint("CENTER", c, "TOPLEFT", OPTION_PAD + 7, -(OPTION_PAD + min(nameH, (tonumber(size) or 12) * 1.2) / 2))
		end
		local col = (i - 1) % perRow
		if col == 0 and i > 1 then
			rowTop = rowTop + rowH + gap
			rowH = 0
		end
		place(c, x0 + col * (cw + gap), rowTop)
		c:SetWidth(cw)
		rowH = max(rowH, c.psH)
		c:Show()
		if col == perRow - 1 or i == #list then
			for k = i - col, i do g.cards[k]:SetHeight(rowH) end
		end
		paintOption(c)
	end
	return rowTop + rowH
end

-- Scheme mini-swatches --------------------------------------------------------

local function schemeColours(key)
	if key == "ellesmere" then
		if Theme.SchemeKey() == "ellesmere" then return Theme.Palette() end
		return Theme.SCHEMES.graphite
	end
	return Theme.SCHEMES[key] or Theme.SCHEMES.dusk
end

local function paintScheme(c)
	local pal = schemeColours(c.psValue)
	local function rgb(name) local v = pal[name]; return v[1], v[2], v[3] end
	c.Ground:SetVertexColor(rgb("bg"))
	c.Side:SetVertexColor(rgb("sidebar"))
	c.Sky:SetVertexColor(rgb("sky"))
	c.Line1:SetVertexColor(rgb("text"))
	c.Line2:SetVertexColor(rgb("textMuted"))
	local ar, ag, ab = Theme.Accent()
	c.Button:SetVertexColor(ar, ag, ab, 1)
	local on = Theme.SchemeKey() == c.psValue
	c.psSelected = on
	if on then paintOutline(c, ar, ag, ab, 1) else paintOutline(c, Theme.Wash("border")) end
	c.Sel:SetShown(on)
	c.Sel:SetVertexColor(ar, ag, ab, 1)
	W.Color(c.Name, on and "text" or "textDim")
end

local function schemeCard(p)
	local c = CreateFrame("Button", nil, p)
	W.Hover(c)
	outline(c)
	c.Side = solid(c, "BORDER", 0)
	c.Side:SetPoint("TOPLEFT", c, "TOPLEFT", 4, -4)
	c.Side:SetSize(18, 26)
	c.Ground = solid(c, "BORDER", 0)
	c.Ground:SetPoint("TOPLEFT", c.Side, "TOPRIGHT", 0, 0)
	c.Ground:SetPoint("TOPRIGHT", c, "TOPRIGHT", -4, -4)
	c.Ground:SetHeight(26)
	c.Sky = solid(c, "BORDER", 1)
	c.Sky:SetPoint("TOPLEFT", c.Ground, "TOPLEFT", 0, 0)
	c.Sky:SetPoint("TOPRIGHT", c.Ground, "TOPRIGHT", 0, 0)
	c.Sky:SetHeight(7)
	c.Line1 = solid(c, "ARTWORK", 0)
	c.Line1:SetSize(36, 2)
	c.Line1:SetPoint("TOPLEFT", c.Ground, "TOPLEFT", 6, -11)
	c.Line2 = solid(c, "ARTWORK", 0)
	c.Line2:SetPoint("TOPLEFT", c.Ground, "TOPLEFT", 6, -17)
	c.Line2:SetHeight(2)
	c.Button = solid(c, "ARTWORK", 0)
	c.Button:SetSize(14, 4)
	c.Button:SetPoint("BOTTOMRIGHT", c.Ground, "BOTTOMRIGHT", -4, 3)
	c.Name = W.Text(c, "small", "textDim")
	c.Sel = solid(c, "OVERLAY", 2)
	c.Sel:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 0, 0)
	c.Sel:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", 0, 0)
	c.Sel:SetHeight(2)
	c.Name:SetPoint("TOPLEFT", c.Side, "BOTTOMLEFT", 2, 0)
	c.Name:SetPoint("TOPRIGHT", c.Ground, "BOTTOMRIGHT", -2, 0)
	c.Name:SetHeight(19)
	c.Name:SetJustifyH("LEFT")
	c.Name:SetWordWrap(false)
	c:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	c:SetScript("OnClick", ns.Hook("click Welcome scheme", function(self, button)
		if button == "RightButton" then ns.Set("ui.scheme", nil) else ns.Set("ui.scheme", self.psValue) end
	end))
	return c
end

local function buildSchemes(p)
	F.Schemes = {}
	p.SchemeTitle = W.Text(p, "caption", "textMuted")
	p.SchemeTitle:SetJustifyH("LEFT")
	p.SchemeTitle:SetText(L["Colour scheme"])
end

local laySchemes
do
	local SCHEME_INNER_H, SCHEME_ROW_GAP = 26, 6
	function laySchemes(p, x0, y, w, shown, cols)
		p.SchemeTitle:SetShown(shown)
		local choices = shown and Theme.SchemeChoices() or {}
		local n = #choices
		for i = n + 1, #F.Schemes do F.Schemes[i]:Hide() end
		if n == 0 then return y end
		place(p.SchemeTitle, x0, y)
		y = y + p.SchemeTitle:GetStringHeight() + 5
		cols = min(cols, n)
		local gap = 8
		local cw = floor((w - gap * (cols - 1)) / cols)
		local ch_ = 4 + SCHEME_INNER_H + 19
		for i, ch in ipairs(choices) do
			local c = F.Schemes[i] or schemeCard(p)
			F.Schemes[i] = c
			c.psValue = ch.value
			c.Name:SetText(ch.text)
			W.FitText(c.Name, cw - 12)
			c:SetSize(cw, ch_)
			c.Side:SetHeight(SCHEME_INNER_H)
			c.Ground:SetHeight(SCHEME_INNER_H)
			c.Line1:SetWidth(min(44, floor((cw - 8 - 18) * 0.6)))
			c.Line2:SetWidth(floor((cw - 8 - 18) * 0.8))
			local col, row = (i - 1) % cols, floor((i - 1) / cols)
			place(c, x0 + col * (cw + gap), y + row * (ch_ + SCHEME_ROW_GAP))
			if not c.psPainted then
				c.psPainted = true
				W.Painter(c, paintScheme)
			else
				paintScheme(c)
			end
			c:Show()
		end
		return y + math.ceil(n / cols) * (ch_ + SCHEME_ROW_GAP) - SCHEME_ROW_GAP
	end
end

-- 5. Look & layout (Atlas Recommended vs Standard + Skins + Window style) -----

local loadLooks, previewLook, paintLookRow
do
	local PREVIEW_W, PREVIEW_ART_H = 262, 154
	local LOOK_SIDE_X = PREVIEW_W + 18
	local LOOK_COLS, LOOK_GAP, LOOK_THUMB_H, LOOK_NAME_H = 6, 8, 36, 18
	local LOOK_W = floor((CW - LOOK_GAP * (LOOK_COLS - 1)) / LOOK_COLS)
	local LOOK_H = 4 + LOOK_THUMB_H + LOOK_NAME_H
	local PACK_COLS = 5
	local PACK_W = floor((CW - LOOK_GAP * (PACK_COLS - 1)) / PACK_COLS)
	local PACK_H = 4 + 30 + 18

	local LOOK_LINES = {
		polestar = L["Polestar's own: a night sky, gold accents."],
		halo = L["No frame, a soft dark veil."],
		hearth = L["An inn by the fire: warm wood, ember light, parchment text."],
		forever = L["Forever's own art: bronze metal frames."],
		blizzard = L["The game's frames in their modern art."],
		classic = L["The original game's frames."],
	}

	local looksLoaded = false

	function loadLooks()
		if looksLoaded or inCombat() then return end
		looksLoaded = true
		if UI.LoadOptions then pcall(UI.LoadOptions) end
		if Theme.LoadInstalledSkins then pcall(Theme.LoadInstalledSkins) end
	end

	local function lookInUse()
		return Theme.SkinId and Theme.SkinId() or Theme.SkinKey()
	end

	local function atlasAvailable()
		if Theme.LayoutInfo and Theme.LayoutInfo("atlas") then return true end
		for _, lp in ipairs(Theme.LayoutPresets and Theme.LayoutPresets() or {}) do
			if lp.id == "atlas" then return true end
		end
		return false
	end

	function previewLook(p, id, force)
		if not (looksLoaded and p.Preview and id) or (not force and p.psPreviewed == id) then return end
		p.psPreviewed = id
		local info = Theme.SkinInfo and Theme.SkinInfo(id)
		p.PreviewName:SetText(info and info.name or id)
		p.PreviewLine:SetText(LOOK_LINES[id] or (info and known(info.desc)) or "")
		local drawn = false
		if Theme.DrawSkinCard and info then
			drawn = pcall(Theme.DrawSkinCard, p.Preview.Art, id)
		end
		p.Preview.Art:SetShown(drawn and true or false)
		p.Preview.Plain:SetShown(not drawn)
		p.Preview.Plain:SetText(info and info.name or id)
	end

	local LOOK_GRACE = 0.15
	local function lookEntered(p, id)
		p.psBackAt = nil
		previewLook(p, id)
	end
	local function lookLeft(p)
		p.psBackAt = GetTime() + LOOK_GRACE
		if p.psBackWaiting then return end
		p.psBackWaiting = true
		if not p.psBack then
			p.psBack = function()
				p.psBackWaiting = nil
				local at = p.psBackAt
				if not at then return end
				local left = at - GetTime()
				if left > 0.001 then
					p.psBackWaiting = true
					C_Timer.After(left, p.psBack)
					return
				end
				p.psBackAt = nil
				if p:IsVisible() then previewLook(p, lookInUse()) end
			end
		end
		C_Timer.After(LOOK_GRACE, p.psBack)
	end

	function paintLookRow(r)
		local on = lookInUse() == r.psLook
		r.psSelected = on
		r.Sel:SetShown(on)
		if on then
			local ar, ag, ab = Theme.Accent()
			paintOutline(r, ar, ag, ab, 1)
		else
			paintOutline(r, Theme.Wash("border"))
		end
		W.Color(r.Name, on and "text" or "textDim")
	end

	local function lookRow(p, w, h, thumbH)
		local r = CreateFrame("Button", nil, p)
		r:SetSize(w, h)
		W.Fill(r, "panel", "BACKGROUND", -6)
		W.Hover(r)
		outline(r)
		r.Art = CreateFrame("Frame", nil, r)
		r.Art:SetPoint("TOPLEFT", r, "TOPLEFT", 4, -4)
		r.Art:SetSize(w - 8, thumbH)
		if r.Art.SetClipsChildren then r.Art:SetClipsChildren(true) end
		r.Name = W.Text(r, "small", "textDim")
		r.Name:SetPoint("TOPLEFT", r.Art, "BOTTOMLEFT", 2, 0)
		r.Name:SetPoint("TOPRIGHT", r.Art, "BOTTOMRIGHT", -2, 0)
		r.Name:SetHeight(LOOK_NAME_H)
		r.Name:SetJustifyH("LEFT")
		r.Name:SetWordWrap(false)
		r.Sel = solid(r, "OVERLAY", 2)
		r.Sel:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 0, 0)
		r.Sel:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", 0, 0)
		r.Sel:SetHeight(2)
		W.Color(r.Sel, "accent")
		r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		r:SetScript("OnClick", ns.Hook("click Welcome skinCard", function(self, button)
			if button == "RightButton" then ns.Set("ui.skin", nil) else ns.Set("ui.skin", self.psLook) end
			previewLook(p, lookInUse(), true)
		end))
		r:HookScript("OnEnter", function(self) lookEntered(p, self.psLook) end)
		r:HookScript("OnLeave", function() lookLeft(p) end)
		W.Painter(r, function(self) if self.psLook then paintLookRow(self) end end)
		return r
	end

	local function gamepadShown()
		local G = ns.Gamepad
		return G ~= nil and G.IsActive ~= nil and G.IsActive() and ns.GetDefault("gamepad.glyphs") ~= nil
	end

	PAGES[#PAGES + 1] = {
		key = "look",
		stop = function() return L["Look & layout"] end,
		shown = function() return full end,
		build = function(P)
			compactHero(P.Hero, L["Look & layout"],
				L["Choose your guide window layout, look and style. Every change previews live."], true)
			local p = P.Body
			F.LookPage = p
			F.Skins = {}
			F.PackSkins = {}
			-- Live Guide Window preview (follows BOTH ui.style AND ui.layout!)
			p.Preview = CreateFrame("Frame", nil, p)
			p.Preview:SetSize(PREVIEW_W, PREVIEW_ART_H)
			outline(p.Preview)
			p.Preview.Ground = solid(p.Preview, "BACKGROUND", -7)
			p.Preview.Ground:SetAllPoints(p.Preview)
			p.Preview.Art = CreateFrame("Frame", nil, p.Preview)
			p.Preview.Art:SetPoint("TOPLEFT", p.Preview, "TOPLEFT", 1, -1)
			p.Preview.Art:SetSize(PREVIEW_W - 2, PREVIEW_ART_H - 2)
			p.Preview.Art.psFollowStyle = true
			p.Preview.Art.psFollowLayout = true
			if p.Preview.Art.SetClipsChildren then p.Preview.Art:SetClipsChildren(true) end
			p.Preview.Plain = W.Text(p.Preview, "title", "textDim")
			p.Preview.Plain:SetPoint("CENTER", p.Preview, "CENTER", 0, 0)
			W.Painter(p.Preview, function(self)
				paintOutline(self, Theme.Wash("border"))
				local r, g, b = Theme.Color("scrim")
				self.Ground:SetVertexColor(r, g, b, 1)
			end)
			p.PreviewName = W.Text(p, "display", "text")
			p.PreviewName:SetJustifyH("LEFT")
			p.PreviewName:SetWordWrap(false)
			p.PreviewLine = para(p, "note", "textDim", CW - LOOK_SIDE_X, 2)
			p.PreviewHint = para(p, "small", "textMuted", CW - LOOK_SIDE_X, 2)
			p.PreviewHint:SetText(L["Point at any skin to preview it; click to wear it."])
			-- Layout selector featured prominently right beside the live preview!
			F.LayoutPick = optionGroup(p, {
				title = L["Guide window layout"],
				get = function() return Theme.LayoutId and Theme.LayoutId() or "" end,
				set = function(v)
					if not Theme.SetLayout then return end
					pcall(Theme.SetLayout, (v ~= nil and v ~= "") and v or nil)
					if F.LookPage and looksLoaded then previewLook(F.LookPage, lookInUse(), true) end
				end,
				choices = function()
					if not atlasAvailable() then return {} end
					local out = {
						{ value = "atlas", name = "Atlas", badge = L["Recommended"] },
						{ value = "", name = L["Standard"] },
					}
					for _, lp in ipairs(Theme.LayoutPresets and Theme.LayoutPresets() or {}) do
						if lp.id ~= "atlas" then
							out[#out + 1] = { value = lp.id, name = lp.label }
						end
					end
					return out
				end,
			})
			buildSchemes(p)

			p.BuiltTitle = W.Text(p, "caption", "textMuted")
			p.BuiltTitle:SetText(L["Skins"])
			p.PackTitle = W.Text(p, "caption", "textMuted")
			p.PackTitle:SetText(L["Skin pack looks"])

			F.WindowStyle = optionGroup(p, {
				title = L["Window style"],
				get = function() return oneOf("ui.style", { "standard", "transparent" }, "standard") end,
				set = function(v)
					ns.Set("ui.style", v or "standard")
					if F.LookPage and looksLoaded then previewLook(F.LookPage, lookInUse(), true) end
				end,
				choices = function()
					return {
						{ value = "standard", name = L["Standard"], desc = L["Framed guide window with full background."] },
						{ value = "transparent", name = L["Transparent"], desc = L["Clear over the world; controls appear on hover."] },
					}
				end,
			})
			F.Glyphs = optionGroup(p, {
				title = L["Button names"],
				note = L["Names and shapes shown for your gamepad's buttons."],
				get = function() return oneOf("gamepad.glyphs", { "auto", "xbox", "playstation" }, "auto") end,
				set = function(v) ns.Set("gamepad.glyphs", v) end,
				choices = function()
					return {
						{ value = "auto", name = L["Automatic"] },
						{ value = "xbox", name = L["Xbox (A, B, X, Y)"] },
						{ value = "playstation", name = L["PlayStation (shapes)"] },
					}
				end,
			})
		end,
		layout = function(P)
			local heroH = layoutCompactHero(P.Hero)
			local p = P.Body
			local sideW = CW - LOOK_SIDE_X
			place(p.Preview, 0, 0)
			p.PreviewName:SetWidth(sideW)
			if looksLoaded then previewLook(p, lookInUse(), true) end
			local sy = 2
			place(p.PreviewName, LOOK_SIDE_X, sy)
			sy = sy + p.PreviewName:GetStringHeight() + 3
			place(p.PreviewLine, LOOK_SIDE_X, sy)
			sy = sy + p.PreviewLine:GetStringHeight() + 10
			-- Featured Layout choice (Atlas [Recommended] vs Standard) right up top!
			local hasLayout = atlasAvailable()
			if hasLayout then
				sy = layGroup(F.LayoutPick, sy, true, LOOK_SIDE_X, sideW) + 10
			else
				layGroup(F.LayoutPick, sy, false, LOOK_SIDE_X, sideW)
			end
			-- Colour schemes for Polestar house skin right below layout.
			local isHouse = Theme.SkinKey() == "polestar" and not (Theme.SkinScheme and Theme.SkinScheme()) and not Theme.SkinToken("bg")
			p.PreviewHint:SetShown(not isHouse)
			place(p.PreviewHint, LOOK_SIDE_X, sy)
			sy = isHouse and laySchemes(p, LOOK_SIDE_X, sy, sideW, true, 3) or laySchemes(p, LOOK_SIDE_X, sy, sideW, false, 3) + p.PreviewHint:GetStringHeight()

			local y = max(PREVIEW_ART_H, sy) + 14
			-- Built-in 6 skins + skin pack looks when loaded.
			local choices = looksLoaded and Theme.SkinChoices() or {}
			local builtins, pack = {}, {}
			for _, ch in ipairs(choices) do
				if ch.addon then pack[#pack + 1] = ch else builtins[#builtins + 1] = ch end
			end
			local top = y
			p.BuiltTitle:SetShown(#builtins > 0)
			if #builtins > 0 then
				place(p.BuiltTitle, 0, y)
				y = y + 16
				for k, ch in ipairs(builtins) do
					local r = F.Skins[k] or lookRow(p, LOOK_W, LOOK_H, LOOK_THUMB_H)
					F.Skins[k] = r
					r.psLook = ch.value
					r.Name:SetText(ch.text)
					W.FitText(r.Name, LOOK_W - 10)
					local col, row = (k - 1) % LOOK_COLS, floor((k - 1) / LOOK_COLS)
					place(r, col * (LOOK_W + LOOK_GAP), y + row * (LOOK_H + LOOK_GAP))
					if Theme.DrawSkinCard and r.psDrawn ~= ch.value then
						r.psDrawn = ch.value
						pcall(Theme.DrawSkinCard, r.Art, ch.value, nil, true)
					end
					r:Show()
					paintLookRow(r)
				end
				y = y + math.ceil(#builtins / LOOK_COLS) * (LOOK_H + LOOK_GAP) - LOOK_GAP + 8
			end
			for k = #builtins + 1, #F.Skins do F.Skins[k]:Hide() end
			y = max(y, top + LOOK_H + 24)

			p.PackTitle:SetShown(#pack > 0)
			if #pack > 0 then
				place(p.PackTitle, 0, y)
				y = y + 16
				for k, ch in ipairs(pack) do
					local r = F.PackSkins[k] or lookRow(p, PACK_W, PACK_H, 30)
					F.PackSkins[k] = r
					r.psLook = ch.value
					r.Name:SetText(ch.text)
					W.FitText(r.Name, PACK_W - 10)
					local col, row = (k - 1) % PACK_COLS, floor((k - 1) / PACK_COLS)
					place(r, col * (PACK_W + LOOK_GAP), y + row * (PACK_H + LOOK_GAP))
					if Theme.DrawSkinCard and r.psDrawn ~= ch.value then
						r.psDrawn = ch.value
						pcall(Theme.DrawSkinCard, r.Art, ch.value, nil, true)
					end
					r:Show()
					paintLookRow(r)
				end
				y = y + math.ceil(#pack / PACK_COLS) * (PACK_H + LOOK_GAP) - LOOK_GAP + 8
			end
			for k = #pack + 1, #F.PackSkins do F.PackSkins[k]:Hide() end

			y = layGroup(F.WindowStyle, y + 4, true)
			if gamepadShown() then
				y = layGroup(F.Glyphs, y + 12, true)
			else
				layGroup(F.Glyphs, y, false)
			end
			return heroH, y
		end,
		title = function(P) return P.Hero.Title:GetText() end,
	}
end

-- 6. Start / Welcome back (New Alt) -------------------------------------------

local function startingGuide()
	local G, E = ns.Guides, ns.Engine
	local id = E and E.StartingGuide and E.StartingGuide() or (G and G.Suggest and G.Suggest())
	local open = id and E and E.GetGuide and E.GetGuide()
	return id, type(open) == "table" and open.id == id
end

local function startSuggested()
	local E = ns.Engine
	if isFreeStyle() then
		close()
		if ns.Free and ns.Free.Toggle then ns.Free.Toggle() end
		ns.Fire("SHOW_FRAME")
		return
	end
	local id = startingGuide()
	close()
	if id and E and E.StartGuide then
		E.StartGuide()
	elseif id and E and E.OpenTab then
		E.OpenTab(id)
	elseif id and E and E.SetGuide then
		E.SetGuide(id)
	else
		UI.ShowPicker()
		return
	end
	ns.Fire("SHOW_FRAME")
end

local NOTE_X = 18 + 10

local function noteRow(p, glyph, color, heading)
	local n = {}
	n.Rule = W.Divider(p)
	n.Glyph = W.Tex(p, "ARTWORK", glyph, color)
	n.Glyph:SetSize(14, 14)
	n.Head = W.Text(p, "heading", "text")
	n.Head:SetText(heading)
	n.Text = para(p, "note", "textMuted", CW - NOTE_X, 3)
	return n
end

local function layNote(p, n, y, shown)
	for _, k in ipairs({ "Rule", "Glyph", "Head", "Text", "Link" }) do
		if n[k] then n[k]:SetShown(shown) end
	end
	if not shown then return y end
	n.Rule:ClearAllPoints()
	n.Rule:SetPoint("TOPLEFT", p, "TOPLEFT", 0, -y)
	n.Rule:SetPoint("TOPRIGHT", p, "TOPRIGHT", 0, -y)
	local top = y + 10
	place(n.Glyph, 0, top + 2)
	place(n.Head, NOTE_X, top)
	local linkW = n.Link and (n.Link:GetWidth() + 16) or 0
	n.Text:SetWidth(CW - NOTE_X - linkW)
	place(n.Text, NOTE_X, top + n.Head:GetStringHeight() + 3)
	if n.Link then
		n.Link:ClearAllPoints()
		n.Link:SetPoint("TOPRIGHT", p, "TOPRIGHT", 0, -(top - 2))
	end
	return top + n.Head:GetStringHeight() + 3 + n.Text:GetStringHeight() + 10
end

local SUM_H = 26

local function sumRow(p, label, page, value)
	local r = CreateFrame("Frame", nil, p)
	r:SetSize(CW, SUM_H)
	r.psRead = value
	r.Rule = W.Divider(r)
	r.Rule:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 0, 0)
	r.Rule:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", 0, 0)
	r.Label = W.Text(r, "body", "textDim")
	r.Label:SetPoint("LEFT", r, "LEFT", 0, 0)
	r.Label:SetText(label)
	r.Value = W.Text(r, "body", "text")
	r.Value:SetJustifyH("LEFT")
	r.Value:SetWordWrap(false)
	r.Change = W.Link(r, L["Change"], function()
		full = true
		jump(page)
	end)
	r.Change.psTip = nil
	r.Change:SetPoint("RIGHT", r, "RIGHT", 0, 0)
	return r
end

local function lookName()
	local id = Theme.SkinId and Theme.SkinId() or Theme.SkinKey()
	local info = Theme.SkinInfo and Theme.SkinInfo(id)
	return info and known(info.name) or id
end

local function layoutName()
	local lid = Theme.LayoutId and Theme.LayoutId()
	if lid == "atlas" then return "Atlas" end
	if lid then
		local info = Theme.LayoutInfo and Theme.LayoutInfo(lid)
		return info and known(info.name) or lid
	end
	return L["Standard"]
end

local function isTransparent()
	return ns.Get("ui.style") == "transparent"
end

local function lineStyleLabel()
	local s = ns.Get("nav.lineStyle")
	if s == "dots" then return L["Dots"] end
	if s == "sparkle" then return L["Sparkles"] end
	return L["Line"]
end

local function lookSummary()
	local parts = {}
	if Theme.LayoutId and Theme.LayoutId() then
		parts[#parts + 1] = layoutName()
	end
	parts[#parts + 1] = lookName()
	if isTransparent() then
		parts[#parts + 1] = L["Transparent"]
	elseif #parts == 1 then
		parts[#parts + 1] = L["Standard"]
	end
	return table.concat(parts, " \194\183 ")
end

local function pathingSummary()
	return routeStyleName() .. " \194\183 " .. lineStyleLabel()
end

-- Synced-setup pills shown on Welcome back (clean horizontal pills, NO left side-stripe!)
local function welcomeBackPills()
	local out = { modeName() }
	if not isLite() then out[#out + 1] = styleName(styleNow()) end
	out[#out + 1] = routeStyleName()
	local look = (Theme.LayoutId and Theme.LayoutId()) and (layoutName() .. " \194\183 " .. lookName()) or lookName()
	out[#out + 1] = look
	if isTransparent() then out[#out + 1] = L["Transparent"] end
	return out
end

local function makePillBadge(parent)
	local b = CreateFrame("Frame", nil, parent)
	b:SetHeight(24)
	b.Bg = solid(b, "BACKGROUND", -6)
	b.Bg:SetAllPoints(b)
	outline(b)
	b.Dot = W.Tex(b, "ARTWORK", "circle", "accent", 1)
	b.Dot:SetSize(5, 5)
	b.Dot:SetPoint("LEFT", b, "LEFT", 9, 0)
	b.Text = W.Text(b, "small", "text")
	b.Text:SetPoint("LEFT", b.Dot, "RIGHT", 6, 0)
	b.Text:SetWordWrap(false)
	W.Painter(b, function(self)
		local pr, pg, pb = Theme.Color("panel")
		self.Bg:SetVertexColor(pr, pg, pb, 0.95)
		paintOutline(self, Theme.Wash("border"))
		W.Color(self.Dot, "accent")
		W.Color(self.Text, "text")
	end)
	return b
end

PAGES[#PAGES + 1] = {
	key = "finish",
	stop = function() return full and L["Start"] or L["Welcome back"] end,
	build = function(P)
		local h = P.Hero
		h:SetHeight(START_H)
		h.Art = UI.ZoneArt.Create(h, INNER, START_H, "bg")
		h.Art.psZoom = 1.25
		h.Art:SetPoint("TOPLEFT", h, "TOPLEFT", 0, 0)
		h.Art.Band:ClearAllPoints()
		h.Art.Band:SetPoint("TOPLEFT", h.Art, "TOPLEFT", 0, 0)
		h.Art.Band:SetPoint("TOPRIGHT", h.Art, "TOPRIGHT", 0, 0)
		h.Art.Band:SetHeight(BAND_H)
		h.Art.Rule:Hide()
		h.Corner = W.Tex(h.Art.Over, "BACKGROUND", "glow", nil, 1)
		h.Corner:SetSize(INNER * 1.4, START_H * 1.8)
		h.Corner:SetPoint("CENTER", h.Art.Over, "BOTTOMLEFT", 0, 0)
		W.Painter(h.Corner, function(t)
			local r, g, b = Theme.Color("scrim")
			t:SetVertexColor(r, g, b, 0.8)
		end)
		h.Sky = CreateFrame("Frame", nil, h)
		h.Sky:SetAllPoints(h)
		h.Sky:SetFrameLevel(h.Art.Over:GetFrameLevel() + 1)
		h.SkyGround = night(h, h.Sky, START_H, { haze = 0.8, band = 0, bottom = "bg" })
		h.SkyGround.Band:Hide()
		dipper(h.Sky, INNER - 200, 50, 0.62, -8)
		emblem(h.Sky, 38, SIDE_X, SIDE_Y, 114, 42)
		h.Text = CreateFrame("Frame", nil, h)
		h.Text:SetAllPoints(h)
		h.Text:SetFrameLevel(h.Sky:GetFrameLevel() + 1)
		h.Title = para(h.Text, "hero", "text", CW, 2)
		h.Chip = W.Chip(h.Text)
		h.For = W.Text(h.Text, "body", "textDim")
		h.For:SetWordWrap(true)
		h.For:SetJustifyH("LEFT")

		local p = P.Body
		p.Pitch = para(p, "body", "textDim", CW, 4)
		p.Glyph = W.Tex(p, "ARTWORK", "check", "success")
		p.Glyph:SetSize(16, 16)
		p.Head = para(p, "title", "text", CW, 3)
		p.Back = para(p, "note", "textDim", CW, 3)
		p.Back:SetText(L["Your account setup carries over automatically."])

		-- Horizontal synced-setup pill badges for Welcome back (NO side-stripe, NO dead void!)
		p.PillRow = CreateFrame("Frame", nil, p)
		p.PillRow:SetWidth(CW)
		p.Pills = {}

		-- Per-character Class Spec picker (shown on BOTH Full Start and Welcome back when class has specs & Gear Advice is on)
		p.SpecRule = W.Divider(p)
		F.GearSpec = segControl(p, {
			label = L["Gear spec"],
			labelFn = function()
				local info = playerInfo()
				local cls = known(UI.ClassName(info.class))
				if not full and cls then
					return (L["Gear spec for this %s"]):format(cls)
				end
				return L["Gear spec"]
			end,
			hint = function()
				return L["Used to score quest rewards and upgrades for this character."]
			end,
			stacked = true,
			get = function()
				local class = gearClass()
				return class and (ns.Get("gear.spec." .. class) or "auto") or "auto"
			end,
			set = function(v)
				local class = gearClass()
				if class then ns.Set("gear.spec." .. class, v) end
			end,
			choices = gearChoices,
		})

		p.Rows = {
			sumRow(p, L["Setup"], "welcome", modeName),
			sumRow(p, L["How you level"], "playstyle", function() return not isLite() and styleName(styleNow()) or nil end),
			sumRow(p, L["Helpers"], "helpers", function()
				if isLite() or not helpersShown() then return nil end
				local on, n = helpersCount()
				local base = (L["%d of %d on"]):format(on, n)
				if targetModeShown() then
					return base .. " \194\183 " .. targetModeLabel(targetModeGet())
				end
				return base
			end),
			sumRow(p, L["Pathing"], "route", pathingSummary),
			sumRow(p, L["Look & layout"], "look", lookSummary),
		}

		p.Later = para(p, "note", "textMuted", CW, 3)
		F.Settings = W.Link(p, L["Settings"], function()
			close()
			UI.ShowOptions()
		end)
		F.Settings.psTip = nil
		F.Discord = W.Link(p, L["Join us on Discord"], function() UI.ShowDiscord() end)
		F.Discord.psTip = nil
		F.Browse = W.Link(p, L["Community guides"], function()
			close()
			UI.ShowPicker()
		end)
		F.Browse.psTip = nil
		p.Links = { F.Settings, F.Discord, F.Browse }
		p.Beta = noteRow(p, "flag", "warning", L["Our routes are still in beta"])
		p.Beta.Chip = W.Chip(p)
		p.Beta.Chip:SetPoint("LEFT", p.Beta.Head, "RIGHT", 8, 0)
	end,
	layout = function(P)
		local h, p = P.Hero, P.Body
		local id, g = suggested()
		local painted = false
		if g then
			local fx, fy
			local E = ns.Engine
			if E and E.GuideFocus then fx, fy = E.GuideFocus(id) end
			painted = UI.ZoneArt.Paint(h.Art, g.zone, fx, fy, 1) and true or false
		else
			UI.ZoneArt.Paint(h.Art, nil, nil, nil, 1)
		end
		h.psPainted = painted
		h.Sky:SetShown(not painted)
		h.Corner:SetShown(painted)
		h.Title:SetWidth(painted and CW or CW - 120)
		h.Title:SetText(g and g.title or L["Choose your first guide"])
		local lv = g and UI.GuideLevels(g)
		local chipW = 0
		if lv then
			chipW = W.SetChip(h.Chip, L["Levels"] .. " " .. lv, "accent") + 10
		else
			h.Chip:Hide()
		end
		h.For:SetText(g and forWhom(g) or L["Polestar has no guide to suggest for where you are."])
		h.For:SetWidth(min(W.TextWidth(h.For) + 1, CW - chipW))
		local factY = START_H - 12 - W.CHIP_H
		h.Chip:ClearAllPoints()
		h.Chip:SetPoint("TOPLEFT", h.Text, "TOPLEFT", EDGE, -factY)
		h.For:ClearAllPoints()
		h.For:SetPoint("LEFT", h.Text, "TOPLEFT", EDGE + chipW, -(factY + W.CHIP_H / 2))
		local lift = max(0, (h.For:GetStringHeight() - W.CHIP_H) / 2)
		h.Title:ClearAllPoints()
		h.Title:SetPoint("TOPLEFT", h.Text, "TOPLEFT", EDGE, -(factY - lift - 8 - h.Title:GetStringHeight()))

		local y = 6
		local pitch = g and known(g.pitch)
		p.Pitch:SetShown(pitch ~= nil)
		if pitch then
			p.Pitch:SetText(pitch)
			place(p.Pitch, 0, y)
			y = y + p.Pitch:GetStringHeight() + 12
		end

		local name = known(playerInfo().name)
		local back = not full
		p.Glyph:SetShown(not back)
		p.Head:SetWidth(back and CW or CW - 24)
		if back then
			p.Head:SetText(name and (L["Welcome back, %s"]):format(name) or L["Welcome back"])
		else
			p.Head:SetText(L["You're all set"])
		end
		place(p.Glyph, 0, y + 2)
		place(p.Head, back and 0 or 24, y)
		y = y + p.Head:GetStringHeight() + 4
		p.Back:SetShown(back)
		if back then
			place(p.Back, 0, y)
			y = y + p.Back:GetStringHeight() + 12
		else
			y = y + 4
		end

		-- Welcome back: horizontal synced-setup pills + per-character Class Spec picker.
		p.PillRow:SetShown(back)
		if back then
			for _, r in ipairs(p.Rows) do r:Hide() end
			local labels = welcomeBackPills()
			local px, py, pillH, gap = 0, 0, 24, 8
			for i, txt in ipairs(labels) do
				local b = p.Pills[i] or makePillBadge(p.PillRow)
				p.Pills[i] = b
				b.Text:SetText(txt)
				local bw = floor(9 + 5 + 6 + W.TextWidth(b.Text) + 10 + 0.5)
				if px > 0 and px + bw > CW then
					px = 0
					py = py + pillH + 6
				end
				b:SetSize(bw, pillH)
				b:ClearAllPoints()
				b:SetPoint("TOPLEFT", p.PillRow, "TOPLEFT", px, -py)
				b:Show()
				px = px + bw + gap
			end
			for i = #labels + 1, #p.Pills do p.Pills[i]:Hide() end
			local pillsH = py + pillH
			p.PillRow:SetHeight(pillsH)
			place(p.PillRow, 0, y)
			y = y + pillsH + 14

			local showSpec = gearSpecShown()
			p.SpecRule:SetShown(showSpec)
			if showSpec then
				p.SpecRule:ClearAllPoints()
				p.SpecRule:SetPoint("TOPLEFT", p, "TOPLEFT", 0, -y)
				p.SpecRule:SetPoint("TOPRIGHT", p, "TOPRIGHT", 0, -y)
				y = y + 14
				y = laySeg(F.GearSpec, y, true) + 4
			else
				laySeg(F.GearSpec, y, false)
			end
		else
			-- Full / Lite Start: compact summary rows, then Class Spec (when Full + Gear on).
			local labelW = 0
			for _, r in ipairs(p.Rows) do labelW = max(labelW, W.TextWidth(r.Label)) end
			for _, r in ipairs(p.Rows) do
				local v = r.psRead()
				r:SetShown(v ~= nil)
				if v then
					r.Value:SetText(v)
					r.Value:ClearAllPoints()
					r.Value:SetPoint("LEFT", r, "LEFT", labelW + 24, 0)
					r.Value:SetWidth(max(40, CW - labelW - 24 - r.Change:GetWidth() - 16))
					place(r, 0, y)
					y = y + SUM_H
				end
			end
			local showSpec = gearSpecShown()
			p.SpecRule:SetShown(false)
			if showSpec then
				y = y + 12
				y = laySeg(F.GearSpec, y, true) + 12
			else
				laySeg(F.GearSpec, y, false)
				y = y + 12
			end
		end

		local beta = ns.routesBeta and true or false
		p.Beta.Text:SetText((L["Played to the end in tests, but not yet by players. If a step is wrong, press %s in the guide window and tell us on Discord."]):format(cmd(L["Skip"])))
		y = layNote(p, p.Beta, y, beta)
		if beta then W.SetChip(p.Beta.Chip, ns.Upper(L["Beta"]), "warning") else p.Beta.Chip:Hide() end

		p.Later:SetShown(not back)
		for _, link in ipairs(p.Links) do link:SetShown(not back) end
		if not back then
			local later = (L["Every choice here is in Settings, and its search finds any setting by name. Install opens again from there, or with %s."]):format(cmd("/polestar install"))
			if isLite() then
				later = later .. " " .. (L["Polestar Lite is active. Switch to Full Polestar anytime in Settings or with %s."]):format(cmd("/polestar full"))
			end
			p.Later:SetText(later)
			place(p.Later, 0, y)
			y = y + p.Later:GetStringHeight() + 8
			local x, linkH = 0, 0
			for _, link in ipairs(p.Links) do
				link:ClearAllPoints()
				link:SetPoint("TOPLEFT", p, "TOPLEFT", x, -y)
				x = x + link:GetWidth() + 20
				linkH = max(linkH, link:GetHeight())
			end
			y = y + linkH
		end

		local free = isFreeStyle()
		local _, open = startingGuide()
		if free then open = ns.Free and ns.Free.IsOn and ns.Free.IsOn() or false end
		local startText
		if free then
			startText = L["Start Free Mode"]
		elseif g then
			startText = L["Start playing"]
		else
			startText = L["Choose a guide"]
		end
		setChevronText(F.Start, startText)
		F.Start.psOpen = open
		return START_H, y
	end,
	title = function(P) return P.Hero.Title:GetText() end,
}

function pageList()
	local out = {}
	for _, pg in ipairs(PAGES) do
		if not pg.shown or pg.shown() then out[#out + 1] = pg end
	end
	return out
end

---------------------------------------------------------------------------
-- The window
---------------------------------------------------------------------------

local function settle(P)
	Anim.Anchor(P.Hero, "TOPLEFT", P, "TOPLEFT", 0, 0)
	Anim.To(P.Hero, "alpha", 0, 1, Anim.BASE, "out")
	Anim.To(P.Hero, "offset", -8, 0, Anim.BASE, "out")
end

function go(delta)
	local list = pageList()
	local at = 1
	for i, pg in ipairs(list) do if pg.key == current then at = i end end
	local to = at + delta
	if to > #list then return close() end
	if to < 1 then to = 1 end
	if list[to].key == current then return end
	local from = current
	current = list[to].key
	render(from)
end

function jump(key)
	if key == current then return end
	local from = current
	current = key
	render(from)
end

local DOT, DOT_ON, DOT_GAP = 4, 16, 6

local function keyName(key)
	local text = GetBindingText and GetBindingText(key)
	return type(text) == "string" and text ~= "" and text or key
end

local function primary()
	if F.Next:IsShown() then
		go(1)
	elseif F.Start:IsShown() then
		startSuggested()
	elseif F.Finish:IsShown() then
		close()
	end
end

local function onKey(self, key)
	if inCombat() then return end
	local pk = F.Picks[current]
	local card = pk and key:match("^%d$") and pk.cards[tonumber(key)] or nil
	local routeCard = (current == "route") and key:match("^[123]$") and F.Styles and F.Styles[tonumber(key)] or nil
	local mine = key == "BACKSPACE" or card ~= nil or routeCard ~= nil
		or (key == "ENTER" and (F.Next:IsShown() or F.Start:IsShown() or F.Finish:IsShown()))
	if self.SetPropagateKeyboardInput then self:SetPropagateKeyboardInput(not mine) end
	if not mine then return end
	if key == "BACKSPACE" then
		go(-1)
	elseif card then
		pick(card)
	elseif routeCard then
		routeCard:Click("LeftButton")
	else
		primary()
	end
end

local function drag(frame)
	ns.DragWindow(frame, F)
end

local function build()
	F = CreateFrame("Frame", "PolestarWelcome", ns.UIParent)
	F.Groups = {}
	F.Segs = {}
	F.Picks = {}
	F:SetFrameStrata("DIALOG")
	F:SetToplevel(true)
	F:SetClampedToScreen(true)
	F:EnableMouse(true)
	F:SetMovable(true)
	F:SetWidth(WIDTH)
	F.psBgAlpha = 1
	F:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
	F:Hide()
	F.psTitle = L["Polestar Install"]
	Theme.Skin(F, "window")
	drag(F)

	local top = CreateFrame("Frame", nil, F)
	top:SetPoint("TOPLEFT", F, "TOPLEFT", 0, 0)
	top:SetPoint("TOPRIGHT", F, "TOPRIGHT", 0, 0)
	top:SetHeight(52)
	top:SetFrameLevel(F:GetFrameLevel() + 40)
	F.Close = W.IconButton(top, "close", 28, L["Close"], close, 12)
	F.Close:SetPoint("TOPRIGHT", F, "TOPRIGHT", -12, -12)
	F.CloseScrim = W.Pill(top, 28, 28)
	F.CloseScrim:SetPoint("CENTER", F.Close, "CENTER", 0, 0)
	W.Painter(F.CloseScrim, function(s) local r, g, b = Theme.Color("scrim"); s:SetColor(r, g, b, 0.6) end)
	F.CloseScrim:SetFrameLevel(top:GetFrameLevel())
	F.Close:SetFrameLevel(top:GetFrameLevel() + 2)
	F.PlaceScrim = function()
		local finish = current == "finish" and F.pages and F.pages.finish
		F.CloseScrim:SetShown(finish and finish.Hero.psPainted and F.Close:IsShown() or false)
	end
	F.CloseScrim:Hide()
	F.Close:HookScript("OnShow", F.PlaceScrim)
	F.Close:HookScript("OnHide", F.PlaceScrim)
	W.FrameClose(F, F.Close)

	-- Footer: quiet Use defaults on Step 1 (Back on Steps 2+, quiet Change setup on Welcome back),
	-- stop name + dots centred, clear primary Continue > (or Start playing > / Finish) on right.
	local foot = CreateFrame("Frame", nil, F)
	foot:SetPoint("BOTTOMLEFT", F, "BOTTOMLEFT", 1, 1)
	foot:SetPoint("BOTTOMRIGHT", F, "BOTTOMRIGHT", -1, 1)
	foot:SetHeight(FOOT_H)
	foot:SetFrameLevel(F:GetFrameLevel() + 30)
	W.Fill(foot, "footer")
	local rule = W.Divider(foot)
	rule:SetPoint("TOPLEFT", foot, "TOPLEFT", 0, 0)
	rule:SetPoint("TOPRIGHT", foot, "TOPRIGHT", 0, 0)
	F.Foot = foot
	F.Close.psTipLines = { L["Keeps every setting as it is. Install opens again from Settings, or with /polestar install."], keyName("ESCAPE") }
	F.Back = W.Button(foot, L["Back"], function() go(-1) end)
	F.Back:SetPoint("LEFT", foot, "LEFT", FOOT_PAD, 0)
	F.Back.psTip = L["Back"]
	F.Back.psTipLines = { keyName("BACKSPACE") }
	-- Quiet "Use defaults" on Step 1 bottom-left (jumps straight to Start without writing anything).
	F.Rest = W.Link(foot, L["Use defaults"], function() jump("finish") end)
	F.Rest.psTip = nil
	F.Rest:SetPoint("LEFT", foot, "LEFT", FOOT_PAD, 0)
	-- Quiet secondary button on Welcome back bottom-left to re-enter the full wizard.
	F.ChangeSetup = W.Button(foot, L["Change setup"], function()
		full = true
		jump("welcome")
	end)
	F.ChangeSetup:SetPoint("LEFT", foot, "LEFT", FOOT_PAD, 0)
	F.Next = W.Button(foot, L["Continue"], function() go(1) end, { primary = true })
	chevron(F.Next)
	setChevronText(F.Next, L["Continue"])
	F.Next:SetPoint("RIGHT", foot, "RIGHT", -FOOT_PAD, 0)
	F.Next.psTip = L["Continue"]
	F.Next.psTipLines = { keyName("ENTER") }
	F.Finish = W.Button(foot, L["Finish"], close, { primary = true })
	F.Finish:SetPoint("RIGHT", foot, "RIGHT", -FOOT_PAD, 0)
	F.Finish.psTip = L["Finish"]
	F.Finish.psTipLines = { L["Everything you chose works already, with no reload."], keyName("ENTER") }
	F.Start = W.Button(foot, L["Start playing"], startSuggested, { primary = true })
	chevron(F.Start)
	F.Start:SetPoint("RIGHT", foot, "RIGHT", -FOOT_PAD, 0)
	F.Step = W.Text(foot, "caption", "textDim")
	F.Dots = CreateFrame("Frame", nil, foot)
	F.Dots:SetHeight(DOT)
	F.Dots:SetPoint("CENTER", foot, "CENTER", 0, 0)
	F.Dots.list = {}

	F.pages = {}
	for _, pg in ipairs(PAGES) do
		local P = CreateFrame("Frame", nil, F)
		P:SetWidth(INNER)
		P:SetHeight(1)
		Anim.Anchor(P, "TOPLEFT", F, "TOPLEFT", 1, -1)
		P:Hide()
		local h = CreateFrame("Frame", nil, P)
		h:SetSize(INNER, HELLO_H)
		Anim.Anchor(h, "TOPLEFT", P, "TOPLEFT", 0, 0)
		if h.SetClipsChildren then h:SetClipsChildren(true) end
		drag(h)
		local b = CreateFrame("Frame", nil, P)
		b:SetWidth(CW)
		b:SetHeight(1)
		P.Hero, P.Body, P.psKey = h, b, pg.key
		pg.build(P)
		F.pages[pg.key] = P
	end
	if W.Rim then F.Rim = W.Rim(F) end
	F:EnableKeyboard(true)
	F:SetScript("OnKeyDown", onKey)
	F:SetScript("OnKeyUp", function(self)
		if self.SetPropagateKeyboardInput and not inCombat() then self:SetPropagateKeyboardInput(true) end
	end)

	F:SetScript("OnShow", function(self)
		Anim.To(self, "alpha", 0, 1, Anim.BASE, "out")
		settle(F.pages[current])
	end)
	F:SetScript("OnHide", function(self)
		if stepping or self:IsShown() then return end
		if inCinematic() then
			pending = "asked"
			return
		end
		ns.CharState().welcomeSeen = SEEN
		ns.DB().welcomeSeen = SEEN
		pending = nil
		ns.Fire("WELCOME_CLOSED")
	end)
	ns.CloseOnEscape("PolestarWelcome")
	WEL.frame = F

	if ns.Gamepad and ns.Gamepad.Register then
		ns.Gamepad.Register(F, {
			unasked = function() return unasked end,
			initial = function(rows)
				local pk = F.Picks[current]
				for i, w in ipairs(rows) do
					if pk then
						if w == pk.cards[1] then return i, true end
					elseif w == F.Next or w == F.Start or (w == F.Finish and not F.Start:IsShown()) then
						return i
					end
				end
			end,
			prevTab = function() go(-1) end,
			nextTab = function()
				local _, at, count = WEL.Page()
				if at and count and at < count then go(1) end
			end,
			tabsLabel = L["Pages"],
			reset = function(w)
				if w and (w.psValue ~= nil or w.psLook) then
					w:Click("RightButton")
					return true
				end
			end,
			resetLabel = function(w) return (w.psValue ~= nil or w.psLook) and L["Default"] or nil end,
			onFocus = function(w)
				if w and w.psLook and F.LookPage then previewLook(F.LookPage, w.psLook) end
			end,
		})
	end
end

local function paintDots(at, n, animate)
	local list = F.Dots.list
	local showDots = n > 1
	F.Dots:SetShown(showDots)
	for i = 1, max(n, #list) do
		local d = list[i]
		if showDots and i <= n then
			if not d then
				d = W.Pill(F.Dots, DOT, DOT)
				list[i] = d
			end
			local on = i == at
			if on then
				local r, g, b = Theme.Accent()
				d:SetColor(r, g, b, 1)
			elseif i < at then
				local r, g, b = Theme.Color("textMuted")
				d:SetColor(r, g, b, 1)
			else
				local r, g, b = Theme.Color("ink")
				d:SetColor(r, g, b, 0.22)
			end
			local w = on and DOT_ON or DOT
			if animate and d.psW and d.psW ~= w then
				Anim.To(d, "width", d.psW, w, Anim.FAST, "out")
			else
				d:SetWidth(w)
			end
			d.psW = w
			d:Show()
		elseif d then
			d:Hide()
		end
	end
	if not showDots then return end
	local total, x = 0, 0
	for i = 1, n do total = total + (i == at and DOT_ON or DOT) + (i > 1 and DOT_GAP or 0) end
	F.Dots:SetWidth(total)
	for i = 1, n do
		list[i]:ClearAllPoints()
		list[i]:SetPoint("LEFT", F.Dots, "LEFT", x, 0)
		x = x + (i == at and DOT_ON or DOT) + DOT_GAP
	end
end

local function paintFoot()
	local list = pageList()
	local at, pg = 1, list[1]
	for i, x in ipairs(list) do if x.key == current then at, pg = i, x end end
	local last = at == #list
	local first = at == 1 and not last
	F.Step:SetText(pg.stop())
	F.Back:SetShown(at > 1)
	F.Rest:SetShown(first)
	F.ChangeSetup:SetShown(not full and last)
	F.Next:SetShown(not last)
	if F.Next:IsShown() then
		setChevronText(F.Next, L["Continue"])
	end
	F.Start:SetShown(last and not F.Start.psOpen)
	F.Finish:SetShown(last and not F.Start:IsShown())
	local left = at > 1 and F.Back or F.ChangeSetup:IsShown() and F.ChangeSetup or F.Rest:IsShown() and F.Rest or nil
	local right = last and (F.Start:IsShown() and F.Start or F.Finish) or F.Next
	local leftW = left and left:GetWidth() or 0
	local rightW = right and right:GetWidth() or 0
	local lo, hi = FOOT_PAD + leftW + 12, INNER - FOOT_PAD - rightW - 12
	local dw, mid = max(F.Dots:IsShown() and F.Dots:GetWidth() or 0, W.TextWidth(F.Step)), INNER / 2
	if mid - dw / 2 < lo or mid + dw / 2 > hi then mid = (lo + hi) / 2 end
	F.Step:ClearAllPoints()
	if F.Dots:IsShown() then
		F.Step:SetPoint("BOTTOM", F.Foot, "LEFT", mid, 2)
		F.Dots:ClearAllPoints()
		F.Dots:SetPoint("TOP", F.Foot, "LEFT", mid, -6)
	else
		F.Step:SetPoint("CENTER", F.Foot, "LEFT", mid, 0)
	end
end

function render(from)
	local list = pageList()
	local at
	for i, pg in ipairs(list) do if pg.key == current then at = i end end
	if not at then
		at = 1
		current = list[1].key
	end
	if current == "look" then loadLooks() end
	local tallest, own = 0, 0
	for _, pg in ipairs(list) do
		local P = F.pages[pg.key]
		local heroH, bodyH = pg.layout(P)
		local h = math.ceil(heroH + bodyH + BOTTOM)
		P.Hero:SetHeight(heroH)
		P.Body:SetHeight(max(1, bodyH))
		P.Body:ClearAllPoints()
		P.Body:SetPoint("TOPLEFT", P, "TOPLEFT", EDGE, -heroH)
		P:SetHeight(h)
		tallest = max(tallest, h)
		if pg.key == current then own = h end
	end
	local top, cx
	if F:IsShown() and F:GetTop() and F:GetCenter() then
		local s = F:GetEffectiveScale()
		top, cx = F:GetTop() * s, F:GetCenter() * s
	end
	F:SetHeight(1 + own + FOOT_H + 1)
	if F.Rim and W.LayoutRim then W.LayoutRim(F) end
	local sw, sh = UIParent:GetWidth() or 0, UIParent:GetHeight() or 0
	local fit = 1
	if sh > 0 then fit = min(fit, (sh - MARGIN * 2) / (1 + tallest + FOOT_H + 1)) end
	if sw > 0 then fit = min(fit, (sw - MARGIN * 2) / WIDTH) end
	F:SetScale(max(0.5, fit))
	if top then
		local s = F:GetEffectiveScale()
		F:ClearAllPoints()
		F:SetPoint("TOP", UIParent, "BOTTOMLEFT", cx / s, top / s)
	end
	local animate = from ~= nil and F:IsShown()
	for key, P in pairs(F.pages) do
		if key == current then
			P:Show()
			P.Hero:SetAlpha(1)
			if animate then
				Anim.To(P, "alpha", 0, 1, Anim.BASE, "out")
				Anim.To(P, "offset", -6, 0, Anim.BASE, "out")
			else
				Anim.Stop(P, "offset")
				P:SetAlpha(1)
			end
		elseif animate and key == from and P:GetHeight() == own then
			Anim.To(P, "alpha", P:GetAlpha(), 0, OUT, "out", function(o) if o.psKey ~= current then o:Hide() end end)
		else
			P:Hide()
		end
	end
	F.PlaceScrim()

	paintDots(at, #list, animate)
	paintFoot()
	F.psAt, F.psCount = at, #list
end
WEL._render = render

local try

local function afterRouteChoice()
	local RC = UI.RouteChoice
	if not hookedRC and RC and RC.frame then
		hookedRC = true
		RC.frame:HookScript("OnHide", function(self) if not self:IsShown() then try() end end)
	end
end

local function open(why, deferred)
	if inCombat() or inCinematic() then
		pending = pending == "asked" and "asked" or why
		return
	end
	if routeChoiceUp() then
		pending = pending == "asked" and "asked" or why
		afterRouteChoice()
		return
	end
	pending = nil
	if why == "login" then
		ns.CharState().welcomeSeen = SEEN
		full = not accountSeen()
		current = PAGES[1].key
		picked = nil
	end
	if not F then build() end
	unasked = deferred and true or false
	render()
	F:Show()
	F:Raise()
end

-- Open Install at `page` ("welcome", "playstyle", "helpers", "route", "look",
-- "finish"; "mode" aliases "welcome"; or its number among the pages shown).
function WEL.Show(page)
	if page == "welcome-back" then
		full = false
		picked = nil
		current = "finish"
		open("asked")
		return
	end
	full = true
	picked = nil
	if page == "mode" then page = "welcome" end
	local list = pageList()
	current = list[1].key
	if type(page) == "number" and list[page] then
		current = list[page].key
	elseif type(page) == "string" then
		for _, pg in ipairs(list) do if pg.key == page then current = page end end
	end
	open("asked")
end

function WEL.Hide()
	pending = nil
	if F then F:Hide() end
end

function WEL.IsShown()
	return F ~= nil and F:IsShown()
end

function WEL.Busy()
	return WEL.IsShown() or pending ~= nil
end

WEL.Kit = {
	night = night, emblem = emblem, dipper = dipper, para = para, place = place,
	noteRow = noteRow, layNote = layNote, colored = colored,
	WIDTH = WIDTH, INNER = INNER, CW = CW, EDGE = EDGE, BOTTOM = BOTTOM,
	FOOT_H = FOOT_H, FOOT_PAD = FOOT_PAD, SIDE_X = SIDE_X, SIDE_Y = SIDE_Y, CHERO_TEXT_W = CHERO_TEXT_W,
}

function WEL.Page()
	if not F then return nil end
	local title
	for _, pg in ipairs(PAGES) do
		if pg.key == current then title = pg.title(F.pages[current]) end
	end
	return current, F.psAt, F.psCount, title
end

function try()
	if pending == "asked" or (pending and not seen()) then
		open(pending, true)
	elseif pending then
		pending = nil
		ns.Fire("WELCOME_CLOSED")
	end
end

local function stepAside()
	stepping = true
	F:Hide()
	stepping = nil
	pending = "asked"
end

local function yieldToRouteChoice()
	if not (F and F:IsShown() and routeChoiceUp()) then return end
	stepAside()
	afterRouteChoice()
end

local function yieldToFight()
	if F and F:IsShown() then stepAside() end
end

ns.OnInit(function()
	local s = ns.CharState()
	if s.welcomeSeen == nil then s.welcomeSeen = ns.IsNewCharacter() and 0 or SEEN end
end)

ns.OnLogin(function()
	local db = ns.DB()
	db.betaNoticeSeen = nil
	if seen() then return end
	pending = "login"
	if C_Timer and C_Timer.After then ns.After(DELAY, try) else try() end
end)

ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
	yieldToRouteChoice()
	try()
end)
ns.RegisterEvent("PLAYER_REGEN_DISABLED", yieldToFight)
ns.RegisterEvent("CINEMATIC_STOP", function()
	if C_Timer and C_Timer.After then ns.After(1, try) else try() end
end)
ns.On("ROUTE_CHOICE", yieldToRouteChoice)
ns.On("SHOW_WELCOME", function(page) WEL.Show(page) end)

ns.On("SETTING_CHANGED", function(path)
	if not (F and F:IsShown()) then return end
	if (path == "ui.mode" or path == "ui" or path == "") and F.ModePicker then
		F.ModePicker:Refresh()
		rerenderLive()
	end
	if (path == "ui.style" or path == "ui.layout" or path == "ui" or path == "") and F.LookPage then
		previewLook(F.LookPage, Theme.SkinId and Theme.SkinId() or Theme.SkinKey(), true)
	end
	if path == "nav.routeStyle" or path == "nav" or path == "" then
		for _, c in ipairs(F.Styles or {}) do
			if c:IsShown() then paintRouteStyleCard(c) end
		end
		if current == "route" and F.RouteMap then redrawRoute(F.RouteMap) end
	end
	if path == "nav.lineStyle" or path == "nav.dotColor" or path == "nav" or path == "" then
		for _, c in ipairs(F.Lines or {}) do
			if c:IsShown() then paintLook(c) end
		end
		if current == "route" and F.RouteMap then restyleRoute(F.RouteMap) end
	end
	for _, pk in pairs(F.Picks) do
		if not pk.onCardClick then
			for _, c in ipairs(pk.cards) do paintPick(c) end
		end
	end
	for _, r in ipairs(F.Tiles or {}) do
		if r:IsShown() then paintSwitchRow(r) end
	end
	if F.HudStage and F.HudStage:IsShown() then paintHudStage(F.HudStage) end
	for _, seg in ipairs(F.Segs or {}) do
		if seg:IsShown() then paintSeg(seg) end
	end
	for _, g in ipairs(F.Groups) do
		for _, c in ipairs(g.cards) do
			if c:IsShown() then paintOption(c) end
		end
	end
	for _, r in ipairs(F.Skins or {}) do
		if r:IsShown() then paintLookRow(r) end
	end
	for _, r in ipairs(F.PackSkins or {}) do
		if r:IsShown() then paintLookRow(r) end
	end
end)

Theme.OnChanged(function()
	if not F then return end
	if F:IsShown() and not F.psRendering then
		F.psRendering = true
		local ok, err = pcall(render)
		F.psRendering = nil
		if not ok then error(err, 0) end
	elseif F.psAt then
		paintDots(F.psAt, F.psCount, false)
	end
end)
