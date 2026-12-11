-- The Characters section of the hub: one entry per character on the
-- account, each as of its last logout (Snapshot.lua), the playing one live.
-- The tabs are its views (alts.view): Cards, a card per character; List, a
-- line per character; Leveling, the levels' play times (Leveling.lua). The
-- sort menu at the right of the tab row orders Cards and List (alts.sort:
-- last played, most rested, level), as List's Lvl, Rested and Last played
-- headers do; a strip over both counts the characters, the fully rested,
-- those full within two days and the account's gold. A card shows the
-- class, level, last played, the XP bar with rested XP projected to now
-- behind it and a gauge of rested XP out of the most it holds (Well Rested
-- raises it) under it, the guide being followed, and where the character
-- stands (zone, hearth, gold, professions); hovering the rested text tells
-- the rest in full. The sidebar lists the characters; picking one selects it
-- and brings it into view (its card or line; on Leveling it is ticked, the
-- chart pages to its levels and the others fade). Click a card or line to
-- select it; "Forget" drops the selected character's snapshot (never the one
-- playing).
--
-- Registered with UI.RegisterSection; opened by SHOW_ALTS (/polestar alts).

local ADDON, ns = ...
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local Alts = ns.Alts
local Compat = ns.Compat
local L = ns.L
local max, min, floor, ipairs, pairs, format = math.max, math.min, math.floor, ipairs, pairs, string.format

if not (UI and W and W.SHELL and Alts) then return end

local SH = W.SHELL
local STRIP_H = 58 -- the summary strip's tiles
local STRIP_GAP = 8
local LIST_H = 28 -- a List line
local LIST_HEAD_H = 24
-- List's columns after the name, which takes the rest: their widths.
local LCOL = { level = 30, xp = 98, rested = 108, full = 62, gold = 74, seen = 76 }
local SOON = 2 * 86400 -- "full within 2 days"
local FOOT_PAD = 16
local FOOT_H = 28 + FOOT_PAD * 2
local ROW_H = 144
local ROW_GAP = 8
local COL_X = 248 -- where a row's right column (bar and facts) starts
local LABEL_W, LABEL_MAX = 124, 180 -- the facts' label column: at least, at most (labelWidth)
local DOT = "  \194\183  "

local AV = {}
UI.AltsSection = AV

local root, shellRef, scroll, foot, empty, strip, lhead, sortBtn
local rows, lrows = {}, {}
local selected -- the selected character's key
local focused -- the character last picked in the sidebar: Leveling fades the others
local shown = {}

local SORTS = {
	{ key = "seen", label = L["Last played"] },
	{ key = "rested", label = L["Most rested"] },
	{ key = "level", label = L["Level"] },
}
local SORT_LABEL = {}
for _, s in ipairs(SORTS) do SORT_LABEL[s.key] = s.label end

local VIEWS = {
	{ key = "cards", label = L["Cards"] },
	{ key = "list", label = L["List"] },
	{ key = "leveling", label = L["Leveling"] }, -- Leveling.lua's, when it loaded
}

local function sortKey()
	local s = ns.Get("alts.sort")
	return SORT_LABEL[s] and s or "seen"
end

local function viewKey()
	local v = ns.Get("alts.view")
	if v == "leveling" and not UI.AltsLeveling then v = nil end
	return (v == "list" or v == "leveling") and v or "cards"
end

local NONE = {}

-- The professions' names where the client gives none (Compat.GetSkillLineName).
local PROF_NAMES = {
	[171] = L["Alchemy"], [164] = L["Blacksmithing"], [333] = L["Enchanting"], [202] = L["Engineering"],
	[182] = L["Herbalism"], [165] = L["Leatherworking"], [186] = L["Mining"], [393] = L["Skinning"],
	[197] = L["Tailoring"], [185] = L["Cooking"], [356] = L["Fishing"], [129] = L["First Aid"],
}

local function ago(t, now)
	local d = max(0, now - (t or now))
	if d < 60 then return L["just now"] end
	if d < 3600 then return format(L["%d min ago"], floor(d / 60)) end
	if d < 86400 then return format(L["%d h ago"], floor(d / 3600)) end
	local days = floor(d / 86400)
	return days == 1 and L["yesterday"] or format(L["%d days ago"], days)
end

local thousands = ns.Thousands

local function hex(colour, text) return "|c" .. Theme.Hex(colour) .. text .. "|r" end

local function pct(frac) return format(L["%d%%"], floor(frac * 100 + 0.5)) end

-- How long until the rest is full: "35m", "7h", "1d 18h", "4d".
local function restIn(s)
	if s < 3600 then return format(L["%dm"], max(1, floor(s / 60 + 0.5))) end
	if s < 86400 then return format(L["%dh"], floor(s / 3600 + 0.5)) end
	local d = floor(s / 86400)
	local h = floor((s - d * 86400) / 3600 + 0.5)
	if h == 24 then d, h = d + 1, 0 end
	return h > 0 and format(L["%dd %dh"], d, h) or format(L["%dd"], d)
end

-- The rested text on a card: "Rested 124% / 150% · full in 1d 18h", a level
-- being 100%; at the character's own cap "Fully rested · 150% / 150%".
local function restLine(info)
	if not info or info.xp <= 0 then return "" end
	local cap = pct(info.cap)
	if info.full then
		return hex("success", format(L["Fully rested \194\183 %s / %s"], cap, cap)) .. hex("textMuted", L[" \194\183 play it or lose the rest"])
	end
	local s = format(L["Rested %s / %s"], pct(info.frac), cap)
	if info.away then s = s .. L[" \194\183 outside, slower"] end
	if info.fullIn then s = s .. hex("textMuted", format(L[" \194\183 full in %s"], restIn(info.fullIn))) end
	return s
end

