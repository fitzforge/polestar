-- Install: a Polestar window, 600 wide and centred, that sets Polestar up
-- for a character it has not seen before, a page at a time. It grew out of
-- the welcome, whose names the code and the saved flags keep (this file,
-- UI.Welcome, the frame PolestarWelcome, SHOW_WELCOME, welcomeSeen). Each
-- page opens under its own hero (the night sky: a gradient, the faint haze,
-- the starlit band); the page below on the 32 edge; a footer with Back on
-- the left (not on the first page), the stop's name over the step dots in
-- the middle (not buttons), and the page's way on at the right: "Use the
-- usual for the rest" on a pick page (straight to the last page, writing
-- nothing), Continue on Helpers and Look, Start guide (Finish once the
-- guide is open) on the last page. The gold rim (W.Rim) runs along the
-- window's top. Each choice writes its real setting the moment it is made
-- and shows it where it can (the window re-skins, the previews redraw), so
-- nothing waits for the last page and nothing needs a reload; the ✕ (and
-- Escape) leaves every setting as it is.
--
-- A pick page asks one question with a picture card per answer: a click
-- (or the card's number key) is the answer, writes it at once, shows it
-- chosen and a beat later (at once under reduced motion) turns to the next
-- page. The pages, in order:
--   1. welcome (How you play): a 208px hero with the start zone's painting
--      engraved faintly into the night, the Little Dipper leading to the
--      emblem in its glow and beam, the wordmark and tagline centred under
--      it; Hello, <name>; "How do you want to level?" with a card per play
--      style (Core/Automation.lua): Guided, a goal row of the suggested
--      guide beside the gold dart; Free mode, quest marks joined by a dotted
--      walk. A pick applies the style (Automation.ApplyStyle), and Free mode
--      makes the last page start Free mode;
--   2. targeting (with QoL loaded): how the target button helps, a pick
--      page: A list of names (qol.targetButton on, qol.targetSimple off),
--      One button (both on) or Just a key (the button off: the step key's
--      binding targets the same names), each with a small picture; a line
--      says marks and pings are in Settings, Targeting;
--   3. helpers (with QoL loaded): the chores Polestar can take on as a 2x4
--      grid of switch tiles (accepting and turning in, NPC chat, quest
--      text, loot, junk, repairs, upgrades, the guide's flight), each lit
--      while on, a click switching its settings; a tile whose setting is
--      not loaded is left out. A line names the play style the settings
--      match (Guided, Free mode, or your own mix), and Continue counts the
--      tiles on;
--   4. look: a large live preview of the look under the pointer or the
--      gamepad's focus, else the one in use, with its name and what it is
--      beside it, over the looks (ui.skin, Theme.SkinChoices) as picture
--      cards, the built-in ones and the concept looks apart, each drawn by
--      the settings' skin picker (Theme.DrawSkinCard: Polestar_Options, and
--      the skin addons, load when the page first shows; without them the
--      window itself is the preview); the colour scheme (ui.scheme) as
--      preview cards in each scheme's own colours while the house look is
--      on (not a skin that brings its own grounds); the gamepad's button
--      names (gamepad.glyphs) while a gamepad is in use;
--   5. finish (Start): the guide on its painting (its level range, who it
--      is for), its pitch; You're all set over a row per page with its
--      answer and a Change link back to it (How you play, Targeting and
--      Helpers with QoL, Look); the beta note while ns.routesBeta is true;
--      where to change it all later (Settings and its search, /polestar
--      install) over one row of links: Settings, Join us on Discord (the
--      copy window with the invite), Community guides (the guide menu).
--      Start guide (Choose a guide without one, Start Free mode with Free
--      mode picked or in use), shown while that is not open already, opens
--      it and closes the window; Finish, shown instead, closes it.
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
-- Per account: PolestarDB.welcomeSeen, the account has had its Install. The
-- settings are the account's (the profile in use), so a later character
-- shown it at login opens straight on the last page ("Welcome back. <name>
-- plays like your other characters.") with the same rows; a Change link
-- opens that page with every page. The page set is fixed when a showing
-- starts (Change widens it to every page). Any close (Finish, Start guide,
-- Community guides, the ✕, Escape) sets both flags. The beta notice's old flag
-- (betaNoticeSeen) is dropped.
--
-- It opens a moment after login, never in combat (it waits for the fight to
-- end, and a fight that starts with it up sends it aside until the fight is
-- over), never during a cinematic, and never over the route choice: while
-- that window is up it waits for it to close, and if a route choice opens
-- over it, it steps aside until that is done; each time it comes back on
-- the page it left. A new character's first login plays the intro
-- cinematic, whose start closes every special window (CloseAllWindows) and
-- hides the UI: an Install closed that way is not marked seen and comes
-- back on the page it left once the cinematic stops. /polestar install (and
-- /polestar welcome), About's Install, the settings window's Install button
-- and its search (SHOW_WELCOME) open it with every page.
--
-- Keys: Enter takes the footer's main button (Continue, Start guide or
-- Finish; a pick page has none, so Enter goes on there), Backspace goes
-- back, and on a pick page 1 to n pick its cards; every other key goes on
-- to the game, Escape among them (the game's close of special windows
-- closes it). The gamepad (UI/Gamepad.lua) turns the pages with LB / RB
-- and reaches every card and tile: on a pick page nothing is focused until
-- the first press lands on its first card; Helpers and Look start on
-- Continue, the last page on its start button.
--
-- Each page takes its own height, laid out in the current language, font
-- and look: the window grows or shrinks to the page shown, its top edge
-- kept where it was, so no page has blank room under it. It is opaque (the
-- world never shows through it). Taller than the screen (a large UI scale,
-- a long translation), with its tallest page, it scales itself down to fit
-- (one scale for every page); it is dragged by any free
-- spot (ns.DragWindow). Motion: the
-- window fades in and the hero settles 8px up as it fades in (180ms); a page
-- change fades the old page out (120ms) and the new one in, rising 6px
-- (180ms). Reduced motion (Anim) snaps the movement. The night's extras
-- (gradient, haze, engraving, beam) are the house style's; the other skins
-- keep the band. Built on first use; colours are Theme tokens only.

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L
local floor, max, min, sqrt, cos, sin, rad = math.floor, math.max, math.min, math.sqrt, math.cos, math.sin, math.rad
local atan2 = math.atan2 or math.atan

local WEL = {}
UI.Welcome = WEL

local SEEN = 1 -- Install's version (the welcome's, kept so no one who saw it gets it again); a later one raises it
local WIDTH = 600
local PAD = 32
local CW = WIDTH - PAD * 2 -- the page's width
local INNER = WIDTH - 2 -- inside the window's 1px edge
local EDGE = PAD - 1 -- the 32 edge, in hero coordinates
local HELLO_H = 208 -- the first page's hero
local START_H = 184 -- the last page's hero
local BAND_H = 128 -- the band at 1:1
local BAND_SHIFT = 180 / 1024 -- the stretch of the band the heroes show
local BOTTOM = 24 -- under a page's last line
local FOOT_H = 56
local FOOT_PAD = 24
local DELAY = 2 -- seconds after login, so the world and the other windows settle first
local OUT = 0.11 -- a page leaving fades this long
local MARGIN = 24 -- kept free round the window when it scales itself down to fit the screen

