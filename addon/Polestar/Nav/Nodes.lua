-- Node spawn markers (Polestar 0.4.4, Fitz: "I've loaded the guide for copper ore. Copper Ore spawn locations have
-- spawned on my map. I run around collecting and mine. Simple."). While a gathering guide's tab is open, active or
-- not, every known spawn point of the node kinds its current step gathers (Engine.TabNodeWants) shows:
--   zone maps (the world map's zone views, and the maps other addons register through MapCanvas.Add, a stitched
--               world map included): the kind's own item icon, cut round, on a soft shadow (no rim: the picture is
--               the marker). Never on a continent or the world (a dense layer, #4520), nor on any view zoomed out
--               so far that one unit on screen spans more than MAX_VIEW_YARDS (no carpet of dots);
--   the minimap: a thin hollow ring, neutral light grey, so the game's own tracking blip shows through it where a
--               node is up. Drawn under the pins' frames; local only (the cells around the player), at most
--               MAX_MINIMAP rings (the nearest), placed again only when the minimap's view changes
--               (Pins.WatchMinimapView) or the markers do.
-- The data: Core/NodeData.lua (`profession gathering spawns`). The switches: each guide's own (the guide window's line
-- under a gathering step's areas: Nodes.StepLine, Nodes.GuideOn / GuideSet; kept per character), and nav.gatherNodes
-- in Settings, the master over them all (off: no spawns anywhere) and a guide's switch while it has never been
-- touched. The surfaces follow nav.worldPins and nav.minimapPins and pause with the step's pins (Nav/Layers.lua passes
-- them in Nodes.Update).
--
--   Nodes.Update(world, minimap)      the surfaces Nav's layers draw on now; wants read again
--   Nodes.StepLine(stepIndex)         -> { on, master, kind, category, texts = { … } } for the active guide's step, or nil
--   Nodes.GuideOn(id), GuideSet(id, on)  a guide's own switch (CharState `gatherSpawns`: only the guides turned off)
--   Nodes.KindsOf(want)               -> kind indexes (NodeData.kinds) a want (Engine's Own.nodeWant) shows
--   Nodes.Selected()                  -> the kind indexes shown now (sorted), for the tests
--   Nodes.Near(names, c, wx, wy, yd)  -> whether a spawn of the kinds named ("Sagefish School,Floating Debris": a
--                                        water's `nodes`) lies within yd yards of the world point (Engine's shore rule)
--   Nodes.stats                       { mmDraws, mmVisited, mmShown, worldDraws, worldShown, redraws } (tests, diagnostics)

local ADDON, ns = ...
local Nav = ns.Nav
local L = ns.L

local Nodes = {}
Nav.nodes = Nodes
ns.Nodes = Nodes

ns.RegisterDefaults("nav", { gatherNodes = true })

local MEDIA = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Nav\\"
local MAP_MEDIA = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Map\\"
local floor, sqrt, abs, min = math.floor, math.sqrt, math.abs, math.min
local CELL = 200 -- yards a grid square of the point index
local MAX_MINIMAP = 80
local MAX_WORLD = 2000
-- An icon's size on screen, the map zoomed out and in, times "World map size" (nav.worldIconSize): smaller than the
-- guide's own pins, and never larger zoomed in, where the spawns spread out (Fitz, 0.4.4: "way too big").
local WORLD_PX, WORLD_PX_ZOOMED = 13, 12
local ICON_ZOOM = 0.12 -- an item icon's edge cut away on each side: its art (the ore, the herb) fills the disc, never the icon's frame
local SHADOW_SCALE = 1.25 -- Media/Nav/node-shadow's size to the icon's (its soft edge past the icon's)
local MINIMAP_PX = 18 -- a ring's size (Media/Nav/node-ring: its hole about 9 px, the tracking blip's dot inside)
-- The minimap's rings and beast dots are neutral, a light grey over the texture's faint dark outline, a little
-- see-through: the game's yellow tracking dot (Find Minerals, Find Herbs) reads inside them (orange
-- rings made it hard to see). The zone map keeps each kind's item art.
local MINIMAP_RGB, MINIMAP_ALPHA = { 0.9, 0.9, 0.88 }, 0.75
local MAX_VIEW_YARDS = 22 -- the most yards one unit on screen may span for markers to show
local ZONE_TYPE = 3 -- Enum.UIMapType.Zone
local ARROW_R, ARROW_FADE = 9, 0.35 -- a ring over the player's arrow on the minimap fades (as Pins' marks do)
local DIGITS = "0123456789ABCDEFGHIJKLMNOPQRSTUVWYabcdefghijklmnopqrstuvwy+/"
local STEPS = 3599

Nodes.stats = { mmDraws = 0, mmVisited = 0, mmShown = 0, worldDraws = 0, worldShown = 0, redraws = 0 }
local stats = Nodes.stats