-- Hovering the rested text (a card's, a List line's cell): the rest in full.
local function restEnter(self)
	local e, info = self.psEntry, self.psInfo
	if not (e and info) then return end
	local held = info.ranks and info.ranks > 0 and format(L["Well Rested %d/%d"], info.ranks, 5) or L["no Well Rested ranks seen"]
	local gain
	if info.perLevel <= 0 then
		gain = L["none while out of an inn or city"]
	else
		local rate = ns.Decimal(info.perLevel * 100, info.away and 2 or 1)
		gain = format(info.away and L["%s%% per 8 h, outside an inn (a quarter speed)"] or L["%s%% per 8 h, in an inn or city"], rate)
	end
	local full = info.full and L["now: rest is going to waste"] or (info.fullIn and format(L["in %s"], restIn(info.fullIn))) or "\226\128\148"
	local lines = {
		{ left = L["Now"], right = format(L["%s XP \194\183 %s of a level"], thousands(floor(info.xp + 0.5)), pct(info.frac)) },
		{ left = L["Most it holds"], right = pct(info.cap) .. " \194\183 " .. held },
		{ left = L["Gaining"], right = gain },
		{ left = L["Full"], right = full },
	}
	if not self.psCurrent then lines[#lines + 1] = { left = L["At logout"], right = format(L["%s XP"], thousands(e.rested or 0)) } end
	W.Tooltip(self, "ANCHOR_TOP", L["Rested XP"], lines)
end

local function restHit(parent)
	local b = CreateFrame("Button", nil, parent)
	b:SetScript("OnEnter", restEnter)
	b:SetScript("OnLeave", function(self) W.HideTooltip(self) end)
	b:SetScript("OnClick", function(self) AV.Select(self.psKey) end)
	return b
end


local function profLine(profs)
	local list = {}
	for line, rank in pairs(profs or {}) do list[#list + 1] = { line = line, rank = rank } end
	if #list == 0 then return L["None yet"] end
	table.sort(list, function(a, b)
		if a.rank ~= b.rank then return a.rank > b.rank end
		return a.line < b.line
	end)
	local out = {}
	for i, p in ipairs(list) do
		local name = Compat.GetSkillLineName and Compat.GetSkillLineName(p.line) or PROF_NAMES[p.line] or tostring(p.line)
		out[i] = name .. " " .. p.rank
	end
	return table.concat(out, DOT)
end

local function attuneLine(att)
	if type(att) ~= "table" or not att.total or att.total <= 0 then return "\226\128\148" end
	return format(L["%d of %d done"], att.done or 0, att.total)
end

local function guideLine(e)
	local t = e.tabs and (e.tabs[e.active or 1] or e.tabs[1])
	if not (t and t.title) then return "" end
	if t.complete then return t.title .. DOT .. L["complete"] end
	return t.title .. DOT .. format(L["step %d of %d"], t.step or 1, t.count or 1)
end

local function rowWidth()
	local full = shellRef and (shellRef:GetWidth() - (shellRef.psRail or 0) - (shellRef.psSidebar or SH.sidebar) - 2) or 0
	if full <= 0 then full = 654 end
	return full - SH.pad * 2
end

-- The facts' label column: as wide as its widest label in the client's
-- language and 12 more ("Камень возвращения", the client's own name for the
-- Hearthstone, wants more than 124), within LABEL_W and LABEL_MAX; a label
-- longer than that is cut on its line. Measured once.
local labelW
local function labelWidth(r)
	if labelW then return labelW end
	local probe = W.Text(r, "small", "textMuted")
	local widest = 0
	for _, s in ipairs({ L["Zone"], L["Hearthstone"], L["Gold"], L["Attunements"], L["Professions"] }) do widest = max(widest, W.TextWidth(probe, s)) end
	probe:Hide()
	labelW = min(LABEL_MAX, max(LABEL_W, floor(widest + 0.5) + 12))
	return labelW
end

local function fact(r, i, label)
	local lw = labelWidth(r)
	local l = W.Text(r, "small", "textMuted")
	l:SetPoint("TOPLEFT", r, "TOPLEFT", COL_X, -(52 + (i - 1) * 15))
	l:SetWidth(lw - 8)
	l:SetWordWrap(false)
	l:SetText(label)
	local v = W.Text(r, "small", "text")
	v:SetPoint("TOPLEFT", r, "TOPLEFT", COL_X + lw, -(52 + (i - 1) * 15))
	return v
end

local function row(i)
	local r = rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, scroll.Child)
	r:SetHeight(ROW_H)
	W.Fill(r, "panel")
	W.Hover(r)
	r.Selected = r:CreateTexture(nil, "BACKGROUND", nil, 1)
	r.Selected:SetTexture(Theme.Media("white"))
	r.Selected:SetAllPoints(r)
	W.Painter(r.Selected, function(t) t:SetVertexColor(Theme.Wash("selected")) end)
	r.Bar = r:CreateTexture(nil, "ARTWORK")
	r.Bar:SetTexture(Theme.Media("white"))
	r.Bar:SetWidth(2)
	r.Bar:SetPoint("TOPLEFT", r, "TOPLEFT", 0, 0)
	r.Bar:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 0, 0)
	W.Color(r.Bar, "accent")
	r.Name = W.Text(r, "body", "text")
	r.Name:SetPoint("TOPLEFT", r, "TOPLEFT", 14, -14)
	r.Name:SetWordWrap(false)
	-- The name row's chips a quarter smaller: Playing and Fully rested after a
	-- long name stay clear of the XP bar at COL_X.
	r.Chip = W.Chip(r, 0.75)
	r.Chip:SetPoint("LEFT", r.Name, "RIGHT", 6, 0)
	r.Class = W.Text(r, "small", "textDim")
	r.Class:SetPoint("TOPLEFT", r, "TOPLEFT", 14, -36)
	r.Last = W.Text(r, "small", "textMuted")
	r.Last:SetPoint("TOPLEFT", r, "TOPLEFT", 14, -54)
	r.Guide = W.Text(r, "small", "textDim")
	r.Guide:SetPoint("TOPLEFT", r, "TOPLEFT", 14, -82)
	r.Guide:SetWidth(COL_X - 14 - 12)
	-- "Darkshore (16-21) · Schritt 16 von 43": a second line before a cut.
	r.Guide:SetWordWrap(true)
	r.Guide:SetMaxLines(2)
	r.XP = W.ProgressLine(r, 8)
	r.XP:SetPoint("TOPLEFT", r, "TOPLEFT", COL_X, -16)
	r.Rested = r.XP:CreateTexture(nil, "BORDER")
	r.Rested:SetTexture(Theme.Media("white"))
	r.Rested:SetPoint("TOPLEFT", r.XP, "TOPLEFT", 0, 0)
	r.Rested:SetPoint("BOTTOMLEFT", r.XP, "BOTTOMLEFT", 0, 0)
	r.Rested:SetWidth(0.01)
	W.Color(r.Rested, "accent", 0.4)
	-- The rested gauge under the bar: rested XP out of the most the character
	-- holds, a tick at one level and at 1.5 where Well Rested raises the cap past them.
	r.Gauge = W.ProgressLine(r, 3)
	r.Gauge:SetPoint("TOPLEFT", r.XP, "BOTTOMLEFT", 0, -3)
	r.Ticks = {}
	for k = 1, 2 do
		local t = W.Tex(r.Gauge, "OVERLAY", "white", "textMuted")
		t:SetSize(1, 7)
		r.Ticks[k] = t
	end
	r.FullChip = W.Chip(r, 0.75)
	r.Pct = W.Text(r, "small", "text")
	r.Pct:SetPoint("TOPLEFT", r, "TOPLEFT", COL_X, -33)
	r.RestedText = W.Text(r, "small", "textDim")
	r.RestedText:SetJustifyH("RIGHT")
	r.RestedText:SetPoint("TOPRIGHT", r, "TOPRIGHT", -14, -33)
	r.RestHit = restHit(r)
	r.RestHit:SetPoint("TOPLEFT", r.RestedText, "TOPLEFT", 0, 2)
	r.RestHit:SetPoint("BOTTOMRIGHT", r.RestedText, "BOTTOMRIGHT", 0, -2)
	r.Zone = fact(r, 1, L["Zone"])
	r.Hearth = fact(r, 2, L["Hearthstone"])
	r.Gold = fact(r, 3, L["Gold"])
	r.Attunes = fact(r, 4, L["Attunements"])
	r.Profs = fact(r, 5, L["Professions"])
	r.Profs:SetWordWrap(true) -- a long list takes a second line
	r.Profs:SetJustifyV("TOP")
	r:SetScript("OnClick", ns.Hook("click View r", function(self) AV.Select(self.psKey) end))
	rows[i] = r
	return r
