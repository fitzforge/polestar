-- End Game in the guide menu. Only the chosen weekly activities go in the
-- guide tab. The menu also keeps skipped activities available to restore,
-- and opens the existing one-time key and reputation guides in their own tabs.
local _, ns = ...
local UI, W, Theme, L = ns.UI, ns.Widgets, ns.Theme, ns.L
local SH, ZA = W.SHELL, UI.ZoneArt
local floor, max, min, format = math.floor, math.max, math.min, string.format
local KEY, DOT = "EndGame", "  \194\183  "
local EG = { rows = {}, switches = {} }
UI.EndGame = EG

local root, hub, list, pane, selected
local page, choice, headings = "week", {}, {}
local spec, drawing, note
local titles = { week = L["This week"], fresh = L["Fresh 60"], rep = L["Reputations"] }
local groups = { dungeons = L["Weekly dungeon"], raids = L["Raid lockouts"], reals = L["Currency"], pvp = L["PvP"] }
local pictures = { pix = 134939, barrow = 136232, onyxia = 134227, hyjal = 135763, reals = 133738 }
local sizes = { barrow = 10, onyxia = 40, hyjal = 20 }
local raids = { "barrow", "onyxia", "hyjal" }

-- Use the same game icons in the picker and in the Weekly tab. Buttons
-- are reused when the list changes, including across pages in the picker.
function EG.PaintIcon(t, row, glyph, tone)
	local picture = row and (row.iconFileID or pictures[row.key])
	if picture then
		W.Uncolor(t)
		t:SetVertexColor(1, 1, 1, 1)
		t:SetTexture(picture)
		t:SetTexCoord(0.06, 0.94, 0.06, 0.94)
		t:SetDesaturated(row.done or row.skipped or false)
	else
		t:SetTexture(Theme.Media(glyph or "flag"))
		t:SetTexCoord(0, 1, 0, 1)
		t:SetDesaturated(false)
		W.Color(t, tone)
	end
end

-- The shell measures, scrolls and clears these along with the page choices.
-- A raid filter survives switching the whole group off and on again.
local function tracking(key)
	if sizes[key] then return not ns.Weekly.Row(key).hidden end
	return ns.Weekly.Enabled(key)
end

local function setTracking(key, on)
	if sizes[key] then ns.Weekly.Hide(key, not on) else ns.Weekly.SetEnabled(key, on) end
end

W.NavParts.weekly = {
	reset = function(f)
		if f == hub then
			for _, switch in pairs(EG.switches) do switch:GetParent():Hide() end
		end
	end,
	height = function() return 36 end,
	place = function(f, item, y)
		local key, parent = item.key, f.NavScroll.Child
		local switch = EG.switches[key]
		if not switch then
			local b = CreateFrame("Frame", nil, parent)
			b:SetHeight(36)
			switch = W.Switch(b, function() return tracking(key) end, function(on) setTracking(key, on) end, item.label)
			switch:SetPoint("RIGHT", b, "RIGHT", 0, 0)
			b.Label = W.Text(b, sizes[key] and "label" or "body")
			b.Label:SetPoint("LEFT", b, "LEFT", sizes[key] and 12 or 0, 0)
			b.Label:SetPoint("RIGHT", switch, "LEFT", -3, 0)
			EG.switches[key] = switch
		end
		local b = switch:GetParent()
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", parent, "TOPLEFT", SH.side, -y)
		b:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -SH.side, -y)
		b.Label:SetText(item.label)
		W.Color(b.Label, tracking(key) and "text" or "textMuted")
		switch:Refresh()
		b:Show()
	end,
}

