-- Quick settings: a small popover from the guide window's menu ("Quick
-- settings", just before Options) with the few settings players change in the
-- middle of play: the window's lock and opacity, the arrow, auto-accept and
-- auto turn-in, the route lines; then "All settings…", which opens the
-- settings window (SHOW_OPTIONS). Core, small, built on first open: it never
-- needs the settings window's own addon. Rows are the settings window's
-- compact halves (W.CompactRow), one column, 32 px; help in their tooltips.
-- A layout or addon adds a panel of its own (QS.RegisterPanel): a button
-- over All settings… opens its rows in a dialog of their own.
-- Escape, a click outside it or the menu button again closes it; with the
-- gamepad it takes the focus like any Polestar window (B closes).

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L
local floor, ipairs = math.floor, ipairs

local QS = {}
UI.QuickSettings = QS

local WIDTH, ROW_H, FOOT_H = 280, 32, 44
-- A panel's dialog (QS.RegisterPanel): centred over a dimmed screen, wide
-- enough that its labels read whole, its body scrolling past MODAL_MAX_H.
local MODAL_W, MODAL_MAX_H, HEAD_H = 440, 460, 30

-- A dropdown row's choices as W.Dropdown reads them ({ value, text }); a
-- choice may give `label`, as the settings window's specs do.
local function choicesOf(list)
	local out = {}
	for i, c in ipairs(list or {}) do out[i] = { value = c.value, text = c.text or c.label } end
	return out
end

local function percent(v) return floor(v * 100 + 0.5) .. "%" end

-- The settings, in the order they show. A key nothing registered a default
-- for (its module not loaded) is left out.
QS.ROWS = {
	{ kind = "toggle", key = "ui.locked", label = L["Lock window"], help = L["Prevents moving and resizing."] },
	{ kind = "slider", key = "ui.opacity", label = L["Opacity"], min = 0.3, max = 1, step = 0.05, format = percent,
		help = L["The whole guide window, text included."] },
	{ kind = "toggle", key = "nav.arrow", label = L["Arrow"], help = L["Points to the current goal."] },
	{ kind = "toggle", key = "behavior.autoAccept", label = L["Auto-accept guide quests"], help = L["Accepts the guide's quests when you talk to their givers."], fullOnly = true },
	{ kind = "toggle", key = "behavior.autoTurnin", label = L["Auto turn-in guide quests"], help = L["Hands in the guide's quests when you talk to their NPCs."], fullOnly = true },
	{ kind = "toggle", key = "ui.compactParty", label = L["Party line in compact mode"],
		help = L["In compact mode the party line stays under the step. Off, it shows only while your group holds the step."], fullOnly = true },
	{ kind = "toggle", key = "nav.routeLines", label = L["Route lines"], help = L["The way to the goal on the world map and the minimap."] },
}

local pop
local panels, panelOrder = {}, {} -- id -> { label, rows, shown, frame, button }