end

-- The hover target over a rested text: what restEnter reads.
local function armRestHit(b, e, info, current)
	b.psKey, b.psEntry, b.psInfo, b.psCurrent = e.key, e, info, current
	b:SetShown(info ~= nil and info.xp > 0)
end

local function paint(r, e, now, width, current)
	local cr, cg, cb
	if e.class then cr, cg, cb = Theme.ClassColor(e.class) end -- nil would give the player's colour
	r.psKey = e.key
	r:SetWidth(width)
	local on = selected == e.key
	r.Selected:SetShown(on)
	r.Bar:SetShown(on)
	r.Name:SetWidth(0) -- measured whole: the last paint's cut would cap it
	r.Name:SetText(e.name or "?")
	if cr then
		W.Uncolor(r.Name)
		r.Name:SetTextColor(cr, cg, cb, 1)
	else
		W.Color(r.Name, "text")
	end
	local chipsW = current and W.SetChip(r.Chip, L["Playing"]) + 6 or 0
	if not current then r.Chip:Hide() end
	local info = Alts.RestInfo(e, now, current)
	r.FullChip:ClearAllPoints()
	r.FullChip:SetPoint("LEFT", current and r.Chip or r.Name, "RIGHT", 6, 0)
	if info and info.full then
		chipsW = chipsW + W.SetChip(r.FullChip, L["Fully rested"], "success") + 6
	else
		r.FullChip:Hide()
	end
	-- Cut with "…" to the room the chips leave before the bar, as List's names.
	r.Name:SetWidth(max(1, min(220, floor(r.Name:GetStringWidth() + 2), COL_X - 14 - 12 - chipsW)))
	local classText = UI.ClassName and UI.ClassName(e.class) or tostring(e.class or "")
	local raceText = UI.RaceName and UI.RaceName(e.race) or tostring(e.race or "")
	r.Class:SetText(format(L["Level %d %s %s"], e.level or 1, raceText, classText))
	r.Last:SetText(current and L["Playing now"] or format(L["Last played %s"], ago(e.seen, now)))
	r.Guide:SetText(guideLine(e))

	local barW = width - COL_X - 14
	r.XP:SetWidth(barW)
	local frac = (e.xpMax and e.xpMax > 0) and min(1, (e.xp or 0) / e.xpMax) or 0
	local rested = info and info.xp
	local restedFrac = rested and min(1, ((e.xp or 0) + rested) / e.xpMax) or 0
	W.SetProgress(r.XP, frac, barW)
	r.Rested:SetWidth(max(0.01, barW * restedFrac))
	r.Rested:SetShown(restedFrac > frac)
	r.Gauge:SetWidth(barW)
	r.Gauge:SetShown(rested ~= nil and rested > 0)
	if rested and rested > 0 then
		W.SetProgress(r.Gauge, info.frac / info.cap, barW)
		if info.full then W.Color(r.Gauge.Fill, "success") else W.Color(r.Gauge.Fill, "accent", 0.4) end
		local marks = { 1, 1.5 }
		for k, t in ipairs(r.Ticks) do
			local at = marks[k]
			t:ClearAllPoints()
			t:SetPoint("CENTER", r.Gauge, "LEFT", floor(barW * at / info.cap + 0.5), 0)
			t:SetShown(at < info.cap - 1e-6)
		end
	end
	local level = e.level or 1
	if level >= Alts.MaxLevel() then
		r.Pct:SetText(L["Max level"])
	elseif e.xpMax and e.xpMax > 0 then
		r.Pct:SetText(format(L["%d%% to %d"], floor(frac * 100), level + 1))
	else
		r.Pct:SetText("")
	end
	local rt = restLine(info)
	r.RestedText:SetWidth(0)
	r.RestedText:SetText(rt)
	-- One line, cut before it runs into "43% to 42".
	local room = barW - floor(r.Pct:GetStringWidth() + 0.5) - 12
	r.RestedText:SetWidth(max(1, min(room, floor(r.RestedText:GetStringWidth() + 1.5))))
	armRestHit(r.RestHit, e, info, current)

	local valueW = barW - labelWidth(r)
	r.Zone:SetText(e.zone or "")
	r.Hearth:SetText(e.bind or "")
	r.Gold:SetText(ns.MoneyText(e.money))
	r.Attunes:SetText(attuneLine(e.attunes))
	r.Profs:SetText(profLine(e.profs))
	for _, fs in ipairs({ r.Zone, r.Hearth, r.Gold, r.Attunes, r.Profs }) do fs:SetWidth(valueW) end
	r:Show()
	return rt
