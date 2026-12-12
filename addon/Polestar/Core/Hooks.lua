-- Polestar.Hooks: the one owner of the client's tooltip and item-click hooks,
-- so modules add lines and handle clicks instead of each hooking the client.
-- Contract: docs/ARCHITECTURE.md, "Core services: Data, Hooks, Search" and
-- "Lookup".
--
--   Hooks.ItemLines(owner, fn(tooltip, link, itemID))   -- item tooltips (GameTooltip, ItemRefTooltip)
--   Hooks.TrainerLines(owner, fn(tooltip, index, link, itemID)) -- profession trainer recipes (GameTooltip:SetTrainerService)
--   Hooks.UnitLines(owner, fn(tooltip, unit))           -- unit tooltips (GameTooltip)
--   Hooks.ObjectLines(owner, fn(tooltip, objectID, name)) -- game object tooltips (GameTooltip);
--       objectID and name may each be nil (never both)
--   Hooks.QuestRows(owner, fn(tooltip, kind, id, name, row, rowType, data) -> true to leave it out)
--       the client's own quest rows on a unit or object tooltip (GameTooltip), each before it is
--       drawn: kind "unit" (id the NPC's, found as UnitLines' callbacks find it) or "object" (id
--       and name as ObjectLines); row the client's line data ({ leftText, id: a title's quest },
--       fields may be secret); rowType "QuestTitle", "QuestObjective" or "QuestPlayer"; data the
--       tooltip's data, one table per tooltip built
--   Hooks.ItemClick(owner, fn(link, itemID))            -- modified clicks on item links, bag and loot items
--   Hooks.HoveredItem() -> link, itemID | nil            -- the item GameTooltip shows (under the cursor)
--   Hooks.RefreshItem(itemID)                            -- GameTooltip again, when it shows that item
--   Hooks.AddLine(tooltip, left, right?, r, g, b, rr, rg, rb)
--
-- One entry per owner (registering again replaces it in place, nil removes
-- it); callbacks run in registration order, each in its own pcall so one
-- module's error never costs another its lines. A client hook is installed
-- only when the first callback of its kind registers.
--
-- Client mechanisms (verified against .ref/wow-ui-source-forever):
--   * Tooltips: TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item /
--     .Unit / .Object, fn(tooltip, tooltipData)) (Blizzard_SharedXMLGame/Tooltip/
--     TooltipDataHandler.lua: post-calls run after the lines, then the tooltip
--     is shown, so no Show() here; Object = 4 in TooltipInfoSharedDocumentation.lua).
--     tooltipData.id is the item ID and tooltipData.guid the unit GUID
--     (TooltipUtil.lua GetDisplayedItem / GetDisplayedUnit); an object's ID is
--     tooltipData.id or the id field of its GameObject GUID, its name the
--     first line's leftText. Clients without TooltipDataProcessor fall back to
--     OnTooltipSetItem / OnTooltipSetUnit (objects have no such script).
--   * The client's quest rows: TooltipDataProcessor.AddLinePreCall(Enum.TooltipDataLineType.QuestTitle /
--     .QuestObjective / .QuestPlayer, fn(tooltip, lineData)) (TooltipDataHandler.lua: a pre-call
--     returning true leaves the line out); the tooltip's data is tooltip.processingInfo.tooltipData
--     while its lines are processed. Clients without it draw their rows as before.
--   * Item clicks: bag buttons (Blizzard_UIPanels_Game/Mainline/ContainerFrame.lua,
--     ContainerFrameItemButtonMixin:OnModifiedClick), loot buttons (LootFrame.lua)
--     and chat links (ItemRef.lua SetItemRef: the item link handler in
--     Shared/ItemRefHandlersShared.lua only takes Shift-clicks, everything else
--     with a modifier falls through) all call the global HandleModifiedItemClick
--     (Blizzard_ItemButton/Mainline/ItemButtonTemplate.lua). It is post-hooked
--     with hooksecurefunc, which never taints the caller.
--   * Forbidden tooltips (IsForbidden, SimpleFrameScriptObjectAPIDocumentation.lua)
--     and secret values (issecretvalue, FrameScriptDocumentation.lua) are skipped.

