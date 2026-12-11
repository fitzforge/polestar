-- Route lines (docs/ARCHITECTURE.md, "Maps"): the way to the guide's target,
-- drawn on the world map and the minimap from the route Nav publishes
-- (Nav.GetRouteGeometry, NAV_ROUTE_GEOMETRY). Walks are a line or
-- breadcrumbs, flights follow what the flight master flies (FlightPaths.lua),
-- boats, zeppelins and the tram are solid strokes; the current leg is strong
-- and the legs after it recede. Geometry is Maps/RouteStrokes.lua's; this
-- file only paints it. Drawing only: nothing here changes the route, the
-- arrow or any step; a style is pixels.
--
-- The painters follow Shortest Path Forever's (UI/Route.lua, v1.15.0) by
-- Cillian Berragan, GPL-3.0-or-later, used with his permission (2026-10-15):
-- one world map pin the size of the canvas and one frame over the minimap,
-- each copying strokes onto its own pool of line pairs (a core over a dark
-- outline), created on demand and only ever hidden, bounded by the stroke
-- buffer's limit.
-- Portions Copyright (C) 2026 Cillian Berragan (Shortest Path Forever, GPL-3.0-or-later); adapted for Polestar, 2026-10-15.
--
-- On the world map the canvas-sized frame is Polestar's own, on the map's
-- canvas through the map's view (Nav/MapCanvas.lua): the map is only read,
-- never written (no data provider, no pin pool, no AcquirePin), so the
-- gamepad interface's secure code meets nothing of Polestar's there.
--
-- Cost model: the draw paths are built once per NAV_ROUTE_GEOMETRY (flights
-- expanded along their tracks then). The world map frame redraws on map,
-- zoom, size, route, setting and theme changes, and when the player has
-- walked past a point of the walk (its own 4 Hz check, which runs only while
-- the map shows it). While there is a route to draw on the minimap, it is laid
-- out again on every rendered frame the minimap's view changes (the player,
-- the facing, the zoom, its size or shape), as the game redraws the minimap
-- (a slower rate lags the terrain and jitters): Polestar.Pins reports those
-- frames (Pins.WatchMinimapView) from its own sampling, so the line reads
-- nothing more and sleeps with the pins' driver. A route, setting or theme
-- change draws it at once. Its own driver runs only while the line moves on
-- its own: 20 Hz for flowing dots, 30 Hz for sparkles and the draw-in, from
-- the view Pins last handed over (no read); a flow tick moves the dots along
-- the kept layout (Strokes.Flow) and projects nothing. A still line on a
-- still minimap costs no per-frame work. No draw allocates.
--
-- nav.routeLines turns the lines on; nav.worldPins and nav.minimapPins pick
-- the surfaces, as for Nav's pins, and nav.minimapRoute takes the line (not
-- the pin) off the minimap, nav.worldRoute off the world map (the trail
-- does not stand in there). Polestar.Pins' trail dots (Nav/Layers.lua)
-- stand in while the lines are off.
--
-- nav.dotColor tints the walks one colour (RouteLines.DOT_COLORS) in place of
-- the route colour; the other legs keep theirs. Each way of travel can take a
-- colour of the player's own instead (COLOR_KEYS: nav.walkColor, ...; the
-- walk's wins over nav.dotColor). nav.worldRouteAlpha fades the world map's
-- line, nav.minimapRouteAlpha the minimap's, and each style's own size scales
-- it there (nav.minimapLineSize, nav.minimapDotsSize, nav.minimapSparkleSize:
-- SIZE_KEYS; the Route lines page's "Minimap size" row is the size of the
-- style drawn). nav.laterAlpha is how strongly the legs after this one
-- show, nav.lineOutline how strongly the dark outline (the line's soft
-- shadow) under every stroke, nav.dotSize and nav.dotSpacing the dots', and
-- nav.drawIn turns the draw-in off. The Route lines page
-- (Maps/RouteOptions.lua) sets them all, over a preview drawn by the same
-- painters (RouteLines.NewCanvas, Paint, Look, MapSparkles, MinimapSparkles). The
-- minimap's frame sits just above the minimap itself: the game draws its
-- tracking blips and quest marks into the minimap's own picture, under every
-- frame laid over it, so no frame level puts the line under them.
--
-- nav.dangerLine (off by default) adds, under the walk, the way the walk did
-- not take: the stretch of the straight line through each hostile town it goes
-- round, as a red dotted line with a cross, labelled "Danger: <town>" on the world map. Only
-- the re-routed walks carry one (geometry leg.danger); display only, in the
-- line and dots styles (the sparkle style draws none).
--
-- nav.lineStyle picks the look: "line" (the default for a new account) draws
-- each walk as one continuous line nav.lineWidth px thick over a soft
-- shadow, the walked stretch fading behind the player (nav.walkedFade),
-- chevrons on the world map with nav.routeChevrons, flights dashed
-- (nav.flightDash) (RouteStrokes); "dots" (Polestar's breadcrumbs, kept
-- for every account from before the line: keepDots below); "sparkle" as
-- below, or the dots while ui.reduceMotion is on.
--
-- nav.lineStyle "sparkle" draws the same paths as twinkling sparkles instead
-- (Maps/RouteSparkle.lua: where each one sits and how it twinkles), on the
-- same two frames, each from its own pool of star and halo textures. They
-- move, so both surfaces redraw them about 30 times a second while they
-- show. With OpenMap's stitched world map on, the world map places every
-- style (lines, dots, sparkles) through OpenMapAPI.CanvasFromWorldPos, past
-- the map under the view's centre and above OpenMap's art. A sparkle draw looks
-- only along the stretches of the route that reach the minimap's face or the
-- map's canvas (Sparkle.Spans; the route projected on the map once per
-- route, map or size), so its cost follows the sparkles shown, not the
-- route's length, and it sets colours and shows textures only when they change.

local ADDON, ns = ...
local Nav, Strokes, Sparkle = ns.Nav, ns.RouteStrokes, ns.RouteSparkle
-- Without Nav there is no route (and no nav.* setting to show).
if not (Nav and Nav.GetRouteGeometry and Strokes) then return end

local type, ipairs, pairs, abs, cos, sin, floor, pcall, format = type, ipairs, pairs, math.abs, math.cos, math.sin, math.floor, pcall, string.format

local RouteLines = {}
ns.RouteLines = RouteLines

-- Fitz's tuning of each style (0.3.6): the line at half size on the minimap,
-- the dots at 80 %, the sparkles at 150 %; all at full opacity.
ns.RegisterDefaults("nav", { routeLines = true, lineStyle = "line", lineWidth = Strokes.LINE_WIDTH, dotColor = "route", minimapRouteAlpha = 1,
	minimapLineSize = 0.5, minimapDotsSize = 0.8, minimapSparkleSize = 1.5,
	-- The one minimap size from before the sizes were per style: one saved here
	-- is moved to all three (splitSize).
	minimapRouteSize = 1,
	-- The Route lines page (Maps/RouteOptions.lua, 0.3.7): each way of
	-- travel's own colour (false: the theme's; the tram's colours lifts too),
	-- the world map line's opacity, the legs after this one, the walked
	-- stretch's fade, chevrons, dashed flights, the dots' size and spacing,
	-- the draw-in, and the dark outline (or shadow) under every stroke.
	walkColor = false, flightColor = false, boatColor = false, zeppelinColor = false, tramColor = false,
	worldRoute = true, worldRouteAlpha = 1, laterAlpha = Strokes.LATER_ALPHA, walkedFade = true, routeChevrons = false, flightDash = true,
	dotSize = Strokes.DOT, dotSpacing = Strokes.SPACING, drawIn = true, lineOutline = 1,
	dangerLine = false })
if Sparkle then ns.RegisterDefaults("nav", Sparkle.DEFAULTS) end

-- The styles, in the order the welcome and Options offer them.
local L = ns.L
RouteLines.STYLE_CHOICES = {
	{ value = "line", label = L["Line"] }, { value = "dots", label = L["Dots"] }, { value = "sparkle", label = L["Sparkles"] },
}

-- One colour for the whole line, instead of each leg's ("route"): bright and
-- cool, apart from the minimap's yellow herb and ore dots and gold quest marks.
RouteLines.DOT_COLORS = { cyan = { 0.2, 0.9, 1 }, magenta = { 1, 0.3, 0.85 }, white = { 1, 1, 1 } }
-- The minimap line's opacity and each style's size there, in range.
RouteLines.MINIMAP_LIMITS = {
	minimapRouteAlpha = { 0.2, 1 }, minimapLineSize = { 0.5, 1.5 }, minimapDotsSize = { 0.5, 1.5 }, minimapSparkleSize = { 0.5, 1.5 },
}
-- Each style's minimap size setting (the style drawn: dots stand in for
-- sparkles under ui.reduceMotion, at the dots' size).
RouteLines.SIZE_KEYS = { line = "minimapLineSize", dots = "minimapDotsSize", sparkle = "minimapSparkleSize" }
-- The rest of the look, in range.
RouteLines.LOOK_LIMITS = {
	worldRouteAlpha = { 0.2, 1 }, laterAlpha = { 0, 1 }, lineOutline = { 0, 2 },
	dotSize = Strokes.DOTS, dotSpacing = Strokes.SPACINGS, lineWidth = Strokes.LINE_WIDTHS,
}
-- Each leg kind's colour setting (nav.<key>: false for the theme's colour); an airship rides as a zeppelin.
RouteLines.COLOR_KEYS = { walk = "walkColor", flight = "flightColor", boat = "boatColor", zeppelin = "zeppelinColor", airship = "zeppelinColor",
	tram = "tramColor", lift = "tramColor" }


