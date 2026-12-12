-- Weekly activities share a normal guide tab. The selected row owns the
-- waypoint. The other rows can change, or finish, in any order.
local _, ns = ...
local UI, W, Theme, L, Weekly = ns.UI, ns.Widgets, ns.Theme, ns.L, ns.Weekly

local function openMenu(key)
	if UI.EndGame then UI.EndGame.Show(key) end
end

local function click(b, button)
	local r = b.psActivity
	local key = r.key
	if button == "RightButton" then
		local items = {}
		if key ~= "reals" and not r.done then
			items[#items + 1] = { text = r.skipped and L["Unskip"] or L["Skip this week"], icon = "skip",
				onClick = function() Weekly.Skip(key, not r.skipped) end }
		end
		if key ~= "reals" and (r.manual or not r.done) then
			items[#items + 1] = { text = r.manual and L["Undo checkmark"] or L["Mark complete this week"], icon = "check",
				onClick = function() Weekly.Mark(key, not r.manual) end }
		end
		if key == "onyxia" and not r.done and Weekly.OpenAttunement then
			items[#items + 1] = { text = L["Attunements"], icon = "key", onClick = function() Weekly.OpenAttunement(key) end }
		end
		items[#items + 1] = { text = L["End Game"], icon = "icon-achieve", onClick = function() openMenu(key) end }
		W.ShowMenu(b, items)
	elseif r.skipped then
		Weekly.Skip(key, false)
	elseif r.done then
		openMenu(key)
	else
		Weekly.Open(key)
	end
end

UI.GuideFrame.Part(function(GF)
	local pad, size, tx
	GF.Bind(function(_, m) pad, size, tx = m.PAD, m.ICON, m.TEXT_X end)
	GF.REGIONS.weekly = { "weekly" }

	local function row(parent)
		local b = CreateFrame("Button", nil, parent)
		b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		b:SetScript("OnClick", ns.Hook("weekly activity", click))
		b:SetScript("OnEnter", W.SimpleTip)
		b:SetScript("OnLeave", W.HideTip)
		W.Hover(b)
		b.Bar = W.Tex(b, "ARTWORK", "white", "accent")
		b.Bar:SetWidth(2)
		b.Bar:SetPoint("TOPLEFT")
		b.Bar:SetPoint("BOTTOMLEFT")
		b.Selected = W.Tex(b, "BACKGROUND", "white")
		W.Painter(b.Selected, function(t) t:SetVertexColor(Theme.Wash("selected")) end)
		b.Selected:SetAllPoints(b)
		b.Icon = W.Tex(b, "ARTWORK")
		b.Name = GF.Text(b, "body", "text")
		b.Name:SetWordWrap(true)
		b.Status = GF.Text(b, "number", "textDim")
		b.Status:SetJustifyH("RIGHT")
		b.Status:SetWordWrap(true)
		return b
	end

	local function paintRow(f, i, r, active, title)
		local b = f.Rows[i] or row(f)
		f.Rows[i] = b
		b.psActivity = r
		b.psTip = r.title or r.name
		b.psTipLines = { r.status, L["Right-click for options"] }
		b.Name:SetText(title or r.name)
		b.Status:SetText(r.status)
		b.Bar:SetShown(active)
		b.Selected:SetShown(active and not GF.Transparent())
		local tone = r.done and "success" or r.skipped and "textMuted" or active and "accent" or "textDim"
		UI.EndGame.PaintIcon(b.Icon, r, r.done and "check" or r.skipped and "skip" or "flag", tone)
		W.Color(b.Name, active and "quest" or (r.done or r.skipped) and "textMuted" or "text")
		W.Color(b.Status, r.key == "reals" and r.max and r.cur and r.max - r.cur <= 30 and "warning" or tone)
	end

	local function layoutRow(b, parent, y, width, compact)
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -y)
		b:SetWidth(width)
		local icon = compact and size or size + 6
		local left = math.max(tx, pad + icon + 8)
		b.Icon:SetSize(icon, icon)
		b.Icon:SetPoint("LEFT", b, "LEFT", pad, 0)
		local room = math.max(50, width - left - pad - 8)
		local sw = math.min(math.ceil(b.Status:GetUnboundedStringWidth()) + 1, math.floor(room * 0.46))
		b.Name:SetPoint("LEFT", b, "LEFT", left, 0)
		b.Name:SetWidth(room - sw)
		b.Status:SetPoint("RIGHT", b, "RIGHT", -pad, 0)
		b.Status:SetWidth(math.max(1, sw))
		local h = math.ceil(math.max(icon, b.Name:GetStringHeight(), b.Status:GetStringHeight())) + (compact and 6 or 10)
		b:SetHeight(h)
		b:Show()
		return y + h
	end

	GF.RegisterRegion("weekly", {
		model = function() return Weekly.GuideModel() end,
		build = function(parent)
			local f = CreateFrame("Frame", nil, parent)
			f.Rows = {}
			f.Menu = W.Link(f, L["End Game"], function() openMenu(Weekly.Focus()) end)
			f.Menu.psTip = nil
			f.Attune = W.Link(f, L["Open attunement guide"], function() Weekly.OpenAttunement("onyxia") end)
			f.Attune.psTip = nil
			f.Clock = GF.Text(f, "small", "textDim")
			f.Clock:SetJustifyH("RIGHT")
			f.Rule = W.Divider(f)
			f.Action = GF.Text(f, "goal", "text")
			f.Note = GF.Text(f, "note", "textDim")
			f.Action:SetWordWrap(true)
			f.Note:SetWordWrap(true)
			return f
		end,
		paint = function(f, m, mode)
			local count, active = 0, m.active
			for _, r in ipairs(m.rows) do
				if not r.done and not r.skipped and r.key ~= "reals" then count = count + 1 end
			end
			local focus = active and (mode == "compact" or (count == 1 and active.key ~= "reals"))
			local handin = focus and active.ready and active.title and m.route
			local wing = active and active.key == "pix" and active.inLog and not active.ready
			local title = (handin or wing) and m.route and m.route.title
			local n = 0
			for _, r in ipairs(m.rows) do
				local chosen = active and active.key == r.key or false
				if not focus or chosen or (mode ~= "compact" and r.key == "reals") then
					n = n + 1
					paintRow(f, n, r, chosen, chosen and title)
				end
			end
			for i = n + 1, #f.Rows do f.Rows[i]:Hide() end
			f.psCount = n
			f.Clock:SetText(m.reset)
			local action = handin and active.title or m.route and m.route.text or active and active.status
			if not action then
				action = #m.rows == 0 and L["Choose activities in End Game."] or L["No weekly activities left."]
			end
			f.Action:SetText(action)
			local attune = active and active.key == "onyxia" and active.amulet == false and active.banked == false
			f.Attune:SetShown(not not attune)
			local note = m.route and m.route.note or ""
			if handin and note ~= "" then note = string.format(L["%s  ·  Turn in before reset"], note) end
			f.Note:SetText(note)
			f.Note:SetShown(not attune and mode ~= "compact" and (f.Note:GetText() or "") ~= "")
		end,
		layout = function(f, _, width, mode)
			local compact = mode == "compact"
			local inner = math.max(40, width - pad * 2)
			f.Menu:SetPoint("TOPLEFT", f, "TOPLEFT", pad, -5)
			f.Clock:SetPoint("TOPRIGHT", f, "TOPRIGHT", -pad, -10)
			f.Clock:SetWidth(math.max(30, inner - f.Menu:GetWidth() - 6))
			local y = math.max(30, f.Menu:GetHeight() + 8, f.Clock:GetStringHeight() + 17)
			for i = 1, f.psCount do y = layoutRow(f.Rows[i], f, y, width, compact) end
			f.Rule:SetPoint("TOPLEFT", f, "TOPLEFT", pad, -y - 5)
			f.Rule:SetWidth(inner)
			y = y + (compact and 10 or 15)
			f.Action:SetPoint("TOPLEFT", f, "TOPLEFT", pad, -y)
			f.Action:SetWidth(inner)
			y = y + math.ceil(f.Action:GetStringHeight())
			if f.Attune:IsShown() then
				f.Attune:SetPoint("TOPLEFT", f, "TOPLEFT", pad, -y - 3)
				f.Attune.Label:SetWidth(inner)
				f.Attune:SetWidth(math.min(inner, math.ceil(f.Attune.Label:GetUnboundedStringWidth()) + 1))
				y = y + 3 + f.Attune:GetHeight()
			elseif f.Note:IsShown() then
				f.Note:SetPoint("TOPLEFT", f, "TOPLEFT", pad, -y - 5)
				f.Note:SetWidth(inner)
				y = y + 5 + math.ceil(f.Note:GetStringHeight())
			end
			return y + 6
		end,
	})
end)

ns.On("WEEKLY_GUIDE_UPDATED", function()
	local g = ns.Engine.GetGuide and ns.Engine.GetGuide()
	if g and g.id == Weekly.GUIDE_ID and ns.IsLoggedIn() then UI.GuideFrame.Render() end
end)
