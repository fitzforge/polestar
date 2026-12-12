-- The waypoint arrow: turns smoothly toward the target, with distance, label
-- and ETA underneath, and while a timed quest's timer runs its countdown
-- between the distance and the label (syncTimer). It shifts from its far colour to its near colour as
-- you close in and becomes a pulsing ring on arrival. On another continent
-- it shows the target's zone instead; where the client gives no player
-- position (the Deeprun Tram) it says so over the label, or keeps showing the
-- route's ride, until a position returns. During an escort (the target's
-- `escort`) it says "Escort <NPC>" with the follow glyph, the route's leg
-- under it, and while the NPC is in sight (Nav/Escort.lua) it stops pointing:
-- the glyph in the dial, "Stay with her" and the yards left (mode "escort").
--
-- Colour comes from Theme through the arrow's own palette (RGB, Nav.Wash;
-- repainted in OnTheme), read in the arrow's theme (nav.arrowTheme,
-- nav.arrowScheme: the windows' skin by default, or one of its own):
-- the arrow in "arrow" far away and "arrowNear" up close and on arrival (the
-- accent and success unless the player picked their own, nav.arrowColor /
-- nav.arrowNearColor), text in those colours in their legible *Text forms;
-- the distance in text, the label in text, the ETA line 12px in text at 80%,
-- outlines and shadows in shade, the hover wash that says "movable" in the
-- ink "mover" wash. No colour literals.
--
-- Styles (nav.arrowStyle; "skin", the default, takes the arrow's theme's: 3D
-- in the house style, the Halo dart in Halo, the Hearth dart in Hearth and
-- the game's looks):
--   "3d"   a pre-rendered arrow lying on the ground in front of you: a
--          sprite sheet of FRAMES headings 3.6° apart (tools/media/nav/arrow3d.js),
--          the body tinted with SetVertexColor and an untinted specular sheet
--          added on top; the two frames either side of the heading are drawn
--          cross-faded by where it lies between them (Nav.ArrowBlend), so the
--          arrow turns smoothly instead of in 3.6° steps
--   "flat" a faceted dart rotated with SetRotation
--   "halo", "hearth"  the skins' darts (DIRECTION_B_HALO.md §3,
--          DIRECTION_A_BLIZZARD.md §5; tools/media/skins.js): a 54-unit dart
--          with a dark 2-unit edge, rotated; Halo's in the accent, Hearth's
--          gold gradient baked in; both turn to the arrival colour within
--          40 m. Arrival: a 48-unit ring (stroke 3), then a check (stroke 5).
--
-- Work happens only while shown: OnUpdate samples the world at 20 Hz and
-- turns the heading every frame, allocating nothing. The turn (TURN,
-- nav.arrowTurn: a critically damped spring) eases the target's bearing on
-- the map, capped at MAX_TURN, and the player's facing is taken off every
-- frame: a new aim point swings the arrow round smoothly, while turning the
-- camera moves it at once.
-- Textures are touched only while the arrow turns. Hidden states (no
-- target, taxi, instance) are re-checked by Nav's once-a-second ticker. It
-- goes with the guide window only with nav.hideArrowWithGuide on, and never
-- on the way back to your corpse (Nav.HiddenWithGuide). Hiding Polestar
-- takes it unless "Keep the arrow when hidden" is on (ns.ArrowHidden): it
-- stays on UIParent, outside Polestar's layer, so it can be kept.
--
-- The look (glow, arrival ring and pulse, text size, face, outline, colours
-- and position, opacity in combat, the faint ring with no goal) is the
-- nav.arrow* settings below, on Settings > Arrow (Nav/ArrowOptions.lua). The
-- regions are built by buildDial and painted by functions that take a dial,
-- so that page's preview paints sandbox dials with this same code.

local ADDON, ns = ...
local Nav = ns.Nav
local L = ns.L

local exp, sin, abs, floor, min, max, pi, sqrt = math.exp, math.sin, math.abs, math.floor, math.min, math.max, math.pi, math.sqrt
local wrap = Nav.WrapAngle
local MEDIA = Nav.MEDIA

local SAMPLE_INTERVAL = 0.05 -- seconds between world samples
local MAX_TURN = 3.5         -- radians a second the bearing may swing (about 200°)
-- How the arrow on screen eases toward the bearing (nav.arrowTurn), never
-- where it points: a critically damped spring of natural frequency TURN
-- (1/s, higher is quicker), solved exactly over each frame, so it moves the
-- same at any frame rate (turnStep). Its speed carries over: when the aim
-- moves (20 times a second while walking) the arrow gathers speed into the
-- new direction and slows into it, never past it from rest, where the
-- first-order ease before it (0.3.x: 24, 12, 6) jumped to full speed at every
-- move. Each rate is twice the old one, so the arrow trails a turning aim by
-- the same 1/12 s (Smooth) and takes a new direction sooner: 90% of the way in
-- 0.16 s against 0.19. On test walks along real routes, at 60 frames a
-- second, the swing's angular acceleration fell 40% (RMS) and its jerk 65%.
local TURN = { snappy = 48, smooth = 24, gentle = 12 }
local CLOSE_RANGE = 250      -- yards over which the colour shifts toward success (nav.arrowNearRange)
local DIAL = 64

-- Sprite sheet layout; must match tools/media/nav/arrow3d.js LAYOUT. Its
-- twin arrow3d-hd (LAYOUT_HD) has cells twice the size on the same grid, so
-- a frame's texture coordinates are the same on both (dialSharp).
local TWO_PI = 2 * pi
local GRID = { FRAMES = 100, COLS = 10, CELL = 102, SHEET = 1024, STEP = TWO_PI / 100, SPRITE = DIAL * 1.5 }
local MIX_STEP = 1 / 512 -- a cross-fade share that moved less than half an 8-bit alpha step is not redrawn