end

-- A List line: the name (and Playing), level, XP, rested / cap, full in,
-- gold, last played; columns at listCols' x.
local function listCols(width)
	local x = { name = 8 }
	x.level = max(112, width - (LCOL.level + LCOL.xp + LCOL.rested + LCOL.full + LCOL.gold + LCOL.seen))
	x.xp = x.level + LCOL.level
	x.rested = x.xp + LCOL.xp
	x.full = x.rested + LCOL.rested
	x.gold = x.full + LCOL.full
	x.seen = x.gold + LCOL.gold
	return x
end

local function lrow(i)
	local r = lrows[i]
	if r then return r end
	r = CreateFrame("Button", nil, scroll.Child)
	r:SetHeight(LIST_H)
	W.Hover(r)
	r.Selected = r:CreateTexture(nil, "BACKGROUND", nil, 1)
	r.Selected:SetTexture(Theme.Media("white"))
	r.Selected:SetAllPoints(r)
	W.Painter(r.Selected, function(t) t:SetVertexColor(Theme.Wash("selected")) end)
	r.Bar = W.Tex(r, "ARTWORK", "white", "accent")
	r.Bar:SetWidth(2)
	r.Bar:SetPoint("TOPLEFT", r, "TOPLEFT", 0, 0)
	r.Bar:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 0, 0)
	r.Rule = W.Divider(r, false, 0.5)
	r.Rule:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 0, 0)
	r.Rule:SetPoint("BOTTOMRIGHT", r, "BOTTOMRIGHT", 0, 0)
	r.Name = W.Text(r, "number", "text")
	r.Name:SetWordWrap(false)
	r.Chip = W.Chip(r)
	r.Chip:SetPoint("LEFT", r.Name, "RIGHT", 6, 0)
	r.Level = W.Text(r, "small", "text")
	r.XP = W.ProgressLine(r, 6)
	r.Rested = r.XP:CreateTexture(nil, "BORDER")
	r.Rested:SetTexture(Theme.Media("white"))
	r.Rested:SetPoint("TOPLEFT", r.XP, "TOPLEFT", 0, 0)
	r.Rested:SetPoint("BOTTOMLEFT", r.XP, "BOTTOMLEFT", 0, 0)
	W.Color(r.Rested, "accent", 0.4)
	r.Pct = W.Text(r, "small", "text")
	r.Pct:SetPoint("LEFT", r.XP, "RIGHT", 6, 0)
	r.Rest = W.Text(r, "small", "text")
	r.Rest:SetWordWrap(false)
	r.RestHit = restHit(r)
	r.RestHit:SetPoint("TOPLEFT", r.Rest, "TOPLEFT", 0, 4)
	r.RestHit:SetPoint("BOTTOMRIGHT", r.Rest, "BOTTOMRIGHT", 0, -4)
	r.Full = W.Text(r, "small", "text")
	r.Gold = W.Text(r, "small", "text")
	r.Gold:SetWordWrap(false)
	r.Seen = W.Text(r, "small", "textMuted")
	r.Seen:SetWordWrap(false)
	r:SetScript("OnClick", function(self) AV.Select(self.psKey) end)
	lrows[i] = r
	return r
end

local function at(fs, r, x, w)
	fs:ClearAllPoints()
	fs:SetPoint("LEFT", r, "LEFT", x, 0)
	if w then fs:SetWidth(w) end
end

