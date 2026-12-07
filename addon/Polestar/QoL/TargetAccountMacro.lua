-- One General-tab macro for action bars (qol.targetMacro, off by default). Its
-- body is ordinary target text; the bound target button keeps its own click
-- cycling, marks and pings. Polestar never makes a macro on its own: only when
-- the player turns the setting on, and it takes the macro away again when the
-- setting goes off. Making it says so in chat; with no free account macro
-- slot it says that instead and takes none.
local ADDON, ns = ...
local L = ns.L
local QoL, Buttons = ns.QoL, ns.QoL.Buttons
local NAME = "PolestarTarget"
local ICON = 4635196 -- inv_10_dungeonjewelry_explorer_trinket_1compass_color1
local desired, writing, editorHooked = nil, false, nil
local toldFull = false -- the "no free slot" line, once per time the setting goes on

ns.RegisterDefaults("qol", { targetMacro = false })

local function on() return ns.Get("qol.targetMacro") and true or false end

local function editorOpen()
	local frame = _G.MacroFrame
	return frame and frame.IsShown and frame:IsShown()
end

-- The account macro's index and body, or nil.
local function find(account)
	for i = 1, account do
		local name, _, text = GetMacroInfo(i)
		if name == NAME then return i, text end
	end
end

local function apply()
	if writing or editorOpen() or not (GetNumMacros and GetMacroInfo) then return end
	local account = GetNumMacros()
	if type(account) ~= "number" then return end
	local index, body = find(account)
	if not on() then
		-- Turned off: the macro goes (its action bar slots empty with it).
		if index and DeleteMacro then
			writing = true
			pcall(DeleteMacro, index)
			writing = false
		end
		return
	end
	if not (CreateMacro and EditMacro) then return end
	if not index then
		local limit = Constants and Constants.MacroConsts and Constants.MacroConsts.MAX_ACCOUNT_MACROS or 120
		if account >= limit then
			if not toldFull then
				toldFull = true
				ns.Print(L["No free account macro slot for the %s macro: delete one in /macro and it is made then."]:format(NAME))
			end
			return
		end
		-- Made at once, so it can go on a bar; its lines come with the first step that names a mob or NPC.
		writing = true
		local ok, created = pcall(CreateMacro, NAME, ICON, desired or "", false)
		if not ok or not created then ok, created = pcall(CreateMacro, NAME, 134400, desired or "", false) end
		writing = false
		if ok and created then
			ns.Print(L["Made the %s macro in your account macros (/macro, General): drag it to an action bar."]:format(NAME))
		end
	elseif desired and body ~= desired then
		writing = true
		pcall(EditMacro, index, nil, nil, desired)
		writing = false
	end
end

local function request()
	QoL.Secure("targetAccountMacro", apply)
end

local function hookEditor()
	local frame = _G.MacroFrame
	if frame and frame ~= editorHooked and frame.HookScript then
		frame:HookScript("OnHide", request)
		editorHooked = frame
	end
end

-- Called with the same step view as the button refresh, even when that button
-- or the guide window is hidden; nothing is worked out while the setting is
-- off. A step with no names keeps the macro's last useful body.
function QoL.UpdateTargetAccountMacro(view, raw)
	if not on() then return end
	local list = Buttons.AccountTargetNames(view, raw)
	local safe = {}
	for i = 1, #list do
		local name = list[i]
		local single = Buttons.TargetMacro({ name }, 1)
		if single and #single <= 255 then safe[#safe + 1] = name end
	end
	if #safe > 0 then desired = Buttons.TargetMacro(safe, 1) end
	request()
end

ns.On("SETTING_CHANGED", function(path)
	if path ~= "qol.targetMacro" and path ~= "qol" and path ~= "" then return end
	if on() then
		toldFull = false
		QoL.UpdateTargetAccountMacro()
	else
		request()
	end
end)
ns.RegisterEvent("UPDATE_MACROS", function() if not writing and on() then request() end end)
ns.RegisterEvent("ADDON_LOADED", function(_, name)
	if name == "Blizzard_MacroUI" then hookEditor(); if on() then request() end end
end)
ns.OnLogin(function() hookEditor(); if on() then request() end end)
