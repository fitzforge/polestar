-- "Choose your reward": the reward chooser for a quest's turn-in, ahead of
-- reaching the quest giver (qol.rewardPreselect, QoL/RewardPicks.lua).
-- Opens by itself once when a quest with two or more reward choices becomes
-- ready to hand in (REWARD_PICK_ASK), and from the guide window's reward line
-- under a turn-in goal (UI/GearPick.lua). The quest giver's turn-in then
-- takes the chosen item (Core/Automation.lua).
--
--   Choose your reward                                ✕
--   The Defias Brotherhood
--   ┃ [icon] Thornroot Club            ← the chosen one: an accent bar
--   ┃        +12% upgrade · Suggested
--     [icon] Doomcaller's Pants
--            Best vendor value
--   ─────────────────────────────────────────────────
--   Clear choice                       Decide at turn-in
--
-- One row per choice: the item's icon and name in its quality colour, then
-- Gear's word (Gear.QuestPick: the upgrade's gain, the one it suggests)
-- when gear advice is on. Hover shows the item's tooltip; a click chooses it
-- and closes; a modified click links it or opens the dressing room
-- (W.ItemClick) without choosing. Several quests turning ready wait their
-- turn; in combat the window waits for the fight to end.
--
-- Colours are Theme tokens only. Built on first use; nothing runs while hidden.

local ADDON, ns = ...
local UI, Theme, W = ns.UI, ns.Theme, ns.Widgets
local L = ns.L
local type, ipairs, floor, tremove, tonumber = type, ipairs, math.floor, table.remove, tonumber

local RCh = {}
UI.RewardChoice = RCh

local WIDTH = 340
local PAD = 16
local HEAD_H = 58
local ROW_H = 46
local ICON = 36
local FOOT_H = 44

local F
local rows = {}
local nextInQueue
local quest       -- the quest shown
local queue = {}  -- quests waiting to be asked about, oldest first
local UNDO = "addon:Polestar:rewardUndo:" -- the notice's undo link: ..<quest>:<the choice before, 0 for none>

local function Picks() return ns.QoL and ns.QoL.RewardPicks end

local function inCombat()
	return ns.Compat.InCombat and ns.Compat.InCombat() or false
end

local function questTitle(q)
	local t = ns.Compat.GetQuestTitle(q)
	if t then return t end
	local D = ns.ItemDB
	local rec = D and D.Quest and D.Quest(q)
	return rec and rec.name or (L["Quest"] .. " " .. q)
end

local function itemName(id)
	local D = ns.ItemDB
	local name = D and D.ItemName and D.ItemName(id)
	if not name and C_Item and C_Item.GetItemNameByID then
		local ok, n = pcall(C_Item.GetItemNameByID, id)
		if ok and type(n) == "string" then name = n end
	end
	return name or (L["Item"] .. " " .. id)
end

local function qualityHex(id)
	local D = ns.ItemDB
	local rec = D and D.Get and D.Get(id)
	local quality = rec and rec.quality
	if C_Item and C_Item.GetItemQualityColor and quality then
		local ok, r, g, b = pcall(C_Item.GetItemQualityColor, quality)
		if ok and type(r) == "number" then
			return ("ff%02x%02x%02x"):format(floor(r * 255 + 0.5), floor(g * 255 + 0.5), floor(b * 255 + 0.5))
		end
	end
	return Theme.Hex("item")
end

local function icon(id)
	if C_Item and C_Item.GetItemIconByID then
		local ok, tex = pcall(C_Item.GetItemIconByID, id)
		if ok and tex then return tex end
	end
	return 134400 -- the question mark
end

-- Gear's word on each choice: { [itemID] = { upgrade, pct, flbis, delta, empty } }, and the one it suggests.
local function gearWords(q)
	local G = ns.Gear
	if not (G and G.QuestPick and G.IsEnabled and G.IsEnabled() and ns.Get("gear.rewards")) then return {}, nil end
	local pick = G.QuestPick(q)
	if not pick then return {}, nil end
	local by = {}
	for _, e in ipairs(pick.choices or {}) do
		if e.id then by[e.id] = e end
	end
	return by, pick.entry and pick.entry.id, pick.value
end

local function gainText(e)
	local G = ns.Gear
	if e.flbis and e.delta and not e.empty and G.PointsText then return (G.PointsText(e.delta, e.pct)) end
	return e.pct and G.GainText and (G.GainText(e.pct)) or L["new"]
end

---------------------------------------------------------------------------
-- The window
---------------------------------------------------------------------------

local function onRowEnter(self)
	if self.psItem then W.ItemTip(self, self.psItem) end
end

local function onRowLeave(self)
	if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end
end

local function onRowClick(self)
	local id = self.psItem
	if not id or W.ItemClick(id) then return end
	RCh.Choose(id)
end