local function paintLine(r, e, now, width, current, x)
	r.psKey = e.key
	r:SetWidth(width)
	local on = selected == e.key
	r.Selected:SetShown(on)
	r.Bar:SetShown(on)
	local cr, cg, cb
	if e.class then cr, cg, cb = Theme.ClassColor(e.class) end
	r.Name:SetText(e.name or "?")
	if cr then
		W.Uncolor(r.Name)
		r.Name:SetTextColor(cr, cg, cb, 1)
	else
		W.Color(r.Name, "text")
	end
	local chipW = current and (W.SetChip(r.Chip, L["Playing"]) or 0) + 6 or 0
	if not current then r.Chip:Hide() end
	at(r.Name, r, x.name, max(1, min(floor(r.Name:GetStringWidth() + 2), x.level - x.name - 8 - chipW)))
	at(r.Level, r, x.level)
	r.Level:SetText(tostring(e.level or 1))
	local info = Alts.RestInfo(e, now, current)
	local maxed = (e.level or 1) >= Alts.MaxLevel()
	local frac = (e.xpMax and e.xpMax > 0) and min(1, (e.xp or 0) / e.xpMax) or 0
	r.XP:ClearAllPoints()
	r.XP:SetPoint("LEFT", r, "LEFT", x.xp, 0)
	r.XP:SetWidth(60)
	r.XP:SetShown(not maxed and e.xpMax ~= nil)
	W.SetProgress(r.XP, frac, 60)
	local rFrac = info and min(1, ((e.xp or 0) + info.xp) / e.xpMax) or 0
	r.Rested:SetWidth(max(0.01, 60 * rFrac))
	r.Rested:SetShown(rFrac > frac)
	if maxed then
		r.Pct:ClearAllPoints()
		r.Pct:SetPoint("LEFT", r, "LEFT", x.xp, 0)
		r.Pct:SetText(hex("textMuted", L["max"]))
	else
		r.Pct:ClearAllPoints()
		r.Pct:SetPoint("LEFT", r.XP, "RIGHT", 6, 0)
		r.Pct:SetText(e.xpMax and format(L["%d%%"], floor(frac * 100)) or "")
	end
	local rest, full = hex("textMuted", "\226\128\148"), ""
	if info and info.full then
		rest = hex("success", pct(info.cap) .. " / " .. pct(info.cap))
		full = hex("success", L["full"])
	elseif info then
		rest = pct(info.frac) .. " / " .. pct(info.cap) .. (info.away and hex("textMuted", " " .. L["outside"]) or "")
		full = info.fullIn and restIn(info.fullIn) or ""
	end
	r.Rest:SetWidth(0)
	r.Rest:SetText(rest)
	at(r.Rest, r, x.rested, max(1, min(LCOL.rested - 6, floor(r.Rest:GetStringWidth() + 1.5))))
	armRestHit(r.RestHit, e, info, current)
	at(r.Full, r, x.full)
	r.Full:SetText(full)
	at(r.Gold, r, x.gold, LCOL.gold - 6)
	r.Gold:SetText(ns.MoneyText(e.money))
	at(r.Seen, r, x.seen, max(1, width - x.seen - 4))
	r.Seen:SetText(current and L["now"] or ago(e.seen, now))
	r:Show()
	return rest
end