local ADDON, ns = ...

local Hooks = {}
ns.Hooks = Hooks

local type, pcall, tonumber, ipairs = type, pcall, tonumber, ipairs

local secret = ns.Compat.IsSecret

local function report(err)
	ns.NoteError(err)
	local handler = geterrorhandler and geterrorhandler()
	if handler then pcall(handler, err) end
end

-- owner -> fn lists, in registration order: { { owner = ..., fn = ... }, ... }
local lists = { item = {}, unit = {}, object = {}, click = {}, row = {}, trainer = {} }

local installers = {}

local function register(kind, owner, fn)
	if owner == nil then return false end
	local list = lists[kind]
	for i = 1, #list do
		if list[i].owner == owner then
			if fn == nil then
				table.remove(list, i)
			else
				list[i].fn = fn
			end
			return true
		end
	end
	if type(fn) ~= "function" then return false end
	list[#list + 1] = { owner = owner, fn = fn }
	if installers[kind] then
		local install = installers[kind]
		installers[kind] = nil
		install()
	end
	return true
end

function Hooks.ItemLines(owner, fn) return register("item", owner, fn) end
function Hooks.TrainerLines(owner, fn) return register("trainer", owner, fn) end
function Hooks.UnitLines(owner, fn) return register("unit", owner, fn) end
function Hooks.ObjectLines(owner, fn) return register("object", owner, fn) end
function Hooks.ItemClick(owner, fn) return register("click", owner, fn) end
function Hooks.QuestRows(owner, fn) return register("row", owner, fn) end

-- Runs every callback of a kind; returns how many ran without error.
local function run(kind, ...)
	if ns.LiteMode and ns.LiteMode() then return 0 end
	local list = lists[kind]
	local n = #list
	if n == 0 then return 0 end
	-- A snapshot, so a callback that registers or removes one cannot skip another.
	local fns = {}
	for i = 1, n do fns[i] = list[i].fn end
	local ok = 0
	for i = 1, n do
		local done, err = pcall(fns[i], ...)
		if done then ok = ok + 1 else report(err) end
	end
	return ok
end

function Hooks.AddLine(tooltip, left, right, r, g, b, rr, rg, rb)
	if not tooltip or left == nil then return end
	-- As the tooltip's face draws them (a Russian client's has no "·", #4015).
	local T = ns.Theme
	if T and T.TipText then left, right = T.TipText(left), T.TipText(right) end
	if right ~= nil and tooltip.AddDoubleLine then
		tooltip:AddDoubleLine(left, right, r, g, b, rr, rg, rb)
	elseif tooltip.AddLine then
		tooltip:AddLine(left, r, g, b)
	end
end

---------------------------------------------------------------------------
-- Tooltips
---------------------------------------------------------------------------

local function forbidden(tooltip)
	if not (tooltip and tooltip.IsForbidden) then return false end
	local ok, f = pcall(tooltip.IsForbidden, tooltip)
	if not ok or secret(f) then return true end
	return f and true or false
end

local function numLines(tooltip)
	if not tooltip.NumLines then return nil end
	local ok, n = pcall(tooltip.NumLines, tooltip)
	if ok and type(n) == "number" and not secret(n) then return n end
	return nil
end

-- What each tooltip last got lines for: { kind, key, lines }. Until cleared,
-- repeated or appended callbacks for the same subject keep those lines.
-- A rebuild may have more client lines, so its count alone cannot detect a
-- clear. Keep the hook's lifetime separate from the decoration cache.
local added = setmetatable({}, { __mode = "k" })
local clearChecked = setmetatable({}, { __mode = "k" })

local function clearAdded(tooltip)
	added[tooltip] = nil
end

-- While Polestar is hidden (ns.Hidden) no module adds a line.
local function decorate(kind, tooltip, key, ...)
	if ns.Hidden() then return 0 end
	if not clearChecked[tooltip] then
		-- Check once, including failures: repeated post-calls must not retry.
		-- Missing APIs or explicit lack of support keep the line-count fallback.
		-- A thrown error has an unknown cause; retain it in the session report.
		clearChecked[tooltip] = true
		if tooltip.HookScript then
			local ok, supported = true, true
			if tooltip.HasScript then ok, supported = pcall(tooltip.HasScript, tooltip, "OnTooltipCleared") end
			if not ok then
				ns.NoteError(supported)
			elseif supported ~= false then
				local installed, err = pcall(tooltip.HookScript, tooltip, "OnTooltipCleared", clearAdded)
				if not installed then ns.NoteError(err) end
			end
		end
	end
	local before = numLines(tooltip)
	local last = added[tooltip]
	if last and last.key == key and last.kind == kind and before and before >= last.lines then return 0 end
	run(kind, tooltip, ...)
	local after = numLines(tooltip)
	if after and before and after > before then
		added[tooltip] = { kind = kind, key = key, lines = after }
		return after - before
	end
	added[tooltip] = nil
	return 0
end

local function linkOf(tooltip)
	local link
	if TooltipUtil and TooltipUtil.GetDisplayedItem then
		local ok, _, l = pcall(TooltipUtil.GetDisplayedItem, tooltip)
		if ok then link = l end
	end
	if link == nil and tooltip.GetItem then
		local ok, _, l = pcall(tooltip.GetItem, tooltip)
		if ok then link = l end
	end
	if type(link) ~= "string" or secret(link) then return nil end
	return link
end

local function idOfLink(link)
	return type(link) == "string" and tonumber(link:match("item:(%d+)")) or nil
end

local function itemTooltip(tooltip, data)
	if tooltip ~= GameTooltip and tooltip ~= ItemRefTooltip then return 0 end
	if forbidden(tooltip) or #lists.item == 0 then return 0 end
	local id = data and data.id
	if secret(id) or type(id) ~= "number" then id = nil end
	local link = linkOf(tooltip)
	if not id then id = idOfLink(link) end
	if not id then return 0 end
	return decorate("item", tooltip, link or id, link, id)
end
Hooks.OnItemTooltip = itemTooltip

-- Crafted item of a profession trainer service (GetTrainerServiceItemLink,
-- else the tooltip's displayed item, else the displayed spell in Codex.Spell).
local function trainerItemOf(tooltip, index)
	local link
	if type(GetTrainerServiceItemLink) == "function" then
		local ok, l = pcall(GetTrainerServiceItemLink, index)
		if ok and type(l) == "string" and not secret(l) then link = l end
	end
	local id = idOfLink(link)
	if id then return link, id end
	link = linkOf(tooltip)
	id = idOfLink(link)
	if id then return link, id end
	local X = ns.Codex
	if X and X.IsLoaded and X.IsLoaded() and X.Spell then
		local spellID
		if TooltipUtil and TooltipUtil.GetDisplayedSpell then
			local ok, _, s = pcall(TooltipUtil.GetDisplayedSpell, tooltip)
			if ok and type(s) == "number" and not secret(s) then spellID = s end
		end
		if not spellID and tooltip.GetSpell then
			local ok, _, s = pcall(tooltip.GetSpell, tooltip)
			if ok and type(s) == "number" and not secret(s) then spellID = s end
		end
		local sp = spellID and X.Spell(spellID)
		if sp and type(sp.item) == "number" then return "item:" .. sp.item, sp.item end
	end
	return nil, nil
end

local function trainerTooltip(tooltip, index)
	if tooltip ~= GameTooltip or forbidden(tooltip) or #lists.trainer == 0 then return 0 end
	if type(index) ~= "number" or secret(index) then return 0 end
	local link, id = trainerItemOf(tooltip, index)
	if not id then return 0 end
	local key = link or id
	local last = added[tooltip]
	if last and last.kind == "item" and last.key == key then return 0 end
	return decorate("trainer", tooltip, key, index, link, id)
end
Hooks.OnTrainerTooltip = trainerTooltip

-- The item under the cursor, for a key pressed over it (QoL/Marks.lua): the
-- one GameTooltip shows while it is shown (a bag or loot slot, a merchant's,
-- worn gear, a quest reward). Where tooltips carry their type
-- (TooltipDataHandler.lua IsTooltipType, as TooltipUtil.GetDisplayedItem
-- checks it), only an Item tooltip counts: a unit's or a spell's may still
-- answer GetItem with the item shown before it. -> link, itemID | nil
function Hooks.HoveredItem()
	local tooltip = GameTooltip
	if not tooltip or forbidden(tooltip) then return nil end
	local ok, shown = pcall(tooltip.IsShown, tooltip)
	if not (ok and shown) then return nil end
	local T = Enum and Enum.TooltipDataType
	if tooltip.IsTooltipType and T and T.Item ~= nil then
		local okType, isItem = pcall(tooltip.IsTooltipType, tooltip, T.Item)
		if not okType or secret(isItem) or not isItem then return nil end
	end
	local link = linkOf(tooltip)
	local id = idOfLink(link)
	if not id then return nil end
	return link, id
end

-- After item id's lines changed (a mark set by a key or a click), GameTooltip
-- shows them again when it is showing that item: TooltipDataHandler.lua
-- RefreshData rebuilds it and runs the post-calls, so Hooks decorates it
-- anew. Clients without RefreshData show the change on the next hover.
function Hooks.RefreshItem(id)
	local tooltip = GameTooltip
	if id == nil or not tooltip or not tooltip.RefreshData then return end
	local _, shown = Hooks.HoveredItem()
	if shown ~= id then return end
	added[tooltip] = nil
	pcall(tooltip.RefreshData, tooltip)
end

local function unitOf(tooltip, data)
	local guid = data and data.guid
	if guid ~= nil and not secret(guid) and UnitTokenFromGUID then
		local ok, unit = pcall(UnitTokenFromGUID, guid)
		if ok and type(unit) == "string" and not secret(unit) then return unit end
	end
	if tooltip.GetUnit then
		local ok, _, unit = pcall(tooltip.GetUnit, tooltip)
		if ok and type(unit) == "string" and not secret(unit) then return unit end
	end
	return nil
end

local function unitTooltip(tooltip, data)
	if tooltip ~= GameTooltip or forbidden(tooltip) or #lists.unit == 0 then return 0 end
	local unit = unitOf(tooltip, data)
	if not unit then return 0 end
	local guid = UnitGUID and UnitGUID(unit)
	if secret(guid) then guid = nil end
	return decorate("unit", tooltip, guid or unit, unit)
end
Hooks.OnUnitTooltip = unitTooltip

-- "GameObject-0-4372-0-17-2843-0000123456" -> 2843: the id by its place only
-- (Forever obfuscates the realm, server and spawn parts).
local function objectIdOfGUID(guid)
	if type(guid) ~= "string" or secret(guid) then return nil end
	local kind, id = guid:match("^(%a+)%-[^-]*%-[^-]*%-[^-]*%-[^-]*%-(%d+)%-")
	if kind ~= "GameObject" then return nil end
	return tonumber(id)
end

-- An object tooltip's id and name (each may be nil).
local function objectOf(data)
	local id = data.id
	if secret(id) or type(id) ~= "number" then id = objectIdOfGUID(data.guid) end
	local name
	local lines = data.lines
	if type(lines) == "table" and not secret(lines) then
		local first = lines[1]
		if type(first) == "table" and not secret(first) then
			local text = first.leftText
			if type(text) == "string" and not secret(text) and text ~= "" then name = text end
		end
	end
	return id, name
end

local function objectTooltip(tooltip, data)
	if tooltip ~= GameTooltip or forbidden(tooltip) or #lists.object == 0 or type(data) ~= "table" then return 0 end
	local id, name = objectOf(data)
	if not (id or name) then return 0 end
	return decorate("object", tooltip, id or name, id, name)
end
Hooks.OnObjectTooltip = objectTooltip

-- One of the client's quest rows, before it is drawn: true leaves it out. A
-- tooltip whose data cannot be read (secret values) keeps its rows.
local ROW_TYPES = { "QuestTitle", "QuestObjective", "QuestPlayer" }
local function questRow(tooltip, row, rowType)
	if ns.LiteMode and ns.LiteMode() then return nil end
	if tooltip ~= GameTooltip or forbidden(tooltip) or #lists.row == 0 then return nil end
	if type(row) ~= "table" or secret(row) then return nil end
	local info = tooltip.processingInfo
	local data = type(info) == "table" and not secret(info) and info.tooltipData
	if type(data) ~= "table" or secret(data) then return nil end
	local T = Enum and Enum.TooltipDataType
	local dataType = data.type
	if not T or secret(dataType) then return nil end
	local kind, id, name
	if dataType == T.Unit then
		-- The unit as the post-call finds it (unitTooltip), and its NPC as the
		-- UnitLines callbacks read it: a row is only left out for a unit
		-- they can name.
		local unit = unitOf(tooltip, data)
		kind, id = "unit", unit and ns.Compat.GetNpcID(unit)
	elseif dataType == T.Object then
		kind = "object"
		id, name = objectOf(data)
	end
	if not (kind and (id or name)) then return nil end
	local hide
	local list = lists.row
	for i = 1, #list do
		local ok, res = pcall(list[i].fn, tooltip, kind, id, name, row, rowType, data)
		if not ok then report(res) elseif res == true then hide = true end
	end
	return hide
end
Hooks.OnQuestRow = questRow

local function postCalls()
	local P = TooltipDataProcessor
	local T = Enum and Enum.TooltipDataType
	if P and P.AddTooltipPostCall and T then return P, T end
	return nil
end

-- The fallback scripts fire before the tooltip is sized; Show() resizes it.
local function showIfAdded(tooltip, n)
	if n > 0 and tooltip.Show then tooltip:Show() end
end

installers.item = function()
	local P, T = postCalls()
	if P and T.Item then
		P.AddTooltipPostCall(T.Item, ns.Hook("tooltip item", function(tooltip, data) itemTooltip(tooltip, data) end))
		return
	end
	for _, tooltip in ipairs({ GameTooltip, ItemRefTooltip }) do
		if tooltip and tooltip.HookScript then
			tooltip:HookScript("OnTooltipSetItem", ns.Hook("tooltip item", function(tt) showIfAdded(tt, itemTooltip(tt, nil)) end))
		end
	end
end

installers.unit = function()
	local P, T = postCalls()
	if P and T.Unit then
		P.AddTooltipPostCall(T.Unit, ns.Hook("tooltip unit", function(tooltip, data) unitTooltip(tooltip, data) end))
		return
	end
	if GameTooltip and GameTooltip.HookScript then
		GameTooltip:HookScript("OnTooltipSetUnit", ns.Hook("tooltip unit", function(tt) showIfAdded(tt, unitTooltip(tt, nil)) end))
	end
end

installers.object = function()
	local P, T = postCalls()
	if P and T.Object then
		P.AddTooltipPostCall(T.Object, ns.Hook("tooltip object", function(tooltip, data) objectTooltip(tooltip, data) end))
	end
end

installers.trainer = function()
	if GameTooltip and type(GameTooltip.SetTrainerService) == "function" and hooksecurefunc then
		hooksecurefunc(GameTooltip, "SetTrainerService", ns.Hook("tooltip trainer", function(tt, index)
			showIfAdded(tt, trainerTooltip(tt, index))
		end))
	end
end

installers.row = function()
	local P = TooltipDataProcessor
	local types = Enum and Enum.TooltipDataLineType
	if not (P and P.AddLinePreCall and types) then return end
	for _, rowType in ipairs(ROW_TYPES) do
		if types[rowType] then
			P.AddLinePreCall(types[rowType], function(tooltip, row) return questRow(tooltip, row, rowType) end)
		end
	end
end

---------------------------------------------------------------------------
-- Modified clicks on items
---------------------------------------------------------------------------

-- While Polestar is hidden a modified click opens nothing of Polestar's.
local function itemClick(link)
	if type(link) ~= "string" or secret(link) or ns.Hidden() then return end
	local id = idOfLink(link)
	if not id then return end
	run("click", link, id)
end
Hooks.OnItemClick = itemClick

installers.click = function()
	if type(HandleModifiedItemClick) == "function" and hooksecurefunc then
		hooksecurefunc("HandleModifiedItemClick", ns.Hook("hook HandleModifiedItemClick Hooks", itemClick))
	end
end
