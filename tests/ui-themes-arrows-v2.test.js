'use strict';
// Verifies all 18 folded themes inside Polestar_Skins, Skin API v2 arrow3d /
// arrowParticle / arrowFx fields, and mix-and-match 18 themed 3D arrows +
// shared particle FX in Arrow.lua and Settings > Look > Arrow > Style.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const ALL = [
	'Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Quests/Quests.xml', 'Gear/Gear.xml',
	'Maps/Maps.xml', 'QoL/QoL.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml',
	'UI/UI.xml', 'Rares/Rares.xml', 'Alts/Alts.xml',
];

const SKINS_18 = [
	['Celestial', 'celestial', 'twinkle_add'],
	['Obsidian', 'obsidian', 'twinkle_add'],
	['Folio', 'folio', 'twinkle_add'],
	['Tactical', 'tactical', 'twinkle_add'],
	['Halo', 'halo_craft', 'twinkle_add'],
	['RosePine', 'rose_pine', 'fall'],
	['Nord', 'nord', 'fall_add'],
	['Ember', 'ember', 'rise'],
	['Mocha', 'mocha', 'twinkle_add'],
	['Forest', 'forest', 'fall'],
	['Warrior', 'class_warrior', 'rise_add'],
	['Paladin', 'class_paladin', 'rise_add'],
	['Hunter', 'class_hunter', 'fall'],
	['Rogue', 'class_rogue', 'rise'],
	['Priest', 'class_priest', 'fall'],
	['Shaman', 'class_shaman', 'twinkle_add'],
	['Mage', 'class_mage', 'twinkle_add'],
	['Warlock', 'class_warlock', 'rise_add'],
];

const SKIN_FILES = SKINS_18.map(([name]) => `Skins/${name}/${name}.lua`);

test('all 18 folded skins register cleanly inside Polestar_Skins with 3D arrows and particle FX', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		addons: [
			{ name: 'Polestar', files: ALL },
			{ name: 'Polestar_Skins', files: SKIN_FILES },
		],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			local Theme = Polestar.Theme
			local choices = Theme.SkinChoices()
			local ids = {}
			local arrow3dCount = 0
			local fxById = {}
			for _, c in ipairs(choices) do
				ids[#ids + 1] = c.value
				if Theme.SkinHasArrow3d(c.value) then
					arrow3dCount = arrow3dCount + 1
					Theme.DrawAs(c.value, nil, function()
						fxById[c.value] = Theme.SkinArrowFx()
					end)
				end
			end
			emit({ count = #ids, ids = ids, arrow3dCount = arrow3dCount, fxById = fxById })`,
	}).emitted;

	assert.equal(out.count, 21, '21 curated themes (9 Polestar + 9 Class + 3 Game)');
	assert.equal(out.arrow3dCount, 18, 'all 18 crafted skins expose media.arrow3d');
	for (const [, id, fx] of SKINS_18) {
		assert.equal(out.fxById[id], fx, `${id} declares expected arrowFx (${fx})`);
	}
});

test('all 18 themed 3D arrows appear in Settings > Look > Arrow > Style and mix-and-match cleanly with any window skin', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		addons: [
			{ name: 'Polestar', files: ALL },
			{ name: 'Polestar_Skins', files: SKIN_FILES },
		],
		script: `local Arrow = Polestar.Nav.arrow
			Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			local O = Polestar.UI.Options
			Polestar.Set("ui.skin", "celestial")
			local ctrl = O.HomeControl("nav.arrowStyle")
			local list = ctrl.choices()
			local themed = {}
			for _, c in ipairs(list) do
				if type(c.value) == "string" and c.value:sub(1, 5) == "skin:" then
					themed[#themed + 1] = c.value
				end
			end
			-- Mix-and-match: Celestial window skin + Forest 3D arrow
			Polestar.Set("nav.arrowStyle", "skin:forest")
			Arrow:OnSettings()
			local sheetTex = Arrow.sheet:GetTexture()
			-- Open Arrow settings and check the live rendered Mage 3D arrow style card
			Polestar.UI.ShowOptions()
			O.Select("arrow")
			local sandboxTex
			for c, row in pairs(O.view.cache or {}) do
				if c.key == "nav.arrowStyle" and row.psCardBy and row.psCardBy["skin:class_mage"] then
					local card = row.psCardBy["skin:class_mage"]
					local holder = rawget(card, "psArrow") or (rawget(card, "Art") and rawget(card.Art, "psArrow"))
					sandboxTex = holder and holder.dial.sheet:GetTexture() or nil
				end
			end
			emit({
				themedCount = #themed,
				liveTex = sheetTex,
				sandboxTex = sandboxTex,
				style = Arrow.GetStyle(),
			})`,
	}).emitted;

	assert.equal(out.themedCount, 18, 'all 18 themed 3D arrows appear in Arrow > Style');
	assert.equal(out.style, '3d');
	assert.match(out.liveTex, /Polestar_Skins\\Skins\\Forest\\Media\\Chrome\\arrow3d/, 'live arrow renders Forest 3D sheet while wearing Celestial skin');
	assert.match(out.sandboxTex, /Polestar_Skins\\Skins\\Mage\\Media\\Chrome\\arrow3d/, 'sandbox style card renders Mage 3D sheet');
});

test('travel mode with a 3D skin arrow cleanly hides arrival ring/halo and runs without forward-reference error', () => {
	const [out] = runAddon({
		stubs: ['stub_nav.lua'],
		addons: [
			{ name: 'Polestar', files: ['Core/Init.lua', 'Theme/Theme.xml', 'Nav/Nav.xml'] },
			{ name: 'Polestar_Skins', files: ['Skins/Celestial/Celestial.lua'] },
		],
		login: true,
		script: `local N, nav = Polestar.Nav, stub.nav
			local A = N.arrow
			Polestar.Set("ui.skin", "celestial")
			A:OnTheme()
			local m, x, y = nav.mapPoint(400, 0)
			nav.setWaypoint({ map = m, x = x, y = y, label = "Kodo Kombobulator", stepIndex = 1, goalIndex = 1, kind = "use", r = 8 })
			A:Refresh(true)
			emit({
				mode = A.GetMode(),
				ringShown = A.ring:IsShown(),
				haloShown = A.halo:IsShown(),
				sheetShown = A.sheet:IsShown(),
				sheetTex = A.sheet:GetTexture(),
			})`,
	}).emitted;

	assert.equal(out.mode, 'travel');
	assert.equal(out.sheetShown, true);
	assert.equal(out.ringShown, false, 'arrival ring is hidden during travel');
	assert.equal(out.haloShown, false, 'arrival halo is hidden during travel');
	assert.match(out.sheetTex, /Polestar_Skins\\Skins\\Celestial\\Media\\Chrome\\arrow3d/);
});