ns.RegisterDefaults("nav", {
	arrowStyle = "skin",
	-- The arrow's theme (Settings > Arrow > Dedicated theme): a skin and a
	-- scheme of its own (a skin id, a scheme id), "" the windows'.
	arrowTheme = "",
	arrowScheme = "",
	-- The arrow's look (Settings > Arrow, Nav/ArrowOptions.lua); every
	-- default draws the arrow as it always looked. Colours: false follows
	-- the theme (the arrival colour, text, the skin's label colour).
	arrowRingColor = false,   -- the arrival ring and its glow
	arrowDistColor = false,   -- the distance on the way
	arrowLabelColor = false,  -- the target's name or the route's leg
	arrowGlow = true,         -- the flat arrow's glow and the halo behind the ring
	arrowGlowStrength = 1,
	arrowPulse = true,        -- the ring breathes; the skins' check follows the ring
	arrowNearRange = CLOSE_RANGE,
	arrowTurn = "smooth",     -- TURN
	arrowDistance = true,     -- the distance on the way
	arrowDistSize = 1, arrowLabelSize = 1, arrowEtaSize = 1,
	arrowFont = "theme",      -- "theme": Polestar's text font; else a family (Theme.FacePath)
	arrowOutline = "OUTLINE",
	arrowTextPos = "below",   -- "below" | "above" the dial
	arrowLabelLines = 2,      -- 0 hides the label
	arrowCombatAlpha = 1,     -- opacity in combat, times nav.arrowAlpha
	arrowNoTarget = "hide",   -- "hide" | "dim": a faint ring keeps the arrow's place
	arrowEtaColor = false,    -- the arrival time; false: text at 80%
	arrowLabelWidth = 300,    -- how wide the label may run before it wraps (LABEL_WIDTH)
	arrowBacking = false,     -- a dark plate behind the text
	arrowBackingAlpha = 0.5,
})

-- The style a skin's arrow takes ("skin" in nav.arrowStyle).
local SKIN_ARROW = { polestar = "3d", halo = "halo", hearth = "hearth", forever = "hearth", blizzard = "hearth", classic = "hearth" }
local DART = 54          -- the skins' dart, in the 64-unit dial
local DART_NEAR = 43.7   -- 40 m, in yards: the skins' darts turn to the arrival colour
local SKIN_RING = 48     -- the skins' arrival ring
-- The darts' dark edge: Halo #17130E (near #0B1A0C), Hearth #2A1A00.
local EDGE = { halo = { 0.09, 0.075, 0.055 }, haloNear = { 0.043, 0.102, 0.047 }, hearth = { 0.165, 0.102, 0 } }

-- Sheet frame for a heading (radians, counter-clockwise, 0 = straight ahead):
-- frame i shows the arrow turned i * 360 / FRAMES degrees.
function Nav.ArrowFrame(angle)
	return floor((angle % TWO_PI) / GRID.STEP + 0.5) % GRID.FRAMES
end

-- The 3D arrow between the sheet's frames (dialRotate): the frame nearest the
-- heading, the frame on its other side, and that one's share of the blend, 0
-- on a frame to 0.5 halfway (frame 99 lies next to frame 0).
-- -> nearest, other, share
function Nav.ArrowBlend(angle)
	local u = (angle % TWO_PI) / GRID.STEP
	local f = floor(u + 0.5)
	local s = u - f
	return f % GRID.FRAMES, (s < 0 and f - 1 or f + 1) % GRID.FRAMES, abs(s)
end

-- Texture coordinates of a frame: left, right, top, bottom.
function Nav.ArrowFrameCoords(index)
	local col = index % GRID.COLS
	local row = (index - col) / GRID.COLS
	return col * GRID.CELL / GRID.SHEET, (col + 1) * GRID.CELL / GRID.SHEET, row * GRID.CELL / GRID.SHEET, (row + 1) * GRID.CELL / GRID.SHEET
end

local WIDTH, TEXT_H = 200, 66 -- the frame: the dial, and the distance and label under it
-- The label's width: about as wide as the distance line's longest text
-- ("Hearth to The Crossroads: saves 3 min"), so a quest name of that length
-- stays on one line; longer ones wrap to a second (#1581).
local LABEL_WIDTH = 300

local function clamp(v, lo, hi, default)
	v = tonumber(v) or default
	return min(hi, max(lo, v))
end

---------------------------------------------------------------------------
-- The look settings (nav.arrow*), read into a table: the live arrow's
-- `look`, and the settings preview's own (Arrow.ReadLook).
---------------------------------------------------------------------------

local OUTLINES = { NONE = "", OUTLINE = "OUTLINE", THICKOUTLINE = "THICKOUTLINE" }

local function pickedColor(v)
	if type(v) == "table" and type(v[1]) == "number" and type(v[2]) == "number" and type(v[3]) == "number" then return v end
	return nil
end

local function readLook(t)
	t.glow = ns.Get("nav.arrowGlow") ~= false
	t.glowStrength = clamp(ns.Get("nav.arrowGlowStrength"), 0, 2, 1)
	t.pulse = ns.Get("nav.arrowPulse") ~= false
	t.nearRange = clamp(ns.Get("nav.arrowNearRange"), 0, 1000, CLOSE_RANGE)
	t.turnRate = TURN[ns.Get("nav.arrowTurn")] or TURN.smooth
	t.distance = ns.Get("nav.arrowDistance") ~= false
	t.distSize = clamp(ns.Get("nav.arrowDistSize"), 0.5, 2.5, 1)
	t.labelSize = clamp(ns.Get("nav.arrowLabelSize"), 0.5, 2.5, 1)
	t.etaSize = clamp(ns.Get("nav.arrowEtaSize"), 0.5, 2.5, 1)
	local font = ns.Get("nav.arrowFont")
	t.font = type(font) == "string" and font ~= "" and font or "theme"
	t.outline = OUTLINES[ns.Get("nav.arrowOutline")] or "OUTLINE"
	t.above = ns.Get("nav.arrowTextPos") == "above"
	t.lines = floor(clamp(ns.Get("nav.arrowLabelLines"), 0, 2, 2) + 0.5)
	t.ringColor = pickedColor(ns.Get("nav.arrowRingColor"))
	t.distColor = pickedColor(ns.Get("nav.arrowDistColor"))
	t.labelColor = pickedColor(ns.Get("nav.arrowLabelColor"))
	t.etaColor = pickedColor(ns.Get("nav.arrowEtaColor"))
	t.labelWidth = clamp(ns.Get("nav.arrowLabelWidth"), 120, 400, LABEL_WIDTH)
	t.backing = ns.Get("nav.arrowBacking") and true or false
	t.backingAlpha = clamp(ns.Get("nav.arrowBackingAlpha"), 0, 1, 0.5)
	t.metric = ns.Get("nav.distanceUnit") == "metres"
	local theme, scheme = ns.Get("nav.arrowTheme"), ns.Get("nav.arrowScheme")
	t.theme = type(theme) == "string" and theme ~= "" and theme or nil
	t.scheme = type(scheme) == "string" and scheme ~= "" and scheme or nil
	return t
end

---------------------------------------------------------------------------
-- A dial: the arrow's regions on `parent` (WIDTH x DIAL + TEXT_H). The live
-- arrow builds its one at load; the settings preview and its picture cards
-- build their own (Arrow.BuildDial) and paint them with the same functions
-- below, which take a dial. Construction only: no scripts, no state.
---------------------------------------------------------------------------

-- The plate behind the text (nav.arrowBacking) covers the frame's text side
-- and, when a line runs wider than the frame (the label wraps at
-- nav.arrowLabelWidth, 300 by default, on a frame 200 wide), that line too
-- with a margin (#2588). Refitted whenever a text it backs changes.
local PLATE_PAD = 6
local function fitPlate(d)
	local plate = d.backing
	if not plate:IsShown() then return end
	local half = 0
	for _, fs in ipairs(d.plateTexts) do
		if fs:IsShown() then
			local w = fs:GetStringWidth() or 0
			local cap = fs:GetWidth() or 0
			if cap > 0 and w > cap then w = cap end -- a wrapped label is as wide as its set width
			half = max(half, w / 2 + PLATE_PAD)
		end
	end
	local out = max(0, half - (d.frame:GetWidth() or 0) / 2)
	-- The distance is set every frame: anchor again only on a change.
	if out == d.plateOut and d.plateAbove == d.plateAboveSet then return end
	d.plateOut, d.plateAboveSet = out, d.plateAbove
	plate:ClearAllPoints()
	if d.plateAbove then
		plate:SetPoint("TOPLEFT", d.frame, "TOPLEFT", -out, 0)
		plate:SetPoint("BOTTOMRIGHT", d.frame, "BOTTOMRIGHT", out, DIAL + 4)
	else
		plate:SetPoint("TOPLEFT", d.frame, "TOPLEFT", -out, -DIAL - 4)
		plate:SetPoint("BOTTOMRIGHT", d.frame, "BOTTOMRIGHT", out, 0)
	end
end

local UI_DIR = "Interface\\AddOns\\" .. ADDON .. "\\Media\\UI\\"

local function buildDial(parent)
	local d = { frame = parent, style = "3d", shownFrame = -1, nextFrame = -1, mix = -1, tintR = 1, tintG = 1, tintB = 1, near = false }

	local dial = CreateFrame("Frame", nil, parent)
	dial:SetSize(DIAL, DIAL)
	dial:SetPoint("TOP", parent, "TOP", 0, 0)
	d.dial = dial

	local glow = dial:CreateTexture(nil, "BACKGROUND")
	glow:SetTexture(MEDIA .. "arrow-glow")
	glow:SetSize(DIAL * 1.25, DIAL * 1.25)
	glow:SetPoint("CENTER")
	glow:SetBlendMode("ADD")
	d.glow = glow

	local body = dial:CreateTexture(nil, "ARTWORK")
	body:SetTexture(MEDIA .. "arrow")
	body:SetAllPoints()
	d.body = body

	local facet = dial:CreateTexture(nil, "ARTWORK", nil, 1)
	facet:SetTexture(MEDIA .. "arrow-facet")
	facet:SetAllPoints()
	d.facet = facet

	local sheet = dial:CreateTexture(nil, "ARTWORK")
	sheet:SetTexture(MEDIA .. "arrow3d")
	sheet:SetSize(GRID.SPRITE, GRID.SPRITE)
	sheet:SetPoint("CENTER")
	d.sheet = sheet

	-- The frame on the heading's other side, over the nearest at its share (dialRotate).
	local sheet2 = dial:CreateTexture(nil, "ARTWORK", nil, 1)
	sheet2:SetTexture(MEDIA .. "arrow3d")
	sheet2:SetSize(GRID.SPRITE, GRID.SPRITE)
	sheet2:SetPoint("CENTER")
	sheet2:SetVertexColor(1, 1, 1, 0)
	d.sheet2 = sheet2

	local sheetSpec = dial:CreateTexture(nil, "ARTWORK", nil, 2)
	sheetSpec:SetTexture(MEDIA .. "arrow3d-spec")
	sheetSpec:SetSize(GRID.SPRITE, GRID.SPRITE)
	sheetSpec:SetPoint("CENTER")
	sheetSpec:SetBlendMode("ADD")
	d.sheetSpec = sheetSpec
	local sheetSpec2 = dial:CreateTexture(nil, "ARTWORK", nil, 2)
	sheetSpec2:SetTexture(MEDIA .. "arrow3d-spec")
	sheetSpec2:SetSize(GRID.SPRITE, GRID.SPRITE)
	sheetSpec2:SetPoint("CENTER")
	sheetSpec2:SetBlendMode("ADD")
	sheetSpec2:SetVertexColor(1, 1, 1, 0)
	d.sheetSpec2 = sheetSpec2

	local halo = dial:CreateTexture(nil, "BACKGROUND")
	halo:SetTexture(MEDIA .. "glow")
	halo:SetSize(DIAL * 1.4, DIAL * 1.4)
	halo:SetPoint("CENTER")
	halo:SetBlendMode("ADD")
	halo:Hide()
	d.halo = halo

	local ring = dial:CreateTexture(nil, "ARTWORK")
	ring:SetTexture(MEDIA .. "arrived")
	ring:SetSize(DIAL, DIAL)
	ring:SetPoint("CENTER")
	ring:Hide()
	d.ring = ring

	-- The skins' darts and arrival (Media/UI: dart, dart-edge, dart-gold,
	-- skin-ring, skin-check, circle).
	local dart = dial:CreateTexture(nil, "ARTWORK")
	dart:SetTexture(UI_DIR .. "dart")
	dart:SetSize(DART, DART)
	dart:SetPoint("CENTER")
	local dartEdge = dial:CreateTexture(nil, "ARTWORK", nil, 1)
	dartEdge:SetTexture(UI_DIR .. "dart-edge")
	dartEdge:SetAllPoints(dart)
	local skinDisc = dial:CreateTexture(nil, "BACKGROUND")
	skinDisc:SetTexture(UI_DIR .. "circle")
	skinDisc:SetSize(SKIN_RING - 2, SKIN_RING - 2)
	skinDisc:SetPoint("CENTER")
	local skinRing = dial:CreateTexture(nil, "ARTWORK")
	skinRing:SetTexture(UI_DIR .. "skin-ring")
	skinRing:SetSize(SKIN_RING * 60 / 48, SKIN_RING * 60 / 48) -- the ring is 48 of the texture's 60 units
	skinRing:SetPoint("CENTER")
	local skinCheck = dial:CreateTexture(nil, "ARTWORK", nil, 1)
	skinCheck:SetTexture(UI_DIR .. "skin-check")
	skinCheck:SetAllPoints(skinRing)
	for _, t in ipairs({ dart, dartEdge, skinDisc, skinRing, skinCheck }) do t:Hide() end
	d.dart, d.dartEdge, d.skinDisc, d.skinRing, d.skinCheck = dart, dartEdge, skinDisc, skinRing, skinCheck

	-- A travel instruction (hearth, teleport, fly, take a boat or a lift) has no
	-- direction to point at: the dial shows what to do instead, the leg's glyph
	-- in the arrow's colour (Media/UI travel-*, tools/media/travel.js).
	local legIcon = dial:CreateTexture(nil, "ARTWORK")
	legIcon:SetSize(DIAL * 0.6, DIAL * 0.6)
	legIcon:SetPoint("CENTER")
	legIcon:Hide()
	d.legIcon = legIcon

	local distText = parent:CreateFontString(nil, "OVERLAY")
	distText:SetPoint("TOP", dial, "BOTTOM", 0, -12) -- clear of the dart's tip and the 3D arrow's shadow
	distText:SetJustifyH("CENTER")
	d.distText = distText

	-- A timed quest's countdown (Quests/Timed.lua), between the distance and
	-- the label while a timer runs (d.timerOn, syncTimer); the label sits
	-- under the distance otherwise.
	local timerText = parent:CreateFontString(nil, "OVERLAY")
	timerText:SetJustifyH("CENTER")
	timerText:Hide()
	d.timerText = timerText

	local labelText = parent:CreateFontString(nil, "OVERLAY")
	labelText:SetPoint("TOP", distText, "BOTTOM", 0, -5)
	labelText:SetWidth(LABEL_WIDTH)
	labelText:SetJustifyH("CENTER")
	labelText:SetWordWrap(true)
	labelText:SetMaxLines(2)
	d.labelText = labelText

	local etaText = parent:CreateFontString(nil, "OVERLAY")
	etaText:SetPoint("TOP", labelText, "BOTTOM", 0, -4)
	etaText:SetJustifyH("CENTER")
	d.etaText = etaText

	-- The plate behind the text (nav.arrowBacking), over the mover's wash.
	local backing = parent:CreateTexture(nil, "BACKGROUND", nil, -7)
	backing:SetColorTexture(1, 1, 1, 1)
	backing:Hide()
	d.backing = backing
	d.backingOn = false
	d.plateTexts = { distText, timerText, labelText, etaText }
	return d
end

---------------------------------------------------------------------------
-- Painting a dial: the live arrow's and the preview's alike.
---------------------------------------------------------------------------

local function isSkin(s) return s == "halo" or s == "hearth" end

local function dialRotate(d, a)
	local s = d.style
	if isSkin(s) then
		if d.lastRot == a then return end
		d.lastRot = a
		d.dart:SetRotation(a)
		d.dartEdge:SetRotation(a)
	elseif s == "3d" then
		-- Between two frames (Nav.ArrowBlend): the nearest whole and the other
		-- over it at its share (half at most), so where both are solid the
		-- arrow is their blend and never shows through; the highlight, added
		-- light, blends exactly. The shares go through SetVertexColor, which
		-- holds the body's tint as well (the client keeps one alpha for both).
		local f, g, w = Nav.ArrowBlend(a)
		if f ~= d.shownFrame then
			d.shownFrame = f
			local l, r, t, b = Nav.ArrowFrameCoords(f)
			d.sheet:SetTexCoord(l, r, t, b)
			d.sheetSpec:SetTexCoord(l, r, t, b)
		end
		if g ~= d.nextFrame then
			d.nextFrame = g
			local l, r, t, b = Nav.ArrowFrameCoords(g)
			d.sheet2:SetTexCoord(l, r, t, b)
			d.sheetSpec2:SetTexCoord(l, r, t, b)
		end
		if abs(w - d.mix) >= MIX_STEP then
			d.mix = w
			d.sheet2:SetVertexColor(d.tintR, d.tintG, d.tintB, w)
			d.sheetSpec:SetVertexColor(1, 1, 1, 1 - w)
			d.sheetSpec2:SetVertexColor(1, 1, 1, w)
		end
	else
		if d.lastRot == a then return end
		d.lastRot = a
		d.body:SetRotation(a)
		d.facet:SetRotation(a)
		d.glow:SetRotation(a)
	end
end

-- The 3D sheets sharp at the size the dial is drawn (#5223: soft at 1440p).
-- A cell is CELL pixels: drawn larger than HD_AT pixels on screen (1440p, a
-- big arrow scale, 1080p at the game's own UI scale) the arrow takes the
-- sheets at twice the size, else the small ones (a big sheet drawn small
-- shimmers). Only the 3D style loads the big ones. Called when the arrow's
-- size or style changes or the screen's does, never per frame; a swap draws
-- the frames again (dialRotate).
local contexts = {
	live = { ink = {}, glow = {}, key = "polestar", style = "3d" },
	sandbox = { ink = {}, glow = {}, key = "polestar", style = "3d" },
}
local cur = contexts.live

local dialSharp
do
	local HD_AT = GRID.CELL * 1.25
	function dialSharp(d, skinPick)
		local Theme = ns.Theme
		local px = GRID.SPRITE * (Theme and Theme.PixelsPerUnit and Theme.PixelsPerUnit(d.dial) or 1)
		local useSkin3d = d.style == "3d" and cur.arrow3d and skinPick ~= false
		local body, spec
		if useSkin3d then
			body = cur.arrow3d
			spec = cur.arrow3dSpec or (MEDIA .. "arrow3d-spec")
			d.baked3d = true
			d.hd = false
		else
			local hd = d.style == "3d" and px > HD_AT
			d.hd = hd
			d.baked3d = false
			body = MEDIA .. (hd and "arrow3d-hd" or "arrow3d")
			spec = MEDIA .. (hd and "arrow3d-hd-spec" or "arrow3d-spec")
		end
		if body == d.sheetTex and spec == d.sheetSpecTex then return false end
		d.sheetTex, d.sheetSpecTex = body, spec
		d.sheet:SetTexture(body)
		d.sheet2:SetTexture(body)
		d.sheetSpec:SetTexture(spec)
		d.sheetSpec2:SetTexture(spec)
		d.shownFrame, d.nextFrame, d.mix = -1, -1, -1
		return true
	end
end

---------------------------------------------------------------------------
-- The arrow's theme (nav.arrowTheme, nav.arrowScheme: a skin and a scheme
-- of its own; "" the windows'). What a dial paints with is read in it
-- (Theme.DrawAs) into a context: its colours (Nav.ReadPalette: the arrow's
-- own, never Nav's, which the pins and route lines keep in the windows'
-- skin), the skin's dart, edge and glow, its look's key and the style
-- "skin" stands for. `contexts.live` is the live arrow's, read on each
-- change of theme (OnTheme); a sandbox dial (Arrow.PaintDial) reads
-- `contexts.sandbox` as it paints, in its look's theme; `cur` is the one
-- being painted.
--
-- The skin's own dart and its edge (media.dart, media.dartEdge: Skin API 2)
-- and its glow (the glow token: the light under the flat arrow, behind the
-- arrival ring and a travel instruction's sign); nil for Polestar's. A game
-- look's dart is the client's art (media.dartArt): in its own colours, with
-- no edge, drawn media.dartScale times the dart's square (the art's own
-- margin). A game look's edge may take a colour of its own
-- (media.dartEdgeTint: r, g, b).
---------------------------------------------------------------------------

-- The arrow's theme context table is declared above dialSharp.

-- A colour of the context being painted (Nav's own before its first read).
local function RGB(name)
	local ink = cur.ink
	local c = ink[name] or ink.text
	if not c then return Nav.RGB(name) end
	return c[1], c[2], c[3]
end

-- fn(...) in the theme of look `lk` (readLook: lk.theme, lk.scheme), as it
-- is with the windows'.
local function themed(lk, fn, ...)
	local T = ns.Theme
	if not (lk.theme or lk.scheme) or not (T and T.DrawAs) then return fn(...) end
	return T.DrawAs(lk.theme, lk.scheme, fn, ...)
end

-- Return the skin ID when nav.arrowStyle explicitly picks a themed 3D arrow
-- ("skin:<skinId>"), else nil.
local function skinArrowOverride(rawStyle)
	if type(rawStyle) == "string" and rawStyle:sub(1, 5) == "skin:" then
		local id = rawStyle:sub(6)
		if id ~= "" then return id end
	end
	return nil
end

-- The theme as it answers now, into context `ctx`. When `rawStyle` is
-- "skin:<skinId>", pull that skin's crafted 3D arrow + particle FX so players
-- can mix-and-match any themed 3D arrow with any window skin.
local function readSkin(ctx, rawStyle)
	Nav.ReadPalette(ctx.ink)
	local Theme = ns.Theme
	local media = Theme and Theme.SkinMedia
	ctx.dart = media and media("dart") or nil
	ctx.dartEdge = media and media("dartEdge") or nil
	ctx.dartArt = media and media("dartArt") or nil
	ctx.dartScale = media and tonumber(media("dartScale")) or nil
	ctx.dartEdgeTint = media and media("dartEdgeTint") or nil
	ctx.arrow3d = media and media("arrow3d") or nil
	ctx.arrow3dSpec = media and media("arrow3dSpec") or nil
	ctx.arrowParticle = media and media("arrowParticle") or nil
	ctx.arrowFx = Theme and Theme.SkinArrowFx and Theme.SkinArrowFx() or nil
	local ov = skinArrowOverride(rawStyle)
	if ov and Theme then
		if Theme.LoadSkinAddon then Theme.LoadSkinAddon(ov) end
		if Theme.DrawAs then
			Theme.DrawAs(ov, nil, function()
				local m = Theme.SkinMedia
				ctx.arrow3d = m and m("arrow3d") or nil
				ctx.arrow3dSpec = m and m("arrow3dSpec") or nil
				ctx.arrowParticle = m and m("arrowParticle") or nil
				ctx.arrowFx = Theme.SkinArrowFx and Theme.SkinArrowFx() or nil
			end)
		end
	end
	local r, g, b
	if Theme and Theme.SkinToken then r, g, b = Theme.SkinToken("glow") end
	ctx.glow[1], ctx.glow[2], ctx.glow[3] = r, g, b
	ctx.key = Theme and Theme.SkinKey and Theme.SkinKey() or "polestar"
	-- A registered skin's own pick first (docs/SKINS-API.md), else the look it extends.
	ctx.style = Theme and Theme.SkinArrowStyle and Theme.SkinArrowStyle() or SKIN_ARROW[ctx.key] or "3d"
end

-- The style a setting stands for in context `ctx`: "skin" takes its skin's;
-- "skin:<skinId>" uses the 3D pipeline with that skin's crafted 3D arrow.
local function styleIn(v, ctx)
	if v == "skin" or v == nil then return ctx.style end
	if skinArrowOverride(v) then return "3d" end
	if v == "flat" or v == "halo" or v == "hearth" then return v end
	return "3d"
end

-- Which arrow textures are up while travelling, for the dial's style.
local function dialShowArrow(d, on, lk)
	local s = d.style
	local flat = on and s == "flat"
	local solid = on and s == "3d"
	local own = on and isSkin(s)
	d.body:SetShown(flat)
	d.facet:SetShown(flat)
	d.glow:SetShown(flat and lk.glow)
	d.sheet:SetShown(solid)
	d.sheet2:SetShown(solid)
	d.sheetSpec:SetShown(solid)
	d.sheetSpec2:SetShown(solid)
	d.dart:SetShown(own)
	d.dartEdge:SetShown(own and not cur.dartArt)
end

-- The glow's colour: the skin's glow token, else the colour given.
local function glowRGB(r, g, b)
	local glow = cur.glow
	if glow[1] then return glow[1], glow[2], glow[3] end
	return r, g, b
end

local function dialTint(d, r, g, b, lk)
	d.body:SetVertexColor(r, g, b, 1)
	local gr, gg, gb = glowRGB(r, g, b)
	d.glow:SetVertexColor(gr, gg, gb, min(1, 0.45 * lk.glowStrength))
	local sr, sg, sb = r, g, b
	if d.baked3d and type(ns.Get("nav.arrowColor")) ~= "table" then
		-- Full-colour crafted 3D skin arrow: show in true painted colours while
		-- travelling, shifting gently toward the arrival colour as you close in.
		local k = (d.prox or 0) * 0.42
		if k > 0 then
			local nr, ng, nb = RGB("arrowNear")
			sr, sg, sb = 1 + (nr - 1) * k, 1 + (ng - 1) * k, 1 + (nb - 1) * k
		else
			sr, sg, sb = 1, 1, 1
		end
	end
	d.sheet:SetVertexColor(sr, sg, sb, 1)
	d.tintR, d.tintG, d.tintB = sr, sg, sb
	d.sheet2:SetVertexColor(sr, sg, sb, d.mix > 0 and d.mix or 0)
	local s = d.style
	if isSkin(s) then
		-- A dart in its art's own colours while far, unless the player picked
		-- their own arrow colour: a game look's own (dartArt), else Polestar's
		-- baked gold for Hearth's design away from Hearth. Every other dart
		-- (Hearth's, Halo's, a skin's own), and every dart up close, is tinted.
		local own = type(ns.Get("nav.arrowColor")) == "table"
		local baked = not d.near and not own and (cur.dartArt or (s == "hearth" and not cur.dart and cur.key ~= "hearth"))
		local tex = cur.dart or (UI_DIR .. (baked and "dart-gold" or "dart"))
		local k = tex == cur.dart and cur.dartScale or 1
		if d.dartTex ~= tex or d.dartScale ~= k then
			d.dartTex, d.dartScale = tex, k
			ns.Theme.SetArt(d.dart, tex)
			d.dart:SetSize(DART * k, DART * k)
		end
		if baked then d.dart:SetVertexColor(1, 1, 1, 1) else d.dart:SetVertexColor(r, g, b, 1) end
		local edge = cur.dartEdge or (UI_DIR .. "dart-edge")
		if d.dartEdgeTex ~= edge then
			d.dartEdgeTex = edge
			d.dartEdge:SetTexture(edge)
		end
		local e = cur.dartEdgeTint or EDGE[s == "halo" and (d.near and "haloNear" or "halo") or "hearth"]
		d.dartEdge:SetVertexColor(e[1], e[2], e[3], 1)
	end
end

-- The colour at `dist` yards from a target of `radius`: the far colour away,
-- the near colour up close, smoothstep over nav.arrowNearRange; the skins'
-- darts turn to the near colour within 40 m (scaled with the range).
-- -> r, g, b, near (the skins' arrival colour is on)
local function blend(style, dist, radius, lk)
	local range = lk.nearRange
	if isSkin(style) then
		local near = dist <= (range == CLOSE_RANGE and DART_NEAR or DART_NEAR * range / CLOSE_RANGE)
		local r, g, b = RGB(near and "arrowNear" or "arrow")
		return r, g, b, near
	end
	local t
	if range > 0 then t = 1 - (dist - radius) / range else t = dist <= radius and 1 or 0 end
	if t < 0 then t = 0 elseif t > 1 then t = 1 end
	t = t * t * (3 - 2 * t)
	local ar, ag, ab = RGB("arrow")
	local sr, sg, sb = RGB("arrowNear")
	return ar + (sr - ar) * t, ag + (sg - ag) * t, ab + (sb - ab) * t, false, t
end

-- The arrival on a dial (`done`): the house ring and the halo behind it, or
-- the skins' ring, the disc under it (Halo's veil) and the check once the
-- arrival has shown (dialPulse: SKIN_CHECK_AFTER; at once without the
-- pulse). -> whether the skin's arrival is up
local SKIN_CHECK_AFTER = 0.6
local function dialArrival(d, done, lk)
	local s = d.style
	local own = done and isSkin(s)
	d.skinRing:SetShown(own)
	d.skinDisc:SetShown(own and s == "halo")
	d.skinCheck:SetShown(own and not lk.pulse)
	d.ring:SetShown(done and not own)
	d.halo:SetShown(done and not own and lk.glow)
	if done then
		local r, g, b
		local c = lk.ringColor
		if c then r, g, b = c[1], c[2], c[3] else r, g, b = RGB("arrowNear") end
		d.ring:SetVertexColor(r, g, b, 1)
		d.ring:SetSize(DIAL, DIAL)
		-- The halo: the player's ring colour, else the skin's glow token.
		local hr, hg, hb = r, g, b
		if not c then hr, hg, hb = glowRGB(r, g, b) end
		d.halo:SetVertexColor(hr, hg, hb, min(1, 0.5 * lk.glowStrength))
		d.halo:SetAlpha(0.475)
		d.skinRing:SetVertexColor(r, g, b, 1)
		d.skinCheck:SetVertexColor(r, g, b, 1)
		d.skinDisc:SetVertexColor(0.031, 0.024, 0.016, 0.45)
	end
	return own
end

-- The arrival's animation, `t` seconds in: the house ring breathes, the
-- skins' check comes after the ring.
local function dialPulse(d, t)
	if isSkin(d.style) then
		if t >= SKIN_CHECK_AFTER and not d.noCheck and not d.skinCheck:IsShown() then d.skinCheck:Show() end
		return
	end
	local s = 1 + 0.06 * sin(t * 4)
	d.ring:SetSize(DIAL * s, DIAL * s)
	d.halo:SetAlpha(0.35 + 0.25 * (0.5 + 0.5 * sin(t * 4)))
end

-- HUD text: a face at a size chosen for reading over the 3D world, outlined
-- (nav.arrowOutline) so it survives bright terrain; the shadow stays dark.
-- nav.arrowFont "theme" takes Polestar's text font for the role.
local function hudFont(fs, role, weight, size, lk)
	local T = ns.Theme
	local path
	if lk.font ~= "theme" and T and T.FacePath then
		local ok, p = pcall(T.FacePath, lk.font, weight)
		if ok and type(p) == "string" then path = p end
	end
	if T and T.SetFace and T.FontSpec then
		T.SetFace(fs, path or (T.FontSpec(role)), size, lk.outline)
	else
		fs:SetFont(path or STANDARD_TEXT_FONT, size, lk.outline)
	end
	local r, g, b = RGB("shade")
	fs:SetShadowColor(r, g, b, 0.8)
	fs:SetShadowOffset(1, -1)
end

local function textSize(base, k) return floor(base * k * 2 + 0.5) / 2 end

-- The text's faces and sizes and the label's colour. The skins' darts take
-- the handoff's arrow text: distance Display 20, name 12, line 11.
local function dialText(d, lk)
	local skin = isSkin(d.style)
	hudFont(d.distText, "number", "semibold", textSize(skin and 20 or 16, lk.distSize), lk)
	hudFont(d.labelText, "body", "medium", textSize(12, lk.labelSize), lk)
	hudFont(d.etaText, "small", "medium", textSize(skin and 11 or 12, lk.etaSize), lk)
	local c = lk.labelColor
	if c then d.labelText:SetTextColor(c[1], c[2], c[3]) else d.labelText:SetTextColor(RGB(skin and "npc" or "text")) end
	d.labelText:SetMaxLines(max(1, lk.lines))
	d.labelText:SetWidth(lk.labelWidth)
	local e = lk.etaColor
	if e then
		d.etaText:SetTextColor(e[1], e[2], e[3], 1)
	else
		-- The ETA / secondary line: text at 80%, a step behind the distance.
		local r, g, b = RGB("text")
		d.etaText:SetTextColor(r, g, b, 0.8)
	end
end

-- Where the text sits: under the dial, or over it (nav.arrowTextPos) with
-- the distance next to the dial either way; a hidden line takes no room.
-- `noLabel`: the label line hidden whatever the look (the roam lines say it).
local function dialLayout(d, lk, showDist, noLabel)
	local dial, dist, label, eta = d.dial, d.distText, d.labelText, d.etaText
	local showLabel = lk.lines > 0 and not noLabel
	dist:SetShown(showDist)
	label:SetShown(showLabel)
	local edge, away, sign = "TOP", "BOTTOM", -1
	if lk.above then edge, away, sign = "BOTTOM", "TOP", 1 end
	dial:ClearAllPoints()
	dial:SetPoint(edge, d.frame, edge, 0, 0)
	dist:ClearAllPoints()
	label:ClearAllPoints()
	eta:ClearAllPoints()
	local prev, gap = dial, 12 -- clear of the dart's tip and the 3D arrow's shadow
	if showDist then
		dist:SetPoint(edge, prev, away, 0, sign * gap)
		prev, gap = dist, 5
	end
	local timer = d.timerText
	timer:ClearAllPoints()
	if d.timerOn then
		timer:SetPoint(edge, prev, away, 0, sign * (prev == dist and 4 or gap))
		prev, gap = timer, 5
	end
	if showLabel then
		label:SetPoint(edge, prev, away, 0, sign * gap)
		prev, gap = label, 4
	end
	eta:SetPoint(edge, prev, away, 0, sign * gap)
	-- The plate covers the text's side of the frame, and any line wider (fitPlate).
	local plate = d.backing
	d.backingOn = lk.backing and true or false
	plate:SetShown(d.backingOn)
	if d.backingOn then
		if not d.plateHooked then
			d.plateHooked = true
			local onSetText = ns.Hook("hook SetText Arrow", function()
				if d.backingOn then fitPlate(d) end
			end)
			for _, fs in ipairs(d.plateTexts) do
				hooksecurefunc(fs, "SetText", onSetText)
			end
		end
		local r, g, b = RGB("shade")
		plate:SetVertexColor(r, g, b, lk.backingAlpha)
		d.plateAbove = lk.above
		fitPlate(d)
	end
end

---------------------------------------------------------------------------
-- The live arrow
---------------------------------------------------------------------------

local frame = CreateFrame("Frame", "PolestarNavArrow", UIParent)
frame:SetSize(WIDTH, DIAL + TEXT_H)
frame:SetFrameStrata("MEDIUM")
frame:SetClampedToScreen(true)
frame:SetMovable(true)
frame:EnableMouse(true) -- movable: drag the arrow anywhere (Shift-drag with ui.lockHud on); not while faded out in combat (applyAlpha)
frame:RegisterForDrag("LeftButton")
frame:Hide()

local D = buildDial(frame)
local dial, glow, body, facet, sheet, sheetSpec, halo, ring = D.dial, D.glow, D.body, D.facet, D.sheet, D.sheetSpec, D.halo, D.ring
local dart, dartEdge, skinDisc, skinRing, skinCheck, legIcon = D.dart, D.dartEdge, D.skinDisc, D.skinRing, D.skinCheck, D.legIcon
local distText, timerText, labelText, etaText = D.distText, D.timerText, D.labelText, D.etaText
local look = readLook({}) -- the live arrow's look (OnSettings, OnTheme)

-- Shown behind the part that takes the mouse while hovering it, so it reads
-- as movable.
local mover = frame:CreateTexture(nil, "BACKGROUND", nil, -8)
mover:SetColorTexture(Nav.Wash("mover"))
mover:Hide()

-- Only the dial takes the mouse: the text under (or over) it would otherwise
-- catch drags meant for the world, more so at a large scale. Without the
-- dial (another continent, no position) the text is all there is, so it does.
local grabOnDial = true
local function grabArea(onDial)
	grabOnDial = onDial
	local side = onDial and (WIDTH - DIAL) / 2 or 0
	local top, bottom = onDial and 0 or DIAL, onDial and TEXT_H or 0
	if look.above then top, bottom = bottom, top end
	frame:SetHitRectInsets(side, side, top, bottom)
	mover:ClearAllPoints()
	if onDial then
		mover:SetAllPoints(dial)
	elseif look.above then
		mover:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
		mover:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, DIAL)
	else
		mover:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, -DIAL)
		mover:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
	end
end
grabArea(true)

local UI_MEDIA = UI_DIR
-- A leg to act on wears the house's own glyph for its way of travel in the dial (tools/media/ui.js, travel-*), never
-- the game's item or spell icon: the Hearthstone, a Shaman's Astral Recall, a Druid's Teleport: Moonglade, a class
-- teleport, a portal, a flight, a boat, a zeppelin, an airship, the tram, a lift.
local LEG_GLYPH = { hearth = "travel-hearth", teleport = "travel-teleport", portal = "travel-portal", fly = "travel-fly", boat = "travel-boat",
	zeppelin = "travel-zeppelin", airship = "travel-airship", tram = "travel-tram", lift = "travel-lift" }
local SPELL_GLYPH = { [556] = "travel-recall", [18960] = "travel-moonglade" }
local function legGlyph(leg)
	if type(leg) ~= "table" then return "icon-goto" end
	return SPELL_GLYPH[tonumber(leg.spell) or 0] or LEG_GLYPH[leg.kind] or "icon-goto"
end

-- The catch-up's hourglass (Arrow.SetBusy; Media/UI hourglass and
-- hourglass-sand, tools/media/ui.js): while the guide window goes over the
-- steps, it stands in the dial's place and turns over and over, the glass
-- in text and its sand in the arrow's colour, with the text under the dial
-- hidden.
local HOURGLASS_HOLD, HOURGLASS_TURN = 0.45, 0.4 -- seconds upright, then turning over
local glass = CreateFrame("Frame", nil, frame)
glass:SetSize(DIAL, DIAL)
glass:SetPoint("CENTER", dial, "CENTER")
glass:Hide()
local glassBody = glass:CreateTexture(nil, "ARTWORK", nil, 1)
glassBody:SetTexture(UI_MEDIA .. "hourglass")
glassBody:SetSize(DIAL * 0.8, DIAL * 0.8)
glassBody:SetPoint("CENTER")
local glassSand = glass:CreateTexture(nil, "ARTWORK")
glassSand:SetTexture(UI_MEDIA .. "hourglass-sand")
glassSand:SetAllPoints(glassBody)
local glassTime = 0
glass:SetScript("OnUpdate", ns.Safe(function(_, elapsed)
	glassTime = glassTime + elapsed
	local c = glassTime % (HOURGLASS_HOLD + HOURGLASS_TURN)
	local a = 0
	if c > HOURGLASS_HOLD then
		local p = (c - HOURGLASS_HOLD) / HOURGLASS_TURN
		p = p < 0.5 and 4 * p * p * p or 1 - (2 - 2 * p) ^ 3 / 2
		a = pi * p
	end
	glassBody:SetRotation(a)
	glassSand:SetRotation(a)
end))


-- Up or down to the target's floor (Nav.FloorHint), left of the distance.
local floorIcon = frame:CreateTexture(nil, "OVERLAY")
floorIcon:SetSize(12, 12)
floorIcon:SetPoint("RIGHT", distText, "LEFT", -3, 0)
floorIcon:Hide()

local Arrow = {
	frame = frame, dial = dial, mover = mover, body = body, facet = facet, glow = glow, sheet = sheet, sheetSpec = sheetSpec,
	sheet2 = D.sheet2, sheetSpec2 = D.sheetSpec2,
	ring = ring, halo = halo, legIcon = legIcon, distText = distText, timerText = timerText, labelText = labelText, etaText = etaText, floorIcon = floorIcon,
	dart = dart, dartEdge = dartEdge, skinRing = skinRing, skinCheck = skinCheck, skinDisc = skinDisc,
	glass = glass, glassBody = glassBody, glassSand = glassSand, backing = D.backing,
}
-- The arrow's parts a skin's arrow hook gets (Skin API 2, "arrow.parts"):
-- names of the API's own, kept whatever this file calls them.
Arrow.skinParts = {
	dial = dial, body = body, glow = glow, dart = dart, dartEdge = dartEdge, ring = ring, halo = halo,
	distance = distText, label = labelText, eta = etaText, timer = timerText, travel = legIcon,
}
Nav.arrow = Arrow
-- The dial's side and whether the text is over the dial (which edge of the frame holds the dial), and how far the
-- shown text reaches past the dial: the travel button stands just past it (Nav/Prompts.lua). Arrow.LegGlyph: the
-- house glyph a leg wears in the dial.
Arrow.DIAL = DIAL
Arrow.LEG_ICON_SIZE = 0.6
Arrow.LegGlyph = legGlyph
function Arrow.TextAbove() return look.above and true or false end
-- The text's reach past the dial's edge, in the arrow's units: the gaps and the lines dialLayout lays out, as they are
-- shown now (each line's own height, a wrapped label's whole).
function Arrow.TextExtent()
	local h, gap = 0, 12
	if distText:IsShown() then
		h, gap = h + gap + distText:GetStringHeight(), 5
	end
	if D.timerOn and timerText:IsShown() then
		h, gap = h + (gap == 5 and 4 or gap) + timerText:GetStringHeight(), 5
	end
	if labelText:IsShown() and (labelText:GetText() or "") ~= "" then
		h, gap = h + gap + labelText:GetStringHeight(), 4
	end
	if etaText:IsShown() and (etaText:GetText() or "") ~= "" then h = h + gap + etaText:GetStringHeight() end
	return h
end

---------------------------------------------------------------------------
-- State (all scalars: nothing is allocated per frame)
---------------------------------------------------------------------------

local mode            -- "travel" | "arrived" | "search" | "far" | "instruction" | "nopos" | "idle" | "roam" | "escort" | nil
local accum = 0       -- time since the last world sample
local curAngle = 0    -- displayed rotation (bearing less facing)
local goalAngle = 0   -- bearing (or, without a facing, rotation) the turn moves toward
local curBearing = 0  -- the eased bearing
local turnVel = 0     -- its speed, radians a second
local hasAngle = false
local byBearing = false -- goalAngle and curBearing are map bearings (the facing is known)

-- One frame of the turn (TURN): the bearing `cur` and its speed `vel` after
-- `dt` seconds of easing toward `goal`, the short way round, at most MAX_TURN.
-- The spring is solved exactly over the frame: with e the angle past the
-- goal, e(t) = (e + (vel + rate e) t) e^(-rate t), and vel(t) its derivative.
-- -> cur, vel (scalars only: nothing is allocated)
local function turnStep(cur, vel, goal, dt, rate)
	local diff = wrap(goal - cur)
	if abs(diff) <= 1e-4 and abs(vel) <= 1e-3 then return cur, 0 end
	local decay = exp(-rate * dt)
	local c = (vel - rate * diff) * dt
	local step = (c - diff) * decay + diff
	vel = (vel - rate * c) * decay
	if vel > MAX_TURN then vel = MAX_TURN elseif vel < -MAX_TURN then vel = -MAX_TURN end
	local cap = MAX_TURN * dt
	if step > cap then step = cap elseif step < -cap then step = -cap end
	return wrap(cur + step), vel
end

local function facing()
	local C = ns.Compat
	return C and C.GetPlayerFacing and C.GetPlayerFacing() or nil
end

local lastYards
local floorShown -- the floor glyph's hint ("up" | "down") or nil
local pulse = 0
local showEta = true
local routeSeen = -1  -- Travel.version the label shows; -1 = the target's own label
local loneSeen = -1   -- Travel.version a lone walk's warning was last asked for
local WARN_SECONDS = 8 -- a walk's "Hostile town" warning stays under its step this long
local warning, warnUntil -- the warning being said (Travel.TakeWarning) and until when (GetTime)
local style = "3d"    -- nav.arrowStyle (D.style)

-- The trip time under the arrow (#4209). The estimate wobbles: the route's time left with every path measured
-- again, the closing speed with every turn. What is shown is calm:
--   eased: the estimate's arrival (now + its seconds) is followed over about ETA_EASE seconds, so walking on counts
--     down second by second while a wobble or a new measure comes in over a few seconds;
--   stepped by its size (etaStep): seconds under a minute, 5 s up to 5 minutes, 15 s up to 15, then 30 s;
--   held: the shown time moves only once the eased time is ETA_HOLD of a step past it, never back and forth
--     between two steps;
--   taken at once on a real change: a new target, route or leg, mounting or dismounting (the run speed), the
--     route's time against the closing time, and each time it shows again (a mode change, the arrow shown again
--     after a flight).
-- Scalars only: nothing is allocated.
local ETA_EASE = 3    -- seconds: the eased arrival's time constant
local ETA_HOLD = 0.75 -- steps past the shown time before it moves
local RUN_SPEED = 7   -- yd/s, while the client does not say
local CLOSE_EASE = 8      -- seconds of closing in: off a route, the average of how fast (sample)
local CLOSE_FLOOR = 0.5   -- the least share of the run speed the time is reckoned at
local CLOSE_SHOW = 0.2    -- the share of the run speed, closing in now, that shows the time
local CLOSE_AWAY = -0.1   -- once shown, the share (moving away) that hides it
-- The average starts at the whole run speed, weighed as one second of closing in (CLOSE_PRIOR): the first time
-- shown is the time at the run speed (as a route's walk is reckoned), and what the player does moves it from there.
local CLOSE_PRIOR = 1 - exp(-1 / CLOSE_EASE)
-- Off a route (sample): the last distance, whether the last sample moved, the share closing in now (half a second),
-- and the closing share's average (closeSum / closeWeight).
local lastDist, closeMoving, closeNow, closeSum, closeWeight = nil, false, 0, CLOSE_PRIOR, CLOSE_PRIOR
local etaArrive, etaAt -- the eased arrival and when it was eased (GetTime); nil: the next estimate is taken as it is
local etaShown         -- the seconds shown, nil: none
local etaTarget, etaLeg, etaRun, etaTotal = nil, nil, 0, nil -- the trip the time is for
local still = { at = nil, interval = 0.1, etaEasing = false, etaLeft = nil }

-- Set the arrow's distance line with SetFormattedText (no per-yard Lua string)
-- while matching ns.FormatDistance's unit and locale rules.
function still.setDist(d, yards, isMetric)
	local fs = d.distText
	if not yards then
		fs:SetText("")
		return
	end
	if isMetric then
		local m = yards * 0.9144
		local n = floor(m + 0.5)
		if n >= 1000 then
			fs:SetFormattedText(L["%s km"], ns.Decimal(m / 1000, 1))
		else
			fs:SetFormattedText(L["%d m"], n)
		end
	else
		fs:SetFormattedText(L["%d yd"], yards)
	end
	if d.backingOn then fitPlate(d) end
end

local function etaStep(secs)
	if secs < 60 then return 1 elseif secs < 300 then return 5 elseif secs < 900 then return 15 end
	return 30
end

-- The run speed now (GetUnitSpeed's: a mount's while mounted), yd/s.
local function runSpeed()
	local C = ns.Compat
	local s = C and C.GetRunSpeed and C.GetRunSpeed()
	return s and s > 1 and s or RUN_SPEED
end

local function hideEta()
	etaShown, etaArrive, still.etaEasing, still.etaLeft = nil, nil, false, nil
	etaText:Hide()
end

-- A target's own warning (Nav.SetTarget's `warning`: a dungeon whose way in
-- lies in the other faction's land) stays under the label while it is the
-- target; the walk's hostile-town warning (`warning`) comes after it.
local function withTargetWarning(text)
	local t = Nav.GetTarget()
	local tw = t and t.warning
	if not tw then return text end
	return text ~= "" and (text .. "\n" .. tw) or tw
end

-- An escort under way (the target's `escort`, the NPC's id: the Engine's Own.escortAim, #5009) is said with the
-- follow glyph the step's group mark uses (Media/UI icon-group), in the arrow's colour, before the target's label
-- ("Escort Lakota Windsong"). Built when the label is set, not per frame.
local ESCORT_GLYPH = "icon-group"
local function escortGlyph()
	local r, g, b = RGB("arrow")
	return ("|T%s%s:0:0:0:0:32:32:0:32:0:32:%d:%d:%d|t"):format(UI_MEDIA, ESCORT_GLYPH, floor(r * 255 + 0.5), floor(g * 255 + 0.5), floor(b * 255 + 0.5))
end

-- The target's label as the arrow says it: an escort's with its glyph.
local function ownLabel(t)
	local label = t and t.label or ""
	if t and t.escort and label ~= "" then return escortGlyph() .. " " .. label end
	return label
end

-- The route's label line: the current leg's instruction, and under it the
-- walk's "Hostile town" warning while it is being said. During an escort the
-- escort comes first and the leg is the line under it ("Escort Lakota
-- Windsong" over "Cross the bridge to Darkcloud Pinnacle").
local function routeLabel(T)
	local text = T.CurrentLabel() or ""
	local t = Nav.GetTarget()
	if t and t.escort then
		local own = ownLabel(t)
		text = text ~= "" and own ~= "" and (own .. "\n" .. text) or own .. text
	end
	text = withTargetWarning(text)
	if not warning then return text end
	return text ~= "" and (text .. "\n" .. warning) or warning
end

-- The roam line (Engine.AreaRoam; docs/GUIDE_FORMAT.md "Gathering areas"): resting inside the gathering area the
-- arrow led to, the needle gives way to what to do there, in two lines: "Roam Red Cloud Mesa for Copper Veins" over
-- "Veins show on your minimap" (herbs: "Herbs show …", the step's spawn markers; beasts: "Roam Razormane Grounds for
-- Durotar Tigers and 1 more" (two names at most) over "Loot, then skin them"). `what`: the step's action row's
-- object (KindCraft's GatherObject, two names at most), so the step reads one way in the window and on the arrow;
-- else the area's items or beasts. Open ground named after its nearest subzone (`near`, with `place` and `zone`)
-- reads "Roam near Razor Hill, Durotar, for Copper Veins". A water (Fishing): "Fish here until 150" over its name.
-- -> the two lines, or nil. A literal key each.
local function itemNames(items)
	local C, out = ns.Compat, {}
	for _, id in ipairs(type(items) == "table" and items or {}) do
		local n = C and C.GetItemName and C.GetItemName(id)
		if n and n ~= "" then out[#out + 1] = n end
		if #out == 3 then break end
	end
	if #out == 0 then return nil end
	if #out == 1 then return out[1] end
	local s = out[1]
	for i = 2, #out - 1 do s = string.format(L["%s, %s"], s, out[i]) end
	return string.format(L["%s and %s"], s, out[#out])
end
function Arrow.RoamLines(roam)
	if type(roam) ~= "table" or type(roam.name) ~= "string" then return nil end
	local format = string.format
	local near = roam.near and roam.place and roam.zone
	-- The sentence with the area's name in it, `extra` the format's further values.
	local function say(named, nearKey, ...)
		if near then return format(nearKey, roam.place, roam.zone, ...) end
		return format(named, roam.name, ...)
	end
	if roam.verb == "fish" then
		local first = roam.level and format(L["Fish here until %d"], roam.level) or L["Fish here"]
		return first, near and format(L["%s, %s"], roam.place, roam.zone) or roam.name
	end
	if roam.verb == "skin" then
		if type(roam.what) == "string" then return say(L["Roam %s for %s"], L["Roam near %s, %s, for %s"], roam.what), L["Loot, then skin them"] end
		local lv = type(roam.levels) == "table" and roam.levels or nil
		local first
		-- The area's creatures by name ("Roam Razormane Grounds for Durotar Tigers and Scorpids"), when it says.
		local N, names = ns.Nodes, {}
		for _, npc in ipairs(type(roam.beasts) == "table" and roam.beasts or {}) do
			local n = N and N.KindName and N.KindName(-npc)
			if n and n ~= "" then names[#names + 1] = n end
		end
		if names[1] then
			-- Two names at most: "Durotar Tigers and Mottled Boars", "Durotar Tigers and 2 more".
			local s = names[1]
			if #names == 2 then s = format(L["%s and %s"], s, names[2]) end
			if #names > 2 then s = format(L["%s and %d more"], s, #names - 1) end
			return say(L["Roam %s for %s"], L["Roam near %s, %s, for %s"], s), L["Loot, then skin them"]
		end
		if lv and lv.min and lv.max and lv.max > lv.min then
			first = say(L["Roam %s for beasts (level %d-%d)"], L["Roam near %s, %s, for beasts (level %d-%d)"], lv.min, lv.max)
		elseif lv and lv.min then
			first = say(L["Roam %s for beasts (level %d)"], L["Roam near %s, %s, for beasts (level %d)"], lv.min)
		else
			first = say(L["Roam %s for beasts"], L["Roam near %s, %s, for beasts"])
		end
		return first, L["Loot, then skin them"]
	end
	local what = type(roam.what) == "string" and roam.what or itemNames(roam.items)
	local first
	if what then
		first = say(L["Roam %s for %s"], L["Roam near %s, %s, for %s"], what)
	elseif roam.verb == "herb" then
		first = say(L["Roam %s for herbs"], L["Roam near %s, %s, for herbs"])
	else
		first = say(L["Roam %s for ore"], L["Roam near %s, %s, for ore"])
	end
	-- A paired gathering step's area (Herbalism + Mining, `pair`): both kinds show, the herbs first as the guide's title,
	-- by tracking and by the markers.
	if roam.pair then return first, L["Herbs and veins show on your minimap"] end
	return first, roam.verb == "herb" and L["Herbs show on your minimap"] or L["Veins show on your minimap"]
end
-- The profession's glyph the dial wears while the arrow rests in a gathering area, by the roam's verb: its tab's own
-- (UI.PROFESSION_GLYPH, the house glyphs on the guide tabs), so a redrawn tab glyph is the rest glyph too.
Arrow.ROAM_LINE = { mine = 186, herb = 182, skin = 393, fish = 356 }
Arrow.ROAM_BREATH = math.pi -- radians a second: one swell every two seconds
Arrow.ROAM_GLYPH = 0.44 -- of the dial: the glyph clear of the ring all round (a leg's icon is 0.6)
function Arrow.RoamGlyph(verb)
	local UI = ns.UI
	local name = verb and UI and UI.PROFESSION_GLYPH and UI.PROFESSION_GLYPH[Arrow.ROAM_LINE[verb] or 0]
	return name and ("prof-" .. name) or nil
end
-- The roam of the arrow's area, open ground with its name parts from its candidate (the Engine's `i`; Core/
-- KindCraft.lua KC.AreaParts), naming what its step's row names (KC.GatherObject).
local function roamLines()
	local E = ns.Engine
	local roam = E and E.AreaRoam and E.AreaRoam()
	if type(roam) ~= "table" then return nil end
	local t, KC = Nav.GetTarget(), ns.KindCraft
	local guide = t and t.stepIndex and E.GetGuide and E.GetGuide()
	local step = guide and guide.steps and guide.steps[t.stepIndex]
	local goal = step and step.goals and step.goals[t.goalIndex]
	local what = goal and goal.t == "skill" and KC and KC.GatherObject and KC.GatherObject({ index = t.stepIndex, title = step.title }, goal, nil, 2) or nil
	local c = roam.i and goal and goal.candidates and goal.candidates[roam.i]
	if c and c.near and KC and KC.AreaParts then
		-- Open ground named after its zone itself (a capital's canals: KC.AreaParts says not near) reads by its name,
		-- "Orgrimmar", never "Orgrimmar, Orgrimmar".
		local place, zone, near = KC.AreaParts(c)
		if near then
			roam = { name = roam.name, place = place, zone = zone, near = true, verb = roam.verb, pair = roam.pair, items = roam.items, levels = roam.levels, level = roam.level,
				beasts = roam.beasts }
		end
	end
	roam.what = what
	return Arrow.RoamLines(roam)
end
-- The label's lines and width: the look's (nav.arrowLabelLines, nav.arrowLabelWidth); while the target carries a
-- warning under its label (an escort's respawn note, a dungeon's way in through the other faction's land) it wraps at
-- the arrow's own width with two lines more, so the note stays over the arrow and a long name or another language
-- wraps instead of being cut off.
local function labelLines()
	local t = Nav.GetTarget()
	local warned = t and t.warning
	labelText:SetWidth(warned and min(look.labelWidth, WIDTH) or look.labelWidth)
	labelText:SetMaxLines(max(1, look.lines) + (warned and 2 or 0))
end

-- The roam lines wrap at the arrow's own width (the distance's and the ETA's lines are one line otherwise), so the
-- longer text stays over the arrow's place rather than spreading across the screen; the first in the label's face a
-- step up, not the distance's large figures. Off: the look's own faces again (dialText).
local roamWide = false
local function roamWidth(on)
	if not on and not roamWide then return end
	roamWide = on
	local w = on and frame:GetWidth() or 0
	distText:SetWidth(w)
	etaText:SetWidth(w)
	distText:SetWordWrap(on)
	etaText:SetWordWrap(on)
	if on then
		hudFont(distText, "body", "semibold", textSize(14, look.labelSize), look)
	else
		dialText(D, look)
		labelLines()
	end
end

local tintR, tintG, tintB = RGB("arrow")

-- The ETA / secondary line: text at 80%, or the player's (dialText).
local function etaColor()
	local e = look.etaColor
	if e then
		etaText:SetTextColor(e[1], e[2], e[3], 1)
	else
		local r, g, b = RGB("text")
		etaText:SetTextColor(r, g, b, 0.8)
	end
end

local function skinStyle() return isSkin(style) end

local function setRotation(a) dialRotate(D, a) end

local function showArrow(on) dialShowArrow(D, on, look) end

-- The distance's colour on the way: text, or the player's (nav.arrowDistColor).
local function travelDistColor()
	local c = look.distColor
	if c then distText:SetTextColor(c[1], c[2], c[3]) else distText:SetTextColor(RGB("text")) end
end

-- An instruction leg waiting on its cooldown (Travel.WaitText): the leg's glyph greyed and "Hearthstone ready in
-- 4:12" said, set again only as the whole seconds change. The travel button under the text says it while it shows
-- (Nav/Prompts.lua), and the caption keeps the leg's own words ("Hearth to Razor Hill"); without the button the
-- caption counts down in their place. At 0 the leg's own caption. The arrow points nowhere meanwhile: the leg is cast
-- where the player stands.
local waitShown = -1 -- whole seconds said (0: the leg's own caption; -1: set it again)
local waitOnButton    -- whether the button says them
local function syncWait(T)
	local leg = T and T.CurrentLeg and T.CurrentLeg()
	local wait = leg and T.LegWait and T.LegWait(leg)
	local secs = wait and wait > 0 and math.ceil(wait - 1e-6) or 0
	local P = Nav.prompts
	local onButton = P and P.Shown and P.Shown() or false
	if secs == waitShown and onButton == waitOnButton then return end
	if (secs > 0) ~= (waitShown > 0) or waitShown < 0 then
		local r, g, b = RGB(secs > 0 and "textDim" or "arrow")
		legIcon:SetVertexColor(r, g, b, 1)
	end
	waitShown, waitOnButton = secs, onButton
	local caption
	if secs > 0 then caption = onButton and leg.label or T.WaitText(leg) end
	distText:SetText(caption or (T and T.CurrentLabel() or ""))
end

local routingPointed = false -- in the "routing" mode, the arrow shown on its straight bearing

-- The dial at rest wearing a glyph (Media/UI `name`): the ring alone (arrived-ring) with the glyph in the core's
-- place, in the arrival colour; a skin's arrival check, which would stand on the glyph, stays off.
local function restGlyph(name)
	ring:SetTexture(MEDIA .. "arrived-ring")
	legIcon:SetTexture(UI_MEDIA .. name)
	legIcon:SetSize(DIAL * Arrow.ROAM_GLYPH, DIAL * Arrow.ROAM_GLYPH)
	legIcon:SetTexCoord(0, 1, 0, 1)
	legIcon:SetVertexColor(RGB("arrowNear"))
	legIcon:SetAlpha(1)
	legIcon:Show()
	skinCheck:Hide()
	D.noCheck = true
end

-- The modes whose lines say what to do in the label's place (the label hidden, the lines wrapped at the arrow's width).
local function ownLines(m) return m == "roam" or m == "escort" end

-- The escorted NPC in sight (mode "escort", Nav/Escort.lua): "Stay with her" over the yards left to where the walk
-- ends, set again only as the whole yards or the NPC's known sex change.
local escortSex = -1
local function syncEscort(dist)
	local yards = dist and floor(dist + 0.5) or nil
	local E = Nav.escort
	local sex = E and E.Sex() or nil
	if yards == lastYards and sex == escortSex then return end
	lastYards, escortSex = yards, sex
	local stay = sex == 3 and L["Stay with her"] or sex == 2 and L["Stay with him"] or L["Stay close"]
	etaText:SetText(yards and (stay .. "\n" .. L["%s to go"]:format(ns.FormatDistance(yards))) or stay)
end

local syncParticles

local function setMode(m)
	if m == mode then return end
	mode = m
	if m == "travel" then D.near = nil end -- repaint after a mode or theme change
	turnVel = 0 -- a speed from before an arrival or an instruction does not carry into the next walk
	if roamWide and not ownLines(m) then roamWidth(false) end
	local travel, done, act, idle = m == "travel", m == "arrived" or m == "arrived-underwater" or m == "search" or ownLines(m), m == "instruction", m == "idle"
	-- Waiting for a walking route, the arrow points straight at what the walk will lead to.
	local routing = m == "routing"
	dial:SetShown(travel or done or act or idle or routing)
	grabArea(travel or done or act or idle or routing)
	showArrow(travel)
	syncParticles(travel)
	routingPointed = false
	dialArrival(D, done, look)
	if act then halo:SetShown(look.glow) end
	legIcon:SetAlpha(1)
	legIcon:SetShown(act)
	dialLayout(D, look, not travel or look.distance)
	lastYards = nil
	lastDist, closeMoving, closeNow, closeSum, closeWeight = nil, false, 0, CLOSE_PRIOR, CLOSE_PRIOR
	hideEta()
	if m == "submerged" or m == "arrived-underwater" or m == "water-depth" then
		local t = Nav.GetTarget()
		labelText:SetText(t and t.label or "")
		routeSeen = -2
	end
	if done then
		pulse = 0
		-- The arrival ring with its core; at rest in a gathering area the ring alone (arrived-ring), the profession's
		-- glyph in the core's place (the core under it read as a keyhole).
		ring:SetTexture(MEDIA .. "arrived")
		D.noCheck = nil
		distText:SetTextColor(RGB("arrowNearText"))
		-- An area objective is never done by standing somewhere: look around,
		-- then move on (a click on the arrow, or the next spot comes up by itself).
		distText:SetText(m == "search" and L["Search here"] or m == "arrived-underwater" and L["Arrived underwater"] or L["Arrived"])
		if m == "search" then
			etaColor()
			etaText:SetText(L["Click the arrow for the next spot"])
			etaText:Show()
		elseif m == "roam" then
			-- Inside the gathering area: what to do there, in the arrow's place, and the profession's glyph in the
			-- dial (Arrow.RoamGlyph), breathing gently unless ui.reduceMotion holds it still (Fitz, 0.4.4).
			local first, second = roamLines()
			roamWidth(true)
			-- The label on the way ("Mine Copper Veins in Palemane Rock") would say the roam line again: it gives way.
			dialLayout(D, look, not travel or look.distance, true)
			distText:SetText(first or L["Arrived"])
			etaColor()
			etaText:SetText(second or "")
			etaText:SetShown(second ~= nil)
			local E = ns.Engine
			local roam = E and E.AreaRoam and E.AreaRoam()
			local glyph = Arrow.RoamGlyph(roam and roam.verb)
			if glyph then
				restGlyph(glyph)
				Arrow.roamT = 0
			end
		elseif m == "escort" then
			-- The escorted NPC in sight (#5009): no direction to give (the client tells no NPC's position), so the
			-- dial wears the follow glyph and the lines say whom and how far is left (syncEscort).
			roamWidth(true)
			dialLayout(D, look, true, true)
			local t = Nav.GetTarget()
			distText:SetText(t and t.label or "")
			etaColor()
			escortSex = -1
			syncEscort(nil)
			etaText:Show()
			restGlyph(ESCORT_GLYPH)
		end
	elseif m == "far" then
		local r, g, b = RGB("place")
		distText:SetTextColor(r, g, b, 1)
		distText:SetText(Nav.GetTargetZoneName() or L["Unknown zone"])
		etaColor()
		etaText:SetText(L["On another continent"])
		etaText:Show()
	elseif m == "water-depth" then
		distText:SetTextColor(RGB("text"))
	elseif m == "submerged" then
		distText:SetTextColor(RGB("text"))
		distText:SetText(L["Under water nearby: swim down to it"])
	elseif m == "routing" then
		distText:SetTextColor(RGB("textDim"))
		distText:SetText(L["Finding a walking route"])
	elseif m == "unmapped" then
		distText:SetTextColor(RGB("textDim"))
		distText:SetText("")
		lastYards = nil
	elseif m == "nopos" then
		-- Nothing to point at or measure; the label (target or route leg) stays.
		distText:SetTextColor(RGB("textDim"))
		distText:SetText(L["No position here"])
	elseif act then
		-- Act here: "Fly to Lakeshire", "Take the zeppelin to Undercity", "Hearth to Goldshire".
		local T = Nav.travel
		local leg = T and T.CurrentLeg and T.CurrentLeg()
		legIcon:SetSize(DIAL * Arrow.LEG_ICON_SIZE, DIAL * Arrow.LEG_ICON_SIZE)
		-- The leg's way of travel in the house's own glyph (legGlyph), in the arrow's colour (greyed while it waits:
		-- syncWait), the glow behind it.
		legIcon:SetTexture(UI_MEDIA .. legGlyph(leg))
		legIcon:SetTexCoord(0, 1, 0, 1)
		local r, g, b = RGB("arrow")
		local hr, hg, hb = glowRGB(r, g, b)
		halo:SetVertexColor(hr, hg, hb, min(1, 0.45 * look.glowStrength))
		distText:SetTextColor(RGB("arrowText"))
		waitShown = -1
		syncWait(T)
		local target = Nav.GetTarget()
		labelText:SetText(target and target.label or "")
		etaColor()
	elseif idle then
		-- No target, with nav.arrowNoTarget "dim": a faint ring keeps the
		-- arrow's place on screen.
		local r, g, b = RGB("textDim")
		local own = skinStyle()
		local t = own and skinRing or ring
		t:SetVertexColor(r, g, b, 0.35)
		ring:SetSize(DIAL, DIAL)
		t:Show()
		distText:SetTextColor(r, g, b)
		distText:SetText(L["No waypoint"])
	else
		travelDistColor()
		etaColor()
		local T = Nav.travel
		if T and T.Active() then labelText:SetText(routeLabel(T)) end
	end
	-- The travel button stands just past the text this mode set (Nav/Prompts.lua).
	local P = Nav.prompts
	if P and P.Update then P.Update() end
end

local function tint(r, g, b)
	tintR, tintG, tintB = r, g, b
	dialTint(D, r, g, b, look)
end

-- The far colour away, the near colour up close (blend).
local function applyColor(dist, radius)
	local r, g, b, near, prox = blend(style, dist, radius, look)
	prox = prox or 0
	if near == D.near and abs(prox - (D.prox or 0)) < MIX_STEP and abs(r - tintR) < MIX_STEP and abs(g - tintG) < MIX_STEP and abs(b - tintB) < MIX_STEP then return end
	D.near = near
	D.prox = prox
	tint(r, g, b)
end

-- nav.arrowStyle changed: swap textures in place, keeping heading and colour.
local function applyStyle(new)
	if new == style then return end
	style = new
	D.style = new
	D.shownFrame, D.nextFrame, D.mix, D.lastRot = -1, -1, -1, nil
	showArrow(mode == "travel")
	setRotation(curAngle)
	tint(tintR, tintG, tintB)
end

-- The look settings changed (or the theme): the text, where it sits, the
-- glow and the arrival, in place; heading, target and timing stay.
local function applyLook()
	readLook(look)
	dialText(D, look)
	labelLines()
	dialLayout(D, look, mode ~= "travel" or look.distance, ownLines(mode))
	grabArea(grabOnDial)
	etaColor()
	if mode == "travel" then
		showArrow(true)
		tint(tintR, tintG, tintB)
		travelDistColor()
	elseif mode == "arrived" or mode == "arrived-underwater" or mode == "submerged" or mode == "water-depth" or mode == "search" or mode == "instruction" or mode == "idle" or ownLines(mode) then
		local m = mode
		mode = nil
		setMode(m)
	end
end

-- Shortest Path Forever's own arrow guides while the target is handed to it (Nav/Handoff.lua),
-- TomTom's while it is used and can point at the target (Nav.TomTomArrowGuides). Hiding
-- Polestar takes it unless the arrow is kept (ns.ArrowHidden). With nav.arrowToFollower, an
-- addon that shows the target itself (Nav.API.Follow with `shows`) does; with nav.gameMarker,
-- the game's own marker while it shows the way (Nav.GameMarkerShows, Nav/Bridges.lua).
local function shouldShow()
	return ns.Get("nav.arrow") and not ns.ArrowHidden() and not Nav.HiddenWithGuide() and Nav.GetTarget() ~= nil
		and not Nav.TomTomArrowGuides() and not Nav.HandedOff()
		and not (ns.Get("nav.arrowToFollower") and Nav.FollowerShows and Nav.FollowerShows())
		and not (Nav.GameMarkerShows and Nav.GameMarkerShows())
end

-- With no target and nav.arrowNoTarget "dim", the arrow stays as a faint
-- ring (mode "idle") where it would show: not on a taxi or in an instance.
local function idleShown()
	if ns.Get("nav.arrowNoTarget") ~= "dim" or not ns.Get("nav.arrow") or Nav.GetTarget() ~= nil or Nav.HiddenWithGuide() then return false end
	local C = ns.Compat
	if C and ((C.IsInInstance and C.IsInInstance()) or (C.IsOnTaxi and C.IsOnTaxi())) then return false end
	return true
end

-- The trip time, `secs` from now (the route's whole time with `total`), as above.
local function showSeconds(secs, total, run)
	local now = GetTime()
	local T = Nav.travel
	local leg = T and T.CurrentLeg and T.CurrentLeg() or false
	local target = Nav.GetTarget()
	run = run or runSpeed()
	if not etaArrive or target ~= etaTarget or leg ~= etaLeg or total ~= etaTotal or abs(run - etaRun) > 0.05 then
		etaTarget, etaLeg, etaTotal, etaRun = target, leg, total, run
		etaArrive, etaShown, still.etaEasing, still.etaLeft = now + secs, nil, false, secs
	else
		etaArrive = etaArrive + (now + secs - etaArrive) * min(1, (now - etaAt) / ETA_EASE)
		local curLeft = etaArrive - now
		still.etaEasing = total == true and still.etaLeft ~= nil and abs(curLeft - still.etaLeft) > 0.05
		still.etaLeft = curLeft
	end
	etaAt = now
	local left = etaArrive - now
	if left < 0 then left = 0 end
	local step = etaStep(left)
	if not etaShown or abs(left - etaShown) >= ETA_HOLD * step then
		local q = floor(left / step + 0.5) * step
		if q ~= etaShown then
			etaShown = q
			etaText:SetFormattedText(total and L["%d:%02d total"] or "%d:%02d", floor(q / 60), q % 60)
			if D.backingOn then fitPlate(D) end
		end
	end
	etaText:Show()
end

-- The label line follows the route: the current leg's instruction while a
-- route is active, the target's label otherwise. A walk entering the other
-- faction's towns says so once, as it starts (Travel.TakeWarning), for
-- WARN_SECONDS: under the step, or under the target's label when the walk
-- is the whole route.
local function syncLabel(T, routed)
	local leg = not routed and T ~= nil and T.CurrentLeg and T.CurrentLeg()
	local lone = leg and leg.kind == "walk" or false
	if warning and (not (routed or lone) or GetTime() >= warnUntil) then
		warning = nil
		routeSeen = -2
	end
	if routed then
		if T.version ~= routeSeen then
			routeSeen = T.version
			local w = T.TakeWarning and T.TakeWarning()
			if w then warning, warnUntil = w, GetTime() + WARN_SECONDS end
			labelText:SetText(routeLabel(T))
			if mode == "instruction" then mode = nil end
		end
		return
	end
	if lone and T.version ~= loneSeen then
		loneSeen = T.version
		local w = T.TakeWarning and T.TakeWarning()
		if w then warning, warnUntil, routeSeen = w, GetTime() + WARN_SECONDS, -2 end
	end
	if routeSeen ~= -1 then
		routeSeen = -1
		local target = Nav.GetTarget()
		local text = withTargetWarning(ownLabel(target))
		if warning then text = text ~= "" and (text .. "\n" .. warning) or warning end
		labelText:SetText(text)
	end
end

-- One world sample; returns false when the arrow has hidden itself.
local function sample(elapsed, fromStill)
	if fromStill == "hide" or (not fromStill and not shouldShow()) then
		if idleShown() then
			setMode("idle")
			return true
		end
		frame:Hide()
		return false
	end
	local useRead = fromStill and still.hasRead
	local state, dist, angle, _, _, measured
	if useRead then
		state, dist, angle, _, _, measured = Nav.Sample(still.x, still.y, still.c, still.f or false)
	else
		state, dist, angle, _, _, measured = Nav.Sample()
	end
	if Nav.IsHiddenState(state) then
		frame:Hide()
		return false
	end
	local hint = (state == "travel" or state == "unmapped") and Nav.FloorHint and Nav.FloorHint() or nil
	if hint ~= floorShown then
		floorShown = hint
		if hint then
			floorIcon:SetTexture(UI_MEDIA .. (hint == "up" and "chevron-up" or "chevron-down"))
			floorIcon:SetVertexColor(RGB("text"))
		end
		floorIcon:SetShown(hint ~= nil)
	end
	local T = Nav.travel
	local routed = T ~= nil and T.Active() or false
	if state == "water-depth" then
		setMode(state)
		local yards = floor(dist + .5)
		if lastYards ~= yards then
			lastYards = yards
			distText:SetFormattedText(L["%d yd below you: swim down"], yards)
			if D.backingOn then fitPlate(D) end
		end
		return true
	end
	if state == "submerged" or state == "arrived-underwater" then
		setMode(state)
		return true
	end
	syncLabel(T, routed)
	-- The escorted NPC in sight (the target's `escort`, Nav/Escort.lua): stay with it, the yards left to where the
	-- walk ends under that.
	local t = Nav.GetTarget()
	local E = Nav.escort
	if t and t.escort and E and (state == "travel" or state == "routing" or state == "arrived" or state == "unmapped") and E.InSight(t.escort) then
		setMode("escort")
		syncEscort(dist or Nav.GetDistance())
		return true
	end
	-- Resting inside a gathering area (Nav's target.roam): the roam line, not "Arrived".
	if state == "arrived" then
		if t and t.roam and roamLines() then
			setMode("roam")
			return true
		end
	end
	if state == "far" or state == "arrived" or state == "search" or state == "nopos" or state == "unmapped" then
		setMode(state)
		if state == "unmapped" then
			-- No walk to measure along: the straight-line distance to the target.
			local dn, dw = Nav.TargetOffset()
			local yards = dn and floor(sqrt(dn * dn + dw * dw) + 0.5)
			if yards ~= lastYards then
				lastYards = yards
				still.setDist(D, yards, look.metric)
			end
		end
		return true
	end
	if state == "instruction" then
		setMode("instruction")
		syncWait(T)
		local secs = showEta and T.Remaining(nil)
		if secs then showSeconds(secs, true, useRead and still.spd or nil) else hideEta() end
		return true
	end

	local routing = state == "routing"
	setMode(routing and "routing" or "travel")
	-- Waiting for the walk: the arrow shows once there is a bearing (what the walk leads to is on this map).
	if routing and angle and not routingPointed then
		routingPointed = true
		showArrow(true)
	end
	if angle then
		local f
		if useRead then f = still.f else f = facing() end
		local bearing = f and wrap(angle + f) or angle
		if not hasAngle or byBearing ~= (f ~= nil) then
			byBearing = f ~= nil
			curBearing, hasAngle, turnVel = bearing, true, 0
			curAngle = angle
			setRotation(curAngle)
		end
		goalAngle = bearing
	end
	-- The caption stays "Finding a walking route" until the walk is in.
	if routing then return true end

	local yards = floor(dist + 0.5)
	if yards ~= lastYards then
		lastYards = yards
		still.setDist(D, yards, look.metric)
	end
	applyColor(dist, t and t.r or Nav.DEFAULT_RADIUS)

	if showEta then
		local run = useRead and still.spd or runSpeed()
		if routed then
			-- Whole-route time: legs ahead plus this walk (`measured`: dist is along a path).
			local secs = T.Remaining(dist, measured)
			if secs then showSeconds(secs, true, run) else hideEta() end
			return true
		end
		-- Off a route: the distance over the speed the player closes in at, that is the run speed (a mount's
		-- included) times the share of it that closes in. That share is averaged over about CLOSE_EASE seconds
		-- of closing in (closeSum / closeWeight, from CLOSE_PRIOR's start, not eased up from 0) and
		-- taken between CLOSE_FLOOR and all of it: a weave or a zigzag slows the count a little. A stretch that
		-- doesn't close in (a detour round a rock, a turn back, a stop for a fight) tells nothing about that
		-- speed: the time stops counting down meanwhile instead of leaping up. Shown while the player closes
		-- in now (closeNow, the share over the last half second, above CLOSE_SHOW; once shown, until they move
		-- away, under CLOSE_AWAY). Only samples a move went on through count (not the one it starts in, part
		-- standing), and only timed ones: an out-of-band Refresh (sample(0)) would otherwise shorten the next
		-- interval's distance without shortening its time, overestimating the closing speed.
		if elapsed > 0 then
			local moved = lastDist ~= nil and dist ~= lastDist
			if moved and closeMoving then
				local f = (lastDist - dist) / elapsed / run
				if f > 1 then f = 1 elseif f < -1 then f = -1 end
				closeNow = closeNow + (f - closeNow) * min(1, elapsed * 2)
				if f > CLOSE_SHOW then
					local a = min(1, elapsed / CLOSE_EASE)
					closeSum = closeSum + (f - closeSum) * a
					closeWeight = closeWeight + (1 - closeWeight) * a
				end
			end
			lastDist, closeMoving = dist, moved
		end
		if closeNow > CLOSE_SHOW or etaShown and closeNow > CLOSE_AWAY then
			showSeconds(dist / (run * max(min(closeSum / closeWeight, 1), CLOSE_FLOOR)), false, run)
		else
			hideEta()
		end
	end
	return true
end

-- Standing still (the same position, height, facing, run speed, target and route, with nothing ticking or
-- easing): skip world sampling altogether while UnitPosition confirms stillness, or throttle to STILL_INTERVAL
-- when the client gives no UnitPosition; and skip turning once the dial rests on its bearing (#3881).
-- Movement, facing turns, mount/speed changes, target or route updates, and zone/setting events wake at once.
local function stillState()
	still.hasRead = false
	if not shouldShow() then
		still.at = nil
		return "hide"
	end
	if mode == nil or mode == "routing" or mode == "instruction" or mode == "escort"
		or mode == "water-depth" or mode == "submerged" then
		still.at = nil
		return "active"
	end
	local C = ns.Compat
	if C and ((C.IsInInstance and C.IsInInstance()) or (C.IsOnTaxi and C.IsOnTaxi())) then
		still.at = nil
		return "active"
	end
	if warning and GetTime() >= warnUntil then
		still.at = nil
		return "active"
	end
	local T = Nav.travel
	local t = Nav.GetTarget()
	if t and t.escort then
		still.at = nil
		return "active"
	end
	local x, y, z, c
	if UnitPosition then
		local ok, ux, uy, uz, uc = pcall(UnitPosition, "player")
		if ok then
			local r = C and C.Readable
			if r then ux, uy, uz, uc = r(ux), r(uy), r(uz), r(uc) end
			if type(ux) == "number" and type(uy) == "number" and uc ~= nil then
				x, y, z, c = ux, uy, uz, uc
			end
		end
	end
	local f, v, spd = facing(), T and T.version, runSpeed()
	local indoors = C and C.IsIndoors and C.IsIndoors() or false
	local same = still.at ~= nil and c == still.c and x == still.x and y == still.y and z == still.z
		and f == still.f and t == still.t and v == still.v and spd == still.spd and indoors == still.indoors
	still.at, still.c, still.x, still.y, still.z, still.f, still.t, still.v, still.spd, still.indoors = true, c, x, y, z, f, t, v, spd, indoors
	still.hasRead = true
	if not same then return "active" end
	if c ~= nil then
		if closeMoving or (showEta and etaArrive ~= nil and still.etaEasing) then return "active" end
		local W = Nav.walk
		if W and W.FloorDue and W.FloorDue() then return "blind" end
		return "still"
	end
	return "blind"
end

frame:SetScript("OnUpdate", ns.Safe(function(_, elapsed)
	-- The faint ring with no target is still: target changes, settings and
	-- zone events bring the arrow back (Refresh).
	if mode == "idle" then return end
	accum = accum + elapsed
	local sampledF = false
	if accum >= SAMPLE_INTERVAL then
		local st = stillState()
		if st == "still" then
			accum = 0
			if still.hasRead then sampledF = still.f end
		elseif st == "hide" then
			accum = 0
			if not sample(0, "hide") then return end
		elseif st == "active" or accum >= still.interval then
			local step = accum
			accum = 0
			if still.hasRead then sampledF = still.f end
			if not sample(step, true) then return end
		end
	end
	if (mode == "travel" or mode == "routing") and hasAngle then
		local f
		if byBearing then
			if sampledF ~= false then f = sampledF else f = facing() end
		end
		if abs(turnVel) < 1e-4 and abs(wrap(goalAngle - curBearing)) < 1e-4 then
			local shown = f and wrap(curBearing - f) or curBearing
			if abs(wrap(shown - curAngle)) <= 1e-4 then return end
		end
		curBearing, turnVel = turnStep(curBearing, turnVel, goalAngle, elapsed, look.turnRate)
		local shown = f and wrap(curBearing - f) or curBearing
		-- ~0.14 deg deadband while moving; tightens to 5e-4 rad as the bearing settles at rest.
		local eps = (abs(wrap(goalAngle - curBearing)) < 5e-4 and abs(turnVel) < 0.05) and 5e-4 or 0.0025
		if abs(wrap(shown - curAngle)) > eps then
			curAngle = shown
			setRotation(curAngle)
		end
	elseif mode == "arrived" or mode == "arrived-underwater" or mode == "search" or mode == "roam" then
		if look.pulse then
			pulse = pulse + elapsed
			dialPulse(D, pulse)
		end
		-- The roam glyph breathes (an alpha swell, Arrow.ROAM_BREATH radians a second); still under ui.reduceMotion.
		if mode == "roam" and Arrow.roamT and legIcon:IsShown() then
			local A = ns.Anim
			if A and A.Reduced and A.Reduced() then
				legIcon:SetAlpha(1)
			else
				Arrow.roamT = Arrow.roamT + elapsed
				legIcon:SetAlpha(0.7 + 0.3 * (0.5 + 0.5 * math.cos(Arrow.roamT * Arrow.ROAM_BREATH)))
			end
		end
	end
end))

frame:SetScript("OnShow", function()
	still.at, still.etaEasing, still.etaLeft = nil, false, nil
	accum, hasAngle, etaArrive = 0, false, nil -- shown again (after a flight, a loading screen): the time is taken afresh
end)
-- Another addon taking the arrow out of sight is told once (ns.WatchSight).
-- After the OnShow above: SetScript drops a hooked script.
ns.WatchSight(frame, "arrow")

---------------------------------------------------------------------------
-- Moving, settings
---------------------------------------------------------------------------

local function applyPosition()
	frame:ClearAllPoints()
	local pos = ns.Get("nav.arrowPos")
	if type(pos) == "table" and type(pos.point) == "string" then
		frame:SetPoint(pos.point, UIParent, pos.relPoint or pos.point, tonumber(pos.x) or 0, tonumber(pos.y) or 0)
	else
		frame:SetPoint("TOP", UIParent, "TOP", 0, -140)
	end
end

function Nav.ResetArrowPosition()
	ns.Set("nav.arrowPos", nil)
end

-- Dragged from the first pixel (ns.DragWindow); the spot saved on the drop.
ns.DragWindow(frame, frame, { locked = function() return ns.DragLocked() end, onStop = function(self)
	local point, _, relPoint, x, y = self:GetPoint(1)
	if point then ns.Set("nav.arrowPos", { point = point, relPoint = relPoint, x = x, y = y }) end
end })

frame:SetScript("OnEnter", function(self)
	mover:SetShown(not ns.DragLocked())
	GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
	GameTooltip:SetText(L["Polestar arrow"])
	GameTooltip:AddLine(ns.Get("ui.lockHud") and L["Shift-drag to move."] or L["Drag to move."], RGB("text"))
	local target = Nav.GetTarget()
	if target and target.spots then GameTooltip:AddLine(L["Click for the next spot."], RGB("text")) end
	if ns.Theme then ns.Theme.TipDots(GameTooltip) end
	GameTooltip:Show()
end)

frame:SetScript("OnLeave", function()
	mover:Hide()
	GameTooltip:Hide()
end)

-- A click (not a drag) on an area objective's arrow moves on to its next spot:
-- not after a move, nor after the client's drag start (a locked drag).
local dragged = false
frame:HookScript("OnMouseDown", function() dragged = false end)
frame:SetScript("OnDragStart", function() dragged = true end)
frame:HookScript("OnMouseUp", function(_, button)
	if button == "LeftButton" and not dragged and not ns.DragMoved(frame) then Nav.NextSpot() end
end)

-- Opacity: nav.arrowAlpha, times nav.arrowCombatAlpha in combat. Faded out
-- (combat opacity 0) the arrow lets the mouse through: no click to the next
-- spot, drag or tooltip from a frame nobody sees (#5248). The frame is the
-- addon's own, not a protected one, so its mouse may change in combat.
local inCombat = InCombatLockdown and InCombatLockdown() and true or false
local function applyAlpha()
	local a = clamp(ns.Get("nav.arrowAlpha"), 0.1, 1, 1)
	if inCombat then a = a * clamp(ns.Get("nav.arrowCombatAlpha"), 0, 1, 1) end
	frame:SetAlpha(a)
	local takesMouse = a > 0
	if takesMouse == frame:IsMouseEnabled() then return end
	frame:EnableMouse(takesMouse)
	if not takesMouse then
		ns.StopDrag(true, frame) -- a move under way ends where it is, saved
		mover:Hide()
		if GameTooltip:GetOwner() == frame then GameTooltip:Hide() end
	end
end
ns.RegisterEvent("PLAYER_REGEN_DISABLED", function() inCombat = true; applyAlpha() end)
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function() inCombat = false; applyAlpha() end)

-- Shared zero-allocation ambient particle emitter for crafted 3D skin arrows:
-- driven by contexts.live.arrowParticle + contexts.live.arrowFx ("fall", "rise",
-- "twinkle", and *_add additive variants). Automatically hides on non-3D styles,
-- non-travel modes, or Reduce Motion.
do
	local cos = math.cos
	local particleHost, particles, particleTex, particleMotion, particleAdd
	local PARTICLE_SPECS = {
		{ x = -22, y =  14, sz = 11, dur = 3.2, ph = 0.00, drift = -6, sway = 5.5, spin =  1.2 },
		{ x =  18, y =  10, sz =  9, dur = 2.7, ph = 0.21, drift =  7, sway = 4.8, spin = -1.5 },
		{ x =  -8, y =  18, sz = 12, dur = 3.6, ph = 0.43, drift =  4, sway = 6.2, spin =  0.9 },
		{ x =  25, y =   4, sz =  8, dur = 2.4, ph = 0.62, drift =  5, sway = 4.2, spin = -1.8 },
		{ x = -27, y =   2, sz = 10, dur = 3.0, ph = 0.78, drift = -7, sway = 5.0, spin =  1.4 },
		{ x =   6, y =  16, sz =  9, dur = 2.8, ph = 0.34, drift = -3, sway = 4.5, spin = -1.1 },
		{ x = -14, y =   8, sz = 10, dur = 3.4, ph = 0.89, drift =  6, sway = 5.2, spin =  1.3 },
	}

	local function particleOnUpdate(_, dt)
		if not particles then return end
		local motion = particleMotion or "twinkle"
		for i = 1, #particles do
			local p = particles[i]
			p.t = p.t + dt
			local f = (p.t / p.dur) % 1
			local px, py, alpha
			if motion == "fall" then
				px = p.x + sin(f * 6.2832 + p.ph * 6.2832) * p.sway + f * p.drift
				py = p.y - f * 38
			elseif motion == "rise" then
				px = p.x + sin(f * 6.2832 + p.ph * 6.2832) * p.sway + f * p.drift
				py = p.y - 18 + f * 38
			else
				px = p.x + sin(f * 6.2832 + p.ph * 6.2832) * (p.sway * 0.75)
				py = p.y + cos(f * 6.2832 + p.ph * 6.2832) * 5
			end
			if f < 0.18 then
				alpha = f / 0.18
			elseif f > 0.72 then
				alpha = (1 - f) / 0.28
			else
				alpha = 1
			end
			p.tex:ClearAllPoints()
			p.tex:SetPoint("CENTER", particleHost, "CENTER", px, py)
			if p.tex.SetRotation then p.tex:SetRotation(p.t * p.spin) end
			p.tex:SetAlpha(alpha * (particleAdd and 0.92 or 0.86))
		end
	end

	function syncParticles(travelOn)
		local fxTex = contexts.live.arrowParticle
		local on = (travelOn ~= false) and mode == "travel" and style == "3d" and D.baked3d
			and fxTex ~= nil and not ns.Get("ui.reduceMotion")
		if not on then
			if particleHost then
				particleHost:SetScript("OnUpdate", nil)
				particleHost:Hide()
			end
			return
		end
		if not particleHost then
			particleHost = CreateFrame("Frame", nil, dial)
			particleHost:SetAllPoints(dial)
			particleHost:SetFrameLevel(dial:GetFrameLevel() + 2)
			particles = {}
			for i = 1, #PARTICLE_SPECS do
				local sp = PARTICLE_SPECS[i]
				local t = particleHost:CreateTexture(nil, "OVERLAY", nil, 5)
				t:SetSize(sp.sz, sp.sz)
				particles[i] = { tex = t, x = sp.x, y = sp.y, dur = sp.dur, ph = sp.ph, drift = sp.drift, sway = sp.sway, spin = sp.spin, t = sp.ph * sp.dur }
			end
		end
		local fx = contexts.live.arrowFx or "twinkle"
		local isAdd = fx:sub(-4) == "_add"
		local motion = isAdd and fx:sub(1, -5) or fx
		if particleTex ~= fxTex or particleAdd ~= isAdd then
			particleTex, particleAdd = fxTex, isAdd
			local blendMode = isAdd and "ADD" or "BLEND"
			for i = 1, #particles do
				particles[i].tex:SetTexture(fxTex)
				particles[i].tex:SetBlendMode(blendMode)
				particles[i].tex:SetVertexColor(1, 1, 1, 1)
			end
		end
		particleMotion = motion
		particleHost:Show()
		particleHost:SetScript("OnUpdate", particleOnUpdate)
	end
end

-- The 3D sheets for the arrow's size on screen (dialSharp), drawn again
-- after a swap.
local function sharpen()
	local rawStyle = ns.Get("nav.arrowStyle")
	local skinPick = rawStyle == "skin" or rawStyle == nil or skinArrowOverride(rawStyle) ~= nil
	if dialSharp(D, skinPick) then
		setRotation(curAngle)
		tint(tintR, tintG, tintB)
	end
	syncParticles()
end
ns.RegisterEvent("UI_SCALE_CHANGED", sharpen)
ns.RegisterEvent("DISPLAY_SIZE_CHANGED", sharpen)

-- The settings and the theme read in the arrow's theme, each in a block of
-- its own: off the main chunk's locals.
do
	local function onSettings(self)
		frame:SetScale(clamp(ns.Get("nav.arrowScale"), 0.5, 2, 1))
		applyAlpha()
		lastYards = nil -- nav.distanceUnit: redraw the distance on the next sample
		showEta = ns.Get("nav.arrowEta") and true or false
		if not showEta and mode == "travel" then hideEta() end
		local rawStyle = ns.Get("nav.arrowStyle")
		readSkin(contexts.live, rawStyle)
		applyStyle(Arrow.StyleFor(rawStyle))
		sharpen()
		local T = ns.Theme
		if T and T.SkinHook then T.SkinHook("arrow", frame, style, Arrow.skinParts) end
		applyLook()
		applyPosition()
		self:Refresh(true)
	end

	function Arrow:OnSettings()
		local theme, scheme = look.theme, look.scheme
		readLook(look)
		-- A theme of its own picked, or the windows' again: everything it paints read in it anew.
		if look.theme ~= theme or look.scheme ~= scheme then self:OnTheme() end
		themed(look, onSettings, self)
	end
end

-- The style a setting stands for on the live arrow: "skin" takes its theme's skin's.
function Arrow.StyleFor(v) return styleIn(v, contexts.live) end

-- The countdown line (timerText): while a timed quest's timer runs, the
-- countdown of the arrow's target's quest, else of the timer that ends
-- first (a "Fly to" or a walk on the way to a delivery's hand-in has no
-- quest of its own), as Timed.Countdown words and colours it. Set on
-- QUEST_TIMER (each second a timer runs, once when the last one stops) and
-- on a new target; no work of its own per frame.
local timerShown -- the countdown on screen, or nil
local function syncTimer()
	local T = ns.Timed
	local text
	if T then
		local target = Nav.GetTarget()
		local q = target and target.quest
		text = q and T.Countdown(q)
		if not text then
			q = T.Soonest()
			text = q and T.Countdown(q)
		end
	end
	if text == timerShown then return end
	local was = timerShown ~= nil
	timerShown = text
	if text then timerText:SetText(text) end
	if was ~= (text ~= nil) then
		timerText:SetShown(text ~= nil)
		D.timerOn = text ~= nil
		dialLayout(D, look, mode ~= "travel" or look.distance, ownLines(mode))
	end
end
Arrow.SyncTimer = syncTimer
ns.On("QUEST_TIMER", syncTimer)

do
	local function onTheme()
		local rawStyle = ns.Get("nav.arrowStyle")
		readSkin(contexts.live, rawStyle)
		applyStyle(Arrow.StyleFor(rawStyle))
		sharpen()
		dialText(D, look)
		labelLines()
		etaColor()
		Nav.SetHudFont(timerText, "small", skinStyle() and 11 or 12, contexts.live.ink)
		-- Its colours are the theme's: set it afresh.
		timerShown = nil
		timerText:Hide()
		D.timerOn = false
		dialLayout(D, look, mode ~= "travel" or look.distance)
		syncTimer()
		mover:SetColorTexture(Nav.Wash("mover", contexts.live.ink))
		local m = mode
		mode = nil
		if m then setMode(m) end
	end

	function Arrow:OnTheme()
		readLook(look)
		themed(look, onTheme)
		-- The live frame is the windows' skin's and layout's to hook, whatever theme it is drawn in.
		local Theme = ns.Theme
		if Theme and Theme.SkinHook then Theme.SkinHook("arrow", frame, style, Arrow.skinParts) end
	end
end

function Arrow:OnTarget(target)
	labelLines()
	labelText:SetText(withTargetWarning(ownLabel(target)))
	-- No escort to look for any more: the NPC's nameplates are not noted (Nav/Escort.lua).
	if not (target and target.escort) and Nav.escort then Nav.escort.Stop() end
	mode, hasAngle, routeSeen, loneSeen, warning, still.at = nil, false, -1, -1, nil, nil
	syncTimer()
	self:Refresh()
end

-- Show/hide from outside OnUpdate (target change, events, ticker).
function Arrow:Refresh(force)
	if frame:IsShown() then
		-- On the 1 s nav ticker, OnUpdate is already sampling the shown arrow.
		if force == "tick" and mode ~= "idle" then return end
		still.at = nil
		sample(0)
	elseif shouldShow() then
		still.at = nil
		local state = Nav.Sample()
		if not Nav.IsHiddenState(state) then
			frame:Show()
			sample(0)
		end
	elseif idleShown() then
		still.at = nil
		frame:Show()
		sample(0)
	end
end

-- The area or what it gives changed (the Engine's AREA_CHANGED): the roam line is written again.
ns.On("AREA_CHANGED", function()
	if mode == "roam" then mode = nil end
	still.at = nil
	Arrow:Refresh(true)
end)

-- The catch-up (the guide window's CATCH_UP): the hourglass in the dial's
-- place, or the arrow back.
function Arrow.SetBusy(on)
	on = on and true or false
	if on == glass:IsShown() then return end
	if on then
		glassTime = 0
		glassBody:SetVertexColor(RGB("text"))
		glassSand:SetVertexColor(RGB("arrow"))
	end
	glass:SetShown(on)
	local a = on and 0 or 1
	dial:SetAlpha(a)
	distText:SetAlpha(a)
	labelText:SetAlpha(a)
	etaText:SetAlpha(a)
	timerText:SetAlpha(a)
end

function Arrow.IsBusy()
	return glass:IsShown()
end

ns.On("CATCH_UP", function(on) Arrow.SetBusy(on) end)

function Arrow.GetMode()
	return frame:IsShown() and mode or nil
end

function Arrow.GetAngle()
	return curAngle
end

-- The turn's state, for tests and measurements: the eased bearing, the
-- bearing it eases toward, and its speed in radians a second.
function Arrow.GetTurn()
	return curBearing, goalAngle, turnVel
end
Arrow.TurnStep = turnStep -- (cur, vel, goal, dt, rate) -> cur, vel: one frame of the turn at rate Arrow.Turns[nav.arrowTurn]
Arrow.Turns = TURN

function Arrow.GetStyle()
	return style
end

-- Sheet frame on screen in the 3D style (nil in the flat style).
function Arrow.GetFrame()
	if style ~= "3d" or D.shownFrame < 0 then return nil end
	return D.shownFrame
end

---------------------------------------------------------------------------
-- Sandbox dials (the settings' preview and style cards, Nav/ArrowOptions.lua):
-- the same construction and paint as the live arrow, on the caller's frame,
-- with no sampling, target, OnUpdate or Nav hook.
---------------------------------------------------------------------------

Arrow.DIAL, Arrow.WIDTH, Arrow.HEIGHT = DIAL, WIDTH, DIAL + TEXT_H
Arrow.BuildDial = buildDial          -- (parent) -> dial: `parent` is WIDTH x HEIGHT
Arrow.ReadLook = readLook            -- (t) -> t: the look settings as the live arrow reads them
Arrow.PulseDial = dialPulse          -- (dial, seconds): one frame of the arrival's animation

-- Paint a sandbox dial in one state: "travel" (pointing `angle` radians,
-- `dist` yards from a goal of the default radius, with `eta` seconds) or
-- "arrived". `style` a nav.arrowStyle value ("skin": the skin's of the
-- dial's theme). The theme is look `lk`'s (lk.theme, lk.scheme: the arrow's
-- own as Arrow.ReadLook reads it, a card's other one), read as it paints.
local function paintDial(d, lk, s, state, angle, dist, label, eta)
	readSkin(contexts.sandbox, s)
	local skinPick = (s == "skin" or s == nil or skinArrowOverride(s) ~= nil)
	s = styleIn(s, contexts.sandbox)
	if s ~= d.style then d.style, d.shownFrame, d.nextFrame, d.mix, d.lastRot = s, -1, -1, -1, nil end
	dialSharp(d, skinPick)
	local travel = state == "travel"
	d.dial:Show()
	dialText(d, lk)
	dialLayout(d, lk, not travel or lk.distance)
	dialShowArrow(d, travel, lk)
	dialArrival(d, not travel, lk)
	d.legIcon:Hide()
	if travel then
		local r, g, b, near, prox = blend(s, dist, Nav.DEFAULT_RADIUS or 8, lk)
		d.near = near
		d.prox = prox or 0
		dialRotate(d, angle or 0)
		dialTint(d, r, g, b, lk)
		still.setDist(d, floor(dist + 0.5), lk.metric)
		local c = lk.distColor
		if c then d.distText:SetTextColor(c[1], c[2], c[3]) else d.distText:SetTextColor(RGB("text")) end
	else
		d.distText:SetTextColor(RGB("arrowNearText"))
		d.distText:SetText(L["Arrived"])
	end
	d.labelText:SetText(label or "")
	if travel and eta and ns.Get("nav.arrowEta") then
		d.etaText:SetFormattedText("%d:%02d", floor(eta / 60), eta % 60)
		d.etaText:Show()
	else
		d.etaText:Hide()
	end
end

function Arrow.PaintDial(d, lk, s, state, angle, dist, label, eta)
	local was = cur
	cur = contexts.sandbox
	local ok, err = pcall(themed, lk, paintDial, d, lk, s, state, angle, dist, label, eta)
	cur = was
	if not ok then error(err, 0) end
end

Nav.RegisterModule(Arrow)
