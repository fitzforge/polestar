'use strict';
// Node spawn markers (Nav/Nodes.lua) and the gathering window's areas (UI/GuideFrameKindCraft.lua), a level 9 Tauren
// Hunter, from the shipped profession guides:
//   <case>-map           the world map on the zone: every spawn of the step's kinds, their icons
//   <case>-mm-<scale>    the minimap at UI scale 1 and 0.64: the hollow rings over the zone's painting (a stand-in for
//                        the minimap's ground: the studio has no minimap tiles), some with a tracking blip inside
//                        (gold dots, simulated: the game draws them)
//   <case>-window        the guide window on the step (polestar look), and -compact
//   arrow-rest           the arrow resting in Red Cloud Mesa: the profession's glyph and the roam line
// Cases: mulgore-copper (Mining's Copper step), durotar-herbs (Herbalism's first step, in Durotar), skinning (the
// Skinning guide's first step), smith-get (Blacksmithing's Rough Stone with the Mine it way picked).
// Studio shot names: node-spawns/<case>-<shot>.

const skins = require('./skins');

const MINING = 186;
const HERBALISM = 182;
const SKINNING = 393;
const BLACKSMITHING = 164;

// The guide opened at the step whose title starts with `title` (the first gathering step otherwise), the player at
// `at`, the skills given.
const OPEN = ({ guide, title, at, skills, extra = '' }) => `local w, E = stub.world, Polestar.Engine
${skills.map(([line, name, rank]) => `w.learnSkill(${line}, ${JSON.stringify(name)}, ${rank}, 75)`).join('\n')}
stub.fire("SKILL_LINES_CHANGED")
w.moveTo(${at[0]}, ${at[1]}, ${at[2]}); play.syncZone()
w.zone, w.subzone = ${JSON.stringify(at[3])}, ${JSON.stringify(at[4] || '')}
${extra}
E.SetGuide(${JSON.stringify(guide)})
stub.advance(2)
local G = E.GetGuide()
for i, s in ipairs(G.steps) do
	if type(s.title) == "string" and s.title:find(${JSON.stringify(title)}, 1, true) == 1 then E.Goto(i) break end
end
stub.advance(2)
Polestar.Fire("AREA_CHANGED")
stub.advance(1)
studio.clearHeadsUps()
Polestar.UI.GuideFrame.Layout()
stub.advance(0.5)
Polestar.Nav.layers.Update()
stub.advance(0.5)`;

const CASES = {
	'mulgore-copper': OPEN({ guide: 'forever/professions/mining', title: 'Mine Chunk of Amber and Copper', at: [1412, 45.5, 80.5, 'Mulgore', 'Red Cloud Mesa'],
		skills: [[MINING, 'Mining', 20]] }),
	'durotar-herbs': OPEN({ guide: 'forever/professions/herbalism', title: 'Gather', at: [1411, 44.0, 62.0, 'Durotar', 'Valley of Trials'],
		skills: [[HERBALISM, 'Herbalism', 5]] }),
	skinning: OPEN({ guide: 'forever/professions/skinning', title: 'Skin', at: [1412, 48.0, 64.0, 'Mulgore', ''],
		skills: [[SKINNING, 'Skinning', 5]] }),
	'smith-get': OPEN({ guide: 'forever/professions/blacksmithing', title: 'Get', at: [1412, 45.5, 80.5, 'Mulgore', 'Red Cloud Mesa'],
		skills: [[BLACKSMITHING, 'Blacksmithing', 1], [MINING, 'Mining', 20]],
		extra: 'Polestar.Materials.SetWay("forever/professions/blacksmithing", 2835, "gather")' }),
};

const SCALE = (s) => `UIParent:SetScale(${s})
Polestar.UI.GuideFrame.Layout()
Polestar.Nav.layers.Update()
stub.advance(0.5)`;