-- A kind's colour: the metal's, the herb's, the water's; a variant (Poor Copper Vein) its kind's.
local COLORS = {
	["Copper Vein"] = { 0.93, 0.55, 0.3 }, ["Tin Vein"] = { 0.72, 0.78, 0.72 }, ["Silver Vein"] = { 0.86, 0.9, 0.98 },
	["Iron Deposit"] = { 0.78, 0.5, 0.38 }, ["Gold Vein"] = { 1, 0.84, 0.3 }, ["Mithril Deposit"] = { 0.45, 0.88, 0.82 },
	["Truesilver Deposit"] = { 0.78, 0.88, 1 }, ["Small Thorium Vein"] = { 0.5, 0.85, 0.45 }, ["Rich Thorium Vein"] = { 0.35, 0.75, 0.4 },
	["Dark Iron Deposit"] = { 0.82, 0.35, 0.3 }, ["Incendicite Mineral Vein"] = { 1, 0.5, 0.22 },
	["Lesser Bloodstone Deposit"] = { 0.9, 0.3, 0.35 }, ["Indurium Mineral Vein"] = { 0.66, 0.6, 0.82 },
	["Chunk of Amber"] = { 1, 0.7, 0.3 },
	Peacebloom = { 1, 0.98, 0.78 }, Silverleaf = { 0.78, 0.96, 0.62 }, Earthroot = { 0.84, 0.68, 0.42 },
	Mageroyal = { 0.96, 0.62, 0.86 }, Briarthorn = { 0.62, 0.86, 0.46 }, Stranglekelp = { 0.38, 0.78, 0.62 },
	Bruiseweed = { 0.64, 0.54, 0.88 }, ["Wild Steelbloom"] = { 0.74, 0.78, 0.84 }, ["Grave Moss"] = { 0.58, 0.68, 0.48 },
	Kingsblood = { 0.92, 0.38, 0.38 }, Liferoot = { 0.58, 0.84, 0.38 }, Fadeleaf = { 0.66, 0.76, 0.96 },
	Goldthorn = { 0.96, 0.82, 0.32 }, ["Khadgar's Whisker"] = { 0.88, 0.86, 0.56 }, Wintersbite = { 0.78, 0.92, 1 },
	Firebloom = { 1, 0.52, 0.26 }, ["Purple Lotus"] = { 0.74, 0.48, 0.94 }, ["Arthas' Tears"] = { 0.58, 0.64, 0.98 },
	Sungrass = { 1, 0.92, 0.42 }, Blindweed = { 0.54, 0.64, 0.42 }, ["Ghost Mushroom"] = { 0.78, 0.96, 0.96 },
	Gromsblood = { 0.8, 0.28, 0.32 }, ["Golden Sansam"] = { 1, 0.76, 0.32 }, Dreamfoil = { 0.62, 0.88, 0.78 },
	["Mountain Silversage"] = { 0.82, 0.92, 0.86 }, Plaguebloom = { 0.68, 0.78, 0.36 }, Icecap = { 0.82, 0.96, 1 },
	["Black Lotus"] = { 0.56, 0.44, 0.62 },
}
local LINE_COLOR = { [186] = { 0.82, 0.74, 0.62 }, [182] = { 0.6, 0.9, 0.5 }, [356] = { 0.5, 0.8, 1 } }
local BEAST_COLOR = { 0.92, 0.5, 0.36 } -- Skinning's creatures, unlike any ore, herb or water

---------------------------------------------------------------------------
-- The kinds and their points (Core/NodeData.lua)
---------------------------------------------------------------------------

