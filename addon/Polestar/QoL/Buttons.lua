-- Action buttons: the quest item button, the Hearthstone button and the
-- target button and the rare button. Each is a named secure button (bindable as
-- `CLICK <name>:LeftButton`); what it does is set through attributes, and
-- every attribute, Show/Hide, scale or position change goes through
-- QoL.Secure, so in combat it waits for PLAYER_REGEN_ENABLED while the button
-- keeps doing what it did. Icon, count, cooldown and range tint are plain
-- textures and update at any time.
--
--   Quest item: the active tab's current `use` goal item; else the quest log
--     item of a quest in the current step; else a usable quest item in the
--     bags that one of the step's open quests handed over when taken
--     (Polestar.QuestDB; none without it), never one left from another quest.
--     These fallbacks stop once the quest is ready to turn in.
--     Never during a flight. Else, on an Enchanting guide's disenchanting
--     step while its way is Disenchant greens you have, the first green item
--     in the bags (QoL/DisenchantBag.lua, DisenchantBag.Offer): a macro,
--     /cast Disenchant then /use <bag> <slot> (the client's /use runs
--     C_Container.UseContainerItem, which puts the spell waiting for an item
--     on that slot, as SecureActionButtonTemplate's own target-bag and
--     target-slot do), with the item's icon. Picked again after each loot or
--     bag change (the attributes out of combat, as every secure change here);
--     its PreClick, out of combat, checks the slot still holds the item and
--     takes the next one otherwise (Buttons.CheckDisenchant).
--   Hearthstone: while the current step has an open `hearth` goal, never
--     during a flight. Else, while the route's current leg (Nav/Travel.lua)
--     is a class teleport (Teleport: Undercity, Teleport: Moonglade, Astral
--     Recall) the character knows with its reagent at hand, or a hearth with
--     the Hearthstone in the bags: that spell (a secure spell button) or the
--     Hearthstone (Buttons.RouteCast). On its cooldown it stays with the
--     sweep and a grey icon, and the step key casts it only once it is ready.
--   Target: /targetexact for the current step's kill targets (every creature
--     their objective credits, `fromNpcs`), the creatures its `use` goals'
--     items work on (`fromNpcs`, #1614) and the mobs that drop its collect
--     items: the ones the guide sends you to for that goal (`fromNpcs`; where
--     the goal's spots hold other mobs, `fromNpcsAt`, those at the spot the
--     arrow takes alone, #1616), then the item's own droppers
--     (Polestar.QuestDB when loaded), passing over corpses; on a step with no
--     such mob, its NPC goals' NPCs (talk, accept, turn in, train...). The
--     arrow's goal comes first. After the step's own mobs (or with none), the
--     mobs of the While you're here rows, nearest row first (#1441). After the
--     step's NPCs too while the player is within the While you're here radius
--     of one; farther, the rows' mobs before the NPCs (#1623). A row the
--     arrow points at (clicked) comes before the step's own mobs (#2011); a
--     clicked row with an NPC (a pick-up, a hand-in, a flight master) puts
--     that NPC first.
--     Each name takes its own kind's mark; a right-click also pings it
--     (see Ping below). Every click moves the next name to the
--     front; a click while a living one of its names is targeted takes the
--     next one of that name instead (Buttons.WireCycle; the step key, the
--     list's rows and the guide's names too). With qol.targetPlate (on by default) its icon shows what you do with the
--     name the next click targets (Buttons.TargetLook: a speech bubble, !,
--     ?, a sword, a bag, a skull for an elite, rare or boss), the name beside
--     it in that kind's colour, and a row of small icons for the names after
--     it; an elite's or an NPC's face once one of them has been seen (the
--     target, the mouseover or a nameplate: SetPortraitTexture, kept for the
--     session), with the action as a badge.
--   Rare: /targetexact for the rares in range (Polestar.Rares.Nearby): the
--     button comes up when the addon spots one and goes when it dies or is
--     out of sight; every click moves the next name to the front. When the
--     name in front is the founder's (Rares.IsFounder), its macro targets him
--     and waves instead (Buttons.FounderMacro); the plain left click or key
--     press that waved, out of combat, tells Rares.FounderWaved (one wave
--     and done, #4987).
--   Bag: while the bags are nearly full (QoL/Space.lua), the cheapest junk
--     in them with the free slot count; a press arms it, a second press
--     within a few seconds deletes it. It has no secure action: the delete
--     runs in its PostClick, on the press itself.
--   Target list (unless qol.targetSimple): a row beside the target button
--     for each of its names, with the creature's portrait and what it drops
--     for the step; a click on a row targets that one, with the target
--     button's mark for its kind (a right-click pings it too). The button then keeps the list's
--     order instead of moving the next name to the front, and a small
--     Polestar mark stands in its slot. There is no setting of its own: it
--     shows with qol.targetButton. The rows sit beside the target button in a
--     column, under it in a row (buttons.layout), and the rare button moves
--     along the set to clear them (Buttons.Offsets, Buttons.ListRect); they
--     take the Buttons page's look like the buttons (kinds "targetRow" and
--     "targetMark" for a skin's actionButton hook). qol.targetListStyle
--     makes them smaller (TL.STYLES): slim rows with a small face, the name
--     and count, names only, or the portraits alone as tiles, stacked or
--     side by side, each with how many are left and the close one's name
--     beside it (under a strip's tile). qol.targetPortraits "flat"
--     shows 2D faces instead of the 3D models: the game's flat portrait once
--     seen close, an icon for what you do until then.
--   Step key: no button on screen, only a binding: the first open goal it can
--     act on, in guide order (a use goal's item, a hearth goal's Hearthstone,
--     a kill or collect's mobs, an NPC goal's NPC by name), else the quest
--     item, else the quest item button's disenchant (the same macro and
--     check). The route's teleport or hearth (Buttons.RouteCast), once off its
--     cooldown, comes before the mobs and NPCs, after a use goal's item and a
--     hearth goal. While it targets, or has nothing else to do, the mobs of the
--     While you're here rows follow the step's own names, nearest row first
--     (behavior.whileHereStepKey, #1316); on an NPC goal they follow the NPC,
--     or go before it while the player is farther than the While you're
--     here radius from the step's NPCs (#1623). While the flight map is open on the
--     live step, it takes the marked flight instead (QoL/Flight.lua,
--     Flight.Take). Independent of
--     the buttons' settings.
--   Mark target (on by default): the target button and the step key clear
--     the target first (out of combat) and end their macro with /tm, an icon
--     on a live hostile target (skull unless set) or an NPC (star), or a new
--     one each press (Buttons.MarkLine). The rare card's Target button
--     (Rares/Toast.lua, Buttons.RareCardMacro) marks its rare the same way.
--   Ping: a right-click on the target button, on a target list row and on
--     the step key's right-click binding (CLICK PolestarStepButton:RightButton,
--     CLICK PolestarTargetButton:RightButton) runs the same macro as the left
--     click plus /ping [@target] (Buttons.PingLine) between the names and the
--     mark, so the group sees the mob or NPC behind rocks and buildings. The
--     left click (and the step key) pings too only with "Ping what they
--     target" (qol.pingTarget, off by default), never as a raid member
--     without lead or assist (Buttons.QuestPingLine). Both macros are secure
--     attributes set out of combat (type/macrotext for the left,
--     type2/macrotext2 for the right), so both work in a fight. The rare
--     button and the rare card's Target button always ping: a rare is worth
--     one. The secure buttons answer the left and the right button only: the
--     game's own ping key can be a mouse button, and a press of it over one
--     of them used to fire its secure click and the hooks behind it (#4252).
--
-- All of them go with the guide window (ns.GuideShown), unless "Hide the
-- buttons with the guide" (qol.hideButtonsWithGuide) is off (Buttons.Shown);
-- the step key stays.
-- In the game's Quick Keybind Mode they take a key under the cursor, and the
-- hidden ones show dimmed in their slots until it closes (QoL/QuickBind.lua).
--
-- The quest item, Hearthstone, target and rare buttons hang off one holder:
-- the hearth above the item, target and rare below (or in a row:
-- buttons.layout). A left-drag on any of them (or on the target list and its
-- Polestar mark) moves the set (with ui.lockHud on, only a Shift-drag).
-- In combat the mark drags an outline and the set moves when combat ends.
-- The position is per character, so the Hearthstone button,
-- shown only for hearth goals, appears in its slot of the moved set (the
-- rare button further out while the target list shows). The bag button stands on its own: the same drag moves only
-- it, to its own saved spot (by default two slots above the item, where it
-- sat in the set).
--
-- Docked (qol.buttonDock, off by default, #2242): while the guide window is
-- shown, the set lies in a row along its bottom instead: the target button
-- (or the target list's Polestar mark) at the left, the rare button beside it
-- while one is up, then the name: the rare's while one is up, else the
-- target's; the quest item, Hearthstone and bag at the right end, the bag
-- outermost and its "press again" right-aligned beside them. The target
-- list hangs under the row, outside the window. With the single button, the
-- goal it takes next wears its crosshair in the guide window
-- (Buttons.AimedGoal). The window keeps that strip free (Buttons.DockHeight,
-- read by its layout). Nothing secure is anchored to the window, so it can
-- still grow, fade or hide in a fight: the holder is placed at the window's
-- corner by coordinates, out of combat only, whenever the window says it
-- moved or changed size (GUIDE_WINDOW_PLACED). A drag does not move a
-- docked set; with the window hidden it floats at its own saved spots.
--
-- Their look is the Buttons page's (QoL/ButtonsOptions.lua, the buttons.*
-- settings): sizes, spacing and layout move protected frames, so they wait
-- out combat with the rest (place()); backing, border, text, glow and
-- opacity are plain regions and SetAlpha, and change at once. The same face
-- code draws the settings preview's plain buttons (Buttons.NewFace), never a
-- secure one.

local ADDON, ns = ...
local L = ns.L
local QoL = ns.QoL
local Client = QoL.Client

local type, pairs, ipairs, tostring = type, pairs, ipairs, tostring
local concat, wipe = table.concat, wipe or function(t) for k in pairs(t) do t[k] = nil end return t end

local SIZE = 36
local RANGE_INTERVAL = 0.2
local MAX_NAMES = 5
local MACRO_LIMIT = 255
-- The target button's small icons for the names after the next one: size
-- (buttons.miniSize's default; the name moves up half of it for them), gap,
-- and how many faces it keeps.
local MINI = 14
local MINI_GAP = 3
local PORTRAIT_CAP = 16
-- The target list (TL: one table, as this file is at Lua's limit of 200
-- locals): up to TL.MAX rows, qol.targetRows of them (default MAX_NAMES);
-- a row's size, the gap between rows and the portrait's size; the small
-- Polestar mark that stands in for the target button beside the list; a
-- row's green wash while one is close (alpha over the panel) and the brighter
-- flash it starts with, so a row turning green is seen from the corner of
-- the eye. TL.rows: the rows (one per name, made as a list first needs them:
-- applyRows); TL.anchor: the mark (the set's handle and the way to its
-- settings). TL.info, cap, keep, progress, item: what TargetNames collects
-- for the rows (Buttons.TargetInfo).
local TL = { MAX = 8, W = 208, H = 30, GAP = 2, FACE = 26, ANCHOR = 22, NEAR = 0.3, FLASH = 0.7,
	rows = {}, info = {}, cap = MAX_NAMES }
-- The list's looks (qol.targetListStyle): a row's size and its portrait's.
-- slim: a shorter row with a smaller face, the name and count (the item
-- line is in the tooltip); tile: the portrait alone, with how many are left
-- in its corner and its name in the tooltip (and beside it while it is
-- close, with qol.targetCloseName); across: the tiles side by side instead
-- of stacked.
TL.STYLES = {
	full = { W = TL.W, H = TL.H, FACE = TL.FACE },
	slim = { W = 150, H = 20, FACE = 18, slim = true },
	column = { W = 32, H = 32, FACE = 30, tile = true },
	strip = { W = 32, H = 32, FACE = 30, tile = true, across = true },
	-- names: a slim row with no face at all (the green wash and edge still
	-- say one is close).
	names = { W = 150, H = 20, FACE = 18, slim = true, noFace = true },
}
function TL.style() return TL.STYLES[ns.Get("qol.targetListStyle")] or TL.STYLES.full end
-- A tile whose goal is done: it greys out, and being close no longer turns
-- it green (no wash, flash or green edge).
function TL.tileDone(r)
	local st = r.psStyle
	local p = st and st.tile and r.info and r.info.progress
	local cur, max = p and tonumber(p.cur), p and tonumber(p.max)
	return cur and max and max > 0 and cur >= max or false
end

local Buttons = {}
QoL.Buttons = Buttons

-- Whether the action buttons show now: with the guide window (ns.GuideShown),
-- or, with "Hide the buttons with the guide" (qol.hideButtonsWithGuide) off,
-- while only the window's own on/off or its instance wait (ns.GuideWindowOn)
-- hides it. Hiding Polestar and the pause take them either way.
function Buttons.Shown()
	if ns.LiteMode and ns.LiteMode() then return false end
	if ns.GuideShown() then return true end
	return not QoL.On("hideButtonsWithGuide") and not ns.Hidden() and not ns.PauseHides("window")
end

-- The holder's spot (it sits where the quest item button does) and each
-- kind's slot above (+) or below (-) it in a column; in a row, left (+) or
-- right (-) of it (Buttons.Offsets). The bag button's own spot, by default
-- where its old slot in the house column was (two above the item), so nothing
-- moves for a player who never dragged them; its slot in Buttons.Offsets is
-- where the settings preview draws it.
local DEFAULT_POS = { "CENTER", "CENTER", 260, -140 }
local SLOT = { bag = 2, hearth = 1, item = 0, target = -1, rare = -2 }
local BAG_LIFT = 2 * (SIZE + 8)
local BAG_DEFAULT_POS = { DEFAULT_POS[1], DEFAULT_POS[2], DEFAULT_POS[3], DEFAULT_POS[4] + BAG_LIFT }

-- Docked (qol.buttonDock): TL.DK.on while the set lies in the guide window's
-- row (place(), out of combat); the kinds from the left and from the right
-- end (bag outermost); the strip's padding round the row and the gap between
-- two buttons, in button pixels; x0, x1: the room the names have between the
-- two ends (holder units, set by the last placing).
TL.DK = { on = false, LEFT = { "target", "rare" }, RIGHT = { "bag", "hearth", "item" }, PAD = 8, GAP = 6, x0 = 0, x1 = 0 }

-- How the buttons look (the Buttons page, QoL/ButtonsOptions.lua). Sizes are
-- pixels before qol.buttonScale; colours false for the theme's, else
-- { r, g, b[, a] }.
ns.RegisterDefaults("buttons", {
	itemSize = SIZE, hearthSize = SIZE, targetSize = SIZE, rareSize = SIZE, bagSize = SIZE,
	spacing = 8,           -- between two buttons of the set
	layout = "column",     -- column (Hearthstone above, target below) | row (left to right) | rowReverse
	listUp = false,        -- the target list grows up from the target button, not down (#2590)
	padding = 2,           -- the icon's inset from the button's edge
	backing = "panel",     -- panel | dark | none
	backingColor = false,
	border = true,
	borderColor = false,
	borderSize = 1,
	hoverColor = false,    -- the hairline under the mouse; false: the accent
	labelScale = 1,        -- the names' text size against the theme's
	labelOutline = "auto", -- auto (the target's name outlined on its plate) | theme | outline | thick
	miniSize = MINI,       -- the target button's small icons and badge
	hotkey = true,         -- the key binding in the corner
	hotkeyScale = 1,       -- ... its text size against the theme's
	count = true,          -- the item count
	cooldownText = true,   -- the cooldown's countdown numbers
	idleAlpha = 1,         -- opacity out of combat (full under the mouse)
	alpha = 1,             -- opacity in combat
	glow = false,          -- a glow round a quest item or Hearthstone ready to use, and round the rare button
	glowColor = false,     -- false: the accent
})

local SIZE_KEY = { item = "buttons.itemSize", hearth = "buttons.hearthSize", target = "buttons.targetSize", rare = "buttons.rareSize", bag = "buttons.bagSize" }

-- A number setting held to lo..hi; def when it is none.
local function num(path, lo, hi, def)
	local v = tonumber(ns.Get(path))
	if not v then return def end
	return v < lo and lo or v > hi and hi or v
end

local function isColor(c)
	return type(c) == "table" and type(c[1]) == "number" and type(c[2]) == "number" and type(c[3]) == "number"
end

-- A kind's button size in pixels, before qol.buttonScale.
function Buttons.Size(kind)
	return num(SIZE_KEY[kind] or SIZE_KEY.item, 16, 96, SIZE)
end

function Buttons.Column()
	local l = ns.Get("buttons.layout")
	return l ~= "row" and l ~= "rowReverse"
end

-- Each kind's centre from the quest item button's, in button pixels before
-- qol.buttonScale: the slots walk out from it, each its own size plus the
-- spacing from the last. Column: bag and Hearthstone up, target and rare
-- down; row: bag and Hearthstone left, target and rare right; rowReverse
-- the other way round. rows: how many rows the target list shows beside the
-- target button (Buttons.ListRect); the rare button moves along the set to
-- clear them, unless they go up (TL.up: beside or over the button, clear of
-- it already). -> { kind = { x, y } } (reused)
local offsets = { bag = {}, hearth = {}, item = { 0, 0 }, target = {}, rare = {} }
function Buttons.Offsets(rows)
	local gap = num("buttons.spacing", 0, 40, 8)
	local layout = ns.Get("buttons.layout")
	local sx, sy = 0, 1
	if layout == "row" then sx, sy = -1, 0 elseif layout == "rowReverse" then sx, sy = 1, 0 end
	local function walk(kinds, sign)
		local d, prev = 0, Buttons.Size("item")
		for i = 1, #kinds do
			local s = Buttons.Size(kinds[i])
			d = d + prev / 2 + gap + s / 2
			prev = s
			local o = offsets[kinds[i]]
			-- 0 on the other axis, never -0 (it would compare and print apart).
			o[1], o[2] = sx == 0 and 0 or sign * sx * d, sy == 0 and 0 or sign * sy * d
		end
	end
	walk({ "hearth", "bag" }, 1)
	walk({ "target", "rare" }, -1)
	local x0, x1, y0 = Buttons.ListRect(rows)
	if x0 and not TL.up() then
		local t, r, h = offsets.target, offsets.rare, Buttons.Size("rare") / 2
		if layout == "row" then
			r[1] = math.max(r[1], t[1] + x1 + gap + h)
		elseif layout == "rowReverse" then
			r[1] = math.min(r[1], t[1] + x0 - gap - h)
		else
			r[2] = math.min(r[2], t[2] + y0 - gap - h)
		end
	end
	return offsets
end

local function Theme() return ns.Theme end

local function color(region, name, alpha)
	local T = Theme()
	local r, g, b, a = 1, 1, 1, 1
	if T and T.Color then r, g, b, a = T.Color(name) end
	a = (a or 1) * (alpha or 1)
	if region.SetVertexColor and region:GetObjectType() == "Texture" then
		region:SetVertexColor(r, g, b, a)
	elseif region.SetTextColor then
		region:SetTextColor(r, g, b, a)
	end
end

local function media(name)
	local T = Theme()
	return T and T.Media and T.Media(name) or ("Interface\\AddOns\\" .. ADDON .. "\\Media\\UI\\" .. name)
end

local function font(fs, role)
	local T = Theme()
	if T and T.Font then T.Font(fs, role) end
end

-- The hairline: buttons.hoverColor (else the accent) under the mouse; else
-- buttons.borderColor, or the theme's, or none with buttons.border off.
-- buttons.borderSize thick.
local function paintBorder(b, hover)
	local T = Theme()
	if not (T and T.Border) then return end
	local size = num("buttons.borderSize", 1, 4, 1)
	if hover then
		local c = ns.Get("buttons.hoverColor")
		if isColor(c) then
			T.Border(b, c[1], c[2], c[3], c[4] or 1, nil, size)
		else
			local r, g, bl = T.Accent()
			T.Border(b, r, g, bl, 1, nil, size)
		end
		return
	end
	if (b.closeUnit or b.psNear) and not TL.tileDone(b) then
		-- A target list row with one close enough to target (psNear: a
		-- preview's): a green edge, thicker than the border, with the border
		-- off too.
		local r, g, bl = T.Color("success")
		T.Border(b, r, g, bl, 1, nil, math.max(2, size))
		return
	end
	local own = ns.Get("buttons.borderColor")
	if not ns.Get("buttons.border") then
		T.Border(b, 0, 0, 0, 0, nil, size)
	elseif isColor(own) then
		T.Border(b, own[1], own[2], own[3], own[4] or 1, nil, size)
	else
		local r, g, bl, a = T.Color("border")
		T.Border(b, r, g, bl, (a or 0.08) * 2.5, nil, size)
	end
end

---------------------------------------------------------------------------
-- Position, size and scale (secure)
---------------------------------------------------------------------------

-- bag: the bag button, on a spot of its own; relabel: every button's name
-- placed again (placeLabel), once they exist.
local holder, set, bag, relabel
local placeLabel
-- How many of the target list's rows show (TL.rows with a name).
function TL.count()
	local n = 0
	for i = 1, #TL.rows do
		if TL.rows[i].applied then n = n + 1 end
	end
	return n
end

-- Which way the target list goes from the target button: in a column
-- beside it, on the side its name would take ("left", else "right"); in a
-- row (buttons.layout) under it, reaching away from the quest item button
-- ("below": rightwards, "belowLeft": leftwards in a reversed row).
function TL.side()
	-- Docked: under the row, outside the window.
	if TL.DK.on then return "below" end
	local l = ns.Get("buttons.layout")
	if l == "row" then return "below" elseif l == "rowReverse" then return "belowLeft" end
	return ns.Get("qol.buttonTextSide") == "left" and "left" or "right"
end

-- Whether the list grows up from the target button (buttons.listUp, #2590):
-- beside it, the first row level with its bottom and each next one above;
-- in a row, over it instead of under it.
function TL.up() return ns.Get("buttons.listUp") == true and not TL.DK.on end

-- The rows' box for n rows from the target button's centre, in button
-- pixels before qol.buttonScale (y up): x0, x1, y0, y1; nil for none. The
-- gap to the button is the set's spacing (buttons.spacing). side: TL.side()'s.
function Buttons.ListRect(n, side)
	n = tonumber(n) or 0
	if n < 1 then return nil end
	side = side or TL.side()
	local st = TL.style()
	local h, w, g = Buttons.Size("target") / 2, st.W, num("buttons.spacing", 0, 40, 8)
	local tall = n * st.H + (n - 1) * TL.GAP
	if st.across then w, tall = n * st.W + (n - 1) * TL.GAP, st.H end
	local up = TL.up()
	local y0, y1
	if side == "right" or side == "left" then
		if up then y0, y1 = -h, tall - h else y0, y1 = h - tall, h end
		if side == "right" then return h + g, h + g + w, y0, y1 end
		return -h - g - w, -h - g, y0, y1
	end
	if up then y0, y1 = h + g, h + g + tall else y0, y1 = -h - g - tall, -h - g end
	if side == "below" then return -h, w - h, y0, y1 end
	return h - w, h, y0, y1
end

-- The Polestar mark and the rows on target button t (the live one, hidden,
-- or a preview's face): the mark in t's corner on the rows' side, the first
-- row where Buttons.ListRect puts it, each next one under the last. scale:
-- theirs (the live set's), else left as it is; side: TL.side()'s.
function Buttons.PlaceList(t, mark, rows, scale, side)
	if not t then return end
	side = side or TL.side()
	local g = num("buttons.spacing", 0, 40, 8)
	local right = side == "right" or side == "belowLeft"
	if mark then
		if scale then mark:SetScale(scale) end
		local m = math.min(TL.ANCHOR, Buttons.Size("target"))
		mark:SetSize(m, m)
		mark:ClearAllPoints()
		mark:SetPoint(right and "TOPRIGHT" or "TOPLEFT", t, right and "TOPRIGHT" or "TOPLEFT", 0, 0)
		-- Quick Keybind Mode's key name: away from the rows.
		local l = mark.Label
		if l then
			l:ClearAllPoints()
			if side == "right" then l:SetPoint("RIGHT", mark, "LEFT", -8, 0)
			elseif side == "left" then l:SetPoint("LEFT", mark, "RIGHT", 8, 0)
			elseif TL.up() then l:SetPoint("TOP", mark, "BOTTOM", 0, -4)
			else l:SetPoint("BOTTOM", mark, "TOP", 0, 4) end
		end
	end
	-- Down from the button's top, or up from its bottom (TL.up).
	local up = TL.up()
	local edge, far = up and "BOTTOM" or "TOP", up and "TOP" or "BOTTOM"
	local dy = up and 1 or -1
	-- The style the rows take with their size (secure, as the size is): a
	-- row's text and face follow the style it was sized for (TL.layout), so
	-- a style changed in a fight waits for its end as a whole.
	local st = TL.style()
	local back = side == "left" or side == "belowLeft"
	for i = 1, #rows do
		local r = rows[i]
		if scale then r:SetScale(scale) end
		r.psStyle, r.psSide, r.psUp = st, side, up
		r:SetSize(st.W, st.H)
		TL.layout(r)
		r:ClearAllPoints()
		if i > 1 and st.across then
			if back then
				r:SetPoint("RIGHT", rows[i - 1], "LEFT", -TL.GAP, 0)
			else
				r:SetPoint("LEFT", rows[i - 1], "RIGHT", TL.GAP, 0)
			end
		elseif i > 1 then
			r:SetPoint(edge, rows[i - 1], far, 0, dy * TL.GAP)
		elseif side == "right" then
			r:SetPoint(edge .. "LEFT", t, edge .. "RIGHT", g, 0)
		elseif side == "left" then
			r:SetPoint(edge .. "RIGHT", t, edge .. "LEFT", -g, 0)
		elseif side == "below" then
			r:SetPoint(edge .. "LEFT", t, far .. "LEFT", 0, dy * g)
		else
			r:SetPoint(edge .. "RIGHT", t, far .. "RIGHT", 0, dy * g)
		end
	end
end

-- What the set covers on screen now, for a card that keeps clear of it (the
-- heads-up card, UI/ClassToast.lua, #2629): each shown button and the target
-- list's shown rows and mark, { left, bottom, right, top } in screen pixels
-- (a frame's own units times its effective scale). Empty before the buttons
-- are made. QUEST_BUTTONS_PLACED says it may have changed: once a frame at
-- most (placedSoon), however many buttons came, went or were placed in it.
function Buttons.Covers()
	local out = {}
	local function add(f)
		if not (f and f:IsVisible()) then return end
		local l, b, r, t = f:GetLeft(), f:GetBottom(), f:GetRight(), f:GetTop()
		if not (l and b and r and t) then return end
		local e = f:GetEffectiveScale() or 1
		out[#out + 1] = { l * e, b * e, r * e, t * e }
	end
	for i = 1, set and #set or 0 do add(set[i]) end
	for i = 1, #TL.rows do add(TL.rows[i]) end
	add(TL.anchor)
	return out
end

local function savedPos()
	local p = QoL.State().buttonPos
	return type(p) == "table" and p or DEFAULT_POS
end

local function savedBagPos()
	local p = QoL.State().bagButtonPos
	return type(p) == "table" and p or BAG_DEFAULT_POS
end

-- Before the bag button had its own spot it sat two slots above the moved
-- set. Once per character: a set moved before then takes the bag button
-- along to that same place on screen (holder and button share the scale, so
-- the offsets add up), and from then on the two move apart.
local function adoptBagPos()
	local s = QoL.State()
	if s.bagButtonOwn then return end
	s.bagButtonOwn = true
	local p = s.buttonPos
	if type(p) == "table" and s.bagButtonPos == nil then
		s.bagButtonPos = { p[1], p[2], p[3], p[4] + BAG_LIFT }
	end
end

-- QUEST_BUTTONS_PLACED on the next frame, once for every placing and every
-- button that came or went before it: a fight's end shows, hides and places
-- the set in one frame, and each fire had the heads-up card measure the
-- screen again (#2772). By then the client has laid the buttons out, so
-- Buttons.Covers reads where they are without forcing that layout early.
local placedSoon = QoL.Coalesce(function() ns.Fire("QUEST_BUTTONS_PLACED") end)

---------------------------------------------------------------------------
-- Docked in the guide window's row (qol.buttonDock)
---------------------------------------------------------------------------

-- The guide window the set docks to: with qol.buttonDock, while it is shown
-- and placed; else nil.
function TL.DK.window()
	if not QoL.On("buttonDock") then return nil end
	local GF = ns.UI and ns.UI.GuideFrame
	local F = GF and GF.frame
	if not (F and F:IsShown() and F:GetLeft() and F:GetBottom()) then return nil end
	return F
end

-- The row's height: the largest button, so a button coming or going never
-- changes the strip.
function TL.DK.rowSize()
	local m = 0
	for _, kind in ipairs(TL.DK.LEFT) do m = math.max(m, Buttons.Size(kind)) end
	for _, kind in ipairs(TL.DK.RIGHT) do m = math.max(m, Buttons.Size(kind)) end
	return m
end

-- Whether the row has anything to show: a button, or the target list's mark.
function TL.DK.anyShown()
	for i = 1, set and #set or 0 do
		if set[i]:IsShown() then return true end
	end
	return TL.anchor ~= nil and TL.anchor:IsShown() or false
end

-- The strip the guide window keeps free at its bottom for the row, in units
-- of F (its scale may differ from the buttons'): 0 when the buttons do not
-- dock or none is shown.
function Buttons.DockHeight(F)
	if not (F and set and QoL.On("buttonDock") and TL.DK.anyShown()) then return 0 end
	local s = (ns.Get("qol.buttonScale") or 1) * UIParent:GetEffectiveScale()
	return (TL.DK.rowSize() + 2 * TL.DK.PAD) * s / F:GetEffectiveScale()
end

-- Whether the set lies in the guide window's row now.
function Buttons.Docked() return TL.DK.on end

-- A tooltip's last line: what a click does (click: "next", "target" or
-- "settings"; nil for none) and how to move the set; docked there is nothing
-- to drag, so the click's alone (nil: no line).
function TL.DK.hint(click)
	local lock = ns.Get("ui.lockHud")
	if click == "next" then
		if TL.DK.on then return L["Click again for the next name."] end
		return lock and L["Click again for the next name. Shift-drag to move."] or L["Click again for the next name. Drag to move."]
	elseif click == "target" then
		if TL.DK.on then return L["Click to target it."] end
		return lock and L["Click to target it. Shift-drag to move."] or L["Click to target it. Drag to move."]
	elseif click == "settings" then
		if TL.DK.on then return L["Right-click for its settings."] end
		return lock and L["Right-click for its settings. Shift-drag to move."] or L["Right-click for its settings. Drag to move."]
	end
	if TL.DK.on then return nil end
	return lock and L["Shift-drag to move."] or L["Drag to move."]
end

-- The row in window F: the holder at its bottom-left corner inside the
-- padding (in the holder's own units), the target and rare buttons packed
-- from the left, the bag, Hearthstone and quest item from the right end; a
-- hidden button leaves no gap (a button shows or hides only out of combat,
-- QoL.Secure, so the row never shifts in a fight). Each centred on the row's
-- height, over the window (same strata, higher level), so the window takes
-- neither their clicks nor their hover. Secure, as placeNow.
function TL.DK.placeRow(F, s)
	local item = Buttons.Size("item")
	holder:SetScale(s)
	holder:SetSize(item, item)
	holder:SetClampRectInsets(0, 0, 0, 0)
	holder.psDragInsets = { 0, 0, 0, 0 }
	holder:ClearAllPoints()
	local k = F:GetEffectiveScale() / holder:GetEffectiveScale()
	local pad, gap, row = TL.DK.PAD, TL.DK.GAP, TL.DK.rowSize()
	holder:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", F:GetLeft() * k + pad, F:GetBottom() * k + pad)
	local strata, level = F:GetFrameStrata(), F:GetFrameLevel() + 20
	local byKind = {}
	for i = 1, #set do byKind[set[i].psKind] = set[i] end
	local function put(b, x)
		local size = Buttons.Size(b.psKind)
		b:SetScale(s)
		b:SetSize(size, size)
		b:ClearAllPoints()
		b:SetPoint("BOTTOMLEFT", holder, "BOTTOMLEFT", x, (row - size) / 2)
		b:SetFrameStrata(strata)
		b:SetFrameLevel(level)
		return size
	end
	local x = 0
	for _, kind in ipairs(TL.DK.LEFT) do
		local b = byKind[kind]
		local size = put(b, x)
		-- Beside the list the target button hides and its mark takes the slot.
		if b:IsShown() or (kind == "target" and TL.anchor and TL.anchor:IsShown()) then x = x + size + gap end
	end
	local right = F:GetWidth() * k - 2 * pad
	for _, kind in ipairs(TL.DK.RIGHT) do
		local b = byKind[kind]
		local size = put(b, right - Buttons.Size(kind))
		if b:IsShown() then right = right - size - gap end
	end
	TL.DK.x0, TL.DK.x1 = x, right
	if TL.anchor then
		TL.anchor:SetFrameStrata(strata)
		TL.anchor:SetFrameLevel(level + 1)
	end
end

-- Holder position and scale, and the buttons at their sizes in their slots
-- (Buttons.Offsets). The holder takes the button scale too, so the saved
-- offsets and the slot spacing scale with the buttons; its clamp covers
-- every slot of the set and the target list's rows. The bag button on its
-- own spot, at its size and the same scale; the target list's mark and rows
-- beside the target button (Buttons.PlaceList). Docked, the row in the
-- guide window instead (TL.DK.placeRow). Secure: run it through QoL.Secure
-- (place), or from code that already is.
local function placeNow()
	local F = TL.DK.window()
	local was = TL.DK.on
	TL.DK.on = F ~= nil
	if TL.DK.on then
		TL.DK.placeRow(F, ns.Get("qol.buttonScale") or 1)
		for i = 1, #set do placeLabel(set[i]) end
		Buttons.PlaceList(Buttons.target, TL.anchor, TL.rows, ns.Get("qol.buttonScale") or 1)
		placedSoon()
		ns.Fire("TARGET_AIM")
		-- The window may have measured its strip before the row settled (a
		-- button shown later, a fight in between): when the strip it keeps is
		-- not the row's height, it lays out again.
		if F.psDock and F.psDock ~= math.floor(Buttons.DockHeight(F) + 0.5) then ns.Fire("ACTION_DOCK") end
		return
	end
	if was then
		for i = 1, #set do set[i]:SetFrameStrata("MEDIUM") end
		ns.Fire("TARGET_AIM")
	end
	local p, s = savedPos(), ns.Get("qol.buttonScale") or 1
	local n = TL.count()
	local at, item = Buttons.Offsets(n), Buttons.Size("item")
	local half = item / 2
	local left, right, top, bottom = 0, 0, 0, 0
	-- A box (x0, x1, y0, y1 from the quest item button's centre) into the clamp.
	local function cover(x0, x1, y0, y1)
		left, right = math.min(left, x0 + half), math.max(right, x1 - half)
		top, bottom = math.max(top, y1 - half), math.min(bottom, y0 + half)
	end
	for kind, o in pairs(at) do
		if kind ~= "bag" then
			local h = Buttons.Size(kind) / 2
			cover(o[1] - h, o[1] + h, o[2] - h, o[2] + h)
		end
	end
	-- And the target list's rows beside the target button.
	local x0, x1, y0, y1 = Buttons.ListRect(n)
	if x0 then
		local t = at.target
		cover(t[1] + x0, t[1] + x1, t[2] + y0, t[2] + y1)
	end
	holder:SetScale(s)
	holder:SetSize(item, item)
	holder:SetClampRectInsets(left, right, top, bottom)
	holder.psDragInsets = { left, right, top, bottom }
	holder:ClearAllPoints()
	holder:SetPoint(p[1], UIParent, p[2], p[3], p[4])
	for i = 1, #set do
		local b = set[i]
		if b ~= bag then
			local o, size = at[b.psKind], Buttons.Size(b.psKind)
			b:SetScale(s)
			b:SetSize(size, size)
			b:ClearAllPoints()
			b:SetPoint("CENTER", holder, "CENTER", o[1], o[2])
		end
	end
	local bp, size = savedBagPos(), Buttons.Size("bag")
	bag:SetScale(s)
	bag:SetSize(size, size)
	bag:ClearAllPoints()
	bag:SetPoint(bp[1], UIParent, bp[2], bp[3], bp[4])
	for i = 1, #set do placeLabel(set[i]) end
	Buttons.PlaceList(Buttons.target, TL.anchor, TL.rows, s)
	placedSoon()
end

local function place()
	QoL.Secure("place", placeNow)
	-- An Above name follows whether the bag button stands over the set.
	if relabel then relabel() end
end
-- Docked: once a frame at most, however often the window moved in it.
TL.DK.soon = QoL.Coalesce(place)

-- The frame a drag carries (the holder, or the bag button) and where its
-- spot is saved. It follows the pointer as ns.DragWindow moves a window (the
-- frame's scale counted, which StartMoving's drop got wrong on a scaled set).
local moving
local function stopMoving(keepPosition)
	local f = moving
	if not f then return end
	moving = nil
	ns.StopDrag(keepPosition)
	if f == TL.dragPreview then return end
	local point, _, relPoint, x, y = f:GetPoint(1)
	if point then QoL.State()[f == bag and "bagButtonPos" or "buttonPos"] = { point, relPoint, x, y } end
	if relabel then relabel() end
end
-- Keep the last position if combat starts while a protected frame is moving.
ns.RegisterEvent("PLAYER_REGEN_DISABLED", function() stopMoving(true) end)

-- The holder is protected by the buttons anchored to it. Drag a plain
-- outline in combat and leave the buttons usable at their current position.
function TL.startCombatDrag(mark)
	local left, top = holder:GetLeft(), holder:GetTop()
	local insets = holder.psDragInsets
	if not (left and top and insets) then return end
	local leftInset, rightInset, topInset, bottomInset = unpack(insets)
	local f = TL.dragPreview
	if not f then
		f = CreateFrame("Frame", nil, ns.UIParent)
		f:SetFrameStrata("DIALOG")
		f:SetMovable(true)
		f:SetClampedToScreen(true)
		f:Hide()
		TL.dragPreview = f
	end
	f:SetScale(holder:GetScale())
	f:SetSize(holder:GetWidth() + rightInset - leftInset, holder:GetHeight() + topInset - bottomInset)
	f:ClearAllPoints()
	f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left + leftInset, top + topInset)
	local T = Theme()
	local red, green, blue = T.Accent()
	T.Border(f, red, green, blue, 0.85, nil, 2)
	if ns.StartDrag(mark, f, {
		onStart = function() f:Show() end,
		onStop = function()
			moving = nil
			f:Hide()
			local _, _, _, x, y = f:GetPoint(1)
			QoL.State().buttonPos = { "TOPLEFT", "BOTTOMLEFT", x - leftInset, y - topInset }
			QoL.Secure("place", placeNow)
		end,
	}, mark.psPressX, mark.psPressY) then
		moving = f
	end
end

-- Mouse clicks and drags. The secure click handler (SecureActionButton_OnClick)
-- acts on the press when the button's useOnKeyDown attribute (nil: the
-- ActionButtonUseKeyDown CVar) says so, else on the release; key bindings
-- (CLICK <name>:LeftButton) go through the same handler. Hovering a button
-- out of combat sets it to false before any press, so a mouse click acts on
-- its release whatever order the client runs OnMouseDown and the down-click
-- in, and a drag can start before anything fired. A drag sets it to true, so
-- the drag's release does nothing either. Leaving puts it back to nil (the
-- CVar again, for key bindings); a drag's end does so a frame later, after
-- the release's click, or back to false while the cursor is still on it.
local function useOnKeyDown(b, v)
	QoL.Secure("press:" .. b:GetName(), function() b:SetAttribute("useOnKeyDown", v) end)
end

local function hoverStart(b)
	if not QoL.InLockdown() then useOnKeyDown(b, false) end
end

local function hoverEnd(b)
	if not b.dragging then useOnKeyDown(b, nil) end
end

-- The press's spot, so a drag carries the set from there (ns.StartDrag).
local function onPress(b, button)
	if button == "LeftButton" then b.psPressX, b.psPressY = GetCursorPosition() end
end

-- The drag starts on the client's drag start (the secure release must hear
-- of it first, useOnKeyDown), and carries the set from the press's own spot:
-- it catches up the client's few pixels at once, then follows exactly.
local function onDragStart(b)
	local inCombat = QoL.InLockdown()
	if inCombat and b ~= TL.anchor then return end
	b.dragging = true
	if not inCombat then useOnKeyDown(b, true) end
	-- Locked, or docked in the guide window: still a drag, so its release
	-- uses nothing, but the set stays.
	if ns.DragLocked() or TL.DK.on then return end
	if inCombat then TL.startCombatDrag(b); return end
	local f = b == bag and bag or holder
	if ns.StartDrag(b, f, nil, b.psPressX, b.psPressY) then moving = f end
end

local function onDragStop(b)
	stopMoving()
	ns.After(0, function()
		b.dragging = nil
		local over = b:IsMouseOver() and not QoL.InLockdown()
		if over then useOnKeyDown(b, false) else useOnKeyDown(b, nil) end
	end)
end

---------------------------------------------------------------------------
-- The shared look: night panel, hairline (accent on hover), inset icon
---------------------------------------------------------------------------

-- A key's short label on a button, the way the game's action bars read: modifiers as one letter
-- (a, c, s, m), mouse buttons M4, the wheel MwU/MwD; any other key is the client's own (abbreviated)
-- name. The client spells mouse buttons out ("Mouse Button 4"), which ran across the icon (#1211).
local MOD_SHORT = { ALT = "a", CTRL = "c", SHIFT = "s", META = "m" }
function Buttons.KeyText(key)
	if type(key) ~= "string" or key == "" then return nil end
	local mods, base = "", key
	while true do
		local mod, rest = base:match("^(%u+)%-(.+)$")
		if not (mod and MOD_SHORT[mod]) then break end
		mods, base = mods .. MOD_SHORT[mod], rest
	end
	local n = base:match("^BUTTON(%d+)$")
	local text
	if n then
		text = "M" .. n
	elseif base == "MOUSEWHEELUP" then
		text = "MwU"
	elseif base == "MOUSEWHEELDOWN" then
		text = "MwD"
	else
		text = GetBindingText and GetBindingText(base, true) or base
		if type(text) ~= "string" or text == "" then text = base end
	end
	return mods .. text
end

-- The first key that runs `action` in play: with the gamepad interface on, a
-- button bound in its own binding context first (Polestar.Gamepad.BindingKeys).
function Buttons.BindingKey(action)
	local G = ns.Gamepad
	if G and G.BindingKeys then
		for _, key in ipairs(G.BindingKeys(action)) do
			if not G.IsChord(key) then return key end
		end
		return nil
	end
	return GetBindingKey and GetBindingKey(action) or nil
end

local function bindingText(b)
	return Buttons.KeyText(Buttons.BindingKey("CLICK " .. b:GetName() .. ":LeftButton"))
end

local function refreshHotkey(b)
	local t = bindingText(b)
	b.Hotkey:SetText(t or "")
end

-- The label's anchor pair for each qol.buttonTextSide: label point, button point, x, y.
local LABEL_SIDE = {
	right = { "LEFT", "RIGHT", 8, 0 },
	left = { "RIGHT", "LEFT", -8, 0 },
	above = { "BOTTOM", "TOP", 0, 4 },
	below = { "TOP", "BOTTOM", 0, -4 },
}

-- Above sits over the shown buttons stacked on top of b (the quest item
-- button over the target button, the Hearthstone over that, the bag button
-- while it still stands in its old slot over the live set), not in the 8 px
-- gap between them, where it would run into the button above. The stack is
-- b.psStack: the live set, or the settings preview's own buttons; in a row
-- nothing stands over b.
local function bagOverSet()
	local p, bp = savedPos(), savedBagPos()
	return bp[1] == p[1] and bp[2] == p[2] and bp[3] == p[3] and bp[4] == p[4] + BAG_LIFT
end

function placeLabel(b)
	-- Docked, the row's names (TL.DK.label); back as they were once undocked.
	if b.psLive and TL.DK.label(b) then return end
	local a = LABEL_SIDE[ns.Get("qol.buttonTextSide")] or LABEL_SIDE.right
	local column = Buttons.Column()
	-- The rare button sits under the target button, whose name has the space
	-- above: a rare's name goes below instead.
	if a == LABEL_SIDE.above and b.psKind == "rare" and column then a = LABEL_SIDE.below end
	local to, stack = b, b.psStack
	if a == LABEL_SIDE.above and stack and column then
		local slot, moved = SLOT[b.psKind], true
		while moved do
			moved = false
			for i = 1, #stack do
				local o = stack[i]
				-- The live bag button counts while it stands in its old slot only.
				local oSlot = SLOT[o.psKind]
				if o == bag and not bagOverSet() then oSlot = nil end
				if oSlot == slot + 1 and o:IsShown() then
					to, slot, moved = o, slot + 1, true
					break
				end
			end
		end
	end
	-- The target button's row of small icons (b.Minis, b.miniCount shown):
	-- right or left, a second line under the name, the pair centred on the
	-- button; above or below, on the name's line after it.
	local mine = b.psKind == "target"
	local rows = mine and (b.miniCount or 0) > 0
	local side = a == LABEL_SIDE.left and "left" or a == LABEL_SIDE.right and "right" or nil
	b.Label:ClearAllPoints()
	b.Label:SetPoint(a[1], to, a[2], a[3], (rows and side) and math.floor(num("buttons.miniSize", 8, 32, MINI) / 2) or a[4])
	if not mine then return end
	local minis = b.Minis
	for k = 1, #minis do
		local m = minis[k]
		m:ClearAllPoints()
		if side == "left" then
			if k == 1 then m:SetPoint("TOPRIGHT", b.Label, "BOTTOMRIGHT", 0, -3) else m:SetPoint("RIGHT", minis[k - 1], "LEFT", -MINI_GAP, 0) end
		elseif side == "right" then
			if k == 1 then m:SetPoint("TOPLEFT", b.Label, "BOTTOMLEFT", 0, -3) else m:SetPoint("LEFT", minis[k - 1], "RIGHT", MINI_GAP, 0) end
		else
			if k == 1 then m:SetPoint("LEFT", b.Label, "RIGHT", 6, 0) else m:SetPoint("LEFT", minis[k - 1], "RIGHT", MINI_GAP, 0) end
		end
	end
end

-- The face of a button of kind ("item", "hearth", "target", "rare", "bag"):
-- ground, inset icon, hover wash, cooldown, count, key and name, and for the
-- target button its action badge and small icons. Regions only, on any
-- Button: the live secure buttons and the settings preview's plain ones
-- (Buttons.NewFace) are drawn by the same code.
local function buildFace(b, kind)
	b.psKind = kind
	local bg = b:CreateTexture(nil, "BACKGROUND")
	bg:SetTexture(media("white"))
	bg:SetAllPoints(b)
	b.Bg = bg

	local icon = b:CreateTexture(nil, "ARTWORK")
	icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	b.Icon = icon

	local hl = b:CreateTexture(nil, "HIGHLIGHT")
	hl:SetTexture(media("white"))
	hl:SetAllPoints(icon)
	b.Hl = hl

	local cd = CreateFrame("Cooldown", nil, b, "CooldownFrameTemplate")
	cd:SetAllPoints(icon)
	b.Cooldown = cd

	local count = b:CreateFontString(nil, "OVERLAY")
	font(count, "number")
	count:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -3, 3)
	b.Count = count

	local hotkey = b:CreateFontString(nil, "OVERLAY")
	font(hotkey, "small")
	-- One line inside the button: a long key name is cut at the edge, never drawn across the label (#1211).
	hotkey:SetPoint("TOPLEFT", b, "TOPLEFT", 3, -3)
	hotkey:SetPoint("TOPRIGHT", b, "TOPRIGHT", -3, -3)
	hotkey:SetJustifyH("LEFT")
	hotkey:SetWordWrap(false)
	b.Hotkey = hotkey

	local label = b:CreateFontString(nil, "OVERLAY")
	font(label, "small")
	b.Label = label

	if kind == "target" or kind == "rare" then
		icon:SetTexture(media("qol-target"))
		icon:SetTexCoord(0, 1, 0, 1)
	end
	if kind == "target" then
		-- The action's glyph in the corner while a face stands in for the icon.
		local badge = b:CreateTexture(nil, "OVERLAY")
		badge:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -1, 1)
		badge:Hide()
		b.Badge = badge
		-- The names after the next one, as small icons (placeLabel lays them out).
		b.Minis = {}
		for k = 1, MAX_NAMES - 1 do
			local m = b:CreateTexture(nil, "OVERLAY")
			m:Hide()
			b.Minis[k] = m
		end
	end
end

-- Under combat (from PLAYER_REGEN_DISABLED to PLAYER_REGEN_ENABLED).
local fighting = false

-- The opacity of a button: full under the mouse, else buttons.alpha in
-- combat (inCombat; nil: now), buttons.idleAlpha out of it.
function Buttons.Alpha(inCombat, hover)
	if hover then return 1 end
	if inCombat == nil then inCombat = fighting end
	return num(inCombat and "buttons.alpha" or "buttons.idleAlpha", 0, 1, 1)
end

-- A row's 3D model takes an alpha of its own, the client's model not fading with
-- its row (#5753): `a`, a finished tile's dimming in it. (On TL: the main chunk's
-- locals are at their limit.)
function TL.modelAlpha(b, a)
	if type(b.Model) == "table" then b.Model:SetAlpha(a * (b.psGrey and 0.45 or 1)) end
end

local function applyAlpha(b)
	local a = Buttons.Alpha(nil, b.psHover)
	b:SetAlpha(a)
	TL.modelAlpha(b, a)
end

-- An item button's item ready now: in the bags, usable, off cooldown and not
-- out of range.
local function ready(b)
	local id = b.itemID
	if not id or b.tint == "far" or Client.ItemCount(id) == 0 or not Client.ItemUsable(id) then return false end
	local start, duration = Client.ItemCooldown(id)
	return not (duration and duration > 1.5 and start and GetTime and start + duration > GetTime())
end

-- The glow round a button (buttons.glow): a quest item or the Hearthstone
-- ready to use, the rare button while it is up; b.psReady stands in for the
-- preview's. It breathes unless ui.reduceMotion is on. Made on first use.
local function paintGlow(b)
	local kind = b.psKind
	local on = ns.Get("buttons.glow") and (b.psReady or kind == "rare" or ((kind == "item" or kind == "hearth") and ready(b))) or false
	b.psGlowOn = ns.Get("buttons.glow") and true or false
	local g = b.psGlow
	if not on then
		if g then g:Hide() end
		return
	end
	if not g then
		g = b:CreateTexture(nil, "BACKGROUND", nil, -8)
		g:SetTexture(media("glow"))
		g:SetPoint("TOPLEFT", b, "TOPLEFT", -12, 12)
		g:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", 12, -12)
		g:SetBlendMode("ADD")
		local pulse = g:CreateAnimationGroup()
		pulse:SetLooping("BOUNCE")
		local fade = pulse:CreateAnimation("Alpha")
		fade:SetFromAlpha(1)
		fade:SetToAlpha(0.35)
		fade:SetDuration(0.8)
		g.psPulse = pulse
		b.psGlow = g
	end
	local T = Theme()
	local own, r, gr, bl, a = ns.Get("buttons.glowColor"), 1, 0.82, 0, 0.9
	if isColor(own) then
		r, gr, bl, a = own[1], own[2], own[3], own[4] or 0.9
	elseif T and T.Accent then
		r, gr, bl = T.Accent()
	end
	g:SetVertexColor(r, gr, bl, a)
	g:Show()
	if ns.Get("ui.reduceMotion") then
		g.psPulse:Stop()
	elseif not g.psPulse:IsPlaying() then
		g.psPulse:Play()
	end
end

-- The text's outline: buttons.labelOutline, or with "auto" the button's own
-- (on: the target's name on its plate).
local OUTLINE = { outline = true, thick = "thick" }
local function outlineLabel(b, auto)
	local T = Theme()
	if not (T and T.SetOutline) then return end
	local v = ns.Get("buttons.labelOutline")
	if v == "theme" then
		T.SetOutline(b.Label, false)
	elseif OUTLINE[v] then
		T.SetOutline(b.Label, OUTLINE[v])
	else
		T.SetOutline(b.Label, auto)
	end
end

-- What a skin's actionButton hook gets of a button (Skin API 2), made the
-- first time a skin hooks the buttons: its parts by the API's own names
-- (glow: the ready glow, nil until it first shows).
local function skinParts(b)
	local p = b.psSkinParts
	if not p then
		p = { ground = b.Bg, icon = b.Icon, highlight = b.Hl, cooldown = b.Cooldown, count = b.Count, hotkey = b.Hotkey,
			label = b.Label, badge = b.Badge }
		b.psSkinParts = p
	end
	p.glow = b.psGlow
	return p
end

-- The skin in use's own touch over Polestar's face, under the mouse or not.
local function skinHook(b)
	local T = Theme()
	if T and T.SkinHooks and T.SkinHooks("actionButton") then
		T.SkinHook("actionButton", b, b.psKind, skinParts(b), b.psHover and true or false)
	end
end

-- The look settings and the theme's colours on a face: backing, border, the
-- icon's inset, the texts (size, outline, which show), the small icons, the
-- glow; then the skin's hook. Plain regions, so at any time, in combat too;
-- size and place are protected (place()).
local paintTarget
local function paintFace(b)
	local T = Theme()
	local bg = b.Bg
	local backing, own = ns.Get("buttons.backing"), ns.Get("buttons.backingColor")
	if backing == "none" then
		bg:Hide()
	else
		bg:Show()
		if isColor(own) then bg:SetVertexColor(own[1], own[2], own[3], own[4] or 1) else color(bg, backing == "dark" and "scrim" or "panel") end
	end
	if T and T.Wash then b.Hl:SetVertexColor(T.Wash("hover")) else b.Hl:SetVertexColor(1, 1, 1, 0.07) end
	local pad = num("buttons.padding", 0, 8, 2)
	b.Icon:ClearAllPoints()
	b.Icon:SetPoint("TOPLEFT", b, "TOPLEFT", pad, -pad)
	b.Icon:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -pad, pad)
	color(b.Count, "text")
	color(b.Hotkey, "textDim")
	b.Count:SetShown(ns.Get("buttons.count") and true or false)
	b.Hotkey:SetShown(ns.Get("buttons.hotkey") and true or false)
	-- The client's countdown numbers, and cooldown-count addons (OmniCC).
	local numbers = ns.Get("buttons.cooldownText") and true or false
	if b.Cooldown.SetHideCountdownNumbers then b.Cooldown:SetHideCountdownNumbers(not numbers) end
	b.Cooldown.noCooldownCount = (not numbers) or nil
	if T and T.SetFontScale then
		T.SetFontScale(b.Label, num("buttons.labelScale", 0.6, 2, 1))
		T.SetFontScale(b.Hotkey, num("buttons.hotkeyScale", 0.6, 2, 1))
	end
	if b.psKind == "target" then
		local m = num("buttons.miniSize", 8, 32, MINI)
		b.Badge:SetSize(m, m)
		for k = 1, #b.Minis do b.Minis[k]:SetSize(m, m) end
	end
	paintBorder(b, b.psHover)
	paintGlow(b)
	if b.psKind == "target" then
		paintTarget(b)
	else
		-- A rare in the house look wears Rare Ember on its glyph and name, the
		-- name outlined as the target plate's so the colour holds on warm
		-- ground (Theme.House "rareEmber"); elsewhere the quest colour, textDim.
		local ember = b.psKind == "rare" and T and T.House("rareEmber")
		if b.psKind == "rare" then color(b.Icon, ember and "rare" or "quest") end
		color(b.Label, ember and "rare" or "textDim")
		outlineLabel(b, ember and true or false)
		placeLabel(b)
	end
	skinHook(b)
end
Buttons.Paint = paintFace

-- A face on a plain Button for the settings window's preview: never a
-- secure template, no scripts, nothing the clicks, the step key or the
-- holder see. Sized by Buttons.Size(kind); the caller fills it (icon, text,
-- b.aList... for the target) and repaints it with Buttons.Paint.
function Buttons.NewFace(parent, kind)
	local b = CreateFrame("Button", nil, parent)
	buildFace(b, kind)
	local size = Buttons.Size(kind)
	b:SetSize(size, size)
	paintFace(b)
	return b
end

-- Hover (border, skin, opacity, tooltip), drag and press handling shared by
-- the buttons and the target list's rows and mark.
local function wire(b, onEnter, ownTip)
	b:SetScript("OnEnter", function(self)
		self.psHover = true
		-- The game's Quick Keybind Mode takes the hover (QoL/QuickBind.lua).
		if QoL.QuickBind.Hover(self) then return end
		paintBorder(self, true)
		if self.psKind then skinHook(self) end
		applyAlpha(self)
		hoverStart(self)
		if ownTip then
			onEnter(self)
		elseif GameTooltip and onEnter then
			-- Docked, the row's names sit to the right: the tooltip opens below
			-- the row instead. The target list hangs there: its rows and its
			-- mark keep theirs (beside the list the row has no name).
			if TL.DK.on and self.psLive and self.psKind ~= "targetRow" and self.psKind ~= "targetMark" then
				GameTooltip:SetOwner(self, "ANCHOR_NONE")
				GameTooltip:SetPoint("TOPLEFT", self, "BOTTOMLEFT", 0, -(TL.DK.PAD + 4))
			else
				GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			end
			onEnter(self, GameTooltip)
			if ns.Theme then ns.Theme.TipDots(GameTooltip) end
			GameTooltip:Show()
		end
	end)
	b:SetScript("OnLeave", function(self)
		self.psHover = nil
		paintBorder(self, false)
		if self.psKind then skinHook(self) end
		applyAlpha(self)
		hoverEnd(self)
		if ownTip then ns.Widgets.HideTooltip(self)
		elseif GameTooltip and GameTooltip:GetOwner() == self then GameTooltip:Hide() end
	end)
	b:HookScript("OnMouseDown", onPress)
	b:SetScript("OnDragStart", onDragStart)
	b:SetScript("OnDragStop", onDragStop)
	-- A step that ends mid-drag hides the button the drag started on.
	b:SetScript("OnHide", function(self) if self.dragging then onDragStop(self) end end)
end

local function newButton(name, kind, onEnter)
	local b = CreateFrame("Button", name, UIParent, "SecureActionButtonTemplate")
	b.psLive = true
	local size = Buttons.Size(kind)
	b:SetSize(size, size)
	b:SetFrameStrata("MEDIUM")
	-- The left and the right button only (the right one pings, Buttons.SetMacros):
	-- the game's ping key can be a mouse button, and any other button over a
	-- secure button fired its click and its hooks (#4252).
	b:RegisterForClicks("LeftButtonUp", "LeftButtonDown", "RightButtonUp", "RightButtonDown")
	b:RegisterForDrag("LeftButton")
	-- A /reload in combat creates the buttons under lockdown.
	QoL.Secure("init:" .. name, function() if not b.itemID and not b.spellID and not b.psDisenchant and not b.applied then b:Hide() end end)
	buildFace(b, kind)
	paintFace(b)
	local T = Theme()
	if T and T.OnChanged then T.OnChanged(function() if not (T.LiveHidden and T.LiveHidden(b)) then paintFace(b) end end) end

	wire(b, onEnter)

	refreshHotkey(b)
	applyAlpha(b)
	return b
end

---------------------------------------------------------------------------
-- Item buttons (quest item, Hearthstone)
---------------------------------------------------------------------------

-- A cooldown still running: (start, duration) as the client gives them,
-- longer than the global cooldown. -> seconds left, or nil.
local function coolingLeft(start, duration)
	if type(start) ~= "number" or type(duration) ~= "number" or start <= 0 or duration <= 1.5 then return nil end
	local left = start + duration - GetTime()
	return left > 0 and left or nil
end

local function paintItem(b)
	local id = b.itemID
	if not id then
		if b.psDisenchant then Buttons.PaintDisenchant(b) end
		return
	end
	b.Icon:SetTexture(Client.ItemIcon(id) or media("icon-use"))
	local n = Client.ItemCount(id)
	b.Count:SetText(n > 1 and tostring(n) or "")
	local start, duration = Client.ItemCooldown(id)
	if duration and duration > 0 then b.Cooldown:SetCooldown(start, duration) else b.Cooldown:Clear() end
	-- The Hearthstone's slot greys its icon while the stone cools down, as it does a route's spell.
	b.Icon:SetDesaturated(n == 0 or not Client.ItemUsable(id) or (b.psKind == "hearth" and coolingLeft(start, duration) ~= nil))
	if b.psGlowOn then paintGlow(b) end
end

-- The Hearthstone slot holding a route's spell (Buttons.RouteCast): its icon,
-- and its cooldown as the sweep and a grey icon.
local function paintSpell(b)
	local id = b.spellID
	if not id then return end
	local C = ns.Compat
	b.Icon:SetTexture(C.SpellIcon(id) or media("icon-use"))
	b.Icon:SetVertexColor(1, 1, 1, 1)
	b.Count:SetText("")
	local start, duration = C.GetSpellCooldown(id)
	local left = coolingLeft(start, duration)
	if left then b.Cooldown:SetCooldown(start, duration) else b.Cooldown:Clear() end
	b.Icon:SetDesaturated(left ~= nil)
end

-- The quest item button holding a disenchant (QoL/DisenchantBag.lua): the item's icon, no count.
function Buttons.PaintDisenchant(b)
	local e = b.psDisenchant
	if not e then return end
	b.Icon:SetTexture(e.icon or Client.ItemIcon(e.item) or media("icon-use"))
	b.Icon:SetVertexColor(1, 1, 1, 1)
	b.Icon:SetDesaturated(false)
	b.Count:SetText("")
	b.Cooldown:Clear()
end

-- PreClick of the quest item button and the step key, out of combat: a disenchant whose slot no longer holds its
-- item (moved, put on, sold since the last pick) takes the next one, or none, before the secure click reads the
-- macro. In combat the attributes stay as they are.
function Buttons.CheckDisenchant(b)
	local e, DB = b.psDisenchant, QoL.DisenchantBag
	if not (e and DB) or QoL.InLockdown() or DB.Holds(e) then return end
	DB.Invalidate()
	local fresh = DB.Offer((QoL.CurrentStep()))
	b.psDisenchant = fresh
	if b.wantDE then b.wantDE = fresh end
	b:SetAttribute("type", fresh and "macro" or nil)
	b:SetAttribute("macrotext", fresh and DB.Macro(fresh) or nil)
	if fresh and b.psKind == "item" then Buttons.PaintDisenchant(b) end
end

-- Range tint: red out of range, white otherwise; and with buttons.glow, the
-- glow as the item comes ready or goes out of range. Runs only while shown.
local function rangeUpdate(b, elapsed)
	b.rangeElapsed = (b.rangeElapsed or 0) + elapsed
	if b.rangeElapsed < RANGE_INTERVAL then return end
	b.rangeElapsed = 0
	local id = b.itemID
	if not id then return end
	local inRange = Client.ItemInRange(id)
	if inRange == false then
		if b.tint ~= "far" then
			b.tint = "far"
			color(b.Icon, "danger")
		end
	elseif b.tint ~= "near" then
		b.tint = "near"
		b.Icon:SetVertexColor(1, 1, 1, 1)
	end
	if b.psGlowOn then
		local now = ready(b)
		if now ~= b.psWasReady then
			b.psWasReady = now
			paintGlow(b)
		end
	end
end

local function itemTooltip(b, tip)
	if b.itemID and tip.SetItemByID then tip:SetItemByID(b.itemID) end
	-- A route's spell: the tooltip names it (the client's own spell tooltip where it has one).
	if b.spellID then
		if tip.SetSpellByID then
			tip:SetSpellByID(b.spellID)
		else
			local P = ns.Nav and ns.Nav.prompts
			tip:AddLine(tostring(P and P.SpellName and P.SpellName(b.spellID) or b.spellID), 1, 1, 1)
		end
	end
	local de = not b.itemID and b.psDisenchant
	if de then
		if tip.SetBagItem then tip:SetBagItem(de.bag, de.slot) else tip:AddLine(tostring(de.name), 1, 1, 1) end
		tip:AddLine(L["Click to disenchant it."], 1, 1, 1, true)
	end
	if b.itemID and b.itemID == b.glowID then tip:AddLine(L["You can take the quest this item starts. Click to read it."], 1, 1, 1, true) end
	local hint = TL.DK.hint()
	if hint then tip:AddLine(hint, 0.6, 0.6, 0.6) end
end

local function newItemButton(name, kind)
	local b = newButton(name, kind, itemTooltip)
	b:SetScript("OnUpdate", ns.Safe(rangeUpdate))
	return b
end

-- The glow round a quest-starting item from the bags (QoL/QuestLoot.lua):
-- the soft glow in the accent, behind the button, pulsing unless
-- ui.reduceMotion. A texture, so it may change in combat; it follows the
-- item the button holds, never the one waiting for combat to end.
local GLOW_SCALE = 1.8
local function paintGlow(b)
	local on = b.itemID ~= nil and b.itemID == b.glowID
	local g = b.questGlow
	if not on then
		if g then
			if g.Pulse then g.Pulse:Stop() end
			g:Hide()
		end
		return
	end
	if not g then
		g = b:CreateTexture(nil, "BACKGROUND", nil, -1)
		g:SetPoint("CENTER", b, "CENTER", 0, 0)
		g:SetTexture(media("glow"))
		if g.SetBlendMode then g:SetBlendMode("ADD") end
		if g.CreateAnimationGroup then
			local ag = g:CreateAnimationGroup()
			ag:SetLooping("BOUNCE")
			local a = ag:CreateAnimation("Alpha")
			a:SetFromAlpha(1)
			a:SetToAlpha(0.35)
			a:SetDuration(0.7)
			g.Pulse = ag
		end
		b.questGlow = g
	end
	-- At the button's own size (the Buttons page's per-kind sizes).
	local glow = Buttons.Size(b.psKind or "item") * GLOW_SCALE
	g:SetSize(glow, glow)
	color(g, "accent")
	g:Show()
	if g.Pulse then
		if ns.Get("ui.reduceMotion") then g.Pulse:Stop() elseif not g.Pulse:IsPlaying() then g.Pulse:Play() end
	end
end

-- Apply the wanted item, or spell (the Hearthstone slot's route teleport,
-- Buttons.RouteCast), or a disenchant (`de`: a bag entry, QoL/DisenchantBag.lua,
-- cast by a macro), secure, and repaint. glowID: the item glows while the button
-- holds it (a quest starter from the bags).
local function applyItem(b, itemID, glowID, spellID, de)
	b.wantID = itemID
	b.wantSpell = not itemID and spellID or nil
	b.wantDE = not itemID and not spellID and de or nil
	b.glowID = glowID
	QoL.Secure("item:" .. b:GetName(), function()
		local id, spell, want = b.wantID, b.wantSpell, b.wantDE
		local P = spell and ns.Nav and ns.Nav.prompts
		local text = want and QoL.DisenchantBag.Macro(want) or nil
		b:SetAttribute("type", id and "item" or spell and "spell" or text and "macro" or nil)
		b:SetAttribute("item", id and ("item:" .. id) or nil)
		b:SetAttribute("spell", spell and (P and P.SpellName and P.SpellName(spell) or spell) or nil)
		b:SetAttribute("macrotext", text)
		b.itemID, b.spellID, b.psDisenchant = id, spell, want
		b.tint = nil
		if id or want then
			paintItem(b)
			b:Show()
		elseif spell then
			paintSpell(b)
			b:Show()
		else
			b:Hide()
		end
		paintGlow(b)
		-- The travel button on the arrow (Nav/Prompts.lua) looks again: it no longer steps aside for the same cast.
		if b.psKind == "hearth" then
			local prompts = ns.Nav and ns.Nav.prompts
			if prompts and prompts.Refresh then prompts:Refresh() end
		end
	end)
	if b.itemID or b.psDisenchant then paintItem(b) elseif b.spellID then paintSpell(b) end
	paintGlow(b)
end

-- Usable item from a quest's log entry (e.g. a quest's special item).
local function logItem(questID)
	local Q = C_QuestLog
	if not (Q and Q.GetLogIndexForQuestID and GetQuestLogSpecialItemInfo) then return nil end
	local index = Q.GetLogIndexForQuestID(questID)
	if not index then return nil end
	return Client.ItemIDFromLink((GetQuestLogSpecialItemInfo(index)))
end

-- Infer a usable item from the bags only while its quest has work left.
-- Items the quest asks to bring back are excluded, like the Field Testing Kit
-- that Tanaris Field Sampling hands over for testing the Untested Samples.
local function offerable(questID, id)
	if not (id and Client.ItemCount(id) > 0 and Client.ItemSpell(id)) then return false end
	if ns.Compat.IsQuestReadyForTurnIn(questID) then return false end
	local QDB = ns.QuestDB
	if questID and QDB and QDB.IsLoaded and QDB.IsLoaded() and QDB.Asks and QDB.Asks(questID, id) then return false end
	return true
end

-- The open quests of the current step (reused).
local openQuests, openCount = {}, 0

-- First usable item in the bags that one of the step's open quests handed
-- over or needs (Bethor's Potion, Thule Ravenclaw's reward, is none of them;
-- the Untested Samples Tanaris Field Sampling's beasts drop are); nil without
-- Polestar.QuestDB, which knows what each quest hands over. Any item class:
-- Seeping Corruption's empty vials, out of the box it hands over, are
-- consumables (#4109).
local function bagQuestItem()
	local QDB = ns.QuestDB
	if openCount == 0 or not (QDB and QDB.IsLoaded and QDB.IsLoaded() and QDB.HandsOver) then return nil end
	for bag = 0, Client.NumBags() do
		for slot = 1, Client.NumSlots(bag) do
			local info = Client.SlotInfo(bag, slot)
			local id = info and info.itemID
			if id and Client.ItemSpell(id) then
				for i = 1, openCount do
					if QDB.HandsOver(openQuests[i], id) and offerable(openQuests[i], id) then return id end
				end
			end
		end
	end
	return nil
end

-- Item for the quest item button, or nil. view, raw: QoL.CurrentStep()'s,
-- when the caller has them. When the step has none: the "While you're here"
-- line's (Engine.GetWhileHere), its use goal's item or its quest's log item.
function Buttons.ChooseQuestItem(view, raw)
	if not view then view, raw = QoL.CurrentStep() end
	if not view then return nil end
	local goals = view.goals or {}
	for g = 1, #goals do
		local gv = goals[g]
		if gv.t == "use" and QoL.Open(gv) then
			local item = gv.item or (raw and raw[g] and raw[g].item)
			if item and Client.ItemCount(item) > 0 then return item end
		end
	end
	openCount = 0
	for g = 1, #goals do
		local gv = goals[g]
		if gv.quest and QoL.Open(gv) and gv.t ~= "accept" then
			openCount = openCount + 1
			openQuests[openCount] = gv.quest
			local item = logItem(gv.quest)
			if offerable(gv.quest, item) then return item end
		end
	end
	local bag = bagQuestItem()
	if bag then return bag end
	local E = ns.Engine
	local here = E and E.GetWhileHere and E.GetWhileHere()
	if not (here and here.quest) then return nil end
	local rg = E.AlongGoal and E.AlongGoal(here.step, here.index)
	local item = here.t == "use" and (here.item or (rg and rg.item)) or nil
	if item and Client.ItemCount(item) > 0 then return item end
	item = logItem(here.quest)
	if offerable(here.quest, item) then return item end
	return nil
end

-- On a flight neither button nor the step key offers an item: the client
-- refuses item spells on a taxi and has no call that says which item would
-- work there (the Hearthstone button stayed up all the way when a player
-- flew instead of hearthing).
local function onTaxi()
	return ns.Compat.IsOnTaxi()
end

-- The Hearthstone can be used now: in the bags, and not on a flight.
local function canHearth()
	return Client.ItemCount(Client.HEARTHSTONE) > 0 and not onTaxi()
end

function Buttons.WantsHearth(view)
	if not view then view = QoL.CurrentStep() end
	if not view then return false end
	local goals = view.goals or {}
	for g = 1, #goals do
		if goals[g].t == "hearth" and QoL.Open(goals[g]) then return canHearth() end
	end
	return false
end

-- Whether the route's teleport can be cast: known, with its reagent at hand
-- (Transit.Teleports lists only those: a Mage's Rune of Teleportation, or a
-- talent that does away with it). A field: the main chunk keeps clear of Lua 5.1's local cap.
function Buttons.TeleportReady(spell)
	local X = ns.Transit
	if not (X and X.Teleports) then return false end
	for _, t in ipairs(X.Teleports()) do
		if t.spell == spell then return true end
	end
	return false
end

-- The route's current leg as a cast for the Hearthstone's slot and the step
-- key: a class teleport the character can cast (Buttons.TeleportReady) or a hearth
-- with the Hearthstone in the bags; never on a flight. -> "spell", spellID |
-- "item", itemID, then whether it is off cooldown now and, while it is not,
-- the seconds left; nil without one.
function Buttons.RouteCast()
	if onTaxi() then return nil end
	local Nav = ns.Nav
	local legs, ci
	if Nav and Nav.GetRoute then legs, ci = Nav.GetRoute() end
	local leg = type(legs) == "table" and ci and legs[ci] or nil
	if type(leg) ~= "table" then return nil end
	local kind, id, left
	if leg.kind == "teleport" and leg.spell then
		if not Buttons.TeleportReady(leg.spell) then return nil end
		kind, id, left = "spell", leg.spell, coolingLeft(ns.Compat.GetSpellCooldown(leg.spell))
	elseif leg.kind == "hearth" then
		if Client.ItemCount(Client.HEARTHSTONE) < 1 then return nil end
		kind, id, left = "item", Client.HEARTHSTONE, coolingLeft(Client.ItemCooldown(Client.HEARTHSTONE))
	else
		return nil
	end
	return kind, id, left == nil, left
end

---------------------------------------------------------------------------
-- Target button
---------------------------------------------------------------------------

-- Goals done with an NPC: the target button names their NPCs on a step with
-- no mob to target, and the step key targets them by name.
local NPC_VERBS = { accept = true, turnin = true, talk = true, train = true, vendor = true, buy = true, auction = true, sethome = true, getfp = true, learn = true }

-- The picture of what you do with a name: its goal's verb glyph (Media/UI).
-- An elite, rare or boss mob wears the skull instead (Buttons.TargetLook).
local VERB_ICON = {
	kill = "icon-kill", collect = "icon-collect", use = "icon-use", accept = "icon-accept", turnin = "icon-turnin", talk = "icon-talk",
	train = "icon-train", vendor = "icon-vendor", buy = "icon-buy", auction = "icon-buy", sethome = "icon-sethome", getfp = "icon-getfp", learn = "icon-learn",
}

-- The names (reused), and for each its goal's verb, its NPC id (nil when
-- not known) and whether the guide's data marks it elite, rare or a boss.
local names, nameVerb, nameNpc, nameSpecial, nameSeen = {}, {}, {}, {}, {}
-- Each open goal's names, in its own order, with their ids and marks, the
-- goal's verb, step and index, and how far each has been taken (reused).
local goalNames, goalIds, goalMarks, goalVerb, goalStep, goalIndex, goalPos, goalCount = {}, {}, {}, {}, {}, {}, {}, 0
-- TL.info: what the target list shows beside each name (reused; the first
-- goal that names it fills it in, later ones only what it lacks): { npc =
-- creature id, item = item name, chance = %, progress = its goal's have/need
-- count }. TL.goalSides: each open goal's names' sides (addName's side,
-- false for none), as goalIds; TL.nameSide, TL.hereSide: the names'
-- (TargetNames, HereNames). Fields, not locals: the file is at Lua's limit.
TL.goalSides, TL.nameSide, TL.hereSide = {}, {}, {}

-- A name the button may put after "/targetexact": a string with no control
-- characters. Names come from guide packs, which anyone can write, and a line
-- break would start a second macro line ("/run ...") that runs on the click.
function Buttons.MacroSafeName(n)
	return type(n) == "string" and n ~= "" and not n:find("%c")
end

-- TL.progress, TL.item: the goal being read's have/need count ({ cur, max })
-- and the item it collects, for TL.info; TL.keep: only the refresh's
-- TargetNames fills TL.info in. TL.cap: how many names TargetNames gives (the
-- target list asks for more).

local function newGoal(verb, s, g)
	TL.progress, TL.item, TL.dropGoal = nil, nil, nil
	goalCount = goalCount + 1
	goalNames[goalCount] = wipe(goalNames[goalCount] or {})
	goalIds[goalCount] = wipe(goalIds[goalCount] or {})
	goalMarks[goalCount] = wipe(goalMarks[goalCount] or {})
	TL.goalSides[goalCount] = wipe(TL.goalSides[goalCount] or {})
	goalVerb[goalCount], goalStep[goalCount], goalIndex[goalCount], goalPos[goalCount] = verb, s, g, 1
end

-- side: a kill goal's own NPC's `npcFaction` ("A", "H" or "AH": friendly to
-- that side; Buttons.KillVerb), else nil.
local function addName(n, id, special, chance, side)
	if not Buttons.MacroSafeName(n) then return end
	local list = goalNames[goalCount]
	local k = #list + 1
	list[k] = n
	goalIds[goalCount][k] = id or false
	goalMarks[goalCount][k] = special and true or false
	TL.goalSides[goalCount][k] = side or false
	if not TL.keep then return end
	local info = TL.info[n]
	local gkey = (goalStep[goalCount] or 0) * 1000 + (goalIndex[goalCount] or goalCount)
	if not info then
		-- step, goal: the goal that named it first (Buttons.AimedGoal).
		TL.info[n] = {
			npc = id, item = TL.item, items = TL.item and { TL.item } or nil, chance = chance, progress = TL.progress,
			dropGoal = TL.dropGoal,
			step = goalStep[goalCount], goal = goalIndex[goalCount],
			progStep = TL.progress and goalStep[goalCount] or nil,
			progGoal = TL.progress and goalIndex[goalCount] or nil,
			multi = 1, goals = { [gkey] = true },
		}
		return
	end
	if not info.goals[gkey] then
		info.goals[gkey] = true
		info.multi = (info.multi or 1) + 1
	end
	-- A later source of the same mob fills in what the first one lacked: a
	-- kill target that also drops the step's item shows the item.
	if not info.npc then info.npc = id end
	if not info.progress and TL.progress then
		info.progress = TL.progress
		info.progStep, info.progGoal = goalStep[goalCount], goalIndex[goalCount]
	end
	if TL.item then
		if not info.items then
			info.items = { TL.item }
		else
			local has = false
			for i = 1, #info.items do
				if info.items[i] == TL.item then has = true break end
			end
			if not has then info.items[#info.items + 1] = TL.item end
		end
	end
	if not info.item and TL.item then
		info.item, info.chance = TL.item, chance
		info.dropGoal = TL.dropGoal
	elseif info.item == TL.item then
		if not info.chance then info.chance = chance end
		if not info.dropGoal then info.dropGoal = TL.dropGoal end
	end
end

-- A collect's dominant source (`fromId`) with its rank (`fromRank`: 1 elite,
-- 2 rare elite, 3 boss, 4 rare) marks that one creature.
local function rankedSource(rg, id)
	return id ~= nil and (tonumber(rg.fromRank) or 0) > 0 and rg.fromId == id
end

-- Droppers as { id, name, chance } records, or as names with the records
-- beside them in meta (QuestDB.GetObjectiveMobs). order: the places in list
-- to take them in (TL.nearOrder), else list's own order.
local function addDroppers(list, rg, meta, order)
	if type(list) ~= "table" then return end
	for j = 1, #list do
		local i = order and order[j] or j
		local e = list[i]
		if type(e) == "table" then
			addName(e.name, e.id, rankedSource(rg, e.id), e.chance)
		else
			local m = type(meta) == "table" and meta[i] or nil
			addName(e, m and m.id, rankedSource(rg, m and m.id), m and m.chance)
		end
	end
end

-- The droppers near the player first (#4842). A goal built from the quest
-- database (a pinned quest's objective, an off-route While you're here row)
-- has no sources of its own, and its droppers come ranked by drop chance
-- over the whole world, so with more of them than the list holds the ones
-- around the player could take no row: of the eleven that drop Bloodscalp
-- Ears, the Bloodscalp Hunter the player was fighting came seventh.
-- TL.nearOrder: the places in list (droppers as addDroppers takes them) by
-- how far the nearest spawn of each on the player's map is, then by chance;
-- those with none there after them, by chance. nil without the player's
-- place (an instance, a secret one) or spawn data: chance order. Kept per
-- goal (TL.near[key]) while the player stays in the same cell of
-- TL.NEAR_CELL map units (some 20-40 yards), so a refresh only reads where
-- the player is.
TL.near, TL.NEAR_CELL = {}, 1
function TL.spawnNear(st, _, map, f, x, y)
	if map ~= st.map then return end
	local c, wx, wy = ns.Compat.MapToWorld(map, x, y, f)
	if c == nil or c ~= st.c then return end
	local d = (wx - st.wx) ^ 2 + (wy - st.wy) ^ 2
	if not st.best or d < st.best then st.best = d end
end
function TL.nearOrder(qdb, key, list, meta)
	local C = ns.Compat
	if type(list) ~= "table" or not (key and qdb.EachSpawn and C.GetPlayerMapPosition) then return nil end
	local map, x, y = C.GetPlayerMapPosition()
	if not map then return nil end
	local cx, cy, n = math.floor(x / TL.NEAR_CELL), math.floor(y / TL.NEAR_CELL), #list
	local e = TL.near[key]
	if e and e.map == map and e.cx == cx and e.cy == cy and e.n == n then return e.order end
	local c, wx, wy = C.MapToWorld(map, x, y)
	if not c then return nil end
	e = e or { order = {}, dist = {} }
	TL.near[key] = e
	e.map, e.cx, e.cy, e.n = map, cx, cy, n
	local st = { map = map, c = c, wx = wx, wy = wy }
	local order, dist = wipe(e.order), wipe(e.dist)
	for i = 1, n do
		local v = list[i]
		local id = type(v) == "table" and v.id or (type(meta) == "table" and type(meta[i]) == "table" and meta[i].id) or nil
		st.best = nil
		if id then qdb.EachSpawn(id, TL.spawnNear, st) end
		order[i], dist[i] = i, st.best or false
	end
	table.sort(order, function(a, b)
		local da, db = dist[a], dist[b]
		if da and db then
			if da ~= db then return da < db end
		elseif da or db then
			return da and true or false
		end
		return a < b
	end)
	return order
end

-- A goal's `fromNpcs` entry (raw goal rg), in the client's language by its id.
local function addSource(e, rg)
	if type(e) ~= "table" then return end
	local N = ns.Names
	addName((N and N.Npc(e.npc)) or e.npcName, e.npc, rankedSource(rg, e.npc))
end

-- The places in `fromNpcs` of the mobs at the spot the arrow takes for raw
-- goal rg (`fromNpcsAt`: per spot in `spots` order, "1,2;3;;4";
-- Engine.SpotIndexOf), most spawns first, or nil (a reused list).
local spotAt = {}
local function spotSources(rg)
	local packed = type(rg) == "table" and rg.fromNpcsAt
	if type(packed) ~= "string" then return nil end
	local E = ns.Engine
	local at = E and E.SpotIndexOf and E.SpotIndexOf(rg)
	if not at then return nil end
	local k = 0
	for group in (packed .. ";"):gmatch("([^;]*);") do
		k = k + 1
		if k == at then
			wipe(spotAt)
			for n in group:gmatch("%d+") do spotAt[#spotAt + 1] = tonumber(n) end
			return spotAt[1] and spotAt or nil
		end
	end
	return nil
end

-- A goal the target button names mobs for: a kill, a collect, or a `use`
-- whose item works on creatures the guide's data names (`fromNpcs`, #1614).
local function mobGoal(gv, rg)
	return gv.t == "kill" or gv.t == "collect" or (gv.t == "use" and type((rg or gv).fromNpcs) == "table")
end

-- The goal the arrow points at, among the goals from `from` on, moves to
-- their front (it keeps its own names' order): its names come first, then
-- the others' in order.
local function arrowFirst(from)
	local E = ns.Engine
	local wp = E and E.GetWaypoint and E.GetWaypoint()
	if type(wp) ~= "table" or wp.goalIndex == nil then return false end
	for i = from + 1, goalCount do
		if goalStep[i] == wp.stepIndex and goalIndex[i] == wp.goalIndex then
			local n, ids, marks, verb, s, g = goalNames[i], goalIds[i], goalMarks[i], goalVerb[i], goalStep[i], goalIndex[i]
			local sides = TL.goalSides
			local side = sides[i]
			for j = i, from + 1, -1 do
				goalNames[j], goalIds[j], goalMarks[j] = goalNames[j - 1], goalIds[j - 1], goalMarks[j - 1]
				goalVerb[j], goalStep[j], goalIndex[j], sides[j] = goalVerb[j - 1], goalStep[j - 1], goalIndex[j - 1], sides[j - 1]
			end
			goalNames[from], goalIds[from], goalMarks[from], goalVerb[from], goalStep[from], goalIndex[from] = n, ids, marks, verb, s, g
			sides[from] = side
			return true
		end
	end
	return false
end

-- The mobs of one open kill, collect or use goal (view gv, raw rg) into the
-- goal newGoal started last. qdb: Polestar.QuestDB when it is loaded.
local function addGoalNames(gv, rg, qdb)
	local N = ns.Names
	local src = rg.fromNpcs or gv.fromNpcs
	local p = gv.progress
	TL.progress = type(p) == "table" and (p.kind == "count" or p.kind == "shared") and p or nil
	if gv.t == "kill" then
		-- /targetexact needs the name as the client writes it. Elite
		-- work (compiled `group`) marks the mob; the compiled `npcFaction`
		-- gives its side when it is friendly (Buttons.KillVerb).
		local id = rg.npc or gv.npc
		local group = rg.group or gv.party
		-- A quest-log event may have a label but no mob for /targetexact.
		if id or not rg.logLine then
			addName((N and N.Npc(id)) or rg.target or gv.subject, id, type(group) == "table" and group.kind == "elite", nil, rg.npcFaction or gv.npcFaction)
		end
		-- Every other creature its objective credits (#1614).
		for i = 1, type(src) == "table" and #src or 0 do addSource(src[i], rg) end
		return
	end
	if gv.t == "use" then
		-- The creatures the item works on: those the quest's objective credits
		-- (Kodo Roundup's Aged, Dying and Ancient Kodos, #1614).
		for i = 1, type(src) == "table" and #src or 0 do addSource(src[i], rg) end
		return
	end
	-- The item a row shows, in the client's language where Polestar.Names has it.
	TL.item = (N and N.Item and N.Item(gv.item or rg.item)) or gv.itemName or rg.itemName
	local way = rg.gather or gv.gather
	if TL.keep and QoL.On("targetDropStats") and not (type(way) == "table" and way.skill) then
		local quest, item = gv.quest or rg.quest, gv.item or rg.item
		if type(quest) == "number" and type(item) == "number" then
			TL.dropGoal = { quest = quest, item = item, line = rg.oi, progress = TL.progress }
		end
	end
	-- The mobs the arrow leads to come first: the farm spot the engine
	-- chose (`collect … nearest`), then the guide's own sources for this
	-- point (`fromNpcs`). The item's droppers follow, and stand alone for
	-- a goal with neither: they are ranked by drop chance over the whole
	-- world, so for an item many creatures drop the best of them are
	-- mostly in other zones. A material gathered with a profession
	-- (`collect … gather Skinning`: skinned, mined, picked, fished,
	-- crafted) never takes them: its loot droppers are not where the step
	-- gathers it (#3135: a Darkshore Medium Leather step named Feralas
	-- ogres). Cloth and meat (`gather` with no skill) drop as loot and keep
	-- them.
	local npc = gv.npc or rg.npc
	if npc then addName((N and N.Npc(npc)) or gv.npcName or rg.npcName, npc, rankedSource(rg, npc)) end
	-- A skinning step's gathering area (Engine.AreaBeasts): the beasts of the area the arrow leads to, which
	-- stand alone; the goal's sources are the item's (#5297: Heavy Leather's named Dire Maul's elites while
	-- the step sent the player to Dustwallow Marsh).
	local E = ns.Engine
	local beasts = E and E.AreaBeasts and goalStep[goalCount] and E.AreaBeasts(goalStep[goalCount], goalIndex[goalCount])
	if beasts then
		local before = #goalNames[goalCount]
		local Nd = ns.Nodes
		for i = 1, #beasts do
			local id = beasts[i]
			addName((N and N.Npc(id)) or (Nd and Nd.KindName and Nd.KindName(-id)), id)
		end
		if #goalNames[goalCount] > before then return end
	end
	-- Spots holding other mobs than the point (`fromNpcsAt`: Centaur Bounty's
	-- run through every centaur tribe's camps, #1616): the spot the arrow
	-- takes names its own mobs, which stand alone; the point's and the item's
	-- droppers are other camps' mobs.
	local here = type(src) == "table" and spotSources(rg)
	if here then
		local before = #goalNames[goalCount]
		for i = 1, #here do addSource(src[here[i]], rg) end
		if #goalNames[goalCount] > before then return end
	end
	for i = 1, type(src) == "table" and #src or 0 do addSource(src[i], rg) end
	if qdb and not (type(way) == "table" and way.skill) then
		-- With no sources of its own, the droppers near the player first
		-- (TL.nearOrder); a goal with them keeps their order (#1616).
		if gv.quest and rg.oi and qdb.GetObjectiveMobs then
			local mobs, meta = qdb.GetObjectiveMobs(gv.quest, rg.oi)
			addDroppers(mobs, rg, meta, not src and TL.nearOrder(qdb, tonumber(gv.quest) and tonumber(rg.oi) and gv.quest * 100 + rg.oi, mobs, meta))
		elseif (gv.item or rg.item) and qdb.GetItemDroppers then
			local item = gv.item or rg.item
			local d = qdb.GetItemDroppers(item)
			addDroppers(d, rg, nil, not src and TL.nearOrder(qdb, tonumber(item) and -item, d))
		end
	end
end

local function loadedQuestDB()
	local QDB = ns.QuestDB
	return QDB and QDB.IsLoaded and QDB.IsLoaded() and QDB or nil
end

-- The goals from `from` on into out (with their verbs, ids, marks and
-- sides, by index): one name from each in order, then the next from each,
-- up to nameCap in all, never a name in seen. of: each name's goal, by index.
local function interleave(from, out, verbs, ids, marks, sides, seen, of, pinned)
	-- Mobs crediting 2+ open goals come first, in goal order (#5948); NPC goals keep the arrow's order,
	-- and an explicitly promoted arrowFirst / aimed goal keeps the lead slot before later-goal promotion.
	if TL.keep and from <= goalCount then
		if pinned and #out < TL.cap then
			local list, verb = goalNames[from], goalVerb[from]
			local pick
			if verb == "kill" or verb == "collect" then
				for p = goalPos[from], #list do
					local name = list[p]
					local info = not seen[name] and TL.info[name]
					if info and (info.multi or 1) >= 2 then pick = p break end
				end
			end
			if not pick then
				local p = goalPos[from]
				while list[p] and seen[list[p]] do p = p + 1 end
				if list[p] then pick = p end
				goalPos[from] = p
			end
			if pick then
				local name = list[pick]
				seen[name] = true
				local k = #out + 1
				out[k], verbs[k], ids[k], marks[k] = name, verb, goalIds[from][pick] or nil, goalMarks[from][pick]
				sides[k] = TL.goalSides[from][pick] or nil
				if of then of[k] = from end
				if pick == goalPos[from] then goalPos[from] = pick + 1 end
			end
		end
		for i = from, goalCount do
			local verb = goalVerb[i]
			if verb == "kill" or verb == "collect" then
				local list = goalNames[i]
				for p = goalPos[i], #list do
					local name = list[p]
					if not seen[name] and #out < TL.cap then
						local info = TL.info[name]
						if info and (info.multi or 1) >= 2 then
							seen[name] = true
							local k = #out + 1
							out[k], verbs[k], ids[k], marks[k] = name, verb, goalIds[i][p] or nil, goalMarks[i][p]
							sides[k] = TL.goalSides[i][p] or nil
							if of then of[k] = i end
						end
					end
				end
			end
		end
	end
	local more = true
	while more and #out < TL.cap do
		more = false
		for i = from, goalCount do
			local list, p = goalNames[i], goalPos[i]
			while list[p] and seen[list[p]] do p = p + 1 end
			if list[p] and #out < TL.cap then
				seen[list[p]] = true
				local k = #out + 1
				out[k], verbs[k], ids[k], marks[k] = list[p], goalVerb[i], goalIds[i][p] or nil, goalMarks[i][p]
				sides[k] = TL.goalSides[i][p] or nil
				if of then of[k] = i end
				p = p + 1
				more = true
			end
			goalPos[i] = p
		end
	end
end

-- The open kill and collect rows While you're here shows now
-- (Engine.GetWhileHereList: nearest first, none while the rows are hidden),
-- each a goal after the ones started, with its raw goal (Engine.AlongGoal).
-- skip: a row already started (hereAimed's).
local function addHereGoals(qdb, skip)
	local E = ns.Engine
	if not (E and E.GetWhileHereList and E.AlongGoal) then return end
	for _, v in ipairs(E.GetWhileHereList()) do
		if v ~= skip and (v.t == "kill" or v.t == "collect") and QoL.Open(v) then
			newGoal(v.t, v.step, v.index)
			addGoalNames(v, E.AlongGoal(v.step, v.index) or v, qdb)
		end
	end
end

-- The open kill, collect or NPC row of While you're here the arrow points at
-- (the player clicked it: Engine.AimWhileHere), or nil.
local function hereAimed()
	local E = ns.Engine
	if not (E and E.GetWhileHereList and E.GetWaypoint) then return nil end
	local wp = E.GetWaypoint()
	if type(wp) ~= "table" or wp.goalIndex == nil then return nil end
	for _, v in ipairs(E.GetWhileHereList()) do
		if v.step == wp.stepIndex and v.index == wp.goalIndex then
			return (v.t == "kill" or v.t == "collect" or NPC_VERBS[v.t]) and QoL.Open(v) and v or nil
		end
	end
	return nil
end

-- The places of the step's open NPC goals (talk, accept, turn in...) as
-- world points (reused): npcSpots fills them, npcsFar reads them (#1623).
local npcPts, npcPtN = {}, 0
local function npcSpots(goals, raws, own)
	npcPtN = 0
	local C = ns.Compat
	for g = 1, own do
		local gv = goals[g]
		local rg = raws and raws[g] or gv
		if QoL.Open(gv) and NPC_VERBS[gv.t] then
			local p = gv.map and gv or rg
			local c, wx, wy = C.MapToWorld(p.map, p.x, p.y, p.f)
			if c then
				npcPtN = npcPtN + 1
				local pt = npcPts[npcPtN] or {}
				npcPts[npcPtN] = pt
				pt[1], pt[2], pt[3] = c, wx, wy
			end
		end
	end
end

-- Whether the player stands farther than the While you're here radius
-- (behavior.whileHereRadius) from every place npcSpots found: false with
-- none, or while the player's place is unknown.
local function npcsFar()
	if npcPtN == 0 then return false end
	local pc, px, py = ns.Compat.GetPlayerWorldPosition()
	if not pc then return false end
	local r = tonumber(ns.Get("behavior.whileHereRadius")) or 180
	for i = 1, npcPtN do
		local pt = npcPts[i]
		if pt[1] == pc and (pt[2] - px) ^ 2 + (pt[3] - py) ^ 2 <= r * r then return false end
	end
	return true
end

-- Set by the target button's and the step key's names while a step's NPCs
-- and the While you're here rows' mobs share them: npcsFar() as they were
-- ordered by, so a walk across the radius re-orders them (Buttons' refresh
-- watches it); nil when no such list is up.
local farWatch = nil

-- Reverses entries i..j of each list in place (nil entries included).
local function reverse(i, j, ...)
	for l = 1, select("#", ...) do
		local t = select(l, ...)
		local a, b = i, j
		while a < b do
			t[a], t[b] = t[b], t[a]
			a, b = a + 1, b - 1
		end
	end
end

-- Entries first..k of each list move behind entries k+1..n, each part
-- in its own order.
local function moveBehind(first, k, n, ...)
	if first > k or k >= n then return end
	reverse(first, k, ...)
	reverse(k + 1, n, ...)
	reverse(first, n, ...)
end

-- What the list shows beside name (the last TargetNames call with info), or nil.
function Buttons.TargetInfo(name)
	return TL.info[name]
end

-- TL.more[k], TL.moreMark[k]: the names of name k's goal that took no place
-- among the names (the list was full), with their marks (reused lists, one
-- per name; TL.goalOf: each name's goal, by index). A target list row stands
-- for its goal and tries them after its own name: Ferocious Grizzled Bears
-- and Old Vicejaw drop the Grizzled Bear Hearts too, and with the rows taken
-- by other goals the Giant Grizzled Bear's row was the only way to them
-- (#4126). A name two goals leave over rides with the first. None has a side:
-- only a kill goal's first name, its own NPC, carries one (addGoalNames), and
-- a goal's left-over names come after the one placed.
TL.goalOf, TL.more, TL.moreMark = {}, {}, {}
TL.all, TL.allRaw, TL.toTake, TL.sigParts, TL.sigInfo, TL.stepSideParts = {}, {}, {}, {}, {}, {}
TL.macroOrder, TL.macroLines, TL.EMPTY = {}, {}, {}
TL.macroPool, TL.macroPoolSeen = {}, {}
TL.macroPrefix, TL.macroCmds, TL.macroTargets = {}, {}, {}
-- Length-preserving 2-byte UTF-8 case fold (Latin-1, Latin-A, Cyrillic) so
-- byte offsets and codepoint boundaries match between original and folded names.
TL.utf8Lower = {}
do
	local t = TL.utf8Lower
	for b = 0x80, 0x96 do t["\195" .. string.char(b)] = "\195" .. string.char(b + 0x20) end
	for b = 0x98, 0x9E do t["\195" .. string.char(b)] = "\195" .. string.char(b + 0x20) end
	t["\197\146"], t["\197\184"] = "\197\147", "\195\191"
	t["\197\160"], t["\197\189"] = "\197\161", "\197\190"
	for b = 0x90, 0x9F do t["\208" .. string.char(b)] = "\208" .. string.char(b + 0x20) end
	for b = 0xA0, 0xAF do t["\208" .. string.char(b)] = "\209" .. string.char(b - 0x20) end
	t["\208\129"] = "\209\145"
end
function TL.lowerUtf8(s)
	s = string.lower(s)
	if s:find("[\128-\255]") then s = s:gsub("[\195\197\208][\128-\191]", TL.utf8Lower) end
	return s
end
function TL.utf8Next(s, i)
	local b = string.byte(s, i)
	if not b then return #s + 1 end
	if b < 0xC0 then return i + 1 end
	if b < 0xE0 then return math.min(i + 2, #s + 1) end
	if b < 0xF0 then return math.min(i + 3, #s + 1) end
	return math.min(i + 4, #s + 1)
end
function TL.addPoolName(name, pool, seen)
	if type(name) ~= "string" or name == "" then return end
	local folded = TL.lowerUtf8(name)
	if not seen[folded] then
		seen[folded] = true
		pool[#pool + 1] = folded
	end
end
function TL.collectMacroPool(order)
	local pool, seen = wipe(TL.macroPool), wipe(TL.macroPoolSeen)
	for i = 1, #order do TL.addPoolName(order[i], pool, seen) end
	local C, Codex = ns.Compat, ns.Codex
	if Codex and Codex.IsLoaded and Codex.IsLoaded() and Codex.ZoneNpcNames then
		local rawMap = C_Map and C_Map.GetBestMapForUnit and C and C.Readable(C_Map.GetBestMapForUnit("player"))
		local mapID = (rawMap and C.GetUnitZone and C.Readable(C.GetUnitZone("player")))
			or rawMap
			or (C and C.GetPlayerMapPosition and (C.GetPlayerMapPosition()))
		if mapID then
			local zoneNames = Codex.ZoneNpcNames(mapID)
			for i = 1, zoneNames and #zoneNames or 0 do TL.addPoolName(zoneNames[i], pool, seen) end
		end
	end
	if UnitName and C and C.Readable then
		local NP = C_NamePlate
		local plates = NP and NP.GetNamePlates and NP.GetNamePlates()
		if plates then
			for i = 1, #plates do
				local unit = plates[i].namePlateUnitToken or (plates[i].UnitFrame and plates[i].UnitFrame.unit)
				if type(unit) == "string" then TL.addPoolName(C.Readable(UnitName(unit)), pool, seen) end
			end
		elseif UnitExists then
			for i = 1, 40 do
				local unit = "nameplate" .. i
				if C.Readable(UnitExists(unit)) then TL.addPoolName(C.Readable(UnitName(unit)), pool, seen) end
			end
		end
	end
	return pool
end
-- Shortest UTF-8 prefix (>= 4 codepoints, no trailing space) of name that does
-- not case-insensitively prefix-match any other name in pool; nil when name is
-- itself a prefix of another known NPC (keep /targetexact for it).
function TL.uniquePrefix(name, folded, pool)
	local len, needChars = #folded, 4
	for p = 1, #pool do
		local other = pool[p]
		if other ~= folded then
			if #other >= len and other:sub(1, len) == folded then return nil end
			local i, chars, maxI = 1, 0, math.min(len, #other)
			while i <= maxI do
				local ni, no = TL.utf8Next(folded, i), TL.utf8Next(other, i)
				if ni ~= no or folded:sub(i, ni - 1) ~= other:sub(i, no - 1) then break end
				chars = chars + 1
				i = ni
			end
			if chars + 1 > needChars then needChars = chars + 1 end
		end
	end
	local pos, count = 1, 0
	while pos <= #name and count < needChars do
		pos = TL.utf8Next(name, pos)
		count = count + 1
	end
	-- WoW strips trailing spaces from /tar lines; extend past any trailing space.
	while pos <= #name and name:sub(pos - 1, pos - 1):match("%s") do
		pos = TL.utf8Next(name, pos)
	end
	local prefix = name:sub(1, pos - 1)
	if prefix:match("%s$") then return nil end
	return prefix
end
function TL.buildMacro(order, count, leadingKills, keep, word, tail, cmds, targets)
	local lines = wipe(TL.macroLines)
	if not keep then lines[1] = "/cleartarget [nocombat][dead]" end
	for k = 1, count do
		local condition = k == 1 and "" or k <= leadingKills and "[dead][noharm] " or "[noexists] "
		local cmd = cmds and cmds[k] or "/targetexact "
		local name = targets and targets[k] or order[k]
		lines[#lines + 1] = cmd .. condition .. name
		if k <= leadingKills then
			if k == 1 then lines[#lines + 1] = cmd .. "[noharm] " .. name end
			if k == count or k == leadingKills then lines[#lines + 1] = "/cleartarget [dead][noharm]" end
		else
			lines[#lines + 1] = "/cleartarget [dead]"
		end
	end
	return concat(lines, "\n") .. word .. tail
end
-- Adaptive /tar prefix fallback when plain /targetexact drops names past
-- MACRO_LIMIT (#6047): uses minimal unique UTF-8 prefixes against zone NPCs,
-- visible nameplates and the target list, promotes leading entries back to
-- /targetexact while byte budget allows, and keeps plain /targetexact unless
-- strictly more names fit.
function TL.adaptiveMacro(order, exactText, exactCount, exactKills, origKills, keep, tail)
	local pool = TL.collectMacroPool(order)
	local prefixes, cmds, targets = wipe(TL.macroPrefix), wipe(TL.macroCmds), wipe(TL.macroTargets)
	for k = 1, #order do
		local name = order[k]
		local prefix = TL.uniquePrefix(name, TL.lowerUtf8(name), pool)
		prefixes[k] = prefix or false
		if prefix then
			cmds[k], targets[k] = "/tar ", prefix
		else
			cmds[k], targets[k] = "/targetexact ", name
		end
	end
	local bestText, bestCount, bestKills = nil, exactCount, exactKills
	local function fitWith(lk)
		for c = #order, bestCount + 1, -1 do
			local cand = TL.buildMacro(order, c, lk, keep, "", tail, cmds, targets)
			if #cand <= MACRO_LIMIT then
				bestText, bestCount, bestKills = cand, c, lk
				return
			end
		end
	end
	if exactKills > 0 then
		fitWith(origKills)
	else
		if origKills > 0 then fitWith(origKills) end
		fitWith(0)
	end
	if not bestText then return exactText end
	-- Promote leading entries back to /targetexact while byte budget allows.
	for k = 1, bestCount do
		if cmds[k] == "/tar " then
			cmds[k], targets[k] = "/targetexact ", order[k]
			local promoted = TL.buildMacro(order, bestCount, bestKills, keep, "", tail, cmds, targets)
			if #promoted <= MACRO_LIMIT then
				bestText = promoted
			else
				cmds[k], targets[k] = "/tar ", prefixes[k]
			end
		end
	end
	return bestText
end
TL.rowFriendlyFirst = function(k) return "mob", k == 1 and nil or "kill" end
function TL.extras(n)
	local more, marks, of = TL.more, TL.moreMark, TL.goalOf
	for k = 1, n do
		more[k] = wipe(more[k] or {})
		marks[k] = wipe(marks[k] or {})
	end
	for i = 1, goalCount do
		local list = goalNames[i]
		for p = goalPos[i], #list do
			local name = list[p]
			if not nameSeen[name] then
				nameSeen[name] = true
				for k = 1, n do
					if of[k] == i then
						more[k][#more[k] + 1] = name
						marks[k][#marks[k] + 1] = goalMarks[i][p]
					end
				end
			end
		end
	end
end

-- TL.group[k]: the word name k's row stands for with the rest of its goal,
-- or false. A goal with more kinds than the list has rows (eleven creatures
-- drop Bloodscalp Ears, #4842) leaves the rest to ride on its rows (#4126),
-- but a macro holds only two or three names after the row's own, and the
-- swap to one that came close waits out the fight. When the goal's last row
-- and every name it leaves over start with one word ("Bloodscalp "), that
-- row targets by the word instead: the client's /target takes a name by its
-- start, so one line reaches every kind of them, in a fight too. Its goal's
-- other rows then try only their own names. Goals whose leftovers share no
-- word spread them over their rows (TL.spread). Only for the target list's
-- own call (TL.keep): the target button and the step key get their names as
-- before, TL.group all false. TL.groupWord: that word, or nil.
TL.group, TL.groupDone = {}, {}
function TL.groupWord(name, more)
	local word = name:match("^(%S+) ")
	if not (word and #word >= 3 and Buttons.MacroSafeName(word)) then return nil end
	local lead = word .. " "
	for i = 1, #more do
		if more[i]:sub(1, #lead) ~= lead then return nil end
	end
	return word
end
function TL.groups(list, n)
	local more, marks, of, group, done = TL.more, TL.moreMark, TL.goalOf, TL.group, wipe(TL.groupDone)
	for k = 1, n do group[k] = false end
	if not TL.keep then return end
	for k = n, 1, -1 do
		local g = of[k]
		if g and not done[g] then
			done[g] = true
			local word = #more[k] > 0 and TL.groupWord(list[k], more[k])
			if word then
				group[k] = word
				for j = 1, k - 1 do
					if of[j] == g then
						wipe(more[j])
						wipe(marks[j])
					end
				end
			elseif #more[k] > 0 then
				TL.spread(g, k)
			end
		end
	end
end

-- The leftovers of goal g (every one of its rows holds them all, TL.extras)
-- one row each, in turn from its first row to its last (k): a macro holds
-- only two or three names after the row's own, so with every row trying the
-- same ones first, the kinds past them were out of reach in a fight (#5305:
-- more kinds than rows and no shared first word). Spread, five rows reach
-- about ten of them, and a close one shows on its own row only.
TL.spreadNames, TL.spreadMarks, TL.spreadRows = {}, {}, {}
function TL.spread(g, k)
	local more, marks, of, rows = TL.more, TL.moreMark, TL.goalOf, wipe(TL.spreadRows)
	for j = 1, k do
		if of[j] == g then rows[#rows + 1] = j end
	end
	local m = #rows
	if m < 2 then return end
	local names, flags = wipe(TL.spreadNames), wipe(TL.spreadMarks)
	for p = 1, #more[k] do names[p], flags[p] = more[k][p], marks[k][p] end
	for r = 1, m do
		wipe(more[rows[r]])
		wipe(marks[rows[r]])
	end
	for p = 1, #names do
		local j = rows[(p - 1) % m + 1]
		local at = #more[j] + 1
		more[j][at], marks[j][at] = names[p], flags[p]
	end
end

-- On the way to an NPC the player picked (Nav.Trip's npc: a nearby service
-- such as Repair, a trainer), that NPC first among the names, as an NPC
-- goal's (#4872): the arrow leads there, so the target button and the list
-- name it. A name already there moves to the front; a new one takes the
-- last place when the names are full.
function TL.tripFirst()
	local Nav = ns.Nav
	local trip = Nav and Nav.Trip and Nav.Trip()
	local who = trip and trip.npc
	-- In the client's language by its id where Polestar.Names has it (a
	-- nearby service's name is the Codex's).
	local N = ns.Names
	local name = who and ((who.id and N and N.Npc and N.Npc(who.id)) or who.name)
	if not Buttons.MacroSafeName(name) then return end
	local n, at = #names, nil
	for k = 1, n do
		if names[k] == name then at = k end
	end
	if not at then
		at = math.min(n + 1, TL.cap)
		names[at], nameVerb[at], nameNpc[at], nameSpecial[at] = name, "talk", who.id, false
		-- No goal of its own: no names left over for its row.
		TL.more[at] = wipe(TL.more[at] or {})
		TL.moreMark[at] = wipe(TL.moreMark[at] or {})
		if TL.keep and not TL.info[name] then TL.info[name] = { npc = who.id } end
		TL.group[at] = false
	end
	-- TL.group too: TL.groups ran on the names in their old order.
	for _, list in ipairs({ names, nameVerb, nameNpc, nameSpecial, TL.more, TL.moreMark, TL.group }) do
		local v = list[at]
		for k = at, 2, -1 do list[k] = list[k - 1] end
		list[1] = v
	end
end

-- Names for the target button (reused lists): one from each open goal in
-- guide order, the arrow's goal first, then the next from each, up to cap
-- (default MAX_NAMES; the target list asks for qol.targetRows, at most
-- TL.MAX), so a goal with many mobs (five creatures drop the Nightsaber
-- Fang) cannot crowd out the goals after it. view, raw: QoL.CurrentStep()'s,
-- when the caller has them. npcs: on a step with no mob of its own to name
-- (the Along the way goals' do not count, #4884), the step's own NPC goals'
-- NPCs (the target button; the step key and its loot check want mobs only),
-- then the Along the way goals' mobs; and in front of all of them, the NPC
-- of a trip the player picked (TL.tripFirst, #4872). here: after the
-- step's own mobs (or with none), the mobs of the While you're here rows the same way, nearest
-- row first (the arrow's row first). After the step's NPCs too, while the
-- player is within the While you're here radius of one of them; farther
-- from all of them, the Along the way and the rows' mobs come first and the
-- NPCs after (#1441, #1623). A row the
-- arrow points at (the player clicked it) comes before the step's own goals:
-- the player chose to go and do it (#2011). A clicked row with an NPC (a
-- pick-up, a hand-in) names that NPC first, with the remaining names in
-- the usual radius order. -> names,
-- verbs, npc ids (nil: not known), marks (true: elite, rare or boss by the
-- guide's data), more (the names of each one's goal that took no place,
-- TL.extras; in the target list's own call, on a group row's goal only that
-- row keeps them, TL.groups), sides (a kill's NPC's `npcFaction`, nil:
-- none), all by index. info: the target list's own call (the refresh); only
-- it sets what Buttons.TargetInfo has for each name, so the step key's and
-- the interact stage's calls leave the rows' records be.
function Buttons.TargetNames(view, raw, npcs, here, cap, info)
	TL.cap = math.max(1, math.min(TL.MAX, math.floor(tonumber(cap) or MAX_NAMES)))
	TL.keep = info and true or false
	wipe(names)
	wipe(nameVerb)
	wipe(nameNpc)
	wipe(nameSpecial)
	wipe(nameSeen)
	wipe(TL.nameSide)
	if TL.keep then wipe(TL.info) end
	goalCount = 0
	if not view then view, raw = QoL.CurrentStep() end
	if not view then
		TL.keep = false
		return names, nameVerb, nameNpc, nameSpecial, nil, TL.nameSide
	end
	local qdb = loadedQuestDB()
	local E = ns.Engine
	local stepIndex = view.index or (E and E.GetStepIndex and E.GetStepIndex())
	-- The step's goals, then the Along the way list's (along steps and
	-- pinned quests, #644: Engine.GetAlong), each with its raw goal.
	local goals, raws = view.goals or TL.EMPTY, raw
	local own = #goals
	if E and E.GetAlong and E.AlongGoal then
		local along = E.GetAlong()
		if #along > 0 then
			local all, allRaw = wipe(TL.all), wipe(TL.allRaw)
			local n = own
			for g = 1, own do all[g], allRaw[g] = goals[g], raw and raw[g] or goals[g] end
			for a = 1, #along do
				local ag = along[a].goals
				for j = 1, #ag do
					local gv = ag[j]
					n = n + 1
					all[n] = gv
					allRaw[n] = E.AlongGoal(gv.step, gv.index) or gv
				end
			end
			goals, raws = all, allRaw
		end
	end
	local named = false
	-- The While you're here row the player aimed the arrow at, first (#2011).
	local aimed = here and E and E.AlongGoal and hereAimed()
	local aimedNpc = aimed and NPC_VERBS[aimed.t]
	if aimed then
		local ra = E.AlongGoal(aimed.step, aimed.index) or aimed
		newGoal(aimed.t, aimed.step, aimed.index)
		if aimedNpc then
			local N, id = ns.Names, aimed.npc or ra.npc
			addName((id and N and N.Npc(id)) or aimed.npcName or ra.npcName, id)
		else
			addGoalNames(aimed, ra, qdb)
			named = #goalNames[goalCount] > 0
		end
	end
	-- The arrow on one of the step's own NPC goals (an accept, a hand-in, a
	-- talk) while the step has mobs too: that NPC's row comes first, before
	-- the mobs, as a clicked row's NPC does (#5511: Sentinel Tysha Moonblade
	-- 2 yd away, the rows only the Ameth'Aran mobs after her). It does not
	-- decide whether the step's other NPCs are named.
	local aimedStepNpc = false
	if npcs and not aimed then
		local wp = E and E.GetWaypoint and E.GetWaypoint()
		local g = type(wp) == "table" and wp.stepIndex == stepIndex and wp.goalIndex
		local gv = g and g <= own and goals[g]
		if gv and QoL.Open(gv) and NPC_VERBS[gv.t] then
			local rg = raws and raws[g] or gv
			newGoal(gv.t, stepIndex, g)
			local N, id = ns.Names, gv.npc or rg.npc
			addName((id and N and N.Npc(id)) or gv.npcName or rg.npcName, id)
			aimedStepNpc = true
		end
	end
	-- The step's own mobs. Only they (and the aimed row's) decide whether
	-- its NPCs are named: an Along the way kill or collect does not (#4884).
	-- Not the mobs of a quest whose accept in this step is still open: they
	-- give nothing yet, and the giver the arrow leads to is named instead
	-- (#5222: at Muigin, the button named the Bloodpetal mobs before Muigin
	-- and Larion was taken).
	local toTake
	for g = 1, own do
		local gv = goals[g]
		if gv.t == "accept" and gv.quest and QoL.Open(gv) then
			if not toTake then toTake = wipe(TL.toTake) end
			toTake[gv.quest] = true
		end
	end
	for g = 1, own do
		local gv = goals[g]
		local rg = raws and raws[g] or gv
		if QoL.Open(gv) and mobGoal(gv, rg) and not (toTake and gv.quest and toTake[gv.quest]) then
			newGoal(gv.t, stepIndex, g)
			addGoalNames(gv, rg, qdb)
			named = named or #goalNames[goalCount] > 0
		elseif npcs and QoL.Open(gv) and gv.t == "skill" and tonumber(rg.skillLine) == 393 then
			local wp = E and E.GetWaypoint and E.GetWaypoint()
			local area = wp and wp.stepIndex == stepIndex and wp.goalIndex == g and wp.areaCand
			local rank = ns.Compat.GetSkillRank and ns.Compat.GetSkillRank(393)
			local beasts = ns.NodeData and ns.NodeData.beasts or {}
			local list = {}
			for id, count in tostring(area and area.beasts or ""):gmatch("(%d+):(%d+)") do
				id, count = tonumber(id), tonumber(count)
				local b = beasts[id]
				local level = b and tonumber(b[2])
				local need = level and (level <= 10 and 1 or level <= 20 and (level - 10) * 10 or level * 5)
				if rank and need and rank >= need then list[#list + 1] = { id = id, count = count, name = b[1] } end
			end
			table.sort(list, function(a, b) return a.count > b.count or (a.count == b.count and a.id < b.id) end)
			newGoal("kill", stepIndex, g)
			for _, b in ipairs(list) do addName((ns.Names and ns.Names.Npc(b.id)) or b.name, b.id) end
			named = named or #goalNames[goalCount] > 0
		end
	end
	-- No mob to name: the NPCs of the step's own talk, accept, turn-in...
	-- goals, in the client's language by their ids where Polestar.Names has
	-- them.
	local npcNamed = false
	if npcs and not named then
		-- A clicked NPC row keeps its place in front.
		if aimedNpc then goalCount = 1 else goalCount, aimed = 0, nil end
		local N = ns.Names
		for g = 1, own do
			local gv = goals[g]
			local rg = raws and raws[g] or gv
			if QoL.Open(gv) and NPC_VERBS[gv.t] then
				newGoal(gv.t, stepIndex, g)
				local id = gv.npc or rg.npc
				addName((id and N and N.Npc(id)) or gv.npcName or rg.npcName, id)
				npcNamed = npcNamed or #goalNames[goalCount] > 0
			end
		end
	end
	-- The step's NPCs take their names before the Along the way goals'
	-- mobs, which share theirs the way the step's own mobs do.
	local first, npcEnd = 1, 0
	if npcNamed then
		arrowFirst(1)
		interleave(1, names, nameVerb, nameNpc, nameSpecial, TL.nameSide, nameSeen, TL.goalOf)
		first, npcEnd = goalCount + 1, #names
	end
	for g = own + 1, #goals do
		local gv = goals[g]
		local rg = raws and raws[g] or gv
		if QoL.Open(gv) and mobGoal(gv, rg) then
			newGoal(gv.t, gv.step, gv.index)
			addGoalNames(gv, rg, qdb)
		end
	end
	local pinned = arrowFirst(first) or (first == 1 and (aimed ~= nil or aimedStepNpc))
	interleave(first, names, nameVerb, nameNpc, nameSpecial, TL.nameSide, nameSeen, TL.goalOf, pinned)
	if here then
		first = goalCount + 1
		addHereGoals(qdb, aimed)
		interleave(first, names, nameVerb, nameNpc, nameSpecial, TL.nameSide, nameSeen, TL.goalOf, arrowFirst(first))
	end
	TL.extras(#names)
	-- The Along the way and While you're here mobs after the step's NPCs,
	-- or before them while the player is beyond the radius of all of them.
	if npcNamed and #names > npcEnd then
		npcSpots(goals, raws, own)
		farWatch = npcsFar()
		local firstStepNpc = aimedNpc and goalNames[1][1] and 2 or 1
		if farWatch then moveBehind(firstStepNpc, npcEnd, #names, names, nameVerb, nameNpc, nameSpecial, TL.more, TL.moreMark, TL.nameSide, TL.goalOf) end
	end
	TL.groups(names, #names)
	if npcs then TL.tripFirst() end
	TL.keep = false
	return names, nameVerb, nameNpc, nameSpecial, TL.more, TL.nameSide
end

-- Names for the General-tab PolestarTarget macro. Its five candidates are ordered
-- independently of the target button: all current-step names first, then
-- Along the way, then the visible While you're here rows. Within each group,
-- the arrow's goal leads and each goal gets one name before extra creatures.
-- This uses the same name resolution as TargetNames but does not change the
-- button's clicked-row, radius or NPC fallback rules.
function Buttons.AccountTargetNames(view, raw)
	TL.cap, TL.keep = MAX_NAMES, false
	wipe(names)
	wipe(nameVerb)
	wipe(nameNpc)
	wipe(nameSpecial)
	wipe(TL.nameSide)
	wipe(nameSeen)
	goalCount = 0
	if not view then view, raw = QoL.CurrentStep() end
	if not view then return names end
	local qdb, E = loadedQuestDB(), ns.Engine
	local stepIndex = view.index or (E and E.GetStepIndex and E.GetStepIndex())
	local goals, raws = view.goals or {}, raw
	local own = #goals
	if E and E.GetAlong and E.AlongGoal then
		local all, allRaw = {}, {}
		for g = 1, own do all[g], allRaw[g] = goals[g], raw and raw[g] or goals[g] end
		for _, s in ipairs(E.GetAlong()) do
			for _, gv in ipairs(s.goals) do
				all[#all + 1] = gv
				allRaw[#all] = E.AlongGoal(gv.step, gv.index) or gv
			end
		end
		goals, raws = all, allRaw
	end
	for g = 1, own do
		local gv, rg = goals[g], raws and raws[g] or goals[g]
		if QoL.Open(gv) and (mobGoal(gv, rg) or NPC_VERBS[gv.t]) then
			newGoal(gv.t, stepIndex, g)
			if NPC_VERBS[gv.t] then
				local N, id = ns.Names, gv.npc or rg.npc
				addName((id and N and N.Npc(id)) or gv.npcName or rg.npcName, id)
			else addGoalNames(gv, rg, qdb) end
		end
	end
	arrowFirst(1)
	interleave(1, names, nameVerb, nameNpc, nameSpecial, TL.nameSide, nameSeen)
	local first = goalCount + 1
	for g = own + 1, #goals do
		local gv, rg = goals[g], raws and raws[g] or goals[g]
		if QoL.Open(gv) and (mobGoal(gv, rg) or NPC_VERBS[gv.t]) then
			newGoal(gv.t, gv.step, gv.index)
			if NPC_VERBS[gv.t] then
				local N, id = ns.Names, gv.npc or rg.npc
				addName((id and N and N.Npc(id)) or gv.npcName or rg.npcName, id)
			else addGoalNames(gv, rg, qdb) end
		end
	end
	arrowFirst(first)
	interleave(first, names, nameVerb, nameNpc, nameSpecial, TL.nameSide, nameSeen)
	first = goalCount + 1
	if E and E.GetWhileHereList and E.AlongGoal then
		for _, gv in ipairs(E.GetWhileHereList()) do
			local rg = E.AlongGoal(gv.step, gv.index) or gv
			if QoL.Open(gv) and (mobGoal(gv, rg) or NPC_VERBS[gv.t]) then
				newGoal(gv.t, gv.step, gv.index)
				if NPC_VERBS[gv.t] then
					local N, id = ns.Names, gv.npc or rg.npc
					addName((id and N and N.Npc(id)) or gv.npcName or rg.npcName, id)
				else addGoalNames(gv, rg, qdb) end
			end
		end
	end
	arrowFirst(first)
	interleave(first, names, nameVerb, nameNpc, nameSpecial, TL.nameSide, nameSeen)
	return names
end

-- The mobs of the While you're here rows alone, the way TargetNames adds
-- them (own reused lists): for the step key (#1316).
local hereNames, hereVerb, hereNpc, hereSpecial, hereSeen = {}, {}, {}, {}, {}
function Buttons.HereNames()
	wipe(hereNames)
	wipe(hereVerb)
	wipe(hereNpc)
	wipe(hereSpecial)
	wipe(hereSeen)
	wipe(TL.hereSide)
	TL.keep, TL.cap = false, MAX_NAMES
	goalCount = 0
	addHereGoals(loadedQuestDB())
	arrowFirst(1)
	interleave(1, hereNames, hereVerb, hereNpc, hereSpecial, TL.hereSide, hereSeen)
	return hereNames, hereVerb, hereNpc, hereSpecial, TL.hereSide
end

-- NPCs: "exists" out of combat, not "help": a neutral NPC (Booty Bay,
-- Gadgetzan) is no unit you can assist, and /cleartarget then /targetexact
-- have made the target that NPC. In a fight the target is not cleared, so
-- only one you cannot attack is marked, never the mob you are fighting.
local MARK_UNIT = { mob = "[@target,harm,nodead]", npc = "[@target,exists,nodead,nocombat][@target,noharm,nodead]" }
local MARK_KEY = { mob = "qol.markMob", npc = "qol.markNpc" }
local MARK_DEFAULT = { mob = 8, npc = 1 }
local OTHER = { mob = "npc", npc = "mob" }
-- Presses with a cycling mark: one count for both kinds, so when both cycle
-- an NPC's icon is not the next mob's.
local presses = 0

-- A mark setting as an icon 1-8, "cycle", "none" (that kind is never
-- marked), or the kind's default.
local function markSetting(kind)
	local v = ns.Get(MARK_KEY[kind])
	if v == "cycle" or v == "none" then return v end
	v = tonumber(v)
	return v and v >= 1 and v <= 8 and v == math.floor(v) and v or MARK_DEFAULT[kind]
end

-- A client flag as true or false: false when the API is missing, nil when
-- the value is secret (Forever hides some in combat).
local function flag(fn, ...)
	if not fn then return false end
	local v = fn(...)
	if ns.Compat.IsSecret(v) then return nil end
	return v and true or false
end

-- Who may set an icon now. Alone, a party's leader, a raid's leader or
-- assistant: "set". Another party member: "free" -- anyone in a party can
-- set icons, so only a unit with none yet gets one and someone else's mark
-- is never replaced. A raid member without lead or assist: nil, no icon.
-- A secret value reads as the cautious answer.
function Buttons.MarkRight()
	local raid = flag(IsInRaid)
	local group = raid or flag(IsInGroup)
	if raid == false and group == false then return "set" end
	if flag(UnitIsGroupLeader, "player") then return "set" end
	if raid == false then return "free" end
	return flag(UnitIsGroupAssistant, "player") and "set" or nil
end

-- The client's target marker command for a /tm line: "/tm" when it is one of
-- the client's words (SLASH_TARGET_MARKER1-4) or none are defined, else the
-- longest. A Brazilian Portuguese client has no "/tm" (#4181: no skull, no
-- star): its words are "/ma", which is also its main assist, and
-- "/marcadordealvo". (A field, not a local: the file is at Lua's local limit.)
function Buttons.MarkCommand()
	local best
	for i = 1, 4 do
		local w = _G["SLASH_TARGET_MARKER" .. i]
		if type(w) == "string" and w:find("^/[^%s%c]+$") then
			if w == "/tm" then return w end
			if not best or #w > #best then best = w end
		end
	end
	return best or "/tm"
end

-- The /tm line for kind ("mob" or "npc"), nil while marking is off or not
-- allowed (Buttons.MarkRight). A fixed icon uses "!", so pressing again
-- never takes it off; "~" instead while only an unmarked unit may get one
-- (the client's /tm: "!n" skips a unit that has icon n, "~n" one that has
-- any). "cycle" puts the next icon on at each press, skipping the one the
-- other kind keeps, always with "~": a unit that already has an icon keeps
-- it. In combat the macro cannot change, so until the fight ends each press
-- puts on the same icon. unit: the line's conditions (MARK_UNIT[kind] for
-- Buttons.MarkLine).
local function markLine(kind, unit)
	if not kind or not QoL.On("markTarget") then return nil end
	local right = Buttons.MarkRight()
	if not right then return nil end
	local icon = markSetting(kind)
	if icon == "none" then return nil end
	if icon ~= "cycle" then return Buttons.MarkCommand() .. " " .. unit .. (right == "set" and " !" or " ~") .. icon end
	local other, icons = markSetting(OTHER[kind]), {}
	for i = 1, 8 do
		if i ~= other then icons[#icons + 1] = i end
	end
	return Buttons.MarkCommand() .. " " .. unit .. " ~" .. icons[presses % #icons + 1]
end
function Buttons.MarkLine(kind) return markLine(kind, MARK_UNIT[kind]) end

-- The /tm lines for a macro that may target either kind (a folded target
-- list holding a step's NPC and the While you're here mobs, #1623): the mob's
-- line, then the NPC's on a target that cannot be attacked alone. The two
-- never both match, so a hostile result gets the mob's icon and a friendly
-- one the NPC's; a neutral NPC, which can be attacked, gets the mob's. nil
-- while marking is off or not allowed; one kind's line alone while the other
-- is set to no icon.
function Buttons.MixedMarkLines()
	local mob, npc = Buttons.MarkLine("mob"), markLine("npc", "[@target,noharm,nodead]")
	if mob and npc then return mob .. "\n" .. npc end
	return mob or npc
end

-- After a press with kind's mark: true when the next press puts on a new icon.
local function nextMark(kind)
	if not kind or not QoL.On("markTarget") or markSetting(kind) ~= "cycle" or not Buttons.MarkRight() then return false end
	presses = presses + 1
	return true
end

-- The /ping line after a mob's /targetexact, so the group sees where it is
-- (behind rocks or a building): the client's own command word (SLASH_PING1;
-- a localized client has its own) on the target. With no target the client
-- sends nothing for "[@target]". nil on a client without the command. The
-- rare button and the rare card always follow their names with it; the
-- target button, its rows and the step key on a right click (Buttons.SetMacros),
-- and on the left click too with "Ping what they target" (Buttons.QuestPingLine).
function Buttons.PingLine()
	local cmd = SLASH_PING1
	if type(cmd) ~= "string" or not cmd:find("^/[^%s%c]+$") then return nil end
	return cmd .. " [@target]"
end

-- The left click's and the step key's ping on the target button, its rows and
-- the step key: only with "Ping what they target" (qol.pingTarget, off by
-- default), and never from a raid member without lead or assist
-- (Buttons.MarkRight nil: the raid's own callouts are theirs). The right
-- click always pings.
function Buttons.QuestPingLine()
	if not QoL.On("pingTarget") or not Buttons.MarkRight() then return nil end
	return Buttons.PingLine()
end

-- b's two macros as attributes: text for a left click (type, macrotext: also
-- what any button without a type2 would run) and pingText for a right click
-- (type2, macrotext2): the same names and mark with the ping line
-- (Buttons.PingLine) between them. Secure: callers run it out of combat
-- (QoL.Secure), and in a fight both stand as they were.
function Buttons.SetMacros(b, text, pingText)
	b:SetAttribute("type", text and "macro" or nil)
	b:SetAttribute("macrotext", text)
	b:SetAttribute("type2", pingText and "macro" or nil)
	b:SetAttribute("macrotext2", pingText)
end

-- The macro for names, tried from names[preferred] on in click order. Out of
-- combat (or when the target is dead) it starts from nothing
-- ("/cleartarget [nocombat][dead]"), so a target that is none of the names --
-- a mob clicked by hand, the quest giver just turned in to -- or a corpse from
-- the last kill cannot stop the chain, and a press that finds no name marks
-- nothing; in a fight that opening clear leaves a living target, since
-- clearing it would cut melee swings and Auto Shot. A plain /targetexact
-- takes the nearest match, corpse or not, so each line is followed by
-- "/cleartarget [dead]", and every later name is tried only while nothing is
-- targeted ("[noexists]"): the first living match is kept. A name that is not
-- MacroSafeName never becomes a line. ping: a /ping line (Buttons.PingLine)
-- after the names; mark: a /tm line (Buttons.MarkLine) for the end. keep: no
-- "/cleartarget [nocombat][dead]", for a press on a living unit of the
-- preferred name (Buttons.WireCycle): /targetexact then moves on to the next
-- unit of that name. goal is a verb string or a function returning the kind
-- and verb for a list index.
-- With a leading kill, retry its name on [noharm], try further leading kills
-- on [dead][noharm], then clear a dead or non-attackable target
-- ("/cleartarget [dead][noharm]"): in a fight too, so a press that finds no
-- quest mob clears a friendly target the player had (a party member); a
-- living hostile target stays (#4433). group: a word the names start with (a
-- target list row that stands for its goal's other names, TL.groups, #4842):
-- after the names, "/target [noexists] <word>" takes any unit whose name
-- starts with it (the client's /target matches a name by its start), with its
-- own corpse line.
-- Past MACRO_LIMIT, what goes first: the group word (a convenience), then
-- names from the end; the preferred name, its kill retry, the ping and the
-- mark stay. If plain /targetexact drops names, TL.adaptiveMacro tries
-- zone-disambiguated /tar prefixes and keeps that macro only when strictly
-- more names fit (#6047). If even the first name and its retry exceed the
-- limit, the list is fitted with the plain lookups.
function Buttons.TargetMacro(list, preferred, mark, ping, keep, goal, group)
	local n = #list
	if n == 0 then return nil end
	local order, leadingKills = wipe(TL.macroOrder), 0
	for k = 0, n - 1 do
		local i = (preferred - 1 + k) % n + 1
		if Buttons.MacroSafeName(list[i]) then
			if leadingKills == #order then
				local verb = goal
				if type(goal) == "function" then verb = select(2, goal(i)) end
				if verb == "kill" then leadingKills = leadingKills + 1 end
			end
			order[#order + 1] = list[i]
		end
	end
	local count = #order
	if count == 0 then return nil end
	local origKills = leadingKills
	local word = Buttons.MacroSafeName(group) and ("\n/target [noexists] " .. group .. "\n/cleartarget [dead]") or ""
	local tail = (ping and ("\n" .. ping) or "") .. (mark and ("\n" .. mark) or "")
	local text, heldCount
	repeat
		text = TL.buildMacro(order, count, leadingKills, keep, word, tail)
		heldCount = count
		if #text > MACRO_LIMIT and word ~= "" then
			-- Over the limit: the group word goes first, the names and the retry stay.
			word = ""
		else
			count = count - 1
			if #text > MACRO_LIMIT and count == 0 and leadingKills > 0 then
				count, leadingKills = #order, 0
			end
		end
	until #text <= MACRO_LIMIT or count == 0
	if #text <= MACRO_LIMIT and heldCount < #order then
		return TL.adaptiveMacro(order, text, heldCount, leadingKills, origKills, keep, tail)
	end
	return text
end

-- The number of names held, and whether the first kill has a retry.
function Buttons.MacroNameCount(text)
	local count = 0
	for line in text:gmatch("[^\n]+") do
		if line:sub(1, 13) == "/targetexact " or line:sub(1, 5) == "/tar " then
			count = count + 1
		end
	end
	local retry = text:find("\n/cleartarget [dead][noharm]", 1, true) ~= nil
	return count - (retry and 1 or 0), retry
end

-- The verb TargetMacro takes for a name of a goal of verb: nil for a kill
-- whose NPC is friendly to the character's side by its compiled
-- `npcFaction` (side: "AH", or the side's "A" or "H": Lazy Peon, Mountaineer
-- Dolf), so that name keeps the plain lookups; else verb. A kill with no side
-- (a hostile NPC, or a guide compiled without NPC data) or the other side's
-- keeps verb.
function Buttons.KillVerb(verb, side)
	if verb ~= "kill" or not side then return verb end
	if side == "AH" then return nil end
	local own = ns.Compat.GetPlayerFaction()
	if side == (own == "Alliance" and "A" or own == "Horde" and "H") then return nil end
	return verb
end

-- The target button's and the step key's macro (Buttons.TargetMacro) for list
-- from first, kindOf(i) giving name i's kind ("mob" or "npc") and verb, and the ping:
-- the mark of the first name's kind, or, when the names the macro holds are of
-- both kinds, both kinds' lines (Buttons.MixedMarkLines), so a fallback of the
-- other kind gets its own kind's icon, not the first name's (#2152). One block
-- of names, so a mixed list fits a macro as well as it did. keep: as
-- TargetMacro's. -> text, the first name's kind, mixed (true: both kinds'
-- lines).
function Buttons.MarkedMacro(list, first, kindOf, ping, keep)
	local kind = kindOf(first)
	local mark = Buttons.MarkLine(kind)
	local text = Buttons.TargetMacro(list, first, mark, ping, keep, kindOf)
	if not (text and (mark or Buttons.MixedMarkLines())) then return text, kind, false end
	local held, retry = Buttons.MacroNameCount(text)
	for k = 2, held do
		if kindOf((first - 2 + k) % #list + 1) ~= kind then
			local mixed = Buttons.TargetMacro(list, first, Buttons.MixedMarkLines(), ping, keep, kindOf)
			if retry and Buttons.MacroNameCount(mixed) < k then
				-- Fit the whole list with plain lookups and choose its marks again (#2152).
				local function kindOnly(i) return (kindOf(i)) end
				return Buttons.MarkedMacro(list, first, kindOnly, ping, keep)
			end
			return mixed, kind, true
		end
	end
	return text, kind, false
end

-- The rare alert card's Target button (Rares/Toast.lua): the one rare, the
-- ping, and the mob's mark while "Mark what they target" is on (and allowed:
-- Buttons.MarkRight). nil for a name that cannot be a macro line or does not
-- fit.
function Buttons.RareCardMacro(name)
	if not Buttons.MacroSafeName(name) then return nil end
	local text = Buttons.TargetMacro({ name }, 1, Buttons.MarkLine("mob"), Buttons.PingLine())
	if not text or #text > MACRO_LIMIT then return nil end
	return text
end

-- list, verbs, ids, marks, sides: the names and what Buttons.TargetNames
-- says of each (copies); namesSig: the names alone, for the chat note; info:
-- name -> the record Buttons.TargetInfo had for it; foldFirst: the name a
-- folded row's macro tries first (one that came close); rowsFolded: the fold
-- the rows last took (applyRows); more: by index, { name, mark } for each
-- name of its goal that took no row (Buttons.TargetNames' more); rowFirst:
-- by row, the one of those a row's macro tries first (one that came close);
-- group: by index, the word a row stands for its goal's other names by
-- (TL.group), or false.
local target = { list = {}, verbs = {}, ids = {}, marks = {}, sides = {}, sig = nil, namesSig = "", cycle = 1, info = {}, foldFirst = nil, more = {}, rowFirst = {}, group = {} }

-- The mark the target button's name i (default: the one the next
-- click tries first) takes: "npc" for an NPC goal's name, else "mob"; and
-- its verb for TargetMacro (Buttons.KillVerb).
local function targetKind(i)
	i = i or target.cycle
	local verb = target.verbs[i]
	return NPC_VERBS[verb] and "npc" or "mob", Buttons.KillVerb(verb, target.sides[i])
end

-- The single button that cycles (qol.targetSimple) instead of the list.
local function simple() return QoL.On("targetSimple") end

-- Docked, the goal the single target button takes next, for the guide
-- window's crosshair: its step index and the goal's index. nil otherwise
-- (beside the list the button takes the first name that is close, and the
-- rows show who).
function Buttons.AimedGoal()
	local b = Buttons.target
	if not (TL.DK.on and b and simple() and b:IsShown() and b.applied) then return nil end
	local info = target.info[b.applied]
	if not (info and info.step and info.goal) then return nil end
	return info.step, info.goal
end

-- A fallback can acquire a different kind from the preferred name. Match
-- against the macro's applied snapshot: desired names may change in combat
-- before its secure attributes can. A secret or unknown name keeps the
-- applied preferred kind's best-effort cycle behavior. (A field, not a
-- local: this file is at Lua's limit of 200 locals.)
function Buttons.AcquiredIndex(b)
	local name = ns.Compat.Readable(UnitName and UnitName("target"))
	if name then
		for i = 1, b.aList and #b.aList or 0 do
			if b.aList[i] == name then return i end
		end
	end
	return b.aCycle or 1
end

-- Repeated presses go from mob to mob (a player on Discord, 2026-11-17: the
-- first one was already tagged). /targetexact moves on to the next unit of a
-- name only while the target already has that name, and every macro opens
-- with "/cleartarget [nocombat][dead]", so out of combat each press took the
-- nearest one again. The index in list of the target's name while the target
-- is a living unit, else nil: a corpse, a unit of another name or no target
-- keeps the clear. (Fields, not locals: the file is at Lua's local limit.)
function Buttons.CycleIndex(list)
	if not (list and UnitExists and UnitExists("target")) or (UnitIsDead and UnitIsDead("target")) then return nil end
	local name = ns.Compat.Readable(UnitName and UnitName("target"))
	if not name then return nil end
	for i = 1, #list do
		if list[i] == name then return i end
	end
	return nil
end

-- The macros a button applied, for its presses (Buttons.WireCycle): text is
-- Buttons.MarkedMacro(list, ..., kindOf), or with a single name and kindOf
-- "kill", "mob" or "npc", TargetMacro's with that kind's mark; pingText: the
-- same with Buttons.PingLine() for its right click (nil or false: the button
-- has none, a right click runs nothing new). nil text: no macro. group: the
-- word its macro also targets by (TargetMacro's group), so a press that
-- moves on from one of list keeps it.
function Buttons.SetPress(b, list, kindOf, text, pingText, group)
	if not text then
		b.press = nil
		return
	end
	local p = b.press or {}
	p.list, p.kindOf, p.text, p.ping, p.group = list, kindOf, text, pingText or nil, group or nil
	b.press = p
end

-- The mark itself is the secure macro's own /tm line: no insecure code calls
-- SetRaidTarget. A press that finds none of its names in a fight keeps a
-- living hostile unit the player had (clearing it cuts melee swings and Auto
-- Shot) and the /tm line marks that unit (#2968, Emil: the skull on a Harvest
-- Sentry); it stays marked. A press whose names start with a kill clears a
-- friendly target the player had (TargetMacro's "/cleartarget [dead][noharm]"). Until 0.4.3.1 the PostClick hook put the old icon back with
-- SetRaidTarget, a protected function the game refused from addon code in
-- more cases than combat lockdown (#4201: every press in a fight; #4449: a
-- press that InCombatLockdown() let through, the reporter's mob already
-- fighting someone else), so no lockdown test can make the call safe and the
-- put-back is gone.

-- A press out of combat on a living unit of one of b.press's names leaves the
-- target and starts from its name (TargetMacro's keep), so the press takes
-- the next one of that name; the corpse lines, the other names, the ping and
-- the mark stay. PostClick puts the applied macros back. In a fight nothing
-- changes: macros cannot, and the opening clear is "[nocombat][dead]" (a
-- kill's "[dead][noharm]" clear still drops a friendly target the press did
-- not move on to). While a press is cycled, b.pressedKind and b.pressedMixed are
-- its macro's (the target list's rows mark by them).
-- attr: the left click's macro attribute ("macrotext", or "macrotext1" for a
-- left click only); a right click of a button whose press has a ping macro
-- (Buttons.SetPress) runs, and cycles, "macrotext2". Such a button's left
-- click keeps its ping with "Ping what they target" (Buttons.QuestPingLine).
function Buttons.WireCycle(b, attr)
	attr = attr or "macrotext"
	b:HookScript("PreClick", ns.Hook("click Buttons b PreClick", function(self, mouse)
		local p = self.press
		if not p or QoL.InLockdown() then return end
		local right = mouse == "RightButton"
		if right and not p.ping then return end
		local i = Buttons.CycleIndex(p.list)
		if not i then return end
		local text, kind, mixed
		local ping = (right and Buttons.PingLine()) or (not right and p.ping and Buttons.QuestPingLine()) or nil
		if type(p.kindOf) == "string" then
			kind, mixed = p.kindOf == "kill" and "mob" or p.kindOf, false
			text = Buttons.TargetMacro(p.list, i, Buttons.MarkLine(kind), ping, true, p.kindOf, p.group)
		else
			text, kind, mixed = Buttons.MarkedMacro(p.list, i, p.kindOf, ping, true)
		end
		if not text or #text > MACRO_LIMIT then return end
		self:SetAttribute(right and "macrotext2" or attr, text)
		self.pressed, self.pressedKind, self.pressedMixed = true, kind, mixed
	end))
	b:HookScript("PostClick", ns.Hook("click Buttons b PostClick", function(self)
		local p = self.press
		if not self.pressed or QoL.InLockdown() then return end
		self.pressed, self.pressedKind, self.pressedMixed = nil, nil, nil
		self:SetAttribute(attr, p and p.text)
		if p and p.ping then self:SetAttribute("macrotext2", p.ping) end
	end))
end

-- Names seen in the world (the target, the mouseover, a nameplate) as an
-- elite, rare or boss this session, and the faces of the names seen: one
-- texture per name on the target button, SetPortraitTexture'd once, laid
-- over the icon or a small icon while that name shows (at most
-- PORTRAIT_CAP; the oldest is drawn over for a new one).
local seenSpecial, portraits, portraitOrder = {}, {}, {}
local ELITE_CLASS = { elite = true, rareelite = true, rare = true, worldboss = true }

local function codexSpecial(id)
	local C = ns.Codex
	if not (id and C and C.IsLoaded and C.IsLoaded() and C.Npc) then return false end
	local n = C.Npc(id)
	return n ~= nil and (n.elite or n.rare or n.boss) and true or false
end

-- What the button shows for a name: glyph (Media/UI), colour token, and
-- whether its face may stand in for the glyph. An NPC goal's verb in
-- success (friendly); an elite, rare or boss (the guide's data, the Codex
-- when loaded, or seen so this session) the skull in quest gold, with its
-- face; any other mob its verb in danger (hostile).
function Buttons.TargetLook(verb, name, id, special)
	if NPC_VERBS[verb] then return VERB_ICON[verb], "success", true end
	if special or (name and seenSpecial[name]) or codexSpecial(id) then return "icon-elite", "quest", true end
	return VERB_ICON[verb] or "icon-kill", "danger", false
end

-- The face kept for name, or nil.
function Buttons.Portrait(name)
	return name and portraits[name] or nil
end

local function portraitFor(b, name)
	local tex = portraits[name]
	if tex then return tex end
	if #portraitOrder >= PORTRAIT_CAP then
		local old = table.remove(portraitOrder, 1)
		tex = portraits[old]
		portraits[old] = nil
	else
		tex = b:CreateTexture(nil, "ARTWORK", nil, 1)
	end
	tex:Hide()
	portraits[name] = tex
	portraitOrder[#portraitOrder + 1] = name
	return tex
end

-- Repaint the target button from what its macro does now (b.aList at
-- b.aCycle): plain textures and text, so at any time, in combat too.
-- Without qol.targetPlate: the crosshair and the name in textDim. The
-- settings preview's face (b.psLive unset) shows glyphs only: the faces
-- seen are the live button's textures.
function paintTarget(b)
	local list, cycle = b.aList, b.aCycle or 1
	local n = list and #list or 0
	local name = list and list[cycle]
	-- Beside the list the rows show the names, not the button.
	b.Label:SetText((simple() or not b.psLive) and name or "")
	if b.psLive then
		for _, tex in pairs(portraits) do tex:Hide() end
	end
	local shown = 0
	if not (name and QoL.On("targetPlate")) then
		b.Icon:SetTexture(media("qol-target"))
		color(b.Icon, "danger")
		b.Icon:Show()
		b.Badge:Hide()
		font(b.Label, "small")
		color(b.Label, "textDim")
		outlineLabel(b, false)
	else
		local glyph, tone, face = Buttons.TargetLook(b.aVerbs[cycle], name, b.aIds[cycle], b.aMarks[cycle])
		local tex = face and b.psLive and portraits[name]
		if tex then
			tex:ClearAllPoints()
			tex:SetAllPoints(b.Icon)
			tex:Show()
			b.Icon:Hide()
			b.Badge:SetTexture(media(glyph))
			color(b.Badge, tone)
			b.Badge:Show()
		else
			b.Icon:SetTexture(media(glyph))
			color(b.Icon, tone)
			b.Icon:Show()
			b.Badge:Hide()
		end
		-- On the game world: the label size, outlined like the transparent window.
		font(b.Label, "label")
		color(b.Label, tone)
		outlineLabel(b, true)
		for k = 1, math.min(n - 1, #b.Minis) do
			local j = (cycle - 1 + k) % n + 1
			local m = b.Minis[k]
			local g2, t2, face2 = Buttons.TargetLook(b.aVerbs[j], list[j], b.aIds[j], b.aMarks[j])
			local tex2 = face2 and b.psLive and portraits[list[j]]
			m:SetTexture(media(g2))
			color(m, t2)
			if tex2 then
				tex2:ClearAllPoints()
				tex2:SetAllPoints(m)
				tex2:Show()
				m:Hide()
			else
				m:Show()
			end
			shown = k
		end
	end
	for k = shown + 1, #b.Minis do b.Minis[k]:Hide() end
	b.miniCount = shown
	placeLabel(b)
end

-- Docked: the row's one line of names between its two ends (TL.DK.x0..DK.x1,
-- holder units; one line, cut with "..."): the rare's while one is up, else
-- the single target button's, its next names' icons under it; the bag's
-- "press again" (or "press to equip") right-aligned against the right end,
-- the names giving way while it shows. The quest item and Hearthstone have
-- no name. -> true while docked (the name is placed); undocked, a name the
-- row had goes back to the button's own and false.
function TL.DK.label(b)
	local l, kind = b.Label, b.psKind
	if not TL.DK.on then
		if b.psDockLabel then
			l:SetWidth(0)
			l:SetJustifyH(b.psDockLabel)
			l:SetWordWrap(true)
			l:Show()
			b.psDockLabel = nil
			if b.psDockHidden then
				b.psDockHidden = nil
				paintTarget(b)
			end
		end
		return false
	end
	if not b.psDockLabel then b.psDockLabel = l:GetJustifyH() or "CENTER" end
	local bagB, rareB = Buttons.bag, Buttons.rare
	local bagText = bagB and bagB:IsShown() and (bagB.Label:GetText() or "") ~= "" or false
	local rareUp = rareB and rareB:IsShown() or false
	local show = false
	if kind == "bag" then
		show = bagText
	elseif kind == "rare" then
		show = rareUp and not bagText
	elseif kind == "target" then
		show = not rareUp and not bagText
	end
	local row = TL.DK.rowSize()
	l:ClearAllPoints()
	l:SetWordWrap(false)
	l:SetWidth(math.max(1, TL.DK.x1 - TL.DK.x0))
	if kind == "bag" then
		l:SetJustifyH("RIGHT")
		l:SetPoint("RIGHT", holder, "BOTTOMLEFT", TL.DK.x1, row / 2)
	else
		-- The target's next names' icons on a second line: the name moves up
		-- half of them, as beside a floating button.
		local lift = (kind == "target" and (b.miniCount or 0) > 0) and math.floor(num("buttons.miniSize", 8, 32, MINI) / 2) or 0
		l:SetJustifyH("LEFT")
		l:SetPoint("LEFT", holder, "BOTTOMLEFT", TL.DK.x0, row / 2 + lift)
	end
	l:SetShown(show)
	if kind ~= "target" then return true end
	local minis = b.Minis
	for k = 1, #minis do
		local m = minis[k]
		m:ClearAllPoints()
		if k == 1 then m:SetPoint("TOPLEFT", l, "BOTTOMLEFT", 0, -3) else m:SetPoint("LEFT", minis[k - 1], "RIGHT", MINI_GAP, 0) end
	end
	if not show then
		-- The next names' icons and their faces go with the name; the button's
		-- own face stays.
		for k = 1, #minis do minis[k]:Hide() end
		for n, tex in pairs(portraits) do
			if n ~= b.applied then tex:Hide() end
		end
		b.psDockHidden = true
	elseif b.psDockHidden then
		b.psDockHidden = nil
		paintTarget(b)
	end
	return true
end


-- applyTarget: the target button and the list (secure: it runs through
-- QoL.Secure), defined with the rows.
local applyTarget

-- The target list's rows and mark, in a block of their own: this file is at
-- Lua's limit of 200 locals. What the rest of the file uses of them is on TL.
do
	-- The list folded to one row (the Polestar mark's left-click), per character.
	local function folded() return QoL.State().targetFolded and true or false end
	TL.drops = QoL.QuestDrops

	-- Defined with the rows below; the faces repaint a folded row's text.
	local paintText, paintCounts

	---------------------------------------------------------------------------
	-- Target list: a row per name beside the target button
	---------------------------------------------------------------------------

	-- The row's second line: the item the mob drops for the step; withChance
	-- (the row's tooltip) adds its drop chance when the data has one.
	local function rowNote(info, withChance)
		if not info then return nil end
		local multi = info.multi or 1
		local label = info.items and table.concat(info.items, " + ") or info.item
		if not label then
			if multi < 2 then return nil end
			return string.format(L["×%d objectives"], multi)
		end
		if multi >= 2 then
			label = L["%s · %s"]:format("×" .. multi, label)
		end
		local c = withChance and info.chance
		if type(c) ~= "number" or c <= 0 or (info.items and #info.items > 1) then return label end
		local pct = c >= 10 and string.format("%d%%", math.floor(c + 0.5)) or (string.format("%.1f", c):gsub("%.0$", "") .. "%")
		return L["%s · %s"]:format(label, pct)
	end

	-- A row's colours: its name in its kind's colour as the simple button's
	-- plate has it (Buttons.TargetLook: success for an NPC, quest gold for an
	-- elite, rare or boss, danger for a mob; r.looks, set with the macro, read
	-- each paint so a mob seen to be elite turns gold at once); the
	-- crosshair green while one is close (r.closeUnit; a preview's r.psNear),
	-- else danger for a mob and textDim for an NPC, who is not hostile; the
	-- count in success once complete.
	local function paintTones(r)
		local look = r.looks and r.applied and r.looks[r.applied]
		local tone = look and select(2, Buttons.TargetLook(look[1], r.applied, look[2], look[3])) or "danger"
		color(r.Name, tone)
		color(r.Note, "textDim")
		if r.Drop then color(r.Drop, r.psDropTone or "textDim") end
		color(r.Mark, (r.closeUnit or r.psNear) and "success" or (tone == "success" and "textDim" or "danger"))
		local p = r.info and r.info.progress
		local cur, max = p and tonumber(p.cur), p and tonumber(p.max)
		local done = cur and max and max > 0 and cur >= max or false
		color(r.Count, done and "success" or "text")
		-- A tile: a bar in its kind's colour (green while close, grey once
		-- done), its count white on the badge, a finished one's face (and
		-- model) and crosshair greyed; while close and not finished, its name
		-- beside or under it (TL.layout places it): a finished one needs
		-- no finding.
		local tile = r.psStyle and r.psStyle.tile or false
		local near = (r.closeUnit or r.psNear) and true or false
		r.Bar:SetShown(tile)
		r.Badge:SetShown(tile and (r.Count:GetText() or "") ~= "")
		if tile then
			color(r.Bar, done and "textDim" or near and "success" or tone)
			color(r.Count, "text")
			local named = near and not done and QoL.On("targetCloseName") and r.applied ~= nil
			r.Name:SetShown(named)
			r.NameBg:SetShown(named)
		else
			r.Name:Show()
			r.NameBg:Hide()
		end
		-- A finished tile keeps a dim crosshair, so a face not loaded yet
		-- still leaves the tile marked.
		local grey = tile and done
		if grey then color(r.Mark, "textDim") end
		-- No crosshair with names only or behind a 2D portrait's icon (the
		-- icon takes the crosshair's colours: green while close).
		local st = r.psStyle
		r.Mark:SetShown(not ((st and st.noFace) or r.face == "icon"))
		if r.face == "icon" then
			local look2 = r.looks and r.applied and r.looks[r.applied]
			local _, t2 = Buttons.TargetLook(look2 and look2[1], r.applied, look2 and look2[2], look2 and look2[3])
			color(r.Face, near and not grey and "success" or t2)
		end
		r.Mark:SetAlpha(grey and 0.45 or 1)
		if r.Face.SetDesaturated then r.Face:SetDesaturated(grey) end
		r.Face:SetAlpha(grey and 0.45 or 1)
		if r.Flat.SetDesaturated then r.Flat:SetDesaturated(grey) end
		r.Flat:SetAlpha(grey and 0.45 or 1)
		r.Dim:SetShown(grey)
		-- Done wins over close: no green over a greyed tile (a goal finished
		-- with its mob close takes the green off at once).
		if grey and r.Near:IsShown() then
			r.Near:Hide()
			if r.psPulse then r.psPulse:Stop() end
			r.Flash:Hide()
		elseif near and not grey and not r.Near:IsShown() then
			r.Near:Show()
		end
		if grey ~= (r.psGrey or false) then
			r.psGrey = grey
			paintBorder(r, r.psHover)
		end
		-- A live row's model at the row's opacity; a preview's model at full, its
		-- row's opacity set by the page that shows it (a preview's plain row has no model).
		TL.modelAlpha(r, r.psLive and Buttons.Alpha(nil, r.psHover) or 1)
	end

	-- Faces: the creature's model by id once the client has the creature in
	-- its cache, else a close living mob's own portrait (the target, or a mob
	-- with a nameplate), else the crosshair. Plain textures and a model, so
	-- they change in combat too.
	local FACE_UNITS = { "target" }
	for i = 1, 40 do FACE_UNITS[#FACE_UNITS + 1] = "nameplate" .. i end
	local closeByName = {}

	-- Close living mobs by name (reused); a unit the client keeps secret is
	-- passed over. Every value is checked with IsSecret before any test on it:
	-- testing a secret one throws.
	local function closeUnits()
		wipe(closeByName)
		-- A client or harness without these just has no close mob.
		if not (UnitExists and UnitIsDead and UnitIsPlayer and UnitName) then return closeByName end
		local secret = ns.Compat.IsSecret
		for _, unit in ipairs(FACE_UNITS) do
			local exists = UnitExists(unit)
			if not secret(exists) and exists then
				local dead, player, name = UnitIsDead(unit), UnitIsPlayer(unit), UnitName(unit)
				if not (secret(dead) or secret(player) or secret(name)) and not dead and not player
					and name and not closeByName[name] then
					closeByName[name] = unit
				end
			end
		end
		return closeByName
	end

	-- A row's green state (near): the wash, the green edge (paintBorder) and,
	-- turning green with flash set, one flash, unless motion is reduced.
	local function setNear(r, near, flash)
		if near and not TL.tileDone(r) then
			r.Near:Show()
			if flash and r.psPulse and not ns.Get("ui.reduceMotion") then
				r.Flash:Show()
				r.psPulse:Stop()
				r.psPulse:Play()
			end
		else
			r.Near:Hide()
			if r.psPulse then r.psPulse:Stop() end
			r.Flash:Hide()
		end
		paintBorder(r, r.psHover)
	end

	-- Creatures a row's model waits for (Compat.CreatureCached false), by when
	-- each was first asked for (GetTime). The server's answer comes with no
	-- event, so the faces repaint each second while one waits, for MODEL_WAIT
	-- seconds; past that only a close one (the client has met it) is asked.
	local MODEL_WAIT, waiting = 30, {}

	-- The row's model by id: SetCreature draws a creature only from the
	-- client's cache (an uncached one leaves the model empty, and it does not
	-- try again), so it is called once the client has it. true when drawn,
	-- false while it waits, nil once it waited too long.
	local function paintModel(r, m, close)
		if m.drawn == r.npc and m:IsShown() then return true end
		m.drawn = nil
		m:Hide()
		local now = GetTime and GetTime() or 0
		local first = waiting[r.npc]
		if first and not close and now - first > MODEL_WAIT then return nil end
		if ns.Compat.CreatureCached(r.npc) == false then
			waiting[r.npc] = first or now
			return false
		end
		waiting[r.npc] = nil
		m:Show()
		m.drawn = r.npc
		m:SetCreature(r.npc)
		if m.SetPortraitZoom then m:SetPortraitZoom(1) end
		return true
	end

	local characterModel, characterLeft, characterBottom, characterRight, characterTop
	local function screenRect(region, owner)
		local left, bottom, width, height = region:GetRect()
		if not (left and bottom and width and height and width > 0 and height > 0) then return end
		local scale = owner:GetEffectiveScale() or 1
		return left * scale, bottom * scale, (left + width) * scale, (bottom + height) * scale
	end
	local function characterRect()
		if characterModel and characterModel:IsVisible() and TL.rows[1]:IsVisible() then
			return screenRect(characterModel, characterModel)
		end
	end
	local function overlapsCharacter(r)
		if not characterLeft then return false end
		local left, bottom, right, top = screenRect(r.Face, r)
		return left and right > characterLeft and left < characterRight and top > characterBottom and bottom < characterTop
	end

	-- true while the row's model waits for its creature.
	local function paintRowFace(r, units)
		local unit = units[r.applied]
		local m = r.Model
		-- The unit that makes the row close, so its death repaints it.
		r.closeUnit = unit
		-- The crosshair behind the face: green while a living one is close
		-- enough to target (paintTones).
		paintTones(r)
		local near = unit ~= nil
		if near ~= (r.near == true) then
			r.near = near
			setNear(r, near, true)
		end
		-- Names only (no face) and 2D portraits (qol.targetPortraits "flat")
		-- draw no model.
		local st = r.psStyle or TL.STYLES.full
		local flat = ns.Get("qol.targetPortraits") == "flat"
		-- 2D: the game's flat portrait of one seen close (the target or a
		-- nameplate), learned while the row names it, in any style, drawn once
		-- per name (not again on every health change); a new name forgets it.
		if flat and unit and SetPortraitTexture and r.flatOf ~= r.applied then
			SetPortraitTexture(r.Flat, unit, true)
			r.flatOf = r.applied
		elseif r.flatOf ~= r.applied then
			r.flatOf = nil
		end
		local learned = flat and not st.noFace and r.flatOf ~= nil
		r.Flat:SetShown(learned)
		local drawn
		-- Overlapping 3D portraits can cut a rectangle out of the character
		-- sheet's model (#2849). Keep the row and use its usual portrait fallback.
		if r.npc and m.SetCreature and not (st.noFace or flat or overlapsCharacter(r)) then
			drawn = paintModel(r, m, near)
		else
			m:Hide()
			m.drawn = nil
		end
		if st.noFace then
			r.face = nil
			r.Face:SetTexture(nil)
		elseif flat then
			-- The learned portrait, else the icon for what you do with it.
			r.Face:SetTexture(nil)
			if learned then
				r.face = "flat"
			else
				local look = r.looks and r.applied and r.looks[r.applied]
				local glyph = Buttons.TargetLook(look and look[1], r.applied, look and look[2], look and look[3])
				r.face = "icon"
				r.Face:SetTexture(media(glyph))
			end
		elseif drawn then
			r.face = "model"
			r.Face:SetTexture(nil)
		elseif unit and SetPortraitTexture then
			-- No model (yet): the close mob's own portrait.
			r.face = unit
			SetPortraitTexture(r.Face, unit, true)
			r.Face:SetVertexColor(1, 1, 1, 1)
		else
			r.face = nil
			r.Face:SetTexture(nil)
		end
		-- The crosshair follows whether an icon stands in for the face.
		paintTones(r)
		return drawn == false
	end

	-- A macro holds only the names that fit in it (about three or four). The
	-- first of the list that comes close is put first in a new macro, for the
	-- target button (and its key) and a folded row alike, so a press tries the
	-- mob beside the player before names further down the list (#3824,
	-- Shuurajou: a Hatefury Shadowstalker next to them, past the three names
	-- the key's macro held); out of combat (a frame later, never from inside a
	-- secure run), in a fight once it ends.
	local refold = QoL.Coalesce(function() if Buttons.target then applyTarget(Buttons.target) end end)

	local function paintFaces()
		-- (The simple button cycles by hand instead: its order is the player's.)
		local list = simple() and {} or target.list
		local units = #list > 1 and closeUnits() or nil
		if units then
			local close
			for k = 1, #list do
				if units[list[k]] then
					close = list[k]
					break
				end
			end
			-- None close any more: back to the list's own order.
			if close ~= target.foldFirst then
				target.foldFirst = close
				refold()
			end
		elseif target.foldFirst and #list == 0 then
			target.foldFirst = nil
		end
		if not (TL.rows[1] and TL.rows[1].applied) then return end
		characterLeft, characterBottom, characterRight, characterTop = characterRect()
		units = units or closeUnits()
		-- A folded row shows the first of its macro's names that is close, else
		-- its first: plain text and textures, so it follows in combat too.
		local r1 = TL.rows[1]
		if r1.names then
			local pick = r1.names[1]
			for k = 1, #r1.names do
				if units[r1.names[k]] then
					pick = r1.names[k]
					break
				end
			end
			if pick ~= r1.applied then
				r1.applied, r1.info = pick, r1.infos[pick]
				paintText(r1)
				paintCounts()
			end
		end
		-- A row that also tries its goal's names with no row of their own
		-- (#4126): the first of them that comes close, when its own name is
		-- not, goes first in a new macro; the row shows the first of its
		-- macro's names that is close, else its first.
		local repainted = false
		for i = 1, #TL.rows do
			local r = TL.rows[i]
			if r.tries and r.applied then
				local close
				for k = 1, #r.tries do
					if units[r.tries[k]] then
						close = r.tries[k]
						break
					end
				end
				-- A group row (TL.groups, #4842) reaches every one of them by its
				-- word already, but its exact line goes to the close one too, so
				-- the click targets the one the row shows (out of combat; in a
				-- fight only what it shows follows). It shows the close one's name
				-- and face, else the word and how many kinds it stands for
				-- (r.label).
				local want = close ~= r.tries[1] and close or nil
				if want ~= target.rowFirst[i] then
					target.rowFirst[i] = want
					refold()
				end
				local pick = r.held[1]
				for k = 1, #r.held do
					if units[r.held[k]] then
						pick = r.held[k]
						break
					end
				end
				local label = not close and r.group or nil
				if pick ~= r.applied or label ~= r.label then
					r.applied, r.info, r.label = pick, target.info[pick], label
					paintText(r)
					repainted = true
				end
			end
		end
		if repainted then paintCounts() end
		local wait = false
		for i = 1, #TL.rows do
			if TL.rows[i].applied and paintRowFace(TL.rows[i], units) then wait = true end
		end
		TL.hearHealth()
		-- A model waiting for its creature: the faces again in a second.
		if wait and not TL.faceRetry then
			TL.faceRetry = true
			ns.After(1, function()
				TL.faceRetry = nil
				paintFaces()
			end)
		end
	end
	local paintFacesSoon = QoL.Coalesce(paintFaces)
	TL.paintFacesSoon = paintFacesSoon
	local function characterLayoutChanged()
		if not (TL.rows[1] and TL.rows[1]:IsVisible() and ns.Get("qol.targetPortraits") ~= "flat") then return end
		local left, bottom, right, top = characterRect()
		if left ~= characterLeft or bottom ~= characterBottom or right ~= characterRight or top ~= characterTop then
			paintFacesSoon()
		end
	end
	local function watchCharacterModel()
		local m = _G.CharacterModelFrame
		if not (m and m.HookScript) or m == characterModel then return end
		characterModel = m
		m:HookScript("OnShow", characterLayoutChanged)
		m:HookScript("OnHide", characterLayoutChanged)
		-- The pane can move while shown. This hook runs only on the visible
		-- model and asks for a repaint only when its position or size changes.
		m:HookScript("OnUpdate", ns.Hook("update Buttons m", characterLayoutChanged))
		characterLayoutChanged()
	end
	watchCharacterModel()
	ns.RegisterEvent("ADDON_LOADED", function(_, name)
		if name == "Blizzard_CharacterFrame" then watchCharacterModel() end
	end)
	ns.On("QUEST_BUTTONS_PLACED", function()
		local row = TL.rows[1]
		if row and row:IsVisible() and characterModel and characterModel:IsVisible() then paintFacesSoon() end
	end)
	ns.RegisterEvent("PLAYER_TARGET_CHANGED", paintFacesSoon)
	-- A player's nameplate or name changes nothing the rows show (closeUnits
	-- passes players over); a crowded town sends one for every player walking
	-- by. A unit the client keeps secret repaints.
	local function unitChanged(_, unit)
		if type(unit) == "string" and UnitIsPlayer then
			local player = UnitIsPlayer(unit)
			if not ns.Compat.IsSecret(player) and player then return end
		end
		paintFacesSoon()
	end
	for _, event in ipairs({ "NAME_PLATE_UNIT_ADDED", "NAME_PLATE_UNIT_REMOVED", "UNIT_NAME_UPDATE" }) do
		ns.RegisterEvent(event, unitChanged)
	end
	-- A mob that dies stays the target (or keeps its nameplate a moment), and no
	-- event above says so; its health does. Only for a unit that makes a row close,
	-- and only once it reads dead: a living one's health changes every frame of a
	-- fight and changes nothing the rows show (an unreadable answer repaints).
	local function healthChanged(_, unit)
		unit = ns.Compat.Readable(unit)
		if not unit then return end
		for i = 1, #TL.rows do
			if TL.rows[i].applied and TL.rows[i].closeUnit == unit then
				if UnitIsDead and ns.Compat.Readable(UnitIsDead(unit)) == false then return end
				return paintFacesSoon()
			end
		end
	end
	-- Heard only while a row has a close unit (paintRowFace, after each paint of
	-- the faces): with none, no unit's health repaints anything, and a crowded
	-- town's every unit sends its own.
	local hearing = false
	function TL.hearHealth()
		local any = false
		for i = 1, #TL.rows do
			if TL.rows[i].closeUnit then
				any = true
				break
			end
		end
		if any == hearing then return end
		hearing = any
		if any then
			ns.RegisterEvent("UNIT_HEALTH", healthChanged)
		else
			ns.UnregisterEvent("UNIT_HEALTH", healthChanged)
		end
	end

	-- A goal's have/need count ("3/8"), or nil.
	local function countText(info)
		local p = info and info.progress
		local cur, max = p and tonumber(p.cur), p and tonumber(p.max)
		if not (cur and max and max > 0) then return nil end
		return cur .. "/" .. max
	end

	-- The rows' counts, with the name and the item line stopping short of them.
	-- Plain text: it follows every kill and loot, in combat too.
	-- A row's name and item line from r.applied and r.info; a group row's word
	-- and count (r.label) in place of the name while none of its kinds is close.
	paintText = function(r)
		local note = rowNote(r.info)
		-- The id the list holds for the name (r.looks), else the name's record's.
		local look = r.looks and r.applied and r.looks[r.applied]
		r.npc = (look and look[2]) or (r.info and r.info.npc) or nil
		r.Name:SetText(r.label or r.applied or "")
		r.Note:SetText(note or "")
		TL.layout(r)
	end

	-- A tile's count: how many are left ("6" of 4/10); none once done, or
	-- for a goal of one.
	local function leftText(info)
		local p = info and info.progress
		local cur, max = p and tonumber(p.cur), p and tonumber(p.max)
		if not (cur and max and max > 1 and cur < max) then return nil end
		return tostring(max - cur)
	end

	local function role(fs, k)
		if fs.psRole ~= k then
			fs.psRole = k
			font(fs, k)
		end
	end

	-- A row's regions laid out for the style it was sized for (r.psStyle,
	-- set with its size by Buttons.PlaceList; full before that), its count
	-- with them. Plain regions: it runs in a fight too, after every change of
	-- the row's text or count.
	local function layout(r)
		local st = r.psStyle or TL.STYLES.full
		local face, mark, name, note, count = r.Face, r.Mark, r.Name, r.Note, r.Count
		local rate, rateTone
		if TL.drops and not st.tile and not r.all then rate, rateTone = TL.drops.Rate(r.info) end
		r.psDropTone = rateTone
		local drop = r.Drop
		if rate or drop:IsShown() then
			drop:SetText(rate or "")
			drop:ClearAllPoints()
			drop:Hide()
		end
		local noFace = st.noFace or false
		face:SetShown(not noFace)
		-- Into or out of names only: the faces again (the model, or none).
		if r.psNoFace ~= noFace then
			r.psNoFace = noFace
			if TL.paintFacesSoon and r.psLive then TL.paintFacesSoon() end
		end
		face:SetSize(st.FACE, st.FACE)
		mark:SetSize(st.FACE, st.FACE)
		face:ClearAllPoints()
		mark:ClearAllPoints()
		name:ClearAllPoints()
		count:ClearAllPoints()
		-- A tile's face fills it: the green wash and flash go over the face
		-- (and its model), on the frame above it; a row's stay its ground.
		r.Over:SetFrameLevel(r:GetFrameLevel() + 2)
		local host = st.tile and r.Over or r
		if r.Near:GetParent() ~= host then
			r.Near:SetParent(host)
			r.Flash:SetParent(host)
		end
		r.Near:SetDrawLayer(st.tile and "ARTWORK" or "BACKGROUND", st.tile and 5 or 1)
		r.Flash:SetDrawLayer(st.tile and "ARTWORK" or "BACKGROUND", st.tile and 6 or 2)
		if st.tile then
			face:SetPoint("CENTER", r, "CENTER", 0, 0)
			mark:SetPoint("CENTER", r, "CENTER", 0, 0)
			note:Hide()
			role(count, "small")
			count:SetText(r.applied and leftText(r.info) or "")
			count:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", -3, 5)
			-- The close one's name: beside a column's tile, away from the
			-- button; under a strip's, reaching away from the button.
			role(name, "small")
			local back = r.psSide == "left" or r.psSide == "belowLeft"
			if st.across then
				-- On the strip's far side from the buttons: above it when the
				-- list stands over a row of them (buttons.listUp).
				local over = r.psUp and (r.psSide == "below" or r.psSide == "belowLeft")
				local a, b, y = over and "BOTTOM" or "TOP", over and "TOP" or "BOTTOM", over and 6 or -6
				if back then
					name:SetPoint(a .. "RIGHT", r, b .. "RIGHT", 0, y)
				else
					name:SetPoint(a .. "LEFT", r, b .. "LEFT", 0, y)
				end
			elseif back then
				name:SetPoint("RIGHT", r, "LEFT", -8, 0)
			else
				name:SetPoint("LEFT", r, "RIGHT", 8, 0)
			end
		else
			local gap, pad = st.slim and 4 or 6, st.slim and 1 or 2
			face:SetPoint("LEFT", r, "LEFT", pad, 0)
			mark:SetPoint("LEFT", r, "LEFT", pad, 0)
			role(name, st.slim and "small" or "body")
			if noFace then gap = gap + 1 end
			role(count, st.slim and "small" or "number")
			count:SetText(r.applied and countText(r.info) or "")
			count:SetPoint("RIGHT", r, "RIGHT", -gap, 0)
			local bound = (count:GetText() or "") ~= "" and count or nil
			if rate then
				local countW, dropW = bound and count:GetStringWidth() or 0, drop:GetStringWidth()
				local rightW = st.slim and (dropW + countW + gap) or math.max(countW, dropW)
				if rightW + (noFace and 0 or st.FACE) + 3 * gap + 40 <= st.W then
					drop:Show()
					if st.slim then
						drop:SetPoint("RIGHT", bound or r, bound and "LEFT" or "RIGHT", -gap, 0)
						bound = drop
					else
						count:ClearAllPoints()
						count:SetPoint("RIGHT", r, "RIGHT", -gap, 6)
						drop:SetPoint("RIGHT", r, "RIGHT", -gap, -7)
						if dropW > countW then bound = drop end
					end
				end
			end
			note:SetShown(not st.slim)
			if noFace then
				name:SetPoint("LEFT", r, "LEFT", gap, 0)
			elseif not st.slim and (note:GetText() or "") ~= "" then
				name:SetPoint("BOTTOMLEFT", face, "RIGHT", gap, 1)
			else
				name:SetPoint("LEFT", face, "RIGHT", gap, 0)
			end
			name:SetPoint("RIGHT", bound or r, bound and "LEFT" or "RIGHT", -gap, 0)
			note:SetPoint("RIGHT", bound or r, bound and "LEFT" or "RIGHT", -gap, 0)
		end
		r.Badge:ClearAllPoints()
		r.Badge:SetPoint("TOPLEFT", count, "TOPLEFT", -2, 0)
		r.Badge:SetPoint("BOTTOMRIGHT", count, "BOTTOMRIGHT", 1, -1)
		paintTones(r)
		-- What it was laid out from (laidSame).
		local p = r.applied and r.info and r.info.progress
		r.psLaidStyle, r.psLaidLevel, r.psLaidSide, r.psLaidUp = st, r:GetFrameLevel(), r.psSide, r.psUp
		r.psLaidApplied, r.psLaidCur, r.psLaidMax, r.psLaidNote = r.applied, p and p.cur, p and p.max, note:GetText()
		r.psLaidDrop = TL.drops and TL.drops.revision
		r.psLaidDropChance = r.info and r.info.chance
	end
	TL.layout = layout
	local paintCount = layout

	-- Laid out since from the same style, place, name, note and count: a
	-- refresh (each kill, loot and bag change sends several) has nothing to
	-- paint again. Every other change repaints through its own path (names:
	-- applyRows; a close mob: paintRowFace; looks and settings: paintLooks).
	local function laidSame(r)
		local p = r.applied and r.info and r.info.progress
		return r.psLaidStyle == (r.psStyle or TL.STYLES.full) and r.psLaidLevel == r:GetFrameLevel()
			and r.psLaidSide == r.psSide and r.psLaidUp == r.psUp and r.psLaidApplied == r.applied
			and r.psLaidCur == (p and p.cur) and r.psLaidMax == (p and p.max) and r.psLaidNote == r.Note:GetText()
			and r.psLaidDrop == (TL.drops and TL.drops.revision) and r.psLaidDropChance == (r.info and r.info.chance)
	end

	paintCounts = function()
		for i = 1, #TL.rows do paintCount(TL.rows[i]) end
	end
	-- The counts after a refresh: only the rows whose count (or anything else
	-- they were laid out from) changed.
	function TL.paintCountsChanged()
		for i = 1, #TL.rows do
			local r = TL.rows[i]
			if not laidSame(r) then paintCount(r) end
		end
	end
	ns.On("QUEST_DROP_STATS_CHANGED", TL.paintCountsChanged)

	-- The rows' names, macros and visibility from the target list (secure:
	-- callers run it through QoL.Secure). Each row targets its own name, with
	-- the target button's mark for its kind (#2036: a skull on a mob, a star
	-- on an NPC goal's NPC with qol.markTarget, on by default), and its ping
	-- with qol.pingTarget (Buttons.QuestPingLine); its right click runs the
	-- same with the ping always (Buttons.SetMacros).
	-- Defined below; the rows are made when a list first needs them.
	local newRow

	local function applyRows()
		local list = simple() and TL.EMPTY or target.list
		-- The fold the rows took: in a fight the mark's click changes the
		-- setting at once, the rows only after it.
		target.rowsFolded = folded()
		-- Made here (out of combat, in the button's secure run) as the list first
		-- needs them, so a player who never sees the list, or only a short one,
		-- never carries the rest.
		for i = #TL.rows + 1, math.min(#list, TL.MAX) do TL.rows[i] = newRow(i) end
		local fold = folded() and #list > 1
		local qping, ping = Buttons.QuestPingLine(), Buttons.PingLine()
		local needPing = ping ~= nil and ping ~= qping
		for i = 1, #TL.rows do
			local r, name, text, pingText, kind, mixed, pressList, rowGoal, group = TL.rows[i], list[i], nil, nil, nil, false, nil, nil, nil
			local looks = r.looks and wipe(r.looks) or {}
			local lookPool = r.lookPool
			if not lookPool then lookPool = {}; r.lookPool = lookPool end
			local lookN = 0
			r.names, r.all, r.infos, r.looks, r.tries, r.held, r.group, r.label = nil, nil, nil, looks, nil, nil, nil, nil
			if fold then
				-- Folded: the first row tries the names in the list's order, as the
				-- target button does, from one that came close (target.foldFirst),
				-- and keeps the names its macro holds (a macro fits about four).
				if i == 1 then
					local first = 1
					for k = 1, #list do
						if list[k] == target.foldFirst then first = k end
					end
					-- Names of both kinds in the macro: the mark of the kind it
					-- targets (Buttons.MarkedMacro), not the first name's. The
					-- ping macro is the longer one: the row shows the names it
					-- holds.
					text, kind, mixed = Buttons.MarkedMacro(list, first, targetKind, qping)
					pingText = needPing and Buttons.MarkedMacro(list, first, targetKind, ping) or text
					if text and #text > MACRO_LIMIT then text, pingText = nil, nil end
					if pingText and #pingText > MACRO_LIMIT then pingText = text end
					if text then
						local n = Buttons.MacroNameCount(pingText or text)
						r.namesBuf = r.namesBuf and wipe(r.namesBuf) or {}
						r.allBuf = r.allBuf and wipe(r.allBuf) or {}
						r.infosBuf = r.infosBuf and wipe(r.infosBuf) or {}
						r.names, r.all, r.infos = r.namesBuf, r.allBuf, r.infosBuf
						for k = 1, #list do
							r.all[k] = list[k]
							r.infos[list[k]] = target.info[list[k]]
						end
						for k = 1, n do
							local at = (first - 2 + k) % #list + 1
							r.names[k] = list[at]
							lookN = lookN + 1
							local lk = lookPool[lookN]
							if not lk then lk = {}; lookPool[lookN] = lk end
							lk[1], lk[2], lk[3] = target.verbs[at], target.ids[at], target.marks[at]
							looks[list[at]] = lk
						end
						name = r.names[1]
					end
				end
			elseif name then
				kind = targetKind(i)
				local mark = Buttons.MarkLine(kind)
				lookN = lookN + 1
				local lk = lookPool[lookN]
				if not lk then lk = {}; lookPool[lookN] = lk end
				lk[1], lk[2], lk[3] = target.verbs[i], target.ids[i], target.marks[i]
				looks[name] = lk
				-- After its own name, the names of its goal that took no row
				-- (#4126), from one of them that came close (target.rowFirst),
				-- so the click targets the one the row shows. A group row
				-- (TL.groups, #4842) holds only one of them, its own name or the
				-- close one, then targets them all by their first word.
				local tries = r.triesBuf and wipe(r.triesBuf) or {}
				r.triesBuf = tries
				tries[1] = name
				local more, first = target.more[i], 1
				group = target.group[i] or nil
				for k = 1, more and #more or 0 do
					local n = more[k][1]
					tries[k + 1] = n
					lookN = lookN + 1
					local mlk = lookPool[lookN]
					if not mlk then mlk = {}; lookPool[lookN] = mlk end
					mlk[1], mlk[2], mlk[3] = target.verbs[i], target.info[n] and target.info[n].npc, more[k][2]
					looks[n] = mlk
					if n == target.rowFirst[i] then first = k + 1 end
				end
				-- Each name's verb for TargetMacro (Buttons.KillVerb): one goal's
				-- names share its verb; only its own name has a side (TL.more). A
				-- group row's macro holds one name: its goal's verb by its own NPC's side.
				local verb = target.verbs[i]
				if verb == "kill" then
					local kv = Buttons.KillVerb(verb, target.sides[i])
					if group or kv == "kill" or #tries == 1 then
						rowGoal = kv
					else
						rowGoal = TL.rowFriendlyFirst
					end
				end
				local held
				if group then
					held = r.oneBuf or {}
					r.oneBuf = held
					held[1] = tries[first]
				else
					held = tries
				end
				text = Buttons.TargetMacro(held, group and 1 or first, mark, qping, nil, rowGoal, group)
				pingText = needPing and Buttons.TargetMacro(held, group and 1 or first, mark, ping, nil, rowGoal, group) or text
				if text and #text > MACRO_LIMIT then text, pingText = nil, nil end
				if pingText and #pingText > MACRO_LIMIT then pingText = text end
				if text and group then
					-- It stands for every name of them: the row shows the first
					-- that is close, else the word and how many kinds (paintFaces).
					r.tries, r.held = tries, tries
					r.group = L["%s ×%d"]:format(group, #tries)
					r.label = r.group
				elseif text and #tries > 1 then
					-- The names its macro holds, in its order: the row shows the
					-- first of them that is close (paintFaces).
					local n = Buttons.MacroNameCount(pingText or text)
					local heldBuf = r.heldBuf and wipe(r.heldBuf) or {}
					r.heldBuf = heldBuf
					r.tries, r.held = tries, heldBuf
					for k = 1, n do heldBuf[k] = tries[(first - 2 + k) % #tries + 1] end
					name = heldBuf[1]
				end
				pressList = tries
			end
			Buttons.SetMacros(r, text, pingText)
			-- Its presses: the folded row's names, or its own and its goal's (Buttons.WireCycle).
			Buttons.SetPress(r, text and (fold and list or pressList), fold and targetKind or rowGoal or kind, text, pingText, group)
			r.applied = text and name or nil
			-- The mark the row's click puts on (Buttons.AdvanceMark).
			r.kind = r.applied and kind or nil
			r.mixed = r.applied and mixed or nil
			-- The row keeps the record of the name it targets: in a fight the list
			-- can move on while the row still targets the old name.
			r.info = r.applied and target.info[name] or nil
			paintText(r)
			if r.applied then r:Show() else r:Hide() end
		end
		paintCounts()
		paintFaces()
		-- The rare button moves to clear the rows (in place's own secure run, as
		-- a nested QoL.Secure would change its queue while it is being run).
		placeNow()
	end

	local function rowTooltip(r)
		local lines, info = {}, r.info
		local note = rowNote(info, true)
		local count = countText(info)
		if note and count then note = L["%s · %s"]:format(note, count) end
		if note or count then lines[#lines + 1] = { note or count, 1, 1, 1 } end
		if r.group then lines[#lines + 1] = { L["Targets any of: %s"]:format(concat(r.tries, ", ")), 1, 1, 1 } end
		if r.all and #r.all > 1 then
			lines[#lines + 1] = { L["Folded: targets the first of %d names that is close. Left-click the Polestar mark to show them all."]:format(#r.all), 1, 1, 1 }
		end
		if Buttons.PingLine() then lines[#lines + 1] = { L["Right-click: target and ping for your group."], 1, 1, 1 } end
		lines[#lines + 1] = { TL.DK.hint("target"), 0.6, 0.6, 0.6 }
		local W = ns.Widgets
		local content = TL.drops and TL.drops.Tooltip(lines, info, r.all, r.infos)
		if content then
			-- A chart is part of the measured Polestar tooltip, outside the
			-- game's shared tooltip and its inserted-frame layout.
			if GameTooltip and GameTooltip:GetOwner() == r then GameTooltip:Hide() end
			W.Tip(r, r.label or r.applied, lines, nil, { beside = true, content = content })
		elseif GameTooltip then
			GameTooltip:SetOwner(r, "ANCHOR_RIGHT")
			GameTooltip:SetText(r.label or r.applied or "")
			W.TooltipLines(GameTooltip, lines)
			ns.Theme.TipDots(GameTooltip)
			GameTooltip:Show()
		end
	end

	-- A row's face: ground, the green wash and its flash, the crosshair, the
	-- portrait (and, live, the creature's model over it), the hover wash, the
	-- name, the count and the item line. Regions only, on any Button: the
	-- live secure rows and the settings previews' plain ones
	-- (Buttons.NewListFaces) are drawn by the same code. plain: no model.
	local function buildRow(r, plain)
		r.psKind = "targetRow"
		r:SetSize(TL.W, TL.H)
		local bg = r:CreateTexture(nil, "BACKGROUND")
		bg:SetTexture(media("white"))
		bg:SetAllPoints(r)
		r.Bg = bg

		-- A green wash over the row while one is close enough to target.
		local near = r:CreateTexture(nil, "BACKGROUND", nil, 1)
		near:SetTexture(media("white"))
		near:SetAllPoints(r)
		near:Hide()
		r.Near = near

		-- The flash a row starts green with: bright, then fading into the wash.
		local flash = r:CreateTexture(nil, "BACKGROUND", nil, 2)
		flash:SetTexture(media("white"))
		flash:SetAllPoints(r)
		flash:Hide()
		r.Flash = flash
		if flash.CreateAnimationGroup and not plain then
			-- Two blinks, then the flash fades into the wash.
			local pulse = flash:CreateAnimationGroup()
			local function step(order, from, to, seconds)
				local a = pulse:CreateAnimation("Alpha")
				a:SetOrder(order)
				a:SetFromAlpha(from)
				a:SetToAlpha(to)
				a:SetDuration(seconds)
			end
			step(1, 1, 0.15, 0.25)
			step(2, 0.15, 1, 0.2)
			step(3, 1, 0, 0.6)
			pulse:SetScript("OnFinished", function() flash:Hide() end)
			flash.Pulse, r.psPulse = pulse, pulse
		end

		local mark = r:CreateTexture(nil, "ARTWORK", nil, -1)
		mark:SetSize(TL.FACE, TL.FACE)
		mark:SetPoint("LEFT", r, "LEFT", 2, 0)
		mark:SetTexture(media("qol-target"))
		r.Mark = mark

		local face = r:CreateTexture(nil, "ARTWORK")
		face:SetSize(TL.FACE, TL.FACE)
		face:SetPoint("LEFT", r, "LEFT", 2, 0)
		r.Face = face
		-- The 2D portrait learned for the row's name (qol.targetPortraits
		-- "flat"): a texture of its own, so switching to 3D or names only and
		-- back keeps it while the row names the same one.
		local flat = r:CreateTexture(nil, "ARTWORK", nil, 1)
		flat:SetAllPoints(face)
		flat:Hide()
		r.Flat = flat

		-- Over the crosshair: a creature whose model is not drawn leaves it seen.
		-- Kept while hidden (the list, UIParent): a hidden model drops what it
		-- drew otherwise, and the row would not draw it again.
		if not plain then
			local model = CreateFrame("PlayerModel", nil, r)
			model:SetAllPoints(face)
			if model.SetKeepModelOnHide then model:SetKeepModelOnHide(true) end
			model:Hide()
			r.Model = model
		end

		-- Over the model (a child frame sits above its parent's regions, and
		-- this one above the model too): the count, and a tile's bar, badge,
		-- dimming and green wash, which a face filling the tile would cover.
		-- A plain frame: it takes no clicks and may change in a fight.
		local over = CreateFrame("Frame", nil, r)
		over:SetAllPoints(r)
		over:SetFrameLevel(r:GetFrameLevel() + 2)
		r.Over = over

		local hl = r:CreateTexture(nil, "HIGHLIGHT")
		hl:SetTexture(media("white"))
		hl:SetAllPoints(r)
		r.Hl = hl

		local name = r:CreateFontString(nil, "OVERLAY")
		font(name, "body")
		name:SetJustifyH("LEFT")
		if name.SetWordWrap then name:SetWordWrap(false) end
		r.Name = name

		-- The goal's have/need count, at the row's right edge.
		local count = over:CreateFontString(nil, "OVERLAY")
		font(count, "number")
		count:SetJustifyH("RIGHT")
		count:SetPoint("RIGHT", r, "RIGHT", -6, 0)
		r.Count = count
		local drop = over:CreateFontString(nil, "OVERLAY")
		font(drop, "small")
		drop:SetJustifyH("RIGHT")
		drop:Hide()
		r.Drop = drop

		local note = r:CreateFontString(nil, "OVERLAY")
		font(note, "small")
		note:SetJustifyH("LEFT")
		if note.SetWordWrap then note:SetWordWrap(false) end
		note:SetPoint("TOPLEFT", face, "RIGHT", 6, -1)
		note:SetPoint("RIGHT", r, "RIGHT", -6, 0)
		r.Note = note
		-- A tile's parts (TL.STYLES' tile looks): the bar in its kind's colour
		-- along its foot, the badge under the count, the ground under the
		-- close one's name. Shown by paintTones.
		local bar = over:CreateTexture(nil, "ARTWORK", nil, 7)
		bar:SetTexture(media("white"))
		bar:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 1, 1)
		bar:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", -1, 1)
		bar:SetHeight(3)
		bar:Hide()
		r.Bar = bar
		local badge = over:CreateTexture(nil, "ARTWORK", nil, 7)
		badge:SetTexture(media("white"))
		badge:SetVertexColor(0, 0, 0, 0.85)
		badge:Hide()
		r.Badge = badge
		-- A finished tile's face, model included, darkened.
		local dim = over:CreateTexture(nil, "ARTWORK", nil, 4)
		dim:SetTexture(media("white"))
		dim:SetVertexColor(0, 0, 0, 0.5)
		dim:SetAllPoints(face)
		dim:Hide()
		r.Dim = dim
		local nameBg = r:CreateTexture(nil, "BACKGROUND", nil, 3)
		nameBg:SetTexture(media("white"))
		nameBg:SetPoint("TOPLEFT", name, "TOPLEFT", -5, 4)
		nameBg:SetPoint("BOTTOMRIGHT", name, "BOTTOMRIGHT", 5, -4)
		nameBg:Hide()
		r.NameBg = nameBg

		-- What a skin's actionButton hook gets (Skin API 2; skinParts).
		r.psSkinParts = { ground = bg, icon = face, highlight = hl, label = name, count = count, note = note,
			crosshair = mark, wash = near, flash = flash, bar = bar, badge = badge }
	end

	-- The Polestar mark's face: ground, the logo, the hover wash, and the key
	-- name Quick Keybind Mode writes. Regions only, as buildRow's.
	local function buildMark(a)
		a.psKind = "targetMark"
		local bg = a:CreateTexture(nil, "BACKGROUND")
		bg:SetTexture(media("white"))
		bg:SetAllPoints(a)
		a.Bg = bg

		local logo = a:CreateTexture(nil, "ARTWORK")
		logo:SetTexture(media("logo"))
		logo:SetPoint("TOPLEFT", a, "TOPLEFT", 3, -3)
		logo:SetPoint("BOTTOMRIGHT", a, "BOTTOMRIGHT", -3, 3)
		a.Icon = logo

		local hl = a:CreateTexture(nil, "HIGHLIGHT")
		hl:SetTexture(media("white"))
		hl:SetAllPoints(logo)
		a.Hl = hl

		-- Empty but in Quick Keybind Mode, which writes the binding's name there
		-- while it shows the mark for binding (Buttons.PlaceList lays it out).
		local label = a:CreateFontString(nil, "OVERLAY")
		font(label, "small")
		a.Label = label
		a.psSkinParts = { ground = bg, icon = logo, highlight = hl, label = label }
	end

	-- The Buttons page's look on a row or the mark, as paintFace puts it on a
	-- button: the ground (buttons.backing, backingColor), the hover wash, the
	-- edge (paintBorder: buttons.border, borderColor, borderSize, hoverColor;
	-- green while one is close), the opacity (buttons.idleAlpha, alpha), the
	-- row's green wash, flash and colours; then the skin's actionButton hook
	-- (kind "targetRow" or "targetMark"). Plain regions: at any time, in
	-- combat too.
	local function paintLook(r)
		local T = Theme()
		local bg, backing, own = r.Bg, ns.Get("buttons.backing"), ns.Get("buttons.backingColor")
		if backing == "none" then
			bg:Hide()
		else
			bg:Show()
			if isColor(own) then bg:SetVertexColor(own[1], own[2], own[3], own[4] or 1) else color(bg, backing == "dark" and "scrim" or "panel") end
		end
		if T and T.Wash then r.Hl:SetVertexColor(T.Wash("hover")) else r.Hl:SetVertexColor(1, 1, 1, 0.07) end
		if r.psKind == "targetRow" then
			color(r.Near, "success", TL.NEAR)
			color(r.Flash, "success", TL.FLASH)
			color(r.NameBg, "scrim", 0.85)
			color(r.Note, "textDim")
			paintTones(r)
		else
			color(r.Label, "textDim")
		end
		paintBorder(r, r.psHover)
		if r.psLive then applyAlpha(r) end
		skinHook(r)
	end

	newRow = function(i)
		local r = CreateFrame("Button", "PolestarTargetRow" .. i, UIParent, "SecureActionButtonTemplate")
		r.psLive = true
		r:SetFrameStrata("MEDIUM")
		r:RegisterForClicks("LeftButtonUp", "LeftButtonDown", "RightButtonUp", "RightButtonDown")
		r:RegisterForDrag("LeftButton")
		-- Made in a secure run (applyRows), which shows it once it has a name.
		r:Hide()
		buildRow(r)
		paintLook(r)
		-- Over the guide window, whole (#2753): the guide window and the rows
		-- share MEDIUM, and a row at UIParent's level drew part under the
		-- window and its model and count over it. Raised once its parts
		-- exist, which follow it; out of combat (applyRows), as Raise asks.
		r:Raise()
		local T = Theme()
		if T and T.OnChanged then T.OnChanged(function() if not (T.LiveHidden and T.LiveHidden(r)) then paintLook(r) end end) end
		wire(r, rowTooltip, true)
		r:HookScript("PostClick", ns.Hook("click Buttons r PostClick", function(self, _, down)
			if down or self.dragging then return end
			-- A macro of both kinds: the mark of the kind it targeted. A press
			-- that moved on from the target (Buttons.WireCycle) ran its own macro.
			local kind, mixed = self.kind or "mob", self.mixed
			if self.pressed then kind, mixed = self.pressedKind, self.pressedMixed end
			if mixed then
				local hostile = flag(UnitCanAttack, "player", "target")
				if hostile then
					kind = "mob"
				elseif hostile == false and flag(UnitExists, "target") then
					kind = "npc"
				end
			end
			Buttons.AdvanceMark(kind)
		end))
		Buttons.WireCycle(r)
		return r
	end

	local function anchorTooltip(a, tip)
		tip:SetText(L["Target list"])
		local key = bindingText(Buttons.target)
		if key then
			tip:AddLine(L["%s targets the first name in the list that is close."]:format(key), 1, 1, 1, true)
		else
			tip:AddLine(L["Bind a key to the target button (Options > Keybindings > Polestar, or hover this mark in Quick Keybind Mode) to target the first name in the list that is close."], 1, 1, 1, true)
		end
		if folded() ~= (target.rowsFolded or false) then
			-- Clicked in a fight: the rows follow when it ends.
			tip:AddLine(folded() and L["The list folds to one row after this fight."] or L["The whole list shows after this fight."], 1, 1, 1, true)
		else
			tip:AddLine(folded() and L["Left-click to show the whole list."] or L["Left-click to fold the list to one row."], 1, 1, 1, true)
		end
		tip:AddLine(TL.DK.hint("settings"), 0.6, 0.6, 0.6)
		if QoL.InLockdown() then
			tip:AddLine(L["Dragging the Polestar mark in combat places the buttons after the fight."], 1, 1, 1, true)
		end
	end

	-- Not secure: it only moves the set and opens the settings.
	local function newAnchor()
		local a = CreateFrame("Button", "PolestarTargetAnchor", UIParent)
		a.psLive = true
		a:SetSize(TL.ANCHOR, TL.ANCHOR)
		a:SetFrameStrata("MEDIUM")
		-- A left-click folds the list to one row or opens it again; only a
		-- right-click opens the settings, so a click meant for a mob (or one in a
		-- fight) never does.
		a:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		a:RegisterForDrag("LeftButton")
		a:Hide()
		buildMark(a)
		paintLook(a)
		-- Over the guide window with its rows (#2753, newRow).
		a:Raise()
		local T = Theme()
		if T and T.OnChanged then T.OnChanged(function() if not (T.LiveHidden and T.LiveHidden(a)) then paintLook(a) end end) end

		wire(a, anchorTooltip)
		a:SetScript("OnClick", ns.Hook("click Buttons a", function(self, which)
			if self.dragging then return end
			if which == "LeftButton" then
				-- The rows change only out of combat: in a fight the fold waits.
				QoL.State().targetFolded = not folded() or nil
				if Buttons.target then applyTarget(Buttons.target) end
				if GameTooltip and GameTooltip:GetOwner() == self then
					GameTooltip:ClearLines()
					anchorTooltip(self, GameTooltip)
					if ns.Theme then ns.Theme.TipDots(GameTooltip) end
					GameTooltip:Show()
				end
				return
			end
			if which ~= "RightButton" then return end
			if GameTooltip and GameTooltip:GetOwner() == self then GameTooltip:Hide() end
			-- Settings > Questing > Buttons, where Targeting is.
			ns.Fire("SHOW_OPTIONS", "targeting")
		end))
		return a
	end

	-- The target list on plain frames for the settings' previews (the Buttons
	-- page, Install's Targeting page): the Polestar mark and n rows, drawn by
	-- the live list's own code (buildRow, buildMark, paintLook); never a
	-- secure template, no scripts, nothing the clicks or the bindings see.
	-- faces: each row with the live row's creature model too, so a row whose
	-- entry has an id shows that creature's face as the list does in the game.
	-- -> { mark = frame, rows = { frame, ... }, faces = true or nil }
	local NO_UNITS = {}
	function Buttons.NewListFaces(parent, n, faces)
		local f = { mark = CreateFrame("Button", nil, parent), rows = {}, faces = faces and true or nil }
		buildMark(f.mark)
		for i = 1, n or 3 do
			f.rows[i] = CreateFrame("Button", nil, parent)
			buildRow(f.rows[i], not faces)
		end
		return f
	end

	-- Paint faces f (Buttons.NewListFaces) as the live list would show
	-- entries[i] = { name, verb, id, elite, item, cur, max, near } and lay them
	-- out beside the target face t (Buttons.PlaceList; side: its, else the
	-- settings'). A row without an entry hides.
	function Buttons.PaintListFaces(f, t, entries, side)
		for i, r in ipairs(f.rows) do
			local e = entries[i]
			if e then
				r.applied = e.name
				r.looks = { [e.name] = { e.verb, e.id, e.elite } }
				r.info = { item = e.item, progress = e.max and { cur = e.cur or 0, max = e.max } or nil }
				r.psNear = e.near and true or nil
				paintText(r)
				paintCount(r)
				-- The creature's face by its id, as the live row (no unit near: a preview).
				if f.faces then paintRowFace(r, NO_UNITS) end
				setNear(r, r.psNear, false)
				paintLook(r)
				r:Show()
			else
				r:Hide()
			end
		end
		paintLook(f.mark)
		Buttons.PlaceList(t, f.mark, f.rows, nil, side)
	end

	-- Every live row's and the mark's look again (a buttons.* setting, the
	-- opacity as a fight starts or ends).
	function TL.paintLooks()
		for i = 1, #TL.rows do paintLook(TL.rows[i]) end
		if TL.anchor then paintLook(TL.anchor) end
	end

	applyTarget = function(b)
		-- The Polestar mark is not secure: hidden with Polestar (or the guide) at
		-- once, in a fight too; the rows follow once it ends.
		if TL.anchor and not Buttons.Shown() then TL.anchor:Hide() end
		QoL.Secure("target", function()
			local list = target.list
			-- The list keeps its order: only the single button cycles. A name that
			-- came close goes first (target.foldFirst, #3824).
			local cycle = simple() and target.cycle or 1
			for k = 1, simple() and 0 or #list do
				if list[k] == target.foldFirst then cycle = k end
			end
			-- A fallback of the other kind takes its own kind's mark (#2152); a
			-- right click pings what it finds, a mob and an NPC goal's NPC alike
			-- (Fitz, 2026-11-13), and the left click too with "Ping what they
			-- target" (Buttons.QuestPingLine).
			local qping, ping = Buttons.QuestPingLine(), Buttons.PingLine()
			local text = Buttons.MarkedMacro(list, cycle, targetKind, qping)
			local pingText = (ping and ping ~= qping) and Buttons.MarkedMacro(list, cycle, targetKind, ping) or text
			Buttons.SetMacros(b, text, pingText)
			Buttons.SetPress(b, list, targetKind, text, pingText)
			b.applied = list[cycle]
			b.aList, b.aVerbs, b.aIds, b.aMarks, b.aCycle = list, target.verbs, target.ids, target.marks, cycle
			paintTarget(b)
			-- Beside the list the small Polestar mark takes the button's place;
			-- hidden, the button still answers its key binding, like the step key.
			if text and simple() then b:Show() else b:Hide() end
			if TL.anchor then
				-- Quick Keybind Mode reads it (QuickBind's `wanted`).
				TL.anchor.wanted = text ~= nil and not simple()
				if TL.anchor.wanted then TL.anchor:Show() else TL.anchor:Hide() end
			end
			applyRows()
			-- Docked, the guide window's crosshair follows the next name.
			if TL.DK.on then ns.Fire("TARGET_AIM") end
		end)
	end

	TL.newAnchor, TL.paintTones, TL.rowNote, TL.paintCounts = newAnchor, paintTones, rowNote, paintCounts
end

-- A unit in the world (the target, the mouseover, a nameplate) named like
-- one of the target button's names (the new ones, or the ones it shows
-- while combat holds its macro): its classification marks an elite, rare
-- or boss, and its face is kept for that name. A secret value (Forever
-- hides units in combat) reads as unknown and is passed over.
local function listed(list, name)
	for i = 1, list and #list or 0 do
		if list[i] == name then return true end
	end
	return false
end

local function seeUnit(unit)
	local b = Buttons.target
	-- The plate's look, or the list's colours (beside the list the plate is off).
	if not (b and (target.list[1] or (b.aList and b.aList[1])) and (QoL.On("targetPlate") or not simple())) then return end
	local C = ns.Compat
	if not C.Readable(UnitExists and UnitExists(unit)) or C.Readable(UnitIsPlayer and UnitIsPlayer(unit)) ~= false then return end
	local name = C.Readable(UnitName and UnitName(unit))
	if not name or not (listed(target.list, name) or listed(b.aList, name)) then return end
	local changed = false
	local class = UnitClassification and C.Readable(UnitClassification(unit))
	if class and ELITE_CLASS[class] and not seenSpecial[name] then
		seenSpecial[name], changed = true, true
	end
	if not portraits[name] and SetPortraitTexture then
		SetPortraitTexture(portraitFor(b, name), unit)
		changed = true
	end
	if changed then
		paintTarget(b)
		for i = 1, #TL.rows do TL.paintTones(TL.rows[i]) end
	end
end
Buttons.SeeUnit = seeUnit

-- The units there are now: a new list's names may already be in sight.
local function seeAll()
	seeUnit("target")
	seeUnit("mouseover")
	local NP = C_NamePlate
	local plates = NP and NP.GetNamePlates and NP.GetNamePlates()
	for i = 1, plates and #plates or 0 do
		local unit = plates[i].namePlateUnitToken or (plates[i].UnitFrame and plates[i].UnitFrame.unit)
		if type(unit) == "string" then seeUnit(unit) end
	end
end

ns.RegisterEvent("PLAYER_TARGET_CHANGED", function() seeUnit("target") end)
ns.RegisterEvent("UPDATE_MOUSEOVER_UNIT", function() seeUnit("mouseover") end)
ns.RegisterEvent("NAME_PLATE_UNIT_ADDED", function(_, unit) if type(unit) == "string" then seeUnit(unit) end end)

local function targetTooltip(b, tip)
	tip:SetText(L["Target"])
	if not simple() then
		tip:AddLine(L["Targets the first name in the list that is close. Click a name to target that one."], 1, 1, 1, true)
		if Buttons.PingLine() then tip:AddLine(L["Right-click: target and ping for your group."], 1, 1, 1, true) end
		local hint = TL.DK.hint()
		if hint then tip:AddLine(hint, 0.6, 0.6, 0.6) end
		return
	end
	local T = Theme()
	local plate = QoL.On("targetPlate")
	for i = 1, #target.list do
		local r, g, bl = 1, 1, 1
		if plate and T and T.Color then
			local _, tone = Buttons.TargetLook(target.verbs[i], target.list[i], target.ids[i], target.marks[i])
			r, g, bl = T.Color(tone)
		end
		tip:AddLine(target.list[i], r, g, bl)
	end
	local tipIcon = target.list[1] and markSetting(targetKind())
	if QoL.On("markTarget") and tipIcon and tipIcon ~= "none" then
		local right, icon = Buttons.MarkRight(), tipIcon
		icon = icon == "cycle" and L["a new icon each press"]
			or ("|TInterface\\TargetingFrame\\UI-RaidTargetingIcon_" .. icon .. ":0|t " .. (_G["RAID_TARGET_" .. icon] or icon))
		if right == "set" then
			tip:AddLine(string.format(L["Marks it with %s."], icon), 0.6, 0.6, 0.6, true)
		elseif right == "free" then
			tip:AddLine(string.format(L["Marks it with %s if it has no icon yet: you don't lead the party."], icon), 0.6, 0.6, 0.6, true)
		else
			tip:AddLine(L["Marks nothing: in a raid only the leader and assistants set icons."], 0.6, 0.6, 0.6, true)
		end
	end
	if Buttons.PingLine() then tip:AddLine(L["Right-click: target and ping for your group."], 1, 1, 1, true) end
	tip:AddLine(TL.DK.hint("next"), 0.6, 0.6, 0.6)
end

---------------------------------------------------------------------------
-- Rare button
---------------------------------------------------------------------------

local rare = { list = {}, sig = nil, cycle = 1 }

local function isFounder(name)
	local R = ns.Rares
	return R and R.IsFounder and R.IsFounder(name) or false
end

-- The founder's macro: out of combat from nothing, his full name (as
-- Forever's own unit menu targets a surnamed player), then his first name
-- alone while nothing is targeted (Forever's menu falls back to it when the
-- client's regional unique names are off), then a wave: at him, or a plain
-- wave when neither matched. One click, never automatic.
function Buttons.FounderMacro(name)
	if not Buttons.MacroSafeName(name) then return nil end
	local lines = { "/cleartarget [nocombat]", "/targetexact " .. name }
	local first = name:match("^(%S+)%s")
	if first then lines[#lines + 1] = "/targetexact [noexists] " .. first end
	lines[#lines + 1] = "/wave"
	return concat(lines, "\n")
end

-- The macro for the name in front: the founder's, else the rares' from it
-- (the founder left out of their chain).
local function rareMacro(list, cycle)
	local front = list[cycle]
	if isFounder(front) then return Buttons.FounderMacro(front) end
	local rares, preferred = {}, 1
	for i = 1, #list do
		if not isFounder(list[i]) then
			rares[#rares + 1] = list[i]
			if i == cycle then preferred = #rares end
		end
	end
	return Buttons.TargetMacro(rares, preferred, nil, Buttons.PingLine())
end

local function applyRare(b)
	QoL.Secure("rare", function()
		local list = rare.list
		local text = rareMacro(list, rare.cycle)
		-- The founder's wave answers only a plain left click or key (`type1`:
		-- a modified or right click finds no action, #4987); a rare's macro
		-- keeps `type`, as before.
		local founder = text and isFounder(list[rare.cycle]) or false
		b:SetAttribute("type", (text and not founder) and "macro" or nil)
		b:SetAttribute("type1", founder and "macro" or nil)
		b:SetAttribute("macrotext", text)
		b.applied = list[rare.cycle]
		b.Label:SetText(b.applied or "")
		if text then b:Show() else b:Hide() end
	end)
end

local function rareTooltip(b, tip)
	tip:SetText(isFounder(b.applied) and L["Target and wave"] or L["Target rare"])
	for i = 1, #rare.list do tip:AddLine(rare.list[i], 1, 1, 1) end
	tip:AddLine(TL.DK.hint("next"), 0.6, 0.6, 0.6)
end

---------------------------------------------------------------------------
-- Bag button (QoL/Space.lua)
---------------------------------------------------------------------------

local bagTooltip

local function applyBag(b)
	local Space = QoL.Space
	local low = Buttons.Shown() and Space and Space.Low()
	local s = low and Space.Spare()
	local j = low and not s and Space.Junk()
	b.spare, b.junk = s or nil, j or nil
	if s then
		-- A spare bag to equip comes before any delete (#2369).
		b.Icon:SetTexture(Client.ItemIcon(s.id) or media("icon-use"))
		b.Icon:SetDesaturated(false)
		b.Count:SetText(tostring((Space.Free())))
		b.Label:SetText(L["Press to equip"])
	elseif j then
		b.Icon:SetTexture(Client.ItemIcon(j.id) or media("icon-use"))
		b.Icon:SetDesaturated(not Space.Armed())
		b.Count:SetText(tostring((Space.Free())))
		b.Label:SetText(Space.Armed() and L["Press again to delete"] or "")
	end
	QoL.Secure("bag", function()
		if b.spare or b.junk then b:Show() else b:Hide() end
	end)
	if GameTooltip and GameTooltip:GetOwner() == b then
		if s or j then
			GameTooltip:ClearLines()
			bagTooltip(b, GameTooltip)
			if ns.Theme then ns.Theme.TipDots(GameTooltip) end
			GameTooltip:Show()
		else
			GameTooltip:Hide()
		end
	end
	-- Docked, its "press again" takes the row's names' place, or gives it back.
	if TL.DK.on and relabel then relabel() end
end

function bagTooltip(b, tip)
	local Space = QoL.Space
	local j = b.junk
	local f, t = Space.Free()
	tip:SetText(L["Bag space"])
	tip:AddLine(string.format(L["Free slots: %d of %d"], f, t), 1, 1, 1)
	local s = b.spare
	if s then
		tip:AddLine(string.format(L["Spare bag: %s"], s.link or (L["Item"] .. " " .. s.id)), 1, 1, 1)
		tip:AddLine(L["Press to equip it."], 0.6, 0.6, 0.6)
	elseif j then
		tip:AddLine(string.format(L["Cheapest junk: %s (%s)"], Space.ItemText(j), j.value < math.huge and QoL.Money(j.value) or "?"), 1, 1, 1)
		tip:AddLine(L["Press twice to delete it."], 0.6, 0.6, 0.6)
	end
	local hint = TL.DK.hint()
	if hint then tip:AddLine(hint, 0.6, 0.6, 0.6) end
end

---------------------------------------------------------------------------
-- Step key
---------------------------------------------------------------------------

-- One clicked guide name, using the target button's macro and mark settings.
-- The view's chosen NPC wins over the raw goal;
-- collect subjects are items, so only their chosen or named NPC source can
-- be targeted. No world-wide dropper lookup or other goal is consulted.
function Buttons.GuideNameMacro(goal, raw)
	if not QoL.On("guideNameTarget") or type(goal) ~= "table" then return nil end
	raw = type(raw) == "table" and raw or goal
	local t = goal.t
	if t ~= "kill" and t ~= "collect" and not NPC_VERBS[t] then return nil end
	local N = ns.Names
	-- Keep a chosen name with its chosen ID: an unnamed/raw candidate must
	-- not replace the view's named candidate with another localized NPC.
	local chosen = goal.npc ~= nil or goal.npcName ~= nil
	local npc, name
	if chosen then npc, name = goal.npc, goal.npcName else npc, name = raw.npc, raw.npcName end
	name = (npc and N and N.Npc and N.Npc(npc)) or name
	if chosen and not name and t ~= "kill" then return nil end
	if not name then
		-- A quest-log line names no creature (#4500, as in addGoalNames).
		if t == "kill" and not (raw.logLine or goal.logLine) then
			name = goal.subject or raw.target
		elseif t == "collect" then
			local source = goal.source
			if type(source) == "table" then
				if source.kind == "npc" then name = source.name end
			elseif raw.from and (raw.fromKind == nil or raw.fromKind == "npc") then
				name = (raw.fromId and N and N.Npc and N.Npc(raw.fromId)) or raw.from
			end
		end
	end
	if not Buttons.MacroSafeName(name) then return nil end
	local kind = (t == "kill" or t == "collect") and "mob" or "npc"
	-- A kill's side (`npcFaction`) goes with its own NPC: the raw goal's
	-- only for the raw goal's NPC.
	local side = goal.npcFaction
	if side == nil and npc == raw.npc then side = raw.npcFaction end
	local macro = Buttons.TargetMacro({ name }, 1, Buttons.MarkLine(kind), nil, nil, Buttons.KillVerb(t, side))
	-- TargetMacro drops extra names to fit; a single long name cannot be trimmed.
	if not macro or #macro > MACRO_LIMIT then return nil end
	return macro, name, kind
end

-- The first open goal the step key can use with the given optional flag.
-- -> "item", itemID | "target", names, verbs, sides (the reused
-- TargetNames lists) | "npc", name, verb | nil. StepAction checks the
-- route's own goals before optional ones, in guide order within each group.
local function stepGoal(view, raw, goals, optional)
	for g = 1, #goals do
		local gv = goals[g]
		local rg = raw and raw[g] or gv
		local isOptional = (rg.optional or gv.optional) and true or false
		if isOptional == optional and QoL.Open(gv) then
			local t = gv.t
			if t == "use" then
				local item = gv.item or rg.item
				if item and Client.ItemCount(item) > 0 and not onTaxi() then return "item", item end
			elseif t == "hearth" then
				if canHearth() then return "item", Client.HEARTHSTONE end
			elseif t == "kill" or t == "collect" then
				-- This goal's own mobs decide; the key then cycles all the step's.
				if #Buttons.TargetNames({ goals = { gv } }, { rg }) > 0 then
					local names, verbs, _, _, _, sides = Buttons.TargetNames(view, raw)
					return "target", names, verbs, sides
				end
			elseif NPC_VERBS[t] then
				-- A name that is not MacroSafeName is passed over, like no name.
				local name = gv.npcName or rg.npcName
				if Buttons.MacroSafeName(name) then return "npc", name, t end
			end
		end
	end
end

local stepNames, stepSeen = {}, {}
-- The step key's names' verbs and sides (fields, not locals: the file is at
-- Lua's local limit).
Buttons.stepVerbs, Buttons.stepSides = {}, {}
-- What the step key does now. view, raw: QoL.CurrentStep()'s, when the
-- caller has them. -> "item", itemID | "spell", spellID | "target", names
-- (reused list), the one NPC's name among them or nil, the names' verbs and
-- sides | "npc", name | "disenchant", the bag entry (QoL/DisenchantBag.lua)
-- | nil. The route's own goals come first, in guide order, then the optional
-- ones, so an optional accept never takes the key.
function Buttons.StepAction(view, raw)
	-- The open flight map's marked node first: the press flies there.
	local F = QoL.Flight
	local slot = F and F.TakeSlot and F.TakeSlot()
	if slot then return "fly", slot end
	if not view then view, raw = QoL.CurrentStep() end
	local goals = view and view.goals or {}
	local kind, value, verbs, sides
	if view then kind, value, verbs, sides = stepGoal(view, raw, goals, false) end
	-- The route's teleport or hearth, once off cooldown (Buttons.RouteCast), before the step's mobs and NPCs: they
	-- are where it leads. A use goal's item and a guide hearth goal keep the key. With no step, the route's cast alone.
	if kind ~= "item" then
		local cast, id, castReady = Buttons.RouteCast()
		if cast and castReady then kind, value = cast, id end
	end
	if not view then return kind, value end
	if not kind then kind, value, verbs, sides = stepGoal(view, raw, goals, true) end
	if not kind and not onTaxi() then
		local item = Buttons.ChooseQuestItem(view, raw)
		if item then kind, value = "item", item end
	end
	-- An Enchanting guide's disenchanting step: the first green item in the bags.
	if not kind then
		local DB = QoL.DisenchantBag
		local de = DB and DB.Offer(view)
		if de then kind, value = "disenchant", de end
	end
	-- Targeting, or with nothing else to do: the While you're here rows' mobs
	-- after the step's own names (#1316; Buttons.HereNames, the target
	-- button's own helpers). An NPC: the rows' mobs after it, or before it
	-- while the player is beyond the While you're here radius of the step's
	-- NPCs (#1623). An item or the Hearthstone keeps the key.
	if (kind == "target" or kind == "npc" or not kind) and ns.Get("behavior.whileHereStepKey") then
		wipe(stepNames)
		wipe(stepSeen)
		wipe(Buttons.stepVerbs)
		wipe(Buttons.stepSides)
		local npc = kind == "npc" and value or nil
		if npc then
			stepNames[1], Buttons.stepVerbs[1], stepSeen[npc] = npc, verbs, true
		else
			for i = 1, kind and #value or 0 do
				stepNames[i], Buttons.stepVerbs[i], Buttons.stepSides[i], stepSeen[value[i]] = value[i], verbs[i], sides[i], true
			end
		end
		local before = #stepNames
		local here, hereVerbs, _, _, hereSides = Buttons.HereNames()
		for i = 1, #here do
			if not stepSeen[here[i]] then
				stepSeen[here[i]] = true
				stepNames[#stepNames + 1] = here[i]
				Buttons.stepVerbs[#stepNames], Buttons.stepSides[#stepNames] = hereVerbs[i], hereSides[i]
			end
		end
		if npc and #stepNames > before then
			npcSpots(goals, raw, #goals)
			local far = npcsFar()
			farWatch = far
			if far then moveBehind(1, before, #stepNames, stepNames, Buttons.stepVerbs, Buttons.stepSides) end
			return "target", stepNames, npc, Buttons.stepVerbs, Buttons.stepSides
		end
		if not npc and #stepNames > 0 then return "target", stepNames, nil, Buttons.stepVerbs, Buttons.stepSides end
	end
	return kind, value, nil, kind == "target" and verbs or nil, kind == "target" and sides or nil
end

-- npc: the one NPC's name in a "target" list (Buttons.StepAction), or nil.
local step = { kind = nil, value = nil, list = {}, npc = nil, sig = nil, cycle = 1 }
-- The mark each kind of step key press puts on.
local STEP_MARK = { target = "mob", npc = "npc" }

-- The mark the step key's next press puts on: in a "target" list, the kind
-- of the name it tries first.
local function stepKind(i)
	if step.kind == "target" then
		i = i or step.cycle
		return step.list[i] == step.npc and "npc" or "mob", Buttons.KillVerb(step.verbs[i], step.sides[i])
	end
	return STEP_MARK[step.kind]
end

local function applyStep(b)
	QoL.Secure("step", function()
		local text, pingText, item, spell, de
		if step.kind == "target" then
			-- A fallback of the other kind takes its own kind's mark (#2152); the
			-- right click's macro pings both kinds, the left one with "Ping what
			-- they target" (Buttons.QuestPingLine).
			local qping, ping = Buttons.QuestPingLine(), Buttons.PingLine()
			text = Buttons.MarkedMacro(step.list, step.cycle, stepKind, qping)
			pingText = (ping and ping ~= qping) and Buttons.MarkedMacro(step.list, step.cycle, stepKind, ping) or text
			Buttons.SetPress(b, step.list, stepKind, text, pingText)
		elseif step.kind == "npc" then
			local qping, ping = Buttons.QuestPingLine(), Buttons.PingLine()
			local npcMark = Buttons.MarkLine("npc")
			local npcList = step.npcList or {}
			step.npcList = npcList
			npcList[1] = step.value
			text = Buttons.TargetMacro(npcList, 1, npcMark, qping)
			pingText = (ping and ping ~= qping) and Buttons.TargetMacro(npcList, 1, npcMark, ping) or text
			Buttons.SetPress(b, npcList, "npc", text, pingText)
		elseif step.kind == "item" then
			item = "item:" .. step.value
		elseif step.kind == "spell" then
			local P = ns.Nav and ns.Nav.prompts
			spell = P and P.SpellName and P.SpellName(step.value) or step.value
		elseif step.kind == "disenchant" then
			de = step.value
			text = QoL.DisenchantBag.Macro(de)
		end
		if step.kind ~= "target" and step.kind ~= "npc" then Buttons.SetPress(b, nil, nil, nil) end
		-- An item, the Hearthstone or the route's teleport has no ping: type2 stays empty and a right
		-- click does what the left one does.
		Buttons.SetMacros(b, text, pingText)
		if item then b:SetAttribute("type", "item") elseif spell then b:SetAttribute("type", "spell") end
		b:SetAttribute("item", item)
		b:SetAttribute("spell", spell)
		b.aList, b.aNpc, b.aKind, b.aCycle = step.list, step.npc, step.kind, step.cycle
		b.psDisenchant = de
	end)
end

---------------------------------------------------------------------------
-- Wiring
---------------------------------------------------------------------------

local itemButton, hearthButton, targetButton, rareButton, stepButton, bagButton

---------------------------------------------------------------------------
-- The step key's interact stage (qol.stepInteract, off by default)
---------------------------------------------------------------------------

-- The quest window open now ("detail", "progress", "complete") and its quest.
local questWin, questWinQuest
-- The quest frame's button each stage presses (Blizzard's QuestFrame).
local QUEST_BUTTONS = { accept = "QuestFrameAcceptButton", continue = "QuestFrameCompleteButton", complete = "QuestFrameCompleteQuestButton" }
local STEP_BINDING = "CLICK PolestarStepButton:LeftButton"

-- An open goal of the step for which test(view goal, raw goal) holds.
local function openGoal(view, raw, test)
	local goals = view.goals or {}
	for g = 1, #goals do
		if QoL.Open(goals[g]) and test(goals[g], raw and raw[g] or goals[g]) then return goals[g] end
	end
	return nil
end

-- What the step key's next press does in place of its own action, or nil:
-- in a quest window of the live step's quest, "accept" (its accept),
-- "continue" or "complete" (its turn-in; with several rewards to choose
-- from, the player picks); else "interact" while the target is the live
-- step's NPC, or the corpse of one of its mobs (loot). Only with the
-- setting, the client's interact binding (BINDING_NAME_INTERACTTARGET), the
-- live step on screen, and never with the gamepad interface.
function Buttons.InteractStage(view, raw)
	if not (QoL.On("stepInteract") and BINDING_NAME_INTERACTTARGET) or ns.GamepadUI() then return nil end
	if not view then view, raw = QoL.CurrentStep() end
	local E = ns.Engine
	if not view or (E and E.GetLiveStep and E.GetLiveStep() ~= E.GetStepIndex()) then return nil end
	if questWin then
		local q = questWinQuest
		if questWin == "detail" then
			return openGoal(view, raw, function(gv) return gv.t == "accept" and gv.quest == q end) and "accept" or nil
		end
		if not openGoal(view, raw, function(gv) return gv.t == "turnin" and gv.quest == q end) then return nil end
		if questWin == "progress" then return "continue" end
		return (GetNumQuestChoices and GetNumQuestChoices() or 0) <= 1 and "complete" or nil
	end
	if not (UnitExists and UnitExists("target")) or (UnitIsPlayer and UnitIsPlayer("target")) then return nil end
	-- A secret name (Forever's combat restrictions) reads as unknown: comparing
	-- one throws (#1182); the NPC id still matches.
	local name = ns.Compat.Readable(UnitName and UnitName("target"))
	if UnitIsDead and UnitIsDead("target") then
		local list = Buttons.TargetNames(view, raw)
		for i = 1, #list do
			if list[i] == name then return "interact" end
		end
		return nil
	end
	if UnitCanAttack and UnitCanAttack("player", "target") then return nil end
	local npc = ns.Compat.GetNpcID("target")
	return openGoal(view, raw, function(gv, rg)
		return NPC_VERBS[gv.t] and ((npc ~= nil and (gv.npc or rg.npc) == npc) or (name ~= nil and (gv.npcName or rg.npcName) == name))
	end) and "interact" or nil
end

-- The step key's keys bound over to the stage's action (override bindings
-- owned by the step button), or back to the step key; out of combat only.
local interactSig = ""
local function applyInteract(stage)
	if not stage and interactSig == "" then return end
	local keys = { GetBindingKey and GetBindingKey(STEP_BINDING) }
	local sig = stage and (stage .. "\n" .. concat(keys, "\n")) or ""
	if sig == interactSig or not stepButton then return end
	QoL.Secure("stepInteract", function()
		interactSig = sig
		ClearOverrideBindings(stepButton)
		if not stage then return end
		for i = 1, #keys do
			if stage == "interact" then
				SetOverrideBinding(stepButton, true, keys[i], "INTERACTTARGET")
			elseif _G[QUEST_BUTTONS[stage]] then
				SetOverrideBindingClick(stepButton, true, keys[i], QUEST_BUTTONS[stage], "LeftButton")
			end
		end
	end)
end
local refreshInteract = QoL.Coalesce(function() applyInteract(Buttons.InteractStage()) end)

for event, kind in pairs({ QUEST_DETAIL = "detail", QUEST_PROGRESS = "progress", QUEST_COMPLETE = "complete", QUEST_FINISHED = false }) do
	ns.RegisterEvent(event, function()
		questWin = kind or nil
		questWinQuest = kind and GetQuestID and GetQuestID() or nil
		refreshInteract()
	end)
end
for _, event in ipairs({ "PLAYER_TARGET_CHANGED", "PLAYER_REGEN_ENABLED", "UPDATE_BINDINGS", "LOOT_CLOSED" }) do
	ns.RegisterEvent(event, refreshInteract)
end

-- Every targeting entry point shares one mark cycle. Prepared secure macros
-- change only when safe; guide name overlays listen for the new selection.
function Buttons.AdvanceMark(kind)
	if not nextMark(kind) then return false end
	if targetButton then applyTarget(targetButton) end
	if stepButton then applyStep(stepButton) end
	ns.Fire("QOL_TARGET_MARK_CHANGED", kind)
	return true
end

-- While the target button's or the step key's names hold the step's NPCs
-- and the While you're here rows' mobs (farWatch set by them), a check each
-- second: crossing the radius re-orders them (#1623).
local FAR_POLL = 1
local farTicker, farWatched

-- A route cast on its cooldown (Buttons.RouteCast's seconds left): one
-- refresh as it comes ready. The cooldown's end has no event of its own.
local watchReady
do
	local readyAt -- GetTime() the refresh is set for
	function watchReady(left)
		if not left then return end
		local now = GetTime()
		local at = now + left
		if readyAt and readyAt > now and readyAt <= at + 0.05 then return end
		readyAt = at
		ns.After(left + 0.05, function()
			readyAt = nil
			Buttons.Refresh()
		end)
	end
end

TL.fullDirty = true
TL.bagDirty = false
TL.snap = nil

function TL.countProgress(p)
	return type(p) == "table" and (p.kind == "count" or p.kind == "shared") and p or nil
end

function TL.findOtherProgress(E, ps, pg)
	if not E then return nil end
	if E.GetAlong then
		for _, s in ipairs(E.GetAlong()) do
			for _, gv in ipairs(s.goals) do
				if gv.step == ps and gv.index == pg then return TL.countProgress(gv.progress) end
			end
		end
	end
	if E.GetWhileHereList then
		for _, v in ipairs(E.GetWhileHereList()) do
			if v.step == ps and v.index == pg then return TL.countProgress(v.progress) end
		end
	end
	return nil
end

-- Count-only fast path: when the guide, step, goal completion statuses and
-- structural state are unchanged, only repaint changed objective counts and
-- skip TargetNames / StepAction / macro / interact rebuilds.
function TL.tryFastRefresh()
	local snap = TL.snap
	if TL.fullDirty or not snap then return false end
	local view, raw = QoL.CurrentStep(true)
	if not view then return false end
	local guideShown = Buttons.Shown()
	if guideShown ~= snap.guideShown then return false end
	local E = ns.Engine
	local g = E and E.GetGuide and E.GetGuide()
	local guideId = g and g.id or false
	local stepIdx = view.index or (E and E.GetStepIndex and E.GetStepIndex()) or false
	local liveIdx = (E and E.GetLiveStep and E.GetLiveStep()) or false
	if guideId ~= snap.guideId or stepIdx ~= snap.stepIdx or liveIdx ~= snap.liveIdx then return false end
	if onTaxi() ~= snap.onTaxi then return false end
	if farWatched ~= nil and npcsFar() ~= farWatched then return false end
	if QoL.On("stepInteract") and UnitExists and UnitExists("target") and UnitIsDead and UnitIsDead("target") then return false end
	local goals = view.goals
	local gn = goals and #goals or 0
	if gn ~= snap.goalN then return false end
	local C = ns.Compat
	for i = 1, gn do
		local gv = goals[i]
		local ready = gv.quest ~= nil and C.IsQuestReadyForTurnIn(gv.quest) or false
		if gv.t ~= snap.goalTypes[i] or gv.status ~= snap.goalStatuses[i] or ready ~= snap.goalReady[i] then return false end
	end
	local an = 0
	if E and E.GetAlong then
		for _, s in ipairs(E.GetAlong()) do
			for _, gv in ipairs(s.goals) do
				an = an + 1
				if an > snap.alongN or gv.step ~= snap.alongSteps[an] or gv.index ~= snap.alongGoals[an] or gv.status ~= snap.alongStatuses[an] then return false end
			end
		end
	end
	if an ~= snap.alongN then return false end
	local hn = 0
	if E and E.GetWhileHereList then
		for _, v in ipairs(E.GetWhileHereList()) do
			hn = hn + 1
			if hn > snap.hereN or v.step ~= snap.hereSteps[hn] or v.index ~= snap.hereGoals[hn] or v.status ~= snap.hereStatuses[hn] then return false end
		end
	end
	if hn ~= snap.hereN then return false end
	if TL.bagDirty then
		local DT = ns.UI and ns.UI.DungeonTracker
		local runItem = DT and DT.UseItem and DT.UseItem() or nil
		local itemOn = QoL.On("itemButton") and (guideShown or runItem ~= nil) and not onTaxi()
		local item = itemOn and (guideShown and view and Buttons.ChooseQuestItem(view, raw) or runItem) or nil
		local DB = QoL.DisenchantBag
		local de = itemOn and guideShown and not item and DB and DB.Offer(view) or nil
		local QL = QoL.QuestLoot
		local loot = itemOn and not item and not de and QL and QL.Current() or nil
		local hearthOn = QoL.On("hearthButton") and guideShown
		local wantsHearth = hearthOn and view and Buttons.WantsHearth(view) or false
		if itemOn ~= snap.itemOn or item ~= snap.item or de ~= snap.de or loot ~= snap.loot
			or hearthOn ~= snap.hearthOn or wantsHearth ~= snap.wantsHearth then
			return false
		end
		applyBag(bagButton)
		TL.bagDirty = false
	end
	for _, info in pairs(target.info) do
		local ps, pg = info.progStep or info.step, info.progGoal or info.goal
		if ps and pg then
			if ps == stepIdx then
				local gv = goals and goals[pg]
				info.progress = gv and TL.countProgress(gv.progress) or nil
			else
				info.progress = TL.findOtherProgress(E, ps, pg)
			end
		end
	end
	TL.paintCountsChanged()
	return true
end

function TL.saveSnap(view, guideShown, itemOn, item, de, loot, hearthOn, wantsHearth)
	if not view then
		TL.snap = nil
		return
	end
	local snap = TL.snap
	if not snap then
		snap = {
			goalTypes = {}, goalStatuses = {}, goalReady = {},
			alongSteps = {}, alongGoals = {}, alongStatuses = {},
			hereSteps = {}, hereGoals = {}, hereStatuses = {},
		}
		TL.snap = snap
	end
	local E = ns.Engine
	local g = E and E.GetGuide and E.GetGuide()
	snap.guideId = g and g.id or false
	snap.stepIdx = view.index or (E and E.GetStepIndex and E.GetStepIndex()) or false
	snap.liveIdx = (E and E.GetLiveStep and E.GetLiveStep()) or false
	snap.guideShown = guideShown
	snap.onTaxi = onTaxi()
	snap.itemOn, snap.item, snap.de, snap.loot = itemOn, item, de, loot
	snap.hearthOn, snap.wantsHearth = hearthOn, wantsHearth
	local goals = view.goals
	local gn = goals and #goals or 0
	snap.goalN = gn
	local C = ns.Compat
	for i = 1, gn do
		local gv = goals[i]
		snap.goalTypes[i], snap.goalStatuses[i] = gv.t, gv.status
		snap.goalReady[i] = gv.quest ~= nil and C.IsQuestReadyForTurnIn(gv.quest) or false
	end
	local an = 0
	if E and E.GetAlong then
		for _, s in ipairs(E.GetAlong()) do
			for _, gv in ipairs(s.goals) do
				an = an + 1
				snap.alongSteps[an], snap.alongGoals[an], snap.alongStatuses[an] = gv.step, gv.index, gv.status
			end
		end
	end
	snap.alongN = an
	local hn = 0
	if E and E.GetWhileHereList then
		for _, v in ipairs(E.GetWhileHereList()) do
			hn = hn + 1
			snap.hereSteps[hn], snap.hereGoals[hn], snap.hereStatuses[hn] = v.step, v.index, v.status
		end
	end
	snap.hereN = hn
end

local function refresh()
	if not itemButton then return end
	if TL.tryFastRefresh() then return end
	TL.fullDirty, TL.bagDirty = false, false
	-- One view of the current step for all three buttons.
	local view, raw = QoL.CurrentStep(true)
	farWatch = nil
	local guideShown = Buttons.Shown() -- the guide window's, or kept without it (qol.hideButtonsWithGuide)
	-- Inside a dungeon, the dungeon tracker's quest item (UI/DungeonTracker.lua)
	-- when the step has none: it shows while the tracker does, the guide
	-- window waiting out the dungeon or not.
	local DT = ns.UI and ns.UI.DungeonTracker
	local runItem = DT and DT.UseItem and DT.UseItem() or nil
	-- The step's item first; with none, a quest starter from the bags, glowing.
	-- Never on a taxi: the client refuses item spells there (#1583).
	-- With no item, an Enchanting guide's disenchant (DisenchantBag.Offer); then a quest starter from the bags.
	local itemOn = QoL.On("itemButton") and (guideShown or runItem ~= nil) and not onTaxi()
	local item = itemOn and (guideShown and view and Buttons.ChooseQuestItem(view, raw) or runItem) or nil
	local DB = QoL.DisenchantBag
	local de = itemOn and guideShown and not item and DB and DB.Offer(view) or nil
	local QL = QoL.QuestLoot
	local loot = itemOn and not item and not de and QL and QL.Current() or nil
	applyItem(itemButton, item or loot, loot, nil, de)
	-- The Hearthstone's slot: a guide hearth goal first, else the route's current cast (Buttons.RouteCast).
	local hearthOn = QoL.On("hearthButton") and guideShown
	local wantsHearth = hearthOn and view and Buttons.WantsHearth(view) or false
	local cast, castID, _, castLeft = Buttons.RouteCast()
	if wantsHearth then
		applyItem(hearthButton, Client.HEARTHSTONE)
	elseif hearthOn and cast then
		applyItem(hearthButton, cast == "item" and castID or nil, nil, cast == "spell" and castID or nil)
	else
		applyItem(hearthButton, nil)
	end
	-- A route cast on its cooldown: refreshed as it comes ready, so the step key takes it and the button shows ready.
	watchReady(castLeft)

	-- The list shows qol.targetRows names; the single button, the step key
	-- and the interact stage keep MAX_NAMES.
	local cap = not simple() and ns.Get("qol.targetRows") or MAX_NAMES
	local list, verbs, ids, marks, more, sides
	if QoL.On("targetButton") and guideShown and view then list, verbs, ids, marks, more, sides = Buttons.TargetNames(view, raw, true, true, cap, true) else list = TL.EMPTY end
	-- The mark settings and who may mark (Buttons.MarkRight) are part of both
	-- signatures, so changing one re-applies; so is the left click's ping
	-- (Buttons.QuestPingLine), on or off.
	local mark = QoL.On("markTarget") and (markSetting("mob") .. " " .. markSetting("npc") .. " " .. tostring(Buttons.MarkRight()) .. "\n") or ""
	mark = mark .. (Buttons.QuestPingLine() or "") .. "\n"
	local namesSig = concat(list, "\n")
	-- The list's portraits and notes too, so new data re-applies.
	local parts, sigInfo = wipe(TL.sigParts), wipe(TL.sigInfo)
	parts[1], parts[2] = simple() and "simple" or "list", mark
	for i = 1, #list do
		local info = Buttons.TargetInfo(list[i])
		sigInfo[i] = info
		local drop = info and info.dropGoal
		-- Its verb, mark and id too: a name that turns from an NPC goal's into a
		-- mob's (or an elite) takes the other mark, ping and colour.
		parts[#parts + 1] = list[i] .. "\t" .. tostring(info and info.npc) .. "\t" .. tostring(TL.rowNote(info))
			.. "\t" .. tostring(verbs and verbs[i]) .. "\t" .. tostring(marks and marks[i]) .. "\t" .. tostring(ids and ids[i]) .. "\t" .. tostring(sides and sides[i])
			-- And the names of its goal that took no row: its row tries them (#4126),
			-- or targets them by their first word (TL.group, #4842).
			.. "\t" .. concat(more[i], ",") .. "\t" .. tostring(TL.group[i])
			.. (drop and ("\t" .. drop.quest .. ":" .. drop.item .. ":" .. tostring(drop.line)) or "")
	end
	local sig = concat(parts, "\n")
	if sig ~= target.sig then
		target.sig = sig
		local copy, cv, ci, cm, cs, info, cmore = {}, {}, {}, {}, {}, {}, {}
		target.group = {}
		for i = 1, #list do
			copy[i], cv[i], ci[i], cm[i], cs[i] = list[i], verbs[i], ids[i], marks[i], sides[i]
			target.group[i] = TL.group[i] or false
			info[list[i]] = sigInfo[i]
			-- The names its row tries after it, each with its mark.
			cmore[i] = {}
			for k = 1, #more[i] do
				local n = more[i][k]
				cmore[i][k] = { n, TL.moreMark[i][k] }
				info[n] = info[n] or Buttons.TargetInfo(n)
			end
		end
		target.list, target.verbs, target.ids, target.marks, target.sides, target.info, target.more = copy, cv, ci, cm, cs, info, cmore
		target.cycle = 1
		-- The optional chat note, once per new set of names (not for a mark setting).
		if namesSig ~= target.namesSig then
			target.namesSig = namesSig
			if #copy > 0 and QoL.On("targetAnnounce") then ns.Print(L["Targeting: %s"]:format(concat(copy, ", "))) end
		end
		applyTarget(targetButton)
		seeAll()
	else
		-- Counts change with every kill and loot, and a drop chance can arrive
		-- with the QuestDB after the rows: not in the signature (the count is
		-- painted in combat too, the chance read by the tooltip).
		-- The list's own records: a row shares its name's record while it shows
		-- this list (applyRows), and keeps an older one while a fight holds it on
		-- an earlier step, so that one is left as it was.
		for name, info in pairs(target.info) do
			local fresh = Buttons.TargetInfo(name)
			if fresh then info.progress, info.chance, info.dropGoal = fresh.progress, fresh.chance, fresh.dropGoal end
		end
		TL.paintCountsChanged()
	end
	if QoL.QuestDrops then QoL.QuestDrops.SetTargets(not simple() and target.info or nil) end
	if QoL.UpdateTargetAccountMacro then QoL.UpdateTargetAccountMacro(view, raw) end

	-- Not tied to the step: a rare can turn up on any of them.
	local R = ns.Rares
	local rares = QoL.On("rareButton") and guideShown and R and R.Nearby and R.Nearby() or TL.EMPTY
	local raresSig = concat(rares, "\n")
	if raresSig ~= rare.sig then
		rare.sig = raresSig
		local copy = {}
		for i = 1, #rares do
			if Buttons.MacroSafeName(rares[i]) then copy[#copy + 1] = rares[i] end
		end
		rare.list = copy
		rare.cycle = 1
		applyRare(rareButton)
	end

	local kind, value, npc, verbs, sides = Buttons.StepAction(view, raw)
	local stepSideSig = ""
	if kind == "target" and #value > 0 then
		local sp = wipe(TL.stepSideParts)
		for i = 1, #value do sp[i] = "\t" .. tostring(sides[i]) end
		stepSideSig = concat(sp)
	end
	local stepSig = mark .. (kind == "target" and ("target\n" .. tostring(npc) .. "\n" .. concat(value, "\n") .. "\t" .. concat(verbs, "\n") .. stepSideSig)
		or (tostring(kind) .. "\n" .. (kind == "disenchant" and DB.Macro(value) or tostring(value))))
	if stepSig ~= step.sig then
		step.sig, step.kind, step.npc, step.cycle = stepSig, kind, npc, 1
		local copy, cv, cs = {}, {}, {}
		if kind == "target" then
			for i = 1, #value do copy[i], cv[i], cs[i] = value[i], verbs[i], sides[i] end
		else
			step.value = value
		end
		step.list, step.verbs, step.sides = copy, cv, cs
		applyStep(stepButton)
	end
	farWatched = farWatch
	if farWatch ~= nil and not farTicker then
		farTicker = ns.NewTicker(FAR_POLL, function()
			if farWatched ~= nil and npcsFar() ~= farWatched then Buttons.Refresh() end
		end)
	elseif farWatch == nil and farTicker then
		farTicker:Cancel()
		farTicker = nil
	end
	applyInteract(Buttons.InteractStage(view, raw))

	applyBag(bagButton)
	TL.saveSnap(view, guideShown, itemOn, item, de, loot, hearthOn, wantsHearth)
end
local refreshSoon, refreshOnLog = QoL.Coalesce(refresh)
function TL.refreshFullSoon()
	TL.fullDirty = true
	refreshSoon()
end
function TL.refreshBagSoon()
	TL.bagDirty = true
	refreshSoon()
end
Buttons.Refresh = function()
	TL.fullDirty = true
	return refresh()
end
local function repaintItems()
	if not itemButton then return end
	if itemButton.itemID then paintItem(itemButton) end
	if hearthButton.itemID then paintItem(hearthButton) elseif hearthButton.spellID then paintSpell(hearthButton) end
end

local function create()
	if itemButton then return end
	-- Not named: the client's layout cache would save it as well.
	holder = CreateFrame("Frame", nil, UIParent)
	holder:SetSize(SIZE, SIZE)
	holder:SetMovable(true)
	holder:SetClampedToScreen(true)
	itemButton = newItemButton("PolestarQuestItemButton", "item")
	hearthButton = newItemButton("PolestarHearthButton", "hearth")
	-- A starter clicked on the button has been read: the next one takes its place.
	itemButton:HookScript("PostClick", ns.Hook("click Buttons itemButton PostClick", function(self, _, down)
		if down or self.dragging then return end
		local id = self.itemID
		if id and id == self.glowID and QoL.QuestLoot then QoL.QuestLoot.Used(id) end
	end))
	itemButton:HookScript("PreClick", ns.Hook("click Buttons itemButton PreClick", Buttons.CheckDisenchant))
	targetButton = newButton("PolestarTargetButton", "target", targetTooltip)
	targetButton:HookScript("PostClick", ns.Hook("click Buttons targetButton PostClick", function(self, _, down)
		if down or self.dragging then return end
		-- Only the single button moves to the next name; the list keeps its order.
		local n = simple() and #target.list or 0
		-- The mark of the kind the press found, which can be a fallback of the other kind (#2152).
		local kind = NPC_VERBS[self.aVerbs and self.aVerbs[Buttons.AcquiredIndex(self)]] and "npc" or "mob"
		if n > 1 then target.cycle = target.cycle % n + 1 end
		local marked = Buttons.AdvanceMark(kind)
		if n > 1 and not marked then applyTarget(targetButton) end
	end))
	Buttons.WireCycle(targetButton)
	rareButton = newButton("PolestarRareButton", "rare", rareTooltip)
	rareButton:HookScript("PostClick", ns.Hook("click Buttons rareButton PostClick", function(self, button, down)
		-- A wave's mark lasts from its press to that press's release only.
		if down then self.psWaved = nil end
		-- The founder's wave ran on the press or the release, as the secure
		-- handler picks it (useOnKeyDown, else ActionButtonUseKeyDown): that
		-- one event, from a plain left click or the key, out of combat.
		if not self.dragging and button == "LeftButton" and isFounder(self.applied) and not QoL.InLockdown()
			and not (IsModifierKeyDown and IsModifierKeyDown()) then
			local onDown = self:GetAttribute("useOnKeyDown")
			if onDown == nil then
				local get = (C_CVar and C_CVar.GetCVarBool) or GetCVarBool
				onDown = get and get("ActionButtonUseKeyDown") or false
			end
			local R = ns.Rares
			if (onDown and true or false) == (down and true or false) and R and R.FounderWaved then
				R.FounderWaved()
				-- The list just changed under this click (when the press
				-- waved, it is rebuilt before the release comes): the release
				-- doesn't move the cycle on, so the first rare stays in front.
				self.psWaved = true
			end
		end
		if down or self.dragging then return end
		if self.psWaved then
			self.psWaved = nil
			return
		end
		local n = #rare.list
		if n > 1 then
			rare.cycle = rare.cycle % n + 1
			applyRare(rareButton)
		end
	end))
	TL.anchor = TL.newAnchor()
	bagButton = newButton("PolestarBagButton", "bag", bagTooltip)
	bagButton:HookScript("PostClick", ns.Hook("click Buttons bagButton PostClick", function(self, _, down)
		if down or self.dragging then return end
		local Space = QoL.Space
		if Space then Space.Press() end
		applyBag(self)
	end))
	-- On its own spot, moved by its own drag (onDragStart).
	bag = bagButton
	QoL.Secure("init:bagMove", function()
		bagButton:SetMovable(true)
		bagButton:SetClampedToScreen(true)
	end)
	adoptBagPos()
	-- The step key: a binding only, never shown. Press and release both
	-- reach it and useOnKeyDown stays nil, so the player's key-down setting
	-- (ActionButtonUseKeyDown) picks which one acts: once, either way.
	stepButton = CreateFrame("Button", "PolestarStepButton", UIParent, "SecureActionButtonTemplate")
	stepButton:RegisterForClicks("LeftButtonUp", "LeftButtonDown", "RightButtonUp", "RightButtonDown")
	QoL.Secure("init:PolestarStepButton", function() stepButton:Hide() end)
	stepButton:HookScript("PreClick", ns.Hook("click Buttons stepButton PreClick", Buttons.CheckDisenchant))
	stepButton:HookScript("PostClick", ns.Hook("click Buttons stepButton PostClick", function(self, _, down)
		if down then return end
		-- No secure action while it flies: the press takes the marked node.
		if step.kind == "fly" then
			QoL.Flight.Take()
			return
		end
		local n = #step.list
		local names = step.kind == "target" and n > 1
		local kind = STEP_MARK[self.aKind]
		if self.aKind == "target" then kind = self.aList[Buttons.AcquiredIndex(self)] == self.aNpc and "npc" or "mob" end
		if names then step.cycle = step.cycle % n + 1 end
		local marked = Buttons.AdvanceMark(kind)
		if names and not marked then applyStep(self) end
	end))
	Buttons.WireCycle(stepButton)
	Buttons.item, Buttons.hearth, Buttons.target, Buttons.rare, Buttons.step, Buttons.bag = itemButton, hearthButton, targetButton, rareButton, stepButton, bagButton
	Buttons.rows, Buttons.anchor = TL.rows, TL.anchor
	set = { bagButton, hearthButton, itemButton, targetButton, rareButton }
	-- Bindable from the game's Quick Keybind Mode, shown there while hidden
	-- (the step key has no button on screen: Options > Keybindings binds it).
	local QB = QoL.QuickBind
	local useIcon = function() return media("icon-use") end
	QB.Add(itemButton, { force = true, enabled = function() return QoL.On("itemButton") end, icon = useIcon })
	QB.Add(hearthButton, { force = true, enabled = function() return QoL.On("hearthButton") end,
		icon = function() return Client.ItemIcon(Client.HEARTHSTONE) or media("icon-hearth") end })
	-- Beside the list the button is hidden and the Polestar mark in its slot
	-- binds the button's key (the first name in the list that is close).
	QB.Add(targetButton, { force = true, enabled = function() return QoL.On("targetButton") and simple() end })
	QB.Add(TL.anchor, { force = true, enabled = function() return QoL.On("targetButton") and not simple() end,
		command = "CLICK PolestarTargetButton:LeftButton", wanted = function(a) return a.wanted == true end })
	QB.Add(rareButton, { force = true, enabled = function() return QoL.On("rareButton") end })
	QB.Add(bagButton, { force = true, enabled = function() return QoL.On("bagSpace") end,
		wanted = function(b) return b.junk ~= nil end, icon = useIcon })
	-- An Above name moves when a button over it comes or goes, and the
	-- heads-up card may take another side (Buttons.Covers). Docked, the row
	-- packs again, and the guide window lays out again when the row comes or
	-- goes (the first button shown, the last one hidden).
	local function placeLabels() for i = 1, #set do placeLabel(set[i]) end end
	local function cameOrWent()
		placeLabels()
		placedSoon()
		if TL.DK.on then TL.DK.soon() end
		local any = TL.DK.anyShown()
		if any ~= TL.DK.any then
			TL.DK.any = any
			if QoL.On("buttonDock") then ns.Fire("ACTION_DOCK") end
		end
	end
	for i = 1, #set do
		set[i].psStack = set
		set[i]:HookScript("OnShow", cameOrWent)
		set[i]:HookScript("OnHide", cameOrWent)
	end
	-- Beside the list its mark stands in the target button's slot.
	TL.anchor:HookScript("OnShow", cameOrWent)
	TL.anchor:HookScript("OnHide", cameOrWent)
	TL.DK.any = TL.DK.anyShown()
	fighting = QoL.InLockdown()
	for i = 1, #set do applyAlpha(set[i]) end
	placeLabels()
	-- place() lays the names out too.
	relabel = placeLabels
	place()
end

-- The opacity in and out of combat: SetAlpha is no protected call, so it
-- changes as the fight starts.
local function combat(on)
	fighting = on
	if not set then return end
	for i = 1, #set do applyAlpha(set[i]) end
	-- The target list's rows and mark with them.
	TL.paintLooks()
end
ns.RegisterEvent("PLAYER_REGEN_DISABLED", function() combat(true) end)
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function() combat(false) end)

-- The look settings that move or size the buttons (protected: place()).
local PLACE_KEYS = {
	["qol.buttonScale"] = true, ["buttons.itemSize"] = true, ["buttons.hearthSize"] = true, ["buttons.targetSize"] = true,
	["buttons.rareSize"] = true, ["buttons.bagSize"] = true, ["buttons.spacing"] = true, ["buttons.layout"] = true,
	["buttons.listUp"] = true,
}

ns.OnLogin(function()
	if ns.LiteMode and ns.LiteMode() then return end
	create()
	refresh()
end)
ns.On("MODE_CHANGED", function(lite)
	if not lite and not itemButton and ns.IsLoggedIn() then
		create()
		refresh()
	elseif itemButton then
		TL.refreshFullSoon()
		ns.Fire("ACTION_DOCK")
	end
end)

ns.On("STEP_CHANGED", TL.refreshFullSoon)
ns.On("GUIDE_CHANGED", TL.refreshFullSoon)
ns.On("TABS_CHANGED", refreshSoon)
ns.On("STEP_UPDATED", refreshSoon)
ns.RegisterEvent("BAG_UPDATE_DELAYED", function()
	repaintItems()
	TL.refreshBagSoon()
end)
ns.On("QUEST_LOG_REFRESH", refreshOnLog)
-- The bags' green items for an Enchanting guide's disenchant (QoL/DisenchantBag.lua), and the way picked.
ns.On("DISENCHANT_BAG_CHANGED", TL.refreshFullSoon)
ns.RegisterEvent("BAG_UPDATE_COOLDOWN", repaintItems)
-- The route's teleport in the Hearthstone's slot: its cooldown's sweep, and what the step key does with it.
ns.RegisterEvent("SPELL_UPDATE_COOLDOWN", function()
	if hearthButton and hearthButton.spellID then
		paintSpell(hearthButton)
		TL.refreshFullSoon()
	end
end)
-- The route's current leg (Buttons.RouteCast), and a teleport learnt.
ns.On("ROUTE_CHANGED", TL.refreshFullSoon)
ns.On("ROUTE_ADVANCED", TL.refreshFullSoon)
ns.RegisterEvent("SPELLS_CHANGED", TL.refreshFullSoon)
-- Who may mark (Buttons.MarkRight) follows the group.
ns.RegisterEvent("GROUP_ROSTER_UPDATE", TL.refreshFullSoon)
ns.RegisterEvent("PARTY_LEADER_CHANGED", TL.refreshFullSoon)
-- The quest item and Hearthstone buttons go when a flight starts and come
-- back on landing; in combat QoL.Secure holds the change until it ends.
ns.RegisterEvent("PLAYER_CONTROL_LOST", TL.refreshFullSoon)
ns.RegisterEvent("PLAYER_CONTROL_GAINED", TL.refreshFullSoon)
ns.RegisterEvent("UPDATE_BINDINGS", function()
	if not itemButton then return end
	refreshHotkey(itemButton)
	refreshHotkey(hearthButton)
	refreshHotkey(targetButton)
	refreshHotkey(rareButton)
	refreshHotkey(bagButton)
end)
ns.On("RARE_NEARBY", TL.refreshFullSoon)
ns.On("FLIGHT_MARK_CHANGED", TL.refreshFullSoon)
ns.On("QUESTDB_LOADED", TL.refreshFullSoon)
ns.On("NAME_LEARNED", TL.refreshFullSoon)
ns.On("BAG_SPACE", TL.refreshFullSoon)
ns.On("WHILE_HERE_CHANGED", TL.refreshFullSoon)
ns.On("QUEST_LOOT_CHANGED", TL.refreshFullSoon)
ns.On("DUNGEON_RUN_CHANGED", TL.refreshFullSoon)
-- The target button names the arrow's goal first.
ns.On("WAYPOINT_CHANGED", TL.refreshFullSoon)
ns.RegisterEvent("SKILL_LINES_CHANGED", TL.refreshFullSoon)
-- A trip's NPC goes first among the names, and leaves with it (#4872).
ns.On("NAV_TRIP", TL.refreshFullSoon)
ns.On("SETTING_CHANGED", function(path)
	if not itemButton or type(path) ~= "string" then return end
	local all = path == ""
	if PLACE_KEYS[path] or path == "qol.buttonTextSide" or path == "qol.targetListStyle" or path == "qol" or path == "buttons" or all then
		place()
	end
	-- The guide window keeps the row's strip, or gives it back (a size or
	-- the scale changes its height). A whole profile's or section's change
	-- lays the window out again only when the strip it keeps is no longer
	-- the row's height: with the dock off before and after, nothing moved.
	if path == "qol.buttonDock" then
		place()
		ns.Fire("ACTION_DOCK")
	elseif path == "qol" or all or (QoL.On("buttonDock") and (PLACE_KEYS[path] or path == "buttons")) then
		local GF = ns.UI and ns.UI.GuideFrame
		local F = GF and GF.frame
		if F and (F.psDock or 0) ~= math.floor(Buttons.DockHeight(F) + 0.5) then ns.Fire("ACTION_DOCK") end
	end
	-- (And a whole profile's or section's change: path "" or "qol".)
	local section = path == "" or path == "qol"
	if path == "qol.targetCloseName" or section then TL.paintLooks() end
	if (path == "qol.targetPortraits" or section) and TL.paintFacesSoon then TL.paintFacesSoon() end
	if path:sub(1, 8) == "buttons." or path == "buttons" or path == "ui.reduceMotion" or path == "ui" or all then
		for i = 1, #set do
			paintFace(set[i])
			applyAlpha(set[i])
		end
		TL.paintLooks()
	end
	if path == "qol.buttonTextSide" or path == "qol" or path == "" then
		for i = 1, #set do placeLabel(set[i]) end
	end
	if path == "qol.targetPlate" or path == "qol" or path == "" then
		paintTarget(targetButton)
		seeAll()
	end
	if path:sub(1, 4) == "qol." or path == "qol" or path == "ui.shown" or path == "ui"
		or path == "behavior.whileHereStepKey" or path == "behavior" or path == "" then TL.refreshFullSoon() end
end)
ns.On("GUIDE_SHOWN", function() if itemButton then TL.refreshFullSoon() end end) -- an instance hide (ns.GuideShown)
-- With the window already hidden and the buttons kept (Buttons.Shown), hiding
-- Polestar or the pause changes no GUIDE_SHOWN: they take the buttons too.
ns.On("POLESTAR_HIDDEN", function() if itemButton then TL.refreshFullSoon() end end)
ns.On("POLESTAR_PAUSED", function() if itemButton then TL.refreshFullSoon() end end)
-- The guide window moved, changed size, showed or hid: a docked set
-- follows, out of combat. While the window is dragged this comes every
-- frame (now), so the row moves with it rather than after it.
ns.On("GUIDE_WINDOW_PLACED", function(now)
	if not (itemButton and (QoL.On("buttonDock") or TL.DK.on)) then return end
	if now then place() else TL.DK.soon() end
end)

-- Back to the default spots (options button): the set's and the bag button's.
function Buttons.ResetPositions()
	local s = QoL.State()
	s.buttonPos, s.bagButtonPos = nil, nil
	if itemButton then place() end
end

-- Unlock mode (UI/Movers.lua): the holder (nil until the buttons are first
-- made), its spot { point, relPoint, x, y } in its own units, and a new spot
-- (nil: the default) applied as a drag's would be.
function Buttons.Holder() return holder end
-- How many of the target list's rows show beside the target button now
-- (Buttons.Offsets and Buttons.ListRect take it), for Unlock mode's box.
function Buttons.ListRows() return TL.count() end
function Buttons.SavedPos() return savedPos() end
function Buttons.SetPosition(p)
	QoL.State().buttonPos = type(p) == "table" and p or nil
	if itemButton then place() end
end