-- `list`'s rows onto `parent` from y down, `width` wide, kept in holder.rows
-- by key: toggle, slider, dropdown { choices }, or header { label } (a
-- section's caps heading, shown only when a row of its follows). A row whose
-- key has no default (its module not loaded) is left out. -> the y under the
-- last row
local function rowsInto(holder, parent, list, width, y)
	holder.heads = holder.heads or {}
	local head
	for _, c in ipairs(list) do
		if c.kind == "header" then
			head = c
		elseif c.key and ns.GetDefault(c.key) ~= nil then
			if head then
				local h = W.Text(parent, "small", "textMuted")
				h:SetText(ns.Upper and ns.Upper(head.label or "") or (head.label or ""):upper())
				h:SetPoint("TOPLEFT", parent, "TOPLEFT", 16, -(y + 12))
				holder.heads[#holder.heads + 1] = h
				y = y + 30
				head = nil
			end
			local w
			if c.kind == "slider" then
				w = W.Slider(parent, c.label, c.key, c.min, c.max, c.step, c.format, c.help)
			elseif c.kind == "dropdown" then
				w = W.Dropdown(parent, c.label, c.key, choicesOf(c.choices), c.help)
			else
				w = W.Toggle(parent, c.label, c.key, c.help)
			end
			w.psNoReset = holder.noReset or nil
			W.CompactRow(w, { height = ROW_H })
			w:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -y)
			y = y + W.LayoutRow(w, width)
			holder.rows[c.key] = w
		end
	end
	return y
end

-- A popover frame `name` titled `title`, its rows (`list`, each as QS.ROWS'
-- are: toggle, slider or dropdown { choices }) under the title. -> f, the y
-- under its last row
local function popover(name, title, list, width, noReset)
	width = width or WIDTH
	local f = CreateFrame("Frame", name, ns.UIParent)
	f:SetFrameStrata("DIALOG")
	f:SetFrameLevel(20)
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	-- A popup over other frames: its ground never see-through (Theme's menuBg).
	f.psMenu = true
	Theme.Skin(f, "panel")
	f.Title = W.Text(f, "heading", "text")
	f.Title:SetText(title)
	f.Title:SetPoint("TOPLEFT", f, "TOPLEFT", 16, -12)
	f.Rule = W.Divider(f)
	f.Rule:SetPoint("TOPLEFT", f, "TOPLEFT", 1, -W.CARD_HEADER)
	f.Rule:SetPoint("TOPRIGHT", f, "TOPRIGHT", -1, -W.CARD_HEADER)
	f.rows, f.noReset = {}, noReset
	local y = rowsInto(f, f, list, width, W.CARD_HEADER + 1)
	return f, y
end

-- A panel's dialog (built on first open): its title and ×, its rows in a
-- body that scrolls past MODAL_MAX_H, and, with spec.page, a link at its foot
-- to that settings page. Centred over a dimmed screen whose click closes it,
-- as Escape and × do.
local function panelFrame(p)
	if p.frame then return p.frame end
	local name = "PolestarQuickPanel_" .. p.id:gsub("[^%w]", "")
	local f = CreateFrame("Frame", name, ns.UIParent)
	f:SetFrameStrata("DIALOG")
	f:SetFrameLevel(40)
	f:SetClampedToScreen(true)
	f:EnableMouse(true)
	f.psMenu = true
	Theme.Skin(f, "panel")
	f.Title = W.Text(f, "heading", "text")
	f.Title:SetText(p.label)
	f.Title:SetPoint("TOPLEFT", f, "TOPLEFT", 16, -12)
	f.Close = W.IconButton(f, "close", 24, L["Close"], function() f:Hide() end, 12)
	f.Close:SetPoint("TOPRIGHT", f, "TOPRIGHT", -8, -8)
	f.Rule = W.Divider(f)
	f.Rule:SetPoint("TOPLEFT", f, "TOPLEFT", 1, -W.CARD_HEADER)
	f.Rule:SetPoint("TOPRIGHT", f, "TOPRIGHT", -1, -W.CARD_HEADER)
	f.rows = {}
	local sc = W.Scroll(f)
	f.Scroll = sc
	local inner = MODAL_W - 12
	sc.Child:SetWidth(inner)
	local y = rowsInto(f, sc.Child, p.rows, inner, 4) + 8
	local view = math.min(y, MODAL_MAX_H)
	sc:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -(W.CARD_HEADER + 1))
	sc:SetPoint("TOPRIGHT", f, "TOPRIGHT", -12, -(W.CARD_HEADER + 1))
	sc:SetHeight(view)
	W.SetScrollContent(sc, y, view)
	local foot = 0
	if p.page then
		f.Page = W.Button(f, L["All settings\226\128\166"], function()
			f:Hide()
			ns.Fire("SHOW_OPTIONS", p.page)
		end, { width = MODAL_W - 32 })
		f.Page:SetPoint("TOP", f, "TOPLEFT", MODAL_W / 2, -(W.CARD_HEADER + 1 + view + 8))
		foot = 8 + f.Page:GetHeight()
	end
	f:SetSize(MODAL_W, W.CARD_HEADER + 1 + view + foot + 12)
	-- The dimmed screen under it: a click there closes it.
	local dim = CreateFrame("Button", nil, ns.UIParent)
	dim:SetAllPoints(UIParent)
	dim:SetFrameStrata("DIALOG")
	dim:SetFrameLevel(39)
	dim:RegisterForClicks("AnyUp")
	dim.Shade = dim:CreateTexture(nil, "BACKGROUND")
	dim.Shade:SetAllPoints(dim)
	dim.Shade:SetColorTexture(0, 0, 0, 0.5)
	dim:SetScript("OnClick", ns.Hook("click QuickSettings dim", function() f:Hide() end))
	dim:Hide()
	f.Dim = dim
	f:SetScript("OnShow", function() dim:Show() end)
	f:SetScript("OnHide", function() dim:Hide() end)
	f:Hide()
	ns.CloseOnEscape(name)
	if ns.Gamepad and ns.Gamepad.Register then
		ns.Gamepad.Register(f, { back = function() f:Hide() end })
	end
	p.frame = f
	return f
end

-- Panel p's dialog shown, centred, Quick settings closed.
local function openPanel(p)
	local f = panelFrame(p)
	if pop then pop:Hide() end
	W.HideMenu()
	f:ClearAllPoints()
	f:SetPoint("CENTER", UIParent, "CENTER", 0, 40)
	f:Show()
	f:Raise()
	Anim.To(f, "alpha", 0, 1, Anim.FAST, "out")
	return f
end

local function hidePanels()
	for _, p in pairs(panels) do if p.frame then p.frame:Hide() end end
end

-- The panels' buttons that show (each panel's shown()), then All settings…,
-- under the rows; the popover's height follows.
local function layoutMainRows()
	local lite = ns.LiteMode and ns.LiteMode()
	if pop.LiteBadge then pop.LiteBadge:SetShown(lite and true or false) end
	local y = W.CARD_HEADER + 1
	for _, c in ipairs(QS.ROWS) do
		local w = c.key and pop.rows[c.key]
		if w then
			local show = not (lite and c.fullOnly)
			w:SetShown(show)
			if show then
				w:ClearAllPoints()
				w:SetPoint("TOPLEFT", pop, "TOPLEFT", 0, -y)
				y = y + W.LayoutRow(w, WIDTH)
			end
		end
	end
	pop.psRowsY = y