-- List's header: the columns' names; Lvl, Rested and Last played sort (the
-- sort menu's orders), the one in use marked.
local HEADS = {
	{ col = "name", label = L["Character"] },
	{ col = "level", label = L["Lvl"], sort = "level" },
	{ col = "xp", label = L["XP"] },
	{ col = "rested", label = L["Rested"], sort = "rested" },
	{ col = "full", label = L["Full in"] },
	{ col = "gold", label = L["Gold"] },
	{ col = "seen", label = L["Last played"], sort = "seen" },
}

local function buildHead()
	lhead = CreateFrame("Frame", nil, scroll.Child)
	lhead:SetHeight(LIST_HEAD_H)
	lhead.Rule = W.Divider(lhead)
	lhead.Rule:SetPoint("BOTTOMLEFT", lhead, "BOTTOMLEFT", 0, 0)
	lhead.Rule:SetPoint("BOTTOMRIGHT", lhead, "BOTTOMRIGHT", 0, 0)
	lhead.cells = {}
	for i, h in ipairs(HEADS) do
		local c = CreateFrame("Button", nil, lhead)
		c:SetHeight(LIST_HEAD_H)
		c.Label = W.Text(c, "small", "textMuted")
		c.Label:SetPoint("LEFT", c, "LEFT", 0, 0)
		c.Label:SetText(h.label)
		if h.sort then
			c.Chevron = W.Tex(c, "ARTWORK", "chevron-down", "accent")
			c.Chevron:SetSize(8, 8)
			c.Chevron:SetPoint("LEFT", c.Label, "RIGHT", 3, 0)
			c.psSort = h.sort
			c:SetScript("OnClick", function(self) AV.SetSort(self.psSort) end)
			c:SetScript("OnEnter", function(self) if self.psSort ~= sortKey() then W.Color(self.Label, "text") end end)
			c:SetScript("OnLeave", function(self) if self.psSort ~= sortKey() then W.Color(self.Label, "textMuted") end end)
		else
			c:EnableMouse(false)
		end
		lhead.cells[i] = c
	end
end

local function paintHead(width, x, y)
	lhead:ClearAllPoints()
	lhead:SetPoint("TOPLEFT", scroll.Child, "TOPLEFT", SH.pad, -y)
	lhead:SetWidth(width)
	local s = sortKey()
	for i, h in ipairs(HEADS) do
		local c = lhead.cells[i]
		c:ClearAllPoints()
		c:SetPoint("LEFT", lhead, "LEFT", x[h.col], 0)
		c:SetWidth(floor(c.Label:GetStringWidth() + (h.sort and 14 or 0) + 0.5))
		local on = h.sort ~= nil and h.sort == s
		W.Color(c.Label, on and "text" or "textMuted")
		if h.sort then c.Chevron:SetShown(on) end
	end
	lhead:Show()
	return y + LIST_HEAD_H
end

-- The summary strip over Cards and List: the characters, how many are fully
-- rested (their rest going to waste), how many fill within two days, and the
-- gold on the account.
local function buildStrip()
	strip = CreateFrame("Frame", nil, scroll.Child)
	strip:SetHeight(STRIP_H)
	strip.tiles = {}
	for i = 1, 4 do
		local t = CreateFrame("Frame", nil, strip)
		t:SetHeight(STRIP_H)
		W.Fill(t, "panel")
		t.Num = W.Text(t, "display", i == 2 and "success" or "text")
		t.Num:SetPoint("TOPLEFT", t, "TOPLEFT", 10, -7)
		t.Cap = W.Text(t, "small", "textMuted")
		t.Cap:SetPoint("TOPLEFT", t, "TOPLEFT", 10, -30)
		t.Cap:SetWordWrap(true)
		t.Cap:SetMaxLines(2)
		t.Cap:SetJustifyV("TOP")
		strip.tiles[i] = t
	end
end

local function paintStrip(list, now, width, y, me)
	local full, soon, money = 0, 0, 0
	for _, e in ipairs(list) do
		local info = Alts.RestInfo(e, now, e.key == me)
		if info and info.full then
			full = full + 1
		elseif info and info.fullIn and info.fullIn <= SOON then
			soon = soon + 1
		end
		money = money + (tonumber(e.money) or 0)
	end
	if money >= 10000 then money = floor(money / 10000) * 10000 end -- the gold alone
	local values = {
		{ tostring(#list), #list == 1 and L["character"] or L["characters"] },
		{ tostring(full), L["fully rested: rest going to waste"] },
		{ tostring(soon), L["full within 2 days"] },
		{ ns.MoneyText(money), L["gold on the account"] },
	}
	local tw = (width - STRIP_GAP * 3) / 4
	strip:ClearAllPoints()
	strip:SetPoint("TOPLEFT", scroll.Child, "TOPLEFT", SH.pad, -y)
	strip:SetWidth(width)
	for i, t in ipairs(strip.tiles) do
		t:ClearAllPoints()
		t:SetPoint("TOPLEFT", strip, "TOPLEFT", floor((i - 1) * (tw + STRIP_GAP) + 0.5), 0)
		t:SetWidth(floor(tw))
		t.Num:SetText(values[i][1])
		t.Cap:SetWidth(floor(tw) - 20)
		t.Cap:SetText(values[i][2])
	end
	strip:Show()
	shown.strip = { values[1][1], values[2][1], values[3][1], values[4][1] }
	return y + STRIP_H + STRIP_GAP
end

function AV.Build(parent, shell)
	if root then return root end
	shellRef = shell
	root = CreateFrame("Frame", nil, parent)
	root:SetAllPoints(parent)

	foot = CreateFrame("Frame", nil, root)
	foot:SetPoint("BOTTOMLEFT", root, "BOTTOMLEFT", 0, 0)
	foot:SetPoint("BOTTOMRIGHT", root, "BOTTOMRIGHT", 0, 0)
	foot:SetHeight(FOOT_H)
	foot.Rule = W.Divider(foot)
	foot.Rule:SetPoint("TOPLEFT", foot, "TOPLEFT", 0, 0)
	foot.Rule:SetPoint("TOPRIGHT", foot, "TOPRIGHT", 0, 0)
	local xpSwatch = W.Tex(foot, "ARTWORK", "white", "accent")
	xpSwatch:SetSize(12, 8)
	xpSwatch:SetPoint("LEFT", foot, "LEFT", SH.pad, 0)
	local xpText = W.Text(foot, "small", "textDim")
	xpText:SetPoint("LEFT", xpSwatch, "RIGHT", 6, 0)
	xpText:SetText(L["Experience"])
	local restSwatch = W.Tex(foot, "ARTWORK", "white", "accent")
	W.Color(restSwatch, "accent", 0.4)
	restSwatch:SetSize(12, 8)
	restSwatch:SetPoint("LEFT", xpText, "RIGHT", 16, 0)
	local restText = W.Text(foot, "small", "textDim")
	restText:SetPoint("LEFT", restSwatch, "RIGHT", 6, 0)
	restText:SetText(L["Rested, projected to now"])
	foot.Legend = { xpSwatch, xpText, restSwatch, restText } -- the rows' XP bar: not on the Leveling view
	foot.Forget = W.Button(foot, L["Forget"], nil, { height = 28 })
	foot.Forget.psSetText = W.SetButtonText
	W.Confirm(foot.Forget, L["Forget"], function() AV.Forget() end)
	foot.Forget:SetPoint("RIGHT", foot, "RIGHT", -SH.pad, 0)

	scroll = W.Scroll(root)
	scroll:SetPoint("TOPLEFT", root, "TOPLEFT", 0, 0)
	scroll:SetPoint("BOTTOMRIGHT", foot, "TOPRIGHT", 0, 0)
	empty = W.Text(scroll.Child, "note", "textMuted")
	empty:SetPoint("TOPLEFT", scroll.Child, "TOPLEFT", SH.pad, -8)
	empty:SetText(L["No characters yet."])
	root.Note = W.Text(scroll.Child, "note", "textDim")
	root.Note:SetWordWrap(true)
	root.Note:SetJustifyV("TOP")
	root.Note:SetPoint("TOPLEFT", scroll.Child, "TOPLEFT", SH.pad, -12)
	root.Apart = W.Text(scroll.Child, "note", "textDim")
	root.Apart:SetWordWrap(true)
	root.Apart:SetJustifyV("TOP")
	buildStrip()
	buildHead()

	-- The sort menu, at the right of the tab row (the views' tabs): Cards'
	-- and List's order. Leveling has its own. The section's own frame, over
	-- the hub's tab row, so it leaves with the section.
	sortBtn = CreateFrame("Button", nil, root)
	sortBtn:SetHeight(24)
	W.Hover(sortBtn)
	sortBtn.Label = W.Text(sortBtn, "small", "textMuted")
	sortBtn.Label:SetPoint("LEFT", sortBtn, "LEFT", 8, 0)
	sortBtn.Chevron = W.Tex(sortBtn, "ARTWORK", "chevron-down", "textMuted")
	sortBtn.Chevron:SetSize(8, 8)
	sortBtn.Chevron:SetPoint("LEFT", sortBtn.Label, "RIGHT", 5, 0)
	sortBtn:SetPoint("RIGHT", shell.TabRow, "RIGHT", -(SH.pad - 12), 0)
	sortBtn:SetScript("OnClick", function(self)
		if W.MenuShown(self) then return W.HideMenu() end
		local s, items = sortKey(), {}
		for i, o in ipairs(SORTS) do
			local key = o.key
			items[i] = { text = o.label, checked = key == s, onClick = function() AV.SetSort(key) end }
		end
		W.ShowMenu(self, items, { point = "TOPRIGHT", relPoint = "BOTTOMRIGHT", x = 0, y = -2, current = true })
	end)
	sortBtn:Hide()
	return root
end

-- The saved characters, the playing one brought up to now first (so the page
-- never lacks it before the login write, or mixes old XP with live rested).
-- With the module off nothing is written: what was saved is listed as it is.
local function entries()
	local on = Alts.Enabled()
	if on then Alts.Write(true, false, true) end
	return Alts.List(sortKey()), on
end

-- Below the list: what moving to the realm-less keys left apart, never merged
-- unasked (Alts.Unclaimed, Rares.UnclaimedRealms), or nil.
local function apartText(me)
	local lines = {}
	local old = Alts.Unclaimed()
	if #old > 0 then
		local name = old[1].name or me or "?"
		if #old == 1 then
			lines[#lines + 1] = format(L["Another character named %s was saved before Forever's client stopped giving addons the realm name. Polestar can't tell whether it is this one, so it stays listed as it was; forget it if it is."], name)
		else
			lines[#lines + 1] = format(L["%d characters named %s were saved on different realms before Forever's client stopped giving addons the realm name. Polestar can't tell which one you are playing, so they stay listed as they were and this character has a new entry; forget the old one that was this character."], #old, name)
		end
	end
	local R = ns.Rares
	local realms = R and R.UnclaimedRealms and R.UnclaimedRealms() or 0
	if realms > 0 then
		lines[#lines + 1] = format(L["Rares met on %d realms are kept apart: Forever's client no longer gives addons the realm name, so Polestar can't tell which of them this is. Rares lists what you meet from now on."], realms)
	end
	return #lines > 0 and table.concat(lines, "\n\n") or nil
end

-- "1 character on <realm>", or without the realm while the client does not
-- give it (Compat.RealmName); the realms counted are the entries' saved ones.
local function subtitle(list, on, me)
	local realm = Compat.RealmName()
	local n = #list
	local realms, nRealms = {}, 0
	for _, e in ipairs(list) do
		local r = e.realm
		if type(r) == "string" and r ~= "" and not realms[r] then
			realms[r] = true
			nRealms = nRealms + 1
		end
	end
	local sub
	if not on then
		sub = L["Turned off: showing what was saved"]
	elseif nRealms > 1 then
		sub = format(L["%d characters on %d realms \194\183 each as of their last logout"], n, nRealms)
	elseif not realm then
		if n == 1 and list[1].key == me then
			sub = L["1 character"]
		elseif n == 1 then
			sub = L["1 character \194\183 each as of their last logout"]
		else
			sub = format(L["%d characters \194\183 each as of their last logout"], n)
		end
	elseif n == 1 and list[1].key == me then
		sub = format(L["1 character on %s"], realm)
	elseif n == 1 then
		sub = format(L["1 character on %s \194\183 each as of their last logout"], realm)
	else
		sub = format(L["%d characters on %s \194\183 each as of their last logout"], n, realm)
	end
	local Maps = ns.Maps
	if on and Maps and Maps.GetInstanceStatus and ns.Get("maps.instances") then
		local st = Maps.GetInstanceStatus()
		shown.instances = { st.inHour, st.perHour }
		-- Its own line: beside the count it wraps mid-figure in a narrow window.
		sub = sub .. "\n" .. format(L["Instances this hour: %d/%d"], st.inHour or 0, st.perHour or 0)
	end
	return sub
end

function AV.Render()
	if not root then return end
	for k in pairs(shown) do shown[k] = nil end
	local sort, view = sortKey(), viewKey()
	local list, on = entries()
	local now = Compat.Now()
	local width = rowWidth()
	local me = Alts.Key()
	if not selected then selected = me end
	local LV = UI.AltsLeveling
	local leveling = view == "leveling"

	local sub = subtitle(list, on, me)
	if shellRef then
		W.ShellTitle(shellRef, L["Characters"], sub)
		local tabs = {}
		for _, t in ipairs(VIEWS) do
			if t.key ~= "leveling" or LV then tabs[#tabs + 1] = { key = t.key, label = t.label } end
		end
		W.ShellTabs(shellRef, tabs, view, AV.SetView)
		sortBtn.Label:SetText(format(L["Sort: %s"], hex("text", SORT_LABEL[sort])))
		sortBtn:SetWidth(floor(sortBtn.Label:GetStringWidth() + 29.5))
		sortBtn:SetFrameLevel(shellRef.TabRow:GetFrameLevel() + 10)
		sortBtn:SetShown(not leveling)
	end
	shown.subtitle = sub
	shown.view, shown.sort = view, sort

	local y = 8
	if on then
		root.Note:Hide()
	else
		root.Note:SetWidth(width)
		root.Note:SetText(L["Characters is turned off. Turn it on under Settings > Discovery > Lookup."])
		root.Note:Show()
		y = 12 + floor(root.Note:GetStringHeight() + 0.5) + 12
	end
	if not leveling and #list > 0 then y = paintStrip(list, now, width, y, me) else strip:Hide() end
	shown.keys, shown.rested, shown.tops, shown.attunes = {}, {}, {}, {}
	local cards = view == "cards" and list or NONE
	for i, e in ipairs(cards) do
		local r = row(i)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", scroll.Child, "TOPLEFT", SH.pad, -y)
		shown.rested[i] = paint(r, e, now, width, e.key == me)
		shown.keys[i] = e.key
		shown.tops[i] = y
		shown.attunes[i] = r.Attunes:GetText()
		y = y + ROW_H + ROW_GAP
	end
	for i = #cards + 1, #rows do rows[i]:Hide() end
	local lines = view == "list" and list or NONE
	if #lines > 0 then
		local x = listCols(width)
		y = paintHead(width, x, y)
		for i, e in ipairs(lines) do
			local r = lrow(i)
			r:ClearAllPoints()
			r:SetPoint("TOPLEFT", scroll.Child, "TOPLEFT", SH.pad, -y)
			shown.rested[i] = paintLine(r, e, now, width, e.key == me, x)
			shown.keys[i] = e.key
			shown.tops[i] = y
			y = y + LIST_H
		end
		y = y + 8
	else
		lhead:Hide()
	end
	for i = #lines + 1, #lrows do lrows[i]:Hide() end
	for _, t in ipairs(foot.Legend) do t:SetShown(not leveling) end
	empty:SetText(L["No characters yet."])
	empty:ClearAllPoints()
	empty:SetPoint("TOPLEFT", scroll.Child, "TOPLEFT", SH.pad, -y)
	empty:SetShown(#list == 0)
	if leveling and #list > 0 then
		y = LV.Render(scroll.Child, width, Alts.List("seen"), y, focused)
	elseif LV then
		LV.Hide()
	end
	local apart = on and apartText(Alts.Key()) or nil
	root.Apart:ClearAllPoints()
	if apart then
		root.Apart:SetPoint("TOPLEFT", scroll.Child, "TOPLEFT", SH.pad, -y)
		root.Apart:SetWidth(width)
		root.Apart:SetText(apart)
		y = y + floor(root.Apart:GetStringHeight() + 0.5) + 8
	end
	root.Apart:SetShown(apart ~= nil)
	shown.apart = apart
	shown.off = not on
	scroll.Child:SetWidth(width + SH.pad * 2)
	W.SetScrollContent(scroll, y + 8)

	local sel
	for _, e in ipairs(list) do if e.key == selected then sel = e end end
	if not sel then selected = me end
	local canForget = sel ~= nil and sel.key ~= me
	foot.Forget:SetEnabled(canForget)
	-- A second click within 3 seconds forgets (W.Confirm); a new selection disarms it.
	local text = canForget and format(L["Forget %s"], sel.name or "") or L["Forget"]
	if foot.Forget.psFor ~= selected then foot.Forget.psArmed, foot.Forget.psFor = nil, selected end
	foot.Forget.psConfirmText = text
	if not foot.Forget.psArmed then W.SetButtonText(foot.Forget, text) end
	shown.selected = selected
	shown.focused = focused
	shown.rows = #list
end

-- The sidebar: one entry per character, in the class's colour, level at the
-- right; the selected one marked.
function AV.Nav()
	local list = Alts.List(sortKey()) -- Render has just written the playing character
	local out = {}
	for i, e in ipairs(list) do
		local r, g, b
		if e.class then r, g, b = Theme.ClassColor(e.class) end -- nil would give the player's colour
		local name = e.name or "?"
		if r then name = format("|cff%02x%02x%02x%s|r", floor(r * 255 + 0.5), floor(g * 255 + 0.5), floor(b * 255 + 0.5), name) end
		out[i] = { key = e.key, label = name, count = e.level }
	end
	return out, selected or Alts.Key()
end

local function repaint()
	local P = UI.Picker
	if root and root:IsVisible() and P and P.Render then P.Render() else AV.Render() end
end
AV.Repaint = repaint

function AV.Select(key)
	selected = key
	repaint()
end

-- A sidebar pick: select it and bring it into view: its card or line; on
-- Leveling ticked (Leveling.lua's Focus), the chart paged to its levels and
-- the others faded.
function AV.OnNav(key)
	focused = key
	local leveling = viewKey() == "leveling"
	local LV = UI.AltsLeveling
	if leveling and LV and LV.Focus then LV.Focus(key) end
	AV.Select(key)
	if not scroll then return end
	if leveling then return W.ScrollTo(scroll, 0) end
	for i, k in ipairs(shown.keys or {}) do
		if k == key then W.ScrollTo(scroll, max(0, shown.tops[i] - 8)) end
	end
end

function AV.SetSort(key)
	ns.Set("alts.sort", key)
	repaint()
end

function AV.SetView(key)
	ns.Set("alts.view", key)
	repaint()
	if scroll then W.ScrollTo(scroll, 0) end
end

function AV.Forget()
	if selected and Alts.Forget(selected) then
		if focused == selected then focused = nil end
		selected = nil
		repaint()
	end
end

function AV.Shown() return shown end
AV.rows = rows
AV.lines = lrows
AV.listHead = function() return lhead end
AV.sortButton = function() return sortBtn end
AV.forgetButton = function() return foot and foot.Forget end

function AV.Show()
	local P = UI.Picker
	if UI.ShowPicker then UI.ShowPicker() end
	if P and P.ShowSection then P.ShowSection("Characters") end
	AV.Render()
end

ns.On("SHOW_ALTS", AV.Show)
ns.On("ALTS_UPDATED", function() if root and root:IsVisible() then repaint() end end)

if UI.RegisterSection then
	UI.RegisterSection({
		key = "Characters", label = L["Characters"], icon = "house", order = 60,
		build = AV.Build, render = AV.Render,
		nav = AV.Nav, onNav = AV.OnNav,
	})
end