local F -- the window
local current = "welcome" -- the page shown (its key)
local pending -- nil | "login" (due at login) | "asked" (opened on request, or coming back), waiting for combat or the route choice
local stepping -- hidden to make way for the route choice or a fight, not closed
local full = true -- this showing has every page (false: a later character's, its own choices alone); fixed when it starts
local unasked = false -- this showing came by itself (open's deferred): a gamepad waits to be asked
local hookedRC

local function inCombat()
	return InCombatLockdown and InCombatLockdown() or false
end

-- The intro cinematic or a cinematic scene is playing.
local function inCinematic()
	return (InCinematic and InCinematic()) or (IsInCinematicScene and IsInCinematicScene()) or false
end

-- This character has had its Install.
local function seen()
	return (tonumber(ns.CharState().welcomeSeen) or 0) >= SEEN
end

-- This account has had its Install.
local function accountSeen()
	return (tonumber(ns.DB().welcomeSeen) or 0) >= SEEN
end

local function routeChoiceUp()
	local RC = UI.RouteChoice
	return RC and RC.IsShown and RC.IsShown() or false
end

-- The house style draws the night's extras; the other skins keep the band.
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

-- A wrapped block of text, `width` wide.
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

-- A vertical gradient, top colour then bottom colour.
local function vgrad(t, r1, g1, b1, a1, r2, g2, b2, a2)
	if t.SetGradient and CreateColor then
		t:SetVertexColor(1, 1, 1, 1)
		t:SetGradient("VERTICAL", CreateColor(r2, g2, b2, a2), CreateColor(r1, g1, b1, a1))
	else
		t:SetVertexColor(r1, g1, b1, (a1 + a2) / 2)
	end
end

-- A horizontal gradient, left colour then right colour.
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

-- A frame's 1px outline in a wash (or the accent while `on`).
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

-- A line from (ax, ay) to (bx, by) in `parent`'s top-left coordinates.
local function segment(t, parent, ax, ay, bx, by, thick)
	local dx, dy = bx - ax, by - ay
	t:SetTexCoord(0, 1, 0, 1) -- drawn as an image, so it turns
	t:SetSize(max(1, sqrt(dx * dx + dy * dy)), thick)
	t:ClearAllPoints()
	t:SetPoint("CENTER", parent, "TOPLEFT", (ax + bx) / 2, -(ay + by) / 2)
	t:SetRotation(-atan2(dy, dx))
end

-- A footer button's chevron after its label (Next, Start guide).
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

---------------------------------------------------------------------------
-- The night: gradient, haze, band; the emblem; the Little Dipper
---------------------------------------------------------------------------

-- The night ground of a hero `height` tall: the gradient (house style), the
-- haze and the starlit band. opts: { haze = alpha, band = alpha, bottom =
-- the palette colour the gradient ends in }. Textures on `h` (under every
-- child frame) and on `sky` (above the painting, if any).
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

-- The emblem, `size` px, centred on (x, y) of `parent`, in its glow, a
-- 1px beam rising from it (house style). bloom: the glow's size.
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

-- The Little Dipper as the mock draws it, in px from the end of its handle
-- (x right, y down): { x, y, radius }. The handle's end has no star of its
-- own (Polaris: the emblem beside it, or the sky).
local dipper
do
	local DIPPER = {
		{ 0, 0, 0 }, { 62, -24, 1.6 }, { 114, -34, 1.5 }, { 162, -27, 1.5 },
		{ 236, -52, 2.2 }, { 262, -10, 1.9 }, { 196, 13, 1.3 },
	}
	local LINKS = { { 1, 2 }, { 2, 3 }, { 3, 4 }, { 4, 5 }, { 5, 6 }, { 6, 7 }, { 7, 4 } }

	-- Draws the Dipper on `parent`, its handle's end at (ox, oy), scaled and
	-- turned `deg` degrees clockwise, in the neutral star colour.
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
-- What the pages show of the suggested guide
---------------------------------------------------------------------------

-- The player as Polestar reads them; a field is nil when the client cannot say.
local function playerInfo()
	local C = ns.Compat
	local ok, info = pcall(C.GetPlayerInfo)
	return ok and type(info) == "table" and info or {}
end

-- The guide Polestar suggests, or nil.
local function suggested()
	local G = ns.Guides
	local id = G and G.Suggest and G.Suggest()
	local g = id and G.Get and G.Get(id)
	if g and known(g.title) then return id, g end
	return nil
end

-- A name a guide gives (its tokens filled), or nil.
local function nameOf(...)
	for i = 1, select("#", ...) do
		local s = known((select(i, ...)))
		if s and not s:find("{", 1, true) then return s end
	end
	return nil
end

-- A goal's place on the guide's zone map (live-frame percent, as the
-- Engine's GuideFocus reads it), or nil: elsewhere, or for some only.
local function zonePoint(g, goal)
	if goal.only or not (g.zone and goal.map == g.zone and goal.x and goal.y) then return nil end
	local x, y = goal.x, goal.y
	local C = ns.Compat
	if goal.f and C.MapToWorld and C.WorldToMap then
		local c, wx, wy = C.MapToWorld(goal.map, goal.x, goal.y, goal.f)
		if c then x, y = C.WorldToMap(c, wx, wy, goal.map) end
	end
	if x and y then return x, y end
	return nil
end

local WALK_MIN = 12 -- a walk is at least this far (percent of the map)
local SCAN = 40 -- steps read from the guide's start

-- The guide's first walk: the first stretch between two of its places on
-- its zone map at least WALK_MIN apart, ending at a named place.
-- -> { x0, y0, x1, y1, name } | nil (cached per guide)
local walks = setmetatable({}, { __mode = "k" })
local function firstWalk(g)
	local w = walks[g]
	if w == nil then
		w = false
		local ok, found = pcall(function()
			local lx, ly
			for si, step in ipairs(g.steps or {}) do
				if si > SCAN then break end
				if not step.only then
					for _, goal in ipairs(step.goals or {}) do
						local x, y = zonePoint(g, goal)
						if x then
							local name = goal.t == "goto" and nameOf(goal.text, goal.subject)
							if lx and name and (x - lx) ^ 2 + (y - ly) ^ 2 >= WALK_MIN ^ 2 then
								return { lx, ly, x, y, name }
							end
							lx, ly = x, y
						end
					end
				end
			end
		end)
		if ok and found then w = found end
		walks[g] = w
	end
	return w or nil
end

-- A goal of the guide to show as a goal row: a collect or a kill with a
-- count. -> kind, name, count | nil
local function sampleGoal(g)
	for si, step in ipairs(g and g.steps or {}) do
		if si > SCAN then break end
		for _, goal in ipairs(step.goals or {}) do
			if (goal.t == "collect" or goal.t == "kill") and not goal.only then
				-- In the client's language where Polestar.Names has it.
				local N = ns.Names
				local name = nameOf(N and N.Item(goal.item), goal.itemName, N and N.Npc(goal.npc), goal.target, goal.subject)
				local n = tonumber(goal.count) or (type(goal.progress) == "table" and tonumber(goal.progress.max))
				if name and n and n > 1 then return goal.t, name, n end
			end
		end
	end
	return nil
end

-- "Your first guide, for your level 1 Human Warrior in Elwynn Forest",
-- leaving out what is unknown.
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
	-- A guide named for the zone already says where.
	if zone and g.title:lower():find(zone:lower(), 1, true) then zone = nil end
	if who and zone then return (L["Your first guide, for your %s in %s"]):format(who, zone) end
	if who then return (L["Your first guide, for your %s"]):format(who) end
	if zone then return (L["Your first guide, in %s"]):format(zone) end
	return L["Your first guide"]
end

---------------------------------------------------------------------------
-- Pages: build(P) once; layout(P) -> the hero's height, the page's height,
-- on every show. P.Hero is the hero, P.Body the page under it.
---------------------------------------------------------------------------

local PAGES = {}
local pageList, go, jump, render -- forward: the pages shown now, a page turn, a jump to a page, the layout

-- The compact hero (the choice pages): the night, the emblem on the right, the
-- title and its line on the 32 edge.
local SIDE_X, SIDE_Y = INNER - 64 - 20, 64
local CHERO_TEXT_W = 440

local function compactHero(h, title, sub, withDipper)
	h.Sky = CreateFrame("Frame", nil, h)
	h.Sky:SetAllPoints(h)
	h.Night = night(h, h.Sky, 160, { haze = 0.8, band = 0.6, bottom = "bg" })
	if withDipper then dipper(h.Sky, 400, 52, 0.62, -8) end
	emblem(h.Sky, 40, SIDE_X, SIDE_Y, 120, 44)
	h.Title = para(h.Sky, "hero", "text", CHERO_TEXT_W, 2)
	h.Title:SetText(title)
	h.Sub = para(h.Sky, "body", "textDim", CHERO_TEXT_W, 3)
	h.Sub:SetText(sub)
end

local function layoutCompactHero(h)
	place(h.Title, EDGE, 40)
	local y = 40 + h.Title:GetStringHeight() + 8
	place(h.Sub, EDGE, y)
	return y + h.Sub:GetStringHeight() + 22
end

-- Pick cards ------------------------------------------------------------------

-- A pick page's answers side by side, each a card: an inset night with its
-- picture (MEDIA_H tall) and the number key that picks it in the corner,
-- its name, a badge under it where one is due, and what it does; the one in
-- use on the selected wash in
-- the accent outline, an accent edge along its foot. A click writes the
-- answer (pk.choose), shows it chosen and PICK_BEAT later (at once under
-- reduced motion) turns to the next page, unless the player moved on since.
-- pk: { key = the page, cards, chosen() -> the value in use, choose(value) }.
local PICK_GAP, MEDIA_H, PICK_BEAT = 12, 80, 0.2
local pickToken = 0 -- the latest pick; an older one's page turn is dropped

local function paintPick(c)
	local on = c.psGroup.chosen() == c.psPick
	c.psSelected = on
	c.Fill:SetShown(on)
	c.Sel:SetShown(on)
	local ar, ag, ab = Theme.Accent()
	if on then paintOutline(c, ar, ag, ab, 1) else paintOutline(c, Theme.Wash("border")) end
	c.Sel:SetVertexColor(ar, ag, ab, 1)
	W.Color(c.Key, on and "accent" or "textMuted")
	W.Color(c.Desc, on and "textDim" or "textMuted")
end

local function pick(c)
	local pk = c.psGroup
	pk.choose(c.psPick)
	for _, o in ipairs(pk.cards) do paintPick(o) end
	pickToken = pickToken + 1
	local token = pickToken
	local function turn()
		if token == pickToken and F and F:IsShown() and current == pk.key then go(1) end
	end
	if Anim.Reduced() or not (C_Timer and C_Timer.After) then turn() else ns.After(PICK_BEAT, turn) end
end

-- A card for answer `spec` ({ value, name, desc, badge }), `w` wide, on page p.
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
	m:SetPoint("TOPLEFT", c, "TOPLEFT", 6, -6)
	m:SetPoint("TOPRIGHT", c, "TOPRIGHT", -6, -6)
	m:SetHeight(MEDIA_H)
	if m.SetClipsChildren then m:SetClipsChildren(true) end
	m.Ground = solid(m, "BACKGROUND", -7)
	m.Ground:SetAllPoints(m)
	m.Stars = m:CreateTexture(nil, "BACKGROUND", nil, -6)
	m.Stars:SetTexture(Theme.Media("band-stars"))
	m.Stars:SetAllPoints(m)
	outline(m)
	m.Art = CreateFrame("Frame", nil, m)
	m.Art:SetSize(w - 12, MEDIA_H)
	m.Art:SetPoint("CENTER", m, "CENTER", 0, 0)
	c.Media = m
	c.Key = W.Text(m, "caption", "textMuted")
	c.Key:SetPoint("TOPRIGHT", m, "TOPRIGHT", -7, -5)
	c.Key:SetText(tostring(#pk.cards + 1))
	if spec.badge then c.Chip = W.Chip(c) end
	c.Title = para(c, "heading", "text", w - 24, 2)
	c.Title:SetText(spec.name)
	c.Desc = para(c, "note", "textMuted", w - 24, 3)
	c.Desc:SetText(spec.desc)
	c.Sel = solid(c, "OVERLAY", 2)
	c.Sel:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 0, 0)
	c.Sel:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", 0, 0)
	c.Sel:SetHeight(2)
	c:SetScript("OnClick", ns.Hook("click Welcome c", pick))
	W.Painter(c, function(self)
		self.Fill:SetVertexColor(Theme.Wash("selected"))
		local sr, sg, sb = Theme.Color("shade")
		paintOutline(self.Media, sr, sg, sb, 0.6)
		local r, g, b = Theme.Color("scrim")
		self.Media.Ground:SetVertexColor(r, g, b, 1)
		local tr, tg, tb = Theme.Color("star")
		self.Media.Stars:SetVertexColor(tr, tg, tb, 0.5)
		paintPick(self)
	end)
	pk.cards[#pk.cards + 1] = c
	return c
end

-- Lays a pick page's cards out across the page from y, every card as tall
-- as the tallest. -> the y under them
local function layPicks(pk, y)
	local n = #pk.cards
	local w = floor((CW - PICK_GAP * (n - 1)) / n)
	local mediaH = MEDIA_H
	local textH = 0
	for _, c in ipairs(pk.cards) do
		local h = c.Title:GetStringHeight() + 4 + c.Desc:GetStringHeight()
		if c.psBadge then
			W.SetChip(c.Chip, c.psBadge, "accent")
			h = h + W.CHIP_H + 6
		end
		textH = max(textH, h)
	end
	for i, c in ipairs(pk.cards) do
		place(c, (i - 1) * (w + PICK_GAP), y)
		c:SetHeight(6 + mediaH + 10 + textH + 12)
		c.Media:SetHeight(mediaH)
		c.Media.Stars:SetTexCoord(0.4, 0.4 + (w - 12) / Theme.BAND_W, 0.2, 0.2 + mediaH / Theme.BAND_H)
		c.Title:ClearAllPoints()
		c.Title:SetPoint("TOPLEFT", c, "TOPLEFT", 12, -(6 + mediaH + 10))
		c.Desc:ClearAllPoints()
		if c.psBadge then
			c.Chip:ClearAllPoints()
			c.Chip:SetPoint("TOPLEFT", c.Title, "BOTTOMLEFT", 0, -4)
			c.Desc:SetPoint("TOPLEFT", c.Chip, "BOTTOMLEFT", 0, -6)
		else
			c.Desc:SetPoint("TOPLEFT", c.Title, "BOTTOMLEFT", 0, -4)
		end
		paintPick(c)
	end
	return y + 6 + mediaH + 10 + textH + 12
end

-- 1. How you play ---------------------------------------------------------

-- The style picked in this showing: Free mode makes the last page start
-- Free mode, even if a helper switched later changes one of its settings.
-- nil until a card is clicked (the cards then show the style the settings
-- match).
local picked

-- The play style the last page goes by: the one picked, else the one the
-- settings match (nil: the player's own mix).
local function styleNow()
	return picked or ns.Automation.StyleOf()
end

-- A play style's name ("Your own mix" for none).
local function styleName(value)
	return value and (ns.Automation.StyleText(value)) or L["Your own mix"]
end

-- The guide window's miniature: a goal row with the accent bar, its count
-- and the progress line under it, `right` px clear of the picture's right
-- edge (the dart's room). A long name (a real goal: "Young Stranglethorn
-- Tiger", a German one) takes a second line, as the guide window's rows
-- do, and the box grows down to it.
local MINI_NAME_X = 12 + 11 + 6 -- the name's left edge: the glyph's inset, width and gap
local GUIDED_RIGHT = 64
local function goalMini(m, right)
	local box = CreateFrame("Frame", nil, m)
	box:SetPoint("TOPLEFT", m, "TOPLEFT", 10, -23)
	box:SetPoint("TOPRIGHT", m, "TOPRIGHT", -right, -23)
	box:SetHeight(34)
	W.Fill(box, "bg", "BACKGROUND", -5)
	outline(box)
	W.Painter(box, function(self) paintOutline(self, Theme.Wash("border")) end)
	box.Bar = solid(box, "ARTWORK", 1)
	box.Bar:SetSize(2, 15)
	box.Bar:SetPoint("TOPLEFT", box, "TOPLEFT", 0, -6)
	W.Color(box.Bar, "accent")
	box.Glyph = W.Tex(box, "ARTWORK", "icon-collect", "text")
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

-- Fills the goal row from guide g, the box `boxW` wide.
local function paintGoalMini(box, g, boxW)
	local kind, name, n = sampleGoal(g)
	if not kind then kind, name, n = "collect", L["Supplies"], 5 end
	local cur = max(1, floor(n * 0.6))
	box.Glyph:SetTexture(Theme.Media(kind == "kill" and "icon-kill" or "icon-collect"))
	box.Name:SetText(name)
	W.Color(box.Name, kind == "kill" and "npc" or "item")
	box.Count:SetText(cur .. "/" .. n)
	-- The name between the glyph and the count, its first line level with them.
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

-- The arrow beside it: the gold dart, turned toward the way on.
local function dartMini(m)
	local d = W.Tex(m, "ARTWORK", "dart-gold")
	d:SetSize(36, 36)
	d:SetTexCoord(0, 1, 0, 1)
	d:SetRotation(rad(30))
	d:SetPoint("CENTER", m, "RIGHT", -GUIDED_RIGHT / 2, 0)
	return d
end

-- Free mode's miniature: quest marks of the player's own picking, in their
-- glow, joined by a dotted walk; `mw` wide.
local FREE_PINS = { { 0.12, 0.66 }, { 0.36, 0.3 }, { 0.62, 0.64 }, { 0.87, 0.34 } } -- x, y fractions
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
			t:SetVertexColor(r, g, b, 0.3)
		end)
		local mark = W.Tex(m, "ARTWORK", "icon-accept", "quest")
		mark:SetSize(14, 14)
		mark:SetPoint("CENTER", glow, "CENTER", 0, 0)
	end
end

PAGES[#PAGES + 1] = {
	key = "welcome",
	stop = function() return L["How you play"] end,
	shown = function() return full end,
	build = function(P)
		local h = P.Hero
		h:SetHeight(HELLO_H)
		-- The start zone's painting, engraved: no colour, multiplied into
		-- the night's blue, faint.
		h.Art = UI.ZoneArt.Create(h, INNER, HELLO_H, "bg")
		h.Art:SetPoint("TOPLEFT", h, "TOPLEFT", 0, 0)
		h.Art.psZoom = 1.2
		h.Art.psDesat = 1
		h.Art.Fade:Hide()
		h.Art.Top:Hide()
		h.Art.Rule:Hide()
		h.Sky = CreateFrame("Frame", nil, h)
		h.Sky:SetAllPoints(h)
		h.Sky:SetFrameLevel(h.Art.Over:GetFrameLevel() + 1)
		h.Night = night(h, h.Sky, HELLO_H, {})
		-- Over the painting, the night again from the top; under it all, the
		-- fade into the page's ground.
		h.Dark = solid(h.Sky, "BACKGROUND", -7)
		h.Dark:SetPoint("TOPLEFT", h.Sky, "TOPLEFT", 0, 0)
		h.Dark:SetPoint("TOPRIGHT", h.Sky, "TOPRIGHT", 0, 0)
		h.Dark:SetHeight(floor(HELLO_H * 0.55))
		h.Under = solid(h.Sky, "BORDER", -2)
		h.Under:SetPoint("BOTTOMLEFT", h.Sky, "BOTTOMLEFT", 0, 0)
		h.Under:SetPoint("BOTTOMRIGHT", h.Sky, "BOTTOMRIGHT", 0, 0)
		h.Under:SetHeight(120)
		W.Painter(h.Under, function(t)
			local r, g, b = Theme.Color("bg")
			vgrad(t, r, g, b, 0, r, g, b, 1)
			local sr, sg, sb = Theme.Color("scrim")
			vgrad(h.Dark, sr, sg, sb, 0.85, sr, sg, sb, 0)
			local kr, kg, kb = Theme.Color("sky")
			h.Art.psTint = { min(1, kr * 1.5), min(1, kg * 1.5), min(1, kb * 1.5) }
		end)
		-- The lockup: the emblem (Polaris) with the Dipper's handle leading
		-- to it, the wordmark and tagline centred under it.
		local cx = floor(INNER / 2)
		dipper(h.Sky, cx + 30, 70, 1, 0)
		emblem(h.Sky, 60, cx, 70, 170, 70)
		h.Word = W.Tex(h.Sky, "ARTWORK", "wordmark", "text")
		h.Word:SetSize(144, 18)
		h.Word:SetPoint("CENTER", h.Sky, "TOPLEFT", cx, -130)
		h.Tagline = W.Text(h.Sky, "note", "textDim")
		h.Tagline:SetWidth(CW)
		h.Tagline:SetJustifyH("CENTER")
		h.Tagline:SetText(L["Leveling guides for World of Warcraft: Forever"])
		h.Tagline:SetPoint("TOP", h.Sky, "TOPLEFT", cx, -151)

		local p = P.Body
		p.Title = para(p, "hero", "text", CW, 2)
		p.Ask = para(p, "body", "textDim", CW)
		p.Ask:SetText(L["How do you want to level?"])
		local A = ns.Automation
		local pk = { key = "welcome", cards = {}, chosen = styleNow,
			choose = function(v)
				picked = v
				A.ApplyStyle(v)
			end }
		F.Picks.welcome = pk
		local w = floor((CW - PICK_GAP * (#A.STYLES - 1)) / #A.STYLES)
		for _, s in ipairs(A.STYLES) do
			local name, desc = A.StyleText(s.value)
			local c = pickCard(p, pk, w, { value = s.value, name = name, desc = desc })
			if s.value == "free" then
				freeMini(c.Media.Art, w - 12)
			else
				c.Goal = goalMini(c.Media.Art, GUIDED_RIGHT)
				c.psGoalW = w - 12 - 10 - GUIDED_RIGHT
				dartMini(c.Media.Art)
			end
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
		h.Art:SetAlpha(0.55)
		h.Dark:SetShown(painted)

		local name = known(playerInfo().name)
		p.Title:SetText(name and (L["Hello, %s"]):format(name) or L["Welcome to Polestar"])
		place(p.Title, 0, 4)
		local y = 4 + p.Title:GetStringHeight() + 6
		place(p.Ask, 0, y)
		y = y + p.Ask:GetStringHeight() + 16
		for _, c in ipairs(F.Picks.welcome.cards) do
			if rawget(c, "Goal") then paintGoalMini(c.Goal, g, c.psGoalW) end
		end
		return HELLO_H, layPicks(F.Picks.welcome, y)
	end,
	title = function(P) return P.Body.Title:GetText() end,
}

-- Option and scheme cards (the look page) ---------------------------------------

-- Option cards: one setting's few values side by side (four to a row at
-- most), each a radio ring, its name and what it does under it; the one in
-- use on the selected wash in a 1px accent outline. A click sets it live;
-- right-click (or the gamepad's Y) puts the default back. spec: { title,
-- note (or nil), get() -> the value in use, set(value) (nil: the default),
-- choices() -> { { value, name, desc (or nil) }, ... } }. The cards are made
-- as the choices first need them, and repaint as any setting changes.
local OPTION_GAP, OPTION_PER_ROW, OPTION_PAD = 10, 4, 10
local OPTION_TEXT_X = OPTION_PAD + 14 + 8 -- after the ring's 14px of ink

-- The one in use: the selected wash, the accent outline and the 2px accent
-- edge down its left, its name and line at full strength (a muted line on
-- the wash would read dimmer than the cards around it).
local function paintOption(c)
	local on = c.psGroup.spec.get() == c.psValue
	c.psSelected = on
	c.Fill:SetShown(on)
	c.Dot:SetShown(on)
	c.Bar:SetShown(on)
	if on then
		local r, g, b = Theme.Accent()
		paintOutline(c, r, g, b, 1)
		c.Ring:SetVertexColor(r, g, b)
	else
		paintOutline(c, Theme.Wash("border"))
		c.Ring:SetVertexColor(Theme.Color("textMuted"))
	end
	W.Color(c.Name, on and "text" or "textDim")
	W.Color(c.Desc, on and "textDim" or "textMuted")
end

local function optionCard(g)
	local c = CreateFrame("Button", nil, g.parent)
	c.psGroup = g
	c.Fill = solid(c, "BACKGROUND", -6)
	c.Fill:SetAllPoints(c)
	W.Hover(c)
	outline(c)
	c.Ring = W.Tex(c, "ARTWORK", "skin-ring", nil, 0)
	c.Ring:SetSize(19, 19) -- the ring's ink is 14px of it
	c.Dot = W.Tex(c, "ARTWORK", "circle", "accent", 2)
	c.Dot:SetSize(7, 7)
	c.Dot:SetPoint("CENTER", c.Ring, "CENTER", 0, 0)
	c.Bar = solid(c, "ARTWORK", 2)
	c.Bar:SetPoint("TOPLEFT", c, "TOPLEFT", 0, 0)
	c.Bar:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 0, 0)
	c.Bar:SetWidth(2)
	W.Color(c.Bar, "accent")
	c.Name = W.Text(c, "label", "text")
	c.Name:SetJustifyH("LEFT")
	c.Name:SetJustifyV("TOP")
	c.Name:SetWordWrap(true)
	c.Desc = para(c, "note", "textMuted", 100, 3)
	c:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	c:SetScript("OnClick", ns.Hook("click Welcome c", function(self, button)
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
	g.Title = para(p, "body", "text", CW, 2)
	g.Title:SetText(spec.title)
	if spec.note then
		g.Note = para(p, "note", "textMuted", CW, 3)
		g.Note:SetText(spec.note)
	end
	F.Groups[#F.Groups + 1] = g
	return g
end

-- Shows group g or hides it; shown, lays it out from y. -> the y under it.
-- spec.rows: one card per row across the page, the ring on its middle, the
-- name on one line and its line under it (a few long choices read better
-- stacked than squeezed side by side).
local function layGroup(g, y, shown)
	local list = shown and g.spec.choices() or {}
	shown = shown and #list > 0
	g.Title:SetShown(shown)
	if g.Note then g.Note:SetShown(shown) end
	for i = shown and #list + 1 or 1, #g.cards do g.cards[i]:Hide() end
	if not shown then return y end
	place(g.Title, 0, y)
	y = y + g.Title:GetStringHeight() + 4
	if g.Note then
		place(g.Note, 0, y)
		y = y + g.Note:GetStringHeight()
	end
	y = y + 10
	local perRow = g.spec.rows and 1 or min(OPTION_PER_ROW, #list)
	local cw = floor((CW - OPTION_GAP * (perRow - 1)) / perRow)
	local textX = g.spec.rows and OPTION_TEXT_X or OPTION_PAD
	local gap = g.spec.rows and 6 or OPTION_GAP
	local rowTop, rowH = y, 0
	for i, ch in ipairs(list) do
		local c = g.cards[i] or optionCard(g)
		g.cards[i] = c
		c.psValue = ch.value
		c.Name:SetText(ch.name)
		c.Name:SetWidth(cw - OPTION_TEXT_X - OPTION_PAD)
		c.Desc:SetText(ch.desc or "")
		c.Desc:SetWidth(cw - textX - OPTION_PAD)
		c.Desc:SetShown(ch.desc ~= nil)
		local nameH = c.Name:GetStringHeight()
		c.Name:ClearAllPoints()
		c.Name:SetPoint("TOPLEFT", c, "TOPLEFT", OPTION_TEXT_X, -OPTION_PAD)
		c.Ring:ClearAllPoints()
		-- The ring on the name's first line.
		local _, size = c.Name:GetFont()
		c.Desc:ClearAllPoints()
		c.Desc:SetPoint("TOPLEFT", c, "TOPLEFT", textX, -(OPTION_PAD + nameH + (g.spec.rows and 2 or 4)))
		c.psH = OPTION_PAD + nameH + (ch.desc and (g.spec.rows and 2 or 4) + c.Desc:GetStringHeight() or 0) + OPTION_PAD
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
		place(c, col * (cw + gap), rowTop)
		c:SetWidth(cw)
		rowH = max(rowH, c.psH)
		c:Show()
		-- Every card of a row as tall as its tallest.
		if col == perRow - 1 or i == #list then
			for k = i - col, i do g.cards[k]:SetHeight(rowH) end
		end
		paintOption(c)
	end
	return rowTop + rowH
end

-- Scheme cards: a small window in that scheme's colours (the sidebar strip,
-- the ground, the sky along its top, a title and a line, the selection bar
-- and the primary button), the name under it; the chosen one in a 1px
-- accent outline. The scheme's own colours come from Theme.SCHEMES;
-- EllesmereUI derives its grounds from its panel, shown as they are while
-- it is in use.
local SCHEME_GAP, PREVIEW_H, SCHEME_NAME_H = 12, 44, 24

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
	c.Bar:SetVertexColor(ar, ag, ab, 1)
	local on = Theme.SchemeKey() == c.psValue
	c.psSelected = on
	if on then paintOutline(c, ar, ag, ab, 1) else paintOutline(c, Theme.Wash("border")) end
	-- The pick: the accent outline and an accent edge along the card's foot.
	c.Sel:SetShown(on)
	c.Sel:SetVertexColor(ar, ag, ab, 1)
	W.Color(c.Name, on and "text" or "textDim")
end

local function schemeCard(p)
	local c = CreateFrame("Button", nil, p)
	W.Hover(c)
	outline(c)
	c.Side = solid(c, "BORDER", 0)
	c.Side:SetPoint("TOPLEFT", c, "TOPLEFT", 5, -5)
	c.Side:SetSize(22, PREVIEW_H)
	c.Ground = solid(c, "BORDER", 0)
	c.Ground:SetPoint("TOPLEFT", c.Side, "TOPRIGHT", 0, 0)
	c.Ground:SetPoint("TOPRIGHT", c, "TOPRIGHT", -5, -5)
	c.Ground:SetHeight(PREVIEW_H)
	c.Sky = solid(c, "BORDER", 1)
	c.Sky:SetPoint("TOPLEFT", c.Ground, "TOPLEFT", 0, 0)
	c.Sky:SetPoint("TOPRIGHT", c.Ground, "TOPRIGHT", 0, 0)
	c.Sky:SetHeight(9)
	c.Line1 = solid(c, "ARTWORK", 0)
	c.Line1:SetSize(52, 3)
	c.Line1:SetPoint("TOPLEFT", c.Ground, "TOPLEFT", 8, -14)
	c.Line2 = solid(c, "ARTWORK", 0)
	c.Line2:SetPoint("TOPLEFT", c.Ground, "TOPLEFT", 8, -21)
	c.Line2:SetHeight(2)
	c.Bar = solid(c, "ARTWORK", 1)
	c.Bar:SetSize(2, 12)
	c.Bar:SetPoint("TOPLEFT", c.Ground, "TOPLEFT", 0, -12)
	c.Button = solid(c, "ARTWORK", 0)
	c.Button:SetSize(18, 5)
	c.Button:SetPoint("BOTTOMRIGHT", c.Ground, "BOTTOMRIGHT", -5, 4)
	c.Name = W.Text(c, "label", "textDim")
	c.Sel = solid(c, "OVERLAY", 2)
	c.Sel:SetPoint("BOTTOMLEFT", c, "BOTTOMLEFT", 0, 0)
	c.Sel:SetPoint("BOTTOMRIGHT", c, "BOTTOMRIGHT", 0, 0)
	c.Sel:SetHeight(2)
	c.Name:SetPoint("TOPLEFT", c.Side, "BOTTOMLEFT", 3, 0)
	c.Name:SetPoint("TOPRIGHT", c.Ground, "BOTTOMRIGHT", -3, 0)
	c.Name:SetHeight(SCHEME_NAME_H)
	c.Name:SetJustifyH("LEFT")
	c.Name:SetWordWrap(false)
	-- Click applies it live; right-click puts the default back.
	c:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	c:SetScript("OnClick", ns.Hook("click Welcome c", function(self, button)
		if button == "RightButton" then ns.Set("ui.scheme", nil) else ns.Set("ui.scheme", self.psValue) end
	end))
	return c
end

-- The scheme cards (Theme.SchemeChoices) on page p, for the look page.
local function buildSchemes(p)
	F.Schemes = {}
	p.SchemeTitle = W.Text(p, "body", "text")
	p.SchemeTitle:SetJustifyH("LEFT")
	p.SchemeTitle:SetText(L["Colour scheme"])
end

-- Shows the scheme cards in the column at x0, `w` wide, from y, `cols` to a
-- row, or hides them. -> the y under them
local laySchemes
do
	local SCHEME_INNER_H, SCHEME_ROW_GAP = 32, 6
	function laySchemes(p, x0, y, w, shown, cols)
		p.SchemeTitle:SetShown(shown)
		local choices = shown and Theme.SchemeChoices() or {}
		local n = #choices
		for i = n + 1, #F.Schemes do F.Schemes[i]:Hide() end
		if n == 0 then return y end
		place(p.SchemeTitle, x0, y)
		y = y + p.SchemeTitle:GetStringHeight() + 8
		cols = min(cols, n)
		local cw = floor((w - SCHEME_GAP * (cols - 1)) / cols)
		local ch_ = 5 + SCHEME_INNER_H + SCHEME_NAME_H
		for i, ch in ipairs(choices) do
			local c = F.Schemes[i] or schemeCard(p)
			F.Schemes[i] = c
			c.psValue = ch.value
			c.Name:SetText(ch.text)
			W.FitText(c.Name, cw - 16)
			c:SetSize(cw, ch_)
			c.Side:SetHeight(SCHEME_INNER_H)
			c.Ground:SetHeight(SCHEME_INNER_H)
			-- The title line and the text line inside a card as narrow as it is.
			c.Line1:SetWidth(min(52, floor((cw - 10 - 22) * 0.6)))
			c.Line2:SetWidth(floor((cw - 10 - 22) * 0.8))
			local col, row = (i - 1) % cols, floor((i - 1) / cols)
			place(c, x0 + col * (cw + SCHEME_GAP), y + row * (ch_ + SCHEME_ROW_GAP))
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

-- A setting's value when it is one of `list`, else `default`.
local function oneOf(path, list, default)
	local v = ns.Get(path)
	for _, x in ipairs(list) do if v == x then return v end end
	return default
end

-- 2. Targeting -------------------------------------------------------------------

-- The target button (QoL/Buttons.lua), with QoL loaded.
local function targetShown()
	return ns.GetDefault("qol.targetButton") ~= nil
end

-- How the target button helps: "list" (its list of names), "simple" (the
-- one button) or "key" (no button: the step key alone).
local function targetWay()
	if not ns.Get("qol.targetButton") then return "key" end
	return ns.Get("qol.targetSimple") and "simple" or "list"
end

local function targetName(way)
	if way == "key" then return L["Just a key"] end
	if way == "simple" then return L["One button"] end
	return L["A list of names"]
end

-- The step button's key in the game's short form ("S-T"), or nil while unbound.
local function stepKey()
	local B = ns.QoL and ns.QoL.Buttons
	if not (B and B.KeyText and B.BindingKey) then return nil end
	return B.KeyText(B.BindingKey("CLICK PolestarStepButton:LeftButton"))
end

-- The pictures: two names of Tirisfal Glades from the game's data (as the
-- settings' Buttons page names them) with their counts, as the list's rows;
-- the one square button beside the name it targets next; the step key's
-- keycap.
local function nameRow(m, y, w, name, count)
	local r = CreateFrame("Frame", nil, m)
	r:SetSize(w, 18)
	r:SetPoint("TOP", m, "TOP", 0, -y)
	W.Fill(r, "bg", "BACKGROUND", -4)
	outline(r)
	W.Painter(r, function(self) paintOutline(self, Theme.Wash("border")) end)
	r.Face = W.Tex(r, "ARTWORK", "icon-kill", "danger")
	r.Face:SetSize(10, 10)
	r.Face:SetPoint("LEFT", r, "LEFT", 5, 0)
	r.Count = W.Text(r, "caption", "textMuted")
	r.Count:SetPoint("RIGHT", r, "RIGHT", -5, 0)
	r.Count:SetText(count)
	r.Name = W.Text(r, "small", "danger")
	r.Name:SetPoint("LEFT", r.Face, "RIGHT", 5, 0)
	r.Name:SetPoint("RIGHT", r.Count, "LEFT", -4, 0)
	r.Name:SetJustifyH("LEFT")
	r.Name:SetWordWrap(false)
	r.Name:SetText(name)
	return r
end

local function listMini(m, mw)
	nameRow(m, 28, mw - 24, L["Rot Hide Mongrel"], "2/5")
	nameRow(m, 50, mw - 24, L["Scarlet Warrior"], "4/10")
end

local function simpleMini(m, mw)
	local b = CreateFrame("Frame", nil, m)
	b:SetSize(30, 30)
	b:SetPoint("LEFT", m, "LEFT", 16, 0)
	W.Fill(b, "bg", "BACKGROUND", -4)
	outline(b)
	W.Painter(b, function(self)
		local r, g, bl = Theme.Accent()
		paintOutline(self, r, g, bl, 1)
	end)
	b.Glyph = W.Tex(b, "ARTWORK", "qol-target", "accent")
	b.Glyph:SetSize(18, 18)
	b.Glyph:SetPoint("CENTER", b, "CENTER", 0, 0)
	local n = W.Text(m, "small", "danger")
	n:SetPoint("LEFT", b, "RIGHT", 8, 0)
	n:SetWidth(mw - 16 - 30 - 8 - 10)
	n:SetJustifyH("LEFT")
	n:SetWordWrap(false)
	n:SetText(L["Rot Hide Mongrel"])
end

local function keyMini(m, mw)
	local k = CreateFrame("Frame", nil, m)
	k:SetHeight(30)
	k:SetPoint("CENTER", m, "CENTER", 0, 0)
	W.Fill(k, "panel", "BACKGROUND", -4)
	outline(k)
	k.Edge = solid(k, "BORDER", 3)
	k.Edge:SetPoint("BOTTOMLEFT", k, "BOTTOMLEFT", 0, 0)
	k.Edge:SetPoint("BOTTOMRIGHT", k, "BOTTOMRIGHT", 0, 0)
	k.Edge:SetHeight(3)
	W.Painter(k, function(self)
		paintOutline(self, Theme.Wash("border"))
		self.Edge:SetVertexColor(Theme.Wash("border"))
	end)
	k.Text = W.Text(k, "label", "text")
	k.Text:SetPoint("CENTER", k, "CENTER", 0, 1)
	k.Text:SetWordWrap(false)
	k.psMax = mw - 20
	return k
end

-- The keycap shows the step key as bound now, else the binding's name.
local function paintKeyMini(k)
	k.Text:SetWidth(0)
	k.Text:SetText(stepKey() or L["Use the step button"])
	local tw = min(W.TextWidth(k.Text), k.psMax - 24)
	k.Text:SetWidth(tw)
	k:SetWidth(tw + 24)
end

PAGES[#PAGES + 1] = {
	key = "targeting",
	stop = function() return L["Targeting"] end,
	shown = function() return full and targetShown() end,
	build = function(P)
		compactHero(P.Hero, L["How should targeting work?"],
			L["Steps name the creatures and people to find. Polestar can put them one click away."], true)
		local p = P.Body
		local pk = { key = "targeting", cards = {}, chosen = targetWay,
			choose = function(v)
				ns.Batch(function()
					ns.Set("qol.targetButton", v ~= "key")
					if v ~= "key" then ns.Set("qol.targetSimple", v == "simple") end
				end)
			end }
		F.Picks.targeting = pk
		local w = floor((CW - PICK_GAP * 2) / 3)
		local list = pickCard(p, pk, w, { value = "list", name = L["A list of names"], badge = L["Popular"],
			desc = L["A row for each name the step needs, with its face and count. Click one to target it."] })
		listMini(list.Media.Art, w - 12)
		local one = pickCard(p, pk, w, { value = "simple", name = L["One button"],
			desc = L["One small square. Each click targets the next name the step needs."] })
		simpleMini(one.Media.Art, w - 12)
		local key = pickCard(p, pk, w, { value = "key", name = L["Just a key"],
			desc = (L["No button on screen. The key \"%s\" (Key Bindings, Polestar) targets the same names."]):format(L["Use the step button"]) })
		p.KeyCap = keyMini(key.Media.Art, w - 12)
		p.Keep = para(p, "note", "textMuted", CW, 3)
		p.Keep:SetText(L["Marks and pings for your group are in Settings, Targeting."])
	end,
	layout = function(P)
		local heroH = layoutCompactHero(P.Hero)
		local p = P.Body
		paintKeyMini(p.KeyCap)
		local y = layPicks(F.Picks.targeting, 0) + 14
		place(p.Keep, 0, y)
		return heroH, y + p.Keep:GetStringHeight()
	end,
	title = function(P) return P.Hero.Title:GetText() end,
}

-- 3. Helpers ---------------------------------------------------------------------

-- The chores' settings come with QoL.
local function helpersShown()
	return ns.GetDefault("qol.skipGossip") ~= nil
end

-- The chores, as switch tiles: { icon, keys }; a tile is on while every key
-- is, and a click writes them all. Their words: helperWords, in this order.
local HELPERS = {
	{ icon = "icon-accept", keys = { "behavior.autoAccept", "behavior.autoTurnin" } },
	{ icon = "icon-talk", keys = { "qol.skipGossip", "qol.stepGossip" } },
	{ icon = "bolt", keys = { "qol.instantQuestText" } },
	{ icon = "icon-treasure", keys = { "qol.fastLoot" } },
	{ icon = "icon-sell", keys = { "qol.sellJunk" } },
	{ icon = "icon-repair", keys = { "qol.autoRepair" } },
	{ icon = "qol-upgrade", keys = { "qol.rewardEquip" } },
	{ icon = "icon-fly", keys = { "qol.flightAutoTake" } },
}

-- Each chore's name and line, read as the page builds.
local function helperWords()
	return {
		{ L["Accept and turn in"], L["The route's quests, as you reach them."] },
		{ L["Skip NPC chat"], L["Picks the chat line the step needs."] },
		{ L["Instant quest text"], L["Quest text shows whole at once."] },
		{ L["Fast loot"], L["Loots the moment the window opens."] },
		{ L["Sell junk"], L["Grey items go at any vendor."] },
		{ L["Repair"], L["Mends your gear at any repairer."] },
		{ L["Wear upgrades"], L["Puts on a quest reward that is better."] },
		{ L["Take the guide's flight"], L["Flies on as the flight map opens."] },
	}
end

-- A tile is left out while one of its settings is not loaded.
local function helperShown(h)
	for _, k in ipairs(h.keys) do
		if ns.GetDefault(k) == nil then return false end
	end
	return true
end

local function helperOn(h)
	for _, k in ipairs(h.keys) do
		if not ns.Get(k) then return false end
	end
	return true
end

-- The tiles on, of those shown. -> on, shown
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

-- A tile: the chore's icon, its name and line (two lines at most), On or
-- Off on the right; lit (the selected wash, the accent outline and icon)
-- while on. Every tile is as tall as the tallest, TILE_H at least.
local TILE_GAP, TILE_H, TILE_PAD, TILE_TEXT_X = 8, 50, 9, 12 + 18 + 10

local function paintTile(t)
	local on = helperOn(t.psHelper)
	t.psOn = on
	t.Fill:SetShown(on)
	if on then
		local r, g, b = Theme.Accent()
		paintOutline(t, r, g, b, 1)
	else
		paintOutline(t, Theme.Wash("border"))
	end
	W.Color(t.Icon, on and "accent" or "textMuted")
	W.Color(t.Name, on and "text" or "textDim")
	t.State:SetText(on and L["On"] or L["Off"])
	W.Color(t.State, on and "accent" or "textMuted")
end

local function helperTile(p, h, name, desc)
	local t = CreateFrame("Button", nil, p)
	t.psHelper = h
	W.Fill(t, "panel", "BACKGROUND", -7)
	t.Fill = solid(t, "BACKGROUND", -6)
	t.Fill:SetAllPoints(t)
	W.Hover(t)
	outline(t)
	t.Icon = W.Tex(t, "ARTWORK", h.icon, "textMuted")
	t.Icon:SetSize(18, 18)
	t.Icon:SetPoint("LEFT", t, "LEFT", 12, 0)
	t.State = W.Text(t, "caption", "textMuted")
	t.State:SetPoint("RIGHT", t, "RIGHT", -12, 0)
	t.Name = W.Text(t, "label", "text")
	t.Name:SetJustifyH("LEFT")
	t.Name:SetWordWrap(false)
	t.Name:SetText(name)
	t.Desc = W.Text(t, "note", "textMuted")
	t.Desc:SetJustifyH("LEFT")
	t.Desc:SetWordWrap(true)
	t.Desc:SetMaxLines(2)
	t.Desc:SetText(desc)
	t:SetScript("OnClick", ns.Hook("click Welcome t", function(self)
		local v = not helperOn(self.psHelper)
		ns.Batch(function()
			for _, k in ipairs(self.psHelper.keys) do ns.Set(k, v) end
		end)
	end))
	W.Painter(t, function(self)
		self.Fill:SetVertexColor(Theme.Wash("selected"))
		paintTile(self)
	end)
	return t
end

-- Sets tile t `tw` wide: its name and line between the icon and the wider
-- of On and Off. -> the height its text needs
local function sizeTile(t, tw)
	t:SetWidth(tw)
	t.State:SetText(L["Off"])
	local sw = W.TextWidth(t.State)
	t.State:SetText(L["On"])
	sw = max(sw, W.TextWidth(t.State))
	local textW = tw - TILE_TEXT_X - 12 - sw - 8
	t.Name:SetWidth(textW)
	t.Desc:SetWidth(textW)
	paintTile(t)
	return TILE_PAD + t.Name:GetStringHeight() + 2 + t.Desc:GetStringHeight() + TILE_PAD
end

-- Tile t `th` tall, its two lines centred in it.
local function layTile(t, th)
	t:SetHeight(th)
	local top = floor((th - t.Name:GetStringHeight() - 2 - t.Desc:GetStringHeight()) / 2 + 0.5)
	t.Name:ClearAllPoints()
	t.Name:SetPoint("TOPLEFT", t, "TOPLEFT", TILE_TEXT_X, -top)
	t.Desc:ClearAllPoints()
	t.Desc:SetPoint("TOPLEFT", t.Name, "BOTTOMLEFT", 0, -2)
end

-- The play style the settings match now, over the tiles.
local function paintStyleLine(p)
	p.Style:SetText((L["Play style: %s"]):format(colored("text", styleName(ns.Automation.StyleOf()))))
end

PAGES[#PAGES + 1] = {
	key = "helpers",
	stop = function() return L["Helpers"] end,
	shown = function() return full and helpersShown() end,
	build = function(P)
		compactHero(P.Hero, L["Let Polestar do the chores?"], L["Lit ones are on. Click any to switch it."], true)
		local p = P.Body
		F.HelpersPage = p
		p.Style = para(p, "note", "textMuted", CW, 3)
		F.Tiles = {}
		local words = helperWords()
		for i, h in ipairs(HELPERS) do F.Tiles[i] = helperTile(p, h, words[i][1], words[i][2]) end
	end,
	layout = function(P)
		local heroH = layoutCompactHero(P.Hero)
		local p = P.Body
		paintStyleLine(p)
		place(p.Style, 0, 0)
		local y = p.Style:GetStringHeight() + 12
		local tw = floor((CW - TILE_GAP) / 2)
		local shown, th = {}, TILE_H
		for _, t in ipairs(F.Tiles) do
			local on = helperShown(t.psHelper)
			t:SetShown(on)
			if on then
				shown[#shown + 1] = t
				th = max(th, math.ceil(sizeTile(t, tw)))
			end
		end
		for k, t in ipairs(shown) do
			layTile(t, th)
			place(t, ((k - 1) % 2) * (tw + TILE_GAP), y + floor((k - 1) / 2) * (th + TILE_GAP))
		end
		return heroH, y + math.ceil(#shown / 2) * (th + TILE_GAP) - TILE_GAP
	end,
	title = function(P) return P.Hero.Title:GetText() end,
}

-- 4. Your look -------------------------------------------------------------------

-- What the window and the gamepad need of the look page.
local loadLooks, previewLook, paintLookRow
do
	-- The looks (ui.skin): Theme.SkinChoices, the built-ins and then the skin
	-- addons (which it loads), as picture cards in two groups (Built in, then
	-- the concept looks the skin addons bring), six to a row: each the look's
	-- own guide window in miniature, drawn by the settings' skin picker
	-- (Theme.DrawSkinCard, Polestar_Options, as the Theme page draws its
	-- cards), its name under it; the one in use in the accent outline with an
	-- accent edge along its foot. Over them, the live preview: the look under
	-- the pointer or the gamepad's focus, else the one in use, large (the
	-- guide window with a step, the arrow and a button, in the scheme in use),
	-- its name and what it is beside it. Without that addon the window itself
	-- shows the look once picked. None of it loads before the page first
	-- shows: the grid keeps room for three rows, so the window's height does
	-- not wait for it. A click puts the look on, and every Polestar window,
	-- this one with it, wears it at once; right-click (or the gamepad's Y)
	-- puts the house look back.
	local PREVIEW_W, PREVIEW_ART_H = 256, 144
	local SIDE_X = PREVIEW_W + 20
	local LOOK_COLS, LOOK_GAP, LOOK_THUMB_H, LOOK_NAME_H, LOOK_RESERVE = 6, 8, 40, 20, 1
	local LOOK_W = floor((CW - LOOK_GAP * (LOOK_COLS - 1)) / LOOK_COLS)
	local LOOK_H = 4 + LOOK_THUMB_H + LOOK_NAME_H

	-- What each built-in look is; a skin addon says it itself (its desc).
	local LOOK_LINES = {
		polestar = L["Polestar's own: a night sky, gold accents."],
		halo = L["No frame, a soft dark veil."],
		hearth = L["An inn by the fire: warm wood, ember light, parchment text."],
		forever = L["Forever's own art: bronze metal frames."],
		blizzard = L["The game's frames in their modern art."],
		classic = L["The original game's frames."],
	}

	local looksLoaded = false

	-- The looks and the settings' skin picker, loaded once (out of combat: an
	-- addon loads nowhere near a fight; the window steps aside for one anyway).
	function loadLooks()
		if looksLoaded or inCombat() then return end
		looksLoaded = true
		if UI.LoadOptions then pcall(UI.LoadOptions) end
	end

	-- The look in use (a saved look whose addon is gone draws the house look).
	local function lookInUse()
		return Theme.SkinId and Theme.SkinId() or Theme.SkinKey()
	end

	-- Draws look `id` in the preview, with its name and line under it (once:
	-- a look already drawn there stays, its skin repainting it as it changes).
	function previewLook(p, id)
		if not (p.Preview and id) or p.psPreviewed == id then return end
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

	-- Off a look's card the preview goes back to the look in use LOOK_GRACE
	-- later, unless the pointer lands on another card first: crossing the gap
	-- between two cards draws the next look once, without flashing back.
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

	-- A look's card: its miniature over its name.
	local function lookRow(p)
		local r = CreateFrame("Button", nil, p)
		r:SetSize(LOOK_W, LOOK_H)
		W.Fill(r, "panel", "BACKGROUND", -6)
		W.Hover(r)
		outline(r)
		r.Art = CreateFrame("Frame", nil, r)
		r.Art:SetPoint("TOPLEFT", r, "TOPLEFT", 4, -4)
		r.Art:SetSize(LOOK_W - 8, LOOK_THUMB_H)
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
		r:SetScript("OnClick", ns.Hook("click Welcome r", function(self, button)
			if button == "RightButton" then ns.Set("ui.skin", nil) else ns.Set("ui.skin", self.psLook) end
			previewLook(p, lookInUse())
		end))
		-- The pointer previews a look before it is picked.
		r:HookScript("OnEnter", function(self) lookEntered(p, self.psLook) end)
		r:HookScript("OnLeave", function() lookLeft(p) end)
		W.Painter(r, function(self) if self.psLook then paintLookRow(self) end end)
		return r
	end

	-- The gamepad's button names (gamepad.glyphs), while a gamepad is in use.
	local function gamepadShown()
		local G = ns.Gamepad
		return G ~= nil and G.IsActive ~= nil and G.IsActive() and ns.GetDefault("gamepad.glyphs") ~= nil
	end

	PAGES[#PAGES + 1] = {
		key = "look",
		stop = function() return L["Look"] end,
		shown = function() return full end,
		build = function(P)
			compactHero(P.Hero, L["Your look"],
				L["Every Polestar window wears it, this one too. Colours, fonts and each look's versions are in Settings, Theme."], true)
			local p = P.Body
			F.LookPage = p
			F.Skins = {}
			-- The preview: the look drawn as the settings' Theme page draws it.
			p.Preview = CreateFrame("Frame", nil, p)
			p.Preview:SetSize(PREVIEW_W, PREVIEW_ART_H)
			outline(p.Preview)
			p.Preview.Ground = solid(p.Preview, "BACKGROUND", -7)
			p.Preview.Ground:SetAllPoints(p.Preview)
			p.Preview.Art = CreateFrame("Frame", nil, p.Preview)
			p.Preview.Art:SetPoint("TOPLEFT", p.Preview, "TOPLEFT", 1, -1)
			p.Preview.Art:SetSize(PREVIEW_W - 2, PREVIEW_ART_H - 2)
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
			p.PreviewLine = para(p, "note", "textDim", CW - SIDE_X, 3)
			p.PreviewHint = para(p, "note", "textMuted", CW - SIDE_X, 3)
			p.PreviewHint:SetText(L["Point at a look to see it here; click it to wear it."])
			p.BuiltTitle = W.Text(p, "caption", "textMuted")
			p.BuiltTitle:SetText(L["Built in"])
			-- The concept looks the skin addons bring stay in Settings, Theme
			-- (the one in use shows with the built-ins).
			p.MoreLooks = para(p, "note", "textMuted", CW, 2)
			p.MoreLooks:SetText(L["More concept looks are in Settings, Theme."])
			buildSchemes(p)
			F.Glyphs = optionGroup(p, { title = L["Button names"],
				note = L["The names and shapes Polestar shows for your gamepad's buttons. Automatic reads them off the gamepad."],
				get = function() return oneOf("gamepad.glyphs", { "auto", "xbox", "playstation" }, "auto") end,
				set = function(v) ns.Set("gamepad.glyphs", v) end,
				choices = function()
					return {
						{ value = "auto", name = L["Automatic"] },
						{ value = "xbox", name = L["Xbox (A, B, X, Y)"] },
						{ value = "playstation", name = L["PlayStation (shapes)"] },
					}
				end })
			-- The guide window's layout: Polestar's own, or one a layout addon
			-- brings (Theme.LayoutPresets; it loads when picked). Shown only
			-- with one installed.
			F.LayoutPick = optionGroup(p, { title = L["Guide window layout"],
				note = L["How the guide window lays out the step. More in Settings, Guide window, Presets."],
				get = function() return Theme.LayoutId and Theme.LayoutId() or "" end,
				set = function(v)
					if not Theme.SetLayout then return end
					local ok = pcall(Theme.SetLayout, v ~= "" and v or nil)
					local lp = ok and v ~= "" and F.LayoutPick.psStage and F.LayoutPick.psStage[v]
					if lp and ns.Print then ns.Print(string.format(L["%s: /reload after picking it."], lp)) end
				end,
				choices = function()
					local list = Theme.LayoutPresets and Theme.LayoutPresets() or {}
					if #list == 0 then return {} end
					local out = { { value = "", name = L["Polestar"], desc = L["The step card, Up next under it."] } }
					F.LayoutPick.psStage = {}
					for _, lp in ipairs(list) do
						local stage = lp.stage == "beta" and L["Beta"] or lp.stage == "alpha" and L["Alpha"] or nil
						if stage then F.LayoutPick.psStage[lp.id] = lp.label end
						out[#out + 1] = { value = lp.id, name = stage and string.format("%s (%s)", lp.label, stage) or lp.label, desc = known(lp.help) }
					end
					return out
				end })
		end,
		layout = function(P)
			local heroH = layoutCompactHero(P.Hero)
			local p = P.Body
			place(p.Preview, 0, 0)
			p.PreviewName:SetWidth(CW - SIDE_X)
			if looksLoaded then previewLook(p, lookInUse()) end
			local sy = 6
			place(p.PreviewName, SIDE_X, sy)
			sy = sy + p.PreviewName:GetStringHeight() + 6
			place(p.PreviewLine, SIDE_X, sy)
			sy = sy + p.PreviewLine:GetStringHeight() + 12
			-- Beside the preview under the name: the colour scheme, the house
			-- look's alone (a skin that brings its own ground colours leaves a
			-- scheme nothing to change); else how the cards work.
			local house = Theme.SkinKey() == "polestar" and not (Theme.SkinScheme and Theme.SkinScheme()) and not Theme.SkinToken("bg")
			p.PreviewHint:SetShown(not house)
			place(p.PreviewHint, SIDE_X, sy)
			sy = house and laySchemes(p, SIDE_X, sy, CW - SIDE_X, true, 3) or laySchemes(p, SIDE_X, sy, CW - SIDE_X, false, 3) + p.PreviewHint:GetStringHeight()
			local y = max(PREVIEW_ART_H, sy) + 16
			-- The cards, once the page has shown (the looks load then): the
			-- built-ins (and a concept look in use), then a line on the others.
			local choices = looksLoaded and Theme.SkinChoices() or {}
			local list, more = {}, false
			local using = lookInUse()
			for _, ch in ipairs(choices) do
				if not ch.addon or ch.value == using then list[#list + 1] = ch else more = true end
			end
			local top = y
			p.BuiltTitle:SetShown(#list > 0)
			if #list > 0 then
				place(p.BuiltTitle, 0, y)
				y = y + 18
				for k, ch in ipairs(list) do
					local r = F.Skins[k] or lookRow(p)
					F.Skins[k] = r
					r.psLook = ch.value
					r.Name:SetText(ch.text)
					W.FitText(r.Name, LOOK_W - 12)
					local col, row = (k - 1) % LOOK_COLS, floor((k - 1) / LOOK_COLS)
					place(r, col * (LOOK_W + LOOK_GAP), y + row * (LOOK_H + LOOK_GAP))
					if Theme.DrawSkinCard and r.psDrawn ~= ch.value then
						r.psDrawn = ch.value
						-- fit: the whole window shrunk to the thumbnail, not the
						-- Theme page's crop at a legible scale.
						pcall(Theme.DrawSkinCard, r.Art, ch.value, nil, true)
					end
					r:Show()
					paintLookRow(r)
				end
				y = y + math.ceil(#list / LOOK_COLS) * (LOOK_H + LOOK_GAP) - LOOK_GAP + 8
			end
			for k = #list + 1, #F.Skins do F.Skins[k]:Hide() end
			-- Room for the grid before the looks load, so the height does not wait for them.
			y = max(y, top + LOOK_RESERVE * (LOOK_H + LOOK_GAP) + 18 + 8)
			p.MoreLooks:SetShown(more)
			if more then
				place(p.MoreLooks, 0, y)
				y = y + p.MoreLooks:GetStringHeight() + 12
			end
			y = layGroup(F.LayoutPick, y + 6, true)
			if gamepadShown() then
				y = layGroup(F.Glyphs, y + 32, true)
			else
				layGroup(F.Glyphs, y, false)
			end
			return heroH, y
		end,
		title = function(P) return P.Hero.Title:GetText() end,
	}
end

-- 5. Start -----------------------------------------------------------------------

-- The guide Start guide opens (Engine.StartingGuide, else the suggestion),
-- and whether the guide window shows it already.
local function startingGuide()
	local G, E = ns.Guides, ns.Engine
	local id = E and E.StartingGuide and E.StartingGuide() or (G and G.Suggest and G.Suggest())
	local open = id and E and E.GetGuide and E.GetGuide()
	return id, type(open) == "table" and open.id == id
end

local function startSuggested()
	local E = ns.Engine
	if styleNow() == "free" then
		close()
		ns.Free.Toggle()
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

-- A note under a hairline: its glyph, a heading, its line, a link on the
-- right if any.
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

-- Lays note `n` out on page `p` from `y` down (its hairline at `y`), shown
-- or not. -> the y under it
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

-- A row of the last page's summary: a page's name, its answer, and a
-- Change link back to it. value() -> the answer, or nil to leave the row
-- out (its page not on offer).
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
	-- Change opens that page with every page (a later character's showing too).
	r.Change = W.Link(r, L["Change"], function()
		full = true
		jump(page)
	end)
	r.Change.psTip = nil -- it opens the page, nothing to copy
	r.Change:SetPoint("RIGHT", r, "RIGHT", 0, 0)
	return r
end

-- The look in use, by name.
local function lookName()
	local id = Theme.SkinId and Theme.SkinId() or Theme.SkinKey()
	local info = Theme.SkinInfo and Theme.SkinInfo(id)
	return info and known(info.name) or id
end

PAGES[#PAGES + 1] = {
	key = "finish",
	stop = function() return L["Start"] end,
	build = function(P)
		local h = P.Hero
		h:SetHeight(START_H)
		-- The suggested guide's painting fills the hero; without one the
		-- band stands in and the emblem keeps its place on the right.
		h.Art = UI.ZoneArt.Create(h, INNER, START_H, "bg")
		h.Art.psZoom = 1.3
		h.Art:SetPoint("TOPLEFT", h, "TOPLEFT", 0, 0)
		h.Art.Band:ClearAllPoints() -- the stand-in at its own 1:1 height
		h.Art.Band:SetPoint("TOPLEFT", h.Art, "TOPLEFT", 0, 0)
		h.Art.Band:SetPoint("TOPRIGHT", h.Art, "TOPRIGHT", 0, 0)
		h.Art.Band:SetHeight(BAND_H)
		h.Art.Rule:Hide()
		-- The corner the title sits in, darker.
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
		dipper(h.Sky, 400, 52, 0.62, -8)
		emblem(h.Sky, 40, SIDE_X, SIDE_Y, 120, 44)
		h.Text = CreateFrame("Frame", nil, h)
		h.Text:SetAllPoints(h)
		h.Text:SetFrameLevel(h.Sky:GetFrameLevel() + 1)
		h.Title = para(h.Text, "hero", "text", CW, 2)
		h.Chip = W.Chip(h.Text)
		h.For = W.Text(h.Text, "body", "textDim")
		h.For:SetWordWrap(true) -- a second line where the chip leaves too little room
		h.For:SetJustifyH("LEFT")

		local p = P.Body
		p.Pitch = para(p, "body", "textDim", CW, 5)
		-- You're all set (a later character: welcome back) over a row per
		-- page with its answer and a Change link back to it.
		p.Glyph = W.Tex(p, "ARTWORK", "check", "success")
		p.Glyph:SetSize(16, 16)
		p.Head = para(p, "title", "text", CW, 3)
		p.Back = para(p, "note", "textDim", CW, 3)
		p.Back:SetText(L["Your setup comes with you. Start now, or change it first."])
		p.Rows = {
			sumRow(p, L["How you play"], "welcome", function() return styleName(styleNow()) end),
			sumRow(p, L["Targeting"], "targeting", function() return targetShown() and targetName(targetWay()) or nil end),
			sumRow(p, L["Helpers"], "helpers", function()
				if not helpersShown() then return nil end
				return (L["%d of %d on"]):format(helpersCount())
			end),
			sumRow(p, L["Look"], "look", lookName),
		}

		-- Where it all is later (Settings and its search, Install again), then
		-- one row of links: Settings, the Discord invite (the copy window
		-- holding it, since the game cannot open links), community guides.
		p.Later = para(p, "note", "textMuted", CW, 3)
		F.Settings = W.Link(p, L["Settings"], function()
			close()
			UI.ShowOptions()
		end)
		F.Settings.psTip = nil -- it opens the settings, nothing to copy
		F.Discord = W.Link(p, L["Join us on Discord"], function() UI.ShowDiscord() end)
		F.Discord.psTip = nil -- it opens the copy window itself
		F.Browse = W.Link(p, L["Community guides"], function()
			close()
			UI.ShowPicker()
		end)
		F.Browse.psTip = nil -- it opens the guide menu, nothing to copy
		p.Links = { F.Settings, F.Discord, F.Browse }
		p.Beta = noteRow(p, "flag", "warning", L["Our routes are still in beta"])
		p.Beta.Chip = W.Chip(p)
		p.Beta.Chip:SetPoint("LEFT", p.Beta.Head, "RIGHT", 8, 0)
	end,
	layout = function(P)
		local h, p = P.Hero, P.Body
		local id, g = suggested()
		-- The hero: the painting, or the band with the emblem and the Dipper.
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
		-- Centred on the chip, a wrapped line reaches above it: the title
		-- keeps its 8px over whichever is higher.
		local lift = max(0, (h.For:GetStringHeight() - W.CHIP_H) / 2)
		h.Title:ClearAllPoints()
		h.Title:SetPoint("TOPLEFT", h.Text, "TOPLEFT", EDGE, -(factY - lift - 8 - h.Title:GetStringHeight()))

		-- The page: the pitch, the answers, the notes.
		local y = 8
		local pitch = g and known(g.pitch)
		p.Pitch:SetShown(pitch ~= nil)
		if pitch then
			p.Pitch:SetText(pitch)
			place(p.Pitch, 0, y)
			y = y + p.Pitch:GetStringHeight() + 12
		end
		local name = known(playerInfo().name)
		local back = not full and name
		p.Glyph:SetShown(not back)
		p.Head:SetWidth(back and CW or CW - 24)
		p.Head:SetText(back and (L["Welcome back. %s plays like your other characters."]):format(name) or L["You're all set"])
		place(p.Glyph, 0, y + 2)
		place(p.Head, back and 0 or 24, y)
		y = y + p.Head:GetStringHeight() + 4
		p.Back:SetShown(back and true or false)
		if back then
			place(p.Back, 0, y)
			y = y + p.Back:GetStringHeight() + 4
		end
		y = y + 4
		-- The answers in one column after the widest name.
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
		y = y + 14

		local beta = ns.routesBeta and true or false
		p.Beta.Text:SetText((L["Played to the end in tests, but not yet by players. If a step is wrong, press %s in the guide window and tell us on Discord."]):format(cmd(L["Skip"])))
		y = layNote(p, p.Beta, y, beta)
		if beta then W.SetChip(p.Beta.Chip, ns.Upper(L["Beta"]), "warning") else p.Beta.Chip:Hide() end

		p.Later:SetText((L["Every choice here is in Settings, and its search finds any setting by name. Install opens again from there, or with %s."]):format(cmd("/polestar install")))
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
		-- Start Free mode with Free mode picked (or the style in use), until its tab is open.
		local free = styleNow() == "free"
		local _, open = startingGuide()
		if free then open = ns.Free.IsOn() end
		setChevronText(F.Start, free and L["Start Free mode"] or g and L["Start guide"] or L["Choose a guide"])
		F.Start.psOpen = open
		return START_H, y
	end,
	title = function(P) return P.Hero.Title:GetText() end,
}

-- The pages shown now, in order.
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

-- The hero settles 8px up as it fades in (on open).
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

-- Straight to page `key`, one of the pages shown.
function jump(key)
	if key == current then return end
	local from = current
	current = key
	render(from)
end

local DOT, DOT_ON, DOT_GAP = 4, 16, 6

-- A key's name in the client's language (the game's own), for the footer's tooltips.
local function keyName(key)
	local text = GetBindingText and GetBindingText(key)
	return type(text) == "string" and text ~= "" and text or key
end

-- The footer's main button: Continue, Start guide, or Finish.
local function primary()
	if F.Next:IsShown() then
		go(1)
	elseif F.Start:IsShown() then
		startSuggested()
	elseif F.Finish:IsShown() then
		close()
	end
end

-- Enter takes the footer's main button (a pick page has none: Enter goes
-- on there), Backspace goes back, a number key picks that card of a pick
-- page; every other key goes on to the game, Escape too (the game's close
-- of special windows closes this one). Never in a fight: the window steps
-- aside for one.
local function onKey(self, key)
	if inCombat() then return end
	local pk = F.Picks[current]
	local card = pk and key:match("^%d$") and pk.cards[tonumber(key)]
	local mine = key == "BACKSPACE" or card ~= nil
		or (key == "ENTER" and (F.Next:IsShown() or F.Start:IsShown() or F.Finish:IsShown()))
	if self.SetPropagateKeyboardInput then self:SetPropagateKeyboardInput(not mine) end
	if not mine then return end
	if key == "BACKSPACE" then
		go(-1)
	elseif card then
		pick(card)
	else
		primary()
	end
end

local function drag(frame)
	ns.DragWindow(frame, F)
end

local function build()
	F = CreateFrame("Frame", "PolestarWelcome", ns.UIParent)
	F.Groups = {} -- the option cards' groups (optionGroup), repainted as settings change
	F.Picks = {} -- the pick pages' cards (pickCard), by page key
	F:SetFrameStrata("DIALOG")
	F:SetToplevel(true)
	F:SetClampedToScreen(true)
	F:EnableMouse(true)
	F:SetMovable(true)
	F:SetWidth(WIDTH)
	-- Opaque: a setup read line by line, with nothing of the world (names over
	-- heads, the ground) showing through it as the windows' 94 % ground lets.
	F.psBgAlpha = 1
	F:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
	F:Hide()
	-- The title the game's looks write in the window's title bar.
	F.psTitle = L["Polestar Install"]
	Theme.Skin(F, "window")
	drag(F)

	-- Over the pages: the ✕ (with a dark disc of its own on a painting).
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
	-- The disc on the finish page's painting, while the close is the window's
	-- own (W.FrameClose: in the game's looks their frame's corner close).
	F.PlaceScrim = function()
		local finish = current == "finish" and F.pages and F.pages.finish
		F.CloseScrim:SetShown(finish and finish.Hero.psPainted and F.Close:IsShown() or false)
	end
	F.CloseScrim:Hide()
	F.Close:HookScript("OnShow", F.PlaceScrim)
	F.Close:HookScript("OnHide", F.PlaceScrim)
	W.FrameClose(F, F.Close)

	-- The footer: Back on the left (not on the first page), the stop's name
	-- over the step dots in the middle, the page's way on at the right: "Use
	-- the usual for the rest" on a pick page, Continue, or Start guide
	-- (Finish once it is open) on the last page. Each button says its key.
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
	F.Next = W.Button(foot, L["Continue"], function() go(1) end, { primary = true })
	chevron(F.Next)
	setChevronText(F.Next, L["Continue"])
	F.Next:SetPoint("RIGHT", foot, "RIGHT", -FOOT_PAD, 0)
	F.Next.psTip = L["Continue"]
	F.Next.psTipLines = { keyName("ENTER") }
	-- On a pick page: straight to the last page, writing nothing.
	F.Rest = W.Link(foot, L["Use the usual for the rest"], function() jump("finish") end)
	F.Rest.psTip = nil
	F.Rest:SetPoint("RIGHT", foot, "RIGHT", -FOOT_PAD, 0)
	F.Finish = W.Button(foot, L["Finish"], close, { primary = true })
	F.Finish:SetPoint("RIGHT", foot, "RIGHT", -FOOT_PAD, 0)
	F.Finish.psTip = L["Finish"]
	F.Finish.psTipLines = { L["Everything you chose works already, with no reload."], keyName("ENTER") }
	F.Start = W.Button(foot, L["Start guide"], startSuggested, { primary = true })
	chevron(F.Start)
	F.Start:SetPoint("RIGHT", foot, "RIGHT", -FOOT_PAD, 0)
	F.Step = W.Text(foot, "caption", "textDim")
	F.Dots = CreateFrame("Frame", nil, foot)
	F.Dots:SetHeight(DOT)
	F.Dots:SetPoint("CENTER", foot, "CENTER", 0, 0)
	F.Dots.list = {}
	-- The pages: each its hero and the page under it on the 32 edge.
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
	-- Enter, Backspace and a pick page's number keys (onKey); the rest goes
	-- on to the game. Every key
	-- goes on again once let go, so none stays held back.
	F:EnableKeyboard(true)
	F:SetScript("OnKeyDown", onKey)
	F:SetScript("OnKeyUp", function(self)
		if self.SetPropagateKeyboardInput and not inCombat() then self:SetPropagateKeyboardInput(true) end
	end)

	F:SetScript("OnShow", function(self)
		Anim.To(self, "alpha", 0, 1, Anim.BASE, "out")
		settle(F.pages[current])
	end)
	-- Any close marks it seen, for the character and the account; stepping
	-- aside for the route choice does not, nor does a cinematic closing it
	-- (it comes back after the cinematic, on the same page), nor Polestar
	-- hiding (its layer hides the window still open: it comes back as it
	-- was). A close tells the windows waiting for it (UI/WhatsNew.lua).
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
	-- A gamepad (UI/Gamepad.lua): LB / RB turn the pages. On a pick page
	-- nothing is focused until the first press lands on its first card;
	-- Helpers and Look start on Continue, the last page on its start button
	-- (Finish once the guide is open). Shown by itself, it waits for the
	-- player before it takes the gamepad.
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
			-- An option card, a look or a colour scheme's card: Y puts the default back.
			reset = function(w)
				if w and (w.psValue ~= nil or w.psLook) then
					w:Click("RightButton")
					return true
				end
			end,
			resetLabel = function(w) return (w.psValue ~= nil or w.psLook) and L["Default"] or nil end,
			-- A look under the gamepad's focus shows in the preview, as under the pointer.
			onFocus = function(w)
				if w and w.psLook and F.LookPage then previewLook(F.LookPage, w.psLook) end
			end,
		})
	end
end

-- The step dots: the current one a 16x4 accent capsule, those done muted,
-- the rest faint. They show where you are; they are not buttons.
local function paintDots(at, n, animate)
	local list = F.Dots.list
	for i = 1, max(n, #list) do
		local d = list[i]
		if i <= n then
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
	local total, x = 0, 0
	for i = 1, n do total = total + (i == at and DOT_ON or DOT) + (i > 1 and DOT_GAP or 0) end
	F.Dots:SetWidth(total)
	for i = 1, n do
		list[i]:ClearAllPoints()
		list[i]:SetPoint("LEFT", F.Dots, "LEFT", x, 0)
		x = x + (i == at and DOT_ON or DOT) + DOT_GAP
	end
end

-- The footer for the page shown: the stop's name, Back, and the way on.
-- The name and its dots stay centred unless the buttons come within 12px;
-- then they centre in the room between them.
local function paintFoot()
	local list = pageList()
	local at, pg = 1, list[1]
	for i, x in ipairs(list) do if x.key == current then at, pg = i, x end end
	local last = at == #list
	local picking = F.Picks[current] ~= nil
	F.Step:SetText(pg.stop())
	F.Back:SetShown(at > 1)
	F.Rest:SetShown(picking)
	F.Next:SetShown(not picking and not last)
	if F.Next:IsShown() then
		setChevronText(F.Next, current == "helpers" and (L["Continue with %d on"]):format((helpersCount())) or L["Continue"])
	end
	-- Start guide while there is a guide to start that is not the one open, else Finish.
	F.Start:SetShown(last and not F.Start.psOpen)
	F.Finish:SetShown(last and not F.Start:IsShown())
	local right = picking and F.Rest or last and (F.Start:IsShown() and F.Start or F.Finish) or F.Next
	local leftW, rightW = at > 1 and F.Back:GetWidth() or 0, right:GetWidth()
	local lo, hi = FOOT_PAD + leftW + 12, INNER - FOOT_PAD - rightW - 12
	local dw, mid = max(F.Dots:GetWidth(), W.TextWidth(F.Step)), INNER / 2
	if mid - dw / 2 < lo or mid + dw / 2 > hi then mid = (lo + hi) / 2 end
	F.Step:ClearAllPoints()
	F.Step:SetPoint("BOTTOM", F.Foot, "LEFT", mid, 2)
	F.Dots:ClearAllPoints()
	F.Dots:SetPoint("TOP", F.Foot, "LEFT", mid, -6)
end

-- Lays every page shown out and shows the current one; `from`: the page
-- left, faded out (hidden at once when its height differs, so it never
-- hangs out of the window). Every page's body starts right under its hero
-- and the window takes the current page's height, its top edge kept where
-- it was while it is up. The scale that fits the screen comes from the
-- tallest page, so it holds as the pages turn. The look page's looks load
-- as it first shows.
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
	-- Where the top edge is on the screen, to keep it there.
	local top, cx
	if F:IsShown() and F:GetTop() and F:GetCenter() then
		local s = F:GetEffectiveScale()
		top, cx = F:GetTop() * s, F:GetCenter() * s
	end
	F:SetHeight(1 + own + FOOT_H + 1)
	if F.Rim and W.LayoutRim then W.LayoutRim(F) end
	-- Taller or wider than the screen (a large UI scale, a long
	-- translation): scaled down until the tallest page fits, MARGIN clear
	-- all round.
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

local try -- forward; defined below

-- Wait for the route choice to close (not for Polestar hiding it with the
-- rest: it stays open then), then try again.
local function afterRouteChoice()
	local RC = UI.RouteChoice
	if not hookedRC and RC and RC.frame then
		hookedRC = true
		RC.frame:HookScript("OnHide", function(self) if not self:IsShown() then try() end end)
	end
end

-- Open now on the current page, or as soon as combat and the route choice
-- allow. A showing at login starts on the first page, with every page while
-- the account has not had its Install, else the character's own. deferred:
-- opened by itself (at login, or after the fight or the route choice that
-- held it back), not on request.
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
		ns.CharState().welcomeSeen = SEEN -- shown: a reload or logout from here does not repeat it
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

-- Open Install at `page` (a page key: "welcome", "targeting", "helpers",
-- "look", "finish"; or its number among the pages shown), the first by
-- default, with every page. Opens even when already seen (About, the
-- settings window, /polestar install, the preview).
function WEL.Show(page)
	full = true
	picked = nil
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

-- Up, or due and waiting (for the login delay, a fight, a cinematic or the
-- route choice): a window that must not open over it waits for
-- WELCOME_CLOSED.
function WEL.Busy()
	return WEL.IsShown() or pending ~= nil
end

-- Install's building blocks, for the windows in its look
-- (UI/WhatsNew.lua): the night, the emblem, the Dipper, wrapped text,
-- placing, the note rows, and its measures.
WEL.Kit = {
	night = night, emblem = emblem, dipper = dipper, para = para, place = place,
	noteRow = noteRow, layNote = layNote, colored = colored,
	WIDTH = WIDTH, INNER = INNER, CW = CW, EDGE = EDGE, BOTTOM = BOTTOM,
	FOOT_H = FOOT_H, FOOT_PAD = FOOT_PAD, SIDE_X = SIDE_X, SIDE_Y = SIDE_Y, CHERO_TEXT_W = CHERO_TEXT_W,
}

-- The page shown: its key, its place and the number of pages, its title.
function WEL.Page()
	if not F then return nil end
	local title
	for _, pg in ipairs(PAGES) do
		if pg.key == current then title = pg.title(F.pages[current]) end
	end
	return current, F.psAt, F.psCount, title
end

-- Due and still unseen: open. Seen meanwhile (shown on request, or marked
-- by another window): nothing is due any more, and the windows that waited
-- for it go on (WELCOME_CLOSED), as Busy no longer holds them.
function try()
	if pending == "asked" or (pending and not seen()) then
		open(pending, true)
	elseif pending then
		pending = nil
		ns.Fire("WELCOME_CLOSED")
	end
end

-- Hidden to make way for another window or a fight, not closed: it comes
-- back on the same page, with the same pages.
local function stepAside()
	stepping = true
	F:Hide()
	stepping = nil
	pending = "asked"
end

-- A route choice opened over Install: step aside, come back after it.
local function yieldToRouteChoice()
	if not (F and F:IsShown() and routeChoiceUp()) then return end
	stepAside()
	afterRouteChoice()
end

-- A fight: step aside until it is over (PLAYER_REGEN_ENABLED tries again).
local function yieldToFight()
	if F and F:IsShown() then stepAside() end
end

-- The character's flag, set as the addon loads: due (0) for a new character,
-- seen for one Polestar already knew, so only new characters get it unasked.
ns.OnInit(function()
	local s = ns.CharState()
	if s.welcomeSeen == nil then s.welcomeSeen = ns.IsNewCharacter() and 0 or SEEN end
end)

ns.OnLogin(function()
	local db = ns.DB()
	db.betaNoticeSeen = nil -- the beta notice's flag; Install has its own
	if seen() then return end
	pending = "login"
	if C_Timer and C_Timer.After then ns.After(DELAY, try) else try() end
end)

-- RouteChoice.lua registers first, so its window is already up (or still
-- waiting out combat) when these run.
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function()
	yieldToRouteChoice()
	try()
end)
ns.RegisterEvent("PLAYER_REGEN_DISABLED", yieldToFight)
-- After a cinematic, once the UI is back.
ns.RegisterEvent("CINEMATIC_STOP", function()
	if C_Timer and C_Timer.After then ns.After(1, try) else try() end
end)
ns.On("ROUTE_CHOICE", yieldToRouteChoice)
ns.On("SHOW_WELCOME", function(page) WEL.Show(page) end)

-- The pick cards, the helpers' tiles with their play style line and count,
-- the option cards and the looks follow their settings however they change.
-- Hidden, nothing: the next showing renders every page from its settings.
ns.On("SETTING_CHANGED", function()
	if not (F and F:IsShown()) then return end
	for _, pk in pairs(F.Picks) do
		for _, c in ipairs(pk.cards) do paintPick(c) end
	end
	for _, t in ipairs(F.Tiles or {}) do
		if t:IsShown() then paintTile(t) end
	end
	if F.HelpersPage then paintStyleLine(F.HelpersPage) end
	if current == "helpers" then paintFoot() end
	for _, g in ipairs(F.Groups) do
		for _, c in ipairs(g.cards) do
			if c:IsShown() then paintOption(c) end
		end
	end
	for _, r in ipairs(F.Skins or {}) do
		if r:IsShown() then paintLookRow(r) end
	end
end)
-- A new look or scheme measures every page anew in its fonts (the window takes
-- the page shown's height); hidden, the dots repaint.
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
