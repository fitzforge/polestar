-- A stand-in for the WoW: Forever client, generic enough for every module's
-- tests: frames, scripts, events, timers, fonts, animation groups, slash
-- commands, settings panels, a fake EllesmereUI, and the map frames' shape
-- (Blizzard_MapCanvas: the world map and its canvas, and a guard that fails
-- any write of addon code into them). Quest, map data and unit APIs are NOT
-- here; each module adds the world it needs in tests/lua/stub_<module>.lua.
--
-- Frames are plain tables. A capitalized method that is not implemented below
-- resolves to a no-op returning nil, so the long tail of Set* calls is accepted.
--
--   stub.fire(event, ...)    deliver a game event to every frame registered for it (a frame registered with
--                            RegisterUnitEvent only when the event's first argument is one of its units)
--   stub.advance(seconds[, step]) move the clock frame by frame (0.05 s, or `step`): OnUpdate scripts, then the
--                            timers due as the frame starts; one a timer makes for now (C_Timer.After(0)) runs
--                            next frame, as in the client
--   stub.runTimers()         run timers due now, and the ones they make for now, to the end
--   stub.clock("real"|"frame") debugprofilestop runs within a frame too (CPU time), or reads game time alone
--                            (the default); stub.spend(ms) charges a frame's work to it (see debugprofilestop)
--   stub.addonLoaded(name)   fire ADDON_LOADED(name)
--   stub.login()             PLAYER_LOGIN then PLAYER_ENTERING_WORLD(true, false)
--   stub.messages            every chat line the addon printed
--   stub.frame(name)         look up a named frame
--   stub.withEllesmere()     install a fake EllesmereUI matching SKINNING_API.md
--   stub.json(value)         encode a value for emit()
--   stub.mouseClick(f, ran[, mouse]) the client's mouse click: OnEnter, then the press and the release
--   stub.keyClick(f, ran)    a CLICK binding's key press and release (no hover)
--   stub.forbidden           every RegisterEvent the client forbids addon code ("RegisterEvent:<event>")
--   stub.serialize(value)    -> Lua source for a SavedVariables round trip
--
-- Animation groups finish synchronously: Play() runs OnPlay then OnFinished.
-- WoW's global trig helpers (sin, cos, atan2, ...) take and return degrees, as
-- in the client; use math.* for radians.
--
-- Strict mode (POLESTAR_STUB_STRICT=warn|throw, at the end of this file) checks what addon code calls against the
-- evidence that Forever has it.

-- The globals Lua starts with: everything the stubs add after them is theirs (strict mode).
local luaGlobals = {}
for k in pairs(_G) do luaGlobals[k] = true end

stub = {
	frames = {},
	strings = {},
	timers = {},
	tickers = {},
	now = 0,
	epoch = 1791000000,
	messages = {},
	-- The client's CVars a test reads; ResampleAlwaysSharpen as the client has it (off), for Quality of Life >
	-- Game's row (Polestar_Options/QoL/Options.lua). A test clears it for a client without it.
	cvars = { ResampleAlwaysSharpen = "0" },
	keys = { shift = false, ctrl = false, alt = false },
	sounds = {},
	popups = {},
	addonsLoaded = {},
	addonMeta = {},
	addons = {}, -- the AddOns list: { name, title, loaded, reason ("DISABLED", "INTERFACE_VERSION"...), enabled }
	enabledAddOns = {}, -- names passed to C_AddOns.EnableAddOn
	inCombat = false,
	cursor = { 960, 540 },
	forbidden = {},
}

local function noop() end
-- Strict mode's check of a method name (nil when strict mode is off).
local strictMethod

---------------------------------------------------------------------------
-- Objects
---------------------------------------------------------------------------

local Methods = {}
stub.Methods = Methods

local ObjectMT = {
	__index = function(_, key)
		local m = Methods[key]
		if m then
			if strictMethod then strictMethod(key) end
			return m
		end
		if type(key) == "string" and key:match("^%u") then
			if strictMethod then strictMethod(key) end
			return noop
		end
		return nil
	end,
}

local function NewObject(kind, name, parent)
	local o = setmetatable({
		kind = kind,
		name = name,
		parent = parent,
		scripts = {},
		hooks = {},
		events = {},
		points = {},
		children = {},
		regions = {},
		shown = true,
		alpha = 1,
		enabled = true,
	}, ObjectMT)
	if parent and parent.children then
		if kind == "Texture" or kind == "FontString" or kind == "MaskTexture" then
			table.insert(parent.regions, o)
		else
			table.insert(parent.children, o)
		end
	end
	if name then _G[name] = o end
	return o
end
stub.NewObject = NewObject

local function RunScript(self, name, ...)
	local fn = self.scripts[name]
	if fn then fn(self, ...) end
	local hooks = self.hooks[name]
	if hooks then
		for i = 1, #hooks do hooks[i](self, ...) end
	end
end
stub.RunScript = RunScript

function Methods.GetObjectType(self) return self.kind end
function Methods.IsObjectType(self, kind) return self.kind == kind end
function Methods.GetName(self) return self.name end
function Methods.GetDebugName(self) return self.name or tostring(self) end
function Methods.GetParent(self) return self.parent end
-- As in the client, an anchor on a frame that moved to another parent after it was made stops resolving: the
-- frame anchored there has no size and draws nothing (IsRectValid false) until it is anchored again.
function Methods.SetParent(self, p)
	if p ~= self.parent then self.moves = (self.moves or 0) + 1 end
	self.parent = p
	if p and p.children then table.insert(p.children, self) end
end
function Methods.IsRectValid(self)
	for _, a in ipairs(self.points) do
		if type(a.rel) == "table" and (a.rel.moves or 0) ~= a.relMoves then return false end
	end
	return true
end
function Methods.GetChildren(self) return unpack(self.children) end
function Methods.GetNumChildren(self) return #self.children end
function Methods.GetRegions(self) return unpack(self.regions) end

-- Scripts
function Methods.SetScript(self, name, fn) self.scripts[name] = fn end
function Methods.GetScript(self, name) return self.scripts[name] end
function Methods.HasScript() return true end
function Methods.HookScript(self, name, fn)
	self.hooks[name] = self.hooks[name] or {}
	table.insert(self.hooks[name], fn)
end

-- Events
-- Forever closes its callback events to addons (the client's API documentation,
-- Blizzard_APIDocumentationGenerated: CallbackEvent), the combat log's among them. RegisterEvent of one from
-- addon code draws the game's ADDON_ACTION_FORBIDDEN popup ("blocked from an action only available to the
-- Blizzard UI") and registers nothing; the stub notes each try in stub.forbidden.
local CALLBACK_EVENTS = {}
for _, ev in ipairs({ "CLASS_TALENTS_SWITCH_TO_LOADOUT_BY_INDEX", "CLASS_TALENTS_SWITCH_TO_LOADOUT_BY_NAME",
	"CLASS_TALENTS_SWITCH_TO_SPECIALIZATION_BY_INDEX", "CLASS_TALENTS_SWITCH_TO_SPECIALIZATION_BY_NAME",
	"COMBAT_LOG_APPLY_FILTER_SETTINGS", "COMBAT_LOG_EVENT", "COMBAT_LOG_EVENT_INTERNAL_UNFILTERED",
	"COMBAT_LOG_EVENT_UNFILTERED", "COMBAT_LOG_REFILTER_ENTRIES", "ENCOUNTER_STATE_CHANGED", "MINIMAP_PING",
	"TOOLTIP_SHOW_ITEM_COMPARISON" }) do
	CALLBACK_EVENTS[ev] = true
end
local function forbidden(ev)
	if not CALLBACK_EVENTS[ev] then return false end
	stub.forbidden[#stub.forbidden + 1] = "RegisterEvent:" .. ev
	return true
end
function Methods.RegisterEvent(self, ev)
	if forbidden(ev) then return end
	self.events[ev] = true
	if self.eventUnits then self.eventUnits[ev] = nil end
end
function Methods.RegisterUnitEvent(self, ev, ...)
	if forbidden(ev) then return end
	self.events[ev] = true
	self.eventUnits = self.eventUnits or {}
	local units = {}
	for i = 1, select("#", ...) do units[select(i, ...)] = true end
	self.eventUnits[ev] = units
end
function Methods.UnregisterEvent(self, ev)
	self.events[ev] = nil
	if self.eventUnits then self.eventUnits[ev] = nil end
end
function Methods.UnregisterAllEvents(self)
	self.events = {}
	self.eventUnits = nil
end
function Methods.IsEventRegistered(self, ev) return self.events[ev] == true end

-- Visibility. With stub.cascadeVisibility on, as in the client: showing or
-- hiding a frame also runs OnShow / OnHide on every shown descendant whose
-- visibility changed with it (a hidden parent's children are not visible).
-- Off by default: tests written before it fire only the frame's own.
local function cascade(self, script, seen)
	seen = seen or {}
	for _, c in ipairs(self.children) do
		if c.parent == self and c.shown and not seen[c] then
			seen[c] = true
			RunScript(c, script)
			cascade(c, script, seen)
		end
	end
end
function Methods.Show(self)
	local was = self.shown
	self.shown = true
	if not was then
		RunScript(self, "OnShow")
		if stub.cascadeVisibility and Methods.IsVisible(self) then cascade(self, "OnShow") end
	end
end
function Methods.Hide(self)
	local was = self.shown
	local visible = was and stub.cascadeVisibility and Methods.IsVisible(self)
	self.shown = false
	if was then
		RunScript(self, "OnHide")
		if visible then cascade(self, "OnHide") end
	end
end
function Methods.SetShown(self, v) if v then self:Show() else self:Hide() end end
function Methods.IsShown(self) return self.shown end
function Methods.IsVisible(self)
	local f = self
	while f do
		if not f.shown then return false end
		f = f.parent
	end
	return true
end
-- As in the client, a texture's (or a line's) alpha and its vertex colour's
-- alpha are one value: SetAlpha sets the alpha SetVertexColor gave it
-- (#1684, the transparent window's 20 % shades drawn solid after
-- SetAlpha(1)). tools/preview/render.js reads it that way. A string's alpha
-- and its text colour's are one value both ways: SetTextColor puts its alpha
-- back on the string (a string hidden by SetAlpha(0) shows again on its next
-- paint, #1753; the font list's doubled names).
function Methods.SetAlpha(self, a)
	if (self.kind == "Texture" or self.kind == "Line") and self.vertexColor then
		self.vertexColor[4] = a
	elseif self.kind == "FontString" and self.textColor then
		self.textColor[4] = a
	end
	self.alpha = a
end
function Methods.GetAlpha(self) return self.alpha end
function Methods.GetEffectiveAlpha(self) return self.alpha end

-- Geometry
function Methods.SetSize(self, w, h) self.width, self.height = w, h end
function Methods.SetWidth(self, w) self.width = w end
function Methods.SetHeight(self, h) self.height = h end
function Methods.GetWidth(self) return self.width or 0 end
function Methods.GetHeight(self) return self.height or 0 end
function Methods.GetSize(self) return self:GetWidth(), self:GetHeight() end
function Methods.GetRect(self) return self.x or 0, self.y or 0, self:GetWidth(), self:GetHeight() end
function Methods.GetLeft(self) return self.x or 0 end
function Methods.GetBottom(self) return self.y or 0 end
function Methods.GetTop(self) return (self.y or 0) + self:GetHeight() end
function Methods.GetRight(self) return (self.x or 0) + self:GetWidth() end
function Methods.GetCenter(self) return (self.x or 0) + self:GetWidth() / 2, (self.y or 0) + self:GetHeight() / 2 end
function Methods.SetPoint(self, point, rel, relPoint, x, y)
	if type(rel) == "number" then rel, relPoint, x, y = nil, nil, rel, relPoint end
	if type(rel) == "string" then rel = _G[rel] end
	if rel ~= nil and type(relPoint) ~= "string" then relPoint, x, y = point, relPoint, x end
	-- As in the game, setting a point the frame already has moves that anchor.
	local anchor = { point = point, rel = rel, relPoint = relPoint or point, x = x or 0, y = y or 0,
		relMoves = type(rel) == "table" and rel.moves or 0 }
	for i, p in ipairs(self.points) do
		if p.point == point then self.points[i] = anchor; return end
	end
	table.insert(self.points, anchor)
end
function Methods.SetAllPoints(self, other)
	other = other or self.parent
	self:SetPoint("TOPLEFT", other, "TOPLEFT", 0, 0)
	self:SetPoint("BOTTOMRIGHT", other, "BOTTOMRIGHT", 0, 0)
end
function Methods.ClearAllPoints(self) self.points = {} end
function Methods.GetNumPoints(self) return #self.points end
function Methods.GetPoint(self, i)
	local p = self.points[i or 1]
	if not p then return nil end
	return p.point, p.rel, p.relPoint, p.x, p.y
end
function Methods.SetScale(self, s) self.scale = s end
function Methods.GetScale(self) return self.scale or 1 end
function Methods.GetEffectiveScale(self)
	local s, f = 1, self
	while f do s = s * (f.scale or 1); f = f.parent end
	return s
end
function Methods.SetFrameStrata(self, s) self.strata = s end
function Methods.GetFrameStrata(self) return self.strata or "MEDIUM" end
function Methods.SetFrameLevel(self, l) self.level = l end
function Methods.GetFrameLevel(self) return self.level or 1 end
function Methods.SetDrawLayer(self, layer, sub) self.layer, self.sublayer = layer, sub end
function Methods.GetDrawLayer(self) return self.layer or "ARTWORK", self.sublayer or 0 end

-- Mouse / movement
function Methods.EnableMouse(self, v) self.mouse = v and true or false end
function Methods.SetHitRectInsets(self, l, r, t, b) self.hitInsets = { l, r, t, b } end
function Methods.GetHitRectInsets(self) local h = self.hitInsets or { 0, 0, 0, 0 } return h[1], h[2], h[3], h[4] end
function Methods.SetClipsChildren(self, v) self.clips = v and true or false end
function Methods.DoesClipChildren(self) return self.clips == true end
function Methods.IsMouseEnabled(self) return self.mouse == true end
function Methods.EnableMouseWheel(self, v) self.mouseWheel = v and true or false end
function Methods.SetMovable(self, v) self.movable = v and true or false end
function Methods.IsMovable(self) return self.movable == true end
function Methods.SetResizable(self, v) self.resizable = v and true or false end
function Methods.IsResizable(self) return self.resizable == true end
function Methods.SetResizeBounds(self, minW, minH, maxW, maxH) self.resizeBounds = { minW, minH, maxW, maxH } end
function Methods.StartMoving(self) self.moving = true end
function Methods.StartSizing(self) self.sizing = true end
function Methods.StopMovingOrSizing(self) self.moving, self.sizing = false, false end
function Methods.IsMouseOver() return false end
function Methods.Click(self, button) RunScript(self, "OnClick", button or "LeftButton", false) end

-- Text
-- As in the client, a string refuses text before it has a font (SetFont,
-- SetFontObject or a template it inherits): "Font not set". Only while
-- stub.strictFonts is on (the stub's GetFont otherwise answers the game's
-- font for a string without one, and code reading it may skip SetFont);
-- then GetFont answers nil there, as the client does.
function Methods.SetText(self, t)
	if stub.strictFonts and self.kind == "FontString" and t ~= nil and t ~= "" and not (self.font or self.fontObject or self.psTemplate) then
		error("FontString:SetText(): Font not set", 2)
	end
	-- The client keeps no empty text: GetText answers nil after SetText(""). Only while stub.emptyTextNil is on.
	if stub.emptyTextNil and self.kind == "FontString" and (t == "" or t == nil) then
		self.text, self.highlight = nil, nil
		return
	end
	self.text = t == nil and nil or tostring(t)
	self.highlight = nil
end
function Methods.GetText(self) return self.text end
function Methods.SetFormattedText(self, fmt, ...) self.text = string.format(fmt, ...) end
function Methods.SetFont(self, path, size, flags) self.font = { path, size, flags }; return true end
function Methods.GetFont(self)
	if stub.strictFonts and self.kind == "FontString" and not (self.font or self.fontObject or self.psTemplate) then return nil end
	local f = self.font or { "Fonts\\FRIZQT__.TTF", 12, "" }
	return f[1], f[2], f[3]
end
function Methods.SetFontObject(self, obj)
	self.fontObject = obj
	if type(obj) == "table" and obj.font then self.font = { obj.font[1], obj.font[2], obj.font[3] } end
end
function Methods.GetFontObject(self) return self.fontObject end
-- A font string's line spacing (between its wrapped lines).
function Methods.SetSpacing(self, s) self.spacing = s end
function Methods.GetSpacing(self) return self.spacing or 0 end
-- A font object's face, colours, shadow and justification, copied from
-- another (by object or name), not linked to it.
function Methods.CopyFontObject(self, other)
	if type(other) == "string" then other = _G[other] end
	if type(other) ~= "table" then return end
	local function copy(t)
		if type(t) ~= "table" then return t end
		local c = {}
		for k, v in pairs(t) do c[k] = v end
		return c
	end
	for _, key in ipairs({ "font", "textColor", "shadowColor", "shadowOffset", "justifyH", "justifyV", "spacing" }) do self[key] = copy(other[key]) end
end
function Methods.SetTextColor(self, r, g, b, a)
	self.textColor = { r, g, b, a or 1 }
	if self.kind == "FontString" then self.alpha = a or 1 end
end
function Methods.GetTextColor(self)
	local c = self.textColor or { 1, 1, 1, 1 }
	return c[1], c[2], c[3], c[4]
end
function Methods.SetShadowColor(self, r, g, b, a) self.shadowColor = { r, g, b, a or 1 } end
function Methods.GetShadowColor(self)
	local c = self.shadowColor or { 0, 0, 0, 0 }
	return c[1], c[2], c[3], c[4]
end
-- As in the client: GetStringWidth ignores word wrap but includes
-- truncation (a single-line string, SetWordWrap(false), is cut at its set
-- width); GetUnboundedStringWidth is the whole text's width. Every character
-- is half the font size wide, a UTF-8 one (“, ·, «) counting once.
local function chars(s) return #s - select(2, s:gsub("[\128-\191]", "")) end
function Methods.SetWordWrap(self, on) self.wordWrap = not not on end
function Methods.SetJustifyH(self, j) self.justifyH = j end
function Methods.GetJustifyH(self) return self.justifyH or "CENTER" end
function Methods.SetJustifyV(self, j) self.justifyV = j end
function Methods.GetJustifyV(self) return self.justifyV or "MIDDLE" end
function Methods.GetWordWrap(self) return self.wordWrap ~= false end
function Methods.GetUnboundedStringWidth(self)
	local size = (self.font and self.font[2]) or 12
	return chars(tostring(self.text or "")) * size * 0.5
end
function Methods.GetStringWidth(self)
	local full = self:GetUnboundedStringWidth()
	local w = self.width or 0
	if self.wordWrap == false and w > 0 and full > w then return w end
	return full
end
-- Each line of the text (split at "\n") wraps on its own at the set width;
-- SetMaxLines caps the lines drawn, as in the client.
function Methods.SetMaxLines(self, n) self.maxLines = n end
function Methods.GetMaxLines(self) return self.maxLines or 0 end
function Methods.GetStringHeight(self)
	local size = (self.font and self.font[2]) or 12
	local w = self.width or 0
	if w <= 0 then return size end
	local lines = 0
	for line in (tostring(self.text or "") .. "\n"):gmatch("([^\n]*)\n") do
		lines = lines + math.max(1, math.ceil(chars(line) * size * 0.5 / w))
	end
	if (self.maxLines or 0) > 0 then lines = math.min(lines, self.maxLines) end
	return lines * size
end
function Methods.GetLineHeight(self) return (self.font and self.font[2]) or 12 end
function Methods.GetNumLines(self) return math.max(1, math.floor(self:GetStringHeight() / self:GetLineHeight())) end
-- As in the client: a single-line string wider than its width, or text
-- wrapping past its SetMaxLines, is drawn cut short with "…".
function Methods.IsTruncated(self)
	local w = self.width or 0
	if w <= 0 then return false end
	if self.wordWrap == false then return self:GetUnboundedStringWidth() > w end
	if (self.maxLines or 0) <= 0 then return false end
	local size = (self.font and self.font[2]) or 12
	local lines = 0
	for line in (tostring(self.text or "") .. "\n"):gmatch("([^\n]*)\n") do
		lines = lines + math.max(1, math.ceil(chars(line) * size * 0.5 / w))
	end
	return lines > self.maxLines
end

-- Textures
function Methods.CreateTexture(self, name, layer, _template, sub)
	local t = NewObject("Texture", name, self)
	t.layer, t.sublayer = layer or "ARTWORK", sub or 0
	return t
end
-- Lines (a texture between two anchored points, SetThickness wide).
function Methods.CreateLine(self, name, layer, _template, sub)
	local t = NewObject("Line", name, self)
	t.layer, t.sublayer = layer or "ARTWORK", sub or 0
	return t
end
function Methods.SetStartPoint(self, point, rel, x, y) self.startPoint = { point, rel, x or 0, y or 0 } end
function Methods.SetEndPoint(self, point, rel, x, y) self.endPoint = { point, rel, x or 0, y or 0 } end
function Methods.GetStartPoint(self) local p = self.startPoint; if p then return p[1], p[2], p[3], p[4] end end
function Methods.GetEndPoint(self) local p = self.endPoint; if p then return p[1], p[2], p[3], p[4] end end
function Methods.SetThickness(self, t) self.thickness = t end
function Methods.GetThickness(self) return self.thickness or 1 end
function Methods.CreateMaskTexture(self, name, layer)
	local t = NewObject("MaskTexture", name, self)
	t.layer = layer or "ARTWORK"
	return t
end
function Methods.CreateFontString(self, name, layer, inherits)
	local fs = NewObject("FontString", name, self)
	fs.layer = layer or "ARTWORK"
	if type(inherits) == "table" then fs:SetFontObject(inherits) elseif inherits ~= nil then fs.psTemplate = inherits end
	table.insert(stub.strings, fs)
	return fs
end
function Methods.SetTexture(self, path) self.texture = path; self.color = nil; return true end
function Methods.GetTexture(self) return self.texture end
function Methods.SetAtlas(self, atlas) self.atlas = atlas; return true end
function Methods.GetAtlas(self) return self.atlas end
function Methods.SetColorTexture(self, r, g, b, a) self.color = { r, g, b, a or 1 }; self.texture = nil end
function Methods.SetVertexColor(self, r, g, b, a) self.vertexColor = { r, g, b, a or 1 } end
function Methods.GetVertexColor(self)
	local c = self.vertexColor or { 1, 1, 1, 1 }
	return c[1], c[2], c[3], c[4]
end
function Methods.SetTexCoord(self, ...) self.texCoord = { ... } end
-- A texture drawn tiled at its own size across its region (SetTexture with
-- "REPEAT" wraps, then these), as the game's backdrop tiles are.
function Methods.SetHorizTile(self, v) self.horizTile = v and true or false end
function Methods.SetVertTile(self, v) self.vertTile = v and true or false end
function Methods.GetHorizTile(self) return self.horizTile == true end
function Methods.GetVertTile(self) return self.vertTile == true end
function Methods.SetRotation(self, r) self.rotation = r end
function Methods.GetRotation(self) return self.rotation or 0 end
function Methods.SetDesaturated(self, v) self.desaturated = v and true or false end
-- The client's grade of grey (0-1), where it has SetDesaturation.
function Methods.SetDesaturation(self, v) self.desaturation = v end
function Methods.GetDesaturation(self) return self.desaturation or 0 end
function Methods.SetBlendMode(self, m) self.blend = m end
function Methods.AddMaskTexture(self, m) self.mask = m end
-- SetVertexOffset(i, x, y): corner i (1 upper left, 2 lower left, 3 upper
-- right, 4 lower right) moved by x, y (UI units, y up) from its place.
function Methods.SetVertexOffset(self, i, x, y)
	assert(i >= 1 and i <= 4 and type(x) == "number" and type(y) == "number", "SetVertexOffset(" .. tostring(i) .. ")")
	self.vertexOffset = self.vertexOffset or { 0, 0, 0, 0, 0, 0, 0, 0 }
	self.vertexOffset[2 * i - 1], self.vertexOffset[2 * i] = x, y
end
function Methods.SetSnapToPixelGrid(self, v) self.snapToPixelGrid = v and true or false end
function Methods.SetTexelSnappingBias(self, v) self.texelSnappingBias = v end

-- Backdrop (BackdropTemplate)
function Methods.SetBackdrop(self, t)
	assert(type(t) == "table" or t == nil, "SetBackdrop called with " .. tostring(t))
	self.backdrop = t
end
function Methods.SetBackdropColor(self, r, g, b, a) self.backdropColor = { r, g, b, a or 1 } end
function Methods.SetBackdropBorderColor(self, r, g, b, a) self.borderColor = { r, g, b, a or 1 } end

-- Buttons, checks, sliders, bars, edit boxes, scroll frames
function Methods.Enable(self) self.enabled = true end
function Methods.Disable(self) self.enabled = false end
function Methods.SetEnabled(self, v) self.enabled = v and true or false end
function Methods.IsEnabled(self) return self.enabled ~= false end
function Methods.SetChecked(self, v) self.checked = v and true or false end
function Methods.GetChecked(self) return self.checked == true end
function Methods.SetValue(self, v)
	self.value = v
	RunScript(self, "OnValueChanged", v, false)
end
function Methods.GetValue(self) return self.value or 0 end
function Methods.SetMinMaxValues(self, lo, hi) self.minValue, self.maxValue = lo, hi end
function Methods.GetMinMaxValues(self) return self.minValue or 0, self.maxValue or 1 end
function Methods.SetValueStep(self, s) self.valueStep = s end
function Methods.SetStatusBarTexture(self, t)
	self.barTexture = self.barTexture or NewObject("Texture", nil, self)
	self.barTexture.texture = t
end
function Methods.GetStatusBarTexture(self)
	self.barTexture = self.barTexture or NewObject("Texture", nil, self)
	return self.barTexture
end
function Methods.SetStatusBarColor(self, r, g, b, a) self.barColor = { r, g, b, a or 1 } end
function Methods.SetStatusBarAtlas(self, name)
	self.barTexture = self.barTexture or NewObject("Texture", nil, self)
	self.barTexture.atlas = name
end
function Methods.SetFocus(self) stub.focus = self end
function Methods.ClearFocus(self) if stub.focus == self then stub.focus = nil end end
function Methods.HasFocus(self) return stub.focus == self end
-- An edit box's selection, as in the client: HighlightText() selects all of
-- it, (0, 0) none, (s, e) from s to e (-1: the end); new text drops it.
-- self.highlight = { s, e } or nil.
function Methods.HighlightText(self, s, e)
	local n = #(self.text or "")
	s, e = s or 0, e or n
	if e < 0 or e > n then e = n end
	self.highlight = e > s and { s, e } or nil
end
function Methods.Insert(self, t) self.text = (self.text or "") .. tostring(t) end
function Methods.SetVerticalScroll(self, v) self.scroll = v end
function Methods.GetVerticalScroll(self) return self.scroll or 0 end
function Methods.GetVerticalScrollRange(self) return self.scrollRange or 0 end
function Methods.SetScrollChild(self, c) self.scrollChild = c end
function Methods.GetScrollChild(self) return self.scrollChild end
function Methods.SetID(self, id) self.id = id end
function Methods.GetID(self) return self.id or 0 end
function Methods.SetAttribute(self, k, v) self.attributes = self.attributes or {}; self.attributes[k] = v end
function Methods.GetAttribute(self, k) return self.attributes and self.attributes[k] end

local function ButtonRegion(field)
	return function(self, tex)
		if type(tex) == "table" then
			self[field] = tex
		else
			self[field] = self[field] or NewObject("Texture", nil, self)
			self[field].texture = tex
		end
	end
end
Methods.SetNormalTexture = ButtonRegion("normalTexture")
Methods.SetPushedTexture = ButtonRegion("pushedTexture")
Methods.SetHighlightTexture = ButtonRegion("highlightTexture")
Methods.SetDisabledTexture = ButtonRegion("disabledTexture")
Methods.SetCheckedTexture = ButtonRegion("checkedTexture")
function Methods.GetNormalTexture(self) return self.normalTexture end
function Methods.GetHighlightTexture(self) return self.highlightTexture end
function Methods.GetPushedTexture(self) return self.pushedTexture end
function Methods.SetFontString(self, fs) self.fontString = fs end
function Methods.GetFontString(self)
	if not self.fontString then self.fontString = Methods.CreateFontString(self) end
	return self.fontString
end

-- Animation groups
local AnimMethods = {}
local AnimMT = {
	__index = function(_, key)
		local m = AnimMethods[key]
		if m then
			if strictMethod then strictMethod(key) end
			return m
		end
		if type(key) == "string" and key:match("^%u") then
			if strictMethod then strictMethod(key) end
			return noop
		end
	end,
}
function AnimMethods.SetScript(self, name, fn) self.scripts[name] = fn end
function AnimMethods.GetScript(self, name) return self.scripts[name] end
function AnimMethods.HookScript(self, name, fn) self.hooks[name] = self.hooks[name] or {}; table.insert(self.hooks[name], fn) end
function AnimMethods.CreateAnimation(self, kind, name)
	local a = setmetatable({ kind = kind, name = name, group = self, scripts = {}, hooks = {} }, AnimMT)
	table.insert(self.animations, a)
	return a
end
function AnimMethods.GetAnimations(self) return unpack(self.animations) end
function AnimMethods.Play(self)
	self.plays = (self.plays or 0) + 1
	RunScript(self, "OnPlay")
	self.playing = false
	RunScript(self, "OnFinished", false)
end
function AnimMethods.Restart(self) AnimMethods.Play(self) end
function AnimMethods.Stop(self)
	if self.playing then RunScript(self, "OnStop") end
	self.playing = false
end
function AnimMethods.IsPlaying(self) return self.playing == true end
function AnimMethods.GetParent(self) return self.owner end
function AnimMethods.GetRegionParent(self) return self.owner end
function Methods.CreateAnimationGroup(self, name)
	local g = setmetatable({ name = name, owner = self, animations = {}, scripts = {}, hooks = {} }, AnimMT)
	self.animGroups = self.animGroups or {}
	table.insert(self.animGroups, g)
	return g
end

---------------------------------------------------------------------------
-- CreateFrame and the event/timer loop
---------------------------------------------------------------------------

function CreateFrame(kind, name, parent, template, id)
	local f = NewObject(kind or "Frame", name, parent)
	f.template = template
	f.id = id
	if kind == "StatusBar" or kind == "Slider" then f.minValue, f.maxValue, f.value = 0, 1, 0 end
	table.insert(stub.frames, f)
	return f
end

function stub.frame(name)
	for _, f in ipairs(stub.frames) do
		if f.name == name then return f end
	end
end

function stub.fire(ev, ...)
	local list = {}
	for _, f in ipairs(stub.frames) do
		local units = f.events[ev] and f.eventUnits and f.eventUnits[ev]
		if f.events[ev] and (not units or units[(...)]) then list[#list + 1] = f end
	end
	for _, f in ipairs(list) do RunScript(f, "OnEvent", ev, ...) end
end

function stub.addonLoaded(name)
	stub.addonsLoaded[name] = true
	stub.fire("ADDON_LOADED", name)
end

function stub.login()
	stub.loggedIn = true
	stub.fire("PLAYER_LOGIN")
	stub.fire("PLAYER_ENTERING_WORLD", true, false)
	stub.runTimers()
end

local function byTime(a, b) return a.at < b.at end

local function runDue()
	local ran = true
	while ran do
		ran = false
		table.sort(stub.timers, byTime)
		local t = stub.timers[1]
		if t and t.at <= stub.now + 1e-9 then
			table.remove(stub.timers, 1)
			if not t.cancelled then t.fn(t.handle) end
			ran = true
		end
	end
end

function stub.runTimers() runDue() end

-- One frame's timers: those due as it starts, in time order; a timer one of them makes for now waits for the next.
function stub.frameTimers()
	local now, due, later = stub.now + 1e-9, {}, {}
	for _, t in ipairs(stub.timers) do
		if t.at <= now then due[#due + 1] = t else later[#later + 1] = t end
	end
	if #due == 0 then return end
	stub.timers = later
	table.sort(due, byTime)
	for _, t in ipairs(due) do
		if not t.cancelled then t.fn(t.handle) end
	end
end

function stub.advance(seconds, step)
	step = step or 0.05
	local remaining = seconds or 0
	repeat
		local dt = math.min(step, remaining)
		stub.now = stub.now + dt
		remaining = remaining - dt
		for _, f in ipairs(stub.frames) do
			if f.scripts.OnUpdate and Methods.IsVisible(f) then RunScript(f, "OnUpdate", dt) end
		end
		stub.frameTimers()
	until remaining <= 1e-9
end

C_Timer = {}
function C_Timer.After(seconds, fn)
	table.insert(stub.timers, { at = stub.now + (seconds or 0), fn = function() fn() end })
end
function C_Timer.NewTimer(seconds, fn)
	local handle = { cancelled = false }
	local entry = { at = stub.now + (seconds or 0), handle = handle }
	entry.fn = function() fn(handle) end
	function handle:Cancel() self.cancelled = true; entry.cancelled = true end
	function handle:IsCancelled() return self.cancelled end
	table.insert(stub.timers, entry)
	return handle
end
function C_Timer.NewTicker(seconds, fn, iterations)
	local handle = { cancelled = false, remaining = iterations }
	local function schedule()
		local entry = { at = stub.now + seconds, handle = handle }
		entry.fn = function()
			if handle.cancelled then return end
			fn(handle)
			if handle.remaining then
				handle.remaining = handle.remaining - 1
				if handle.remaining <= 0 then return end
			end
			schedule()
		end
		handle.entry = entry
		table.insert(stub.timers, entry)
	end
	function handle:Cancel() self.cancelled = true; if self.entry then self.entry.cancelled = true end end
	function handle:IsCancelled() return self.cancelled end
	schedule()
	return handle
end

---------------------------------------------------------------------------
-- Client globals
---------------------------------------------------------------------------

local function FontObject(path, size, flags)
	local o = NewObject("Font", nil, nil)
	o.font = { path, size, flags or "" }
	return o
end

UIParent = CreateFrame("Frame", "UIParent")
UIParent.width, UIParent.height = 1920, 1080
WorldFrame = CreateFrame("Frame", "WorldFrame")
Minimap = CreateFrame("Minimap", "Minimap", UIParent)
Minimap.width, Minimap.height = 140, 140
function Minimap.GetZoom() return stub.minimapZoom or 0 end
function Minimap.GetZoomLevels() return 6 end
---------------------------------------------------------------------------
-- Map frames: the shape of Blizzard_MapCanvas (WorldMapFrame, and
-- BattlefieldMapFrame through stub.newMapCanvas) that Polestar reads
-- (Core/MapCanvas.lua): a canvas (ScrollContainer.Child) that shows and
-- hides with the map, the getters Polestar may call, and Blizzard's own
-- tables Polestar must never touch (dataProviders, pinPools).
--   map.mapID (WorldMapFrame: stub.worldMapID), map.ScrollContainer.currentScale,
--   map.ScrollContainer.zoomPercent, map.globalPinScale, map.globalAlpha
--   stub.runMapFrame(map, dt)   one frame on the map: its frames' OnUpdate scripts
--   stub.guardMap(map)          the map's tables read-only to addon code (below)
---------------------------------------------------------------------------

-- The client runs OnShow / OnHide on every shown descendant whose visibility
-- changes with its ancestor's; map frames do here (the canvas's children
-- show and hide with the map).
local function cascade(f, script)
	for _, c in ipairs(f.children) do
		if c.shown then
			RunScript(c, script)
			cascade(c, script)
		end
	end
end

local MAP_LEVELS = {
	PIN_FRAME_LEVEL_DEFAULT = 2000, PIN_FRAME_LEVEL_MAP_EXPLORATION = 2001, PIN_FRAME_LEVEL_QUEST_BLOB = 2010,
	PIN_FRAME_LEVEL_SUPER_TRACKED_QUEST = 2060,
}

function stub.newMapCanvas(name)
	local map = CreateFrame("Frame", name, UIParent)
	map.shown = false
	map.dataProviders, map.pinPools = {}, {}
	map.ScrollContainer = CreateFrame("Frame", nil, map)
	map.pinFrameLevelsManager = { definitions = MAP_LEVELS }
	function map.pinFrameLevelsManager.GetValidFrameLevel(self, levelType)
		return self.definitions[levelType] or self.definitions.PIN_FRAME_LEVEL_DEFAULT
	end
	function map.Show(self)
		local was = self.shown
		self.shown = true
		if not was then
			RunScript(self, "OnShow")
			if Methods.IsVisible(self) then cascade(self, "OnShow") end
		end
	end
	function map.Hide(self)
		local was, visible = self.shown, Methods.IsVisible(self)
		self.shown = false
		if was then
			if visible then cascade(self, "OnHide") end
			RunScript(self, "OnHide")
		end
	end
	function map.SetShown(self, v) if v then self:Show() else self:Hide() end end
	function map.GetMapID(self) return self.mapID end
	-- The canvas (ScrollContainer.Child) is made on first use, so a run that
	-- never draws on the map makes no frame for it (the preview's renders keep
	-- their object ids). Kept under a lowercase key too: an unknown
	-- capitalized key reads as a no-op method here.
	function map.GetCanvas(self)
		local canvas = self.canvas
		if not canvas then
			canvas = CreateFrame("Frame", nil, self.ScrollContainer)
			function canvas.GetScale(c) return c.scale or self.ScrollContainer.currentScale or 1 end
			self.canvas, self.ScrollContainer.Child = canvas, canvas
		end
		return canvas
	end
	function map.GetCanvasScale(self) return self.ScrollContainer.currentScale or 1 end
	function map.HasZoomLevels() return true end
	function map.GetCanvasZoomPercent(self) return self.ScrollContainer.zoomPercent or 0 end
	function map.GetGlobalPinScale(self) return self.globalPinScale or 1 end
	function map.GetGlobalAlpha(self) return self.globalAlpha or 1 end
	function map.GetPinFrameLevelsManager(self) return self.pinFrameLevelsManager end
	return map
end

function stub.runMapFrame(map, dt)
	local list = {}
	for _, f in ipairs(stub.frames) do
		if f.scripts.OnUpdate and Methods.IsVisible(f) then
			local p = f.parent
			while p and p ~= map do p = p.parent end
			if p then list[#list + 1] = f end
		end
	end
	for _, f in ipairs(list) do RunScript(f, "OnUpdate", dt or 0) end
end

-- Taint, as far as the map is concerned. In the client a value written into
-- a Blizzard table while an addon's code runs (the addon's own code, or
-- Blizzard Lua it called) carries the addon's taint, and Blizzard's secure
-- code that reads it is blocked; the client's C side (a frame method, a
-- script or event it dispatches) starts clean. stub.guardMap(map) moves the
-- map's tables (the frame, its scroll container and canvas, dataProviders,
-- pinPools, the pin frame levels) behind a proxy that raises on, and lists
-- in stub.mapWrites:
--   * a Lua write while addon code is on the stack above the nearest C
--     boundary (this file's code: methods, script dispatch, events, timers);
--   * a frame method of this file changing a map frame when called straight
--     from addon code (map:SetSize, map:Show, ...: Blizzard's windows are
--     only read).
-- Reads by addon code are kept: stub.mapReads[label][key] = true. Addon code
-- is what helpers/lua.js loaded as an addon (stub.addonSources).
stub.addonSources = stub.addonSources or {}
stub.mapWrites, stub.mapReads = {}, {}
local CLIENT = debug.getinfo(1, "S").source

-- Levels count from the caller of these helpers, as debug.getinfo's do.
local function addonAt(level)
	local info = debug.getinfo(level + 1, "S")
	return info and stub.addonSources[info.source] and info.source or nil
end

-- The addon file running a Lua write made from `level` upward, or nil.
local function taintOf(level)
	level = level + 1
	while true do
		local info = debug.getinfo(level, "S")
		if not info then return nil end
		if stub.addonSources[info.source] then return info.source end
		if info.source == CLIENT then return nil end
		level = level + 1
	end
end

local function guard(t, label)
	if getmetatable(t) and getmetatable(t).guarded then return t end
	local shadow, mt = {}, getmetatable(t)
	for k, v in pairs(t) do shadow[k] = v end
	for k in pairs(shadow) do rawset(t, k, nil) end
	local inner = mt and mt.__index
	setmetatable(t, {
		guarded = true,
		__index = function(self, key)
			if addonAt(2) then
				stub.mapReads[label] = stub.mapReads[label] or {}
				stub.mapReads[label][key] = true
			end
			local v = shadow[key]
			if v ~= nil then return v end
			if type(inner) == "function" then return inner(self, key) end
			if type(inner) == "table" then return inner[key] end
			return nil
		end,
		__newindex = function(_, key, value)
			local writer = debug.getinfo(2, "Sn")
			local by
			if writer and writer.source == CLIENT then
				by = addonAt(3)
				if by then by = by .. " (" .. tostring(writer.name) .. ")" end
			else
				by = taintOf(2)
			end
			if by then
				local msg = label .. "." .. tostring(key) .. " written by " .. by
				table.insert(stub.mapWrites, msg)
				error("addon code wrote into a Blizzard map table: " .. msg, 2)
			end
			shadow[key] = value
		end,
	})
	return t
end

function stub.guardMap(map, label)
	label = label or map.name or "map"
	guard(map.dataProviders, label .. ".dataProviders")
	guard(map.pinPools, label .. ".pinPools")
	guard(map.pinFrameLevelsManager, label .. ".pinFrameLevelsManager")
	guard(map:GetCanvas(), label .. ".canvas")
	guard(map.ScrollContainer, label .. ".ScrollContainer")
	guard(map, label)
	return map
end

-- The gamepad interface (Blizzard_GamepadSmartNavigation) hooks CreateFrame:
-- when the parent is, or is under, one of its open panels (the world map, the
-- quest frame, the talents...), it rebuilds that panel's button list inside
-- the caller's code, so a CreateFrame from addon code taints the panel and
-- the next gamepad action there is blocked. The hook walks the parents up to
-- UIParent. Here, stricter: CreateFrame called from addon code with a parent
-- that is, or is under, a frame addon code did not make (UIParent ends the
-- walk) raises and is listed in stub.underGameFrames ("Polestar/Nav/Pins.lua:764
-- under WorldMapFrame (a frame under it)"). Frames the test stubs make for
-- the game, even when addon code's call makes them, are the game's.
-- SetParent is not hooked: a frame made with no parent, then set under a
-- game frame, is how addon code puts one there.
stub.underGameFrames = {}
local addonMade = setmetatable({}, { __mode = "k" })

local function nameOf(frame)
	local f = frame
	while f do
		local n = f.name
		if n then return f == frame and n or n .. " (a frame under it)" end
		f = f.parent
	end
	return tostring(frame)
end

local function gameFrameAbove(parent)
	local f = parent
	while f and f ~= UIParent do
		if not addonMade[f] then return f end
		f = f.parent
	end
	return nil
end

-- The addon code that called CreateFrame, through the other stubs' wrappers
-- of it (stub_qol.lua's, the play driver's): its debug.getinfo record, or nil.
local function creator()
	local level = 3
	while true do
		local info = debug.getinfo(level, "Sln")
		if not info then return nil end
		if stub.addonSources[info.source] then return info end
		if info.name ~= "CreateFrame" then return nil end
		level = level + 1
	end
end

local createFrame = CreateFrame
function CreateFrame(kind, name, parent, ...)
	local by = creator()
	if by and parent then
		local game = gameFrameAbove(parent)
		if game then
			local msg = by.source:gsub("^@", ""):gsub("\\", "/"):gsub("^.-/addon/", "") .. ":" .. tostring(by.currentline)
				.. " under " .. nameOf(game)
			table.insert(stub.underGameFrames, msg)
			error("addon code called CreateFrame with a parent under a game frame: " .. msg, 2)
		end
	end
	local f = createFrame(kind, name, parent, ...)
	if by then addonMade[f] = true end
	return f
end

WorldMapFrame = stub.newMapCanvas("WorldMapFrame")
function WorldMapFrame.GetMapID() return stub.worldMapID end

-- The gamepad interface's map cursor (Blizzard_GamepadSoftCursor), hidden
-- until a test shows it (while the map has the gamepad's focus), made by
-- stub.withSoftCursor() (a frame made here would renumber the preview's
-- objects); stub.keysDown[key] for IsKeyDown ("PAD1": the gamepad's A).
function stub.withSoftCursor()
	if not SoftCursor then
		SoftCursor = CreateFrame("Frame", "SoftCursor", UIParent)
		SoftCursor:Hide()
	end
	return SoftCursor
end
stub.keysDown = {}
function IsKeyDown(key) return stub.keysDown[key] == true end
UIErrorsFrame = CreateFrame("Frame", "UIErrorsFrame", UIParent)
GameTooltip = CreateFrame("GameTooltip", "GameTooltip", UIParent)
GameTooltip.lines = {}
function GameTooltip.SetOwner(self, owner, anchor) self.owner, self.anchor = owner, anchor; self.lines = {} end
function GameTooltip.ClearLines(self) self.lines = {} end
function GameTooltip.AddLine(self, text) table.insert(self.lines, tostring(text)) end
function GameTooltip.AddDoubleLine(self, l, r) table.insert(self.lines, tostring(l) .. " | " .. tostring(r)) end
function GameTooltip.SetText(self, text) self.lines = { tostring(text) } end
-- The link the tooltip was last set to (W.QuestTip, W.ItemTip); its lines are the client's, not drawn here.
function GameTooltip.SetHyperlink(self, link) self.link = link end
function GameTooltip.GetOwner(self) return self.owner end
DEFAULT_CHAT_FRAME = CreateFrame("Frame", "ChatFrame1", UIParent)
function DEFAULT_CHAT_FRAME.AddMessage(_, msg) table.insert(stub.messages, tostring(msg)) end
ColorPickerFrame = CreateFrame("Frame", "ColorPickerFrame", UIParent)
function ColorPickerFrame.SetupColorPickerAndShow(self, info) self.info = info; self:Show() end
function ColorPickerFrame.GetColorRGB() return 1, 1, 1 end

STANDARD_TEXT_FONT = "Fonts\\FRIZQT__.TTF"
UNIT_NAME_FONT = "Fonts\\FRIZQT__.TTF"
DAMAGE_TEXT_FONT = "Fonts\\FRIZQT__.TTF"
GameFontNormal = FontObject(STANDARD_TEXT_FONT, 12)
GameFontHighlight = FontObject(STANDARD_TEXT_FONT, 12)
GameFontNormalSmall = FontObject(STANDARD_TEXT_FONT, 10)
GameFontHighlightSmall = FontObject(STANDARD_TEXT_FONT, 10)
GameFontNormalLarge = FontObject(STANDARD_TEXT_FONT, 16)
GameFontDisable = FontObject(STANDARD_TEXT_FONT, 12)
ChatFontNormal = FontObject(STANDARD_TEXT_FONT, 14)
NumberFontNormal = FontObject(STANDARD_TEXT_FONT, 12, "OUTLINE")
function CreateFont(name)
	local o = FontObject(STANDARD_TEXT_FONT, 12)
	o.name = name
	if name then _G[name] = o end
	return o
end

SlashCmdList = {}
hash_SlashCmdList = {}
UISpecialFrames = {}
StaticPopupDialogs = {}
function StaticPopup_Show(which, ...) table.insert(stub.popups, { which = which, args = { ... } }) end
function StaticPopup_Hide() end
SOUNDKIT = setmetatable({}, { __index = function() return 1 end })
Enum = setmetatable({}, { __index = function(t, k) local v = {}; rawset(t, k, v); return v end })

RAID_CLASS_COLORS = {
	WARRIOR = { r = 0.78, g = 0.61, b = 0.43 }, PALADIN = { r = 0.96, g = 0.55, b = 0.73 },
	HUNTER = { r = 0.67, g = 0.83, b = 0.45 }, ROGUE = { r = 1.0, g = 0.96, b = 0.41 },
	PRIEST = { r = 1.0, g = 1.0, b = 1.0 }, SHAMAN = { r = 0.0, g = 0.44, b = 0.87 },
	MAGE = { r = 0.25, g = 0.78, b = 0.92 }, WARLOCK = { r = 0.53, g = 0.53, b = 0.93 },
	DRUID = { r = 1.0, g = 0.49, b = 0.04 },
}

-- The client's own words for the game terms Polestar shows as the client
-- writes them (docs/ARCHITECTURE.md, "Localisation"): the English client's
-- GlobalStrings (build 1.60.1.70425).
FACTION_STANDING_LABEL1, FACTION_STANDING_LABEL2, FACTION_STANDING_LABEL3, FACTION_STANDING_LABEL4 = "Hated", "Hostile", "Unfriendly", "Neutral"
FACTION_STANDING_LABEL5, FACTION_STANDING_LABEL6, FACTION_STANDING_LABEL7, FACTION_STANDING_LABEL8 = "Friendly", "Honored", "Revered", "Exalted"
ITEM_QUALITY0_DESC, ITEM_QUALITY1_DESC, ITEM_QUALITY2_DESC, ITEM_QUALITY3_DESC = "Poor", "Common", "Uncommon", "Rare"
ITEM_QUALITY4_DESC, ITEM_QUALITY5_DESC, ITEM_QUALITY6_DESC = "Epic", "Legendary", "Artifact"
FACTION_ALLIANCE, FACTION_HORDE = "Alliance", "Horde"
HEADSLOT, NECKSLOT, SHOULDERSLOT, CHESTSLOT, WAISTSLOT, LEGSSLOT = "Head", "Neck", "Shoulders", "Chest", "Waist", "Legs"
FEETSLOT, WRISTSLOT, HANDSSLOT, FINGER0SLOT, TRINKET0SLOT, BACKSLOT = "Feet", "Wrist", "Hands", "Finger", "Trinket", "Back"
MAINHANDSLOT, SECONDARYHANDSLOT, RANGEDSLOT = "Main Hand", "Off Hand", "Ranged"
ENCOUNTER_JOURNAL = "Dungeon Journal"

Settings = {
	categories = {},
	RegisterCanvasLayoutCategory = function(frame, name)
		local c = { frame = frame, name = name, ID = name }
		function c.GetID() return name end
		table.insert(Settings.categories, c)
		return c
	end,
	RegisterAddOnCategory = function() end,
	OpenToCategory = function(id) stub.openedCategory = id end,
}

-- String, table and math helpers the client exposes as globals.
tinsert = table.insert
tremove = table.remove
sort = table.sort
function wipe(t) for k in pairs(t) do t[k] = nil end return t end
function tContains(t, v) for _, x in ipairs(t) do if x == v then return true end end return false end
function CopyTable(t)
	local c = {}
	for k, v in pairs(t) do c[k] = type(v) == "table" and CopyTable(v) or v end
	return c
end
-- The client's string.format takes positional arguments ("%2$s de %1$s"), as translations use to put
-- a sentence's parts in their own order; PUC Lua 5.1's has none. A format without one goes straight
-- through; one with them is rewritten to plain specs with the arguments picked in that order (plain
-- specs mixed in take the arguments in turn). The string library's own table is changed, so
-- ("..."):format(...), format(...) and SetFormattedText all read it, as in the game.
do
	local plainFormat, find, match, sub, concat, unpack, select = string.format, string.find, string.match, string.sub, table.concat, unpack, select
	function string.format(fmt, ...)
		if type(fmt) ~= "string" or not find(fmt, "%%%d+%$") then return plainFormat(fmt, ...) end
		local n, args, parts, picked, turn, at = select("#", ...), { ... }, {}, {}, 0, 1
		while true do
			local s = find(fmt, "%", at, true)
			if not s then
				parts[#parts + 1] = sub(fmt, at)
				break
			end
			parts[#parts + 1] = sub(fmt, at, s - 1)
			if sub(fmt, s + 1, s + 1) == "%" then
				parts[#parts + 1] = "%%"
				at = s + 2
			else
				local pos, spec, after = match(fmt, "^(%d+)%$([-+ #0]*%d*%.?%d*%a)()", s + 1)
				if not pos then
					spec, after = match(fmt, "^([-+ #0]*%d*%.?%d*%a)()", s + 1)
					if not spec then return plainFormat(fmt, ...) end -- Lua's own error for a bad spec
					turn = turn + 1
					pos = turn
				end
				pos = tonumber(pos)
				if pos < 1 or pos > n then error(("bad argument #%d to 'format' (no value)"):format(pos + 1), 2) end
				picked[#picked + 1] = args[pos]
				parts[#parts + 1] = "%" .. spec
				at = after
			end
		end
		return plainFormat(concat(parts), unpack(picked, 1, #picked))
	end
end
format = string.format
strfind, strmatch, strsub, gsub = string.find, string.match, string.sub, string.gsub
strlower, strupper, strlen, strrep, strbyte, strchar = string.lower, string.upper, string.len, string.rep, string.byte, string.char
function strtrim(s, chars)
	chars = chars or " \t\r\n"
	local class = "[" .. chars:gsub("[%]%^%-]", "%%%0") .. "]"
	return (s:gsub("^" .. class .. "+", ""):gsub(class .. "+$", ""))
end
function strsplit(sep, s, limit)
	local out, from = {}, 1
	while true do
		if limit and #out == limit - 1 then break end
		local a, b = string.find(s, sep, from, true)
		if not a then break end
		table.insert(out, string.sub(s, from, a - 1))
		from = b + 1
	end
	table.insert(out, string.sub(s, from))
	return unpack(out)
end
function strjoin(sep, ...) return table.concat({ ... }, sep) end
floor, ceil, abs, min, max, sqrt = math.floor, math.ceil, math.abs, math.min, math.max, math.sqrt
random, fmod, exp, log = math.random, math.fmod, math.exp, math.log
local DEG = 180 / math.pi
function sin(d) return math.sin(d / DEG) end
function cos(d) return math.cos(d / DEG) end
function tan(d) return math.tan(d / DEG) end
function asin(v) return math.asin(v) * DEG end
function acos(v) return math.acos(v) * DEG end
function atan(v) return math.atan(v) * DEG end
function atan2(y, x) return math.atan2(y, x) * DEG end
function Clamp(v, lo, hi) if v < lo then return lo elseif v > hi then return hi end return v end
function Lerp(a, b, t) return a + (b - a) * t end

-- A 32-bit `bit` library (the client ships one in C; plain lua5.1 does not).
-- Four bits at a time through 16x16 tables, so the harness does not charge
-- addon code for a slow stand-in.
if not bit then
	local function tobits(n) n = n % 4294967296; return n end
	local function table16(f)
		local t = {}
		for x = 0, 15 do
			for y = 0, 15 do
				local r, p, a, b = 0, 1, x, y
				for _ = 1, 4 do
					local i, j = a % 2, b % 2
					if f(i, j) then r = r + p end
					a, b, p = (a - i) / 2, (b - j) / 2, p * 2
				end
				t[x * 16 + y] = r
			end
		end
		return t
	end
	local function op(t)
		return function(a, b)
			a, b = tobits(a), tobits(b)
			local r, p = 0, 1
			for _ = 1, 8 do
				local x, y = a % 16, b % 16
				r = r + t[x * 16 + y] * p
				a, b, p = (a - x) / 16, (b - y) / 16, p * 16
			end
			return r
		end
	end
	bit = {
		band = op(table16(function(x, y) return x == 1 and y == 1 end)),
		bor = op(table16(function(x, y) return x == 1 or y == 1 end)),
		bxor = op(table16(function(x, y) return x ~= y end)),
		bnot = function(a) return 4294967295 - tobits(a) end,
		lshift = function(a, n) return tobits(a * 2 ^ n) end,
		rshift = function(a, n) return math.floor(tobits(a) / 2 ^ n) end,
	}
end

function Mixin(obj, ...)
	for i = 1, select("#", ...) do
		for k, v in pairs((select(i, ...))) do obj[k] = v end
	end
	return obj
end
function CreateFromMixins(...) return Mixin({}, ...) end
BackdropTemplateMixin = {}
function CreateVector2D(x, y)
	local v = { x = x, y = y }
	function v.GetXY(self) return self.x, self.y end
	return v
end
function CreateColor(r, g, b, a)
	local c = { r = r, g = g, b = b, a = a or 1 }
	function c.GetRGB(self) return self.r, self.g, self.b end
	function c.GetRGBA(self) return self.r, self.g, self.b, self.a end
	return c
end

function hooksecurefunc(a, b, c)
	local tbl, name, fn = a, b, c
	if type(a) == "string" then tbl, name, fn = _G, a, b end
	local orig = tbl[name]
	tbl[name] = function(...)
		local r = { orig(...) }
		fn(...)
		return unpack(r)
	end
end
function securecall(fn, ...) if type(fn) == "string" then fn = _G[fn] end return fn(...) end
function geterrorhandler() return function(err) error(err, 0) end end
function seterrorhandler() end

function InCombatLockdown() return stub.inCombat end
function IsShiftKeyDown() return stub.keys.shift end
function IsControlKeyDown() return stub.keys.ctrl end
function IsAltKeyDown() return stub.keys.alt end
function IsModifierKeyDown() return stub.keys.shift or stub.keys.ctrl or stub.keys.alt end
function GetTime() return stub.now end
function GetServerTime() return stub.epoch + math.floor(stub.now) end
function time() return stub.epoch + math.floor(stub.now) end
-- The client's date([fmt [, time]]), in UTC rather than the machine's time
-- zone, so dates come out the same everywhere.
function date(fmt, t)
	fmt = fmt or "%c"
	if fmt:sub(1, 1) ~= "!" then fmt = "!" .. fmt end
	return os.date(fmt, t or (stub.epoch + math.floor(stub.now)))
end
-- The client's profile clock (ms). By default it reads the stub's game time, so it stands still within a frame:
-- every timing test comes out the same on every machine, but a slicer that stops at its budget never sees one
-- spent, and a frame over budget can't be seen. A test that needs the clock to run within a frame says so:
--   stub.clock("real")  it also runs with this process's CPU time, as the client's runs during a frame's work
--   stub.clock("frame") back to game time alone (the default)
--   stub.spend(ms)      work that costs `ms`, in either mode: the same on every machine, for a test that sets
--                       what each call costs
-- Both change this function's answer, not the function, so addon files that keep debugprofilestop in a local at
-- load read them too. POLESTAR_STUB_CLOCK=real starts every run on the real clock (a probe of which frames go
-- over their budget). GetTime stays the frame's time, as in the client.
local clockReal, clockBase, clockSpent = os.getenv("POLESTAR_STUB_CLOCK") == "real", os.clock(), 0
function stub.clock(mode)
	assert(mode == "real" or mode == "frame", 'stub.clock: "real" or "frame"')
	clockReal, clockBase = mode == "real", os.clock()
end
function stub.spend(ms) clockSpent = clockSpent + ms end
function debugprofilestop()
	local t = stub.now * 1000 + clockSpent
	if clockReal then t = t + (os.clock() - clockBase) * 1000 end
	return t
end
function GetFramerate() return 60 end
function GetBuildInfo() return "1.60.1", stub.clientBuild or "70338", "Oct  1 2026", 16001 end
function GetLocale() return "enUS" end
function GetRealmName() return "Test Realm" end
function GetNormalizedRealmName() return "TestRealm" end
function UnitName(unit) if unit == "player" then return "Testchar" end end
function GetScreenWidth() return UIParent.width end
function GetScreenHeight() return UIParent.height end
function GetPhysicalScreenSize() return 1920, 1080 end
function GetCursorPosition() return stub.cursor[1], stub.cursor[2] end
function GetMouseFocus() return nil end
function GetMouseFoci() return {} end
function GetCVar(k) return stub.cvars[k] end
function GetCVarBool(k) local v = stub.cvars[k]; return v == "1" or v == true end
function SetCVar(k, v) stub.cvars[k] = tostring(v) end
function PlaySound(id) table.insert(stub.sounds, id) end
function PlaySoundFile(path) table.insert(stub.sounds, path); return true end
function StopSound() end
function ReloadUI() stub.reloaded = true end

C_AddOns = {}
-- stub.addons entry by index or name.
local function addonEntry(key)
	if type(key) == "number" then return stub.addons[key] end
	for _, a in ipairs(stub.addons) do
		if a.name == key then return a end
	end
end
function C_AddOns.IsAddOnLoaded(name)
	local a = addonEntry(name)
	return stub.addonsLoaded[name] == true or (a ~= nil and a.loaded == true)
end
function C_AddOns.LoadAddOn(name) return stub.addonsLoaded[name] == true, stub.addonsLoaded[name] and nil or "MISSING" end
function C_AddOns.GetAddOnMetadata(name, field)
	if type(name) == "number" then name = stub.addons[name] and stub.addons[name].name end
	local meta = stub.addonMeta[name]
	if meta and meta[field] ~= nil then return meta[field] end
	if field == "Version" then return "0.1.0-test" end
	local a = addonEntry(name)
	if field == "Title" and a then return a.title end
end
function C_AddOns.GetNumAddOns() return #stub.addons end
-- -> name, title, notes, loadable, reason, security, updateAvailable. An
-- addon that loads on demand, not loaded yet, reads as not loadable with
-- reason "DEMAND_LOADED" ("DEP_DEMAND_LOADED": one it depends on loads on
-- demand), as the client gives it: Blizzard_AddOnList draws such an addon as
-- loadable for that reason alone and shows ADDON_DEMAND_LOADED as its status.
-- None and loadable once loaded.
function C_AddOns.GetAddOnInfo(key)
	local a = addonEntry(key)
	if not a then return nil, nil, nil, false, "MISSING", nil, false end
	local reason = a.reason
	if reason == nil and a.demand == true then reason = "DEMAND_LOADED" end
	if (reason == "DEMAND_LOADED" or reason == "DEP_DEMAND_LOADED") and stub.addonsLoaded[a.name] then reason = nil end
	return a.name, a.title or a.name, a.notes, reason == nil, reason, "INSECURE", false
end
-- ## LoadOnDemand: 1 (an entry with demand = true, or reason "DEMAND_LOADED").
function C_AddOns.IsAddOnLoadOnDemand(name)
	local a = addonEntry(name)
	return a ~= nil and (a.demand == true or a.reason == "DEMAND_LOADED")
end
function C_AddOns.GetAddOnEnableState(name)
	local a = addonEntry(name)
	if not a or a.enabled == false or a.reason == "DISABLED" then return 0 end
	return 2
end
function C_AddOns.EnableAddOn(name)
	table.insert(stub.enabledAddOns, name)
	local a = addonEntry(name)
	if a then
		a.enabled = true
		if a.reason == "DISABLED" then a.reason = nil end
	end
end
IsAddOnLoaded = C_AddOns.IsAddOnLoaded
GetAddOnMetadata = C_AddOns.GetAddOnMetadata
-- The client's count of an addon's memory (KiB), read when UpdateAddOnMemoryUsage
-- runs: stub.addonMemory[name] when set (a number, or a function giving one),
-- else for Polestar the whole Lua heap (the tests load it alone, as the memory
-- tests count it) and 0 for any other.
stub.addonMemory = {}
local memoryRead = {}
function UpdateAddOnMemoryUsage()
	for name in pairs(stub.addonsLoaded) do
		local v = stub.addonMemory[name]
		if type(v) == "function" then v = v() end
		memoryRead[name] = v or (name == "Polestar" and collectgarbage("count")) or 0
	end
end
function GetAddOnMemoryUsage(name) return memoryRead[name] or 0 end

---------------------------------------------------------------------------
-- SavedVariables round trip
---------------------------------------------------------------------------

local function serialize(v, out)
	local t = type(v)
	if t == "table" then
		out[#out + 1] = "{"
		local keys = {}
		for k in pairs(v) do keys[#keys + 1] = k end
		table.sort(keys, function(a, b)
			if type(a) == type(b) then return a < b end
			return type(a) == "number"
		end)
		for _, k in ipairs(keys) do
			out[#out + 1] = "["
			serialize(k, out)
			out[#out + 1] = "]="
			serialize(v[k], out)
			out[#out + 1] = ","
		end
		out[#out + 1] = "}"
	elseif t == "string" then
		out[#out + 1] = ("%q"):format(v)
	elseif t == "number" then
		out[#out + 1] = ("%.17g"):format(v)
	elseif t == "boolean" then
		out[#out + 1] = tostring(v)
	else
		out[#out + 1] = "nil"
	end
end

function stub.serialize(v)
	local out = {}
	serialize(v, out)
	return table.concat(out)
end

---------------------------------------------------------------------------
-- A fake EllesmereUI, matching its SKINNING_API.md (apiVersion 3)
---------------------------------------------------------------------------

function stub.withEllesmere()
	stub.skinned = {}
	stub.looksHandlers = {}
	stub.accent = stub.accent or { 0.05, 0.82, 0.62 }
	local S = { apiVersion = 3 }
	local function prim(kind)
		return function(frame, opts)
			if type(frame) ~= "table" then return end
			frame.euiSkin = kind
			frame.euiOpts = opts
			table.insert(stub.skinned, { frame = frame, kind = kind })
		end
	end
	for _, kind in ipairs({ "Shell", "Panel", "Inset", "FadeRegions", "FadeNineSlice", "Button", "WhiteButtonLabel",
		"StateButtonLabel", "EditBox", "Checkbox", "Dropdown", "ScrollBar", "Tab", "CloseButton", "PageButton",
		"SquareIcon", "SortHeaderBar", "ApplyBarFill" }) do
		S[kind] = prim(kind)
	end
	function S.SetTabSelection(tab, selected) tab.euiSelected = selected end
	function S.Font(fs, r, g, b) fs.font = { "Interface\\AddOns\\EllesmereUI\\media\\fonts\\Expressway.ttf", (fs.font and fs.font[2]) or 12, "" }; if r then fs.textColor = { r, g, b, 1 } end end
	function S.White(fs, r, g, b) fs.textColor = { r or 1, g or 1, b or 1, 1 } end
	function S.IsEnabled() return true end
	function S.GetStyle() return "eui" end
	function S.GetAccentColor() return stub.accent[1], stub.accent[2], stub.accent[3] end
	function S.GetPanelColor() return 0.07, 0.07, 0.08, 0.95 end
	function S.GetFont() return "Interface\\AddOns\\EllesmereUI\\media\\fonts\\Expressway.ttf", "" end
	function S.OnLooksChanged(fn) table.insert(stub.looksHandlers, fn) end
	EllesmereUI = {
		RegisterSkin = function(name, fn)
			stub.skinRegistered = name
			stub.skinCallback = fn
			if stub.loggedIn then fn(S) end
			return true
		end,
	}
	stub.addonsLoaded.EllesmereUI = true
	stub.euiS = S
	-- The real registry drains at PLAYER_LOGIN.
	local drain = CreateFrame("Frame")
	drain:RegisterEvent("PLAYER_LOGIN")
	drain:SetScript("OnEvent", function()
		if stub.skinCallback then stub.skinCallback(S) end
	end)
	return EllesmereUI
end

function stub.setAccent(r, g, b)
	stub.accent = { r, g, b }
	for _, fn in ipairs(stub.looksHandlers or {}) do fn() end
end

---------------------------------------------------------------------------
-- JSON for emit()
---------------------------------------------------------------------------

local escapes = { ['"'] = '\\"', ['\\'] = '\\\\', ['\b'] = '\\b', ['\f'] = '\\f', ['\n'] = '\\n', ['\r'] = '\\r', ['\t'] = '\\t' }
local function encode(v, seen, out)
	local t = type(v)
	if t == "nil" then out[#out + 1] = "null"
	elseif t == "boolean" then out[#out + 1] = v and "true" or "false"
	elseif t == "number" then
		if v ~= v or v == math.huge or v == -math.huge then out[#out + 1] = "null"
		-- "%.0f", not "%d": Lua 5.1 on Windows formats "%d" through a 32-bit long.
		elseif v == math.floor(v) and math.abs(v) < 2 ^ 53 then out[#out + 1] = v == 0 and "0" or string.format("%.0f", v)
		else out[#out + 1] = string.format("%.14g", v) end
	elseif t == "string" then
		out[#out + 1] = '"' .. v:gsub('[%z\1-\31"\\]', function(c) return escapes[c] or string.format("\\u%04x", c:byte()) end) .. '"'
	elseif t == "table" then
		if seen[v] then out[#out + 1] = '"<cycle>"'; return end
		seen[v] = true
		local n, count = #v, 0
		for _ in pairs(v) do count = count + 1 end
		if count > 0 and n == count then
			out[#out + 1] = "["
			for i = 1, n do
				if i > 1 then out[#out + 1] = "," end
				encode(v[i], seen, out)
			end
			out[#out + 1] = "]"
		else
			local keys = {}
			for k in pairs(v) do
				if type(k) == "string" or type(k) == "number" then keys[#keys + 1] = k end
			end
			table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
			out[#out + 1] = "{"
			for i, k in ipairs(keys) do
				if i > 1 then out[#out + 1] = "," end
				encode(type(k) == "number" and string.format("%.14g", k) or k, seen, out)
				out[#out + 1] = ":"
				encode(v[k], seen, out)
			end
			out[#out + 1] = "}"
		end
		seen[v] = nil
	else
		out[#out + 1] = '"<' .. t .. '>"'
	end
end

function stub.json(v)
	local out = {}
	encode(v, {}, out)
	return table.concat(out)
end

function emit(v) io.write("@@JSON ", stub.json(v), "\n") end

---------------------------------------------------------------------------
-- Clicks as the client delivers them
---------------------------------------------------------------------------
-- The press, then the release, each reaching the button only when
-- RegisterForClicks asked for it ("AnyDown"/"AnyUp", "<Button>Down"/"Up"; a
-- button that never called it gets "LeftButtonUp"). A secure action button
-- (f.secure) runs SecureActionButton_OnClick, which the client calls without
-- its mouse arguments for an addon's button (SecureTemplates.xml), so mouse
-- and key alike act on the press when useOnKeyDown -- the attribute, else the
-- ActionButtonUseKeyDown CVar (stub.cvars) -- is true, else on the release;
-- Attributes are looked up as SecureButton_GetModifiedAttribute does, with
-- the held modifiers (stub.keys, "alt-ctrl-shift-") and the button's digit:
-- "<mod>type1", "*type1", "<mod>type*", "*type*", then "type". So "type1"
-- alone answers only that button with no modifier held, "type" any click.
-- Each action goes in ran as { type, macrotext or item or spell }; PreClick
-- and PostClick run on
-- every event delivered. A plain button gets OnClick per event while enabled.
-- A mouse click enters the button first (OnEnter; the cursor stays on it).
local registerForClicks = Methods.RegisterForClicks
function Methods.RegisterForClicks(self, ...)
	self.clicks = {}
	for _, c in ipairs({ ... }) do self.clicks[c] = true end
	if registerForClicks then return registerForClicks(self, ...) end
end

local function deliver(f, ran, mouse)
	mouse = mouse or "LeftButton"
	local digit = ({ LeftButton = "1", RightButton = "2", MiddleButton = "3", Button4 = "4", Button5 = "5" })[mouse]
	for _, down in ipairs({ true, false }) do
		local c = f.clicks or { LeftButtonUp = true }
		if c[down and "AnyDown" or "AnyUp"] or c[mouse .. (down and "Down" or "Up")] then
			if f.secure then
				RunScript(f, "PreClick", mouse, down)
				local attr = f:GetAttribute("useOnKeyDown")
				local onDown
				if attr == nil then onDown = GetCVarBool("ActionButtonUseKeyDown") else onDown = attr and true or false end
				if onDown == down then
					local prefix = (stub.keys.alt and "alt-" or "") .. (stub.keys.ctrl and "ctrl-" or "") .. (stub.keys.shift and "shift-" or "")
					local suffix = digit or ""
					local function attr(k)
						for _, name in ipairs({ prefix .. k .. suffix, "*" .. k .. suffix, prefix .. k .. "*", "*" .. k .. "*", k }) do
							local v = f:GetAttribute(name)
							if v ~= nil then return v end
						end
					end
					local kind = attr("type")
					if kind then
						ran[#ran + 1] = { kind, attr("macrotext") or attr("item") or attr("spell") or false }
					end
				end
				RunScript(f, "PostClick", mouse, down)
			elseif f:IsEnabled() then
				RunScript(f, "PreClick", mouse, down)
				RunScript(f, "OnClick", mouse, down)
				RunScript(f, "PostClick", mouse, down)
			end
		end
	end
end

function stub.mouseClick(f, ran, mouse)
	RunScript(f, "OnEnter")
	deliver(f, ran, mouse)
end

function stub.keyClick(f, ran)
	deliver(f, ran, "LeftButton")
end

---------------------------------------------------------------------------
-- Strict mode
---------------------------------------------------------------------------
-- The stub answers more than the client does: a capitalised method it lacks is a no-op, and it defines the game
-- functions the tests need. POLESTAR_STUB_STRICT=warn|throw checks what addon code calls against the evidence that
-- Forever has it (tests/lua/wow_api_evidence.lua, written by tools/wow-api.js): a game function (a capitalised global
-- the stubs or a test's setup define before the first addon file loads), a C_ namespace's function, or a widget
-- method, with no evidence there or with "absent" evidence, is reported with the addon file and line that called it.
-- "warn" writes each one once (appended to the file POLESTAR_STUB_STRICT_LOG, else to stderr); "throw" raises an
-- error, on every call, that pcall and xpcall pass on, so code that guards its calls can't hide one. Only addon code
-- counts (stub.addonSources): the stubs' and the tests' own calls don't, nor what a test defines once the addons have
-- loaded. A method the stub answers for a child key it lacks (`PlayerFrame.LevelFrame`) is reported as a method.
--   stub.strict           "warn" | "throw" | nil (off, the default)
--   stub.strictReports    { "<kind> <name> <file>:<line>", ... }: this run's, each once
do
	local mode = os.getenv("POLESTAR_STUB_STRICT")
	if mode == "warn" or mode == "throw" then
		local here = debug.getinfo(1, "S").source:match("^@(.*[/\\])") or ""
		local evidence = dofile(here .. "wow_api_evidence.lua")
		local logPath = os.getenv("POLESTAR_STUB_STRICT_LOG")
		local seen = { ["function"] = {}, method = {} }
		stub.strict, stub.strictReports = mode, {}
		local function known(tag) return tag ~= nil and not tag:match("^absent") end
		-- `level` 1 is report's caller, 2 the code that called that, and so on. In "warn", a name reported once
		-- costs nothing more (no table made: the tests that count a frame's allocations still hold).
		local function report(kind, name, level)
			if mode == "warn" and seen[kind][name] then return end
			local info = debug.getinfo(level + 1, "Sl")
			if not (info and stub.addonSources[info.source]) then return end
			local file = info.source:sub(2):gsub("\\", "/")
			local line = ("%s %s %s:%d"):format(kind, name, file:match("addon/(.*)$") or file, info.currentline or 0)
			if not seen[kind][name] then
				seen[kind][name] = true
				stub.strictReports[#stub.strictReports + 1] = line
				if mode == "warn" then
					local out = logPath and io.open(logPath, "a") or io.stderr
					out:write("strict ", line, "\n")
					if out ~= io.stderr then out:close() end
				end
			end
			if mode == "throw" then error("strict stub: " .. line, 0) end
		end
		-- From __index: strictMethod is 1, __index 2, the code that asked 3.
		strictMethod = function(key)
			if not known(evidence.methods[key]) then report("method", key, 3) end
		end
		local function wrap(name, fn)
			if known(evidence.functions[name]) then return fn end
			return function(...)
				report("function", name, 2)
				return fn(...)
			end
		end
		local function wrapAll()
			for k, v in pairs(_G) do
				if type(k) == "string" and not luaGlobals[k] then
					if type(v) == "function" and k:match("^%u") then
						_G[k] = wrap(k, v)
					elseif type(v) == "table" and k:match("^C_") then
						for fk, fv in pairs(v) do
							if type(fk) == "string" and type(fv) == "function" then v[fk] = wrap(k .. "." .. fk, fv) end
						end
					end
				end
			end
		end
		-- The first addon file to load wraps the stubs' functions, before it runs; the table stays as it was.
		setmetatable(stub.addonSources, {
			__newindex = function(t, k, v)
				setmetatable(t, nil)
				wrapAll()
				t[k] = v
			end,
		})
		if mode == "throw" then
			local rawPcall, rawXpcall, select, unpack = pcall, xpcall, select, unpack
			local function isStrict(e) return type(e) == "string" and e:sub(1, 13) == "strict stub: " end
			local function pack(...) return select("#", ...), { ... } end
			local function pass(ok, ...)
				if not ok and isStrict((...)) then error((...), 0) end
				return ok, ...
			end
			function pcall(fn, ...) return pass(rawPcall(fn, ...)) end
			function xpcall(fn, handler, ...)
				local n, args = pack(...)
				local caught
				local rn, res = pack(rawXpcall(function() return fn(unpack(args, 1, n)) end, function(e)
					if isStrict(e) then
						caught = e
						return e
					end
					return handler(e)
				end))
				if caught then error(caught, 0) end
				return unpack(res, 1, rn)
			end
		end
	end
end

return stub