end

local function placeFoot()
	layoutMainRows()
	local y = pop.psRowsY
	for _, id in ipairs(panelOrder) do
		local p = panels[id]
		local on = not p.shown or p.shown()
		if on and not p.button then
			p.button = W.Button(pop, p.label .. "\226\128\166", function() openPanel(p) end, { width = WIDTH - 32 })
		end
		if p.button then
			p.button:SetShown(on)
			if on then
				p.button:ClearAllPoints()
				p.button:SetPoint("TOP", pop, "TOPLEFT", WIDTH / 2, -(y + 8))
				y = y + 8 + p.button:GetHeight()
			end
		end
	end
	pop.All:ClearAllPoints()
	pop.All:SetPoint("TOP", pop, "TOPLEFT", WIDTH / 2, -(y + 8))
	pop:SetSize(WIDTH, y + FOOT_H)
end

-- Registers a panel of settings in Quick settings (a layout's own, an
-- addon's): spec = { label, rows (as QS.ROWS', plus { kind = "header",
-- label } for a section; a row whose key has no default is left out), shown
-- = fn -> whether its button shows now (nil: always), page = a settings page
-- key for the link at its foot (nil: none) }. Its button stands over All
-- settings… and opens a dialog centred over the screen (panelFrame). Again
-- with the same id replaces it. -> true
function QS.RegisterPanel(id, spec)
	if type(id) ~= "string" or type(spec) ~= "table" or type(spec.label) ~= "string" or type(spec.rows) ~= "table" then return false end
	local old = panels[id]
	if old then
		if old.button then old.button:Hide() end
		if old.frame then old.frame:Hide() end
	else
		panelOrder[#panelOrder + 1] = id
	end
	panels[id] = { id = id, label = spec.label, rows = spec.rows, shown = spec.shown, page = spec.page }
	if pop and pop:IsShown() then placeFoot() end
	return true
end

-- A panel's popover by id, once opened (tests).
function QS.Panel(id) return panels[id] and panels[id].frame or nil end
-- A panel's button by id, once Quick settings drew it (tests).
function QS.PanelButton(id) return panels[id] and panels[id].button or nil end

local function build()
	local y
	pop, y = popover("PolestarQuickSettings", L["Quick settings"], QS.ROWS)
	pop.psRowsY = y
	-- Compact clickable "Lite Mode" pill beside the header while Lite Mode is
	-- active; hidden in Full Mode. Clicking jumps to Setup > General.
	local badge = CreateFrame("Button", nil, pop)
	badge:SetHeight(W.CHIP_H)
	badge:SetPoint("RIGHT", pop, "TOPRIGHT", -12, -floor(W.CARD_HEADER / 2))
	badge.Chip = W.Chip(badge)
	badge.Chip:SetAllPoints(badge)
	local function paintBadge(self)
		local w = W.SetChip(self.Chip, L["Lite Mode"], "accent")
		self:SetWidth(w)
		local r, g, b = Theme.Accent()
		self.Chip.Bg:SetColor(r, g, b, self.psHover and 0.28 or 0.16)
	end
	W.Painter(badge, paintBadge)
	badge:SetScript("OnEnter", function(self)
		self.psHover = true
		paintBadge(self)
		W.Tooltip(self, "ANCHOR_RIGHT", L["Lite Mode"], { L["Lite Mode is active. Click to switch to Full Mode."] })
	end)
	badge:SetScript("OnLeave", function(self)
		self.psHover = nil
		paintBadge(self)
		W.HideTooltip(self)
	end)
	badge:SetScript("OnClick", ns.Hook("click QuickSettings LiteBadge", function()
		QS.Hide()
		if UI.ShowOptions then UI.ShowOptions("language") else ns.Fire("SHOW_OPTIONS", "language") end
	end))
	pop.LiteBadge = badge
	-- All settings…: the settings window, where everything else is.
	local all = W.Button(pop, L["All settings\226\128\166"], function()
		QS.Hide()
		ns.Fire("SHOW_OPTIONS")
	end, { width = WIDTH - 32 })
	pop.All = all
	placeFoot()
	ns.On("MODE_CHANGED", function() if pop then placeFoot() end end)
	-- A click anywhere else closes it.
	local catcher = CreateFrame("Button", nil, ns.UIParent)
	catcher:SetAllPoints(UIParent)
	catcher:SetFrameStrata("DIALOG")
	catcher:SetFrameLevel(1)
	catcher:RegisterForClicks("AnyUp")
	catcher:SetScript("OnClick", ns.Hook("click QuickSettings catcher", function() QS.Hide() end))
	catcher:Hide()
	pop.Catcher = catcher
	pop:SetScript("OnHide", function() catcher:Hide(); hidePanels() end)
	pop:Hide()
	ns.CloseOnEscape("PolestarQuickSettings")
	if ns.Gamepad and ns.Gamepad.Register then
		ns.Gamepad.Register(pop, { back = function() QS.Hide() end })
	end
end

-- Open by `anchor` (the guide window's menu button), its right edges lined
-- up under it.
function QS.Show(anchor)
	if not pop then build() end
	W.HideMenu()
	placeFoot()
	pop:ClearAllPoints()
	if anchor then
		pop:SetPoint("TOPRIGHT", anchor, "BOTTOMRIGHT", 0, -4)
	else
		pop:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
	end
	pop.Catcher:Show()
	pop:Show()
	pop:Raise()
	Anim.To(pop, "alpha", 0, 1, Anim.FAST, "out")
	return pop
end

function QS.Hide()
	if pop then pop:Hide() end
	hidePanels()
end

-- Panel id's dialog, centred (the guide menu's row; Quick settings' button).
-- -> its frame, or nil
function QS.ShowPanel(id)
	local p = panels[id]
	if not p or (p.shown and not p.shown()) then return nil end
	return openPanel(p)
end

function QS.Shown() return pop ~= nil and pop:IsShown() end

-- Open, or close it when it is open.
function QS.Toggle(anchor)
	if QS.Shown() then return QS.Hide() end
	return QS.Show(anchor)
end

-- The popover's rows by setting key (tests).
function QS.Rows() return pop and pop.rows or {} end

-- A popover of a module's own, as the guide window's: opts = { name (its
-- frame's global name), title, rows (as QS.ROWS, or a function giving them,
-- read when it is first shown), all = fn (its foot's All settings…), noReset
-- (its rows show no reset to default) }. The group finder's panel cog is one
-- (GroupFinder/UI/Panel.lua). -> { Show(anchor), Hide, Shown,
-- Toggle(anchor), Rows }
function QS.New(opts)
	local f
	local P = {}
	local function build()
		local rows = type(opts.rows) == "function" and opts.rows() or opts.rows
		local y
		f, y = popover(opts.name, opts.title, rows, WIDTH, opts.noReset)
		local all = W.Button(f, L["All settings\226\128\166"], function()
			P.Hide()
			if opts.all then opts.all() end
		end, { width = WIDTH - 32 })
		all:SetPoint("TOP", f, "TOPLEFT", WIDTH / 2, -(y + 8))
		f.All = all
		f:SetSize(WIDTH, y + FOOT_H)
		-- A click anywhere else closes it.
		local catcher = CreateFrame("Button", nil, ns.UIParent)
		catcher:SetAllPoints(UIParent)
		catcher:SetFrameStrata("DIALOG")
		catcher:SetFrameLevel(1)
		catcher:RegisterForClicks("AnyUp")
		catcher:SetScript("OnClick", ns.Hook("click QuickSettings catcher", function() P.Hide() end))
		catcher:Hide()
		f.Catcher = catcher
		f:SetScript("OnHide", function() catcher:Hide() end)
		f:Hide()
		if opts.name then ns.CloseOnEscape(opts.name) end
		if ns.Gamepad and ns.Gamepad.Register then
			ns.Gamepad.Register(f, { back = function() P.Hide() end })
		end
	end
	-- Open by `anchor`, its right edges lined up under it.
	function P.Show(anchor)
		if not f then build() end
		W.HideMenu()
		f:ClearAllPoints()
		if anchor then
			f:SetPoint("TOPRIGHT", anchor, "BOTTOMRIGHT", 0, -4)
		else
			f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
		end
		f.Catcher:Show()
		f:Show()
		f:Raise()
		Anim.To(f, "alpha", 0, 1, Anim.FAST, "out")
		return f
	end
	function P.Hide() if f then f:Hide() end end
	function P.Shown() return f ~= nil and f:IsShown() end
	function P.Toggle(anchor)
		if P.Shown() then return P.Hide() end
		return P.Show(anchor)
	end
	function P.Rows() return f and f.rows or {} end
	return P
end
