-- Presets: a Look page's named looks, the first row of its Essentials tab,
-- as picture cards. A preset is a set of settings ({ [key] = value }); the
-- page's preset keys are every key any of its presets names. Picking a card
-- puts each of those keys back to its default and writes the preset's values
-- (only what changes is written, so each change paints once); keys no preset
-- names stay as they are. A card is lit while the settings are exactly its
-- values, none while the look is the player's own. The first preset is the
-- defaults ({}), so it also undoes the others.
--
--   O.PresetCards{ label?, help?, search?, presets = { { value, label, set = { [key] = value },
--     draw = fn(art, preset)?, note? }, ... } }
--     -> a cards control for RegisterOptions (no key of its own: get/set over the presets)
--   O.PresetOf(list) -> value | nil      the preset the settings match
--   O.ApplyPreset(list, value)           pick one (nil: the first)
--   O.PresetSummary(preset) -> text      "Pin size 150%, Numbers 120%" (its card's tooltip)
--   O.WithSettings(values, fn, ...)      fn(...) while ns.Get answers `values` for their keys
--                                        (a card's art drawn by the element's own look code)
--
-- A widget that shows several settings (a control with `watch = { [key] =
-- true }`) refreshes when one of them changes (UI/Options.lua).
--
-- The guide window's row (opts.layouts = { draw = fn(art, preset, values) })
-- also has a card for each installed layout with a preset
-- (Theme.LayoutPresets, the Skin API's spec.preset), after its own: such a
-- preset has `layout = id`. Picking it chooses the layout (Theme.SetLayout,
-- which loads its addon), then writes its values over the row's defaults;
-- picking one of the row's own goes back to Polestar's own layout, the
-- layout preset's values still in place back to their defaults. A layout
-- card is lit while its layout is in use, and the row's own only while none
-- is.
--
-- That row also lists the saved setups (look snapshots, UI/LayoutCard.lua:
-- the What's new card's "Before Atlas", and the player's own look saved
-- before a card of the row replaced it), newest first, each drawn with its
-- values; a click puts back exactly the keys it holds. They are never lit.
-- With opts.snapshots = false it leaves them to a row of their own
-- (O.SetupCards).
--
--   O.SetupCards{ label?, help?, draw = fn(art, snapshot, values)? }
--     -> a cards control of the saved setups alone, shown while there is one

local ns = Polestar
local UI, W = ns.UI, ns.Widgets
local L = ns.L
local O = UI.Options
local abs, type, pairs, ipairs = math.abs, type, pairs, ipairs

local function same(a, b)
	if type(a) == "number" and type(b) == "number" then return abs(a - b) < 1e-6 end
	if type(a) ~= "table" or type(b) ~= "table" then return a == b end
	for k, v in pairs(a) do if not same(v, b[k]) then return false end end
	for k in pairs(b) do if a[k] == nil then return false end end
	return true
end
O.Same = same

local function copy(v)
	if type(v) ~= "table" then return v end
	local t = {}
	for k, x in pairs(v) do t[k] = copy(x) end
	return t
end

-- The keys any preset of the list names (a layout's preset aside), sorted.
-- -> set, list
local function unionOf(list)
	local set, keys = {}, {}
	for _, p in ipairs(list) do
		if not p.layout and not p.snapshot then
			for k in pairs(p.set or {}) do
				if not set[k] then set[k], keys[#keys + 1] = true, k end
			end
		end
	end
	table.sort(keys)
	return set, keys
end

-- The layout in use (nil: Polestar's own), for a row with layout cards.
local function layoutInUse()
	local T = ns.Theme
	return T and T.LayoutId and T.LayoutId() or nil
end

-- What preset p makes key k: its value, else the default.
local function target(p, k)
	local v = p.set and p.set[k]
	if v == nil then return ns.GetDefault(k) end
	return v
end

function O.PresetOf(list)
	if list.layouts then
		local id = layoutInUse()
		if id then
			for _, p in ipairs(list) do
				if p.layout == id then return p.value end
			end
			return nil
		end
	end
	local _, keys = unionOf(list)
	for _, p in ipairs(list) do
		local match = not p.layout and not p.snapshot
		for _, k in ipairs(keys) do
			if ns.GetDefault(k) ~= nil and not same(ns.Get(k), target(p, k)) then
				match = false
				break
			end
		end
		if match then return p.value end
	end
	return nil
end

-- Whether layout preset p writes over a value the player set (one off its
-- default that the preset changes).
local function replaces(p)
	for k, v in pairs(p.layout and p.set or {}) do
		local now = ns.Get(k)
		if not same(now, v) and not same(now, ns.GetDefault(k)) then return true end
	end
	return false
end

function O.ApplyPreset(list, value)
	local p = list[1]
	for _, x in ipairs(list) do
		if x.value == value then p = x end
	end
	if not p then return end
	local LC = UI.LayoutCard
	-- A saved setup (a look snapshot): exactly the keys it holds, as they were.
	if p.snapshot then
		if LC then LC.Restore(p.snapshot) end
		return
	end
	-- The player's own look (no card matches it), values of theirs a
	-- layout's preset would write over, or Polestar's own layout left for
	-- one, are saved before a card replaces them, so a curious click is
	-- never a loss (#3629); not again while the newest saved setup is this
	-- one.
	if list.layouts and LC and (O.PresetOf(list) == nil or replaces(p) or (p.layout and not layoutInUse())) then
		local newest = LC.Snapshots()[1]
		if not (newest and LC.Matches(newest)) then
			LC.Take(string.format(L["Before %s (%s)"], tostring(p.label), date and date("%Y-%m-%d") or "?"))
		end
	end
	local set, keys = unionOf(list)
	local run = (ns.ThemeInternal and ns.ThemeInternal.batch) or ns.Batch
	local ok, err = true, nil
	local function apply()
		if list.layouts then
			local T = ns.Theme
			if p.layout then
				local lok, why = T.SetLayout(p.layout)
				if not lok then
					if ns.Print then ns.Print(string.format(L["The layout %s could not be chosen: %s."], tostring(p.label), tostring(why))) end
					return
				end
				-- Its values from its spec, now that its addon is loaded.
				local info = T.LayoutInfo(p.layout)
				local spec = info and info.preset
				if spec then
					local was = p
					p = {}
					for k, v in pairs(was) do p[k] = v end
					p.set = spec.set
				end
				-- A layout still in beta or alpha may not take over every part of
				-- the window until the interface reloads.
				if p.tag and ns.Print then
					ns.Print(string.format(L["%s: /reload after picking it."], tostring(p.label)))
				end
			else
				local id = layoutInUse() or ns.Get("ui.layout")
				for _, x in ipairs(list) do
					if x.layout and x.layout == id then
						for k, v in pairs(x.set or {}) do
							if same(ns.Get(k), v) then ns.Set(k, nil) end
						end
					end
				end
				if ns.Get("ui.layout") ~= nil then T.SetLayout() end
			end
		end
		for _, k in ipairs(keys) do
			local def = ns.GetDefault(k)
			if def ~= nil then
				local want = p.set and p.set[k]
				if want == nil then
					if not same(ns.Get(k), def) then ns.Set(k, nil) end
				elseif not same(ns.Get(k), want) then
					ns.Set(k, copy(want))
				end
			end
		end
		if p.layout then
			for k, v in pairs(p.set or {}) do
				if not set[k] and not same(ns.Get(k), v) then ns.Set(k, copy(v)) end
			end
		end
	end
	if ns.ThemeInternal and ns.ThemeInternal.batch then
		ok, err = run(apply)
		if not ok then error(err, 0) end
	else
		run(apply)
	end
end

-- A value as its control shows it: a slider's format, a choice's label,
-- On / Off, a colour's hex.
local function valueText(c, v)
	if c.kind == "slider" then
		local f = c.format
		if type(f) == "function" then
			local ok, s = pcall(f, v)
			if ok and s then return tostring(s) end
		elseif type(f) == "string" then
			local ok, s = pcall(string.format, f, v)
			if ok then return s end
		end
		return tostring(v)
	elseif c.kind == "dropdown" or c.kind == "cards" or c.kind == "font" then
		local list = c.choices
		if type(list) == "function" then
			local ok, l = pcall(list)
			list = ok and l or nil
		end
		for _, ch in ipairs(list or {}) do
			if ch.value == v then return ch.text or ch.label or tostring(v) end
		end
		return tostring(v)
	elseif c.kind == "toggle" then
		return v and L["On"] or L["Off"]
	elseif c.kind == "color" and type(v) == "table" then
		return W.ColorHex and W.ColorHex(v[1] or 1, v[2] or 1, v[3] or 1) or ""
	end
	return tostring(v)
end

-- The home control of a setting (its row on a deep tab). -> spec | nil
local function homeControl(key) return O.HomeControl(key) end

function O.PresetSummary(p)
	if p.layout or p.snapshot then return p.help or p.label end
	if not (p.set and next(p.set)) then return p.help or L["Every setting here at its default."] end
	local parts = {}
	for _, k in ipairs(select(2, unionOf({ p }))) do
		local c = homeControl(k)
		local label = c and (type(c.label) == "function" and c.label() or c.label)
		if label then parts[#parts + 1] = label .. " " .. valueText(c, p.set[k]) end
	end
	local text = table.concat(parts, ", ")
	if p.help then text = p.help .. "\n" .. text end
	return text
end

-- ns.Get answering `values` (and every other key it is asked through
-- `defaults`) while fn runs: a preset's card drawn with its own values by
-- the look code the element itself uses. Restored however fn ends.
function O.WithSettings(values, fn, ...)
	local get = ns.Get
	ns.Get = function(path)
		local v = values[path]
		if v ~= nil then return v end
		return get(path)
	end
	local ok, a, b, c = pcall(fn, ...)
	ns.Get = get
	if not ok then
		if geterrorhandler then geterrorhandler()(a) end
		return nil
	end
	return a, b, c
end

-- What a preset's card is drawn with: its values over the defaults of every
-- other key of its row.
function O.PresetValues(list, p)
	local _, keys = unionOf(list)
	local out = {}
	for _, k in ipairs(keys) do out[k] = target(p, k) end
	if p.layout or p.snapshot then
		for k, v in pairs(p.set or {}) do out[k] = v end
	end
	return out
end

-- The cards drawn so far (art -> its draw): each is drawn again after every
-- setting or theme change while it shows, after the elements' own repaints
-- (this file registers after them), so a sandbox element a module repaints
-- from the live settings goes back to its preset's values. Look changes
-- repaint through Theme.OnChanged alone, and batched changes (layout defaults,
-- skin presets) coalesce into a single pass at batch end.
local arts = setmetatable({}, { __mode = "k" })
local function redrawShown()
	for art, draw in pairs(arts) do
		if art:IsVisible() then draw() end
	end
end
do
	local T = ns.Theme
	local batchDirty = false
	if T and T.OnBatchEnd then
		T.OnBatchEnd(function(willRefresh)
			if not batchDirty then return end
			batchDirty = false
			if not willRefresh then redrawShown() end
		end)
	end
	ns.On("SETTING_CHANGED", function(path)
		if ns.SettingLive and ns.SettingLive() then return end
		if T and T.IsBatching and T.IsBatching() then
			batchDirty = true
			return
		end
		if type(path) == "string" and T and T.IsLook and T.IsLook(path) then return end
		redrawShown()
	end)
	if T and T.OnChanged then T.OnChanged(redrawShown, true) end
end

-- A layout's stage (Theme.LayoutPresets' stage): the tag on its card.
local STAGES = {
	alpha = { tag = L["Alpha"], tip = L["Alpha: /reload after picking it."] },
	beta = { tag = L["Beta"], tip = L["Beta: /reload after picking it."] },
}

-- The row's presets: its own, then (opts.layouts) a card per installed
-- layout with a preset, value "layout:<id>". -> a list (list.layouts set
-- for a row with layout cards)
local function presetsOf(opts)
	local T = ns.Theme
	if not (opts.layouts and T and T.LayoutPresets) then return opts.presets end
	local list = { layouts = true }
	for i, p in ipairs(opts.presets) do list[i] = p end
	for _, lp in ipairs(T.LayoutPresets()) do
		local stage = STAGES[lp.stage]
		-- Who to tell: the layout's author as it registered (Polestar's own
		-- layouts share one folder, #3507), else its addon's TOC Author.
		local info = stage and T.LayoutInfo and T.LayoutInfo(lp.id)
		local author = stage and (info and info.author or (C_AddOns and C_AddOns.GetAddOnMetadata and C_AddOns.GetAddOnMetadata(lp.addon, "Author")))
		local tip = stage and stage.tip
		if tip and type(author) == "string" and author ~= "" then
			tip = tip .. " " .. string.format(L["Any issues: @%s in a bug report or on Discord."], author:lower())
		end
		list[#list + 1] = { value = "layout:" .. lp.id, label = lp.label, help = lp.help, set = lp.set, layout = lp.id,
			loaded = lp.loaded, addon = lp.addon, draw = opts.layouts.draw, note = not lp.loaded and L["Not loaded"] or nil,
			tag = stage and stage.tag, tagTip = tip }
	end
	-- The saved setups (look snapshots, newest first): a click puts one back.
	if opts.snapshots ~= false then
		local LC = UI.LayoutCard
		for i, snap in ipairs(LC and LC.Snapshots() or {}) do
			list[#list + 1] = { value = "snapshot:" .. i .. ":" .. tostring(snap.at), label = snap.name, snapshot = snap, set = snap.values,
				draw = opts.presets[1] and opts.presets[1].draw, help = L["Your setup as it was saved: a click puts back every window setting it holds."] }
		end
	end
	return list
end
O.PresetsOf = presetsOf

function O.PresetCards(opts)
	local list = opts.presets
	local set = unionOf(list)
	-- The row shows the layout in use and what a layout's preset writes.
	if opts.layouts then set["ui.layout"], set["ui.skin"] = true, true end
	return {
		kind = "cards", label = opts.label or L["Presets"], wide = true, presets = list, watch = set,
		-- Its layout cards switch a layout on or off ("turn off atlas": Standard), as a toggle would.
		switch = opts.layouts and true or nil,
		help = opts.help or L["A look in one click: it sets the settings it names and puts the others of these looks back to their defaults. Right-click goes back to the defaults."],
		-- A row with layout cards answers for them too: "atlas" and "turn off atlas" find the row
		-- that switches between Standard and Atlas (a player could not find it, 0.4.5).
		search = opts.search or ("preset, presets, look, style, quick, one click, recommended"
			.. (opts.layouts and ", atlas, atlas layout, standard layout, layout, turn off atlas, classic layout, cards" or "")),
		get = function() return O.PresetOf(presetsOf(opts)) end,
		set = function(v) O.ApplyPreset(presetsOf(opts), v) end,
		choices = function()
			local all = presetsOf(opts)
			local out = {}
			for i, p in ipairs(all) do
				local draw
				if p.draw then
					draw = function(art)
						local function go() p.draw(art, p, O.PresetValues(all, p)) end
						arts[art] = go
						go()
					end
				end
				out[i] = { value = p.value, label = p.label, note = p.note, tag = p.tag, tagTip = p.tagTip, draw = draw, tip = O.PresetSummary(p) }
			end
			return out
		end,
	}
end

-- The saved setups alone (look snapshots, newest first), for a row with
-- layout cards that leaves them out: a click puts one back, exactly the keys
-- it holds; none is ever lit. Each card is drawn by opts.draw with the
-- setup's stored values. Its last card, Save this setup, asks for a name and
-- saves the window as it is now (LC.Take, kept until deleted); a saved one's
-- trash button (on hover) or a right-click asks to delete it.
local SAVE = "save"

-- The Save card's picture: a plus on the card's ground.
local function drawSaveCard(art)
	if art.psPlus then return end
	local plus = W.Tex(art, "ARTWORK", "plus", "textDim")
	plus:SetSize(24, 24)
	plus:SetPoint("CENTER", art, "CENTER", 0, 0)
	art.psPlus = plus
end

function O.SetupCards(opts)
	local function setups()
		local LC = UI.LayoutCard
		return LC and LC.Snapshots() or {}
	end
	local function valueOf(i, snap) return i .. ":" .. tostring(snap.at) end
	local function find(v)
		for i, snap in ipairs(setups()) do
			if valueOf(i, snap) == v then return snap end
		end
	end
	-- A setup saved or deleted: the row has a card more or less.
	local function changed() if O.Relayout then O.Relayout() end end
	local function save()
		local n = 1
		for _, snap in ipairs(setups()) do if snap.own then n = n + 1 end end
		W.Modal({ title = L["Save this setup"], icon = "plus", action = L["Save"],
			text = L["The guide window as it is now: its layout, mode, skin, size, place and parts. A click on its card puts it all back."],
			input = { text = string.format(L["My setup %d"], n), hint = L["Name"] },
			onAccept = function(name)
				UI.LayoutCard.Take(name, true)
				changed()
			end })
	end
	-- A saved setup deleted, once asked.
	local function delete(v)
		local snap = find(v)
		if not snap then return false end
		W.Modal({ title = string.format(L["Delete %s?"], tostring(snap.name)), icon = "trash", danger = true, action = L["Delete"],
			text = L["The saved setup goes; your settings stay as they are."],
			onAccept = function()
				UI.LayoutCard.Remove(snap)
				changed()
			end })
		return true
	end
	return {
		kind = "cards", label = opts.label or L["Saved setups"], wide = true,
		-- A layout picked may have saved one: the row looks again.
		watch = { ["ui.layout"] = true },
		help = opts.help or L["Your setups, saved by you or before a layout replaced yours: a click puts back every window setting one holds. Save this setup adds the window as it is now; a saved one's trash button deletes it."],
		search = opts.search or "saved setup, saved look, snapshot, before atlas, my old look, restore look, undo layout, save setup, save look, profile, delete setup",
		needs = function() return UI.LayoutCard ~= nil end,
		get = function() return nil end,
		set = function(v)
			if v == SAVE then return save() end
			local snap = find(v)
			if snap then return UI.LayoutCard.Restore(snap) end
		end,
		-- Right-click a saved setup: delete it, as its trash button does.
		onCardRight = function(v)
			if v == SAVE then return true end
			return delete(v)
		end,
		choices = function()
			local out = {}
			for i, snap in ipairs(setups()) do
				local draw
				if opts.draw then
					-- Its keys as stored, one stored as nil at its default.
					local values = {}
					for _, k in ipairs(snap.keys or {}) do
						local v = snap.values and snap.values[k]
						if v == nil then v = ns.GetDefault(k) end
						values[k] = v
					end
					draw = function(art)
						local function go() opts.draw(art, snap, values) end
						arts[art] = go
						go()
					end
				end
				out[i] = { value = valueOf(i, snap), label = snap.name, draw = draw, remove = delete,
					tip = L["Your setup as it was saved: a click puts back every window setting it holds."] }
			end
			out[#out + 1] = { value = SAVE, label = L["Save this setup"], draw = drawSaveCard,
				tip = L["Save the guide window as it is now, under a name of yours."] }
			return out
		end,
	}
end
