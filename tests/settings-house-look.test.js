'use strict';
// #5976: the settings window draws in Polestar's own look whatever the skin,
// in the skin's accent (Theme.HouseScope). The guide window and the previews
// inside the settings window keep the skin in use, and the Theme page's
// choices still answer for the skin chosen.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const ALL = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Quests/Quests.xml', 'Gear/Gear.xml', 'Maps/Maps.xml',
	'QoL/QoL.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml', 'Rares/Rares.xml', 'Alts/Alts.xml'];
const LANTERNS = { name: 'Polestar_Skins', files: ['Skins/Lanterns/Lanterns.lua'] };

function run(skin) {
	return runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: { Polestar: 'PolestarDB = { settings = {}, optionsLayout = "grouped" }' },
		addons: [{ name: 'Polestar', files: ALL }, LANTERNS],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			local Theme, O = Polestar.Theme, Polestar.UI.Options
			Polestar.Set("ui.skin", "${skin}")
			Polestar.Set("ui.optionsSize", { 1500, 900 })
			Polestar.Set("ui.shown", true)
			Polestar.UI.ShowOptions()
			O.Select("theme")
			-- Every skinned frame under the window, as housed or not (a preview);
			-- a picture card's art draws its own skin (the skin picker's).
			local looks = { housed = {}, preview = {} }
			local function walk(f, n)
				if n > 40 then return end
				local d = rawget(f, "psSkin")
				if d and d.skin then
					local t = Theme.Housed(f) and looks.housed or looks.preview
					t[d.skin] = (t[d.skin] or 0) + 1
				end
				local art = rawget(f, "Art")
				for _, c in ipairs({ f:GetChildren() }) do
					if c ~= art then walk(c, n + 1) end
				end
			end
			walk(O.frame, 0)
			-- The guide window's copies (the preview, the layout cards' pictures) in the skin in use.
			O.Select("guidewindow")
			stub.advance(0.5)
			stub.fire("UI_SCALE_CHANGED")
			stub.advance(0.5)
			local copies = {}
			local function guides(f, n)
				if n > 40 then return end
				local d = rawget(f, "psSkin")
				if rawget(f, "psGuide") and d and d.skin and f:IsVisible() then copies[d.skin] = (copies[d.skin] or 0) + 1 end
				for _, c in ipairs({ f:GetChildren() }) do guides(c, n + 1) end
			end
			guides(O.frame, 0)
			looks.copies = copies
			local function rgb(r, g, b) return { r, g, b } end
			local out = {
				looks = looks,
				chosen = Theme.ChosenSkinId(),
				skinOutside = Theme.SkinId(),
				skinInside = Theme.Within(O.frame, Theme.SkinKey),
				chosenInside = Theme.Within(O.frame, Theme.ChosenSkinId),
				guide = _G.PolestarGuideFrame and _G.PolestarGuideFrame.psSkin and _G.PolestarGuideFrame.psSkin.skin,
				bgInside = rgb(Theme.Within(O.frame, Theme.Color, "bg")),
				bgHouse = rgb(Theme.DrawFor("house", Theme.Color, "bg")),
				bgOutside = rgb(Theme.Color("bg")),
				accentBefore = rgb(Theme.Within(O.frame, Theme.Accent)),
			}
			Polestar.Set("ui.accent", { 1, 0.2, 0.2 })
			out.accentAfter = rgb(Theme.Within(O.frame, Theme.Accent))
			out.accentOutside = rgb(Theme.Accent())
			emit(out)`,
	}).emitted[0];
}

const close = (a, b) => a.every((v, i) => Math.abs(v - b[i]) < 0.02);

for (const [skin, look] of [['forever', 'forever'], ['lanterns', 'lanterns/polestar']]) {
	test(`#5976: under ${skin}, the settings window draws in the house look and its previews in ${skin}'s`, () => {
		const out = run(skin);
		assert.equal(out.chosen, skin);
		assert.equal(out.skinOutside, skin, 'outside the window the skin in use answers');
		assert.equal(out.skinInside, 'polestar', 'inside the window the house look answers');
		assert.equal(out.chosenInside, skin, 'the Theme page still reads the skin chosen');
		assert.deepEqual(Object.keys(out.looks.housed), ['polestar'], `window frames: ${JSON.stringify(out.looks.housed)}`);
		assert.ok(out.looks.preview[look] > 0, `previews keep ${look}: ${JSON.stringify(out.looks.preview)}`);
		assert.ok(!out.looks.preview.polestar, `no preview frame in the house look: ${JSON.stringify(out.looks.preview)}`);
		assert.ok(Object.keys(out.looks.copies).length > 0 && Object.keys(out.looks.copies).every((k) => k === look),
			`every guide window copy (preview, layout cards) keeps ${look} after a repaint: ${JSON.stringify(out.looks.copies)}`);
		assert.ok(out.guide === look, `the guide window keeps ${look}, got ${out.guide}`);
		assert.ok(close(out.bgInside, out.bgHouse), 'the window ground is the house ground');
		assert.ok(!close(out.bgInside, out.bgOutside), "the window ground is not the skin's");
	});
}

