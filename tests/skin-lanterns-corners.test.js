'use strict';
// #5224 (Lele, Leon-Duif): the Lanterns skin's two lights were each a quarter of a radial glow laid over a whole
// quarter of the window, square, so their corners showed past the window's rounded top-left and bottom-right
// corners. No light texture now covers a corner's square: the corner itself is the rounded corner art.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test("#5224: Lanterns' lights stay inside the window's rounded corners", () => {
	const [out] = runAddon({ stubs: ['stub_world.lua'], addons: ['Polestar', 'Polestar_Skins'], script: `
stub.login()
stub.fire("QUEST_LOG_UPDATE"); stub.advance(0.6)
Polestar.Set("ui.shown", true)
Polestar.Set("ui.skin", "lanterns")
local GF = Polestar.UI.GuideFrame
GF.Layout(); if GF.Render then GF.Render() end; stub.advance(1)
local F = _G.PolestarGuideFrame
local out = { glows = 0, square = {} }
for _, r in ipairs({ F:GetRegions() }) do
	local tex = tostring(r.GetTexture and r:GetTexture() or "")
	if r:GetObjectType() == "Texture" and r:IsShown() and tex:find("glow", 1, true) then
		out.glows = out.glows + 1
		for i = 1, r:GetNumPoints() do
			local p, rel, rp, x, y = r:GetPoint(i)
			-- A glow pinned to one of the window's corners runs square past its rounding.
			if rel == F and p == rp and (p == "TOPLEFT" or p == "TOPRIGHT" or p == "BOTTOMLEFT" or p == "BOTTOMRIGHT") and (x or 0) == 0 and (y or 0) == 0 then
				out.square[#out.square + 1] = p
			end
		end
	end
end
emit(out)` }).emitted;
	assert.ok(out.glows > 0, 'the default mood has its lights');
	assert.deepEqual(Object.values(out.square || {}), []);
});
