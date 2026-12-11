'use strict';
// Install (UI/Welcome.lua): every page in every look at the game's UI scales
// 0.64, 1.0 and 1.5, on a new Human Warrior at Northshire Abbey with no guide
// open yet. The pages are Setup (Full Polestar vs Polestar Lite), How you
// level (Guided Routes vs Free Mode), Helpers (four switch tiles), Pick a look
// (the looks beside the preview, the colour scheme, Standard vs Transparent)
// and the last page (You're all set with a row per choice, Start playing).
// The looks are the built-in six and the skin addons in the download
// (skins.js's list, without its variants), each picked as skins.js picks it.
// Shots: <look>-<page>-<scale> (studio install/hearth-look-1.5 ...), and at
// 1.0 <look>-look-gamepad (the gamepad's button names, shown while a gamepad
// is in use), <look>-look-transparent (Transparent window style live preview),
// <look>-lite-look (Polestar Lite's 2-step flow) and <look>-helpers-off.
//
// The UI scale: UIParent at that scale, its size in UI units the screen's
// 1920 x 1080 over it, as the client has it.

const skins = require('./skins');

const LOOKS = { polestar: ['polestar', null], halo: ['halo', null] };
for (const [name, look] of Object.entries(skins.SKINS)) if (!look[2]) LOOKS[name] = look;

const PAGES = ['welcome', 'playstyle', 'helpers', 'route', 'look', 'finish'];
const SCALES = ['0.64', '1.0', '1.5'];

const luaStr = (s) => JSON.stringify(String(s));

// The page opened at UI scale `scale`, after `before` (Lua) has run.
function page(scale, key, before = '') {
	return `local s = ${scale}
UIParent:SetScale(s)
function UIParent:GetWidth() return 1920 / s end
function UIParent:GetHeight() return 1080 / s end
-- The window alone: the arrow and the guide window stay out of its frame.
Polestar.Set("nav.arrow", false)
if PolestarNavArrow then PolestarNavArrow:Hide() end
if PolestarGuideFrame then PolestarGuideFrame:Hide() end
${before}
Polestar.UI.Welcome.Show(${luaStr(key)})
stub.advance(1)
local key, at, count, title = Polestar.UI.Welcome.Page()
return { key = key, step = at .. " of " .. count, title = title, height = PolestarWelcome:GetHeight(), scale = PolestarWelcome:GetScale() }`;
}

// A gamepad in use (Forever's gamepad interface or a pad with the mouse interface).
const GAMEPAD = 'Polestar.Gamepad.IsActive = function() return true end';

// Every skin addon in the download loaded, as an installed client has them,
// so the look page lists them all (Theme.SkinChoices).
const ALL_SKINS = [...new Set(Object.values(LOOKS).map((l) => l[1]).filter(Boolean))].map((f) => skins.loadSkin(f)).join('\n');

const shots = {};
for (const [name, [id, folder, variant]] of Object.entries(LOOKS)) {
	const base = skins.pick(id, folder, variant);
	for (const key of PAGES) {
		for (const scale of SCALES) {
			shots[`${name}-${key}-${scale}`] = { title: `${name}: Install's ${key} page at UI scale ${scale}`, lua: `${base}\n${page(scale, key, key === 'look' ? ALL_SKINS : '')}` };
		}
	}
	shots[`${name}-look-gamepad`] = { title: `${name}: Pick a look with the gamepad's button names`, lua: `${base}\n${page('1.0', 'look', `${ALL_SKINS}\n${GAMEPAD}`)}` };
	shots[`${name}-look-transparent`] = { title: `${name}: Pick a look in Transparent style`, lua: `${base}\n${page('1.0', 'look', `${ALL_SKINS}\nPolestar.Set("ui.style", "transparent")`)}` };
	shots[`${name}-lite-look`] = { title: `${name}: Polestar Lite Look step`, lua: `${base}\n${page('1.0', 'look', `${ALL_SKINS}\nPolestar.Set("ui.mode", "lite")`)}` };
	shots[`${name}-helpers-off`] = { title: `${name}: Helpers with Alerts & Advice off`, lua: `${base}\n${page('1.0', 'helpers', '')}\nPolestarWelcome.Tiles[2]:Click()` };
}

module.exports = {
	title: 'Install: every page in every look at UI scales 0.64, 1.0 and 1.5',
	character: { race: 'Human', cls: 'WARRIOR', faction: 'Alliance', level: 1, money: 0 },
	place: { map: 1429, x: 48.2, y: 42.3, zone: 'Elwynn Forest', subzone: 'Northshire Abbey' },
	settings: {},
	art: skins.art,
	capture: ['PolestarWelcome'],
	pad: 40,
	LOOKS,
	PAGES,
	SCALES,
	shots,
};
