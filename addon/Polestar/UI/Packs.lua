-- The Community guides page of the options window (Options.lua registers it at
-- order 70; `/polestar packs` opens it): one row per pack the core found
-- (Guides.Packs: ours first, then by title) with its credits, its website
-- (a link opening the copy window), its source and its state: a switch while
-- it can be shown or hidden, otherwise why it is not running, and its
-- problems with a report to copy for the author. Below: where suggestions
-- come from (behavior.suggestFrom), what guide packs are, and a link to
-- read more (guidePacksURL).
--
-- While any pack has problems the page's navigation entry carries a dot
-- (P.HasProblems); nothing goes to chat.

local ADDON, ns = ...
local UI, W = ns.UI, ns.Widgets
local L = ns.L
local floor, max, min, ipairs, tostring = math.floor, math.max, math.min, ipairs, tostring

local SH = W.SHELL
local PAD = 12 -- a row's inner inset, as a settings row's
local SEP = "  \194\183  "
local LINE1 = 58 -- the title and credits lines

-- An address as a link's text: without its scheme, cut to maxW.
local function setLink(b, url, maxW)
	b.Label:SetWidth(0)
	W.SetLinkText(b, (url:gsub("^%a+://", "")))
	if b:GetWidth() > maxW then
		b.Label:SetWidth(maxW)
		b:SetWidth(maxW)
	end
end

local P = {}
UI.Packs = P

local function registry() return ns.Guides end

local function packs()
	local G = registry()
	return G and G.Packs and G.Packs() or {}
end

-- Does any listed pack have problems? (the navigation dot)
function P.HasProblems()
	local G = registry()
	return G and G.ProblemCount and G.ProblemCount() > 0 or false
end

-- Is any installed pack switched off on this page? (the empty states then
-- point here rather than to the AddOns list)
function P.AnySwitchedOff()
	for _, r in ipairs(packs()) do
		if r.status == "off" then return true end
	end
	return false
end

-- Is our own pack (Polestar Guides) switched off on this page? The empty
-- states then say so and offer to turn it back on, not blame the community
-- addons.
function P.OursSwitchedOff()
	for _, r in ipairs(packs()) do
		if r.official and r.status == "off" then return true end
	end
	return false
end

-- Polestar Guides installed but turned off in the game's AddOns list. The
-- list nests it under Polestar (the client groups addons by name and
-- dependency), and ticking Polestar there does not tick it: after "Disable
-- All" and ticking Polestar again, or one untick, Polestar opens with no
-- guides. The empty states and a question at login turn it back on.
local OWN = "Polestar_Guides"

