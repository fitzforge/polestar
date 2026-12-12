'use strict';
// Theme preview and Settings picture-card hover (#3294):
// - ThemePreview crops its guide window spotlight and window hotspot to the
//   visible cut (`G.WindowBox`), never stretching down past the stage cut or
//   over the "Guide window" caption underneath.
// - W.Cards containers (such as Skin in Theme > Skin) have no container
//   highlight wash and no blank-space OnEnter tooltip/preview focus; only
//   individual cards highlight on hover and focus the preview.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const ALL = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Quests/Quests.xml', 'Gear/Gear.xml', 'Maps/Maps.xml',
	'QoL/QoL.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml', 'Rares/Rares.xml', 'Alts/Alts.xml'];

function run(script) {
	return runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: { Polestar: 'PolestarDB = { settings = {}, optionsLayout = "grouped" }' },
		addons: [{ name: 'Polestar', files: ALL }],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			${script}`,
	}).emitted[0];
}

test('ThemePreview guide spotlight and window hotspot match the clipped guide height', () => {
	const out = run(`
		local P = Polestar.UI.Preview
		local res = {}
		for _, w in ipairs({ 1600, 420 }) do
			local f = Polestar.UI.ThemePreview(UIParent)
			f:Layout(w)
			local lit = P.LightUp(f, "ui.skin")
			local guideSpot = f.Hots and f.Hots["ui.bgOpacity"] and f.Hots["ui.bgOpacity"].psSpot or nil
			local lightReg
			for _, rec in ipairs(f.psByKey and f.psByKey["ui.skin"] or {}) do
				if rec.psRegion ~= f.Heads and rec.psRegion ~= f.Toast then
					lightReg = rec.psRegion
					break
				end
			end
			local spotH = guideSpot and guideSpot:GetHeight() or -1
			local spotW = guideSpot and guideSpot:GetWidth() or -1
			local regH = lightReg and lightReg:GetHeight() or -1
			local regW = lightReg and lightReg:GetWidth() or -1
			local _, _, _, _, ry = (lightReg and lightReg.GetPoint) and lightReg:GetPoint(1) or nil
			local bottomInScene = (-(ry or 0)) + regH
			res["w" .. w] = {
				lit = lit,
				sceneH = f.Scene:GetHeight(),
				winW = f.Guide:GetWidth(),
				winH = f.Guide:GetHeight(),
				spotMatches = guideSpot == lightReg,
				regH = regH,
				regW = regW,
				spotH = spotH,
				spotW = spotW,
				bottomInScene = bottomInScene,
				scale = f.Scene.psScale or 1,
			}
		end
		emit(res)`);

	for (const k of ['w1600', 'w420']) {
		const r = out[k];
		assert.ok(r.lit >= 1, `${k}: ui.skin lights preview parts`);
		assert.ok(r.winH > r.sceneH, `${k}: guide window itself is taller than the clipped scene`);
		assert.equal(r.spotMatches, true, `${k}: ui.bgOpacity hotspot and ui.skin guide light use the same clipped region`);
		assert.ok(r.regH > 0 && r.regH <= r.sceneH + 0.5, `${k}: guide light height (${r.regH}) stays inside scene (${r.sceneH})`);
		assert.ok(r.bottomInScene <= r.sceneH + 0.5, `${k}: guide light bottom (${r.bottomInScene}) never spills over caption below scene (${r.sceneH})`);
		assert.ok(Math.abs(r.regW - r.winW * r.scale) <= 1.0, `${k}: guide light width (${r.regW}) matches scaled window width (${r.winW * r.scale})`);
	}
});

test('W.Cards container ignores blank-space hover while individual cards highlight and focus the preview', () => {
	const out = run(`
		local O = Polestar.UI.Options
		local G = O.Grouped
		local L = Polestar.L
		Polestar.Set("ui.optionsSize", { 1500, 900 })
		Polestar.UI.ShowOptions()
		stub.advance(0.5)
		G.Select("theme", L["Skin"])
		local w
		for c, row in pairs(O.view.cache or {}) do
			if c.key == "ui.skin" then w = row break end
		end
		assert(w, "ui.skin row rendered on Theme > Skin")
		local hasHighlightTex = false
		for _, r in ipairs({ w:GetRegions() }) do
			if r.GetDrawLayer and r:GetDrawLayer() == "HIGHLIGHT" then hasHighlightTex = true end
		end
		-- Entering/clicking a specific card highlights it cleanly.
		local halo = w.psCardBy.halo
		halo:GetScript("OnEnter")(halo)
		local onCardHover = halo.psHover == true
		halo:GetScript("OnLeave")(halo)
		-- Gamepad A on the row itself still steps through skins.
		local skinBefore = Polestar.Get("ui.skin")
		w:Click("LeftButton")
		local skinAfterClick = Polestar.Get("ui.skin")
		-- On a page with a live preview (Arrow > Look), hovering a W.Cards card focuses the preview.
		G.Select("arrow", L["Look"])
		local aw
		for c, row in pairs(O.view.cache or {}) do
			if c.key == "nav.arrowStyle" then aw = row break end
		end
		assert(aw, "nav.arrowStyle row rendered on Arrow > Look")
		local side = G._side()
		local host
		for _, c in ipairs({ side:GetChildren() }) do
			if rawget(c, "psIsHost") and c:IsShown() then host = c end
		end
		local beforeLit = #(rawget(host, "psLitList") or {})
		local flat = aw.psCardBy.flat
		flat:GetScript("OnEnter")(flat)
		local onCardLit = #(rawget(host, "psLitList") or {})
		flat:GetScript("OnLeave")(flat)
		stub.advance(0.25)
		local afterLeaveLit = #(rawget(host, "psLitList") or {})
		emit({
			hasHighlightTex = hasHighlightTex,
			rowHasOnEnter = w:GetScript("OnEnter") ~= nil,
			rowHasOnLeave = w:GetScript("OnLeave") ~= nil,
			beforeLit = beforeLit,
			onCardHover = onCardHover,
			onCardLit = onCardLit,
			afterLeaveLit = afterLeaveLit,
			skinBefore = skinBefore,
			skinAfterClick = skinAfterClick,
		})`);

	assert.equal(out.hasHighlightTex, false, 'W.Cards container has no HIGHLIGHT wash covering blank space');
	assert.equal(out.rowHasOnEnter, false, 'W.Cards container does not fire tooltip/preview focus on blank space');
	assert.equal(out.rowHasOnLeave, false, 'W.Cards container has no blank-space OnLeave handler');
	assert.equal(out.beforeLit, 0, 'preview starts unlit');
	assert.equal(out.onCardHover, true, 'hovering a card highlights that card');
	assert.ok(out.onCardLit >= 1, 'hovering a card on a previewed page focuses the preview surfaces');
	assert.equal(out.afterLeaveLit, 0, 'leaving the card turns preview lights off after grace');
	assert.notEqual(out.skinAfterClick, out.skinBefore, 'clicking the cards row (gamepad A) still steps skins');
});
