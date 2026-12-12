-- Gear's rows on the Questing page's Rewards & gear tab (docs/ARCHITECTURE.md,
-- "Options registry"). Shows live ForeverLevelingBiS connection status (or a
-- plain-English note recommending ForeverLevelingBiS / Polesim when it is not
-- installed) and the toggles for ForeverLevelingBiS integration and quest
-- reward picks. Part of the settings' addon: none of it is in memory before
-- the settings open.

local ns = Polestar

local Gear = ns.Gear
local L = ns.L

if not (Gear and ns.RegisterOptions) then return end

local function disabled()
	return not ns.Get("gear.enabled")
end

local function flbisNote()
	if Gear.FLB and Gear.FLB.Installed and Gear.FLB.Installed() then
		if ns.Get("gear.useFlbis") then
			return L["ForeverLevelingBiS is installed and connected automatically."]
		end
		return L["ForeverLevelingBiS is installed. Turn on Use Forever Leveling BiS below to connect it."]
	end
	return L["For stat weights and gear upgrade advice, install ForeverLevelingBiS (or Polesim) — Polestar connects to ForeverLevelingBiS automatically."]
end

ns.RegisterOptions({
	page = L["Questing"], tab = L["Rewards & gear"], section = L["Gear advice"],
	note = flbisNote,
	toggle = { kind = "toggle", key = "gear.enabled", label = L["Gear advice"],
		search = "upgrades, stat weights, adjust weights, manage custom weights, pair with bag items, weight mode, pawn, forever leveling bis, flbis, polesim, best in slot, bis, item score, compare gear",
		help = L["Connects to ForeverLevelingBiS for gear upgrade advice and names the best quest reward to take."] },
	controls = {
		{ kind = "toggle", key = "gear.useFlbis", label = L["Use Forever Leveling BiS when installed"], disabled = disabled,
			needs = function() return ns.Compat.AddOnPresent("ForeverLevelingBiS") end,
			search = "forever leveling bis, flbis, bis, upgrades, stat weights",
			help = L["Connects automatically to ForeverLevelingBiS for upgrade tooltips, bag arrows, quest reward upgrades and equip prompts."] },
		{ kind = "toggle", key = "gear.tooltip", label = L["Tooltip comparison"], disabled = disabled, search = "compare items, item comparison, tooltip, upgrade",
			help = L["With ForeverLevelingBiS installed, show on item tooltips how much better or worse an item is than what you wear."] },
		{ kind = "slider", key = "gear.minUpgrade", label = L["Upgrade threshold"], min = 0, max = 10, step = 0.5,
			format = "%.1f%%", disabled = disabled,
			help = L["Smaller gains than this are not called upgrades."] },
		{ kind = "toggle", key = "gear.bagArrows", label = L["Upgrade arrows in bags"], disabled = disabled, search = "bags, upgrade icon, green arrow, inventory",
			help = L["With ForeverLevelingBiS installed, show a green arrow on each item in your bags that is an upgrade, in the game's bags and in Baganator."] },
		{ kind = "toggle", key = "gear.hideForPawn", label = L["Leave bag arrows to Pawn"], disabled = disabled,
			needs = function() return ns.Compat.AddOnPresent("Pawn") end,
			help = L["Pawn is installed and draws its own upgrade arrows in your bags. Turn this on to hide Polestar's, so an item does not carry two."] },
		{ kind = "toggle", key = "gear.rewards", label = L["Reward pick in the guide"], disabled = disabled,
			help = L["Under a turn-in step, name the reward to take: an upgrade from ForeverLevelingBiS when installed, else the one that sells for the most. The marks on the game's reward panel are under Quest rewards."] },
		{ kind = "toggle", key = "gear.pickTooltip", label = L["Reward pick on tooltips"], disabled = disabled,
			help = L["With ForeverLevelingBiS installed, say on a quest reward's tooltip whether it is the upgrade to take."] },
	},
})
