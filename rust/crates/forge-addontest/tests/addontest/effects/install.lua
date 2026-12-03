-- env: world
-- Observe Install on a new character after the account has completed it.
return { probes = {
	["ui.installForAlts"] = { login = true, prepare = function()
		Polestar.DB().welcomeSeen = 1
		Polestar.CharState().welcomeSeen = 0
	end, probe = function()
		stub.advance(3)
		return PolestarWelcome ~= nil and PolestarWelcome:IsShown() or false
	end },
} }