// The zone's painting under the minimap's disc, at the minimap's yards (Pins.MinimapView), the player at its middle;
// then a gold dot (the tracking blip, simulated) inside every third ring within tracking range.
const GROUND = `do
	local C, P = Polestar.Compat, Polestar.Pins
	local map = stub.world.map
	local radius = P.MinimapView()
	local half = Minimap:GetWidth() / 2
	local ppy = half / radius
	local _, x0, y0 = C.GetPlayerWorldPosition()
	local _, ax, ay = C.MapToWorld(map, 0, 0)
	local _, bx, by = C.MapToWorld(map, 100, 100)
	local layers = C_Map.GetMapArtLayers(map)
	local info = layers and layers[1]
	local tex = info and C_Map.GetMapArtLayerTextures(map, 1)
	local ground = CreateFrame("Frame", nil, Minimap)
	ground:SetAllPoints(Minimap)
	ground:SetFrameLevel(Minimap:GetFrameLevel())
	local mask = ground:CreateMaskTexture()
	mask:SetTexture("Interface\\\\AddOns\\\\Polestar\\\\Media\\\\Nav\\\\pin-fill")
	mask:SetPoint("CENTER")
	mask:SetSize(140 * 64 / 42, 140 * 64 / 42)
	if info and tex then
		local W, H = (ay - by) * ppy, (ax - bx) * ppy
		local left, top = -(ay - y0) * ppy, (ax - x0) * ppy
		local kx, ky = W / info.layerWidth, H / info.layerHeight
		local cols = math.ceil(info.layerWidth / info.tileWidth)
		for i, fid in ipairs(tex) do
			local col, row = (i - 1) % cols, math.floor((i - 1) / cols)
			local t = ground:CreateTexture(nil, "BACKGROUND", nil, 1)
			t:SetTexture(fid)
			t:SetSize(info.tileWidth * kx, info.tileHeight * ky)
			t:SetPoint("TOPLEFT", Minimap, "CENTER", left + col * info.tileWidth * kx, top - row * info.tileHeight * ky)
			t:AddMaskTexture(mask)
		end
	end
	local n, trackPx = 0, 190 * ppy
	for _, child in ipairs({ Minimap:GetChildren() }) do
		for _, r in ipairs({ child:GetRegions() }) do
			if r:IsShown() and tostring(r:GetTexture() or ""):find("node%-ring") then
				local _, _, _, x, y = r:GetPoint()
				if x and y and x * x + y * y <= trackPx * trackPx then
					n = n + 1
					if n % 3 == 1 then
						local b = ground:CreateTexture(nil, "ARTWORK")
						b:SetTexture("Interface\\\\AddOns\\\\Polestar\\\\Media\\\\Nav\\\\pin-fill")
						b:SetVertexColor(1, 0.82, 0.1, 1)
						b:SetSize(10 * 64 / 42 * 0.6, 10 * 64 / 42 * 0.6)
						b:SetPoint("CENTER", Minimap, "CENTER", x, y)
					end
				end
			end
		end
	end
	stub.advance(0.2)
end`;

const MAP = (map) => `play.openMap(${map})
stub.advance(0.5)`;

const shots = {};
const look = skins.pick('polestar', null);
for (const [name, lua] of Object.entries(CASES)) {
	const map = name === 'durotar-herbs' ? 1411 : 1412;
	shots[`${name}-map`] = { title: `${name}: the world map, every spawn of the step's kinds`, capture: ['WorldMapFrame'], lua: `${look}\n${lua}\n${MAP(map)}` };
	for (const [tag, s] of [['100', 1], ['064', 0.64]]) {
		shots[`${name}-mm-${tag}`] = {
			title: `${name}: the minimap at UI scale ${s}, the rings over the zone's painting, simulated blips`,
			capture: ['Minimap'], pad: 12, lua: `${look}\n${lua}\n${SCALE(s)}\n${GROUND}`,
		};
	}
	shots[`${name}-window`] = { title: `${name}: the guide window on the step`, capture: ['PolestarGuideFrame'], lua: `${look}\n${lua}` };
	shots[`${name}-compact`] = {
		title: `${name}: the guide window on the step, compact`, capture: ['PolestarGuideFrame'],
		lua: `${look}\n${lua}\nPolestar.Set("ui.compact", true)\nstub.advance(0.5)\nPolestar.UI.GuideFrame.Layout()\nstub.advance(0.5)`,
	};
}
// The arrow resting in Red Cloud Mesa (its subzone): the Mining glyph and the roam line.
shots['arrow-rest'] = {
	title: 'The arrow resting in Red Cloud Mesa: the profession\'s glyph, "Roam Red Cloud Mesa for …", "Veins show on your minimap"',
	capture: ['PolestarNavArrow'], pad: 30,
	lua: `${look}\n${CASES['mulgore-copper']}\nPolestar.Set("ui.reduceMotion", true)\nstub.advance(2)`,
};

module.exports = {
	title: 'Node spawn markers: the zone map, the minimap, the window\'s areas and the arrow at rest (node-spawns)',
	character: { race: 'Tauren', cls: 'HUNTER', faction: 'Horde', level: 9, money: 5000 },
	place: { map: 1412, x: 45.5, y: 80.5, zone: 'Mulgore', subzone: 'Red Cloud Mesa' },
	settings: { 'behavior.offerClassQuests': false, 'dungeons.headsUp': false },
	window: [1440, 690],
	stubs: skins.stubs,
	art: skins.art,
	data: { items: [2770, 2771, 2835, 2447, 765, 785, 2449, 2318, 2934] },
	capture: ['PolestarGuideFrame'],
	shots,
};
