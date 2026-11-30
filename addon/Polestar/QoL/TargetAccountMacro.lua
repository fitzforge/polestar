-- One General-tab macro for action bars. Its body is ordinary target text;
-- the bound target button keeps its own click cycling, marks and pings.
local ADDON, ns = ...
local QoL, Buttons = ns.QoL, ns.QoL.Buttons
local NAME = "PolestarTarget"
local ICON = 4635196 -- inv_10_dungeonjewelry_explorer_trinket_1compass_color1
local desired, writing, editorHooked = nil, false, nil

local function editorOpen()
	local frame = _G.MacroFrame
	return frame and frame.IsShown and frame:IsShown()
end

local function apply()
	if writing or editorOpen() or not (GetNumMacros and GetMacroInfo and CreateMacro and EditMacro) then return end
	local account = GetNumMacros()
	if type(account) ~= "number" then return end
	local index, body
	for i = 1, account do
		local name, _, text = GetMacroInfo(i)
		if name == NAME then index, body = i, text; break end
	end
	if not index then
		local limit = Constants and Constants.MacroConsts and Constants.MacroConsts.MAX_ACCOUNT_MACROS or 120
		if account >= limit then return end
		writing = true
		local ok, created = pcall(CreateMacro, NAME, ICON, desired or "", false)
		if not ok or not created then pcall(CreateMacro, NAME, 134400, desired or "", false) end
		writing = false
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
-- or the guide window is hidden. Nil keeps the macro's last useful body.
function QoL.UpdateTargetAccountMacro(view, raw)
	if view then
		local list = Buttons.AccountTargetNames(view, raw)
		local safe = {}
		for i = 1, #list do
			local name = list[i]
			local single = Buttons.TargetMacro({ name }, 1)
			if single and #single <= 255 then safe[#safe + 1] = name end
		end
		if #safe > 0 then desired = Buttons.TargetMacro(safe, 1) end
	end
	request()
end

ns.RegisterEvent("UPDATE_MACROS", function() if not writing then request() end end)
ns.RegisterEvent("ADDON_LOADED", function(_, name)
	if name == "Blizzard_MacroUI" then hookEditor(); request() end
end)
ns.OnLogin(function() hookEditor(); request() end)