-- kinds[i] = { name, line, skill, base (index or 0), icon (item id), items = { id, … }, object, color }
local kinds, byName
local function kindList()
	if kinds then return kinds end
	kinds, byName = {}, {}
	local D = ns.NodeData
	for i, k in ipairs(D and D.kinds or {}) do
		local items = {}
		for id in tostring(k[6] or ""):gmatch("%d+") do items[#items + 1] = tonumber(id) end
		kinds[i] = { name = k[1], line = k[2], skill = k[3], base = k[4] or 0, icon = k[5] ~= 0 and k[5] or nil, items = items,
			object = k[7] ~= 0 and k[7] or nil }
		byName[k[1]] = i
	end
	for i, k in ipairs(kinds) do
		local own = COLORS[k.name] or (k.base > 0 and COLORS[kinds[k.base].name]) or LINE_COLOR[k.line] or LINE_COLOR[186]
		kinds[i].color = own
	end
	return kinds
end
Nodes.Kinds = kindList

-- A kind's name in the player's language (its object's, Names), else the data's. A beast (a negative key: its
-- creature id) its creature's name.
function Nodes.KindName(i)
	local N = ns.Names
	if type(i) == "number" and i < 0 then
		local b = ns.NodeData and ns.NodeData.beasts and ns.NodeData.beasts[-i]
		return (N and N.Npc and N.Npc(-i)) or (b and b[1]) or nil
	end
	local k = kindList()[i]
	if not k then return nil end
	return (k.object and N and N.Object and N.Object(k.object)) or k.name
end

-- Every creature id of a beast's name (NodeData.beasts: one name may have several ids), by name.
local beastIds
local function beastsNamed(npc)
	local B = ns.NodeData and ns.NodeData.beasts or {}
	if not beastIds then
		beastIds = {}
		for id, b in pairs(B) do
			local list = beastIds[b[1]]
			if not list then
				list = {}
				beastIds[b[1]] = list
			end
			list[#list + 1] = id
		end
	end
	local b = B[npc]
	return b and beastIds[b[1]] or { npc }
end

local value = {}
for i = 1, #DIGITS do value[DIGITS:byte(i)] = i - 1 end

-- The kind indexes a marker want (Engine's Own.nodeWant: { line, kinds?, items?, beasts? }) shows: its named kinds,
-- else the kinds whose node gives an item it gathers, else (Fishing) every pool; each with its variants (a kind whose
-- base it is). Skinning's beasts: every creature id of each beast's name, as negative keys.
function Nodes.KindsOf(want, out)
	out = out or {}
	local list = kindList()
	if type(want) ~= "table" then return out end
	if type(want.beasts) == "table" then
		for _, b in ipairs(want.beasts) do
			for _, id in ipairs(beastsNamed(b.npc)) do out[-id] = true end
		end
		return out
	end
	local named = {}
	if type(want.kinds) == "table" and want.kinds[1] then
		for _, name in ipairs(want.kinds) do
			local i = byName[name]
			if i then named[i] = true end
		end
	elseif type(want.items) == "table" and want.items[1] then
		local items = {}
		for _, id in ipairs(want.items) do items[id] = true end
		for i, k in ipairs(list) do
			if k.line == want.line then
				for _, id in ipairs(k.items) do
					if items[id] then
						named[i] = true
						break
					end
				end
			end
		end
	elseif want.line == 356 then
		for i, k in ipairs(list) do
			if k.line == 356 then named[i] = true end
		end
	end
	for i, k in ipairs(list) do
		if named[i] or (k.base > 0 and named[k.base]) then out[i] = true end
	end
	return out
end

-- Each kind's points in world yards (its key: a NodeData kind index, or a beast's negative creature id), decoded the
-- first time the kind shows and kept: store[key] = { key, n, c = {}, x = {}, y = {}, grid = { [c][gx][gy] = { i, … } } }.
-- A step or area change only swaps which stores show (`active`); nothing is decoded or rebuilt again (a store whose
-- maps had no frame yet is decoded again once they do).
local store = {}
local active, count = {}, 0 -- the stores shown, in key order; their points in all
local selected = {} -- key -> true, the keys shown

local function decodeInto(s, C, map, frame, digits)
	local c0, x0, y0, m0 = s.c, s.x, s.y, s.m
	for i = 1, #digits - 3, 4 do
		local a, b, c2, d = digits:byte(i, i + 3)
		local x = (value[a] * 60 + value[b]) / STEPS * 100
		local y = (value[c2] * 60 + value[d]) / STEPS * 100
		local c, wx, wy = C.MapToWorld(map, x, y, frame)
		if c then
			local n = s.n + 1
			s.n = n
			c0[n], x0[n], y0[n], m0[n] = c, wx, wy, map
			local gc = s.grid[c]
			if not gc then
				gc = {}
				s.grid[c] = gc
			end
			local gx, gy = floor(wx / CELL), floor(wy / CELL)
			local col = gc[gx]
			if not col then
				col = {}
				gc[gx] = col
			end
			local cell = col[gy]
			if not cell then
				cell = {}
				col[gy] = cell
			end
			cell[#cell + 1] = n
		else
			s.unresolved = true
		end
	end
end

local function storeOf(key)
	local s = store[key]
	if s and not s.unresolved then return s end
	local D, C = ns.NodeData, ns.Compat
	s = { key = key, n = 0, c = {}, x = {}, y = {}, m = {}, grid = {} }
	store[key] = s
	if not (D and C and C.MapToWorld) then
		s.unresolved = true
		return s
	end
	if key > 0 then
		local pattern = "[;]" .. key .. ":([^;]+)"
		for map, text in pairs(D.maps or {}) do
			local frame = text:sub(1, 1) == "e" and "e" or nil
			local digits = text:match(pattern)
			if digits then decodeInto(s, C, map, frame, digits) end
		end
	else
		local b = D.beasts and D.beasts[-key]
		for map, f, digits in tostring(b and b[3] or ""):gmatch("(%d+)([el]):([^;]+)") do
			decodeInto(s, C, tonumber(map), f == "e" and "e" or nil, digits)
		end
	end
	return s
end

local NONE = {}
function Nodes.Near(names, c, wx, wy, yards)
	kindList()
	local r2 = yards * yards
	for name in tostring(names or ""):gmatch("[^,]+") do
		local i = byName[name]
		local s = i and storeOf(i)
		local gc = s and s.grid[c]
		if gc then
			for gx = floor((wx - yards) / CELL), floor((wx + yards) / CELL) do
				local col = gc[gx]
				if col then
					for gy = floor((wy - yards) / CELL), floor((wy + yards) / CELL) do
						for _, n in ipairs(col[gy] or NONE) do
							if (s.x[n] - wx) ^ 2 + (s.y[n] - wy) ^ 2 <= r2 then return true end
						end
					end
				end
			end
		end
	end
	return false
end

---------------------------------------------------------------------------
-- What shows: every gathering tab's step (Engine.TabNodeWants), the setting, the surfaces
---------------------------------------------------------------------------

local worldOn, minimapOn = false, false
local drawnOnce = false -- Nodes.Update has drawn both maps once
local redrawWorld, redrawMinimap -- forward

local function enabled()
	return ns.Get("nav.gatherNodes") ~= false and not ns.Hidden()
end

-- Whether guide `id`'s spawns show: the master setting on and the guide's own switch not turned off (Mining
-- off must leave Herbalism's herbs).
function Nodes.GuideOn(id)
	if ns.Get("nav.gatherNodes") == false then return false end
	local off = id and ns.CharState().gatherSpawns
	return not (off and off[id] == false)
end

-- Read the wants again; swap the stores shown when the keys changed (or one waits for its maps). -> true when it did.
local function refresh()
	local want = {}
	local E = ns.Engine
	if enabled() and E and E.TabNodeWants then
		local ok, tabs = pcall(E.TabNodeWants)
		for _, t in ipairs(ok and tabs or {}) do
			if Nodes.GuideOn(t.guideId) then
				for _, w in ipairs(t.wants or {}) do Nodes.KindsOf(w, want) end
			end
		end
	end
	local same, waiting = true, false
	for k in pairs(want) do
		if not selected[k] then same = false end
		local s = store[k]
		if s and s.unresolved then waiting = true end
	end
	for k in pairs(selected) do
		if not want[k] then same = false end
	end
	if same and not waiting then return false end
	selected = want
	local keys = {}
	for k in pairs(want) do keys[#keys + 1] = k end
	table.sort(keys)
	active, count = {}, 0
	for i, k in ipairs(keys) do
		local s = storeOf(k)
		active[i] = s
		count = count + s.n
	end
	return true
end

function Nodes.Selected()
	local keys = {}
	for i, s in ipairs(active) do keys[i] = s.key end
	return keys
end

-- The spawn points of `want` (Nodes.KindsOf) inside an outline in world yards ({ c, pts = { x1, y1, x2, y2, … } }:
-- Engine's Own.areaWorld), the ones the markers draw there: { n, x = {}, y = {} }. A kind decoded once is read as it is
-- (a map of another continent still without its frame leaves this one's points as they are); nil while none of the
-- kinds has a point there yet (ask again later). Engine counts an area's spawns and tracks which the player has passed.
function Nodes.SpawnsIn(want, w)
	local pts = w and w.pts
	if not (pts and #pts >= 6) then return nil end
	local x0, x1, y0, y1 = math.huge, -math.huge, math.huge, -math.huge
	for i = 1, #pts, 2 do
		x0, x1 = min(x0, pts[i]), math.max(x1, pts[i])
		y0, y1 = min(y0, pts[i + 1]), math.max(y1, pts[i + 1])
	end
	local n = #pts
	local function inside(px, py)
		local inn, j = false, n - 1
		for i = 1, n, 2 do
			local ax, ay, qx, qy = pts[i], pts[i + 1], pts[j], pts[j + 1]
			if (ay > py) ~= (qy > py) and px < (qx - ax) * (py - ay) / (qy - ay) + ax then inn = not inn end
			j = i
		end
		return inn
	end
	local out = { n = 0, x = {}, y = {} }
	for key in pairs(Nodes.KindsOf(want)) do
		local s = store[key] or storeOf(key)
		local gc = s.grid[w.c]
		for gx = floor(x0 / CELL), floor(x1 / CELL) do
			local col = gc and gc[gx]
			for gy = floor(y0 / CELL), floor(y1 / CELL) do
				for _, i in ipairs(col and col[gy] or {}) do
					local px, py = s.x[i], s.y[i]
					if px >= x0 and px <= x1 and py >= y0 and py <= y1 and inside(px, py) then
						local k = out.n + 1
						out.n, out.x[k], out.y[k] = k, px, py
					end
				end
			end
		end
	end
	return out.n > 0 and out or nil
end

-- Nav's layers (Nav/Layers.lua) after a step, route, target or setting change: the wants read again, and both maps
-- drawn again only when the kinds shown or the surfaces changed (each call used to redraw both, 3-6 ms
-- and 0.5 MB). A setting the markers' look reads redraws on its own (SETTING_CHANGED below).
function Nodes.Update(world, minimap)
	world, minimap = world and true or false, minimap and true or false
	local surfaces = world ~= worldOn or minimap ~= minimapOn
	worldOn, minimapOn = world, minimap
	if refresh() or surfaces or not drawnOnce then
		drawnOnce = true
		stats.redraws = stats.redraws + 1
		redrawWorld()
		redrawMinimap()
	end
end

-- The guide window's line under a gathering step's areas: which spawns the maps show and whether they do. Its words,
-- longest first, for the window to keep the first that fits one line (UI/GuideFrameKindCraft.lua paintSpawns): the
-- kinds by name, two at most ("Copper spawns on your map and minimap", "Copper and Tin spawns …"), then their category
-- ("Ore spawns on your map and minimap": Ore, Herb, Beast, Fishing pool), then the short form ("Ore spawns on your
-- map"); off: "Copper spawns hidden", "Ore spawns hidden". Never a list cut with "and N more": past two kinds the
-- category says it. nil for a step that gathers nothing.
-- English node names drop the node's noun the line says anyway ("Copper Vein" -> "Copper"), else names sharing their
-- last word read it once ("Copper and Tin Vein").
local NODE_NOUN = { Vein = true, Deposit = true, School = true, Swarm = true }
local function joined(names)
	if #names == 0 then return nil end
	local locale = GetLocale and GetLocale() or "enUS"
	if locale == "enUS" or locale == "enGB" then
		local last = names[1]:match(" (%S+)$")
		local all = last ~= nil
		for i = 2, #names do
			if names[i]:match(" (%S+)$") ~= last then all = false break end
		end
		if all then
			local heads = {}
			for i, n in ipairs(names) do heads[i] = (i == #names and not NODE_NOUN[last]) and n or n:sub(1, -#last - 2) end
			names = heads
		end
	end
	if #names == 1 then return names[1] end
	local s = names[1]
	for i = 2, #names - 1 do s = string.format(L["%s, %s"], s, names[i]) end
	return string.format(L["%s and %s"], s, names[#names])
end

-- A literal key each (the locale sync reads them), looked up when said (the player's language loads after this file).
local function categoryOf(line)
	if line == 186 then return L["Ore"] end
	if line == 182 then return L["Herb"] end
	if line == 393 then return L["Beast"] end
	if line == 356 then return L["Fishing pool"] end
	return nil
end
function Nodes.StepLine(stepIndex)
	local E = ns.Engine
	local wants = E and E.StepNodeWants and E.StepNodeWants(stepIndex)
	if type(wants) ~= "table" or not wants[1] then return nil end
	local set, pools, category, lines = {}, false, nil, {}
	local list, names, seen = kindList(), {}, {}
	for _, w in ipairs(wants) do
		Nodes.KindsOf(w, set)
		if w.line == 356 and not (w.kinds and w.kinds[1]) then pools = true end
		local beasts = type(w.beasts) == "table" and w.beasts or {}
		category = category or categoryOf(beasts[1] and 393 or w.line)
		if w.line then lines[w.line] = true end
		-- Skinning: the creatures by name, most common first.
		for _, b in ipairs(beasts) do
			local name = Nodes.KindName(-b.npc)
			if name and not seen[name] then
				seen[name] = true
				names[#names + 1] = name
			end
		end
	end
	-- A paired gathering step (Herbalism + Mining) shows both skills' spawns.
	if lines[186] and lines[182] then category = L["Herb and ore"] end
	for i, k in ipairs(list) do
		if set[i] then
			local shown = k.base > 0 and set[k.base] and k.base or i
			if not seen[shown] then
				seen[shown] = true
				names[#names + 1] = Nodes.KindName(shown)
			end
		end
	end
	local kind
	if pools then
		kind = L["Fishing pool"]
	elseif #names <= 2 then
		kind = joined(names)
	end
	category = category or kind
	if not category then return nil end
	local master = ns.Get("nav.gatherNodes") ~= false
	local G = E.GetGuide and E.GetGuide()
	local on = Nodes.GuideOn(G and G.id)
	local texts, format = {}, string.format
	local function add(s)
		if s ~= texts[#texts] then texts[#texts + 1] = s end
	end
	if on then
		if kind then add(format(L["%s spawns on your map and minimap"], kind)) end
		add(format(L["%s spawns on your map and minimap"], category))
		add(format(L["%s spawns on your map"], category))
	else
		if kind then add(format(L["%s spawns hidden"], kind)) end
		add(format(L["%s spawns hidden"], category))
	end
	return { on = on, master = master, kind = kind, category = category, texts = texts }
end

---------------------------------------------------------------------------
-- The minimap: rings on one frame under Pins' (Minimap's level + 2)
---------------------------------------------------------------------------

local mm, mmRings, mmShown = nil, {}, 0
local near, nearS, nearD, nearX, nearY = {}, {}, {}, {}, {} -- the rings in view this draw: point, its store, distance², place
-- Reused by the draws with more than MAX_MINIMAP in view: the order by distance and the nearest kept.
local order, keepI, keepS, keepX, keepY = {}, {}, {}, {}, {}
local function nearer(a, b) return nearD[a] < nearD[b] end
local watching = false

local function ring(i)
	if not mm then
		mm = ns.CreateFrameUnder("Frame", nil, Minimap)
		mm:SetAllPoints(Minimap)
		mm:SetFrameLevel((Minimap:GetFrameLevel() or 1) + 2)
	end
	local t = mm:CreateTexture(nil, "ARTWORK")
	t:SetTexture(MEDIA .. "node-ring")
	mmRings[i] = t
	return t
end

local function hideRings(from)
	for i = from, mmShown do mmRings[i]:Hide() end
end

-- Place the rings for the view (pc, px, py: the player; radius yards to the rim; facing radians when the minimap
-- rotates; square). Visits only the grid squares the view touches.
local function drawMinimap(c0, x0, y0, radius, facing, square)
	stats.mmDraws = stats.mmDraws + 1
	if not (minimapOn and Minimap and c0 and radius and radius > 0 and count > 0) then
		hideRings(1)
		mmShown = 0
		return
	end
	local half = (Minimap:GetWidth() or 0) / 2
	if half <= 0 then return end
	local size = MINIMAP_PX * (tonumber(ns.Get("nav.minimapIconSize")) or 1)
	local lim = half - size / 2
	local reach = square and radius * 1.415 or radius
	local project = ns.Pins.Project
	local rotate = facing ~= nil
	local n = 0
	for a = 1, #active do
		local s = active[a]
		local gc = s.grid[c0]
		if gc then
			local sx, sy = s.x, s.y
			for gx = floor((x0 - reach) / CELL), floor((x0 + reach) / CELL) do
				local col = gc[gx]
				if col then
					for gy = floor((y0 - reach) / CELL), floor((y0 + reach) / CELL) do
						local cell = col[gy]
						if cell then
							for j = 1, #cell do
								local i = cell[j]
								stats.mmVisited = stats.mmVisited + 1
								local x, y = project(sx[i] - x0, sy[i] - y0, facing, radius, half, rotate, square, nil)
								local inside
								if square then inside = abs(x) <= lim and abs(y) <= lim else inside = x * x + y * y <= lim * lim end
								if inside then
									n = n + 1
									near[n], nearS[n], nearD[n], nearX[n], nearY[n] = i, s, x * x + y * y, x, y
								end
							end
						end
					end
				end
			end
		end
	end
	-- More than MAX_MINIMAP in view (zoomed far out in a dense zone): the nearest.
	local shown = n
	if n > MAX_MINIMAP then
		for k = 1, n do order[k] = k end
		for k = n + 1, #order do order[k] = nil end
		table.sort(order, nearer)
		for k = 1, MAX_MINIMAP do
			local o = order[k]
			keepI[k], keepS[k], keepX[k], keepY[k] = near[o], nearS[o], nearX[o], nearY[o]
		end
		for k = 1, MAX_MINIMAP do near[k], nearS[k], nearX[k], nearY[k] = keepI[k], keepS[k], keepX[k], keepY[k] end
		shown = MAX_MINIMAP
	end
	local alpha = tonumber(ns.Get("nav.minimapPinAlpha")) or 1
	for k = 1, shown do
		local t = mmRings[k] or ring(k)
		local key = nearS[k].key
		local beast = key < 0
		-- A beast: a small filled dot, unlike a node's ring (Skinning's markers are the creatures themselves).
		local style = beast and "beast" or "node"
		if t.style ~= style then
			t.style = style
			t:SetTexture(MEDIA .. (beast and "pin-fill" or "node-ring"))
		end
		t:SetSize(beast and size * 0.75 or size, beast and size * 0.75 or size)
		t:SetVertexColor(MINIMAP_RGB[1], MINIMAP_RGB[2], MINIMAP_RGB[3], 1)
		local x, y = nearX[k], nearY[k]
		local r = ARROW_R + size / 2
		t:SetAlpha((x * x + y * y < r * r and ARROW_FADE or 1) * alpha * MINIMAP_ALPHA)
		t:SetPoint("CENTER", Minimap, "CENTER", x, y)
		t:Show()
	end
	hideRings(shown + 1)
	mmShown = shown
	stats.mmShown = shown
end
Nodes.DrawMinimap = drawMinimap

local function onMinimapView(c0, x0, y0, radius, facing, square)
	drawMinimap(c0, x0, y0, radius, facing, square)
end

-- Draw now (the markers changed), and watch the minimap's view while there is something to place on it.
function redrawMinimap()
	local P = ns.Pins
	if not (P and P.WatchMinimapView and Minimap) then return end
	local want = minimapOn and count > 0
	if want ~= watching then
		watching = want
		P.WatchMinimapView("nav.nodes", want and onMinimapView or nil)
	end
	local C = ns.Compat
	if not want then
		drawMinimap(nil)
		return
	end
	local ok, c0, x0, y0 = pcall(C.GetPlayerWorldPosition)
	local radius, facing, square = P.MinimapView()
	drawMinimap(ok and c0 or nil, x0, y0, radius, facing, square)
end

---------------------------------------------------------------------------
-- Zone maps: icons on one frame per map view (MapCanvas), under every pin
---------------------------------------------------------------------------

local views = {} -- view -> { host, icons = { { icon, mask, shadow }, … }, n, xs, ys, ks }
local bounds = {} -- uiMapID -> { c, left, top, kx, ky } | false

local function boundsOf(mapID)
	local b = bounds[mapID]
	if b ~= nil then return b or nil end
	local C = ns.Compat
	if not (C and C.MapToWorld) then return nil end
	local c1, top, left = C.MapToWorld(mapID, 0, 0)
	local c2, bottom, right = C.MapToWorld(mapID, 100, 100)
	if c1 and c1 == c2 and top ~= bottom and left ~= right then
		b = { c = c1, left = left, top = top, right = right, bottom = bottom, kx = 1 / (right - left), ky = 1 / (bottom - top) }
		bounds[mapID] = b
		return b
	end
	return nil
end

-- The stitched world map of the map addon that registers OpenMapAPI, while it stitches (only read).
local function openMap()
	local O = _G.OpenMapAPI
	if type(O) ~= "table" or type(O.CanvasFromWorldPos) ~= "function" or type(O.IsStitched) ~= "function" then return nil end
	local ok, stitched = pcall(O.IsStitched)
	return ok and stitched and O or nil
end

local function marker(rec, i)
	local m = rec.icons[i]
	if m then return m end
	local host = rec.host
	m = { icon = host:CreateTexture(nil, "ARTWORK"), shadow = host:CreateTexture(nil, "BORDER") }
	m.shadow:SetTexture(MEDIA .. "node-shadow")
	if host.CreateMaskTexture and m.icon.AddMaskTexture then
		m.mask = host:CreateMaskTexture()
		m.mask:SetTexture(MEDIA .. "node-mask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
		m.mask:SetAllPoints(m.icon)
		m.icon:AddMaskTexture(m.mask)
	end
	rec.icons[i] = m
	return m
end

local function hideFrom(rec, from)
	for i = from, rec.n or 0 do
		local m = rec.icons[i]
		m.icon:Hide()
		m.shadow:Hide()
	end
end

-- The visible part of the canvas, in fractions of it (the stitched map shows only part of its canvas).
local function viewRect(v)
	local canvas = v.canvas
	local frame = canvas.GetParent and canvas:GetParent()
	local w, h = v.width or 0, v.height or 0
	if not frame or w <= 0 or h <= 0 then return 0, 0, 1, 1 end
	local cl, ct, cs = canvas:GetLeft(), canvas:GetTop(), canvas:GetEffectiveScale()
	local fl, ft, fr, fb, fs = frame:GetLeft(), frame:GetTop(), frame:GetRight(), frame:GetBottom(), frame:GetEffectiveScale()
	if not (cl and ct and fl and ft and fr and fb and cs and fs and cs > 0) or fr <= fl or ft <= fb then return 0, 0, 1, 1 end
	return (fl * fs - cl * cs) / (w * cs), (ct * cs - ft * fs) / (h * cs), (fr * fs - cl * cs) / (w * cs), (ct * cs - fb * fs) / (h * cs)
end

-- Whether view v may show markers, and its projection: project(c, wx, wy) -> canvas fractions u, v; the canvas units
-- one yard spans; the viewed map's bounds (nil on the stitched world map, where every point is a candidate and the
-- visible part of the canvas decides). nil when nothing may show: no marker, a continent or the world, or a view
-- zoomed out past MAX_VIEW_YARDS a unit on screen.
local function projectionOf(v)
	if not (worldOn and count > 0 and v.mapID) then return nil end
	local O = v.map == WorldMapFrame and openMap() or nil
	local project, perYard, b
	if O then
		project = function(c, x, y)
			local ok, u, w = pcall(O.CanvasFromWorldPos, c, x, y)
			if ok and type(u) == "number" and type(w) == "number" then return u, w end
		end
		local s = active[1]
		for a = 1, #active do
			if active[a].n > 0 then s = active[a] break end
		end
		local u1, w1 = project(s.c[1], s.x[1], s.y[1])
		local u2, w2 = project(s.c[1], s.x[1] + 100, s.y[1])
		if not (u1 and u2) then return nil end
		local du, dw = (u2 - u1) * v.width, (w2 - w1) * v.height
		perYard = sqrt(du * du + dw * dw) / 100
	else
		local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(v.mapID)
		if info and type(info.mapType) == "number" and info.mapType < ZONE_TYPE then return nil end
		b = boundsOf(v.mapID)
		if not b then return nil end
		project = function(c, x, y)
			if c ~= b.c then return nil end
			return (y - b.left) * b.kx, (x - b.top) * b.ky
		end
		perYard = (v.width * abs(b.kx) + v.height * abs(b.ky)) / 2
	end
	-- Yards per unit on screen: the canvas's units a yard spans, times its scale.
	if not (perYard > 0) or 1 / (perYard * (v.scale or 1)) > MAX_VIEW_YARDS then return nil end
	return project, perYard, b
end
Nodes.ProjectionOf = projectionOf

local function drawView(v)
	local rec = views[v]
	if not rec then return end
	stats.worldDraws = stats.worldDraws + 1
	local project, _, b = projectionOf(v)
	if not project then
		hideFrom(rec, 1)
		rec.n = 0
		stats.worldShown = 0
		return
	end
	-- The view's frame is made the first time it has markers to hold: a map shown with none costs no frame.
	local host = rec.host
	if not host then
		host = ns.CreateFrameUnder("Frame", nil, v.frame)
		host:SetPoint("TOPLEFT", v.canvas, "TOPLEFT")
		rec.host = host
	end
	host:SetSize(v.width, v.height)
	host:SetFrameLevel(v:Level("PIN_FRAME_LEVEL_QUEST_BLOB"))
	local u0, w0, u1, w1 = 0, 0, 1, 1
	if not b then u0, w0, u1, w1 = viewRect(v) end
	local size = WORLD_PX * v:PinScale(1, WORLD_PX_ZOOMED / WORLD_PX) * (tonumber(ns.Get("nav.worldIconSize")) or 1)
	local list = kindList()
	local alpha = tonumber(ns.Get("nav.worldPinAlpha")) or 1
	local C = ns.Compat
	local n = 0
	-- A zone map shows its own spawns only (not the neighbours' under its painted edges); the stitched world map all.
	local own = b and v.mapID or nil
	-- One point of store s: placed when it falls in the view. -> false once MAX_WORLD are placed.
	local function place(s, i)
		if n >= MAX_WORLD then return false end
		if own and s.m[i] ~= own then return true end
		local u, w = project(s.c[i], s.x[i], s.y[i])
		if not (u and u >= u0 and u <= u1 and w >= w0 and w <= w1) then return true end
		n = n + 1
		local m = marker(rec, n)
		local key = s.key
		local beast = key < 0
		local kind = not beast and list[key] or nil
		local c = beast and BEAST_COLOR or kind and kind.color or LINE_COLOR[186]
		if m.kind ~= key then
			m.kind = key
			-- A node: its item's icon, zoomed past its frame; a beast: the kill glyph in the beasts' colour.
			local icon = kind and kind.icon and C.ItemIcon and C.ItemIcon(kind.icon)
			m.icon:SetTexture(icon or (beast and MAP_MEDIA .. "icon-kill") or (MEDIA .. "pin-fill"))
			if icon then
				m.icon:SetTexCoord(ICON_ZOOM, 1 - ICON_ZOOM, ICON_ZOOM, 1 - ICON_ZOOM)
				m.icon:SetVertexColor(1, 1, 1, 1)
			else
				m.icon:SetTexCoord(0, 1, 0, 1)
				m.icon:SetVertexColor(c[1], c[2], c[3], 1)
			end
		end
		m.icon:SetSize(size, size)
		m.shadow:SetSize(size * SHADOW_SCALE, size * SHADOW_SCALE)
		m.icon:SetPoint("CENTER", host, "TOPLEFT", u * v.width, -w * v.height)
		-- The shadow a little below and right of the icon, as from a light above left.
		m.shadow:SetPoint("CENTER", m.icon, "CENTER", size * 0.04, -size * 0.06)
		m.icon:SetAlpha(alpha)
		m.shadow:SetAlpha(alpha)
		m.icon:Show()
		m.shadow:Show()
		rec.xs[n], rec.ys[n], rec.ks[n] = u * v.width, w * v.height, key
		return n < MAX_WORLD
	end
	-- Generic fishing pools (Floating Debris, Floating Wreckage, Oil Spill, School of Fish: no school fish item)
	-- draw before fish schools so a fishing-pole icon never covers a school's fish icon on shared pool spots.
	for pass = 1, 2 do
		for a = 1, #active do
			local s = active[a]
			local k = s.key > 0 and list[s.key] or nil
			local generic = k ~= nil and k.line == 356 and k.items[1] == nil
			if (pass == 1) == generic then
				if b then
					-- The points in the grid squares the map's rectangle covers.
					local gc = s.grid[b.c]
					if gc then
						local x0, x1 = min(b.top, b.bottom), math.max(b.top, b.bottom)
						local y0, y1 = min(b.left, b.right), math.max(b.left, b.right)
						for gx = floor(x0 / CELL), floor(x1 / CELL) do
							local col = gc[gx]
							if col then
								for gy = floor(y0 / CELL), floor(y1 / CELL) do
									local cell = col[gy]
									if cell then
										for j = 1, #cell do
											if not place(s, cell[j]) then break end
										end
									end
								end
							end
						end
					end
				else
					for i = 1, s.n do
						if not place(s, i) then break end
					end
				end
				if n >= MAX_WORLD then break end
			end
		end
		if n >= MAX_WORLD then break end
	end
	hideFrom(rec, n + 1)
	rec.n, rec.size = n, size
	stats.worldShown = n
end

-- The marker under the cursor, said in the tooltip (no frame of ours takes the mouse: the map keeps its clicks).
-- Shared pool spawn points stack several kinds at the same spot: list every kind sharing the spot, the topmost drawn
-- icon first and generic debris/wreckage last, so the tooltip matches the icon and never hides a co-located school.
local TIP_EVERY = 0.1
local function hover(v, rec, elapsed)
	rec.tipAt = (rec.tipAt or 0) + elapsed
	if rec.tipAt < TIP_EVERY then return end
	rec.tipAt = 0
	local host = rec.host
	local over = rec.n > 0 and v.canvas:IsMouseOver()
	local best, bd
	if over and GetCursorPosition then
		local cx, cy = GetCursorPosition()
		local s = host:GetEffectiveScale()
		local l, t = host:GetLeft(), host:GetTop()
		if l and t and s and s > 0 then
			local x, y = cx / s - l, t - cy / s
			local reach = (rec.size or WORLD_PX) * 0.6
			for i = 1, rec.n do
				local dx, dy = rec.xs[i] - x, rec.ys[i] - y
				local d = dx * dx + dy * dy
				if d <= reach * reach and (not bd or d <= bd) then best, bd = i, d end
			end
		end
	end
	local keys, tipKey
	if best then
		local bx, by = rec.xs[best], rec.ys[best]
		local seen = {}
		keys = { rec.ks[best] }
		seen[rec.ks[best]] = true
		for i = rec.n, 1, -1 do
			local ki = rec.ks[i]
			if not seen[ki] then
				local dx, dy = rec.xs[i] - bx, rec.ys[i] - by
				if dx * dx + dy * dy <= 4 then
					seen[ki] = true
					keys[#keys + 1] = ki
				end
			end
		end
		tipKey = #keys == 1 and keys[1] or table.concat(keys, ",")
	end
	if tipKey == rec.tipKind then return end
	if rec.tipKind and GameTooltip:GetOwner() == host then GameTooltip:Hide() end
	rec.tipKind = tipKey
	if not keys then return end
	local k = keys[1]
	GameTooltip:SetOwner(host, "ANCHOR_CURSOR")
	GameTooltip:SetText(Nodes.KindName(k) or "")
	for j = 2, #keys do
		local name = Nodes.KindName(keys[j])
		if name then GameTooltip:AddLine(name, 1, 1, 1) end
	end
	if k < 0 then
		local b = ns.NodeData and ns.NodeData.beasts and ns.NodeData.beasts[-k]
		if b and (b[2] or 0) > 0 then GameTooltip:AddLine(string.format(L["Level %d"], b[2]), 1, 1, 1) end
	else
		GameTooltip:AddLine(L["Spawn point"], 1, 1, 1)
	end
	if ns.Theme then ns.Theme.TipDots(GameTooltip) end
	GameTooltip:Show()
end

local function onView(v, what, elapsed)
	local rec = views[v]
	if not rec then
		rec = { icons = {}, n = 0, xs = {}, ys = {}, ks = {}, dirty = true }
		views[v] = rec
	end
	if what == "hide" then
		if rec.tipKind and GameTooltip:GetOwner() == rec.host then GameTooltip:Hide() end
		rec.tipKind = nil
		return
	end
	if what == "tick" then
		if rec.dirty then
			rec.dirty = false
			drawView(v)
		end
		if rec.n > 0 then hover(v, rec, elapsed or 0) end
		return
	end
	-- "show", "map", "size", "scale", "alpha": drawn on this frame's tick.
	rec.dirty = true
end

function redrawWorld()
	for _, rec in pairs(views) do rec.dirty = true end
end

local function watch(map)
	if ns.MapCanvas then ns.MapCanvas.Watch(map, onView) end
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------

-- One refresh a frame however many messages ask (a step change fires STEP_CHANGED, TABS_CHANGED and AREA_CHANGED
-- together); refresh() swaps nothing when the kinds wanted are the same.
local pending = false
local function flush()
	pending = false
	if refresh() then
		stats.redraws = stats.redraws + 1
		redrawWorld()
		redrawMinimap()
	end
end
local function again()
	if pending then return end
	pending = true
	ns.After(0, flush)
end

-- TABS_CHANGED comes after every goal tick too (each kill): only a tab opened, closed or on another step asks again.
local tabIds, tabSteps, tabN = {}, {}, 0
local function tabsChanged(list)
	local n = type(list) == "table" and #list or 0
	local changed = n ~= tabN
	for i = 1, n do
		local t = list[i]
		if tabIds[i] ~= t.guideId or tabSteps[i] ~= t.stepIndex then
			tabIds[i], tabSteps[i], changed = t.guideId, t.stepIndex, true
		end
	end
	for i = n + 1, tabN do tabIds[i], tabSteps[i] = nil, nil end
	tabN = n
	if changed then again() end
end

ns.On("TABS_CHANGED", tabsChanged)
ns.On("MATERIALS_CHANGED", again)
-- The player's standing in an area alone ("state": inside or out, mined out) changes no kind shown.
ns.On("AREA_CHANGED", function(what) if what ~= "state" then again() end end)
ns.On("STEP_CHANGED", again)
ns.On("POLESTAR_HIDDEN", function()
	refresh()
	redrawWorld()
	redrawMinimap()
end)
ns.On("SETTING_CHANGED", function(path)
	if path == "nav.gatherNodes" or path == "nav" or path == "" then
		again()
		ns.Fire("STEP_UPDATED")
	elseif path == "nav.minimapIconSize" or path == "nav.minimapPinAlpha" then
		redrawMinimap()
	elseif path == "nav.worldPinAlpha" or path == "nav.worldIconSize" then
		redrawWorld()
	end
end)

-- Turns guide `id`'s own spawns on or off (kept per character; on is the default, so only an off is stored).
function Nodes.GuideSet(id, on)
	if not id then return end
	local st = ns.CharState()
	if on then
		if st.gatherSpawns then st.gatherSpawns[id] = nil end
	else
		st.gatherSpawns = st.gatherSpawns or {}
		st.gatherSpawns[id] = false
	end
	again()
	ns.Fire("STEP_UPDATED")
end

ns.OnLogin(function()
	if WorldMapFrame then watch(WorldMapFrame) end
	if ns.MapCanvas then ns.MapCanvas.OnAdd(watch) end
end)
