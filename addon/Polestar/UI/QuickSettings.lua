-- Quick settings: a small popover from the guide window's menu ("Quick
-- settings", just before Options) with the few settings players change in the
-- middle of play: the window's lock and opacity, the arrow, auto-accept and
-- auto turn-in, the route lines; then "All settings…", which opens the
-- settings window (SHOW_OPTIONS). Core, small, built on first open: it never
-- needs the settings window's own addon. Rows are the settings window's
-- compact halves (W.CompactRow), one column, 32 px; help in their tooltips.
-- A layout or addon adds a panel of its own (QS.RegisterPanel): a button
-- over All settings… opens its rows in a second popover beside this one.
-- Escape, a click outside it or the menu button again closes it; with the
-- gamepad it takes the focus like any Polestar window (B closes).

local ADDON, ns = ...
local UI, Theme, W, Anim = ns.UI, ns.Theme, ns.Widgets, ns.Anim
local L = ns.L
local floor, ipairs = math.floor, ipairs

local QS = {}
UI.QuickSettings = QS

local WIDTH, ROW_H, FOOT_H = 280, 32, 44
-- A panel's popover: wider, its labels read whole beside the controls.
local PANEL_W = 380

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
	{ kind = "toggle", key = "behavior.autoAccept", label = L["Auto-accept"], help = L["Accepts the guide's quests when you talk to their givers."] },
	{ kind = "toggle", key = "behavior.autoTurnin", label = L["Auto turn-in"], help = L["Hands in the guide's quests when you talk to their NPCs."] },
	{ kind = "toggle", key = "nav.routeLines", label = L["Route lines"], help = L["The way to the goal on the world map and the minimap."] },
}

local pop
local panels, panelOrder = {}, {} -- id -> { label, rows, shown, frame, button }

-- A popover frame `name` titled `title`, its rows (`list`, each as QS.ROWS'
-- are: toggle, slider or dropdown { choices }) under the title. -> f, the y
-- under its last row
local function popover(name, title, list, width)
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
	f.rows = {}
	local y = W.CARD_HEADER + 1
	for _, c in ipairs(list) do
		if ns.GetDefault(c.key) ~= nil then
			local w
			if c.kind == "slider" then
				w = W.Slider(f, c.label, c.key, c.min, c.max, c.step, c.format, c.help)
			elseif c.kind == "dropdown" then
				w = W.Dropdown(f, c.label, c.key, choicesOf(c.choices), c.help)
			else
				w = W.Toggle(f, c.label, c.key, c.help)
			end
			W.CompactRow(w, { height = ROW_H })
			w:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -y)
			y = y + W.LayoutRow(w, width)
			f.rows[c.key] = w
		end
	end
	return f, y
end

-- A panel's popover, beside the Quick settings one (built on first open).
local function panelFrame(p)
	if p.frame then return p.frame end
	local name = "PolestarQuickPanel_" .. p.id:gsub("[^%w]", "")
	local f, y = popover(name, p.label, p.rows, PANEL_W)
	f:SetSize(PANEL_W, y + 12)
	f:Hide()
	ns.CloseOnEscape(name)
	-- Open alone (from the guide menu, QS.ShowPanel): the click-catcher goes with it.
	f:SetScript("OnHide", function() if pop and not pop:IsShown() then pop.Catcher:Hide() end end)
	if ns.Gamepad and ns.Gamepad.Register then
		ns.Gamepad.Register(f, { back = function() f:Hide() end })
	end
	p.frame = f
	return f
end

local function hidePanels()
	for _, p in pairs(panels) do if p.frame then p.frame:Hide() end end
end

-- The panels' buttons that show (each panel's shown()), then All settings…,
-- under the rows; the popover's height follows.
local function placeFoot()
	local y = pop.psRowsY
	for _, id in ipairs(panelOrder) do
		local p = panels[id]
		local on = not p.shown or p.shown()
		if on and not p.button then
			p.button = W.Button(pop, p.label .. "\226\128\166", function()
				local f = panelFrame(p)
				if f:IsShown() then return f:Hide() end
				hidePanels()
				f:ClearAllPoints()
				f:SetPoint("TOPRIGHT", pop, "TOPLEFT", -6, 0)
				f:Show()
				f:Raise()
				Anim.To(f, "alpha", 0, 1, Anim.FAST, "out")
			end, { width = WIDTH - 32 })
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
-- addon's): spec = { label, rows (as QS.ROWS'; a row whose key has no
-- default is left out), shown = fn -> whether its button shows now (nil:
-- always), icon = the guide menu row's glyph (nil: sliders) }. Its button
-- stands over All settings…, and a row in the guide menu after Quick
-- settings opens it alone (QS.MenuItems). Again with the same id
-- replaces it. -> true
function QS.RegisterPanel(id, spec)
	if type(id) ~= "string" or type(spec) ~= "table" or type(spec.label) ~= "string" or type(spec.rows) ~= "table" then return false end
	local old = panels[id]
	if old then
		if old.button then old.button:Hide() end
		if old.frame then old.frame:Hide() end
	else
		panelOrder[#panelOrder + 1] = id
	end
	panels[id] = { id = id, label = spec.label, rows = spec.rows, shown = spec.shown, icon = spec.icon }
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
	-- All settings…: the settings window, where everything else is.
	local all = W.Button(pop, L["All settings\226\128\166"], function()
		QS.Hide()
		ns.Fire("SHOW_OPTIONS")
	end, { width = WIDTH - 32 })
	pop.All = all
	placeFoot()
	-- A click anywhere else closes it.
	local catcher = CreateFrame("Button", nil, ns.UIParent)
	catcher:SetAllPoints(UIParent)
	catcher:SetFrameStrata("DIALOG")
	catcher:SetFrameLevel(1)
	catcher:RegisterForClicks("AnyUp")
	catcher:SetScript("OnClick", function() QS.Hide() end)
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

-- Panel id open by itself, under `anchor` (the guide window's menu button),
-- as Quick settings opens. -> its frame, or nil
function QS.ShowPanel(id, anchor)
	local p = panels[id]
	if not p or (p.shown and not p.shown()) then return nil end
	if not pop then build() end
	W.HideMenu()
	pop:Hide()
	local f = panelFrame(p)
	f:ClearAllPoints()
	if anchor then
		f:SetPoint("TOPRIGHT", anchor, "BOTTOMRIGHT", 0, -4)
	else
		f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
	end
	pop.Catcher:Show()
	f:Show()
	f:Raise()
	Anim.To(f, "alpha", 0, 1, Anim.FAST, "out")
	return f
end

-- The guide menu's rows for the panels that show now (each opens its panel
-- under `anchor`), in the order they registered. -> { item, ... }
function QS.MenuItems(anchor)
	local out = {}
	for _, id in ipairs(panelOrder) do
		local p = panels[id]
		if not p.shown or p.shown() then
			out[#out + 1] = { text = p.label, icon = p.icon or "sliders", onClick = function() QS.ShowPanel(id, anchor) end }
		end
	end
	return out
end

function QS.Shown() return pop ~= nil and pop:IsShown() end

-- Open, or close it when it is open.
function QS.Toggle(anchor)
	if QS.Shown() then return QS.Hide() end
	return QS.Show(anchor)
end

-- The popover's rows by setting key (tests).
function QS.Rows() return pop and pop.rows or {} end
