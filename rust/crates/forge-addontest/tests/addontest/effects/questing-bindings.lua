-- env: world stub_gamepad.lua
-- Questing > Buttons > Targeting's key bindings (Polestar_Options/QoL/Options.lua): "Target and ping" and "Step
-- button and ping", the target button's and the step key's right click as keys, on the whole addon (the QoL and the
-- Gamepad module's binding rows both loaded). Each row binds a key, which the game then runs the action for and the
-- addon names.
local G
-- A bound key pressed: the action the game runs for it, and the key the addon shows for the action.
local function bound(action)
	return { bind = "F9", probe = function()
		stub.press("F9")
		local ran = stub.pad.ran[#stub.pad.ran] or false
		for i = #stub.pad.ran, 1, -1 do stub.pad.ran[i] = nil end
		return { ran = ran, shown = G.KeyText(action) or false }
	end }
end
return {
	setup = function()
		G = Polestar.Gamepad
	end,
	probes = {
		["action:CLICK PolestarTargetButton:RightButton"] = bound("CLICK PolestarTargetButton:RightButton"),
		["action:CLICK PolestarStepButton:RightButton"] = bound("CLICK PolestarStepButton:RightButton"),
	},
}
