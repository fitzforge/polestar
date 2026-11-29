'use strict';
// Node spawn markers (Nav/Nodes.lua) and the gathering window's areas (UI/GuideFrameKindCraft.lua), a level 9 Tauren
// Hunter, from the shipped profession guides:
//   <case>-map           the world map on the zone: every spawn of the step's kinds, their icons
//   <case>-mm-<scale>    the minimap at UI scale 1 and 0.64: the hollow rings over the zone's painting (a stand-in for
//                        the minimap's ground: the studio has no minimap tiles), some with a tracking blip inside
//                        (gold dots, simulated: the game draws them)
//   <case>-window        the guide window on the step (polestar look) at 340 px, -window-260 at its narrowest,
//                        -atlas and -atlas-260 the same in Atlas, and -compact
//   arrow-approach       the arrow on the way to the Mining step's picked area: the step's row's words and the place
//   arrow-rest           the arrow resting inside that area: the profession's glyph and the roam line
//   journey              the guide window's journey to that area from Thunder Bluff: its header in the row's words
// Cases: mulgore-copper (Mining's Copper step), durotar-herbs (Herbalism's first step, in Durotar), skinning (the
// Skinning guide's first step), smith-get (Blacksmithing's Rough Stone with the Mine it way picked), fishing (the
// Fishing guide's first water).
// Studio shot names: node-spawns/<case>-<shot>.

const skins = require('./skins');

const MINING = 186;
const HERBALISM = 182;
const SKINNING = 393;
const BLACKSMITHING = 164;