local function row(i)
	local r = rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, F)
	r:SetHeight(ROW_H)
	W.Hover(r)
	r.Bar = W.Tex(r, "ARTWORK", "white", "accent")
	r.Bar:SetWidth(3)
	r.Bar:SetPoint("TOPLEFT", r, "TOPLEFT", 0, -4)
	r.Bar:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 0, 4)
	r.Icon = r:CreateTexture(nil, "ARTWORK")
	r.Icon:SetSize(ICON, ICON)
	r.Icon:SetPoint("LEFT", r, "LEFT", PAD - 4, 0)
	r.Name = W.Text(r, "body", "text")
	r.Name:SetPoint("TOPLEFT", r.Icon, "TOPRIGHT", 10, -2)
	r.Name:SetPoint("RIGHT", r, "RIGHT", -PAD, 0)
	r.Name:SetJustifyH("LEFT")
	r.Name:SetWordWrap(false)
	r.Sub = W.Text(r, "small", "textDim")
	r.Sub:SetPoint("BOTTOMLEFT", r.Icon, "BOTTOMRIGHT", 10, 2)
	r.Sub:SetPoint("RIGHT", r, "RIGHT", -PAD, 0)
	r.Sub:SetJustifyH("LEFT")
	r.Sub:SetWordWrap(false)
	r:SetScript("OnEnter", onRowEnter)
	r:SetScript("OnLeave", onRowLeave)
	r:SetScript("OnClick", onRowClick)
	rows[i] = r
	return r
end

local function build()
	F = CreateFrame("Frame", "PolestarRewardChoice", ns.UIParent)
	F:SetFrameStrata("DIALOG")
	F:SetToplevel(true)
	F:SetClampedToScreen(true)
	F:EnableMouse(true)
	F:SetMovable(true)
	F:SetWidth(WIDTH)
	F:SetPoint("CENTER", UIParent, "CENTER", 0, 120)
	F:Hide()
	Theme.Skin(F, "window")

	local head = CreateFrame("Frame", nil, F)
	head:SetPoint("TOPLEFT", F, "TOPLEFT", 1, -1)
	head:SetPoint("TOPRIGHT", F, "TOPRIGHT", -1, -1)
	head:SetHeight(HEAD_H)
	ns.DragWindow(head, F)
	F.Title = W.Text(head, "title", "text")
	F.Title:SetPoint("TOPLEFT", head, "TOPLEFT", PAD, -14)
	F.Title:SetText(L["Choose your reward"])
	F.Quest = W.Text(head, "small", "textDim")
	F.Quest:SetPoint("TOPLEFT", F.Title, "BOTTOMLEFT", 0, -5)
	F.Quest:SetPoint("RIGHT", head, "RIGHT", -PAD, 0)
	F.Quest:SetJustifyH("LEFT")
	F.Quest:SetWordWrap(false)
	F.Close = W.IconButton(head, "close", 24, L["Close"], function() RCh.Hide() end, 12)
	F.Close:SetPoint("TOPRIGHT", head, "TOPRIGHT", -8, -8)
	W.FrameClose(F, F.Close)

	local foot = CreateFrame("Frame", nil, F)
	foot:SetPoint("BOTTOMLEFT", F, "BOTTOMLEFT", 1, 1)
	foot:SetPoint("BOTTOMRIGHT", F, "BOTTOMRIGHT", -1, 1)
	foot:SetHeight(FOOT_H)
	W.Fill(foot, "footer")
	F.FootRule = W.Divider(foot)
	F.FootRule:SetPoint("TOPLEFT", foot, "TOPLEFT", 0, 0)
	F.FootRule:SetPoint("TOPRIGHT", foot, "TOPRIGHT", 0, 0)
	F.Later = W.Button(foot, L["Decide at turn-in"], function() RCh.Hide() end, { ghost = true })
	F.Later:SetPoint("RIGHT", foot, "RIGHT", -PAD + 6, 0)
	F.Later.psTip = L["The reward panel asks you at the quest giver."]
	F.Clear = W.Button(foot, L["Clear choice"], function() RCh.ClearChoice() end, { ghost = true })
	F.Clear:SetPoint("LEFT", foot, "LEFT", PAD - 6, 0)

	-- However it closes (✕, Escape, a choice), the next quest waiting is asked about.
	F:SetScript("OnHide", function()
		quest = nil
		ns.After(0, nextInQueue)
	end)
	ns.CloseOnEscape("PolestarRewardChoice")
	if W.Rim then W.Rim(F) end
	RCh.frame = F
end