-- The minimap size saved before the sizes were per style becomes each
-- style's, where the style has none of its own; then it is gone.
local function splitSize()
	local nav = ns.DB().settings.nav
	if type(nav) ~= "table" or nav.minimapRouteSize == nil then return end
	for _, key in pairs(RouteLines.SIZE_KEYS) do
		if nav[key] == nil then nav[key] = nav.minimapRouteSize end
	end
	nav.minimapRouteSize = nil
end
ns.OnInit(splitSize)

local MEDIA = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Nav\\"
local DOT_TEXTURE = MEDIA .. "pin-fill"
local SOFT_TEXTURE = MEDIA .. "line-soft" -- feathered across a line's width: the line style's shadow
local UNDER_ALPHA, SOFT_ALPHA = 0.5, 0.75
local MINIMAP_LIMIT = 600 -- strokes on the minimap: a full face of breadcrumbs, with room
local DRIVE_INTERVAL = 0.1
local SPARKLE_TEXTURE, GLOW_TEXTURE = MEDIA .. "sparkle", MEDIA .. "glow"
local SPARKLE_INTERVAL = 1 / 30 -- sparkle redraws a second, per surface
local SPARKLE_SCAN = 4000 -- places looked at per surface per draw, whatever is shown
local PROGRESS_INTERVAL = 0.25
-- The marks the dots leave a gap around, as Nav/Layers.lua sizes its pins
-- (Pins: 16 px on the world map, 14 on the minimap; the target at 1.4, the
-- route's stops at 0.9), as radii.
local STOP_MARK, GOAL_MARK, MINIMAP_GOAL = 7, 11, 10
-- Yards: the walk being walked starts at the player when they are this near it.
local LIVE_REACH = 60
-- Point kinds that are jumps, not ways: nothing is drawn for them.
local JUMP = { hearth = true, teleport = true, portal = true }

-- Theme tokens per leg kind (the same as the travel pins': Maps/TravelPins.lua).
local DANGER_RED = { 0.94, 0.16, 0.16 }
local TOKEN = { walk = "arrow", flight = "success", boat = "npc", zeppelin = "place", airship = "place", tram = "object", lift = "object", danger = "danger" }
local colors = {}
for kind in pairs(TOKEN) do colors[kind] = { 1, 1, 1 } end
local under = { 0.02, 0.03, 0.06 }
-- The walks' colour: the route colours, or one of DOT_COLORS (a walk colour
-- of the player's own, nav.walkColor, is in colors itself and wins).
local single = {}
local palette = colors
-- The minimap line's opacity and size, in range.
local mmAlpha, mmSize = 1, 1
-- The style drawn (RouteLines.Style) and the line's thickness in px.
local lineStyle, lineWidth = "dots", Strokes.LINE_WIDTH
-- The rest of the look (RouteLines.LOOK_LIMITS, restyle): the world map's
-- opacity, the later legs' strength, the outline's strength, the dots' size
-- and spacing, the walked stretch's fade, chevrons and dashed flights.
local worldAlpha, laterAlpha, outlineK = 1, Strokes.LATER_ALPHA, 1
local dotSize, dotSpacing = Strokes.DOT, Strokes.SPACING
local tailOn, chevronsOn, dashOn = true, false, true
local reduceMotion = ns.Get and ns.Get("ui.reduceMotion") and true or false

-- Players from before the line style keep their dots: an account Polestar
-- knew before (ns.IsNewAccount false) with no style of its own gets "dots"
-- written once, at its first load of this version; a new account starts on
-- the line, the default. PolestarDB.lineStyleKept marks it done either way.
local function keepDots()
	local db = ns.DB()
	if db.lineStyleKept then return end
	db.lineStyleKept = true
	if ns.IsNewAccount and ns.IsNewAccount() then return end
	if type(db.settings.nav) ~= "table" then db.settings.nav = {} end
	if db.settings.nav.lineStyle == nil then db.settings.nav.lineStyle = "dots" end
end
ns.OnInit(keepDots)

---------------------------------------------------------------------------
-- The route as draw paths
---------------------------------------------------------------------------

local paths = {}          -- Strokes.Path per drawable leg, in travel order
local guesses = {}        -- those of them drawn straight, no walking path known (dashed in every style, #3418)
local dangers = {}        -- the danger stretches drawn (nav.dangerLine): { c, x1, y1, x2, y2, name, later }, for the world map's labels
local marks = {}          -- world map stop marks: c, wx, wy, radius (px), ...
local markCount = 0
local goalC, goalX, goalY -- the route's end
local live, liveC, liveX, liveY = nil, nil, nil, nil -- the walk's live start: index ahead, player
local revision = 0        -- bumps on every change the painters must redraw for

-- The sparkle style: on or off, its look (Sparkle.Style), the paths as
-- measured runs, and where each run's sparkles start (yards in: the walk
-- being walked starts at the player).
local sparkling, sparkleStyle = false, nil
local runs, runFrom = {}, {}
local phase, phaseAt = 0, 0 -- sparkle spacings flowed toward the goal by GetTime() phaseAt
local progressAt = 0

local function sparkleClock()
	return GetTime and GetTime() or 0
end

-- Sparkles drift on at the flow rate; a new rate carries on from where they are.
local function sparklePhase(now)
	return phase + (now - phaseAt) * (sparkleStyle and sparkleStyle.flow or 0)
end

-- Where the lines draw (world map, minimap): nowhere while Polestar is hidden,
-- nor while the guide window is with nav.hidePinsWithGuide on.
local function surfaces()
	if not ns.Get("nav.routeLines") or ns.Hidden() then return false, false end
	if Nav and Nav.PinsHiddenWithGuide and Nav.PinsHiddenWithGuide() then return false, false end
	return (ns.Get("nav.worldPins") and ns.Get("nav.worldRoute") ~= false) and true or false,
		(ns.Get("nav.minimapPins") and ns.Get("nav.minimapRoute") ~= false) and true or false
end

-- The taxi node at a flight's point (its legs' points are the nodes' own positions).
local function nodeAt(data, c, wx, wy)
	for _, node in ipairs(data and data.taxi or {}) do
		if node.c == c and abs(node.wx - wx) < 1 and abs(node.wy - wy) < 1 then return node.id end
	end
end

local function rebuild()
	for i = #paths, 1, -1 do paths[i] = nil end
	for i = #guesses, 1, -1 do guesses[i] = nil end
	for i = #dangers, 1, -1 do dangers[i] = nil end
	markCount, goalC, live = 0, nil, nil
	local geometry = Nav and Nav.GetRouteGeometry and Nav.GetRouteGeometry()
	local legs = type(geometry) == "table" and geometry.legs or nil
	if not legs then return end
	local data = Nav.GetTravelData and Nav.GetTravelData()
	local seenCurrent = false
	local wantDanger, danger = ns.Get("nav.dangerLine") and true or false, dangers
	for _, leg in ipairs(legs) do
		local pts = type(leg.pts) == "table" and leg.pts or {}
		local later = seenCurrent and not leg.current
		if leg.current then seenCurrent = true end
		if RouteLines.Drawable(leg) then
			local nodes
			if leg.kind == "flight" then
				nodes = {}
				for i, p in ipairs(pts) do nodes[i] = nodeAt(data, p[1], p[2], p[3]) end
			end
			paths[#paths + 1] = Strokes.Path(leg.kind, pts, later, ns.FlightTracks, nodes, leg.straight)
			-- The way round a hostile town: its straight stretch through the town, drawn after the legs.
			if wantDanger and type(leg.danger) == "table" then
				for _, d in ipairs(leg.danger) do
					if type(d) == "table" and d.c and d.x1 and d.y1 and d.x2 and d.y2 and (d.x1 ~= d.x2 or d.y1 ~= d.y2) then
						danger[#danger + 1] = { c = d.c, x1 = d.x1, y1 = d.y1, x2 = d.x2, y2 = d.y2, name = d.name, later = later }
					end
				end
			end
		end
		local last = pts[#pts]
		if last then
			marks[markCount * 4 + 1], marks[markCount * 4 + 2], marks[markCount * 4 + 3] = last[1], last[2], last[3]
			marks[markCount * 4 + 4] = STOP_MARK
			markCount = markCount + 1
			goalC, goalX, goalY = last[1], last[2], last[3]
		end
	end
	if markCount > 0 then marks[markCount * 4] = GOAL_MARK end
	for _, p in ipairs(paths) do if p.guess then guesses[#guesses + 1] = p end end
	for _, d in ipairs(dangers) do
		paths[#paths + 1] = Strokes.Path("danger", { { d.c, d.x1, d.y1 }, { d.c, d.x2, d.y2 } }, d.later)
	end
end

-- The player's world position, or nil when unknown or unreadable (secret:
-- NAV_QA C5).
local function playerPosition()
	local C = ns.Compat
	if not (C and C.GetPlayerWorldPosition) then return nil end
	local pc, px, py = C.GetPlayerWorldPosition()
	local secret = C.IsSecret
	if secret and (secret(pc) or secret(px) or secret(py)) then return nil end
	return pc, px, py
end

-- Where the walk being walked is joined from the player: the nearest point to
-- them, or, beside it in open ground (more than JOIN_BESIDE yards off it)
-- where the arrow aims ahead at a point on it in sight (Nav/Walk.lua
-- Walk.SightAim, Nav/Follow.lua), that point, so the line runs on from the
-- player the way the arrow points instead of straight across to the walk.
-- On the path the route starts at the player, whatever the arrow aims at:
-- since 0.3.6 the arrow holds a point in sight until the player is within 10
-- yards of the path (Follow.lua SIGHT_NEAR), and taken from there every style
-- started at that far point, the stretch between left out. Further off than
-- LIVE_REACH, where no point of the walk is in reach, the arrow's aim
-- whatever it is (Walk.LastAim: the point in sight, the corridor's or the one
-- just past the player's place on the walk): before 0.3.8 the line kept the
-- start it last had in reach, so it began behind the player while the arrow
-- pointed back to the walk (12.5% of the moving time on a stray-heavy sample).
local JOIN_BESIDE = 15 -- Follow.lua's BODY: beside the path, not on it
local function joinPoint(pc, px, py)
	local W = Nav.walk
	local first = paths[1]
	local i, nx, ny = Strokes.Live(first, pc, px, py, nil, LIVE_REACH)
	local off2 = i and (nx - px) * (nx - px) + (ny - py) * (ny - py)
	if i and off2 <= JOIN_BESIDE * JOIN_BESIDE then return px, py end
	local ac, ax, ay
	if W and W.SightAim then ac, ax, ay = W.SightAim() end
	if not (ac == pc and ax) and not i and W and W.LastAim then ac, ax, ay = W.LastAim() end
	if ac == pc and ax then return ax, ay end
	return px, py
end

-- Where the sparkles start on each run: the first, when it is the leg being
-- travelled and the player is on it, abreast of the player. Never where the
-- arrow aims ahead (joinPoint): sparkles have no straight stretch from the
-- player to that point, so beside the path (a road along it) they started
-- far ahead, at the minimap's edge or past the goal, and none showed by the
-- arrow (Fitz, 0.3.6).
local function sparkleProgress()
	for i = 1, #runs do runFrom[i] = 0 end
	local first = runs[1]
	if not (first and not first.later) then return end
	local pc, px, py = playerPosition()
	if not pc then return end
	local along, off = Sparkle.Nearest(first, pc, px, py)
	if along and off <= LIVE_REACH then runFrom[1] = along end
end

-- A number setting in its range (ranges: MINIMAP_LIMITS or LOOK_LIMITS); its
-- default when it holds no number.
local function limited(key, ranges)
	local range, v = (ranges or RouteLines.MINIMAP_LIMITS)[key], tonumber(ns.Get("nav." .. key))
	if not v then v = tonumber(ns.GetDefault("nav." .. key)) or 1 end
	return v < range[1] and range[1] or v > range[2] and range[2] or v
end

-- A colour of the player's own ({ r, g, b }), or nil for the theme's.
local function ownColor(key)
	local c = key and ns.Get("nav." .. key)
	if type(c) == "table" and type(c[1]) == "number" and type(c[2]) == "number" and type(c[3]) == "number" then return c end
end

local function restyle()
	mmAlpha = limited("minimapRouteAlpha")
	local tint = not ownColor("walkColor") and RouteLines.DOT_COLORS[ns.Get("nav.dotColor")]
	if tint then
		-- The walks only: flights, boats and the rest keep their own colours, so a
		-- walk and a flight never read as one line.
		for kind in pairs(TOKEN) do single[kind] = kind == "walk" and tint or colors[kind] end
		palette = single
	else
		palette = colors
	end
	-- Sparkles move: with ui.reduceMotion on, the dots stand in for them.
	reduceMotion = ns.Get("ui.reduceMotion") and true or false
	local style = ns.Get("nav.lineStyle")
	if style == "sparkle" and (Sparkle == nil or reduceMotion) then style = "dots" end
	if style ~= "line" and style ~= "sparkle" then style = "dots" end
	lineStyle = style
	mmSize = limited(RouteLines.SIZE_KEYS[style])
	local look = RouteLines.LOOK_LIMITS
	lineWidth = limited("lineWidth", look)
	worldAlpha, laterAlpha, outlineK = limited("worldRouteAlpha", look), limited("laterAlpha", look), limited("lineOutline", look)
	dotSize, dotSpacing = limited("dotSize", look), limited("dotSpacing", look)
	tailOn, chevronsOn, dashOn = ns.Get("nav.walkedFade") ~= false, ns.Get("nav.routeChevrons") == true, ns.Get("nav.flightDash") ~= false
	sparkling = style == "sparkle"
	if not sparkling then return end
	local now = sparkleClock()
	phase, phaseAt = sparklePhase(now), now
	sparkleStyle = Sparkle.Style(function(key) return ns.Get("nav." .. key) end)
end

local function rebuildRuns()
	for i = #runs, 1, -1 do runs[i], runFrom[i] = nil, nil end
	if not sparkling then return end
	-- The sparkles follow the walks and rides; the danger stretches are no way.
	local ways = {}
	for _, path in ipairs(paths) do
		if path.kind ~= "danger" then ways[#ways + 1] = path end
	end
	for i, run in ipairs(Sparkle.Paths(ways, sparkleStyle.later)) do runs[i] = run end
	sparkleProgress()
end

-- Whether a geometry leg draws anything: a way (not a jump) of a kind with a
-- colour, through at least two distinct points (a lift's shaft point twice
-- draws nothing).
function RouteLines.Drawable(leg)
	local pts = type(leg) == "table" and leg.pts
	if type(pts) ~= "table" or #pts < 2 or JUMP[leg.kind] or not colors[leg.kind] then return false end
	local a = pts[1]
	for i = 2, #pts do
		local b = pts[i]
		if b[1] ~= a[1] or b[2] ~= a[2] or b[3] ~= a[3] then return true end
	end
	return false
end

-- Whether the lines draw anywhere (the world map or the minimap): their own
-- switch, whatever the arrow's (Nav/Journey.lua samples for them while the
-- arrow is hidden, #3828).
function RouteLines.Shown()
	local world, minimap = surfaces()
	return world or minimap
end

-- Whether the lines stand in for the trail: on, and a leg they can draw.
function RouteLines.Active()
	if not ns.Get("nav.routeLines") then return false end
	local geometry = Nav and Nav.GetRouteGeometry and Nav.GetRouteGeometry()
	local legs = type(geometry) == "table" and geometry.legs
	if type(legs) ~= "table" then return false end
	for i = 1, #legs do
		if RouteLines.Drawable(legs[i]) then return true end
	end
	return false
end

-- The draw paths (tests and diagnostics).
function RouteLines.GetPaths()
	return paths
end

---------------------------------------------------------------------------
-- Painting: each stroke on its own pooled pair of lines, the outline under
-- the core; pairs left over are hidden.
---------------------------------------------------------------------------

-- Pooled lines swap between a flat colour, the dot texture and the soft
-- shadow (a flat core over line-soft) only when their use changes, and start
-- from the whole texture each time (SPF's pooled zeppelin icon kept old
-- texture coordinates: NAV_QA C12).
local function texture(owner, index, dot, soft)
	local use = dot and "dot" or soft and "soft" or "flat"
	if owner.dots[index] == use then return end
	owner.dots[index] = use
	local line, outline = owner.lines[index], owner.outlines[index]
	if dot then
		line:SetTexture(DOT_TEXTURE)
		outline:SetTexture(DOT_TEXTURE)
	else
		line:SetColorTexture(1, 1, 1, 1)
		if soft then outline:SetTexture(SOFT_TEXTURE) else outline:SetColorTexture(1, 1, 1, 1) end
	end
	-- Changing the texture invalidates the applied vertex colour.
	line.psRouteAlpha, outline.psRouteAlpha = nil, nil
	line:SetTexCoord(0, 1, 0, 1)
	outline:SetTexCoord(0, 1, 0, 1)
end

-- The draw-in: a new goal's route grows from the player to the goal over
-- DRAW_IN seconds, each paint showing that share of its strokes in drawing
-- order; the surfaces repaint 30 times a second while it runs. Not under
-- ui.reduceMotion, nor for the sparkles (they flow anyway), nor for the same
-- goal's route drawn again.
local DRAW_IN = 0.6
local drawInAt -- the clock when it started; nil when none runs
local drawnGoalC, drawnGoalX, drawnGoalY

local function drawInto(n)
	if not drawInAt then return n end
	local share = (sparkleClock() - drawInAt) / DRAW_IN
	if share >= 1 then return n end
	return floor(n * share)
end

-- Whether the surfaces still repaint for it: a moment past its end, so both
-- paint it whole.
local function drawingIn()
	if drawInAt and sparkleClock() - drawInAt > DRAW_IN + 0.1 then drawInAt = nil end
	return drawInAt ~= nil
end

-- A route to a goal not drawn before starts the draw-in (nav.drawIn).
local function startDrawIn()
	if goalC == drawnGoalC and goalX == drawnGoalX and goalY == drawnGoalY then return end
	drawnGoalC, drawnGoalX, drawnGoalY = goalC, goalX, goalY
	if goalC and not sparkling and not reduceMotion and ns.Get("nav.drawIn") ~= false then drawInAt = sparkleClock() end
end

-- Position changes every frame; the appearance normally doesn't. Keep the
-- actual colour components: a theme can change a palette table in place.
local function strokeLook(region, color, alpha, width, shadow)
	local r, g, b = color[1], color[2], color[3]
	if r ~= region.psRouteR or g ~= region.psRouteG or b ~= region.psRouteB or alpha ~= region.psRouteAlpha then
		region.psRouteR, region.psRouteG, region.psRouteB, region.psRouteAlpha = r, g, b, alpha
		if shadow then region:SetAlpha(alpha) end
		region:SetVertexColor(r, g, b)
		if not shadow then region:SetAlpha(alpha) end
	end
	if width ~= region.psRouteWidth then
		region.psRouteWidth = width
		region:SetThickness(width)
	end
end

-- A skin can write directly to pooled lines. On an explicit theme refresh,
-- reapply their appearance even if the theme returned the same RGB values.
local themeRevision = 0

-- A pooled line's ends, set only when they moved (a flow tick moves the
-- dots; the strokes around them hold still).
local function place(region, owner, x1, y1, x2, y2)
	if x1 ~= region.psRouteX1 or y1 ~= region.psRouteY1 or x2 ~= region.psRouteX2 or y2 ~= region.psRouteY2 then
		region.psRouteX1, region.psRouteY1, region.psRouteX2, region.psRouteY2 = x1, y1, x2, y2
		region:SetStartPoint("TOPLEFT", owner, x1, y1)
		region:SetEndPoint("TOPLEFT", owner, x2, y2)
	end
end

-- owner.opacity (nav.worldRouteAlpha, nav.minimapRouteAlpha) fades every
-- stroke; nav.lineOutline sets how strongly the outline (or the line's soft
-- shadow) shows under it, none at 0. count: the strokes to show (default:
-- the draw-in's share of them).
local function paint(owner, strokes, count)
	local lines, outlines, opacity = owner.lines, owner.outlines, owner.opacity or 1
	local themeChanged = owner.psRouteTheme ~= themeRevision
	if themeChanged then
		owner.psRouteTheme = themeRevision
		for i = 1, #lines do
			local line, outline = lines[i], outlines[i]
			line.psRouteAlpha, line.psRouteWidth = nil, nil
			outline.psRouteAlpha, outline.psRouteWidth, outline.psRouteVisible = nil, nil, nil
		end
	end
	local n = count or drawInto(strokes.n)
	for index = 1, n do
		local line, outline = lines[index], outlines[index]
		if not line then
			outline = owner:CreateLine(nil, "ARTWORK", nil, -1)
			line = owner:CreateLine(nil, "ARTWORK")
			lines[index], outlines[index] = line, outline
		end
		local soft = strokes.soft[index]
		texture(owner, index, strokes.dot[index], soft)
		local x1, y1, x2, y2 = strokes.x1[index], strokes.y1[index], strokes.x2[index], strokes.y2[index]
		local ux, uy, alpha = strokes.ux[index], strokes.uy[index], strokes.alpha[index] * opacity
		local thickness = strokes.under[index]
		if thickness > 0 and outlineK > 0 then
			local k = (soft and SOFT_ALPHA or UNDER_ALPHA) * outlineK
			strokeLook(outline, under, alpha * (k < 1 and k or 1), thickness, true)
			place(outline, owner, x1 - ux, y1 - uy, x2 + ux, y2 + uy)
			if not outline.psRouteVisible then
				outline:Show()
				outline.psRouteVisible = true
			end
		elseif outline.psRouteVisible ~= false then
			-- A joint or a chevron: no outline of its own.
			outline:Hide()
			outline.psRouteVisible = false
		end
		strokeLook(line, strokes.color[index], alpha, strokes.width[index], false)
		place(line, owner, x1, y1, x2, y2)
		if themeChanged or index > owner.used then line:Show() end
	end
	for index = n + 1, owner.used do
		lines[index]:Hide()
		outlines[index]:Hide()
		outlines[index].psRouteVisible = false
	end
	owner.used = n
end

local function newOwner(owner)
	owner.lines, owner.outlines, owner.dots, owner.used = {}, {}, {}, 0
	-- Per sparkle: its colour (the table, and the revision it was set at:
	-- route colours change in place with the theme) and whether its halo shows.
	owner.stars, owner.halos, owner.sparkles, owner.tints, owner.tinted, owner.glows = {}, {}, 0, {}, {}, {}
	owner.labels, owner.labelsShown = {}, 0
	return owner
end

-- A Strokes view's look as a surface ("world" | "minimap") draws it now:
-- the colours, the style, the line's thickness, the dots' size and spacing,
-- the later legs, the walked stretch, dashed flights and (world map only)
-- chevrons. scale: the surface's screen pixels per unit; the minimap's grows
-- with the style's minimap size (SIZE_KEYS): the dots, their spacing and the
-- gaps around the pin grow together, as at a larger UI scale. The live
-- painters and the Route lines page's preview both draw through it.
-- -> the opacity of every stroke (nav.worldRouteAlpha, nav.minimapRouteAlpha)
local function look(v, surface, scale)
	v.colors, v.style, v.lineWidth = palette, lineStyle == "line" and "line" or nil, lineWidth
	v.dot, v.spacing, v.laterAlpha, v.tail, v.dash = dotSize, dotSpacing, laterAlpha, tailOn, dashOn
	if surface == "minimap" then
		v.scale, v.chevrons = scale / mmSize, false
		return mmAlpha
	end
	-- Chevrons (nav.routeChevrons) are off by default: on a 4 px line they
	-- read as notches; the draw-in and the fading tail show the way.
	v.scale, v.chevrons, v.chevronColor = scale, chevronsOn, under
	return worldAlpha
end

---------------------------------------------------------------------------
-- Danger labels: "Danger: <town>" at the middle of each danger stretch on the
-- world map (nav.dangerLine), one pooled text each, created on demand and only
-- ever hidden. The text keeps its size on screen while the canvas zooms under it.
---------------------------------------------------------------------------

local LABEL_SIZE, LABEL_RISE = 11, 12 -- the rise clears the cross at the stretch's middle

-- b: the map's bounds (c, left, top, kx, ky), or nil to hide every label.
local function paintLabels(pin, b, width, height, zoom)
	local labels, shown = pin.labels, 0
	if b then
		local T = ns.Theme
		local size = LABEL_SIZE / (zoom > 0 and zoom or 1)
		for _, d in ipairs(dangers) do
			if d.c == b.c and d.name then
				shown = shown + 1
				local fs = labels[shown]
				if not fs then
					fs = pin:CreateFontString(nil, "OVERLAY")
					labels[shown] = fs
				end
				if fs.size ~= size then
					fs.size = size
					if T and T.SetFace then
						T.SetFace(fs, (T.FontSpec("body")), size, "OUTLINE")
					elseif not fs:GetFont() then
						fs:SetFontObject("GameFontNormalSmall")
					end
				end
				local mx = ((d.y1 + d.y2) / 2 - b.left) * b.kx
				local my = ((d.x1 + d.x2) / 2 - b.top) * b.ky
				fs:ClearAllPoints()
				fs:SetPoint("BOTTOM", pin, "TOPLEFT", mx * width, -my * height + LABEL_RISE / (zoom > 0 and zoom or 1))
				fs:SetText(format(L["Danger: %s"], d.name))
				local c = colors.danger
				fs:SetTextColor(c[1], c[2], c[3])
				fs:SetAlpha(1)
				fs:Show()
			end
		end
	end
	for i = shown + 1, pin.labelsShown do labels[i]:Hide() end
	pin.labelsShown = shown
end

---------------------------------------------------------------------------
-- Sparkles: a star over a soft halo per sparkle, pooled per frame as the
-- lines are, created on demand and only ever hidden. A draw sets what moves
-- (place, size, alpha, rotation); colour and Show only when they change.
---------------------------------------------------------------------------

local rotates -- nil until probed once; true/false thereafter

local function sparkle(owner, i, x, y, size, alpha, rotation, c)
	local star, halo = owner.stars[i], owner.halos[i]
	if not star then
		halo = owner:CreateTexture(nil, "ARTWORK", nil, 1)
		halo:SetTexture(GLOW_TEXTURE)
		halo:SetBlendMode("ADD")
		halo:Hide()
		star = owner:CreateTexture(nil, "ARTWORK", nil, 2)
		star:SetTexture(SPARKLE_TEXTURE)
		star:SetBlendMode("ADD")
		owner.stars[i], owner.halos[i] = star, halo
	end
	if owner.tints[i] ~= c or owner.tinted[i] ~= revision then
		owner.tints[i], owner.tinted[i] = c, revision
		star:SetVertexColor(c[1], c[2], c[3])
		halo:SetVertexColor(c[1], c[2], c[3])
	end
	star:SetPoint("CENTER", owner, "TOPLEFT", x, y)
	star:SetSize(size, size)
	star:SetAlpha(alpha)
	if rotates == nil then
		rotates = star.SetRotation ~= nil and pcall(star.SetRotation, star, rotation) and true or false
	elseif rotates then
		star:SetRotation(rotation)
	end
	if i > owner.sparkles then star:Show() end -- the last draw showed 1..owner.sparkles
	local st = sparkleStyle
	local h = st.alpha > 0 and st.halo * alpha / st.alpha or 0
	if h > 0.01 then
		halo:SetPoint("CENTER", owner, "TOPLEFT", x, y)
		halo:SetSize(size * 2.2, size * 2.2)
		halo:SetAlpha(h)
		if not owner.glows[i] then
			owner.glows[i] = true
			halo:Show()
		end
	elseif owner.glows[i] then
		owner.glows[i] = false
		halo:Hide()
	end
end

local function finishSparkles(owner, used)
	local glows = owner.glows
	for i = used + 1, owner.sparkles do
		owner.stars[i]:Hide()
		if glows[i] then
			glows[i] = false
			owner.halos[i]:Hide()
		end
	end
	owner.sparkles = used
end

-- A run's colour: the style's, or its leg's (the dots' colours), and how
-- strongly it shows (the legs after this one recede, nav.laterAlpha, as the dots do).
local function runLook(run)
	return sparkleStyle.color or colors[run.kind] or colors.walk, run.later and laterAlpha or 1
end

---------------------------------------------------------------------------
-- The world map: one frame the size of the canvas, under every pin.
---------------------------------------------------------------------------

local worldStrokes = Strokes.New()
local view, worldPin -- the world map's view; the frame the strokes are painted on
-- Every map watched (the world map's view first, then MapCanvas.Add's maps):
-- view -> its frame, which keeps its own strokes and projection.
local views, worldPins = {}, {}
local bounds = {} -- uiMapID -> { c, left, top, kx, ky } | false

local mapView = { width = 0, height = 0, scale = 1, small = false, marks = {}, markCount = 0, colors = colors }

local function boundsOf(mapID)
	local b = bounds[mapID]
	if b ~= nil then return b or nil end
	local C = ns.Compat
	if not (C and C.MapToWorld) then return nil end
	local c1, top, left = C.MapToWorld(mapID, 0, 0)
	local c2, bottom, right = C.MapToWorld(mapID, 100, 100)
	if c1 and c1 == c2 and top ~= bottom and left ~= right then
		b = { c = c1, left = left, top = top, kx = 1 / (right - left), ky = 1 / (bottom - top) }
		bounds[mapID] = b
		return b
	end
	-- Live API failed for this zone map (e.g. a client where GetWorldPosFromMapPos only
	-- covers continent maps): fall back to the Era-frame bounds that the route points use.
	c1, top, left = C.MapToWorld(mapID, 0, 0, "e")
	c2, bottom, right = C.MapToWorld(mapID, 100, 100, "e")
	if c1 and c1 == c2 and top ~= bottom and left ~= right then
		b = { c = c1, left = left, top = top, kx = 1 / (right - left), ky = 1 / (bottom - top) }
		bounds[mapID] = b
		return b
	end
	-- No bounds yet (map not open or not in data); don't cache the failure so
	-- drawWorld retries when the map is actually opened.
	return nil
end

-- A continent map: its dots are smaller. (Bigger maps span continents and
-- have no bounds, so nothing is drawn there.)
local function isSmall(mapID)
	local C = ns.Compat
	return C and C.GetContinentMap and C.GetContinentMap(mapID) == mapID or false
end

-- The live start of the walk being walked: progress along it only moves on.
-- Shared by both surfaces; returns true when the point ahead changed.
local function advance(pc, px, py)
	local first = paths[1]
	if not (first and first.kind == "walk" and not first.later and pc) then
		if live then live = nil; return true end
		return false
	end
	local jx, jy = joinPoint(pc, px, py)
	local i = Strokes.Live(first, pc, jx, jy, live, LIVE_REACH)
	if i then
		local moved = i ~= live
		live, liveC, liveX, liveY = i, pc, px, py
		return moved
	end
	if live then
		if first.c[live] == pc then
			liveC, liveX, liveY = pc, px, py
		else
			live = nil
			return true
		end
	end
	return false
end

-- OpenMap (OpenMapAPI, its docs/api.md v2) stitches the world into one map
-- on the world map's canvas; while it does, a world point's place on the
-- canvas is its CanvasFromWorldPos (fractions of the canvas, and past them
-- where the view shows beyond it), and its art reaches ArtTopLevel. Only read.
local function openMap()
	local O = _G.OpenMapAPI
	if type(O) ~= "table" or type(O.CanvasFromWorldPos) ~= "function" or type(O.IsStitched) ~= "function" then return nil end
	local ok, stitched = pcall(O.IsStitched)
	return ok and stitched and O or nil
end

-- A world point on OpenMap's stitched map (stitched: OpenMap's API, while it
-- stitches) as fractions of the world map's canvas, or nil; drawn from LO to
-- HI of them, past the map where the view shows beyond it.
local stitched
local STITCHED_LO, STITCHED_HI = -1, 2
local function stitchedPoint(c, x, y)
	local ok, u, v = pcall(stitched.CanvasFromWorldPos, c, x, y)
	if ok and type(u) == "number" and type(v) == "number" then return u, v end
end

-- The level of a world map frame of the route's (view: its map's view; O:
-- OpenMap's API while it stitches): under every pin, above OpenMap's art.
local function pinLevel(view, O)
	local level = view:Level("PIN_FRAME_LEVEL_QUEST_BLOB")
	if O and type(O.ArtTopLevel) == "function" then
		local ok, top = pcall(O.ArtTopLevel)
		if ok and type(top) == "number" and top + 1 > level then level = top + 1 end
	end
	return level
end

-- What the open map shows as a projector (O: OpenMap's API while it
-- stitches): project(c, wx, wy) -> canvas fractions u, v or nil; the canvas
-- units a yard spans near (c, wx, wy); the range of u, v worth drawing in.
local function projector(O, mapID, c, wx, wy, width, height)
	if O then
		stitched = O
		local u1, v1 = stitchedPoint(c, wx, wy)
		local u2, v2 = stitchedPoint(c, wx + 100, wy)
		if not (u1 and u2) then return nil end
		local du, dv = (u2 - u1) * width, (v2 - v1) * height
		local perYard = math.sqrt(du * du + dv * dv) / 100
		if perYard <= 0 then return nil end
		return stitchedPoint, perYard, STITCHED_LO, STITCHED_HI
	end
	local b = mapID and boundsOf(mapID)
	if not b then return nil end
	local project = function(pc, x, y)
		if pc ~= b.c then return nil end
		return (y - b.left) * b.kx, (x - b.top) * b.ky
	end
	return project, (width * abs(b.kx) + height * abs(b.ky)) / 2, 0, 1
end

-- The world map's projection and every run's points on it (us[i], vs[i] for
-- runs[i]), worked out again only when the route, the map, the canvas size
-- or OpenMap's stitching changes, so a 30 Hz draw only reads them (one per frame: pin.projection).
local function worldProjection(pin, width, height)
	local view = pin.view
	local P, O = pin.projection, view.map == WorldMapFrame and openMap() or nil -- OpenMap stitches the world map only
	if P.project and P.revision == revision and P.O == O and P.mapID == view.mapID and P.width == width and P.height == height then
		return P
	end
	-- Nothing kept until a projection works (OpenMap's may not answer yet).
	P.project = nil
	local ref = runs[1]
	if not ref then return nil end
	local project, perYard, lo, hi = projector(O, view.mapID, ref.c, ref.xs[1], ref.ys[1], width, height)
	if not project then return nil end
	P.revision, P.O, P.mapID, P.width, P.height = revision, O, view.mapID, width, height
	P.project, P.perYard, P.lo, P.hi = project, perYard, lo, hi
	for i = 1, #runs do
		local run, us, vs = runs[i], P.us[i] or {}, P.vs[i] or {}
		P.us[i], P.vs[i] = us, vs
		for j = 1, run.n do us[j], vs[j] = project(run.c, run.xs[j], run.ys[j]) end
	end
	return P
end

local spans = {} -- Sparkle.Spans' stretches, reused by every draw

-- One world map draw, for worldSparkle (Sparkle.Emit's fn: no closure per draw).
local worldDraw = { used = 0 }

local function worldSparkle(wx, wy, k, nx, ny, fade)
	local d, st = worldDraw, sparkleStyle
	local alpha, scale, rotation, side = Sparkle.Twinkle(k, d.now, st, fade)
	alpha = alpha * d.strength
	if alpha <= 0.01 then return end
	local s = d.size * scale
	local shift = side * st.jitter * s / d.perYard
	local u, v = d.project(d.c, wx + nx * shift, wy + ny * shift)
	local lo, hi = d.lo, d.hi
	if u and u >= lo and u <= hi and v >= lo and v <= hi then
		local used = d.used + 1
		d.used = used
		sparkle(d.owner, used, u * d.width, -v * d.height, s, alpha, rotation, d.color)
		if used >= st.max then return false end
	end
end

-- Sparkles along runList (froms[i]: where run i's start, or nil) on a
-- map-like surface `owner`: P = { us, vs (each run's points as fractions of
-- the surface), perYard, project, lo, hi }, width x height units; zoom: the
-- surface's zoom (sizes and spacing hold on screen while it zooms under
-- them, as the pins' do); alpha over every sparkle. The world map and the
-- Route lines page's preview both draw through it.
local function mapSparkles(owner, runList, froms, P, width, height, zoom, alpha)
	local d, st = worldDraw, sparkleStyle
	d.used = 0
	local now = sparkleClock()
	local at = sparklePhase(now)
	d.owner, d.now, d.size, d.perYard, d.project = owner, now, st.size / zoom, P.perYard, P.project
	d.lo, d.hi, d.width, d.height = P.lo, P.hi, width, height
	local spacing = st.spacing / zoom / P.perYard
	-- Only the stretches that reach the canvas, with room for a sparkle's
	-- jitter off the run (doubled: OpenMap's yards needn't be the same size everywhere).
	local margin = 2 * st.jitter * 1.2 * d.size + 1
	local mu, mv = margin / width, margin / height
	local x1, x2, y1, y2 = P.lo - mu, P.hi + mu, P.lo - mv, P.hi + mv
	local budget = SPARKLE_SCAN
	for i = 1, #runList do
		if d.used >= st.max or budget <= 0 then break end
		local run = runList[i]
		local c, strength = runLook(run)
		d.color, d.strength, d.c = c, strength * alpha, run.c
		local from = froms and froms[i] or 0
		for j = 1, Sparkle.Spans(run, P.us[i], P.vs[i], x1, x2, y1, y2, spans) do
			budget = budget - Sparkle.Emit(run, from, spacing, at, budget, worldSparkle, spans[j * 2 - 1], spans[j * 2])
			if d.used >= st.max or budget <= 0 then break end
		end
	end
	finishSparkles(owner, d.used)
end

local function drawWorldSparkles(pin)
	local view = pin.view
	local width, height = view.width or 0, view.height or 0
	local P = width > 0 and height > 0 and worldProjection(pin, width, height) or nil
	if not P then
		finishSparkles(pin, 0)
		return
	end
	pin:SetSize(width, height)
	local level = pinLevel(view, P.O)
	if pin:GetFrameLevel() ~= level then pin:SetFrameLevel(level) end
	local zoom = view.scale and view.scale > 0 and view.scale or 1
	mapSparkles(pin, runs, runFrom, P, width, height, zoom, (view.alpha or 1) * worldAlpha)
end

local function drawWorld(pin)
	local view, worldStrokes = pin.view, pin.strokes
	-- The sparkles: no line but a walk with no walking path known, drawn dashed over them (#3418).
	if sparkling then
		drawWorldSparkles(pin)
		if #guesses == 0 then
			if pin.used > 0 then
				worldStrokes.n = 0
				paint(pin, worldStrokes)
			end
			paintLabels(pin, nil)
			pin.revision = revision
			return
		end
	else
		finishSparkles(pin, 0)
	end
	local mapID = view.mapID
	-- On OpenMap's stitched map the world map frame's map is only the zone under
	-- the view's centre, the zones around it OpenMap's: the route is placed
	-- through OpenMap and drawn past that map, the whole of it in view (clipped
	-- to that zone, the rest of a flight showed only once the map under the
	-- view held it all).
	local O = view.map == WorldMapFrame and openMap() or nil
	local b = not O and mapID and boundsOf(mapID)
	if not (O or b) then
		worldStrokes.n = 0
		paint(pin, worldStrokes)
		paintLabels(pin, nil)
		return
	end
	local width, height = view.width, view.height
	pin:SetSize(width, height)
	local level = pinLevel(view, O)
	if pin:GetFrameLevel() ~= level then pin:SetFrameLevel(level) end
	local zoom = view.scale
	local v = mapView
	if O then
		stitched = O
		v.c, v.project, v.lo, v.hi = nil, stitchedPoint, STITCHED_LO, STITCHED_HI
	else
		v.c, v.left, v.top, v.kx, v.ky, v.project = b.c, b.left, b.top, b.kx, b.ky, nil
	end
	v.width, v.height, v.small = width, height, isSmall(mapID)
	pin.opacity = look(v, "world", pin:GetEffectiveScale())
	-- Polestar's pins keep their size on screen while the canvas zooms under them.
	local vm, n = v.marks, 0
	for i = 1, markCount * 4, 4 do
		local fx, fy
		if O then
			fx, fy = stitchedPoint(marks[i], marks[i + 1], marks[i + 2])
		elseif marks[i] == b.c then
			fx, fy = (marks[i + 2] - b.left) * b.kx, (marks[i + 1] - b.top) * b.ky
		end
		if fx then
			vm[n * 3 + 1], vm[n * 3 + 2], vm[n * 3 + 3] = fx, fy, marks[i + 3] / zoom
			n = n + 1
		end
	end
	v.markCount = sparkling and 0 or n
	-- The walk being walked starts at the player, with or without the minimap.
	local pc, px, py = playerPosition()
	advance(pc, px, py)
	pin.drawnX, pin.drawnY = px, py
	v.from, v.fromIndex, v.fromC, v.fromX, v.fromY = live ~= nil and (not sparkling or guesses[1] == paths[1]), live, liveC, liveX, liveY
	Strokes.Map(worldStrokes, sparkling and guesses or paths, v)
	-- (Among the sparkles the dashes are drawn whole: the draw-in belongs to the lines' own styles.)
	paint(pin, worldStrokes, sparkling and worldStrokes.n or nil)
	if sparkling then paintLabels(pin, nil) else paintLabels(pin, b, width, height, zoom) end
	pin.revision = revision
end

-- While the map shows the pin (OnUpdate runs only then): redraw when the
-- player has walked on along the current walk.
local WORLD_INTERVAL, WORLD_MOVED = 0.25, 10
local function worldTick(pin, elapsed)
	-- (Under OpenMap's own view the map's canvas doesn't show: its stand-in map's pin draws instead, Nav/MapCanvas.lua.)
	if pin.view.covered then return end
	pin.elapsed = (pin.elapsed or 0) + elapsed
	if sparkling then
		if pin.elapsed < SPARKLE_INTERVAL then return end
		pin.elapsed = 0
		local now = sparkleClock()
		if now - progressAt >= PROGRESS_INTERVAL then
			progressAt = now
			sparkleProgress()
		end
		drawWorldSparkles(pin)
		return
	end
	if drawingIn() then
		if pin.elapsed < SPARKLE_INTERVAL then return end
		pin.elapsed = 0
		paint(pin, pin.strokes)
		return
	end
	if pin.elapsed < WORLD_INTERVAL then return end
	pin.elapsed = 0
	local first = paths[1]
	if not (first and first.kind == "walk" and not first.later) then return end
	local pc, px, py = playerPosition()
	if not pc then return end
	local dx, dy = px - (pin.drawnX or px), py - (pin.drawnY or py)
	if advance(pc, px, py) or (live and dx * dx + dy * dy >= WORLD_MOVED * WORLD_MOVED) then drawWorld(pin) end
end

-- The frame for the strokes: on the canvas at its top left, under every pin,
-- no mouse; its OnUpdate runs only while the map shows it (a child of the
-- map's view frame, as every frame of Polestar's on a map: Nav/MapCanvas.lua).
local function ensureWorldPin(v)
	local pin = worldPins[v]
	if pin then return pin end
	local canvas = v.canvas
	pin = newOwner(ns.CreateFrameUnder("Frame", nil, v.frame))
	pin.view, pin.strokes, pin.projection = v, v == view and worldStrokes or Strokes.New(), { us = {}, vs = {} }
	pin:SetPoint("TOPLEFT", canvas, "TOPLEFT", 0, 0)
	pin:EnableMouse(false)
	pin:SetScript("OnUpdate", ns.Safe(worldTick))
	worldPins[v] = pin
	if v == view then worldPin = pin end
	return pin
end

-- The open map shows the strokes when there is a route for it (nothing is
-- made before then); a closed map draws as it opens.
local function refreshView(v)
	if not v.shown then return end
	local world = surfaces()
	local pin = worldPins[v]
	if world and #paths > 0 then
		pin = ensureWorldPin(v)
		pin:SetFrameLevel(v:Level("PIN_FRAME_LEVEL_QUEST_BLOB"))
		pin:Show()
		drawWorld(pin)
	elseif pin then
		pin.strokes.n = 0
		paint(pin, pin.strokes)
		pin:Hide()
	end
end

local function refreshWorld()
	for i = 1, #views do refreshView(views[i]) end
end

local function onView(v, what)
	if what == "show" or what == "map" or what == "size" or what == "scale" then refreshView(v) end
end

local function installWorld()
	if view then return true end
	local M = ns.MapCanvas
	view = WorldMapFrame and M and M.Watch(WorldMapFrame, onView) or nil
	if view then table.insert(views, 1, view) end
	return view ~= nil
end

---------------------------------------------------------------------------
-- The minimap: one frame over its face, just under Polestar.Pins' trail and pins.
---------------------------------------------------------------------------

local minimapStrokes = Strokes.New(MINIMAP_LIMIT)
local mm, driver
local minimapView = { width = 0, height = 0, scale = 1, colors = colors }
local last = {}
local elapsedSince = 0

-- One minimap draw, for minimapSparkle (Sparkle.Emit's fn).
local minimapDraw = { used = 0 }

local function minimapSparkle(wx, wy, k, nx, ny, fade)
	local d, st = minimapDraw, sparkleStyle
	local alpha, scale, rotation, side = Sparkle.Twinkle(k, d.now, st, fade)
	alpha = alpha * d.strength * d.alpha
	if alpha <= 0.01 then return end
	local s = st.size * scale * d.size
	local shift = side * st.jitter * s / d.perYard
	local x, y = Strokes.Project(wx + nx * shift, wy + ny * shift, d.px, d.py, d.radius, d.cosine, d.sine)
	local on = d.square and (abs(x) <= d.limX and abs(y) <= d.limY) or (not d.square and Sparkle.OnFace(x, y, false, d.inset))
	if on then
		local used = d.used + 1
		d.used = used
		sparkle(d.owner, used, d.width / 2 + x * d.half, -d.height / 2 + y * d.half, s, alpha, rotation, d.color)
		if used >= st.max then return false end
	end
end

-- Sparkles along runList (froms as mapSparkles') on a minimap-like face
-- `owner`, width x height, centred on the player (pc, px, py) and showing
-- `radius` yards turned by `facing`; size: the minimap size (SIZE_KEYS),
-- alpha over every sparkle; cropX, cropY: px a cropped square map leaves off
-- its sides and top/bottom. The minimap and the page's preview draw through it.
local function minimapSparkles(owner, runList, froms, pc, px, py, radius, facing, square, width, height, size, alpha, cropX, cropY)
	local d = minimapDraw
	d.used = 0
	local side = height > 0 and height < width and height or width
	local half = side / 2
	if pc and radius and radius > 0 and half > 0 and #runList > 0 then
		local st = sparkleStyle
		local now = sparkleClock()
		local at = sparklePhase(now)
		local perYard = half / radius
		local spacing = st.spacing / perYard
		d.owner, d.size, d.alpha = owner, size, alpha
		d.now, d.perYard, d.px, d.py, d.radius, d.square, d.width, d.height, d.half = now, perYard, px, py, radius, square, width, height, half
		local margin = st.size * size / 2 / half
		d.inset = 1 - margin
		-- A cropped square map's shown part: cropX, cropY off its reach, in half-side units.
		local offX, offY = square and (cropX or 0) / half or 0, square and (cropY or 0) / half or 0
		d.limX, d.limY = width / (2 * half) - margin - offX, (height > 0 and height / (2 * half) or 1) - margin - offY
		d.cosine, d.sine = cos(facing or 0), sin(facing or 0)
		-- Only the stretches near the player: the face, turned any way, lies
		-- within radius * hypot(spanX, spanY), and a sparkle on it up to its jitter off the run.
		local reach = radius * math.sqrt((width / (2 * half)) ^ 2 + (height / (2 * half)) ^ 2) + st.jitter * 1.2 * st.size * size / perYard + 1
		local x1, x2, y1, y2 = px - reach, px + reach, py - reach, py + reach
		local budget = SPARKLE_SCAN
		for i = 1, #runList do
			local run = runList[i]
			if d.used >= st.max or budget <= 0 then break end
			if run.c == pc then
				d.color, d.strength = runLook(run)
				local from = froms and froms[i] or 0
				for j = 1, Sparkle.Spans(run, run.xs, run.ys, x1, x2, y1, y2, spans) do
					budget = budget - Sparkle.Emit(run, from, spacing, at, budget, minimapSparkle, spans[j * 2 - 1], spans[j * 2])
					if d.used >= st.max or budget <= 0 then break end
				end
			end
		end
	end
	finishSparkles(owner, d.used)
end

local function drawMinimapSparkles(pc, px, py, radius, facing, square, width, height, cropX, cropY)
	minimapSparkles(mm, runs, runFrom, pc, px, py, radius, facing, square, width, height, mmSize, mmAlpha, cropX, cropY)
end

-- The minimap's dots flow toward the goal (RouteStrokes' view.phase) at the
-- sparkles' default pace: the distance a sparkle drifts a second, in dot
-- spacings; under ui.reduceMotion they hold still at half a spacing.
local TRAIL_INTERVAL = 1 / 20 -- flowing dots' redraws a second, at most
local trailPace -- px a second
local function crawling()
	return lineStyle == "dots" and not reduceMotion
end
local function trailPhase()
	if lineStyle ~= "dots" then return 0 end
	if not crawling() then return 0.5 end
	if not trailPace then
		local st = Sparkle and Sparkle.Style(function(key) return Sparkle.DEFAULTS[key] end)
		trailPace = st and st.flow * st.spacing or Strokes.SPACING / 1.5
	end
	return (sparkleClock() * trailPace / dotSpacing) % 1
end

-- The minimap's view as last read or handed over (Pins.WatchMinimapView
-- hands over every change): the driver's ticks draw from it and read nothing.
local seen = { ok = false }

-- given: pc .. square come from Pins' sampling of the view (WatchMinimapView).
local function drawMinimap(force, given, pc, px, py, radius, facing, square)
	local C = ns.Compat
	if not given then
		if C and C.GetPlayerWorldPosition then pc, px, py = C.GetPlayerWorldPosition() end
		radius, facing, square = ns.Pins.MinimapView()
	end
	seen.ok, seen.c, seen.x, seen.y, seen.radius, seen.facing, seen.square = pc ~= nil, pc, px, py, radius, facing, square
	-- An unreadable (secret) position or facing hides the line, with no error (NAV_QA C5).
	local secret = C and C.IsSecret
	if secret and (secret(pc) or secret(px) or secret(py) or secret(radius) or secret(facing)) then
		if minimapStrokes.n > 0 then
			minimapStrokes.n = 0
			paint(mm, minimapStrokes)
		end
		finishSparkles(mm, 0)
		last.revision = nil
		return
	end
	-- mm covers the minimap (SetAllPoints): its size is the minimap's. It does not clip (Pins.MinimapCover's open):
	-- the strokes and sparkles keep inside a cropped square map's shown part themselves.
	local width, height, scale = Minimap:GetWidth(), Minimap:GetHeight(), mm:GetEffectiveScale()
	local cropX, cropY = ns.Pins.FACE.cropX, ns.Pins.FACE.cropY
	-- The sparkles: no line but a walk with no walking path known, drawn dashed over them (#3418).
	if sparkling then
		drawMinimapSparkles(pc, px, py, radius, facing, square, width, height, cropX, cropY)
		if #guesses == 0 then
			if minimapStrokes.n > 0 then
				minimapStrokes.n = 0
				paint(mm, minimapStrokes)
			end
			last.revision = nil
			return
		end
	else
		finishSparkles(mm, 0)
	end
	local phase = trailPhase()
	if not force and last.c == pc and last.x == px and last.y == py and last.radius == radius and last.facing == facing
		and last.square == square and last.width == width and last.height == height and last.scale == scale
		and last.cropX == cropX and last.cropY == cropY and last.revision == revision and last.phase == phase then
		return
	end
	last.c, last.x, last.y, last.radius, last.facing, last.square = pc, px, py, radius, facing, square
	last.width, last.height, last.scale, last.revision, last.phase = width, height, scale, revision, phase
	last.cropX, last.cropY = cropX, cropY
	if advance(pc, px, py) then
		for v, pin in pairs(worldPins) do
			if pin:IsShown() and v.shown then drawWorld(pin) end
		end
	end
	local v = minimapView
	v.c, v.x, v.y, v.radius, v.facing, v.square = pc, px, py, radius, facing, square
	v.width, v.height, v.cropX, v.cropY = width, height, cropX, cropY
	mm.opacity = look(v, "minimap", scale)
	v.goalC, v.goalX, v.goalY, v.goalRadius = not sparkling and goalC or nil, goalX, goalY, MINIMAP_GOAL
	-- The flowing dots: their segments kept, so a flow tick only moves them (Strokes.Flow).
	v.phase, v.record = phase, crawling()
	v.from, v.fromIndex, v.fromC, v.fromX, v.fromY = live ~= nil and (not sparkling or guesses[1] == paths[1]), live, liveC, liveX, liveY
	Strokes.Minimap(minimapStrokes, sparkling and guesses or paths, v)
	paint(mm, minimapStrokes, sparkling and minimapStrokes.n or nil)
end

-- Whether the minimap's line moves on its own (the sparkles, the draw-in,
-- the flowing dots): only then does the driver run. Everything else it
-- shows changes with the minimap's view (WatchMinimapView), the route or a
-- setting, each of which draws it at once: standing still with a still line
-- costs no per-frame work.
local function animating()
	return sparkling or drawingIn() or crawling()
end

local function hideMinimap()
	if not mm then return end
	if minimapStrokes.n > 0 then
		minimapStrokes.n = 0
		paint(mm, minimapStrokes)
	end
	finishSparkles(mm, 0)
	last.revision = nil
	mm:Hide()
	if driver then driver:Hide() end
end

local function tick(_, elapsed)
	if ns.Pins and ns.Pins.MinimapVisible and not ns.Pins.MinimapVisible() then
		if Minimap and Minimap:IsVisible() then
			hideMinimap()
			if ns.Pins.CheckMinimap then ns.Pins.CheckMinimap() end
		end
		return
	end
	elapsedSince = elapsedSince + elapsed
	local growing = drawingIn()
	local interval = (sparkling or growing) and SPARKLE_INTERVAL or crawling() and TRAIL_INTERVAL or DRIVE_INTERVAL
	if elapsedSince < interval then return end
	elapsedSince = 0
	if sparkling then
		local now = sparkleClock()
		if now - progressAt >= PROGRESS_INTERVAL then
			progressAt = now
			sparkleProgress()
		end
	elseif not growing and crawling() and last.revision == revision
		and Minimap:GetWidth() == last.width and Minimap:GetHeight() == last.height and mm:GetEffectiveScale() == last.scale then
		-- Nothing but the flow changed since the layout (a change to the view, the
		-- route or a setting lays it out at once): the dots move along it.
		local phase = trailPhase()
		if phase == last.phase then return end
		if Strokes.Flow(minimapStrokes, phase) then
			last.phase = phase
			paint(mm, minimapStrokes)
			return
		end
	end
	drawMinimap(false, seen.ok, seen.c, seen.x, seen.y, seen.radius, seen.facing, seen.square)
	if growing and mm:IsShown() then paint(mm, minimapStrokes) end
	-- The draw-in over (or the style changed under it): the driver sleeps.
	if not animating() then driver:Hide() end
end

local function ensureMinimap()
	if mm or not Minimap then return mm ~= nil end
	mm = newOwner(ns.Pins.MinimapCover(3, true))
	mm:EnableMouse(false)
	driver = ns.CreateFrameUnder("Frame", nil, mm)
	driver:SetScript("OnUpdate", ns.Safe(tick))
	driver:Hide()
	return true
end

-- Each frame the minimap's view changed (Pins.WatchMinimapView). Its own
-- name: the maps' onView above is the one every map canvas watches.
local function onMinimapView(pc, px, py, radius, facing, square)
	if not (mm and mm:IsShown()) then return end
	elapsedSince = 0
	drawMinimap(false, true, pc, px, py, radius, facing, square)
end

local function refreshMinimap()
	local _, minimap = surfaces()
	if not (minimap and #paths > 0) then
		hideMinimap()
		ns.Pins.WatchMinimapView("routeLines", nil)
		return
	end
	if not ensureMinimap() then return end
	ns.Pins.WatchMinimapView("routeLines", onMinimapView)
	if Minimap:IsVisible() and ns.Pins.MinimapVisible and not ns.Pins.MinimapVisible() then
		hideMinimap()
		if ns.Pins.CheckMinimap then ns.Pins.CheckMinimap() end
		return
	end
	mm:Show()
	drawMinimap(true)
	elapsedSince = 0
	driver:SetShown(animating())
end

---------------------------------------------------------------------------
-- Wiring
---------------------------------------------------------------------------

-- Each leg kind's colour: the player's own (COLOR_KEYS), else the theme's
-- token for it; the outline under them the theme's scrim.
local function recolor()
	local T = ns.Theme
	for kind, token in pairs(TOKEN) do
		local c, mine = colors[kind], ownColor(RouteLines.COLOR_KEYS[kind])
		if mine then
			c[1], c[2], c[3] = mine[1], mine[2], mine[3]
		elseif T and T.Color then
			c[1], c[2], c[3] = T.Color(token)
		else
			c[1], c[2], c[3] = 1, 1, 1
		end
	end
	if T and T.Color then under[1], under[2], under[3] = T.Color("scrim") end
end

function RouteLines.Refresh()
	restyle()
	rebuild()
	startDrawIn()
	rebuildRuns()
	revision = revision + 1
	installWorld()
	refreshWorld()
	refreshMinimap()
end

-- The world map frame the strokes are painted on (hidden while there is
-- nothing to draw), or nil before the first (tests and diagnostics).
function RouteLines.GetWorldFrame()
	return worldPin
end

-- The minimap's frame the same way: hidden while the minimap has no line.
function RouteLines.GetMinimapFrame()
	return mm
end

-- Strokes drawn on a surface ("world" | "minimap"): the buffer the painter
-- last copied (tests and diagnostics).
function RouteLines.GetStrokes(surface)
	return surface == "minimap" and minimapStrokes or worldStrokes
end

-- The minimap size drawn: the drawn style's own, in range (tests and diagnostics).
function RouteLines.MinimapSize()
	return mmSize
end

-- The style drawn: "line", "dots" or "sparkle" (nav.lineStyle, the dots for
-- sparkles under ui.reduceMotion) (tests, the welcome's previews).
function RouteLines.Style()
	return lineStyle
end

-- The sparkles shown on a surface ("world" | "minimap") and the runs they
-- sit on, while nav.lineStyle is "sparkle" (tests and diagnostics).
function RouteLines.GetSparkles(surface)
	local owner = surface == "minimap" and mm or worldPin
	return owner and owner:IsShown() and owner.sparkles or 0, runs
end

-- Put the sparkle settings to one of Sparkle.PRESETS ("subtle", "default",
-- "dazzling"). -> true when it is one
function RouteLines.ApplySparklePreset(name)
	local preset = Sparkle and Sparkle.PRESETS[name]
	if not preset then return false end
	for key, value in pairs(preset) do ns.Set("nav." .. key, value) end
	return true
end

-- A leg kind's colour when the player picked none of their own: the walk's
-- the route colour (nav.dotColor) or the theme's, the others the theme's.
-- -> r, g, b
function RouteLines.DefaultColor(kind)
	local tint = kind == "walk" and RouteLines.DOT_COLORS[ns.Get("nav.dotColor")]
	if tint then return tint[1], tint[2], tint[3] end
	-- Danger: one saturated red on every look; the themes' soft salmon vanishes on green ground.
	if kind == "danger" then return DANGER_RED[1], DANGER_RED[2], DANGER_RED[3] end
	local T = ns.Theme
	if T and T.Color and TOKEN[kind] then return T.Color(TOKEN[kind]) end
	return 1, 1, 1
end

---------------------------------------------------------------------------
-- The painters for a sandbox: the Route lines page's preview
-- (Maps/RouteOptions.lua) draws its own route on a frame of its own with the
-- maps' look, strokes and sparkles; never the live surfaces.
---------------------------------------------------------------------------

-- A frame made ready to paint on, with pools of its own. -> the frame
RouteLines.NewCanvas = newOwner

-- Strokes (a Strokes.New buffer) onto a canvas, every one (no draw-in);
-- canvas.opacity fades them, as the maps' surfaces.
function RouteLines.Paint(owner, strokes)
	paint(owner, strokes, strokes.n)
end

-- A Strokes view's look as a surface ("world" | "minimap") draws it now,
-- scale its screen pixels per unit. -> the strokes' opacity
RouteLines.Look = look

-- Draw paths (Strokes.Path) as the sparkles' runs, as the maps take them
-- (nav.sparkleLater); nil while the sparkles are not drawn.
function RouteLines.SparkleRuns(drawPaths)
	if not (sparkling and sparkleStyle) then return nil end
	return Sparkle.Paths(drawPaths, sparkleStyle.later)
end

-- Sparkles on a canvas, while they are drawn (RouteLines.SparkleRuns):
-- MapSparkles(canvas, runs, froms, P, width, height, zoom, alpha) and
-- MinimapSparkles(canvas, runs, froms, c, x, y, radius, facing, square,
-- width, height, size, alpha), as the maps draw theirs.
RouteLines.MapSparkles = mapSparkles
RouteLines.MinimapSparkles = minimapSparkles

-- Hides every sparkle on a canvas.
function RouteLines.ClearSparkles(owner)
	finishSparkles(owner, 0)
end

ns.On("NAV_ROUTE_GEOMETRY", function()
	if ns.IsLoggedIn() then RouteLines.Refresh() end
end)

-- Hidden: the minimap's line goes (the map's goes with its view frame);
-- shown again, both draw afresh.
ns.On("POLESTAR_HIDDEN", function()
	if not ns.IsLoggedIn() then return end
	refreshWorld()
	refreshMinimap()
end)

-- Minimap parked at alpha 0 while kept shown: clear/hide its line and stop
-- ticking; once alpha returns, show again and let Pins' view redraw it.
ns.On("MINIMAP_VISIBLE", function(shown)
	if not ns.IsLoggedIn() then return end
	if not shown then
		hideMinimap()
		return
	end
	local _, minimap = surfaces()
	if not (minimap and #paths > 0) or not mm then return end
	mm:Show()
	elapsedSince = 0
	driver:SetShown(animating())
end)

-- The guide window shown or hidden (ui.shown, an instance hide): the lines
-- go and come back with it while nav.hidePinsWithGuide is on.
local function guideShown()
	if ns.IsLoggedIn() and ns.Get("nav.hidePinsWithGuide") then RouteLines.Refresh() end
end
ns.On("GUIDE_SHOWN", guideShown)

local WATCH = {
	["nav.routeLines"] = true, ["nav.worldPins"] = true, ["nav.minimapPins"] = true, ["nav.minimapRoute"] = true, ["nav.worldRoute"] = true,
	["nav"] = true, [""] = true, ["nav.lineStyle"] = true, ["nav.sparkleLater"] = true, ["nav.dangerLine"] = true,
	["nav.hidePinsWithGuide"] = true,
	-- Reduce motion turns sparkles into dots.
	["ui"] = true, ["ui.reduceMotion"] = true,
}
-- Settings that change only how the line looks: redrawn as for a theme change.
local LOOK = {
	["nav.dotColor"] = true, ["nav.minimapRouteAlpha"] = true, ["nav.lineWidth"] = true,
	["nav.minimapLineSize"] = true, ["nav.minimapDotsSize"] = true, ["nav.minimapSparkleSize"] = true,
	["nav.worldRouteAlpha"] = true, ["nav.laterAlpha"] = true, ["nav.walkedFade"] = true, ["nav.routeChevrons"] = true,
	["nav.flightDash"] = true, ["nav.dotSize"] = true, ["nav.dotSpacing"] = true, ["nav.drawIn"] = true, ["nav.lineOutline"] = true,
}
for _, key in pairs(RouteLines.COLOR_KEYS) do LOOK["nav." .. key] = true end
ns.On("SETTING_CHANGED", function(path)
	if path == "ui.reduceMotion" or path == "ui" or path == "" then
		reduceMotion = ns.Get("ui.reduceMotion") and true or false
	end
	if not ns.IsLoggedIn() then return end
	if path == "ui.shown" then return guideShown() end
	if WATCH[path] then
		recolor()
		RouteLines.Refresh()
	elseif LOOK[path] then
		recolor()
		restyle()
		revision = revision + 1
		refreshWorld()
		refreshMinimap()
	elseif sparkling and type(path) == "string" and Sparkle.DEFAULTS[path:match("^nav%.(.+)$") or ""] ~= nil then
		-- The look alone: the sparkles move, so the next draw shows it.
		restyle()
	end
end)

ns.OnLogin(function()
	local T = ns.Theme
	if T and T.OnChanged then
		T.OnChanged(function()
			themeRevision = themeRevision + 1
			recolor()
			revision = revision + 1
			refreshWorld()
			refreshMinimap()
		end)
	end
	recolor()
	RouteLines.Refresh()
	if ns.MapCanvas then
		ns.MapCanvas.OnAdd(function(map)
			local v = ns.MapCanvas.Watch(map, onView)
			if not v then return end
			views[#views + 1] = v
			refreshView(v)
		end, true)
	end
	-- Blizzard_WorldMap may load after login: watch the map when it does,
	-- as Polestar.Pins does (review P3-8).
	if view then return end
	local function onLoaded(_, name)
		if name == "Blizzard_WorldMap" and installWorld() then
			ns.UnregisterEvent("ADDON_LOADED", onLoaded)
			refreshWorld()
		end
	end
	ns.RegisterEvent("ADDON_LOADED", onLoaded)
end)