-- The parts every release needs beside the guides: the settings window
-- (load on demand). An update can leave it
-- unticked (#2594, on GeForce NOW): Options then cannot open. Polestar asks
-- before it turns it back on, never on its own.
local NEEDED = { Polestar_Options = true }

-- Ours to turn on with it: its faction parts, the walking packs
-- (Polestar_Nav*) and the needed parts, never the 0.2.x language folders a
-- hand install may have left (Polestar_Guides_deDE), the race parts 0.4.3
-- folded into the faction parts (Data.Folded), nor the Recorder or community
-- addons.
local function ownPart(name)
	if name == OWN or NEEDED[name] or name:find("^Polestar_Nav") then return true end
	return name:find("^Polestar_Guides_") ~= nil and not name:find("_%l%l%u%u$") and not ns.Data.Folded(name)
end

-- The installed addons `want` picks that are off for this character:
-- GetAddOnInfo says DISABLED, or the enable state for its GUID is none.
local function offAddOns(want)
	local A = C_AddOns
	local out = {}
	if not (A and A.GetNumAddOns and A.GetAddOnInfo) then return out end
	local C = ns.Compat
	local guid = UnitGUID and UnitGUID("player")
	local player = C and C.Readable and C.Readable(guid) or nil
	for i = 1, A.GetNumAddOns() do
		local name, _, _, _, reason = A.GetAddOnInfo(i)
		if type(name) == "string" and want(name) then
			local off = reason == "DISABLED"
			if not off and A.GetAddOnEnableState then
				local ok, state = pcall(A.GetAddOnEnableState, name, player)
				off = ok and state == 0
			end
			if off then out[#out + 1] = name end
		end
	end
	return out
end

-- Is Polestar Guides installed and turned off in the AddOns list?
function P.OwnGuidesOff()
	return #offAddOns(function(name) return name == OWN end) > 0
end

-- The needed parts (the settings) installed and turned off: their names.
function P.NeededOff()
	return offAddOns(function(name) return NEEDED[name] == true end)
end

-- Turn Polestar Guides and its parts back on for every character (no
-- character given: all of them, as the AddOns list's "All"), then reload.
-- Returns the addons it turned on.
function P.TurnOnOwnGuides()
	local A = C_AddOns
	if not (A and A.EnableAddOn) then return {} end
	local names = offAddOns(ownPart)
	for _, name in ipairs(names) do A.EnableAddOn(name) end
	if #names > 0 and ReloadUI then ReloadUI() end
	return names
end

-- At login, once: ask to turn it on, never in combat (then after it). The
-- answer is kept per account until the guides are on again, so a player who
-- keeps them off on purpose is asked once. Never with the gamepad interface
-- (its focus owns the game's dialogs): the guide window's button stays.
-- The same question covers the needed parts, and opening Options while one
-- is off asks again whatever the answer was.
local POPUP = "POLESTAR_GUIDES_OFF"
local askPending = false

-- The addons' titles as the AddOns list shows them ("Polestar Settings").
local function titles(names)
	local A = C_AddOns
	local out = {}
	for i, name in ipairs(names) do
		local title = A and A.GetAddOnInfo and select(2, A.GetAddOnInfo(name))
		out[i] = type(title) == "string" and title ~= "" and title or name
	end
	return table.concat(out, ", ")
end

local function question()
	if P.OwnGuidesOff() then
		return L["Polestar Guides is turned off in the AddOns list, so Polestar has no guides to show. Turn it on for all your characters and reload?"]
	end
	local needed = P.NeededOff()
	if #needed == 0 then return nil end
	return string.format(L["Part of Polestar is turned off in the AddOns list (%s), so its settings cannot open. Turn it on for all your characters and reload?"], titles(needed))
end

local function showQuestion()
	if ns.GamepadUI() or not (StaticPopupDialogs and StaticPopup_Show) then return false end
	local text = question()
	if not text then return false end
	ns.DB().guidesOffAsked = true
	StaticPopupDialogs[POPUP] = StaticPopupDialogs[POPUP] or {
		text = "%s",
		button1 = L["Turn on and reload"],
		button2 = L["Not now"],
		OnAccept = function() P.TurnOnOwnGuides() end,
		timeout = 0,
		whileDead = true,
		hideOnEscape = true,
		preferredIndex = 3,
	}
	StaticPopup_Show(POPUP, text)
	return true
end

local function ask()
	if not askPending then return end
	if ns.Compat.InCombat() then return end
	askPending = false
	showQuestion()
end

-- Options could not load: ask now when a needed part is off (true: asked).
function P.AskNeeded()
	if ns.Compat.InCombat() or #P.NeededOff() == 0 then return false end
	return showQuestion()
end

ns.OnLogin(function()
	local db = ns.DB()
	if not (P.OwnGuidesOff() or #P.NeededOff() > 0) then
		db.guidesOffAsked = nil
		return
	end
	if db.guidesOffAsked then return end
	askPending = true
	if C_Timer and C_Timer.After then ns.After(2, ask) else ask() end
end)
ns.RegisterEvent("PLAYER_REGEN_ENABLED", function() ask() end)

local function count(n, one, many)
	return n == 1 and one or many:format(n)
end

-- docs/GUIDE_PACKS.md online (what packs are, for players and authors): the
-- address ns.DocsURL gives for the pack handbook, on the page beside it. nil
-- without the TOC's X-Website.
local function guidePacksURL()
	local url = ns.DocsURL and ns.DocsURL()
	return url and (url:gsub("/PACKS%.md$", "/GUIDE_PACKS.md")) or nil
end

-- "Author · version · licence", from what the pack gives.
function P.Credits(r)
	local parts = {}
	for _, key in ipairs({ "author", "version", "license" }) do
		if type(r[key]) == "string" and r[key] ~= "" then parts[#parts + 1] = r[key] end
	end
	return table.concat(parts, SEP)
end

-- Why a pack that cannot be switched is not running; nil for one that can.
function P.StatusText(r)
	local s = r.status
	if s == "disabled" then return L["turned off in the AddOns list"] end
	if s == "not-loaded" then
		return r.reason and (L["not loaded: %s"]):format(r.reason) or L["not loaded"]
	end
	if s == "too-new" then
		return r.needs and (L["needs Polestar %s or newer"]):format(r.needs) or L["needs a newer Polestar"]
	end
	if s == "broken" then return L["broken: registered no guides"] end
	if s == "refused" then return (L["refused: %s"]):format(r.reason or "?") end
	return nil
end

local function switchable(r) return r.status == "on" or r.status == "off" end

-- The report a player copies for the pack's author: the pack, its version,
-- Polestar's, the client build, then every problem, one per line. A refused
-- pack's id and addon are kept as given, so they are escaped here.
function P.Report(r)
	local version, build = "?", "?"
	if GetBuildInfo then
		local v, b = GetBuildInfo()
		version, build = tostring(v or "?"), tostring(b or "?")
	end
	local esc = ns.EscapeText
	local lines = {
		(L["Community addon: %s (%s)"]):format(esc(r.id), esc(r.addon or "?")),
		(L["Community addon version: %s"]):format(r.version or "?"),
		(L["Polestar version: %s"]):format(tostring(ns.version or "dev")),
		(L["Client build: %s (%s)"]):format(version, build),
		L["Problems:"],
	}
	for _, p in ipairs(r.problems or {}) do
		local guide = p.guide and esc(p.guide)
		local where = guide and not tostring(p.message):find(guide, 1, true) and (guide .. ": ") or ""
		lines[#lines + 1] = "- " .. where .. tostring(p.message)
	end
	return table.concat(lines, "\n")
end

-- Polestar, then every pack suggestions can come from (Guides.SuggestSources:
-- on, with leveling guides).
function P.SourceChoices()
	local G = registry()
	local out = {}
	for _, id in ipairs(G and G.SuggestSources and G.SuggestSources() or { "guides" }) do
		if id == "guides" then
			out[#out + 1] = { value = id, text = L["Polestar"] }
		else
			local r = G.Pack(id)
			out[#out + 1] = { value = id, text = r and r.title or id }
		end
	end
	return out
end

---------------------------------------------------------------------------
-- A pack's row
---------------------------------------------------------------------------

-- Open problem lists and reports, by pack (id and addon: two addons may
-- claim one id).
local listed, reported = {}, {}
local function keyOf(r) return tostring(r.id) .. "\0" .. tostring(r.addon) end

local function oneLine(fs)
	fs:SetWordWrap(false)
	fs:SetJustifyH("LEFT")
	return fs
end

local relayout

local function newRow(view)
	local row = CreateFrame("Frame", nil, view)
	row.Rule = W.Divider(row, false, 0.6)
	row.Rule:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 0, 0)
	row.Rule:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", 0, 0)
	row.Title = oneLine(W.Text(row, "body", "text"))
	row.Credits = oneLine(W.Text(row, "small", "textDim"))
	row.Count = W.Text(row, "number", "textMuted")
	row.Count:SetJustifyH("RIGHT")
	row.Switch = W.Switch(row, function() return row.psRecord and row.psRecord.status == "on" end, function(on)
		local G = registry()
		if row.psRecord and G and G.SetPackShown then G.SetPackShown(row.psRecord.id, on) end
	end, L["Show this addon's guides"])
	row.Enable = W.Button(row, L["Enable and reload"], function()
		local r = row.psRecord
		if not (r and r.addon and C_AddOns and C_AddOns.EnableAddOn) then return end
		-- Ours: with its race and faction parts and the walking packs.
		if r.addon == OWN then
			P.TurnOnOwnGuides()
			return
		end
		C_AddOns.EnableAddOn(r.addon)
		if ReloadUI then ReloadUI() end
	end, { height = 24 })
	-- The website: a link opening the copy window.
	row.Website = W.Link(row, "", function()
		local r = row.psRecord
		if r and r.website then UI.ShowCopy((L["%s website"]):format(r.title or ns.EscapeText(r.id)), r.website) end
	end)
	row.Website.Label:SetWordWrap(false)
	row.Source = W.Text(row, "note", "textDim")
	row.Source:SetWordWrap(true)
	row.Source:SetJustifyV("TOP")
	row.Status = W.Text(row, "small", "warning")
	row.Status:SetWordWrap(true)
	row.Status:SetJustifyH("LEFT")
	row.Problems = W.Chip(row)
	-- Show opens the problem list; Hide closes the list and the report.
	row.ShowList = W.Button(row, L["Show"], function()
		local k = keyOf(row.psRecord)
		if listed[k] or reported[k] then
			listed[k], reported[k] = nil, nil
		else
			listed[k] = true
		end
		relayout(view)
	end, { ghost = true, height = 24 })
	-- Copy report opens the report (it stays open) and selects its text; the
	-- line over it says how to copy it (the game gives addons no clipboard).
	row.CopyReport = W.Button(row, L["Copy report"], function()
		reported[keyOf(row.psRecord)] = true
		relayout(view)
		W.SelectCopy(row.Report)
	end, { ghost = true, height = 24 })
	row.List = W.Text(row, "note", "textDim")
	row.List:SetWordWrap(true)
	row.List:SetSpacing(3)
	row.List:SetJustifyH("LEFT")
	row.List:SetJustifyV("TOP")
	row.CopyHint = W.Text(row, "note", "success")
	row.CopyHint:SetWordWrap(true)
	row.CopyHint:SetJustifyH("LEFT")
	row.CopyHint:Hide()
	row.Report = W.CopyBox(row, { lines = 6 })
	-- Measures the report wrapped at the box's text width (its insets are 10).
	row.ReportMeasure = W.Text(row, "label", "text")
	row.ReportMeasure:SetWordWrap(true)
	row.ReportMeasure:SetJustifyH("LEFT")
	row.ReportMeasure:Hide()
	-- Escape closes it.
	row.Report:HookScript("OnEscapePressed", function()
		if not row.psRecord then return end
		reported[keyOf(row.psRecord)] = nil
		relayout(view)
	end)
	return row
end

-- Lay a row out for record r at `width`. -> its height
local function layoutRow(row, r, width)
	row.psRecord = r
	row:SetWidth(width)
	-- The title, its credits under it, and below them the rest at full width.
	local col = PAD
	local avail = width - 2 * PAD
	-- A refused pack keeps its id as given: escaped for display.
	row.Title:SetText(r.title or ns.EscapeText(r.id))
	row.Title:ClearAllPoints()
	row.Title:SetPoint("TOPLEFT", row, "TOPLEFT", PAD, -13)

	-- Right of the title and credits: the switch and the guide count (not
	-- for a pack that loads on demand and is not in yet: its count is not
	-- known), or Enable and reload.
	local reserve = 0
	row.Switch:Hide(); row.Enable:Hide(); row.Count:Hide()
	if switchable(r) then
		row.Switch:ClearAllPoints()
		row.Switch:SetPoint("TOPRIGHT", row, "TOPRIGHT", -PAD + 4, -19)
		row.Switch:Show()
		row.Switch:Refresh()
		reserve = row.Switch:GetWidth() + 12
		if not r.tocOnly then
			row.Count:SetText(count(r.guideCount or 0, L["1 guide"], L["%d guides"]))
			row.Count:ClearAllPoints()
			row.Count:SetPoint("RIGHT", row.Switch, "LEFT", -10, 0)
			row.Count:Show()
			reserve = reserve + 10 + row.Count:GetStringWidth()
		end
	elseif r.status == "disabled" and r.addon then
		row.Enable:ClearAllPoints()
		row.Enable:SetPoint("TOPRIGHT", row, "TOPRIGHT", -PAD, -16)
		row.Enable:Show()
		reserve = row.Enable:GetWidth() + 12
	end
	row.Title:SetWidth(avail - reserve)
	row.Credits:SetText(P.Credits(r))
	row.Credits:ClearAllPoints()
	row.Credits:SetPoint("TOPLEFT", row, "TOPLEFT", PAD, -35)
	row.Credits:SetWidth(avail - reserve)
	local y = LINE1

	-- The website link, then the source on its own line, wrapped.
	local site = type(r.website) == "string" and r.website ~= "" and r.website or nil
	local source = type(r.source) == "string" and r.source ~= "" and r.source or nil
	row.Website:SetShown(site ~= nil)
	row.Source:SetShown(source ~= nil)
	if site then
		setLink(row.Website, site, avail)
		row.Website:ClearAllPoints()
		row.Website:SetPoint("TOPLEFT", row, "TOPLEFT", col, -y)
		y = y + row.Website:GetHeight() + 6
	end
	if source then
		row.Source:SetText("\226\128\156" .. source .. "\226\128\157")
		row.Source:SetWidth(avail)
		row.Source:ClearAllPoints()
		row.Source:SetPoint("TOPLEFT", row, "TOPLEFT", col, -y)
		y = y + row.Source:GetStringHeight() + 10
	end

	-- Why it is not running.
	local status = P.StatusText(r)
	row.Status:SetShown(status ~= nil)
	if status then
		row.Status:SetText(status)
		row.Status:SetWidth(avail)
		row.Status:ClearAllPoints()
		row.Status:SetPoint("TOPLEFT", row, "TOPLEFT", col, -y)
		y = y + row.Status:GetStringHeight() + 10
	end

	-- Problems: the count, Show (the list) and Copy report.
	local n = #(r.problems or {})
	local k = keyOf(r)
	local shown = n > 0
	row.Problems:SetShown(shown)
	row.ShowList:SetShown(shown)
	row.CopyReport:SetShown(shown)
	row.List:SetShown(shown and listed[k] or false)
	row.Report:SetShown(shown and reported[k] or false)
	row.CopyHint:SetShown(shown and reported[k] or false)
	if shown then
		W.SetChip(row.Problems, count(n, L["1 problem"], L["%d problems"]), "warning")
		row.Problems:ClearAllPoints()
		row.Problems:SetPoint("TOPLEFT", row, "TOPLEFT", col, -(y + 2))
		W.SetButtonText(row.ShowList, (listed[k] or reported[k]) and L["Hide"] or L["Show"])
		row.ShowList:ClearAllPoints()
		row.ShowList:SetPoint("LEFT", row.Problems, "RIGHT", 8, 0)
		row.CopyReport:ClearAllPoints()
		row.CopyReport:SetPoint("LEFT", row.ShowList, "RIGHT", 4, 0)
		y = y + 32
		if listed[k] then
			local lines = {}
			for i, p in ipairs(r.problems) do lines[i] = "\226\128\162 " .. tostring(p.message) end
			row.List:SetText(table.concat(lines, "\n"))
			row.List:SetWidth(avail)
			row.List:ClearAllPoints()
			row.List:SetPoint("TOPLEFT", row, "TOPLEFT", col, -y)
			y = y + row.List:GetStringHeight() + 10
		end
		if reported[k] then
			row.CopyHint:SetText(W.CopyHintText())
			row.CopyHint:SetWidth(avail)
			row.CopyHint:ClearAllPoints()
			row.CopyHint:SetPoint("TOPLEFT", row, "TOPLEFT", col, -y)
			y = y + row.CopyHint:GetStringHeight() + 6
			local text = P.Report(r)
			local _, lines = text:gsub("\n", "")
			row.ReportMeasure:SetWidth(avail - 20)
			row.ReportMeasure:SetText(text)
			W.SetCopyText(row.Report, text)
			row.Report:SetWidth(avail)
			row.Report:SetHeight(max((lines + 1) * 16, row.ReportMeasure:GetStringHeight()) + 16)
			row.Report:ClearAllPoints()
			row.Report:SetPoint("TOPLEFT", row, "TOPLEFT", col, -y)
			y = y + row.Report:GetHeight() + 10
		end
	end
	local h = max(LINE1 + 4, y + 4)
	row:SetHeight(h)
	row:Show()
	return h
end

---------------------------------------------------------------------------
-- The page
---------------------------------------------------------------------------

local function bodyWidth()
	local win = UI.Options and UI.Options.frame
	return win and win.BodyWidth or 640
end

-- Lay the page out again where it stands (a list opened, a pack switched).
function relayout(view)
	if not view.Refresh then return end
	local h = view.Refresh()
	view:SetHeight(h)
	local win = UI.Options and UI.Options.frame
	if win and view:IsShown() then W.ShellBody(win, h) end
end

-- Options.lua's custom page builder.
function P.Build(view)
	P.view = view
	view.rows = {}
	local installed = W.SectionHeader(view)
	local none = W.Text(view, "note", "textMuted")
	none:SetWordWrap(true)
	none:SetText(L["No community addons installed."])
	local suggestH = W.SectionHeader(view)
	W.SetSection(suggestH, L["Suggestions"])
	local suggestLabel = oneLine(W.Text(view, "body", "rowLabel"))
	suggestLabel:SetText(L["Suggest guides from"])
	local suggestNote = W.Text(view, "note", "textDim")
	suggestNote:SetWordWrap(true)
	suggestNote:SetJustifyH("LEFT")
	suggestNote:SetText(L["Where the guide for your level is suggested from. Polestar's guides fill in where a community addon has none for you."])
	view.sourceRows = {}

	local function selectedList()
		local G = registry()
		return G and G.SuggestSelected and G.SuggestSelected() or { "guides" }
	end
	local function isSelected(id)
		for _, s in ipairs(selectedList()) do
			if s == id then return true end
		end
		return false
	end
	local function canUncheck(id)
		local sel = selectedList()
		return not (#sel == 1 and sel[1] == id)
	end
	local function setSelected(id, on)
		if on == nil then
			ns.Set("behavior.suggestFrom", nil)
			return
		end
		if not on and not canUncheck(id) then return end
		local picked = {}
		for _, s in ipairs(selectedList()) do picked[s] = true end
		picked[id] = on and true or nil
		local G = registry()
		local next = {}
		for _, s in ipairs(G and G.SuggestSources and G.SuggestSources() or { "guides" }) do
			if picked[s] then next[#next + 1] = s end
		end
		if #next == 0 then next[1] = "guides" end
		ns.Set("behavior.suggestFrom", (#next == 1 and next[1] == "guides") and nil or next)
	end
	local function sourceRow(i)
		local row = view.sourceRows[i]
		if row then return row end
		row = W.Toggle(view, "", "behavior.suggestFrom", nil, nil, {
			get = function() return row ~= nil and isSelected(row.psPackId) or false end,
			set = function(on) if row then setSelected(row.psPackId, on) end end,
		})
		W.SetDisabledWhen(row, function() return row ~= nil and not canUncheck(row.psPackId) end)
		view.sourceRows[i] = row
		return row
	end
	local aboutH = W.SectionHeader(view)
	W.SetSection(aboutH, L["About community guides"])
	local about = W.Text(view, "note", "textDim")
	about:SetWordWrap(true)
	about:SetSpacing(3)
	about:SetJustifyH("LEFT")
	about:SetJustifyV("TOP")
	about:SetText(table.concat({
		L["A community addon is a separate addon with someone else's guides for Polestar. It is not part of Polestar, and its guides are not Polestar's own routes."],
		L["Get a community addon from wherever its author publishes it and install it like any addon, then restart the game. Its guides appear in the guide menu under Community guides, with the author's name. The switch on its row above turns it on or off."],
		L["Each community addon is made and supported by its author: report its problems to them, not to Polestar. It is an addon like any other, so install community addons from authors you trust."],
		L["Anyone can make a community addon with Polestar's own tools."],
	}, "\n\n"))
	local docsLabel = oneLine(W.Text(view, "note", "text"))
	-- The page on guide packs: a link opening the copy window.
	local docs = W.Link(view, "", function()
		local url = guidePacksURL()
		if url then UI.ShowCopy(L["Community guides, explained"], url) end
	end, { role = "note" })
	docs.Label:SetWordWrap(false)
	view.Docs, view.DocsLabel = docs, docsLabel
	UI.Import.Build(view)
	UI.Import.onChange = function() relayout(view) end

	view.Refresh = function()
		local width = bodyWidth()
		local list = packs()
		local y = 8
		installed:ClearAllPoints()
		installed:SetPoint("TOPLEFT", view, "TOPLEFT", SH.pad, -y)
		installed:SetWidth(width)
		W.SetSection(installed, L["Installed"], #list)
		y = y + 44
		none:SetShown(#list == 0)
		if #list == 0 then
			none:SetWidth(width)
			none:ClearAllPoints()
			none:SetPoint("TOPLEFT", view, "TOPLEFT", SH.pad, -y)
			y = y + none:GetStringHeight() + 16
		end
		for i, r in ipairs(list) do
			local row = view.rows[i]
			if not row then
				row = newRow(view)
				view.rows[i] = row
			end
			row:ClearAllPoints()
			row:SetPoint("TOPLEFT", view, "TOPLEFT", SH.pad, -y)
			y = y + layoutRow(row, r, width)
		end
		for i = #list + 1, #view.rows do view.rows[i]:Hide() end
		y = y + 16
		-- Import a guide: UI/Import.lua's section, between the installed
		-- addons and where suggestions come from.
		y = UI.Import.Layout(SH.pad, y, width)

		suggestH:ClearAllPoints()
		suggestH:SetPoint("TOPLEFT", view, "TOPLEFT", SH.pad, -y)
		suggestH:SetWidth(width)
		y = y + 44
		suggestLabel:SetWidth(width)
		suggestLabel:ClearAllPoints()
		suggestLabel:SetPoint("TOPLEFT", view, "TOPLEFT", SH.pad, -y)
		y = y + suggestLabel:GetStringHeight() + 4
		suggestNote:SetWidth(width)
		suggestNote:ClearAllPoints()
		suggestNote:SetPoint("TOPLEFT", view, "TOPLEFT", SH.pad, -y)
		y = y + suggestNote:GetStringHeight() + 8
		local choices = P.SourceChoices()
		for i, c in ipairs(choices) do
			local row = sourceRow(i)
			row.psPackId = c.value
			row.psLabel, row.psTip = c.text, c.text
			row.Label:SetText(c.text)
			row:ClearAllPoints()
			row:SetPoint("TOPLEFT", view, "TOPLEFT", SH.pad, -y)
			row:Refresh()
			row:Show()
			y = y + W.LayoutRow(row, width)
		end
		for i = #choices + 1, #view.sourceRows do view.sourceRows[i]:Hide() end
		y = y + 16

		aboutH:ClearAllPoints()
		aboutH:SetPoint("TOPLEFT", view, "TOPLEFT", SH.pad, -y)
		aboutH:SetWidth(width)
		y = y + 44 + 4
		about:SetWidth(width)
		about:ClearAllPoints()
		about:SetPoint("TOPLEFT", view, "TOPLEFT", SH.pad, -y)
		y = y + about:GetStringHeight() + 14
		local url = guidePacksURL()
		docsLabel:ClearAllPoints()
		docsLabel:SetPoint("TOPLEFT", view, "TOPLEFT", SH.pad, -(y + 3))
		if url then
			docsLabel:SetText(L["Read more:"])
			docsLabel:SetWidth(0)
			local lw = min(floor(width / 3), docsLabel:GetStringWidth() + 2)
			docsLabel:SetWidth(lw)
			setLink(docs, url, width - lw - 8)
			docs:ClearAllPoints()
			docs:SetPoint("TOPLEFT", view, "TOPLEFT", SH.pad + lw + 8, -y)
			docs:Show()
		else
			docsLabel:SetText(L["Read more: docs/GUIDE_PACKS.md in Polestar's source"])
			docsLabel:SetWidth(width)
			docs:Hide()
		end
		return y + 20 + 24
	end
end

-- A pack switched, or the scan at login: the page and the dot follow.
ns.On("PACKS_CHANGED", function()
	local view = P.view
	if view and view:IsVisible() then relayout(view) end
	local O = UI.Options
	if O and O.RefreshNav then O.RefreshNav() end
end)
