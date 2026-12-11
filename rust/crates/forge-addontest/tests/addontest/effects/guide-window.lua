-- env: ui
-- The Guide page's window rows (Polestar_Options/UI/Options.lua, GuideOptions.lua; UI/GuideFrame*.lua) on the live
-- guide window with the UI stub's Elwynn guide open at a step with three goals and a long tip, as the Guide window
-- page's checks have it: what the window shows, its tip and its Up next list, its grip, and Reset position; and
-- About's Install button, which opens Install (UI/Welcome.lua) over it.
local GF, F, P
local function pos() local p, _, rp, x, y = F:GetPoint(1); return { p, rp, math.floor((x or 0) + 0.5), math.floor((y or 0) + 0.5) } end
local function rows() local n = 0 for _, r in ipairs(GF.rows) do if r:IsShown() and r.psGoal then n = n + 1 end end return n end
return {
	setup = function()
		GF = Polestar.UI.GuideFrame
		uistub.openTabs({ { uistub.elwynn, 3 } }, 1)
		F = PolestarGuideFrame
		P = GF.parts
	end,
	settle = 0.3,
	probes = {
		["ui.shown"] = function() return F:IsShown() and true or false end,
		-- A line about what Polestar did by itself (ns.Notice): in chat, or silent; a command's reply (ns.Print) always shows.
		["ui.chatMessages"] = function()
			local before = #stub.messages
			Polestar.Notice("Sold 3 grey items.")
			local notice = #stub.messages - before
			Polestar.Print("Reply to a command.")
			return { notice, #stub.messages - before - notice }
		end,
		-- The step's goals: the one person's, or the whole step's.
		["ui.wholeStep"] = rows,
		-- The step's tip: one line, or all of it.
		["ui.notesOpen"] = function() return { open = P.tip.psOpen or false, height = math.floor(P.tip:GetHeight() + 0.5) } end,
		-- Up next with three steps: their rows folded, or open.
		["ui.upcomingOpen"] = { with = { ["ui.upcoming"] = 3 }, probe = function() return math.floor(P.upnext:GetHeight() + 0.5) end },
		-- A drag on the step bar: whether the window moves; and its resize grip.
		["ui.locked"] = function()
			F.moving = nil
			stub.RunScript(P.nav, "OnDragStart", "LeftButton")
			local moving = F.moving == true
			F:StopMovingOrSizing()
			F.moving = nil
			local grip = P.grip or GF.grip
			return { moving = moving, grip = grip ~= nil and grip:IsShown() or false }
		end,
		-- The window moved, then Reset: back in its corner.
		["Guide window:Reset position"] = { press = true, prepare = function() Polestar.Set("ui.pos", { 100, 900 }) end, probe = pos },
		-- Polestar Client knows the next release (one newer than this build: ui-update.rs's ClientInfo): the update
		-- line in the guide window.
		["update.card"] = { prepare = function()
			local a, b, c = tostring(Polestar.version or ""):match("^(%d+)%.(%d+)%.(%d+)")
			local next = a and string.format("%s.%s.%d", a, b, tonumber(c) + 1) or "99.0.0"
			PolestarClientInfo = { latest = next, released = time() - 3 * 86400, checked = time(), releases = { next } }
			Polestar.Fire("UPDATE_KNOWN")
			stub.advance(0.2)
		end, cleanup = function()
			PolestarClientInfo = nil
			Polestar.Fire("UPDATE_KNOWN")
			stub.advance(0.2)
		end, probe = function()
			local B = P.banner
			return B:IsShown() and B.psKind == "update" and B.Text:GetText() or false
		end },
		-- Install (UI/Welcome.lua), on Setup > Profiles' Install & updates card: the button opens Install on its first page.
		["Profiles:Set Polestar up again"] = { press = true, prepare = function() if PolestarWelcome then PolestarWelcome:Hide() end end,
			cleanup = function() if PolestarWelcome then PolestarWelcome:Hide() end end, probe = function()
			return PolestarWelcome ~= nil and PolestarWelcome:IsShown() and (Polestar.UI.Welcome.Page()) or false
		end },
		-- Setup > General > Language (#3643): the language the next load shows (Core/Locale.lua reads it at
		-- ADDON_LOADED from its own saved variable, PolestarLanguage: the strings are read as the files load). The
		-- reload it asks for closed after the check.
		["General:Language"] = {
			probe = function() return Polestar.Language.Get() end,
			cleanup = function() Polestar.Widgets.HideModal() end,
		},
		-- Setup > General > Mode (Core/Init.lua, UI/ClassToast.lua): Lite Mode turns off extras (blocking
		-- heads-up cards, tooltip hooks, and non-Lite settings/UI) while keeping routes and pathing active.
		["ui.mode"] = {
			value = "lite",
			probe = function()
				local card = Polestar.UI.ClassToast.ShowCard({ head = "T", title = "T", quiet = true })
				if card then Polestar.UI.ClassToast.Hide() end
				return { lite = Polestar.LiteMode(), card = card }
			end,
		},
	},
}