test('#5976: the Accent picker colours the settings window too', () => {
	const out = run('forever');
	assert.ok(!close(out.accentBefore, out.accentAfter), 'the accent changed inside the window');
	const [r, g, b] = out.accentAfter;
	assert.ok(r > g && r > b, `a red accent stays red there: ${out.accentAfter}`);
	assert.ok(close(out.accentOutside, [1, 0.2, 0.2]), 'the guide window takes the colour as picked');
});

test("#5976: under classic, the settings window's switches and dropdowns stay the house's after a refresh", () => {
	const out = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: { Polestar: 'PolestarDB = { settings = {}, optionsLayout = "grouped" }' },
		addons: [{ name: 'Polestar', files: ALL }],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			local Theme, O = Polestar.Theme, Polestar.UI.Options
			Polestar.Set("ui.skin", "classic")
			Polestar.Set("ui.optionsSize", { 1500, 900 })
			Polestar.UI.ShowOptions()
			O.Select("general")
			-- A setting's change refreshes every control, from outside the window.
			Polestar.Set("ui.compact", not Polestar.Get("ui.compact"))
			stub.advance(0.5)
			local art = {}
			local function walk(f, n)
				if n > 40 or not f:IsVisible() then return end
				if Theme.Housed(f) then
					for _, r in ipairs({ f:GetRegions() }) do
						local tx = r:GetObjectType() == "Texture" and r:IsVisible() and tostring(r.texture or "")
						if tx and (tx:find("Interface\\\\Buttons\\\\", 1, true) or tx:find("Interface\\\\ChatFrame\\\\", 1, true)) then art[#art + 1] = tx end
					end
				end
				local cardArt = rawget(f, "Art")
				for _, c in ipairs({ f:GetChildren() }) do
					if c ~= cardArt then walk(c, n + 1) end
				end
			end
			walk(O.frame, 0)
			emit({ art = art, n = #art })`,
	}).emitted[0];
	assert.equal(out.n, 0, `the game's control art inside the window: ${JSON.stringify(out.art)}`);
});

// What the pointer and the keyboard repaint stays in the house look too: a switch and a skin card given back their
// resting colours when the pointer leaves, and the search list's lit row (the house's wash and bar, not the game
// look's) with its words in the accent the window wears.
test('#5976: under classic, hover and the search list repaint the settings window in the house look', () => {
	const out = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: { Polestar: 'PolestarDB = { settings = {}, optionsLayout = "grouped" }' },
		addons: [{ name: 'Polestar', files: ALL }],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			local Theme, O = Polestar.Theme, Polestar.UI.Options
			Polestar.Set("ui.skin", "classic")
			Polestar.UI.ShowOptions("theme")
			O.Select("theme", "Colour")
			stub.advance(0.5)
			local function colours(f)
				local out = {}
				for _, r in ipairs({ f:GetRegions() }) do
					local c = r.GetVertexColor and { r:GetVertexColor() } or { r:GetTextColor() }
					out[#out + 1] = string.format("%.3f %.3f %.3f %.3f", c[1], c[2], c[3], c[4] or 1)
				end
				for _, ch in ipairs({ f:GetChildren() }) do
					for _, s in ipairs(colours(ch)) do out[#out + 1] = s end
				end
				return out
			end
			local function hover(f)
				local rest = table.concat(colours(f), ";")
				f:GetScript("OnEnter")(f)
				f:GetScript("OnLeave")(f)
				return rest == table.concat(colours(f), ";")
			end
			local card
			for _, f in ipairs(stub.frames) do if rawget(f, "psPath") == "ui.skin" and rawget(f, "psCardBy") then card = f.psCardBy.halo end end
			local out = { card = hover(card) }
			O.Select("general")
			stub.advance(0.5)
			local switches = 0
			for _, f in ipairs(stub.frames) do
				if f:IsVisible() and rawget(f, "Track") and rawget(f, "Knob") and f:GetScript("OnEnter") then
					switches = switches + 1
					if not hover(f) then out.switch = false end
				end
			end
			out.switches = switches
			local box = O.frame.Search
			box:SetFocus(); box:SetText("goal size"); stub.RunScript(box, "OnTextChanged", true)
			stub.RunScript(box, "OnArrowPressed", "DOWN")
			local list = PolestarOptionsMatches
			for _, c in ipairs({ list:GetChildren() }) do
				if c.psIndex == 1 then
					out.lit = { c.Lit:IsShown(), c.Bar:IsShown() }
					out.words = c.Text:GetText():find("|c" .. Theme.Within(list, Theme.Hex, "accent"), 1, true) ~= nil
				end
			end
			emit(out)`,
	}).emitted[0];
	assert.equal(out.card, true, "a skin card's edge back as it rests when the pointer leaves");
	assert.ok(out.switches > 3, `switches on the page: ${out.switches}`);
	assert.equal(out.switch, undefined, "every switch's tones back as they rest when the pointer leaves");
	assert.deepEqual(out.lit, [true, true], "the house's lit row: its wash and accent bar");
	assert.equal(out.words, true, "the typed words in the window's accent");
});

// The arrow's Scheme, with no theme of its own, follows the windows' skin as chosen: greyed out under one that brings
// its own colours, though the settings window around it draws in Polestar's.
for (const [skin, state] of [['forever', 'disabled'], ['polestar', 'enabled']]) {
	test(`#5976: under ${skin}, the arrow's Scheme is ${state} in the settings window`, () => {
		const out = runAddon({
			stubs: ['stub_world.lua', 'stub_ui.lua'],
			saved: { Polestar: 'PolestarDB = { settings = {}, optionsLayout = "grouped" }' },
			addons: [{ name: 'Polestar', files: ALL }],
			script: `Polestar.UI.LoadOptions()
				uistub.install()
				stub.login()
				local O, W = Polestar.UI.Options, Polestar.Widgets
				Polestar.Set("ui.skin", "${skin}")
				Polestar.UI.ShowOptions()
				O.Select("arrow", Polestar.L["Dedicated theme"])
				stub.advance(0.5)
				local res = {}
				local function walk(f, n)
					if n > 40 then return end
					if rawget(f, "psPath") == "nav.arrowScheme" then res[#res + 1] = W.Enabled(f) and "enabled" or "disabled" end
					for _, c in ipairs({ f:GetChildren() }) do walk(c, n + 1) end
				end
				walk(O.frame, 0)
				emit({ states = table.concat(res, ",") })`,
		}).emitted[0];
		assert.equal(out.states, state);
	});
}