local function layout()
	local P = Picks()
	local list = P and P.Choices(quest) or {}
	local chosen = P and P.Get(quest)
	local words, suggested, byValue = gearWords(quest)
	F.Quest:SetText(questTitle(quest))
	local y = -HEAD_H - 4
	for i, id in ipairs(list) do
		W.PrefetchItem(id)
		local r = row(i)
		r.psItem = id
		r.Icon:SetTexture(icon(id))
		r.Name:SetText("|c" .. qualityHex(id) .. itemName(id) .. "|r")
		local bits = {}
		local e = words[id]
		if e and e.upgrade then bits[#bits + 1] = "|c" .. Theme.Hex("success") .. gainText(e) .. "|r" end
		if id == suggested then bits[#bits + 1] = byValue and L["best vendor value"] or L["Suggested"] end
		if id == chosen then bits[#bits + 1] = "|c" .. Theme.Hex("accent") .. L["Your choice"] .. "|r" end
		r.Sub:SetText(table.concat(bits, " · "))
		r.Bar:SetShown(id == chosen)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", F, "TOPLEFT", 1, y)
		r:SetPoint("TOPRIGHT", F, "TOPRIGHT", -1, y)
		r:Show()
		y = y - ROW_H
	end
	for i = #list + 1, #rows do rows[i]:Hide(); rows[i].psItem = nil end
	F.Clear:SetShown(chosen ~= nil)
	F:SetHeight(HEAD_H + 4 + #list * ROW_H + 8 + FOOT_H)
	return #list
end

function nextInQueue()
	if inCombat() or ns.Hidden() or (F and F:IsShown()) then return end
	while #queue > 0 do
		local q = tremove(queue, 1)
		if ns.Compat.IsOnQuest(q) and not (Picks() and Picks().Get(q)) and RCh.Show(q) then return end
	end
end

-- Show the chooser for quest q. -> whether it opened (or will, after combat).
function RCh.Show(q)
	local P = Picks()
	if type(q) ~= "number" or not P then return false end
	local list = P.Choices(q)
	if not list or #list < 2 or ns.Hidden() then return false end
	if inCombat() then
		if F and F:IsShown() then F:Hide() end
		for _, w in ipairs(queue) do if w == q then return true end end
		table.insert(queue, 1, q)
		return true
	end
	if not F then build() end
	quest = q
	layout()
	F:Show()
	F:Raise()
	return true
end

function RCh.Hide()
	if F and F:IsShown() then F:Hide() end
end

function RCh.IsShown() return F ~= nil and F:IsShown() end
function RCh.Quest() return F and F:IsShown() and quest or nil end

function RCh.Choose(itemID)
	local P, q = Picks(), quest
	if not (P and q) then return end
	local before = P.Get(q)
	RCh.Hide()
	P.Set(q, itemID)
	local undo = ("|cff%s|H%s%d:%d|h[%s]|h|r"):format(Theme.Hex("accent"):sub(3), UNDO, q, before or 0, L["Undo"])
	ns.Notice(L["%s: you'll get %s at the turn-in."]:format(ns.Quoted(questTitle(q)), itemName(itemID)) .. " " .. undo)
end

-- The notice's [Undo]: the choice before goes back and the chooser opens
-- again, for a misclick. Gone once the quest has left the log.
function RCh.Undo(q, before)
	local P = Picks()
	if not (P and type(q) == "number" and ns.Compat.IsOnQuest(q)) then return end
	if type(before) == "number" and before > 0 then P.Set(q, before) else P.Clear(q) end
	RCh.Show(q)
end

-- Chat links of the client's "addon" type: SetItemRef hands them to
-- EventRegistry's "SetItemRef" callbacks (ItemRef.lua) and does nothing else
-- with them. Clients without that get a post-hook on SetItemRef instead.
local function onLink(link)
	if type(link) ~= "string" or link:sub(1, #UNDO) ~= UNDO then return end
	local q, before = link:match("^" .. UNDO:gsub("%p", "%%%0") .. "(%d+):(%d+)")
	if q then RCh.Undo(tonumber(q), tonumber(before)) end
end
RCh.OnLink = onLink
if EventRegistry and EventRegistry.RegisterCallback then
	EventRegistry:RegisterCallback("SetItemRef", function(_, link) onLink(link) end, RCh)
elseif hooksecurefunc and SetItemRef then
	hooksecurefunc("SetItemRef", onLink)
end

function RCh.ClearChoice()
	local P, q = Picks(), quest
	if not (P and q) then return end
	P.Clear(q)
	layout()
end

-- A quest turned ready: ask now, or after the one shown.
ns.On("REWARD_PICK_ASK", function(q)
	if RCh.IsShown() or inCombat() then
		for _, w in ipairs(queue) do if w == q then return end end
		queue[#queue + 1] = q
		return
	end
	RCh.Show(q)
end)

ns.On("REWARD_PICKS_CHANGED", function()
	local GF = UI.GuideFrame
	if GF and GF.Refill then GF.Refill() end
end)

ns.RegisterEvent("PLAYER_REGEN_ENABLED", function() nextInQueue() end)

-- Late item names and icons.
ns.RegisterEvent("GET_ITEM_INFO_RECEIVED", function()
	if RCh.IsShown() then layout() end
end)

-- Gear's word changing under an open window (talents loading after login,
-- a level, new gear, item data the advice waited on).
ns.On("GEAR_UPDATED", function()
	if RCh.IsShown() then layout() end
end)

-- The quest handed in or abandoned while the window shows it.
ns.RegisterEvent("QUEST_REMOVED", function(_, q)
	if RCh.IsShown() and ns.Compat.Readable(q) == quest then RCh.Hide() end
end)

ns.On("POLESTAR_HIDDEN", function()
	if ns.Hidden() and RCh.IsShown() then F:Hide() end
end)