local function nav()
	local items = {
		{ key = "week", label = titles.week, icon = "hourglass" },
		{ key = "fresh", label = titles.fresh, icon = "icon-level" },
		{ key = "rep", label = titles.rep, icon = "icon-rep" },
		{ separator = true },
		{ heading = true, label = L["Track on this character"] },
		{ part = "weekly", key = "dungeons", label = L["Dungeons"] },
		{ part = "weekly", key = "raids", label = L["Raids"] },
	}
	if ns.Weekly.Enabled("raids") then
		for _, k in ipairs(raids) do
			items[#items + 1] = { part = "weekly", key = k, label = ns.Weekly.Row(k).name }
		end
	end
	items[#items + 1] = { part = "weekly", key = "reals", label = L["Undermine Reals"] }
	items[#items + 1] = { part = "weekly", key = "pvp", label = L["PvP"] }
	return items, page
end

local function weeklyRows()
	local out = {}
	for _, row in ipairs(ns.Weekly.Rows()) do
		local n = sizes[row.key]
		local sub = n and format(L["%d players"], n) or L["PvP"]
		if row.key == "pix" or row.key == "reals" then
			sub = (ns.Names.Npc(227853) or L["Pix Xizzix"]) .. DOT .. L["Booty Bay"]
		end
		out[#out + 1] = {
			key = row.key, group = groups[row.pillar],
			name = row.title or row.name, sub = sub, status = row.status,
			done = row.done, cur = row.cur, max = row.max, weekly = row,
			nearCap = row.key == "reals" and row.max and row.cur and row.max - row.cur <= 30,
		}
	end
	return out
end

-- Look up one-time level-60 raid and dungeon keys, including the character's
-- own faction chain. Do not treat missing dungeon data as an unfinished chain.
local keys = {
	{ "drakefire", "onyxias-lair", L["Drakefire Amulet"], L["Onyxia's Lair"], 16309, raid = true },
	{ "brooch", nil, L["Brooch of the Wardens"], L["The Barrow Deeps"], 277136, raid = true, map = 1452,
		note = L["Needed for the last 3 bosses in The Barrow Deeps."] },
	{ "skeleton", "scholomance", L["Skeleton Key"], L["Scholomance"], 13704 },
	{ "city", "stratholme", L["Key to the City"], L["Stratholme"], 12382 },
	{ "shadowforge", "blackrock-depths", L["Shadowforge Key"], L["Blackrock Depths"], 11000 },
	{ "crescent", "dire-maul", L["Crescent Key"], L["Dire Maul"], 18249 },
}

local function itemCount(id, includeBank)
	if not (C_Item and C_Item.GetItemCount or GetItemCount) then return nil end
	return ns.Compat.GetItemCount(id, includeBank)
end

local function freshRows()
	local D = ns.Dungeons
	local side = ({ Alliance = "A", Horde = "H" })[UI.PlayerFaction()]
	local loaded = D and D.Load() and side
	local out = {}
	for i, k in ipairs(keys) do
		local a
		if loaded and k[2] then
			for _, entry in ipairs(D.Attunements(k[2], side)) do
				if entry.item and entry.item.id == k[5] then a = entry; break end
			end
		end
		local st = a and D.AttunementState(a)
		local entry = st and st.next and st.steps[st.next]
		local dungeon = a and D.Get(k[2])
		local pos = dungeon and dungeon.entrance
		local status, done, available = L["Not known"], false, not not a
		if st then
			done = st.done
			status = st.done and L["Collected"] or (st.goalDone and L["Not in your bags"] or L["Not collected"])
		elseif not k[2] then
			local bags = itemCount(k[5], false)
			local total = bags and itemCount(k[5], true)
			if total then
				available = true
				done = total > 0
				status = bags > 0 and L["Collected"] or (total > 0 and L["In your bank"] or L["Not collected"])
			end
		end
		out[i] = {
			key = k[1], icon = "key", group = k.raid and L["Raid access"] or L["Dungeon keys"],
			name = a and a.name or ns.Names.Item(k[5]) or k[3], sub = dungeon and dungeon.name or k[4],
			status = status, done = done, dungeon = k[2], map = pos and pos.map or k.map,
			attune = st and not st.done and st.left > 0 and a.id, available = available,
			nextStep = (entry and UI.Attunements.StepWords(entry.step, entry.state)) or k.note,
		}
	end
	return out
end

local factions = {
	{ 2765, nil, L["Guardians of Hyjal"], 2482, group = L["Raid factions"],
		note = L["Earned through Mount Hyjal quests and Hyjal Summit."] },
	{ 2819, nil, L["The Watchers"], 1452, group = L["Raid factions"],
		note = L["Earned through Mount Hyjal and The Barrow Deeps."] },
	{ 529, "argent-dawn", L["Argent Dawn"], 1422 },
	{ 609, "cenarion-circle", L["Cenarion Circle"], 1451 },
	{ 576, "timbermaw-hold", L["Timbermaw Hold"], 1448 },
	{ 59, "thorium-brotherhood", L["Thorium Brotherhood"], 1427 },
}

local function repRows()
	local out = {}
	for i, f in ipairs(factions) do
		local standing, value, low, high, name
		if ns.Compat.GetFactionStanding then standing, value, low, high, name = ns.Compat.GetFactionStanding(f[1]) end
		local id = f[2] and ("forever/reputation/" .. f[2]) or nil
		local guide = id and ns.Guides.Get(id) or nil
		local r = {
			key = f[2] or tostring(f[1]), icon = "icon-rep", group = f.group or L["Faction guides"],
			name = name or ns.Names.Faction(f[1]) or f[3],
			sub = ns.Compat.GetMapName(f[4]) or L["Reputation"], map = f[4],
			status = ns.StandingName(standing) or L["Not known"], done = standing == 8,
			guide = guide and id, description = (guide and type(guide.why) == "string" and guide.why) or f.note,
		}
		if high and high > low then r.cur, r.max = value - low, high - low end
		out[i] = r
	end
	return out
end

local function selectRow(b)
	choice[page], note = b.psKey, nil
	W.ScrollTo(pane.Scroll, 0)
	EG.Render()
end

local function rowButton(i)
	local b = EG.rows[i]
	if b then return b end
	b = CreateFrame("Button", nil, list.Child)
	b:SetScript("OnClick", ns.Hook("select End Game activity", selectRow))
	b:SetScript("OnEnter", W.SimpleTip)
	b:SetScript("OnLeave", W.HideTip)
	W.Hover(b)
	b.Selected = W.Tex(b, "BACKGROUND")
	b.Selected:SetAllPoints(b)
	W.Painter(b.Selected, function(t) t:SetVertexColor(Theme.Wash("selected")) end)
	b.Stripe = W.Tex(b, "ARTWORK", "white", "accent")
	b.Stripe:SetWidth(2)
	b.Stripe:SetPoint("TOPLEFT")
	b.Stripe:SetPoint("BOTTOMLEFT")
	b.Icon = W.Tex(b, "ARTWORK")
	b.Icon:SetPoint("LEFT", b, "LEFT", 10, 0)
	b.Title = W.Text(b, "cardTitle")
	b.Sub = W.Text(b, "note", "textDim")
	b.State = W.Text(b, "heading", "quest")
	b.Arrow = W.Tex(b, "ARTWORK", "chevron-right", "textMuted")
	b.Arrow:SetSize(13, 13)
	b.Arrow:SetPoint("RIGHT", b, "RIGHT", -10, 0)
	EG.rows[i] = b
	return b
end

local function paintRow(b, r, width, y)
	local on = selected == r
	b.psKey, b.psTip, b.psTipLines = r.key, r.name, { r.sub, r.status }
	b.Selected:SetShown(on)
	b.Stripe:SetShown(on)
	local iconSize = r.weekly and 30 or 22
	b.Icon:SetSize(iconSize, iconSize)
	EG.PaintIcon(b.Icon, r.weekly, r.done and "check" or r.icon, r.done and "success" or "accent")
	W.Color(b.Title, r.done and "textDim" or "text")
	W.Color(b.State, r.done and "success" or r.nearCap and "warning" or "quest")
	b.Title:SetText(r.name)
	b.Sub:SetText(r.nearCap and L["Spend at Pix Xizzix"] or r.sub)
	W.Color(b.Sub, r.nearCap and "warning" or "textDim")
	b.State:SetText(r.status)
	local sw = W.TextWidth(b.State) + 2
	local room = max(36, width - 78)
	local stack = room - sw < 180
	local h = stack and 92 or 68
	b:SetSize(width, h)
	b:ClearAllPoints()
	b:SetPoint("TOPLEFT", list.Child, "TOPLEFT", 8, -y)
	b.Title:SetWidth(stack and room or room - sw - 10)
	b.Title:SetPoint("TOPLEFT", b, "TOPLEFT", 48, -12)
	b.Sub:SetWidth(b.Title:GetWidth())
	b.Sub:SetPoint("TOPLEFT", b, "TOPLEFT", 48, -36)
	b.State:ClearAllPoints()
	if stack then
		b.State:SetWidth(room)
		b.State:SetPoint("TOPLEFT", b, "TOPLEFT", 48, -60)
	else
		b.State:SetWidth(sw)
		b.State:SetPoint("RIGHT", b, "RIGHT", -27, 0)
	end
	b:Show()
	return y + h + 4
end

local function paintList(rows)
	local width = hub:GetWidth() - hub.psRail - hub.psSidebar - spec.detailWidth - 6 - W.ScrollBarRoom(list)
	list.Child:SetWidth(width)
	local group, n, y = nil, 0, 6
	for i, r in ipairs(rows) do
		if r.group ~= group then
			group, n = r.group, n + 1
			local label = headings[n] or W.Text(list.Child, "heading", "accent")
			headings[n] = label
			label:SetText(group)
			label:SetWidth(width - 44)
			label:SetPoint("TOPLEFT", list.Child, "TOPLEFT", 22, -y - 6)
			label:Show()
			y = y + 34
		end
		y = paintRow(rowButton(i), r, width - 16, y)
	end
	for i = n + 1, #headings do headings[i]:Hide() end
	for i = #rows + 1, #EG.rows do EG.rows[i]:Hide() end
	list.Empty:SetShown(#rows == 0)
	list.Empty:SetWidth(width - 40)
	list.Empty:SetText(UI.Picker.Query() ~= "" and L["No matching activities"] or L["Choose an activity to track on the left."])
	W.SetScrollContent(list, #rows == 0 and 100 or y + 12)
end

local function openSelected()
	local r = selected
	if not r then return end
	local id, reason
	if page == "rep" then
		if r.guide then UI.Picker.Load(r.guide, true) end
		return
	elseif page == "fresh" then
		if not r.attune then UI.Attunements.Show() return end
		id, reason = ns.Dungeons.Attune(r.dungeon, r.attune)
	else
		id, reason = ns.Weekly.Open(not r.weekly.skipped and not r.done and r.key or nil)
	end
	if id then
		ns.Set("ui.shown", true)
		hub:Hide()
	else
		note = reason == "tabs" and L["Six tabs is the limit. Close one to open another."] or L["No guide is available."]
		EG.Render()
	end
end

local function skip()
	if not selected or not selected.weekly then return end
	if selected.weekly.manual then ns.Weekly.Mark(selected.key, false)
	else ns.Weekly.Skip(selected.key, not selected.weekly.skipped) end
end

local function attune()
	if selected and selected.key == "onyxia" and ns.Weekly.OpenAttunement("onyxia") then hub:Hide() end
end

-- Keep the actions within the pane even when its translated text scrolls.
local function action(parent, text, click, primary)
	local b = W.Button(parent, text, click, { primary = primary, height = primary and 40 or 32, icon = primary and "guides" or nil })
	b:SetWidth(spec.detailWidth - 2 * SH.side)
	b.Label:SetJustifyH("CENTER")
	return b
end

local function setAction(b, caption)
	local room = b:GetWidth() - (b.psPrimary and 48 or 24)
	b.Label:SetText(caption)
	W.FitText(b.Label, room)
	b.Label:SetWidth(min(room, W.TextWidth(b.Label) + 2))
	b.psTip = caption
end

local function buildPane()
	local d = CreateFrame("Frame", nil, root)
	d:SetPoint("TOPRIGHT", hub.Main, "TOPRIGHT", 0, 0)
	d:SetPoint("BOTTOMRIGHT", hub.Main, "BOTTOMRIGHT", 0, 0)
	d:SetWidth(spec.detailWidth)
	d:SetFrameLevel(hub.Content:GetFrameLevel() + 6)
	d:EnableMouse(true)
	W.Fill(d, "pane")
	local edge = W.Divider(d, true)
	edge:SetPoint("TOPLEFT")
	edge:SetPoint("BOTTOMLEFT")
	d.Art = ZA.Create(d, spec.detailWidth, 142, "pane")
	d.Art:SetPoint("TOPLEFT")
	ns.DragWindow(d.Art, hub)
	d.Title = W.Text(d.Art.Over, "display", "text")
	d.Title:SetPoint("BOTTOMLEFT", d.Art, "BOTTOMLEFT", SH.side, 39)
	d.Title:SetWidth(spec.detailWidth - SH.side * 2)
	d.Meta = W.Text(d.Art.Over, "label", "textDim")
	d.Meta:SetPoint("BOTTOMLEFT", d.Art, "BOTTOMLEFT", SH.side, 16)
	d.Meta:SetWidth(spec.detailWidth - SH.side * 2)
	d.Primary = action(d, L["Open Weekly Guide"], openSelected, true)
	d.Primary:SetPoint("BOTTOMLEFT", d, "BOTTOMLEFT", SH.side, SH.side)
	d.Skip = action(d, L["Skip for this week"], skip)
	d.Skip:SetPoint("BOTTOMLEFT", d.Primary, "TOPLEFT", 0, 10)
	d.Attune = action(d, L["Open attunement guide"], attune)
	d.Scroll = W.Scroll(d)
	d.Scroll:SetPoint("TOPLEFT", d.Art, "BOTTOMLEFT", 0, 0)
	d.Scroll.Child:SetWidth(spec.detailWidth - 4 - W.ScrollBarRoom(d.Scroll))
	d.Bar = W.ProgressLine(d.Scroll.Child, 4)
	d.Lines = {}
	return d
end

-- A small pool of wrapped lines in the detail scroll. Individual quest
-- objectives come from the character's log, including their checkmarks.
local function paintPane(r)
	local d = pane
	local row = r and r.weekly
	local route = row and ns.Weekly.Route(row)
	local showSkip = row and r.key ~= "reals" and (not r.done or row.manual)
	local showAttune = row and r.key == "onyxia" and not r.done and not row.amulet and not row.banked
	d.Skip:SetShown(not not showSkip)
	d.Attune:SetShown(not not showAttune)
	if showSkip then setAction(d.Skip, (row.skipped or row.manual) and L["Track again"] or L["Skip for this week"]) end
	if showAttune then setAction(d.Attune, L["Open attunement guide"]) end
	local above = showSkip and d.Skip or d.Primary
	d.Attune:ClearAllPoints()
	d.Attune:SetPoint("BOTTOMLEFT", above, "TOPLEFT", 0, 10)
	if showAttune then above = d.Attune end
	d.Scroll:SetPoint("BOTTOMRIGHT", above, "TOPRIGHT", SH.side - 4, 12)

	local can = r ~= nil
	local caption = L["Open Weekly Guide"]
	if page == "fresh" then
		caption = r and r.attune and L["Guide me"] or L["View attunements"]
	elseif page == "rep" then
		caption = L["Open guide"]
		can = r and r.guide ~= nil
	end
	setAction(d.Primary, caption)
	d.Primary:SetEnabled(not not can)
	d.Primary:SetAlpha(can and 1 or 0.45)

	local location = route and route.map or r and r.map
	d.Title:SetText(route and route.title or r and r.name or titles[page])
	d.Meta:SetText((location and ns.Compat.GetMapName(location)) or (r and r.sub) or "")
	local dungeon = route and route.dungeon or r and r.available and r.dungeon
	local picture = dungeon and ns.Dungeons.Art(dungeon)
	if picture then ZA.Picture(d.Art, picture)
	else ZA.Paint(d.Art, location, route and route.x, route and route.y, 1) end

	local body = d.Scroll.Child
	local width = body:GetWidth() - SH.side * 2
	local y, count = 20, 0
	local function line(text, role, color, gap)
		if not text or text == "" then return end
		count = count + 1
		local t = d.Lines[count]
		if not t then
			t = W.Text(body)
			t:SetWordWrap(true)
			t:SetJustifyV("TOP")
			t:SetSpacing(3)
			d.Lines[count] = t
		end
		Theme.Font(t, role or "body")
		W.Color(t, color or "text")
		t:SetText(text)
		t:SetWidth(width)
		t:SetPoint("TOPLEFT", body, "TOPLEFT", SH.side, -y)
		t:Show()
		y = y + max(16, floor(t:GetStringHeight() + 0.5)) + (gap or 12)
	end
	d.Bar:Hide()
	if r then
		line(r.group, "heading", "accent")
		line(r.name, "display")
		local status = r.status
		if page == "rep" and r.cur and not r.done then status = status .. DOT .. format("%d / %d", r.cur, r.max) end
		line(status, "heading", r.done and "success" or r.nearCap and "warning" or "quest")
		if r.cur and r.max and r.max > 0 then
			d.Bar:SetWidth(width)
			d.Bar:SetPoint("TOPLEFT", body, "TOPLEFT", SH.side, -y)
			W.SetProgress(d.Bar, r.cur / r.max, width)
			d.Bar:Show()
			y = y + 24
		end
		if row then
			if r.nearCap then
				line(r.cur >= r.max and L["Your Reals are at the cap."] or format(L["Room for %d more Reals."], r.max - r.cur), "body", "warning")
			end
			for i, o in ipairs(row.objectives or {}) do
				local text = o.text and o.text ~= "" and o.text or format(L["Objective %d"], i)
				if o.finished then text = text .. DOT .. L["Done"] end
				line(text, "body", o.finished and "success" or "item")
			end
			if route and not r.done then
				line(route.text, "body")
				line(route.note, "note", "textDim")
			end
			if row.ready and not row.done and not row.skipped then line(L["Hand it in before the weekly reset."], "heading", "warning") end
			if row.skipped then line(L["This activity returns at the next weekly reset."], "note", "textDim") end
		elseif page == "fresh" then
			line(r.sub)
			line(r.nextStep, "body", "quest")
			if not r.available and r.dungeon then line(L["Dungeons need the Codex"], "note", "textDim") end
		else
			line(r.description, "body", "textDim")
			if not r.guide and not r.description then line(L["No guide is available."], "note", "textDim") end
		end
	else
		line(UI.Picker.Query() ~= "" and L["No matching activities"] or L["Choose an activity to track on the left."], "body", "textDim")
	end
	line(note, "note", "warning")
	for i = count + 1, #d.Lines do d.Lines[i]:Hide() end
	W.SetScrollContent(d.Scroll, y)
end

local function build(parent, shell)
	root, hub = parent, shell
	local room = hub:GetWidth() - hub.psRail - hub.psSidebar - 2
	-- Like the picker, measure in UI units as the shell is built. A change
	-- to the window scale scales the whole shell, including both scrolls.
	spec.detailWidth = min(Theme.Metric("pickerDetail", 372), max(230, floor(room * 0.5)))
	hub.Header:SetPoint("TOPRIGHT", hub.Main, "TOPRIGHT", -spec.detailWidth, 0)
	list = W.Scroll(root)
	list:SetPoint("TOPLEFT")
	list:SetPoint("BOTTOMRIGHT", root, "BOTTOMRIGHT", -4, 4)
	list.Empty = W.Text(list.Child, "body", "textDim")
	list.Empty:SetPoint("TOPLEFT", list.Child, "TOPLEFT", 20, -32)
	list.Empty:SetWordWrap(true)
	pane = buildPane()
	EG.details = pane
	root:SetScript("OnShow", function() ns.Weekly.Refresh(true) end)
	ns.Weekly.Refresh(true)
end

local sources = { week = weeklyRows, fresh = freshRows, rep = repRows }

function EG.Render()
	if not root or drawing then return end
	drawing = true
	local sub = page == "fresh" and L["One-time goals"] or page == "rep" and L["Faction guides"] or ns.Weekly.ResetText()
	W.ShellTitle(hub, titles[page], sub)
	local rows, query = {}, string.lower(UI.Picker.Query())
	selected = nil
	for _, r in ipairs(sources[page]()) do
		if query == "" or string.lower(r.name .. " " .. r.sub .. " " .. r.group):find(query, 1, true) then
			rows[#rows + 1] = r
			if r.key == choice[page] then selected = r end
		end
	end
	selected = selected or rows[1]
	if selected and query == "" then choice[page] = selected.key end
	paintList(rows)
	paintPane(selected)
	drawing = false
end

function EG.Selected() return selected and selected.key end

local function search()
	if not list then return end
	note = nil
	W.ScrollTo(list, 0)
	W.ScrollTo(pane.Scroll, 0)
	EG.Render()
end

function EG.SelectPage(key)
	if not sources[key] then return end
	page, note = key, nil
	UI.Picker.SetQuery("")
	if list then
		W.ScrollTo(list, 0)
		W.ScrollTo(pane.Scroll, 0)
	end
	UI.Picker.Render()
end

function EG.Show(key)
	page, note = "week", nil
	if key then choice.week = key end
	if UI.Picker.Section() == KEY then UI.Picker.SetQuery("") end
	UI.Picker.ShowSection(KEY)
	if not hub or not hub:IsShown() then UI.ShowPicker() end
end

local function changed()
	if not drawing and root and root:IsVisible() and UI.Picker.Section() == KEY then UI.Picker.Render() end
end
ns.On("WEEKLY_CHANGED", changed)
ns.On("NAMES_LOADED", changed)
ns.RegisterEvent("UPDATE_FACTION", function() if page == "rep" then changed() end end)
ns.RegisterEvent("BAG_UPDATE_DELAYED", function() if page == "fresh" then changed() end end)
ns.RegisterEvent("PLAYERBANKSLOTS_CHANGED", function() if page == "fresh" then changed() end end)
ns.On("QUEST_LOG_REFRESH", function() if page == "fresh" then changed() end end)
Theme.OnChanged(changed)

spec = {
	key = KEY, label = L["End Game"], icon = "icon-achieve", order = 40, lite = true,
	build = build, render = EG.Render, nav = nav, onNav = EG.SelectPage,
	detailWidth = 372, detailPane = function() return pane end,
	search = search, searchPlaceholder = L["Search activities"], enter = openSelected,
}
if UI.RegisterSection then UI.RegisterSection(spec) end