// The guide opened at its first step with a gathering area goal of kind `t` whose title starts with `title` (else its
// first such step), the player at `at`, the skills given.
const OPEN = ({ guide, title, t = 'skill', at, skills, extra = '' }) => `local w, E = stub.world, Polestar.Engine
${skills.map(([line, name, rank]) => `w.learnSkill(${line}, ${JSON.stringify(name)}, ${rank}, 75)`).join('\n')}
stub.fire("SKILL_LINES_CHANGED")
w.moveTo(${at[0]}, ${at[1]}, ${at[2]}); play.syncZone()
w.zone, w.subzone = ${JSON.stringify(at[3])}, ${JSON.stringify(at[4] || '')}
${extra}
E.SetGuide(${JSON.stringify(guide)})
stub.advance(2)
local G, first, titled = E.GetGuide(), nil, nil
for i, s in ipairs(G.steps) do
	for _, g in ipairs(s.goals or {}) do
		if g.t == ${JSON.stringify(t)} and E.IsAreaGoal(g) then
			first = first or i
			if not titled and type(s.title) == "string" and s.title:find(${JSON.stringify(title)}, 1, true) == 1 then titled = i end
		end
	end
end
if titled or first then E.Goto(titled or first) end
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
	'smith-get': OPEN({ guide: 'forever/professions/blacksmithing', title: 'Get', t: 'collect', at: [1412, 45.5, 80.5, 'Mulgore', 'Red Cloud Mesa'],
		skills: [[BLACKSMITHING, 'Blacksmithing', 1], [MINING, 'Mining', 20]],
		extra: 'Polestar.Materials.SetWay("forever/professions/blacksmithing", 2835, "gather")' }),
	fishing: OPEN({ guide: 'forever/professions/fishing', title: 'Fish', at: [1412, 44.0, 63.0, 'Mulgore', 'Stonebull Lake'],
		skills: [[356, 'Fishing', 1]] }),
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
	-- Under the minimap (its own disc made clear), clipped to it: the painting is no part of the minimap's frame.
	for _, r in ipairs({ Minimap:GetRegions() }) do
		if tostring(r:GetTexture() or ""):find("pin%-fill") then r:SetAlpha(0) end
	end
	local ground = CreateFrame("Frame", nil, UIParent)
	ground:SetAllPoints(Minimap)
	ground:SetFrameStrata(Minimap:GetFrameStrata())
	ground:SetFrameLevel(math.max(0, Minimap:GetFrameLevel() - 1))
	ground:SetClipsChildren(true)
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
// Where the minimap shots stand: among the step's spawns (the window's and the map's shots stand in the area).
const MM_AT = { 'mulgore-copper': [1412, 52.0, 86.0], 'durotar-herbs': [1411, 44.0, 62.0], skinning: [1412, 48.0, 64.0], 'smith-get': [1412, 52.0, 86.0], fishing: [1412, 44.0, 63.0] };
const MOVE = ([map, x, y]) => `stub.world.moveTo(${map}, ${x}, ${y})
stub.advance(0.5)
Polestar.Nav.layers.Update()
stub.advance(0.5)`;
for (const [name, lua] of Object.entries(CASES)) {
	const map = name === 'durotar-herbs' ? 1411 : 1412;
	shots[`${name}-map`] = { title: `${name}: the world map, every spawn of the step's kinds`, capture: ['WorldMapFrame'], lua: `${look}\n${lua}\n${MAP(map)}` };
	// Fishing's pools: Mulgore has none, the Barrens' coast and oases many.
	if (name === 'fishing') shots[`${name}-map-barrens`] = { title: 'fishing: the Barrens map, every pool', capture: ['WorldMapFrame'], lua: `${look}\n${lua}\n${MAP(1413)}` };
	for (const [tag, s] of [['100', 1], ['064', 0.64]]) {
		shots[`${name}-mm-${tag}`] = {
			title: `${name}: the minimap at UI scale ${s}, the rings over the zone's painting, simulated blips`,
			capture: ['Minimap'], pad: 12, lua: `${look}\n${lua}\n${MOVE(MM_AT[name])}\n${SCALE(s)}\n${GROUND}`,
		};
	}
	// The window at its default width (340) and its narrowest (260), polestar and Atlas: the spawns line keeps one line.
	const ATLAS = `${skins.loadSkin('Polestar_Skins')}\nPolestar.Set("ui.layout", "atlas")\nstub.advance(0.5)`;
	const WIDTH = (w) => `Polestar.Set("ui.width", ${w})\nstub.advance(0.5)\nPolestar.UI.GuideFrame.Layout()\nstub.advance(0.5)`;
	for (const [tag, w] of [['', 340], ['-260', 'Polestar.UI.MIN_WIDTH']]) {
		shots[`${name}-window${tag}`] = { title: `${name}: the guide window on the step (${tag ? 'narrowest' : 'default width'})`, capture: ['PolestarGuideFrame'], lua: `${look}\n${lua}\n${WIDTH(w)}` };
		shots[`${name}-atlas${tag}`] = {
			title: `${name}: the guide window on the step, Atlas (${tag ? 'narrowest' : 'default width'})`, capture: ['PolestarGuideFrame', 'PolestarGuideFrameCards'],
			lua: `${look}\n${ATLAS}\n${lua}\n${WIDTH(w)}`,
		};
	}
	shots[`${name}-compact`] = {
		title: `${name}: the guide window on the step, compact`, capture: ['PolestarGuideFrame'],
		lua: `${look}\n${lua}\nPolestar.Set("ui.compact", true)\nstub.advance(0.5)\nPolestar.UI.GuideFrame.Layout()\nstub.advance(0.5)`,
	};
}
// The arrow on the way to the Mining step's picked area: "Mine Copper Veins in <area>", the step's row's words.
shots['arrow-approach'] = {
	title: 'The arrow on the way to the picked area: the action row\'s words and the place',
	capture: ['PolestarNavArrow'], pad: 30,
	lua: `${look}\n${CASES['mulgore-copper']}\nPolestar.Set("ui.reduceMotion", true)\nstub.advance(2)`,
};
// The arrow resting inside that area (the player in its subzone): the Mining glyph in the dial (Reduce Motion holds
// its swell still) and the roam line, "Roam <area> for Copper Veins" over "Veins show on your minimap".
shots['arrow-rest'] = {
	title: 'The arrow resting in the picked area: the profession\'s glyph, "Roam <area> for …", "Veins show on your minimap"',
	capture: ['PolestarNavArrow'], pad: 30,
	lua: `${look}\n${CASES['mulgore-copper']}\nPolestar.Set("ui.reduceMotion", true)
do
	local t = Polestar.Nav.GetTarget()
	local c = assert(t and t.areaCand, "no area target")
	local w = stub.world
	-- The studio's client has no AreaTable names (C_Map.GetAreaInfo): the area's subzone is named as the game names it.
	local areaInfo = C_Map.GetAreaInfo
	C_Map.GetAreaInfo = function(id) if id == c.aid then return t.place end return areaInfo and areaInfo(id) end
	w.moveTo(c.map, c.x, c.y); play.syncZone()
	w.subzone = t.place or c.area or ""
	stub.advance(1)
	Polestar.Fire("AREA_CHANGED")
	stub.advance(2)
end`,
};
// The journey on the way to the Mining step's picked area from Thunder Bluff: its header names the step in its row's
// words and the place ("To Mine Copper Veins in <area>"), its legs the walks.
shots.journey = {
	title: 'The journey to the picked area from Thunder Bluff: "To Mine Copper Veins in <area>" over its legs',
	capture: ['PolestarGuideFrame'],
	lua: `${look}\n${CASES['mulgore-copper']}
stub.world.moveTo(1456, 37.0, 60.0); play.syncZone()
stub.world.zone, stub.world.subzone = "Thunder Bluff", ""
stub.advance(3)
Polestar.UI.GuideFrame.Layout()
stub.advance(1)`,
};

module.exports = {
	title: 'Node spawn markers: the zone map, the minimap, the window\'s areas and the arrow at rest (node-spawns)',
	character: { race: 'Tauren', cls: 'HUNTER', faction: 'Horde', level: 9, money: 5000 },
	place: { map: 1412, x: 45.5, y: 80.5, zone: 'Mulgore', subzone: 'Red Cloud Mesa' },
	settings: { 'behavior.offerClassQuests': false, 'dungeons.headsUp': false },
	window: [1440, 690],
	stubs: skins.stubs,
	art: skins.art,
	// The kinds' items (their icons mark the zone maps): ores, herbs, leathers, the Barrens' pools' fish; Fishing's row
	// item (Raw Brilliant Smallfish). The professions' spells: the skill lines wear their icons (UI.ProfessionIcon).
	data: { spells: [2575, 2366, 8613, 7620, 2018], items: [2770, 2771, 2835, 2447, 765, 785, 2449, 2318, 2934, 6359, 6256, 6358, 21071, 6522, 6291] },
	capture: ['PolestarGuideFrame'],
	shots,
};
