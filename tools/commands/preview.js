'use strict';
// Renders the addon's UI without the game. Each scene runs the REAL Core,
// Theme and UI Lua (loaded through the TOC/XML manifests, as the client does)
// against the test client stub plus tools/preview/stub.lua, with the fake
// Engine and sample guides from tests/lua/stub_ui.lua; the dumped geometry is
// drawn to SVG by tools/preview/render.js.

const fs = require('node:fs');
const path = require('node:path');
const { runAddon } = require('../../tests/helpers/lua');
const { writeCodexPack, sampleCodex } = require('../../tests/helpers/codex');
const { Font } = require('../preview/font');
const { svg, compose, TextureCache } = require('../preview/render');
const { header } = require('../lib/generated');

const { ROOT } = require('../lib/paths');
const ADDON = path.join(ROOT, 'addon', 'Polestar');
const OUT = path.join(ROOT, 'docs', 'preview');
const PREVIEW_HEADER = header('svg', 'preview', "the addon's Lua and the client stubs in tests/lua");
const FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Gear/Gear.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml'];
// Install's Targeting and Helpers pages show only with QoL loaded (the settings they write).
const WELCOME_FILES = [...FILES, 'QoL/QoL.xml'];
// The route lines loaded before the UI, for the ground trail scenes.
const WELCOME_ROUTE_FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Maps/FlightPaths.lua', 'Maps/RouteStrokes.lua', 'Maps/RouteSparkle.lua', 'Maps/RouteLines.lua', ...FILES.slice(2)];
// The reward panel scenes also run QoL, which owns the marks.
const REWARD_FILES = [...FILES, 'QoL/QoL.xml'];

// Gear sample data, written for the preview (names and numbers are samples,
// not taken from any addon): a Human warrior at 6 in Northshire, a few
// leveling items with quest, drop and craft sources, the reward choices of
// "Kobold Camp Cleanup" (7) and "Wolves Across the Border" (33).
const GEAR_SETUP = `local W = stub.world or {}
UnitRace = function() return "Human", "Human", 1 end
UnitFactionGroup = function() return "Alliance", "Alliance" end
UnitLevel = function() return 6 end
UnitClass = function() return "Warrior", "WARRIOR", 1 end
local worn = { [1] = "item:9150", [5] = "item:9151", [7] = "item:9152" }
GetInventoryItemLink = function(unit, slot) return worn[slot] end
local G = Polestar.Gear
Polestar.ItemDB.Register({ schema = 1, build = "preview" }, {
	[9150] = "1 4 1 1 4 2 armor20", [9151] = "5 4 1 1 4 2 armor40", [9152] = "7 4 1 1 4 2 armor30",
	[9101] = "5 8 5 2 4 3 str3 sta2 armor90", [9102] = "5 8 5 2 4 1 int3 spi2 armor25", [9103] = "7 7 5 1 4 3 armor70",
	[9104] = "13 9 6 2 2 7 str2 dmin7 dmax13 speed2200", [9105] = "16 8 5 2 4 1 sta2 armor12", [9106] = "10 9 7 2 4 3 str2 armor55",
	[9107] = "8 7 4 1 4 2 agi1 armor35",
})
Polestar.ItemDB.RegisterLeveling({ source = "preview" }, {
	professions = { "Alchemy", "Blacksmithing", "Enchanting", "Engineering", "Leatherworking", "Tailoring" },
	names = { [9101] = "Militia Chain Vest", [9102] = "Acolyte's Robe", [9103] = "Kobold Mining Leggings", [9104] = "Northshire Shortsword",
		[9105] = "Woolen Cape", [9106] = "Gauntlets of the Watch", [9107] = "Tracker's Boots" },
	src = { [9101] = "q7", [9102] = "q7", [9103] = "q7", [9104] = "d257x84z12", [9105] = "c2397p6s75", [9106] = "q33", [9107] = "q33" },
	race = {},
	quests = { [7] = "6 3 1 12 0 0 0|9101,9102,9103||Kobold Camp Cleanup", [33] = "7 4 1 12 0 0 0|9106,9107||Wolves Across the Border" },
	npcs = { [257] = "Kobold Worker" },
	zones = { [12] = "Elwynn Forest" },
})
G.RefreshPlayer()`;

// The client's reward panel for quest 7's choices, drawn in flat colours (the
// preview has no client art): QuestInfo's choice buttons as
// LargeQuestRewardItemButtonTemplate lays them out (147×41, a 39px icon at the
// top left with its quality border, the name slot beside it; two to a row,
// 1px apart), on parchment. QoL's marks are drawn by the real QoL/Rewards.lua;
// sell prices are samples. Runs after GEAR_SETUP.
const REWARD_PANEL = `local QoL = Polestar.QoL
local PRICE = { [9101] = 45, [9102] = 38, [9103] = 52, [9104] = 60 }
QoL.Client.SellPrice = function(item) return PRICE[tonumber(tostring(item):match("item:(%d+)") or item)] end
local CHOICES = { 9101, 9102, 9103, 9104 }
local NAMES = { [9101] = "Militia Chain Vest", [9102] = "Acolyte's Robe", [9103] = "Kobold Mining Leggings", [9104] = "Northshire Shortsword" }
local QUALITY = { [9101] = { 0.12, 1, 0 }, [9102] = { 0.12, 1, 0 }, [9103] = { 1, 1, 1 }, [9104] = { 0.12, 1, 0 } }
local ICON = { [9101] = { 0.36, 0.38, 0.42 }, [9102] = { 0.42, 0.3, 0.5 }, [9103] = { 0.45, 0.36, 0.24 }, [9104] = { 0.5, 0.52, 0.56 } }
GetNumQuestChoices = function() return #CHOICES end
GetQuestItemInfo = function(kind, i) local id = CHOICES[i]; return NAMES[id], 0, 1, 2, true, id end
GetQuestItemLink = function(kind, i) local id = CHOICES[i]; return id and "item:" .. id end
GetQuestMoneyToGet = function() return 0 end
local P = CreateFrame("Frame", "QuestInfoRewardsFrame", UIParent)
P:SetSize(318, 134)
P:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
local paper = P:CreateTexture(nil, "BACKGROUND")
paper:SetAllPoints()
paper:SetColorTexture(0.86, 0.78, 0.6, 1)
local head = P:CreateFontString(nil, "ARTWORK")
Polestar.Theme.Font(head, "heading")
head:SetTextColor(0.24, 0.16, 0.06, 1)
head:SetPoint("TOPLEFT", P, "TOPLEFT", 12, -12)
head:SetText("Choose your reward:")
P.RewardButtons = {}
for i, id in ipairs(CHOICES) do
	local b = CreateFrame("Button", nil, P)
	b:SetSize(147, 41)
	b:SetPoint("TOPLEFT", P, "TOPLEFT", 12 + ((i - 1) % 2) * 148, -36 - math.floor((i - 1) / 2) * 43)
	b.Icon = b:CreateTexture(nil, "BACKGROUND")
	b.Icon:SetSize(39, 39)
	b.Icon:SetPoint("TOPLEFT", b, "TOPLEFT", 0, 0)
	b.Icon:SetColorTexture(ICON[id][1], ICON[id][2], ICON[id][3], 1)
	local slot = b:CreateTexture(nil, "BACKGROUND")
	slot:SetPoint("TOPLEFT", b.Icon, "TOPRIGHT", 0, -2)
	slot:SetSize(106, 35)
	slot:SetColorTexture(0.2, 0.15, 0.1, 0.88)
	local edge = CreateFrame("Frame", nil, b)
	edge:SetAllPoints(b.Icon)
	Polestar.Theme.Border(edge, QUALITY[id][1], QUALITY[id][2], QUALITY[id][3], 1)
	b.Name = b:CreateFontString(nil, "BORDER")
	Polestar.Theme.Font(b.Name, "label")
	b.Name:SetTextColor(1, 1, 1, 1)
	b.Name:SetPoint("LEFT", slot, "LEFT", 8, 0)
	b.Name:SetWidth(92)
	b.Name:SetJustifyH("LEFT")
	b.Name:SetText(NAMES[id])
	b.type, b.objectType = "choice", "item"
	b:SetID(i)
	P.RewardButtons[i] = b
end
QoL.Rewards.OnQuestComplete()`;

// The game's XP bar (Blizzard_StatusTrackingBar), drawn in flat colours (the
// preview has no client art): StatusTrackingBarManager's main container
// (571×17) with its experience bar (565×11) filled to `fill`, over a strip
// of the world. QoL/XPMark.lua draws the guide's level on it: a level 6
// character whose guide's next `level` goal is `target`.
function xpBarScene(target, fill) {
	return `UnitLevel = function() return 6 end
GetMaxPlayerLevel = function() return 60 end
Polestar.Engine.LevelTarget = function(level) if ${target} > level then return ${target}, 1 end end
StatusTrackingBarInfo = { BarsEnum = { None = -1, Reputation = 1, Honor = 2, Artifact = 3, Experience = 4, Azerite = 5, HouseFavor = 6 } }
local M = CreateFrame("Frame", "StatusTrackingBarManager", UIParent)
M:SetSize(611, 41)
M:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
local world = M:CreateTexture(nil, "BACKGROUND")
world:SetAllPoints()
world:SetColorTexture(0.16, 0.18, 0.15, 1)
local C = CreateFrame("Frame", "MainStatusTrackingBarContainer", M)
C:SetSize(571, 17)
C:SetPoint("BOTTOM", M, "BOTTOM", 0, 8)
local art = C:CreateTexture(nil, "BACKGROUND")
art:SetAllPoints()
art:SetColorTexture(0.08, 0.07, 0.06, 1)
local bar = CreateFrame("Frame", nil, C)
bar:SetSize(565, 11)
bar:SetPoint("BOTTOMLEFT", C, "BOTTOMLEFT", 3, 3)
bar.StatusBar = CreateFrame("StatusBar", nil, bar)
bar.StatusBar:SetAllPoints(bar)
local fillTex = bar.StatusBar:CreateTexture(nil, "ARTWORK")
fillTex:SetPoint("TOPLEFT", bar.StatusBar, "TOPLEFT", 0, 0)
fillTex:SetSize(565 * ${fill}, 11)
fillTex:SetColorTexture(0.35, 0.2, 0.62, 1)
bar.OverlayFrame = CreateFrame("Frame", nil, bar)
bar.OverlayFrame:SetAllPoints(bar)
C.bars = { [4] = bar }
M.barContainers = { C }
Polestar.QoL.XPMark.Refresh()`;
}

// The XP bar's completed quest XP (QoL/QuestXP.lua): four quests ready to hand in at level 54, 41,000 of 112,800 XP;
// Blackrock Depths' two left out from the bar's right-click menu. open: "menu" (right-clicked) or "tooltip" (hovered).
function questXPScene(open) {
	return `${xpBarScene(55, 0.36)}
UnitLevel = function() return 54 end
local ids = { 4136, 4201, 3981, 4241 }
local titles = { [4136] = "Ribbly Screwspigot", [4201] = "The Love Potion", [3981] = "Commander Gor'shak", [4241] = "Marshal Windsor" }
local rewards = { [4136] = 5450, [4201] = 5450, [3981] = 4350, [4241] = 5450 }
C_QuestLog = C_QuestLog or {}
UnitXP = function() return 41000 end
UnitXPMax = function() return 112800 end
C_QuestLog.GetNumQuestLogEntries = function() return #ids end
C_QuestLog.GetInfo = function(i) return { questID = ids[i], title = titles[ids[i]] } end
C_QuestLog.IsOnQuest = function(id) return titles[id] ~= nil end
C_QuestLog.ReadyForTurnIn = function(id) return titles[id] ~= nil end
C_QuestLog.GetTitleForQuestID = function(id) return titles[id] end
C_QuestLog.GetQuestObjectives = function() return {} end
GetQuestLogRewardXP = function(id) return rewards[id] end
GetAppropriateTooltip = function() return GameTooltip end
local bar = StatusTrackingBarManager.barContainers[1].bars[4]
local P = Polestar.QoL.QuestXP
Polestar.QoL.QuestXP.frame = nil
P.Refresh()
P.frame:SetSize(565, 11)
Polestar.QoL.XPMark.Refresh()
P.SetCounted(3981, false); P.SetCounted(4241, false)
${open === 'menu' ? 'stub.RunScript(bar, "OnMouseUp", "RightButton")' : 'preview.enableTooltips(); stub.RunScript(bar, "OnEnter")'}`;
}

const FONT_FILES = ['OpenSans-Regular.ttf', 'OpenSans-Bold.ttf', 'Inter-Regular.ttf', 'Inter-Medium.ttf', 'Inter-SemiBold.ttf', 'FiraSans-Regular.ttf', 'FiraSans-Medium.ttf', 'FiraSans-SemiBold.ttf'];
// Fonts the preview cannot ship (EllesmereUI's, the client's) are set in the
// nearest Inter weight; widths are measured in the same face that is drawn.
const FALLBACK = 'Inter-Medium.ttf';

// A skin's own fonts (docs/SKINS-API.md: `font = { regular = path, ... }`
// under a skin addon's Fonts/: Polestar's own in addon/Polestar_Skins/Skins/<skin>/Fonts,
// another's in addon/Polestar_Skin_*/Fonts) are measured and drawn too, by file name.
function skinFonts() {
	const out = [];
	const dir = path.join(ROOT, 'addon');
	const own = path.join(dir, 'Polestar_Skins', 'Skins');
	const homes = [
		...(fs.existsSync(own) ? fs.readdirSync(own).map((s) => path.join(own, s)) : []),
		...fs.readdirSync(dir).filter((f) => f.startsWith('Polestar_Skin_')).map((f) => path.join(dir, f)),
	];
	for (const home of homes) {
		const fontsDir = path.join(home, 'Fonts');
		if (!fs.existsSync(fontsDir)) continue;
		for (const f of fs.readdirSync(fontsDir)) if (/\.ttf$/i.test(f)) out.push([f, path.join(fontsDir, f)]);
	}
	return out;
}

function loadFonts() {
	const fonts = {};
	for (const f of FONT_FILES) fonts[f] = new Font(path.join(ADDON, 'Media', 'Fonts', f));
	for (const [f, file] of skinFonts()) fonts[f] = fonts[f] || new Font(file);
	Object.defineProperty(fonts, 'files', { value: Object.keys(fonts), enumerable: false });
	return new Proxy(fonts, { get: (t, k) => t[k] || t[FALLBACK] });
}

// Advance widths (em) for every code point the UI can plausibly show, and
// `extra` ones (tools/preview/fit.js: the translations' scripts).
function metricsLua(fonts, extra = []) {
	const cps = [];
	for (let c = 32; c < 127; c++) cps.push(c);
	for (let c = 0xa0; c < 0x180; c++) cps.push(c);
	cps.push(0x2013, 0x2014, 0x2018, 0x2019, 0x201c, 0x201d, 0x2026, 0x2022, 0x00b7, 0x00d7, 0x2192);
	for (const c of extra) if (!cps.includes(c)) cps.push(c);
	const parts = (fonts.files || FONT_FILES).map((file) => {
		const f = fonts[file];
		const adv = cps.map((c) => `[${c}]=${f.advanceEm(c).toFixed(5)}`).join(',');
		return `[${JSON.stringify(file)}]={upm=${f.upm},fallback=${f.advanceEm(0x6e).toFixed(5)},adv={${adv}}}`;
	});
	return `preview = { metrics = { ${parts.join(',')} }, fallbackFont = ${JSON.stringify(FALLBACK)} }`;
}

// Scenes: Lua run after the fakes are installed and the player logged in.
// Each panel is one run; `roots` names the frames to draw.
const GUIDE = ['PolestarGuideFrame'];
const OPTIONS = ['PolestarOptions'];
const PICKER = ['PolestarPicker'];
// Lookup scenes run the real Search, Codex and Lookup runtime over the
// synthetic Codex pack of tests/fixtures/codex/sample.json (panel.codex: the
// stubbed client loads it when asked, as the game does; without it the pack
// is missing). The character: a level 60 Night Elf hunter in Dolanaar, and a
// stand-in for Nav's travel estimate (a run on one map, a long trip across).
const HUNTER = `uistub.player.level, uistub.player.race, uistub.player.class = 60, "NightElf", "HUNTER"`;
function lookupScene(script, player = HUNTER) {
	return `${player}
Polestar.Compat.GetPlayerMapPosition = function() return 1438, 55.6, 52.4 end
Polestar.Nav.EstimateTravel = function(from, to)
	if from.map ~= to.map then return 1500 end
	return math.sqrt((from.x - to.x) ^ 2 + (from.y - to.y) ^ 2) * 9
end
${script}`;
}
// The sample Codex, plus one mount of Era vendor stock retired in Forever
// (codex build marks such stock `status: "retired"`), for the scenes only.
function previewCodex() {
	const codex = sampleCodex();
	codex.items['12302'] = {
		id: 12302, name: 'Reins of the Frostsaber', quality: 4, kind: 'mount', spell: 16056, reqLevel: 60, status: 'retired',
		repFaction: null, repStanding: null, reqSkill: null, reqSkillRank: null,
		sources: [{ type: 'vendor', npc: 4730, cost: 1000000, from: ['pfquest'] }],
	};
	return codex;
}
let codexPack = null;
function codexStub() {
	if (!codexPack) codexPack = writeCodexPack(previewCodex());
	return codexPack.stubLua;
}
// The guide menu's levels chip (panel.levels): the sample Codex with the
// sample Elwynn guide's turn-ins (stub_ui.lua: quests 783, 7, 33) at the XP
// the tools take for a typical quest of their level (tools/lib/game/xp.js
// baseQuestXp), not their real rewards, and its kill goals' mobs.
let levelsPack = null;
function levelsStub() {
	if (!levelsPack) {
		const { baseQuestXp } = require('../lib/game/xp');
		const codex = previewCodex();
		const quest = (id, title, level) => {
			codex.quests[id] = { ...codex.quests[33], id, title, level, minLevel: 1, objectives: [], xp: baseQuestXp(level) };
		};
		quest(783, 'A Threat Within', 1);
		quest(7, 'Kobold Camp Cleanup', 2);
		quest(33, 'Wolves Across the Border', 6);
		// The guide's two kill goals' mobs, at sample levels.
		const npc = (id, name, level) => {
			codex.npcs[id] = { id, name, level, levelMax: null, faction: null, rare: false, elite: false, boss: false, instance: null, roles: [], loot: [], spawns: [] };
		};
		npc(6, 'Kobold Vermin', 2);
		npc(257, 'Kobold Worker', 4);
		levelsPack = writeCodexPack(codex);
	}
	return levelsPack.stubLua;
}
// A level 4 Human, 1,800 of 2,100 XP into the level, Elwynn Forest selected
// and its levels chip hovered.
const LEVELS = `uistub.player.xp, uistub.player.xpMax = 1800, 2100
Polestar.UI.ShowPicker(); Polestar.UI.Picker.Select(uistub.elwynn)
Polestar.UI.LevelTip.Show(Polestar.UI.Picker.details.XP)`;
// Dungeons scenes (panel.dungeons): the synthetic fixture
// tests/fixtures/codex/dungeons.json (game names, sample numbers: Wailing
// Caverns with its quests and bosses, the Deadmines, a Forever dungeon with
// nothing known) as a Codex pack carrying Dungeons1.lua, loaded when the
// section asks. POLESTAR_DUNGEONS_PACK: a Dungeons1.lua built by `codex build`
// (local, never committed) used instead of the fixture's; it needs
// POLESTAR_CLIENT_ART, so those renders land outside the repository.
// POLESTAR_CODEX_DIR: a whole Polestar_Codex folder built by `forge data codex`
// (local, never committed), loaded instead of both, so a pick-up or hand-in
// guide shows the real quests, NPCs and places; same rule for the renders.
const DUNGEONS_PACK = process.env.POLESTAR_DUNGEONS_PACK || null;
const CODEX_DIR = process.env.POLESTAR_CODEX_DIR || null;
let dungeonsPack = null;
// The stubbed client loads `dir`'s files, in its TOC's order, when the Codex is asked for.
function codexDirStub(dir) {
	const toc = fs.readFileSync(path.join(dir, 'Polestar_Codex.toc'), 'utf8');
	const files = toc.split(/\r?\n/).map((l) => l.trim()).filter((l) => l && !l.startsWith('#')).map((f) => JSON.stringify(path.join(dir, f.replace(/\\/g, '/'))));
	return `do
  local __codexFiles = { ${files.join(', ')} }
  local __load = C_AddOns.LoadAddOn
  function C_AddOns.LoadAddOn(name)
    if name ~= "Polestar_Codex" then return __load(name) end
    if not stub.addonsLoaded[name] then
      for _, f in ipairs(__codexFiles) do dofile(f) end
      stub.addonsLoaded[name] = true
    end
    return true, nil
  end
end`;
}
function dungeonsStub() {
	if (CODEX_DIR) return codexDirStub(CODEX_DIR);
	if (!dungeonsPack) {
		const { buildJournal, emitJournal } = require('../lib/codex/journal');
		const f = JSON.parse(fs.readFileSync(path.join(ROOT, 'tests', 'fixtures', 'codex', 'dungeons.json'), 'utf8'));
		const files = DUNGEONS_PACK ? [{ name: 'Dungeons1.lua', text: fs.readFileSync(DUNGEONS_PACK, 'utf8') }] : emitJournal(buildJournal(f.inputs, f.codex));
		dungeonsPack = writeCodexPack(f.codex, { extraFiles: files });
	}
	return dungeonsPack.stubLua;
}
// The character: a level 20 Tauren druid in the Barrens. The client's quest
// difficulty colours (Blizzard_FrameXMLBase/Constants.lua), and a quest
// state for a few quests: one done, one in the log, one ready to turn in.
const DUNGEONS_SETUP = `uistub.player.level, uistub.player.race, uistub.player.class, uistub.player.faction = 20, "Tauren", "DRUID", "Horde"
OpenWorldMap = OpenWorldMap or function() end
UnitRace = function() return "Tauren", "Tauren", 6 end
UnitFactionGroup = function() return "Horde", "Horde" end
UnitLevel = function() return 20 end
QuestDifficultyColors = {
	impossible = { r = 1, g = 0.1, b = 0.1 }, verydifficult = { r = 1, g = 0.5, b = 0.25 }, difficult = { r = 1, g = 0.82, b = 0 },
	standard = { r = 0.25, g = 0.75, b = 0.25 }, trivial = { r = 0.5, g = 0.5, b = 0.5 },
}
local done, log, ready = { [1490] = true, [870] = true }, { [914] = true }, { [1486] = true }
Polestar.Compat.IsQuestCompleted = function(id) return done[id] or false end
Polestar.Compat.IsOnQuest = function(id) return (log[id] or ready[id]) and true or false end
Polestar.Compat.IsQuestReadyForTurnIn = function(id) return ready[id] or false end
Polestar.Compat.GetPlayerMapPosition = function() return 1413, 51, 30 end`;
function dungeonsScene(script) {
	return `${clientArtLua()}${DUNGEONS_SETUP}\nPolestar.UI.ShowPicker()\nlocal DS = Polestar.UI.DungeonsSection\n${script}`;
}
// Rares scenes (panel.rares): the sample Codex plus a few Elwynn Forest and
// Teldrassil rares and a treasure (names from the game; levels, places and
// loot are sample numbers written for the preview, not taken from any addon),
// with the Rares files loaded after the UI. A level 10 Human in Elwynn
// Forest, near the vineyard; three sightings in this realm's history.
let raresPack = null;
function raresStub() {
	if (!raresPack) {
		const c = sampleCodex();
		const rare = (id, name, level, map, x, y, loot, extra = {}) => {
			c.npcs[id] = { id, name, level, levelMax: null, faction: null, rare: true, elite: false, boss: false, instance: null, roles: [], loot, spawns: [{ map, x, y, f: 'e' }], ...extra };
		};
		c.npcs[61].loot = [1933, 2589, 2933, 750];
		c.npcs[61].spawns.push({ map: 1429, x: 79.8, y: 69.1, f: 'e' });
		rare(99, 'Morgaine the Sly', 10, 1429, 30.4, 64.5, [2589]);
		rare(100, 'Gruff Swiftbite', 12, 1429, 26.1, 93.2, [750, 2589]);
		rare(471, 'Mother Fang', 10, 1429, 62.1, 50.3, [2589], { elite: true });
		rare(472, 'Fedfennel', 12, 1429, 69.3, 79.6, [2589]);
		rare(79, 'Narg the Taskmaster', 10, 1429, 78.9, 56.2, [2589, 750]);
		rare(14428, 'Uruson', 7, 1438, 49.6, 23.4, [2589]);
		c.items[2589] = { id: 2589, name: 'Linen Cloth', quality: 1, kind: 'item', spell: null, reqLevel: null,
			sources: [61, 99, 100, 471, 472, 79].map((npc) => ({ type: 'drop', npc, chance: 22, from: ['pfquest'] })) };
		c.items[1933].sources[0].chance = 8.5;
		c.objects[2843].loot = [1179, 2589];
		raresPack = writeCodexPack(c);
	}
	return raresPack.stubLua;
}
const RARES_SETUP = `uistub.player.level = 10
UnitLevel = function() return 10 end
Polestar.Compat.GetPlayerMapPosition = function() return 1429, 86.5, 76.8 end
local R = Polestar.Rares
local now = GetServerTime()
R.Record({ kind = "rare", id = 61, name = "Thuros Lightfingers", level = 11, source = "vignette" }, { map = 1429, x = 89.2, y = 79.1 }, now - 2 * 3600, true)
R.Record({ kind = "rare", id = 471, name = "Mother Fang", level = 10, source = "nameplate" }, { map = 1429, x = 62.4, y = 50.1 }, now - 26 * 3600, true)
R.Record({ kind = "treasure", id = 2843, name = "Battered Chest", source = "vignette" }, { map = 1429, x = 79.6, y = 55.7 }, now - 3 * 86400, false)
Polestar.Codex.Load()`;
function raresScene(script) {
	return `${clientArtLua()}${RARES_SETUP}\n${script}`;
}
const RARES_FILES = [...FILES, 'Rares/Rares.xml'];
// The founder's card needs QoL's buttons for its Target button (Buttons.FounderMacro).
const FOUNDER_FILES = [...FILES, 'QoL/QoL.xml', 'Rares/Rares.xml'];
// Free mode scenes (panel.free): the synthetic Codex the Free mode addontests
// use (tests/fixtures/codex/free-mode.json: Hale's Reach and Merrow Fields) and
// a quest log of six quests in it, three ready to hand in (two of them to
// Marshal Hale) and three under way: a level 20 Human Warrior at Marshal
// Hale's camp. Free mode's folder loads as the page shows.
let freePack = null;
function freeStub() {
	if (!freePack) freePack = writeCodexPack(JSON.parse(fs.readFileSync(path.join(ROOT, 'tests', 'fixtures', 'codex', 'free-mode.json'), 'utf8')));
	return freePack.stubLua;
}
const FREE_SETUP = `uistub.player.level, uistub.player.race, uistub.player.class, uistub.player.faction = 20, "Human", "WARRIOR", "Alliance"
UnitRace = function() return "Human", "Human", 1 end
UnitFactionGroup = function() return "Alliance", "Alliance" end
UnitLevel = function() return 20 end
local K = Polestar.Compat
local HELD = { 7003, 7001, 7007, 7002, 7004, 7101 }
local TITLE = { [7001] = "Gnoll Trouble", [7002] = "Boar Hunt", [7003] = "Lurkers in the Marsh", [7004] = "Ogre Menace", [7007] = "Gnoll Bounty", [7101] = "Merrow's Errand" }
local LEVEL = { [7001] = 20, [7002] = 21, [7003] = 19, [7004] = 26, [7007] = 20, [7101] = 20 }
local READY = { [7001] = true, [7007] = true, [7101] = true }
local OBJ = {
	[7002] = { { text = "Boar Tusk: 2/4", numFulfilled = 2, numRequired = 4, finished = false } },
	[7003] = { { text = "Marsh Lurker slain: 1/6", numFulfilled = 1, numRequired = 6, finished = false } },
	[7004] = { { text = "Highland Ogre slain: 0/3", numFulfilled = 0, numRequired = 3, finished = false } },
}
K.GetLogQuests = function() return HELD end
K.IsOnQuest = function(id) return TITLE[id] ~= nil end
K.GetQuestTitle = function(id) return TITLE[id] end
K.GetQuestLevel = function(id) return LEVEL[id] end
K.IsQuestReadyForTurnIn = function(id) return READY[id] == true end
K.GetQuestObjectives = function(id) return OBJ[id] or {} end
K.ObjectiveLabel = function(text) return ((text or ""):gsub("%s*:%s*%d+%s*/%s*%d+%s*$", "")) end
-- The fixture's maps are 2,000 yards across (20 a map percent), Merrow Fields 3,000 yards east of Hale's Reach.
K.MapToWorld = function(map, x, y) if not (map and x and y) then return nil end return 1, x * 20 + (map == 9002 and 3000 or 0), y * 20 end
K.GetPlayerLevel = function() return 20 end
QuestDifficultyColors = { impossible = { r = 1, g = 0.1, b = 0.1 }, verydifficult = { r = 1, g = 0.5, b = 0.25 }, difficult = { r = 1, g = 0.82, b = 0 },
	standard = { r = 0.25, g = 0.75, b = 0.25 }, trivial = { r = 0.5, g = 0.5, b = 0.5 } }
K.GetPlayerMapPosition = function() return 9001, 50, 50 end
local MAPS = { [9001] = "Hale's Reach", [9002] = "Merrow Fields" }
K.MapName = function(id) return MAPS[id] end
Polestar.Free.Load()`;
function freeScene(script) {
	return `${FREE_SETUP}\nPolestar.UI.ShowPicker()\n${script}`;
}
// Free mode on (its tab stands in for the Engine's), Ogre Menace left out,
// turning it off goes back to the leveling guide.
const FREE_ON = `Polestar.Free.LeaveOut(7004, true); Polestar.Free.IsOn = function() return true end; Polestar.Free.ReturnTitle = function() return "Hillsbrad Foothills (20-25)" end`;
// The Free mode section on one of its pages: "main", "quests" or "about".
const freePage = (page) => `Polestar.UI.ShowFreeMode("${page}")`;
// The guide window in Free mode: a leveling tab and Free mode's, its first
// step the two hand-ins at Marshal Hale with why they come first, and the
// line Free mode's start shows once.
const FREE_TAB = `local U = uistub.guides
local map = U[uistub.elwynn].zone
U["lookup/free/log"] = { id = "lookup/free/log", pack = "lookup", title = "Free mode", category = "Lookup", steps = {
	{ title = "Marshal Hale", chosen = "Why first: 2 hand-ins at one stop \\194\\183 most XP for the trip", goals = {
		{ t = "turnin", verb = "Turn in", subject = "Gnoll Trouble", subjectKind = "quest", quest = 7001, npc = 5001, npcName = "Marshal Hale", map = map, x = 48.9, y = 41.6, status = "active" },
		{ t = "turnin", verb = "Turn in", subject = "Gnoll Bounty", subjectKind = "quest", quest = 7007, npc = 5001, npcName = "Marshal Hale", map = map, x = 48.9, y = 41.6, status = "pending" },
	} },
	{ title = "Boar Hunt", goals = { { t = "note", text = "Step 2", status = "pending" } } },
} }
uistub.openTabs({ { uistub.elwynn, 3 }, { "lookup/free/log", 1 } }, 2)
Polestar.Fire("FREE_MODE", true)`;
// The Characters scene (panel.alts): three characters of this account, the
// one playing live and two as of their last logout (names, places and
// numbers are samples written for the preview).
const ALTS_SETUP = `uistub.player.level = 18
UnitLevel = function() return 18 end
UnitName = function() return "Ana" end
UnitClass = function() return "Mage", "MAGE", 8 end
UnitRace = function() return "Night Elf", "NightElf", 4 end
GetXPExhaustion = function() return 1840 end
IsResting = function() return false end
UnitXP = function() return 2480 end
UnitXPMax = function() return 4000 end
GetZoneText = function() return "Darkshore" end
GetBindLocation = function() return "Auberdine" end
GetMoney = function() return 124000 end
local now = GetServerTime()
local chars = PolestarDB.alts or { chars = {} }
PolestarDB.alts = chars
chars.chars["Bram-Test Realm"] = { key = "Bram-Test Realm", name = "Bram", realm = "Test Realm", class = "WARRIOR", race = "Dwarf", faction = "Alliance",
	level = 31, xp = 5200, xpMax = 14600, rested = 6100, resting = true, zone = "Ironforge", bind = "Ironforge", money = 482300, seen = now - 5 * 3600,
	profs = { [164] = 187, [186] = 201, [185] = 140 }, tabs = { { id = "g", title = "Wetlands (20-25)", step = 9, count = 40 } }, active = 1 }
chars.chars["Cira-Test Realm"] = { key = "Cira-Test Realm", name = "Cira", realm = "Test Realm", class = "PRIEST", race = "Human", faction = "Alliance",
	level = 9, xp = 300, xpMax = 1800, rested = 400, zone = "Westfall", bind = "Sentinel Hill", money = 12900, seen = now - 3 * 86400, profs = {} }
Polestar.Engine.GetTabs = function() return { { guideId = "g", title = "Darkshore (16-21)", stepIndex = 16, stepCount = 43 } }, 1 end
Polestar.Alts.Write()`;
function altsScene(script) {
	return `${clientArtLua()}${ALTS_SETUP}\n${script}`;
}
const ALTS_FILES = [...FILES, 'Alts/Alts.xml'];
const TOAST = ['PolestarRareToast'];
// The notice the guide window puts up the first time it hides in an instance
// (UI/GuideFrame.lua's hint, Nav/Alerts.lua's banner): the real Nav and UI
// against the world stub, with the minimap button on or off and the toggle's
// key bound or not.
const HINT = ['PolestarAlert'];
const HINT_FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Maps/Maps.xml', 'UI/UI.xml'];
function hintScene(button, key) {
	return `Polestar.Set("maps.minimapButton", ${button})
function GetBindingKey(action) if action == "POLESTAR_TOGGLE" then return ${key ? JSON.stringify(key) : 'nil'} end end
function GetBindingText(key) return (key:gsub("CTRL", "Ctrl"):gsub("SHIFT", "Shift")) end
Polestar.Nav.alerts.ShowNotice(Polestar.L["Polestar is hidden here"], Polestar.UI.GuideFrame.HowToShow(), 12)`;
}
// The guide menu's sample library: pitches, pros and cons on a few guides,
// Westfall on its real map (art with POLESTAR_CLIENT_ART), and leveling
// guides past 30 so the folders show the bands. Pitches written for the
// preview, not taken from any guide; ids, titles and levels are the shipped
// guides'.
const PICKER_SETUP = `local U = uistub.guides
local function about(id, pitch, pros, cons) local g = U[id]; g.pitch, g.pros, g.cons = pitch, pros, cons end
about("forever/alliance/human/01-elwynn-forest", "From Northshire Abbey down to Goldshire and the farms around it: short runs, an inn at the crossroads, and Westfall waiting to the west.",
	{ "Every quest giver within a short walk of Goldshire", "The inn is on the way to everything" }, { "Busy at peak hours" })
about("forever/alliance/02-westfall", "Farmland overrun by the Defias Brotherhood, with Sentinel Hill at its heart and the Deadmines at the end.",
	{ "A compact zone: most camps sit near Sentinel Hill", "Leads straight into the Deadmines", "A flight path at Sentinel Hill" }, { "Long walks to the coast", "Harvest Watchers crowd the fields" })
-- Where Engine.GuideFocus puts each guide, found the Engine's way: the first
-- goal on the guide's zone map, of its step when a tab has it open, else of
-- the guide (the guide's own percent: the stub Compat converts no frames).
-- The sample Westfall has no goals; its start is the guide file's.
local START = { ["forever/alliance/02-westfall"] = { 57, 47.17 } }
local function onZone(g, step)
	for _, goal in ipairs(step and step.goals or {}) do
		if goal.map == g.zone and goal.x and goal.y then return goal.x, goal.y end
	end
end
Polestar.Engine.GuideFocus = function(id)
	local g = U[id]
	if not g then return nil end
	for _, t in ipairs((Polestar.Engine.GetTabs())) do
		if t.guideId == id and t.stepIndex then
			local x, y = onZone(g, g.steps[t.stepIndex])
			if x then return x, y end
		end
	end
	if START[id] then return START[id][1], START[id][2] end
	for _, step in ipairs(g.steps) do
		local x, y = onZone(g, step)
		if x then return x, y end
	end
end
local function add(id, title, faction, lo, hi, zoneName, zone, n)
	local steps = {}
	for i = 1, n or 30 do steps[i] = { title = title .. " " .. i, goals = { { t = "note", text = "Step " .. i, status = "pending" } } } end
	U[id] = { id = id, title = title, faction = faction, minLevel = lo, maxLevel = hi, category = "Leveling", zone = zone or 0, zoneName = zoneName, steps = steps }
	table.insert(uistub.order, id)
end
add("forever/alliance/30-40/02-desolace", "Desolace", "Alliance", 31, 34, "Desolace", 1443)
add("forever/alliance/30-40/04-stranglethorn-vale", "Stranglethorn Vale", "Alliance", 34, 38, "Stranglethorn Vale", 1434)
add("forever/alliance/40-50/04-tanaris", "Tanaris", "Alliance", 45, 47, "Tanaris", 1446)
add("forever/horde/30-40/01-desolace", "Desolace & Hillsbrad Foothills", "Horde", 30, 33, "Desolace", 1443)
-- The Horde road from Durotar through the Barrens: compiled guides frozen in
-- tests/fixtures/preview/guides.lua, so the facts (quests, zones, the guide
-- after it) are real ones and a recompile of the shipped guides leaves the
-- renders alone. They replace the samples of the same id.
do
	local register, defs = Polestar.RegisterGuide, {}
	Polestar.RegisterGuide = function(def) defs[def.id] = def end
	dofile("tests/fixtures/preview/guides.lua")
	Polestar.RegisterGuide = register
	for _, rel in ipairs({ "orc-troll/01-durotar", "orc-troll/02-the-barrens", "02-the-barrens", "03-silverpine-forest", "04-the-barrens", "05-stonetalon-mountains" }) do
		local def = defs["forever/horde/" .. rel]
		if not U[def.id] then table.insert(uistub.order, def.id) end
		U[def.id] = def
	end
end`;
function pickerScene(script) {
	return `${clientArtLua()}${PICKER_SETUP}\n${script}`;
}
// Three guides open as tabs, the leveling one active.
const TABS = 'uistub.openTabs({ { uistub.elwynn, 3 }, { uistub.tailoring, 2 }, { uistub.stormwindRep, 2 } }, 1)';
// The Dwarf's and the Gnome's Dun Morogh as two guides of one title and range,
// and Zephras Isle for the Horde too, as shipped (#1358).
const SPLIT_STARTS = `local U = uistub.guides
local function copy(id, newId, k, v) local g = {} for key, val in pairs(U[id]) do g[key] = val end g.id, g[k] = newId, v U[newId] = g table.insert(uistub.order, newId) end
U["forever/alliance/dwarf-gnome/01-dun-morogh"].races = { "Dwarf" }
copy("forever/alliance/dwarf-gnome/01-dun-morogh", "forever/alliance/gnome/01-dun-morogh", "races", { "Gnome" })
copy("forever/alliance/skyborne/01-zephras-isle", "forever/horde/skyborne/01-zephras-isle", "faction", "Horde")`;
// Tanaris (Alliance) at its shipped levels and Shen'dralas, both factions' detour, for a level 46 Human with the guide
// menu on Leveling (PICKER_SETUP's guides). The stub client's Compat answers nil for what it does not model: the
// player's faction is uistub.player's.
const ROUTE_LEVELS = `U["forever/alliance/40-50/04-tanaris"].minLevel, U["forever/alliance/40-50/04-tanaris"].maxLevel = 46, 48
add("forever/40-50/shendralas", "Shen'dralas", nil, 45, 45, "Shen'dralas", 1444, 12)
uistub.player.level = 46
Polestar.Compat.GetPlayerFaction = function() return uistub.player.faction end
Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Leveling")`;
// Step pictures (GUIDE_FORMAT.md, `image`) on two sample steps, the field
// step's beside its tip and one without a tip. A community addon ships its
// own screenshots; the preview draws Polestar's own textures in their place.
const PICTURES = `local steps = uistub.guides[uistub.elwynn].steps
steps[3].image = { file = "Media\\\\UI\\\\band", w = 1024, h = 512, texture = "Interface\\\\AddOns\\\\Polestar\\\\Media\\\\UI\\\\band" }
steps[5].image = { file = "Media\\\\UI\\\\watermark", w = 256, h = 256, texture = "Interface\\\\AddOns\\\\Polestar\\\\Media\\\\UI\\\\watermark" }`;
// A route for the journey panel (UI/JourneyPanel.lua): the Nav fake gains a
// three-leg trip (Shortest Path Forever's example, 36:48 and 8.0k yd), the
// Great Lift's departures untimed until `timed`.
const JOURNEY = `Polestar.RegisterDefaults("nav", { distanceUnit = "yards", journeySteps = true, journeyOpen = true })
local Nav = Polestar.Nav
JR = { ci = 1, ps = 670, py = 3000, timed = false }
JR.legs = {
	{ kind = "walk", step = "lift", label = "Walk to The Great Lift, Top", seconds = 670, yards = 3000, to = { name = "The Great Lift, Top" } },
	{ kind = "lift", lift = 7, side = "top", label = "Take The Great Lift", seconds = 25, yards = 60, to = { name = "The Great Lift, Bottom" } },
	{ kind = "walk", label = "Walk to Silithus", seconds = 1513, yards = 4940, to = { name = "Silithus" } },
}
Nav.travel = { Active = function() return true end, Progress = function() return JR.ps, JR.py end }
function Nav.GetRoute() return JR.legs, JR.ci end
Nav.prompts = { MenuItems = function() return { { text = "Mark this leg done" } } end, OpenMenu = function() end }
Polestar.Transit = { Now = function() return 1000 end, NextDeparture = function() return 15, 10, JR.timed end }
uistub.target = { label = "Silithus" }
${TABS}
Polestar.Fire("ROUTE_CHANGED", JR.legs)`;
// The game's gamepad interface with a gamepad plugged in (labels "Letters":
// Xbox; "Shapes": PlayStation), LT acting as Shift, and a few saved bindings
// for the Key bindings tab.
const PAD = (labels = 'Letters') => `Enum.InputDeviceInterfaceType = { Mkb = 0, Gamepad = 1 }
C_InputInterfaceStyle = { GetCurrentStyle = function() return 1 end }
C_GamePad = { IsEnabled = function() return true end, GetAllDeviceIDs = function() return { 1 } end,
	GetActiveDeviceID = function() return 1 end, GetDeviceMappedState = function() return { labelStyle = "${labels}" } end }
stub.cvars.GamePadEmulateShift = "PADLTRIGGER"
local saved = { PAD3 = "CLICK PolestarQuestItemButton:LeftButton", ["SHIFT-PADDRIGHT"] = "POLESTAR_NEXT", ["SHIFT-PADDLEFT"] = "POLESTAR_PREV", N = "POLESTAR_TOGGLE" }
function GetBindingKey(action)
	local keys = {}
	for k, a in pairs(saved) do if a == action then keys[#keys + 1] = k end end
	table.sort(keys)
	return unpack(keys)
end`;
// The gamepad's ring, hint bar and B chip, moved to the window holding the gamepad.
const PAD_UI = ['PolestarPadRing', 'PolestarPadHints', 'PolestarPadBadge'];
const PAD_GUIDE = [...GUIDE, ...PAD_UI];
const PAD_OPTIONS = [...OPTIONS, ...PAD_UI];
const HOVER = 'PolestarGuideFrame.IsMouseOver = function() return true end; Polestar.UI.GuideFrame.HoverIn()';
// Step 3 with a Use row (the Toxin Extractor, `have` of them in the bags; the client's icons, item 750 none held):
// the items' own icons on their rows (UI/RowItems.lua, #4991).
const ROW_ITEMS = (have) => `table.insert(uistub.guides[uistub.elwynn].steps[3].goals, 4, { t = "use", verb = "Use", subject = "Toxin Extractor", subjectKind = "item", item = 900, quest = 7,
	text = "Use Toxin Extractor", progress = { cur = 2, max = 5 }, map = 1429, x = 47.0, y = 36.0, status = "active" })
Polestar.Compat.ItemIcon = function(id) return ({ [900] = 134776, [750] = 133970 })[id] end
Polestar.Compat.GetItemCount = function(id) return id == 900 and ${have} or 0 end`;
// One "While you're here" row: step 7's Kobold Workers, 60 yd away.
const WHILE_HERE = 'local v = { step = 7, index = 1, here = "goal", yards = 60 }; for k, x in pairs(uistub.goal(7, 1)) do if v[k] == nil then v[k] = x end end; Polestar.Engine.GetWhileHereList = function() return { v } end; Polestar.UI.GuideFrame.HereChanged(); stub.advance(1)';
const RECORDER = `stub.addonsLoaded.Polestar_Recorder = true
PolestarRecorderDB = { enabled = true, current = "s2", sessions = {
	s1 = { char = { name = "Testchar" }, events = {} },
	s2 = { char = { name = "Testchar" }, events = { {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {}, {} } } } }`;
// A module registering its controls into a declared page, the way Quests,
// Gear, Maps and QoL do.
const REGISTERED = `Polestar.RegisterDefaults("qol", { mapObjectives = true, markerScale = 1, markerColor = { 1, 0.82, 0.3 } })
Polestar.RegisterOptions({ page = "Questing", tab = "Quests", section = "Quest database", controls = {
	{ kind = "toggle", key = "qol.mapObjectives", label = "Objective markers", help = "Show quest objectives on the world map." },
	{ kind = "slider", key = "qol.markerScale", label = "Marker size", min = 0.5, max = 2, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ kind = "color", key = "qol.markerColor", label = "Marker colour" },
} })`;
// Every module that registers options, for the pages they fill.
const MODULE_FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Quests/Quests.xml', 'Gear/Gear.xml', 'Maps/Maps.xml', 'QoL/QoL.xml', 'Lookup/Lookup.xml',
	'Dungeons/Dungeons.xml', 'UI/UI.xml', 'Rares/Rares.xml'];
// The target button over the world: a step's goals fed straight to the
// buttons (QoL.CurrentStep), and a frame around the button and its name
// plate so the picture takes the plate in (the roots' box is the button's).
function targetScene(goals, { side = 'right', extra = '', list = false } = {}) {
	const area = side === 'left' ? '"RIGHT", PolestarTargetButton, "RIGHT", 4, 0' : '"LEFT", PolestarTargetButton, "LEFT", -4, 0';
	// The single button unless the scene shows the list (qol.targetSimple).
	return `Polestar.Set("qol.targetSimple", ${list ? 'false' : 'true'})
Polestar.Set("qol.buttonTextSide", "${side}")
${extra}
local raw = ${goals}
local view = { index = 1, status = "current", goals = {} }
for i, g in ipairs(raw) do view.goals[i] = { index = i, t = g.t, status = "active", subject = g.target, quest = g.quest, npc = g.npc, npcName = g.npcName, progress = g.progress } end
Polestar.QoL.CurrentStep = function() return view, raw end
Polestar.QoL.Buttons.Refresh()
local area = CreateFrame("Frame", "PolestarPreviewTargetArea", UIParent)
area:SetSize(250, 56)
area:SetPoint(${area})`;
}
const TIGERS = '{ { t = "kill", target = "Elder Stranglethorn Tiger", group = { kind = "elite", rank = 1 } }, { t = "kill", target = "Stranglethorn Tiger" }, { t = "kill", target = "Young Stranglethorn Tiger" } }';
const KOBOLDS = '{ { t = "kill", target = "Kobold Vermin" }, { t = "collect", item = 950, itemName = "Candle", npc = 300, npcName = "Kobold Laborer" } }';
const GIVERS = '{ { t = "turnin", quest = 9, npc = 240, npcName = "Sir S. J. Erlgadin" }, { t = "accept", quest = 10, npc = 241, npcName = "Gryan Stoutmantle" }, { t = "talk", npc = 242, npcName = "Marshal Dughan" } }';
const TARGET = ['PolestarTargetButton', 'PolestarPreviewTargetArea'];
// The target list: the Polestar mark and its rows.
const TARGET_LIST = ['PolestarTargetAnchor', 'PolestarTargetRow1', 'PolestarTargetRow2', 'PolestarTargetRow3', 'PolestarTargetRow4', 'PolestarTargetRow5', 'PolestarPreviewTargetArea'];
// A kill and a collect with their counts, the Candle's dropper with its item.
const KOBOLD_COUNTS = '{ { t = "kill", target = "Kobold Vermin", progress = { cur = 3, max = 10, kind = "count" } }, { t = "collect", item = 950, itemName = "Candle", npc = 300, npcName = "Kobold Laborer", progress = { cur = 8, max = 8, kind = "count" } } }';
// The tigers with their counts: the elite's one-off kill, 4 of 10 and 7 of 10.
const TIGER_COUNTS = '{ { t = "kill", target = "Elder Stranglethorn Tiger", group = { kind = "elite", rank = 1 }, progress = { cur = 0, max = 1, kind = "count" } }, { t = "kill", target = "Stranglethorn Tiger", progress = { cur = 4, max = 10, kind = "count" } }, { t = "kill", target = "Young Stranglethorn Tiger", progress = { cur = 10, max = 10, kind = "count" } } }';
// A Stranglethorn Tiger alive on nameplate1: its row turns green.
const TIGER_CLOSE = 'local exists, unitName = UnitExists, UnitName; UnitExists = function(u) if u == "nameplate1" then return true end return exists and exists(u) end; UnitIsDead = function() return false end; UnitIsPlayer = function(u) return u == "player" end; UnitName = function(u) if u == "nameplate1" then return "Stranglethorn Tiger" end return unitName(u) end';
// Six more pages from third-party modules, in the game font: the list
// scrolls in its own area, clear of the version and the stage chip.
const MANY_PAGES = `Polestar.Set("ui.font", "game")
Polestar.RegisterDefaults("extra", { on = true })
for i, name in ipairs({ "Professions", "Reputation", "Achievements", "Collections", "Talents", "Keybinds" }) do
	Polestar.RegisterOptions({ page = name, icon = "gear", order = 70 + i, controls = { { kind = "toggle", key = "extra.on", label = "Enabled" } } })
end`;
// A look of your own: the accent on a 2px border, no band, no shadow, and
// the arrow in your own colours.
const CUSTOM_LOOK = `Polestar.Set("ui.borderAccent", true); Polestar.Set("ui.borderSize", 2); Polestar.Set("ui.band", false); Polestar.Set("ui.shadow", false)
Polestar.Set("nav.arrowColor", { 0.45, 0.7, 1 }); Polestar.Set("nav.arrowNearColor", { 1, 0.55, 0.85 })`;
// Every module, Nav included: the settings window's Look pages (Arrow, Map pins, Route lines, Buttons, Alerts & toasts, Trackers).
const LOOK_FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', ...MODULE_FILES.slice(2)];
// The UI stub stands a fake Nav in for the real one (uistub.install); the Look pages draw with Nav's own sandbox
// builders, so the real arrow (its dials) and the travel prompts' module are kept on the fake for them: the arrow
// on the Arrow, Theme and alert scenes, the travel button under it beside the Hearthstone on the Buttons page.
const REAL_NAV_PARTS = `local install = uistub.install
function uistub.install(opts)
	local real = Polestar.Nav
	install(opts)
	local nav = Polestar.Nav
	if real and nav ~= real then nav.arrow, nav.prompts = real.arrow, real.prompts end
end`;
// Settings page `key` on its tab number `i` (1 = the first), by the window's own list of tabs.
// POLESTAR_FULL_PAGES=1 draws the window tall enough to show each tab's whole page (design reviews).
const FULL_PAGES = process.env.POLESTAR_FULL_PAGES ? 'UIParent:SetSize(1920, 3000); Polestar.Set("ui.optionsSize", { 1300, 2960 })\n' : '';
const lookTab = (key, i) => `${FULL_PAGES}Polestar.UI.ShowOptions("${key}")
for _, p in ipairs(Polestar.UI.Options.Pages()) do if p.key == "${key}" and p.tabs[${i}] then Polestar.UI.Options.Select("${key}", p.tabs[${i}]) end end`;
// The Look pages and how many tabs each shows.
const LOOK_PAGES = [
	['theme', 'Settings: Theme (Colour, Text, Names, Frames): skin and scheme cards, accent and grounds; fonts, sizes, outline and shadow, text colours; name and status colours; frame, band, shadow and motion', 4],
	['guidewindow', 'Settings: Guide window (Window, Parts): style, size, its own background and border, visibility, motion; each part from the tabs to the progress bar', 2],
	['arrow', 'Settings: Arrow (Look, Text): style cards drawn by the arrow itself, size and colour, glow, arrival; the distance, label and arrival-time text', 2],
	['mappins', 'Settings: Map pins (Pins, Icons), the numbered pins on: the target pin, then the numbered step pins\' size, colour, numbers and fading (Silverina\'s request) with a size comparison in the preview; world-map and minimap icon sizes, medallions', 2, 'Polestar.Set("nav.upcomingPins", true)\n'],
	['routelines', 'Settings: Route lines: style cards, then the settings of the style in use (here the line: walk colour, thickness, fading, marks), flights and rides, the minimap', 1],
	['buttons', 'Settings: Buttons (Action buttons, Launcher & minimap): sizes, layout, backing and border, text, opacity and glow; the floating and minimap buttons', 2],
	['alerts', 'Settings: Alerts & toasts (Rare alert with the alert line, Transport alert, Heads-up card, Class quest card): each card\'s scale, opacity, background, border, text and entrance', 5],
	['trackers', 'Settings: Trackers (Travel, Instances & XP, Party panel): the flight timer and journey, the instance tracker and the level mark on the XP bar, the party panel', 3],
];
// The Community guides page over the real registry (uistub.realGuides in place
// of stub_ui's fake): ours and Joe's on, Ann's with two problems, Sam's
// too new for this Polestar, Kim's turned off in the AddOns list.
// What the Recorder reads that the UI stub leaves out (the quest log, the
// player, maps): the Recorder tests' world, a level 12 Night Elf, so the
// Alliance tour's spots are listed.
const RECORDER_PLAYER = `dofile(${JSON.stringify(path.join(ROOT, 'tests', 'lua', 'stub_recorder.lua'))})
stub.world.level = 12
stub.world.player.race, stub.world.player.class = "NightElf", "HUNTER"`;
const PACKS_ADDONS = `stub.addons = {
	{ name = "Polestar", loaded = true }, { name = "Polestar_Guides", loaded = true }, { name = "JoeRoutes", loaded = true },
	{ name = "AnnDungeons", loaded = true }, { name = "SamProfessions", reason = "INTERFACE_VERSION" }, { name = "KimQuests", reason = "DISABLED", enabled = false },
}
stub.addonMeta.Polestar = { ["X-Website"] = "https://github.com/polestar-wow/polestar" }
stub.addonMeta.Polestar_Guides = { ["X-Polestar-Pack"] = "guides", ["X-Polestar-Format"] = "1" }
stub.addonMeta.JoeRoutes = { ["X-Polestar-Pack"] = "joe", ["X-Polestar-Format"] = "1" }
stub.addonMeta.AnnDungeons = { ["X-Polestar-Pack"] = "ann", ["X-Polestar-Format"] = "1" }
stub.addonMeta.SamProfessions = { ["X-Polestar-Pack"] = "sam", ["X-Polestar-Format"] = "3", ["X-Polestar-Needs"] = "0.3.0", Title = "Sam's Professions", Author = "Sam", Version = "0.9.0", ["X-License"] = "MIT" }
stub.addonMeta.KimQuests = { ["X-Polestar-Pack"] = "kim", ["X-Polestar-Format"] = "1", Title = "Kim's Quests", Author = "Kim", Version = "2.1.0", ["X-License"] = "CC0-1.0", ["X-Website"] = "https://github.com/kim/quests" }`;
const PACKS_SCENE = `local realGuides = uistub.realGuides
Polestar.Guides = realGuides
local function guide(id, pack, n, extra)
	for i = 1, n do
		local g = { id = id .. i, pack = pack, title = id .. i, minLevel = 1, maxLevel = 10, steps = { { goals = { { t = "level", level = 2 } } } } }
		for k, v in pairs(extra or {}) do g[k] = v end
		Polestar.RegisterGuide(g)
	end
end
Polestar.RegisterPack({ addon = "Polestar_Guides", id = "guides", format = 1, title = "Polestar Guides", author = "Polestar", version = "0.1.0", license = "GPL-3.0" })
guide("forever/g", "guides", 173)
Polestar.RegisterPack({ addon = "JoeRoutes", id = "joe", format = 1, title = "Joe's Routes", author = "Joe", version = "1.2.0", license = "CC-BY-4.0",
	website = "https://github.com/joe/routes", source = "Written from my own play" })
guide("joe/r", "joe", 58)
Polestar.RegisterPack({ addon = "AnnDungeons", id = "ann", format = 1, title = "Ann's Dungeons", author = "Ann", version = "0.4.0", license = "MIT" })
guide("ann/d", "ann", 12, { category = "Dungeons" })
guide("dungeons/deadmines", "ann", 1)
Polestar.RegisterGuide({ id = "ann/broken", pack = "ann", title = "Broken", steps = {} })
realGuides.ScanInstalled()`;
// The guide menu over the same registry: Joe's Routes listed under Community
// guides, its Westfall selected with the author's credits in the details.
const PACKS_PICKER = `Polestar.Guides = uistub.realGuides
local function guide(id, pack, title, zone, minL, maxL)
	local steps = {}
	for i = 1, 6 * (maxL - minL) do steps[i] = { goals = { { t = "level", level = maxL } } } end
	Polestar.RegisterGuide({ id = id, pack = pack, title = title, zone = zone, faction = "Alliance", category = "Leveling", minLevel = minL, maxLevel = maxL, steps = steps })
end
Polestar.RegisterPack({ addon = "Polestar_Guides", id = "guides", format = 1, title = "Polestar Guides", author = "Polestar", version = "0.1.0", license = "GPL-3.0" })
guide("forever/alliance/02-westfall", "guides", "Westfall", "Westfall", 10, 15)
Polestar.RegisterPack({ addon = "JoeRoutes", id = "joe", format = 1, title = "Joe's Routes", author = "Joe", version = "1.2.0", license = "CC-BY-4.0",
	website = "https://github.com/joe/routes", source = "Written from my own play" })
guide("joe/elwynn", "joe", "Elwynn Forest", "Elwynn Forest", 1, 10)
guide("joe/westfall", "joe", "Westfall", "Westfall", 10, 15)
guide("joe/redridge", "joe", "Redridge Mountains", "Redridge Mountains", 15, 20)
guide("joe/duskwood", "joe", "Duskwood", "Duskwood", 20, 25)
Polestar.RegisterPack({ addon = "AnnDungeons", id = "ann", format = 1, title = "Ann's Dungeons", author = "Ann", version = "0.4.0", license = "MIT" })
Polestar.RegisterGuide({ id = "ann/deadmines", pack = "ann", title = "The Deadmines", category = "Dungeons", minLevel = 17, maxLevel = 23, steps = { { goals = { { t = "level", level = 23 } } } } })
uistub.realGuides.ScanInstalled()`;

// The route choice window, filled the way Engine.GetRouteChoice fills it, with
// each zone's pitch, pros and cons read from its guide file. The shipped
// leveling guides follow one shared route (no choice), so the scene uses the
// frozen guides of tests/fixtures/placement, which offered one.
const ROUTE = ['PolestarRouteChoice'];
const ROUTE_GUIDES = path.join(ROOT, 'tests', 'fixtures', 'placement', 'forever');
function luaOf(v) {
	if (v === null || v === undefined) return 'nil';
	if (typeof v === 'number' || typeof v === 'boolean') return String(v);
	if (typeof v === 'string') return JSON.stringify(v);
	if (Array.isArray(v)) return `{ ${v.map(luaOf).join(', ')} }`;
	return `{ ${Object.entries(v).map(([k, x]) => `${k} = ${luaOf(x)}`).join(', ')} }`;
}
function routeOption(rel, extra) {
	const text = fs.readFileSync(path.join(ROUTE_GUIDES, rel), 'utf8');
	const all = (k) => [...text.matchAll(new RegExp(`^${k} (.+)$`, 'gm'))].map((m) => m[1].trim());
	const [min, max] = all('levels')[0].split('-').map(Number);
	const title = all('title')[0];
	return { id: all('guide')[0], title, zoneName: all('zone')[0], minLevel: min, maxLevel: max, pitch: all('pitch')[0], pros: all('pro'), cons: all('con'), ...extra };
}
// POLESTAR_CLIENT_ART: a local folder holding map art decoded from the game
// client (<fileID>.tga, base tiles and every overlay tile, plus maps.json:
// { [uiMapID]: { artID, layer, textures } }). With it, the route cards and the
// guide menu show each zone's real painting, unfogged by UI/ZoneArtOverlays.lua
// when artID matches, and every preview is written into <folder>/preview/
// instead of docs/preview/, so Blizzard art never lands in the repository.
// Without it, the cards show the night band.
const CLIENT_ART = process.env.POLESTAR_CLIENT_ART || null;
function clientArtLua() {
	if (!CLIENT_ART) return '';
	const maps = JSON.parse(fs.readFileSync(path.join(CLIENT_ART, 'maps.json'), 'utf8'));
	const entries = Object.entries(maps).map(([id, m]) => `[${id}] = ${luaOf(m)}`);
	return `C_Map = C_Map or {}
local ART = { ${entries.join(', ')} }
C_Map.GetMapArtLayers = function(id) local m = ART[id]; return m and { m.layer } or {} end
C_Map.GetMapArtLayerTextures = function(id) local m = ART[id]; return m and m.textures or {} end
C_Map.GetMapArtID = function(id) local m = ART[id]; return m and m.artID end
`;
}
// With POLESTAR_CLIENT_ART holding atlases.json ({ [lower-case atlas element]:
// { file, w, h, l, r, t, b } }, the Forever client's members) and files.json
// ({ [lower-case "interface\\...\\name"]: fileID }), the game's own UI art is
// drawn too: SetAtlas, C_Texture.GetAtlasInfo and SetTexture by path resolve
// to file IDs, so the game's looks (Theme/Looks/GameSkins.lua) can be checked
// before a client run. Only textures decoded into the folder are listed.
let uiArtLua;
function clientUiArtLua() {
	if (uiArtLua !== undefined) return uiArtLua;
	uiArtLua = '';
	const atlasFile = CLIENT_ART && path.join(CLIENT_ART, 'atlases.json');
	if (!atlasFile || !fs.existsSync(atlasFile)) return uiArtLua;
	const have = (fid) => fs.existsSync(path.join(CLIENT_ART, `${fid}.tga`));
	const atlases = Object.entries(JSON.parse(fs.readFileSync(atlasFile, 'utf8')))
		.filter(([, a]) => have(a.file))
		.map(([k, a]) => `[${JSON.stringify(k)}] = { ${a.file}, ${a.w}, ${a.h}, ${a.l}, ${a.r}, ${a.t}, ${a.b} }`);
	const files = Object.entries(JSON.parse(fs.readFileSync(path.join(CLIENT_ART, 'files.json'), 'utf8')))
		.filter(([, fid]) => have(fid))
		.map(([k, fid]) => `[${JSON.stringify(k)}] = ${fid}`);
	uiArtLua = `local ATLAS = { ${atlases.join(', ')} }
local FILES = { ${files.join(', ')} }
C_Texture = C_Texture or {}
C_Texture.GetAtlasInfo = function(n)
	local a = type(n) == "string" and ATLAS[n:lower()]
	if a then return { file = a[1], width = a[2], height = a[3], leftTexCoord = a[4], rightTexCoord = a[5], topTexCoord = a[6], bottomTexCoord = a[7] } end
end
local M = stub.Methods
local function fileOf(p)
	if type(p) == "string" then
		local fid = FILES[(p:lower():gsub("/", "\\\\"):gsub("%.blp$", ""))]
		if fid then return fid end
	end
	return p
end
local setTexture, setBar = M.SetTexture, M.SetStatusBarTexture
M.SetTexture = function(self, p, ...) return setTexture(self, fileOf(p), ...) end
M.SetStatusBarTexture = function(self, p, ...) return setBar(self, fileOf(p), ...) end
M.SetAtlas = function(self, n, useSize)
	local a = type(n) == "string" and ATLAS[n:lower()]
	self.atlas = n
	if not a then return false end
	setTexture(self, a[1])
	self.texCoord = { a[4], a[5], a[6], a[7] }
	if useSize then self:SetSize(a[2], a[3]) end
	return true
end
`;
	return uiArtLua;
}
function routeScene(from, fromTitle, options, joinsAt) {
	const choice = { from, fromTitle, recommended: (options.find((o) => o.recommended) || {}).id, joinsAt, options };
	return `${clientArtLua()}local E = Polestar.Engine
E.GetRouteChoice = function() return ${luaOf(choice)} end
E.PendingRouteChoice = function() return ${JSON.stringify(from)} end
Polestar.UI.ShowRouteChoice(${JSON.stringify(from)})`;
}
// zone: the guide's uiMapID; focusX/Y: where the route starts on it (live frame).
const UNDEAD_CHOICE = routeScene('forever/horde/undead/01-tirisfal-glades', 'Tirisfal Glades', [
	routeOption('horde/02-barrens.guide', { recommended: true, seconds: 610, quests: 43, zone: 1413, focusX: 51.5, focusY: 30.3 }),
	routeOption('horde/02-silverpine.guide', { seconds: 140, quests: 40, zone: 1421, focusX: 42.8, focusY: 40.9 }),
], 'Hillsbrad Foothills');
// The route choice's files (with Nav: the guide window of the same scene
// draws its map pins).
const CHOICE_FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', ...FILES.slice(2)];
// A zone choice at the end of Feralas for a level 46 Horde character, as the
// guides and the experimental guides' index write it: Tanaris, recommended,
// or the detour through Desolace into Shen'dralas, one of Polestar's
// experimental guides in a zone whose quests are mostly Forever's own (the
// character has outlevelled it), which comes back to Tanaris: the header
// says so.
const ZONE_OPTIONS = [
	{ id: 'forever/horde/40-50/04-tanaris', title: 'Tanaris & Searing Gorge', zoneName: 'Tanaris', minLevel: 46, maxLevel: 48, recommended: true,
		seconds: 300, quests: 28, zone: 1446, focusX: 52.0, focusY: 28.4,
		pitch: "Gadgetzan's camps, Tooga's escort, then Thorium Point.",
		pros: ['Thorium Point on the way', 'Then on to the Hinterlands', 'Stays on the main route'], cons: ['Long runs across the desert'],
		thenId: 'forever/horde/40-50/05-the-hinterlands', thenGuideTitle: 'The Hinterlands & Swamp of Sorrows', thenLevel: 48 },
	{ id: 'polestar-experimental/shendralas', title: "Shen'dralas", zoneName: "Shen'dralas", minLevel: 42, maxLevel: 44, seconds: 780, quests: 11,
		zone: 2652, focusX: 21.2, focusY: 22.4, experimental: true, newInForever: true, outleveled: true, detour: 'Desolace',
		pitch: 'A fallen Highborne temple south of Desolace.',
		pros: ['About 27,500 quest experience', 'Then back to the main route', 'Less grinding before level 50'],
		cons: ['Level 45 elites in the Valley of Bones'],
		thenId: 'forever/horde/40-50/04-tanaris', thenGuideTitle: 'Tanaris & Searing Gorge', thenLevel: 44 },
];
const ZONE_CHOICE = routeScene('forever/horde/40-50/03-feralas', 'Feralas', ZONE_OPTIONS, null);

// Quest markers: the real Core, Theme, Nav (Pins) and Quests modules over
// the fixture quest database of tests/fixtures/questdb (`forge data questdb` of it, kept in
// tests/fixtures/questdb/expected), with the
// client world of tests/lua/stub_world.lua and stub_quests.lua. A level 4
// Human in Elwynn Forest at the abbey, on a kill quest (7), an item quest with
// drops, a crate and a vendor (60), an object and an exploration objective
// (18), and one ready to hand in (33). No Blizzard art: the world map is a
// plain ground with a 10% grid and the zone name; the minimap a dark disc.
const QUEST_FILES = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Quests/Quests.xml'];
const QUEST_STUBS = ['stub_world.lua', 'stub_quests.lua'];
function questDbLua() {
	const dir = path.join(ROOT, 'tests', 'fixtures', 'questdb', 'expected');
	const files = ['MapFrames.lua', 'Quests.lua', 'Npcs.lua', 'Objects.lua', 'Items.lua'].map((f) => JSON.stringify(path.join(dir, f)));
	return `stub.quests.dbFiles = { ${files.join(', ')} }`;
}
const MAP_W = 700, MAP_H = 470;
// Runs before the addon files: the world, then the map canvas (the shape of
// Blizzard_MapCanvas Polestar reads, tests/lua/wow_stub.lua's world map with
// its own canvas) sized like the world map's, and the minimap's ground. Map
// percent to canvas pixels: x * MAP_W, y * MAP_H from the top left.
const QUEST_PLAYER = { x: 46.4, y: 39.6 };
// The zone a scene plays in (default: Elwynn at the abbey); `frame` its
// world bounds, the same in the Era frame.
const ELWYNN = { map: 1429, name: 'Elwynn Forest', frame: 'c = 0, left = 1500, right = -1500, top = 500, bottom = -1500', player: QUEST_PLAYER };
function questWorld(place = ELWYNN) {
	return `${questDbLua()}
local w = stub.world
w.addMap(${place.map}, { name = "${place.name}", ${place.frame} })
w.moveTo(${place.map}, ${place.player.x}, ${place.player.y})
for q, t in pairs({ [7] = "Kobold Camp Cleanup", [18] = "Gathering Wood", [33] = "Wolves Across the Border", [60] = "Kobold Candles" }) do w.titles[q] = t end
w.complete({ 14 }); w.setLevel(4)
stub.worldMapID = ${place.map}
local FONT = "Interface\\\\AddOns\\\\Polestar\\\\Media\\\\Fonts\\\\Inter-SemiBold.ttf"
local NAV = "Interface\\\\AddOns\\\\Polestar\\\\Media\\\\Nav\\\\"

local map = WorldMapFrame
map:SetSize(${MAP_W}, ${MAP_H})
map:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
map:Show()
map.ScrollContainer:SetAllPoints(map)
local canvas = CreateFrame("Frame", nil, map.ScrollContainer)
canvas:SetPoint("TOPLEFT", map, "TOPLEFT", 0, 0)
canvas:SetSize(${MAP_W}, ${MAP_H})
canvas:SetClipsChildren(true)
local edge = map:CreateTexture(nil, "BACKGROUND")
edge:SetPoint("TOPLEFT", -1, 1); edge:SetPoint("BOTTOMRIGHT", 1, -1)
edge:SetColorTexture(0.03, 0.03, 0.04, 1)
local ground = canvas:CreateTexture(nil, "BACKGROUND")
ground:SetAllPoints(canvas)
ground:SetColorTexture(0.2, 0.24, 0.18, 1)
for i = 1, 9 do
	local v = canvas:CreateTexture(nil, "BORDER")
	v:SetColorTexture(1, 1, 1, 0.05); v:SetSize(1, ${MAP_H}); v:SetPoint("TOPLEFT", canvas, "TOPLEFT", i * ${MAP_W / 10}, 0)
	local h = canvas:CreateTexture(nil, "BORDER")
	h:SetColorTexture(1, 1, 1, 0.05); h:SetSize(${MAP_W}, 1); h:SetPoint("TOPLEFT", canvas, "TOPLEFT", 0, -i * ${MAP_H / 10})
end
local name = canvas:CreateFontString(nil, "ARTWORK")
name:SetFont(FONT, 15, ""); name:SetTextColor(0.93, 0.89, 0.78, 0.6)
name:SetPoint("TOPLEFT", canvas, "TOPLEFT", 14, -12); name:SetText("${place.name}")
function map.GetCanvas() return canvas end
-- Blizzard_WorldMap orders QUEST_BLOB far below SUPER_TRACKED_QUEST, both
-- under the player's unit pin.
local levels = { GetValidFrameLevel = function(_, t) return canvas:GetFrameLevel() + (t == "PIN_FRAME_LEVEL_QUEST_BLOB" and 2 or 20) end }
function map.GetPinFrameLevelsManager() return levels end
-- The player, as the world map's own unit pin draws it: above every pin.
local me = CreateFrame("Frame", nil, canvas)
me:SetFrameLevel(100); me:SetSize(22, 22)
me:SetPoint("CENTER", canvas, "TOPLEFT", ${(place.player.x / 100) * MAP_W}, ${-(place.player.y / 100) * MAP_H})
local meArrow = me:CreateTexture(nil, "OVERLAY")
meArrow:SetAllPoints(me); meArrow:SetTexture(NAV .. "arrow"); meArrow:SetRotation(0.4)

Minimap:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
stub.minimapZoom = 2
-- pin-fill's disc covers 42 of its 64 pixels.
local rim = Minimap:CreateTexture(nil, "BACKGROUND", nil, -1)
rim:SetTexture(NAV .. "pin-fill"); rim:SetVertexColor(0.04, 0.04, 0.05, 1)
rim:SetPoint("CENTER"); rim:SetSize(146 * 64 / 42, 146 * 64 / 42)
local disc = Minimap:CreateTexture(nil, "BACKGROUND")
disc:SetTexture(NAV .. "pin-fill"); disc:SetVertexColor(0.2, 0.24, 0.18, 1)
disc:SetPoint("CENTER"); disc:SetSize(140 * 64 / 42, 140 * 64 / 42)
-- The client draws the player arrow at the centre, above the pins.
local player = CreateFrame("Frame", nil, Minimap)
player:SetFrameLevel(100); player:SetSize(22, 22); player:SetPoint("CENTER")
local arrow = player:CreateTexture(nil, "OVERLAY")
arrow:SetAllPoints(player); arrow:SetTexture(NAV .. "arrow"); arrow:SetRotation(0.4)`;
}
// After login: the marker layers turned on (off by default), the quest log,
// then the markers settle (Quests' 0.2 s throttle).
const QUEST_LOG = `local w = stub.world
for _, k in ipairs({ "mapObjectives", "minimapObjectives", "turnInMarkers", "availableQuests" }) do Polestar.Set("qol." .. k, true) end
stub.advance(0.3)
w.accept(7, { { text = "Kobold Vermin slain: 0/10", type = "monster", required = 10 } }); w.progress(7, 1, 3)
w.accept(60, { { text = "Large Candle: 0/8", type = "item", required = 8 } }); w.progress(60, 1, 2)
w.accept(18, { { text = "Bundle of Wood: 0/1", type = "object", required = 1 }, { text = "Scout the farm", type = "event", required = 1 } })
w.accept(33, { { text = "Tough Wolf Meat: 0/8", type = "item", required = 8 } }); w.finish(33)
stub.advance(0.3)`;
// A guide on the step that takes on the kobolds and hands in the wolf meat:
// those quests' markers are highlighted, the others dimmed (qol.guideDim).
const QUEST_GUIDE = `Polestar.RegisterPack({ addon = "Polestar_Preview", id = "preview", format = 1, title = "Preview", author = "Polestar", version = "1", license = "GPL-3.0-only" })
Polestar.RegisterGuide({ id = "preview/elwynn", pack = "preview", title = "Elwynn Forest", faction = "Alliance", minLevel = 1, maxLevel = 10, zone = 1429, steps = {
	{ title = "Kobold Camp", goals = {
		{ t = "kill", quest = 7, target = "Kobold Vermin", count = 10, map = 1429, x = 47.8, y = 35.8 },
		{ t = "turnin", quest = 33, title = "Wolves Across the Border", npc = 196, npcName = "Eagan Peltskinner", map = 1429, x = 48.9, y = 40.2 },
	} },
} })
Polestar.Set("qol.guideDim", true)
Polestar.Engine.SetGuide("preview/elwynn")
stub.advance(0.3)`;
// A route into the next zone: Westfall west of the sample Elwynn, joined by
// one crossing on the border, so the walk goes to the crossing first (its
// caption is the default, "Go to <zone>") and the trail dots run to it.
const TRAVEL = `local w = stub.world
local WESTFALL = { name = "Westfall", c = 0, left = 4500, right = 1500, top = 500, bottom = -1500 }
w.addMap(1436, WESTFALL)
Polestar.Nav.RegisterCrossings({ complete = true,
	zones = { [1429] = w.maps[1429], [1436] = WESTFALL },
	crossings = { { id = "border", a = { map = 1429, c = 0, wx = -700, wy = 1460, r = 15 }, b = { map = 1436, c = 0, wx = -700, wy = 1540, r = 15 } } } })
Polestar.Nav.SetTarget(1436, 60, 45, "Sentinel Hill")
stub.advance(1)`;
// Spawn areas: Teldrassil's "The Balance of Nature" as the pack compiles it
// (`spots`: every place each goal's mobs and objects spawn), the player in
// the Grells' woods west of Aldrassil, no quest markers on. The arrow on the
// Fel Moss: the woods its Grells roam as one region and a lone Grell's place,
// in the arrow's colour; the Nightsabers', Thistle Boars' and Gnarlpine
// Totems' regions fainter (a place only the Nightsabers' other spawn covers
// fainter still). On the minimap the Fel Moss region, cut at the rim.
const TELDRASSIL = {
	map: 1438, name: 'Teldrassil', frame: 'c = 1, left = 3814.583, right = -1277.083, top = 11831.25, bottom = 8437.5', player: { x: 55.3, y: 42.4 },
};
const AREAS = `local w = stub.world
Polestar.RegisterMapFrames({ era = { [1438] = { ${TELDRASSIL.frame} } } })
w.setLevel(3)
w.titles[456], w.titles[459], w.titles[97977] = "The Balance of Nature", "The Woodland Protector", "Nature's Call"
w.accept(456, { { text = "Young Nightsaber slain: 0/7", type = "monster", required = 7 }, { text = "Young Thistle Boar slain: 0/4", type = "monster", required = 4 } })
w.progress(456, 1, 2)
w.accept(459, { { text = "Fel Moss: 0/8", type = "item", required = 8 } }); w.progress(459, 1, 3)
w.accept(97977, { { text = "Gnarlpine Totem destroyed: 0/1", type = "object", required = 1 } })
stub.advance(0.3)
Polestar.RegisterPack({ addon = "Polestar_Preview", id = "preview", format = 1, title = "Preview", author = "Polestar", version = "1", license = "GPL-3.0-only" })
Polestar.RegisterGuide({ id = "preview/areas", pack = "preview", title = "Teldrassil", faction = "Alliance", minLevel = 1, maxLevel = 10, zone = 1438, steps = {
	{ title = "The Balance of Nature", goals = {
		{ t = "kill", quest = 456, title = "The Balance of Nature", target = "Young Nightsaber", npc = 2031, count = 7, oi = 1, map = 1438, x = 57.87, y = 44.69, f = "e", spots = { { x = 57.2, y = 44.6, r = 35, n = 2 }, { x = 58.5, y = 46.1, r = 23, n = 3 }, { x = 61.3, y = 44.9, r = 63, n = 7 }, { x = 61.5, y = 40.1, r = 30, n = 2 }, { x = 62.4, y = 42.1, r = 50, n = 5 }, { x = 64.3, y = 41.3, r = 29, n = 2 }, { x = 57.9, y = 39, r = 15, n = 1, alt = true } } },
		{ t = "kill", quest = 456, title = "The Balance of Nature", target = "Young Thistle Boar", npc = 1984, count = 4, oi = 2, map = 1438, x = 57.44, y = 45.02, f = "e", spots = { { x = 57.1, y = 45, r = 34, n = 3 }, { x = 59, y = 44.7, r = 47, n = 4 }, { x = 55.7, y = 42.4, r = 48, n = 6 }, { x = 60.9, y = 46, r = 18, n = 2 }, { x = 61.7, y = 42.6, r = 51, n = 4 }, { x = 57.8, y = 42.4, r = 15, n = 1, alt = true }, { x = 57.6, y = 39.5, r = 15, n = 1, alt = true }, { x = 63.2, y = 42.2, r = 15, n = 1, alt = true } } },
		{ t = "collect", quest = 459, title = "The Woodland Protector", item = 3297, itemName = "Fel Moss", count = 8, oi = 1, map = 1438, x = 56.16, y = 45.81, f = "e", spots = { { x = 55.9, y = 45.9, r = 40, n = 6 }, { x = 54.6, y = 44.1, r = 40, n = 6 }, { x = 55.8, y = 41.6, r = 40, n = 1 }, { x = 56.2, y = 38.5, r = 40, n = 1 }, { x = 54.4, y = 39.1, r = 40, n = 7 }, { x = 56.3, y = 34.6, r = 40, n = 1 }, { x = 59.6, y = 35, r = 40, n = 1 }, { x = 62.3, y = 35.7, r = 40, n = 1 }, { x = 64.2, y = 42.2, r = 40, n = 1 } }, spread = true, from = "Grellkin", fromKind = "npc", fromAlso = "Grell" },
		{ t = "interact", quest = 97977, title = "Nature's Call", object = 668482, objName = "Gnarlpine Totem", oi = 1, map = 1438, x = 56, y = 46.1, f = "e", spots = { { x = 56, y = 46.1, r = 15, n = 1 }, { x = 55.2, y = 44.2, r = 36, n = 2 }, { x = 56.2, y = 39.4, r = 15, n = 1 }, { x = 54.6, y = 39.7, r = 26, n = 2 } }, note = "Gnarlpine Totem" },
	} },
} })
Polestar.Engine.SetGuide("preview/areas")
stub.advance(0.3)
Polestar.Engine.AimGoal(1, 3)
stub.advance(0.3)`;
// Exact points (#1944): the Barrens' Vrang's Game, its Sprung Traps as the
// pack compiles them (every trap's spawn a spot of radius 0, by x then y; the
// lone trap far south an alternative). Two traps checked on the way in, the
// arrow on the next: on the world map and the minimap every trap is a mark of
// its own, the checked ones faintest, and no region is shaded.
const DRY_HILLS = {
	map: 1413, name: 'The Barrens', frame: 'c = 1, left = 2622.917, right = -7510.417, top = 1612.5, bottom = -5143.75', player: { x: 43.3, y: 15.6 },
};
const POINTS = `local w = stub.world
Polestar.RegisterMapFrames({ era = { [1413] = { ${DRY_HILLS.frame} } } })
w.setLevel(18)
w.titles[95507] = "Vrang's Game"
w.accept(95507, { { text = "Trapped Game: 0/8", type = "item", required = 8 } }); w.progress(95507, 1, 2)
stub.advance(0.3)
Polestar.RegisterPack({ addon = "Polestar_Preview", id = "preview", format = 1, title = "Preview", author = "Polestar", version = "1", license = "GPL-3.0-only" })
local traps = {}
for i, p in ipairs({ { 42.7, 13.9 }, { 42.9, 15 }, { 43.1, 16.4 }, { 43.9, 14.4 }, { 44.2, 13.1 }, { 44.8, 16.8 }, { 45.3, 14 }, { 45.4, 13.2 },
	{ 45.4, 15.3 }, { 46.4, 13 }, { 47, 12.4 }, { 47, 13 }, { 47.6, 12.6 }, { 47.9, 11.1 }, { 50.2, 12.7 }, { 42.7, 21.2, true } }) do
	traps[i] = { x = p[1], y = p[2], r = 0, alt = p[3] }
end
Polestar.RegisterGuide({ id = "preview/points", pack = "preview", title = "The Barrens", minLevel = 14, maxLevel = 21, zone = 1413, steps = {
	{ title = "The Dry Hills", goals = {
		{ t = "collect", quest = 95507, title = "Vrang's Game", item = 269719, itemName = "Trapped Game", count = 8, oi = 1, map = 1413, x = 42.7, y = 13.9, f = "e", spots = traps, from = "Sprung Trap", fromKind = "object", fromId = 640104 },
	} },
} })
Polestar.Engine.SetGuide("preview/points")
stub.advance(0.3)
for _, p in ipairs({ { 42.7, 13.9 }, { 42.9, 15 }, { ${DRY_HILLS.player.x}, ${DRY_HILLS.player.y} } }) do
	w.moveTo(1413, p[1], p[2]); stub.advance(1)
end`;
function questScene(roots, script, place, files = QUEST_FILES) {
	// `before` is read when the panel runs, so the database is only built for these scenes.
	return { roots, stubs: QUEST_STUBS, files, get before() { return questWorld(place); }, script };
}
// The route line on the minimap (Maps/RouteLines.lua) beside a herbalist's
// tracking: the game draws its blips into the minimap's own picture, under
// every frame on it, so here they are textures of the minimap itself.
const ROUTE_FILES = [...QUEST_FILES, 'Maps/FlightPaths.lua', 'Maps/RouteStrokes.lua', 'Maps/RouteSparkle.lua', 'Maps/RouteLines.lua'];
const MINIMAP_ROUTE = `for _, p in ipairs({ { 15, -12 }, { 27, -23 }, { 40, -33 }, { -26, 18 }, { 8, 40 }, { -40, -22 } }) do
	local blip = Minimap:CreateTexture(nil, "BACKGROUND", nil, 1)
	blip:SetTexture("Interface\\\\AddOns\\\\Polestar\\\\Media\\\\Nav\\\\pin-fill"); blip:SetVertexColor(1, 0.82, 0, 1)
	blip:SetSize(9, 9); blip:SetPoint("CENTER", Minimap, "CENTER", p[1], p[2])
end
Polestar.Set("nav.travel", false)
Polestar.Nav.SetTarget(1429, 50.2, 44.4, "Peacebloom")
stub.advance(0.5)`;
function minimapRouteScene(script) {
	return questScene(['Minimap'], script, undefined, ROUTE_FILES);
}
// Gathering areas (Polestar 0.4.4; docs/GUIDE_FORMAT.md "Gathering areas"): the real Engine picks an area for the
// character (safe for their level, a starting area's own only while they are new), the zone map shades its outline
// and dots its node spots (the minimap the dots), and inside it the arrow says what to roam for. The outlines go
// round the generated guides' node spots (guides/forever/professions/) as the compiler turns `area` lines into
// candidates (`poly`, `dots`, the middle of the outline's box as x, y).
// place: the zone (frame: its Era bounds); goal: the step's goal (Lua fields); areas: { name, lvl, poly, dots,
// extra } each; at: where the player walks.
function areaCandidate(a, map) {
	const xs = a.poly.map((p) => p[0]);
	const ys = a.poly.map((p) => p[1]);
	const pts = (list) => list.map((p) => p.join(',')).join(';');
	return `{ map = ${map}, x = ${(Math.min(...xs) + Math.max(...xs)) / 2}, y = ${(Math.min(...ys) + Math.max(...ys)) / 2}, f = "e", faction = "H", lvl = { min = ${a.lvl}, max = ${a.lvl} }, `
		+ `lap = 300, ${a.gain ? `gain = ${a.gain}` : 'yield = 10'}, count = ${a.count || 12}, area = "${a.name}", poly = "${pts(a.poly)}", dots = "${pts(a.dots)}"${a.extra ? `, ${a.extra}` : ''} }`;
}
function areaTrack(place, { race, level, title, goal, areas, at }) {
	return `local w = stub.world
Polestar.RegisterMapFrames({ era = { [${place.map}] = { ${place.frame} } } })
w.race, w.raceName, w.faction = "${race}", "${race}", "Horde"
w.setLevel(${level})
Polestar.Set("nav.travel", false)
local names = { [2770] = "Copper Ore", [2835] = "Rough Stone", [2447] = "Peacebloom", [765] = "Silverleaf" }
local itemName = Polestar.Compat.GetItemName
Polestar.Compat.GetItemName = function(id) return names[id] or itemName(id) end
Polestar.RegisterPack({ addon = "Polestar_Preview", id = "preview", format = 1, title = "Preview", author = "Polestar", version = "1", license = "GPL-3.0-only" })
Polestar.RegisterGuide({ id = "preview/areas", pack = "preview", title = "${title}", category = "Professions", minLevel = 1, maxLevel = 60, zone = ${place.map}, steps = {
	{ title = "${title}", goals = { { ${goal}, candidates = { ${areas.map((a) => areaCandidate(a, place.map)).join(', ')} } } } },
	{ goals = { { t = "level", level = 60 } } },
} })
Polestar.Engine.SetGuide("preview/areas")
stub.advance(0.3)
${at.map(([x, y]) => `w.moveTo(${place.map}, ${x}, ${y}); stub.advance(1)`).join('\n')}`;
}
const MULGORE = { map: 1412, name: 'Mulgore', frame: 'c = 1, left = 2047.917, right = -3089.583, top = -272.917, bottom = -3697.917', player: { x: 45.5, y: 83.8 } };
// Mining in Mulgore: Mining 1-50 (the Mining guide's), a level 3 Tauren on Red Cloud Mesa, its starting area's own,
// never the zone's level 9 area by the Venture Co. mine.
const AREA_MINING = areaTrack(MULGORE, {
	race: 'Tauren', level: 3, title: 'Copper (1-50)',
	goal: 't = "skill", skill = "Mining", skillLine = 186, level = 50',
	areas: [
		{ name: 'Red Cloud Mesa', lvl: 2, gain: 5.6, extra: 'starter = true, items = "2770,2835"',
			poly: [[40.4, 82.3], [41.5, 78.9], [50.0, 87.4], [49.7, 93.6]], dots: [[49.0, 92.8], [49.2, 87.7], [41.8, 79.8], [41.2, 82.0], [43.2, 81.6], [44.0, 83.0], [46.5, 86.0], [47.0, 85.2], [47.6, 89.9]] },
		{ name: 'The Venture Co. Mine', lvl: 9, gain: 6, extra: 'items = "2770,2835"',
			poly: [[56.0, 38.4], [59.3, 30.3], [66.0, 38.1], [61.7, 51.6]], dots: [[62.7, 41.1], [61.1, 40.1], [61.5, 51.0], [57.6, 43.0], [56.6, 40.4], [56.9, 38.6], [57.9, 35.4], [59.3, 30.9], [61.2, 36.6], [65.5, 38.2]] },
	],
	at: [[45.5, 83.8], [45.0, 84.2]],
});
// Mining in Durotar: a level 7 Orc, past the Valley of Trials' starting area, mining by Razor Hill.
const DUROTAR = { map: 1411, name: 'Durotar', frame: 'c = 1, left = -1962.5, right = -7250, top = 1808.333, bottom = -1716.667', player: { x: 50.0, y: 68.0 } };
const AREA_MINING_DUROTAR = areaTrack(DUROTAR, {
	race: 'Orc', level: 7, title: 'Copper (1-50)',
	goal: 't = "skill", skill = "Mining", skillLine = 186, level = 50',
	areas: [
		{ name: 'Valley of Trials', lvl: 2, gain: 8, extra: 'starter = true, items = "2770"',
			poly: [[39.6, 70.9], [40.0, 65.6], [44.0, 64.0], [45.9, 71.5]], dots: [[45.6, 70.8], [44.6, 69.6], [43.0, 71.6], [40.3, 70.7], [40.2, 68.6], [40.0, 65.9], [41.6, 66.2]] },
		{ name: 'Razor Hill', lvl: 7, gain: 11.8, extra: 'near = true, items = "2770,2835"',
			poly: [[45.5, 66.3], [50.4, 62.7], [53.0, 64.0], [52.4, 75.6], [47.5, 72.0]], dots: [[45.8, 66.6], [50.5, 63.1], [52.1, 75.1], [51.2, 68.4], [48.9, 70.3], [50.6, 72.8]] },
	],
	at: [[49.0, 68.0], [49.5, 68.4]],
});
// Herbalism in Durotar: Peacebloom and Silverleaf until 15 (the Herbalism guide's), a level 1 Orc in the Valley of
// Trials, the starting area's own, beside the zone's level 3 area.
const HERB_DUROTAR = { ...DUROTAR, player: { x: 42.7, y: 72.7 } };
const AREA_HERBS = areaTrack(HERB_DUROTAR, {
	race: 'Orc', level: 1, title: 'Peacebloom and Silverleaf (1-15)',
	goal: 't = "skill", skill = "Herbalism", skillLine = 182, level = 15',
	areas: [
		{ name: 'Valley of Trials', lvl: 1, gain: 8, count: 14, extra: 'starter = true, items = "2447,765"',
			poly: [[41.2, 73.4], [42.6, 63.6], [45.1, 66.8], [44.6, 73.0]], dots: [[41.7, 72.9], [43.7, 72.5], [44.2, 70.3], [44.6, 67.3], [43.0, 64.2], [42.4, 69.1]] },
		{ name: 'Razor Hill', lvl: 3, gain: 12.3, count: 11, extra: 'near = true, items = "2447,765"',
			poly: [[39.6, 68.0], [44.0, 63.8], [51.4, 66.5], [45.6, 71.6]], dots: [[40.1, 68.1], [45.3, 71.0], [51.0, 66.8], [44.6, 67.3], [47.9, 68.2]] },
	],
	at: [[42.7, 72.7], [43.1, 72.4]],
});
// Skinning in Mulgore: beasts of level 1-6 until 50 (the Skinning guide's), a level 2 Tauren on the plains below
// Bloodhoof Village (beasts of level 1-3), not the level 3 area to the south.
const SKIN_MULGORE = { ...MULGORE, player: { x: 48.6, y: 80.6 } };
const AREA_SKINS = areaTrack(SKIN_MULGORE, {
	race: 'Tauren', level: 2, title: 'Beasts of level 1-6 (1-50)',
	goal: 't = "skill", skill = "Skinning", skillLine = 393, level = 50',
	areas: [
		{ name: 'Bloodhoof Village', lvl: 1, gain: 62.7, count: 22, extra: 'near = true, levels = { min = 1, max = 3 }, items = "2318,2934"',
			poly: [[42.6, 81.4], [45.0, 73.4], [50.0, 77.4], [53.8, 85.8], [45.0, 85.6]], dots: [[53.4, 85.7], [52.0, 81.9], [49.6, 77.7], [47.3, 75.6], [45.0, 73.8], [46.5, 78.8], [43.0, 81.3], [45.2, 85.1]] },
		{ name: 'Red Cloud Mesa', lvl: 3, gain: 89.3, count: 18, extra: 'levels = { min = 2, max = 6 }, items = "2318,2934"',
			poly: [[45.0, 88.6], [49.2, 80.0], [59.4, 89.1], [52.7, 90.6]], dots: [[52.7, 89.4], [48.6, 90.1], [45.4, 88.6], [50.4, 86.1], [49.4, 80.4], [54.0, 82.4], [56.2, 86.3], [59.0, 89.1]] },
	],
	at: [[48.6, 80.6], [48.9, 80.2]],
});
function areaScene(root, script = AREA_MINING, place = MULGORE) {
	const prefix = root === 'PolestarNavArrow' ? 'Polestar.Set("nav.arrowScale", 1.6)\n' : '';
	return questScene([root], `${prefix}${script}`, place, ROUTE_FILES);
}
// The route line's three looks (nav.lineStyle) on one route: a walk bending
// along its path to the guide pin, then a flight on (its own colour, dashed
// in the line style). The geometry stands in for Nav's (Nav.GetRouteGeometry)
// so the walk has a path to follow, as on the real walking maps.
const ROUTE_STYLES = `Polestar.Set("nav.travel", false)
Polestar.Set("nav.trailDots", false)
Polestar.Nav.SetTarget(1429, 70, 68, "Peacebloom")
stub.advance(0.5)
local pc, px, py = Polestar.Compat.GetPlayerWorldPosition()
local tc, tx, ty = Polestar.Nav.GetTargetWorld()
local pts = {}
for i = 0, 16 do
	local t = i / 16
	pts[#pts + 1] = { pc, px + (tx - px) * t + math.sin(t * math.pi * 2) * 90, py + (ty - py) * t + math.sin(t * math.pi) * 80 }
end
local geom = { legs = { { kind = "walk", pts = pts, current = true }, { kind = "flight", pts = { { tc, tx, ty }, { tc, tx - 450, ty - 800 } } } } }
Polestar.Nav.GetRouteGeometry = function() return geom end`;
function routeStyleScene(root, style) {
	return questScene([root], `${ROUTE_STYLES}\nPolestar.Set("nav.lineStyle", "${style}")\nPolestar.Fire("NAV_ROUTE_GEOMETRY")\nstub.advance(1.5)`, undefined, ROUTE_FILES);
}
// The minimap's route on light ground (the Barrens' dry grass) and dark (a
// night forest): a flat colour under the minimap's frames, as its own picture
// would be. style, ground { r, g, b }, extra Lua run before the draw.
function minimapLookScene(style, ground, extra = '') {
	return questScene(['Minimap'], `${ROUTE_STYLES}
local ground = CreateFrame("Frame", nil, Minimap)
ground:SetAllPoints(Minimap); ground:SetFrameLevel((Minimap:GetFrameLevel() or 1) + 1)
local g = ground:CreateTexture(nil, "BACKGROUND")
g:SetAllPoints(ground); g:SetTexture("Interface\\\\AddOns\\\\Polestar\\\\Media\\\\UI\\\\circle"); g:SetVertexColor(${ground.join(', ')}, 1)
Polestar.Set("ui.reduceMotion", true)
Polestar.Set("nav.lineStyle", "${style}")
${extra}
Polestar.Fire("NAV_ROUTE_GEOMETRY")
stub.advance(1.5)`, undefined, ROUTE_FILES);
}
const BARRENS = [0.71, 0.62, 0.42], NIGHT = [0.1, 0.13, 0.1];
// A build before the sizes were per style (0.3.6's first) takes the size as
// its one minimap size; this one keeps each style's own default.
const styleSize = (v) => `if not Polestar.RouteLines.SIZE_KEYS then Polestar.Set("nav.minimapRouteSize", ${v}) end`;
// Group content (the compiled `group`, the goal view's `party`): a class
// guide whose route needs a group, its Felwood step (elites; the author's
// "group 3" on the boss) and its Dire Maul step (two goals of one run, said
// once), next to one that needs none. Names from the shipped warlock mount
// guides; the steps are written for the preview.
const GROUP_GUIDES = `local function G(t, f) f.t = t; return f end
local DM = { kind = "dungeon", name = "Dire Maul" }
local function class(id, title, group, steps)
	uistub.guides[id] = { id = id, pack = "guides", title = title, classes = { "WARLOCK" }, minLevel = 60, maxLevel = 60, category = "Class", folder = "Warlock",
		zone = 1428, zoneName = "Burning Steppes", author = "Polestar", version = 1, group = group, steps = steps }
	table.insert(uistub.order, id)
end
class("forever/collectibles/mounts/neutral/warlock-dreadsteed", "Warlock Dreadsteed", true, {
	{ title = "Shadow Hold", goals = {
		G("kill", { verb = "Kill", subject = "Jaedenar Legionnaires", subjectKind = "npc", npc = 9862, progress = { cur = 2, max = 6 }, party = { kind = "elite", rank = 1 }, status = "active" }),
		G("kill", { verb = "Kill", subject = "Prince Xavalis", subjectKind = "npc", npc = 9876, party = { kind = "group", size = 3 }, status = "active" }),
	} },
	{ title = "Dire Maul", goals = {
		G("kill", { verb = "Kill", subject = "Xorothian Dreadsteed", subjectKind = "npc", npc = 14502, progress = { cur = 0, max = 1 }, party = DM, status = "active" }),
		G("complete", { verb = "Complete", subject = "Dreadsteed of Xoroth", subjectKind = "quest", quest = 7631, party = DM, status = "active" }),
	} },
})
class("forever/collectibles/mounts/neutral/warlock-felsteed", "Warlock Felsteed", nil, {
	{ title = "Gorzeeki Wildeyes", goals = { G("note", { text = "Step 1", status = "pending" }) } },
})
local DREADSTEED = "forever/collectibles/mounts/neutral/warlock-dreadsteed"
uistub.guides[DREADSTEED].reward = { { spell = 23161, spellName = "Summon Dreadsteed" } }
uistub.guides[DREADSTEED].why = "Your epic mount at 60: summoned anywhere, with no gold spent on an epic horse."
uistub.guides["forever/collectibles/mounts/neutral/warlock-felsteed"].reward = { { spell = 5784, spellName = "Summon Felsteed" } }
uistub.player.class, uistub.player.level = "WARLOCK", 60`;
// The group mark (#3580): a level 40 character on a guide with a group choice (`when group`), an escort, elites
// under their level and a plain step. Steps written for the preview.
const GROUP_MARK = `local function G(t, f) f.t = t; return f end
local MARKS = "forever/alliance/40-50/marks"
uistub.guides[MARKS] = { id = MARKS, pack = "guides", title = "The Hinterlands", faction = "Alliance", minLevel = 40, maxLevel = 44, category = "Leveling",
	zone = 0, zoneName = "The Hinterlands", author = "Polestar", version = 1, steps = {
		{ title = "Mokk the Savage", when = { { k = "group", q = 1 } }, goals = {
			G("kill", { verb = "Kill", subject = "Mokk the Savage", subjectKind = "npc", npc = 1, progress = { cur = 0, max = 1 }, party = { kind = "elite", rank = 1, lvl = 44 }, status = "active" }) } },
		{ title = "The escort", goals = {
			G("complete", { verb = "Escort", subject = "the prisoner", subjectKind = "npc", escort = true, status = "active" }) } },
		{ title = "The camp", goals = {
			G("kill", { verb = "Kill", subject = "the camp's elites", subjectKind = "npc", npc = 3, progress = { cur = 3, max = 8 }, party = { kind = "elite", rank = 1, lvl = 38 }, status = "active" }) } },
		{ title = "Aerie Peak", goals = {
			G("goto", { verb = "Go to", subject = "Aerie Peak", subjectKind = "place", status = "active" }) } },
	} }
table.insert(uistub.order, MARKS)
uistub.player.level = 40`;
// A level 12 shaman and two Class guides: Call of Water opens at 20
// (Engine.StartGate, stubbed as the engine would answer), Call of Earth now.
const NOT_YET_GUIDES = `local function G(t, f) f.t = t; return f end
local function class(id, title, lo, hi, steps)
	uistub.guides[id] = { id = id, pack = "guides", title = title, classes = { "SHAMAN" }, minLevel = lo, maxLevel = hi, category = "Class", folder = "Shaman",
		zone = 1411, zoneName = "Durotar", author = "Polestar", version = 1, steps = steps }
	table.insert(uistub.order, id)
end
class("forever/class/shaman/call-of-water-horde", "Call of Water (Horde)", 20, 23, {
	{ title = "Searn Firewarder", goals = { G("accept", { verb = "Accept", subject = "Call of Water", subjectKind = "quest", quest = 1528, status = "active" }) } },
})
class("forever/class/shaman/call-of-earth-horde", "Call of Earth (Horde)", 4, 10, {
	{ title = "Canaga Earthcaller", goals = { G("accept", { verb = "Accept", subject = "Call of Earth", subjectKind = "quest", quest = 1516, status = "active" }) } },
})
local WATER = "forever/class/shaman/call-of-water-horde"
Polestar.Engine.StartGate = function(id)
	if id == WATER then return { level = 20, giver = "Searn Firewarder", map = 1454 } end
end
uistub.player.class, uistub.player.level = "SHAMAN", 12`;
// Class guides (`reward`, `why`): what the chain gives leads the details, a
// choice of rare items and a demon minion beside the mount. Rewards and why
// lines as the shipped warlock guides have them; steps written for the preview.
const CLASS_GUIDES = `${GROUP_GUIDES}
class("forever/class/warlock/impsys-request", "An Imp's Request", true, {
	{ title = "Impsy", goals = { G("note", { text = "Step 1", status = "pending" }) } },
	{ title = "The Sunken Temple", goals = { G("note", { text = "Step 2", status = "pending" }) } },
})
local IMPSY = uistub.guides["forever/class/warlock/impsys-request"]
IMPSY.minLevel, IMPSY.maxLevel, IMPSY.zone, IMPSY.zoneName = 50, 54, 1448, "Felwood"
IMPSY.reward = { { item = 20536, itemName = "Soul Harvester", quality = 3, choice = true }, { item = 20534, itemName = "Abyss Shard", quality = 3, choice = true },
	{ item = 20530, itemName = "Robes of Servitude", quality = 3, choice = true } }
IMPSY.why = "A staff, off-hand or robe for your 50s; Impsy's own errand, not a step of the Dreadsteed chain."
class("forever/class/warlock/incubus-horde", "Incubus (Horde)", nil, {
	{ title = "Devourer of Souls", goals = { G("note", { text = "Step 1", status = "pending" }) } },
})
local INCUBUS = uistub.guides["forever/class/warlock/incubus-horde"]
INCUBUS.minLevel, INCUBUS.maxLevel, INCUBUS.faction, INCUBUS.zone, INCUBUS.zoneName = 20, 28, "Horde", 1454, "Orgrimmar"
INCUBUS.reward = { { spell = 713, spellName = "Summon Incubus" }, { item = 22243, itemName = "Small Soul Pouch", quality = 2 } }
INCUBUS.why = "A second seducer demon, the male sayaad, and a soul shard bag to carry your shards."`;
// The class-quest card (UI/ClassCard.lua): a Night Elf Druid at the start of
// the Cat Form chain as the Darkshore guide carries it, and a Warrior at
// Bath'rah the Windwatcher, the Whirlwind weapon's chain. Quest ids, NPCs and
// maps are the game's; rewards come from UI/ClassRewards.lua.
const CLASS_CARD = `local function G(t, f) f.t = t; return f end
local MAPS = { [1457] = "Darnassus", [1450] = "Moonglade", [1416] = "Alterac Mountains" }
local mapName = Polestar.Compat.GetMapName
Polestar.Compat.GetMapName = function(id) return MAPS[id] or mapName(id) end
local DRUID, WARRIOR = { classes = { "DRUID" } }, { classes = { "WARRIOR" } }
local function leveling(id, title, zone, zoneName, steps)
	uistub.guides[id] = { id = id, pack = "guides", title = title, faction = "Alliance", minLevel = 16, maxLevel = 40, category = "Leveling",
		zone = zone, zoneName = zoneName, author = "Polestar", version = 1, steps = steps }
	table.insert(uistub.order, id)
end
leveling("preview/darkshore-druid", "Darkshore", 1439, "Darkshore", {
	{ title = "Mathrengyl Bearwalker", only = DRUID, note = "Night Elves fly from Auberdine to Rut'theran Village. Take the portal up to Mathrengyl Bearwalker in the Cenarion Enclave.", goals = {
		G("accept", { verb = "Accept", subject = "The Great Cat Spirit", subjectKind = "quest", quest = 98393, npc = 4217, npcName = "Mathrengyl Bearwalker", minLevel = 20, map = 1457, x = 35.4, y = 8.4, status = "active" }),
	} },
	{ title = "Dendrite Starblaze", only = DRUID, goals = {
		G("turnin", { verb = "Turn in", subject = "The Great Cat Spirit", subjectKind = "quest", quest = 98393, npc = 11802, npcName = "Dendrite Starblaze", map = 1450, x = 56.2, y = 30.6, status = "pending" }),
		G("accept", { verb = "Accept", subject = "The Great Cat Spirit", subjectKind = "quest", quest = 98394, npc = 11802, npcName = "Dendrite Starblaze", minLevel = 20, map = 1450, x = 56.2, y = 30.6, status = "pending" }),
	} },
	{ title = "The relics of the Barrow Dens", only = DRUID, goals = {
		G("turnin", { verb = "Turn in", subject = "The Great Cat Spirit", subjectKind = "quest", quest = 98394, npc = 11957, npcName = "Great Cat Spirit", map = 1450, x = 58.4, y = 73.5, status = "pending" }),
	} },
	{ title = "Back to Dendrite", only = DRUID, goals = {
		G("accept", { verb = "Accept", subject = "To Darnassus", subjectKind = "quest", quest = 98397, npc = 11802, npcName = "Dendrite Starblaze", map = 1450, x = 56.2, y = 30.6, status = "pending" }),
	} },
	{ title = "To Darnassus", only = DRUID, goals = {
		G("turnin", { verb = "Turn in", subject = "To Darnassus", subjectKind = "quest", quest = 98397, npc = 4217, npcName = "Mathrengyl Bearwalker", map = 1457, x = 35.4, y = 8.4, status = "pending" }),
	} },
})
leveling("preview/whirlwind", "Alterac Mountains", 1416, "Alterac Mountains", {
	{ title = "Bath'rah the Windwatcher", only = WARRIOR, goals = {
		G("accept", { verb = "Accept", subject = "Cyclonian", subjectKind = "quest", quest = 1712, npc = 6176, npcName = "Bath'rah the Windwatcher", minLevel = 30, map = 1416, x = 80.6, y = 66.8, status = "active" }),
	} },
	{ title = "Cyclonian", only = WARRIOR, goals = {
		G("turnin", { verb = "Turn in", subject = "Cyclonian", subjectKind = "quest", quest = 1712, npc = 6176, npcName = "Bath'rah the Windwatcher", map = 1416, x = 80.6, y = 66.8, status = "pending" }),
		G("accept", { verb = "Accept", subject = "The Summoning", subjectKind = "quest", quest = 1713, npc = 6176, npcName = "Bath'rah the Windwatcher", map = 1416, x = 80.6, y = 66.8, status = "pending" }),
	} },
	{ title = "Whirlwind Weapon", only = WARRIOR, goals = {
		G("accept", { verb = "Accept", subject = "Whirlwind Weapon", subjectKind = "quest", quest = 1792, npc = 6176, npcName = "Bath'rah the Windwatcher", map = 1416, x = 80.6, y = 66.8, status = "pending" }),
	} },
})
uistub.player.race, uistub.player.level = "NightElf", 20`;
// The heads-up card's scene (UI/ClassToast.lua): a Durotar guide on the
// guide window. Steps written for the preview.
const TOAST_SCENE = `local function G(t, f) f.t = t; return f end
local MAPS = { [1411] = "Durotar" }
local mapName = Polestar.Compat.GetMapName
Polestar.Compat.GetMapName = function(id) return MAPS[id] or mapName(id) end
local function add(g) uistub.guides[g.id] = g; table.insert(uistub.order, g.id) end
add({ id = "preview/durotar", pack = "guides", title = "Durotar", faction = "Horde", minLevel = 1, maxLevel = 12, category = "Leveling",
	zone = 1411, zoneName = "Durotar", author = "Polestar", version = 1, steps = {
	{ title = "Thunder Ridge", goals = {
		G("kill", { verb = "Kill", subject = "Thunder Lizard", subjectKind = "npc", npc = 3130, progress = { cur = 6, max = 8 }, map = 1411, x = 39.6, y = 26.4, status = "active" }),
		G("collect", { verb = "Collect", subject = "Thunder Lizard Horn", subjectKind = "item", item = 5143, progress = { cur = 3, max = 6 }, map = 1411, x = 39.6, y = 26.4, status = "active" }),
	} },
	{ title = "Razor Hill", goals = { G("turnin", { verb = "Turn in", subject = "Lizard Horns", subjectKind = "quest", quest = 815, npc = 3139, npcName = "Gar'Thok", map = 1411, x = 51.9, y = 43.5, status = "pending" }) } },
} })`;
// The dungeon heads-up (UI/DungeonToast.lua) for the dungeons fixture's level 20 Tauren: Wailing Caverns.
const DUNGEON_TOAST = `${TOAST_SCENE}
${DUNGEONS_SETUP}
uistub.openTabs({ { "preview/durotar", 1 } }, 1)
local DT = Polestar.UI.DungeonToast
log[914], ready[1486] = nil, nil
DT.Show(DT.Candidates(20, "any")[1])`;
const NARROW = 'Polestar.UI.GuideFrame.frame:SetWidth(Polestar.UI.MIN_WIDTH); Polestar.UI.ClassToast.Place(false)';
const DRUID_CARD = `${CLASS_CARD}; uistub.player.class = "DRUID"; uistub.openTabs({ { "preview/darkshore-druid", 1 } }, 1)`;
const WARRIOR_CARD = `${CLASS_CARD}; uistub.player.class, uistub.player.race, uistub.player.level = "WARRIOR", "Human", 30; uistub.openTabs({ { "preview/whirlwind", 1 } }, 1)`;
// The guide kinds' regions (UI/GuideFrameKindCraft.lua) over sample models, as Engine.KindModel hands them
// (Core/KindCraft.lua builds them from the guide and the client). The numbers are the Tailoring guide's own:
// Woolen Cape (yellow 80, grey 115) to 100 from 75, about 21 crafts still to go at 87; Wool Cloth from Blackrock
// Grunts in Redridge (19-23), 38 minutes for the rest; the section's shopping list.
// state: "get" (the get step: Mix farms the wool), "buy" (the player picked the Auction House, priced), "craft"
// (the craft step), "selfFound" (no Auction House way), "learn" (the skill not learned yet, the craft step).
function kindProfession(state = 'get') {
	return `${KIND_MAPS}
${TABS}
uistub.setGuide(uistub.tailoring, 2)
local S = ${JSON.stringify(state)}
local function covers(view) local c = {} for i in ipairs(view and view.goals or {}) do c[#c + 1] = i end return c end
local craft = S == "craft" or S == "learn"
local ways = {
	{ way = "gather", verb = "farm", npc = "Blackrock Grunt", map = 1433, minutes = 38, rate = 57, current = S ~= "buy", goalIndex = 1 },
	{ way = "buy", toGet = 36, copper = S == "buy" and 36 * 38 or nil, current = S == "buy", goalIndex = 2 },
}
if S == "selfFound" then ways[2] = nil end
local models = {
	meter = { kind = "skill", name = "Tailoring", nameKind = "skill", value = S == "learn" and 0 or 87, max = S == "learn" and 0 or 150,
		frac = S == "learn" and 0 or 87 / 150, learned = S ~= "learn" },
	stretch = craft and { item = 2584, name = "Woolen Cape", colour = S ~= "learn" and "yellow" or nil, yellow = 80, green = 97, grey = 115, moveOn = 100,
		rank = 87, made = 13, left = 21, learned = S ~= "learn", spell = "Tailoring", step = 2, goalIndex = 2, done = false } or nil,
	get = not craft and { items = { { item = 2592, name = "Wool Cloth", need = 66, have = 30, goalIndex = 1, done = false, ways = ways } } } or nil,
	shopping = { met = 1, rows = {
		{ item = 2592, name = "Wool Cloth", have = 30, need = 66, toGet = 36, way = S == "buy" and "buy" or "gather" },
		{ item = 2321, name = "Fine Thread", have = 68, need = 68, toGet = 0, way = "vendor" },
		{ item = 4306, name = "Silk Cloth", have = 44, need = 424, toGet = 380, way = "buy" } },
		buy = { { item = 4306, name = "Silk Cloth", count = 380 } } },
}
local E = Polestar.Engine
E.GuideKind = function() return "profession" end
E.KindModel = function(region, view)
	local m = models[region]
	if type(m) == "table" and region ~= "shopping" then m.covers = covers(view) end
	return m
end
uistub.update()`;
}
// Gathering areas in the profession window (UI/GuideFrameKindCraft.lua) over sample models as Engine.KindModel
// hands them (Core/KindCraft.lua's `areas` and `get` from Engine.AreaChoices): Mining 1-300 at "Copper (1-50)", a
// level 9 Tauren in Mulgore at Mining 23. state: "mine" (three areas, Red Cloud Mesa the best and the arrow's),
// "get" (Mining's Get Copper Ore: the gathering guide's one way, its areas under it), "smith" (Blacksmithing's Get
// Rough Stone: mine it or buy it, mining taken), "smithBuy" (the same, buying taken), "safe" (a level 2: none safe
// yet), "out" (the pick mined out: try the next), "herb" (Herbalism in Durotar), "skin" (Skinning in Mulgore: beasts
// and their levels). With POLESTAR_CLIENT_ART (a local render) the rows wear the client's icons (the professions',
// the Skinning Knife, the materials'), pulled into it by tools/studio/art.js; the committed renders keep the glyphs.
const AREA_ICONS = { spell: { 2575: 136248, 2366: 136065 }, item: { 7005: 135637, 6256: 132932, 2770: 134566, 2835: 135232 } };
function kindAreas(state = 'mine') {
	const lua = (o) => `{ ${Object.entries(o).map(([k, v]) => `[${k}] = ${v}`).join(', ')} }`;
	const icons = CLIENT_ART ? `local SPELL, ITEM = ${lua(AREA_ICONS.spell)}, ${lua(AREA_ICONS.item)}
Polestar.Compat.SpellIcon = function(id) return SPELL[id] end
Polestar.Compat.ItemIcon = function(id) return ITEM[id] end
` : '';
	return `${icons}local MAPS = { [1412] = "Mulgore", [1411] = "Durotar", [1440] = "Ashenvale" }
local mapName = Polestar.Compat.GetMapName
Polestar.Compat.GetMapName = function(id) return MAPS[id] or (mapName and mapName(id)) end
local S = ${JSON.stringify(state)}
local smith = S == "smith" or S == "smithBuy"
-- Fishing 75-150 with its lure row (\`use <lure> optional lure\`): on the way (no row), at the water with no lure on the
-- pole (the row), the lure on (no row).
-- At Orgrimmar's zeppelin tower (fishZeppelin: the outdoor waters, the city's canals last and out of the three) and at
-- the Ratchet shore (fishShore: "you're here" only there).
local city = S == "fishZeppelin" or S == "fishShore"
local fish = S == "fishTravel" or S == "fishAt" or S == "fishLured" or city
local line = ({ herb = "Herbalism", skin = "Skinning" })[S] or (smith and "Blacksmithing") or (fish and "Fishing") or "Mining"
local title = ({ herb = "Peacebloom and Silverleaf (1-15)", skin = "Beasts of level 1-6 (1-50)", get = "Get Copper Ore", smith = "Get Rough Stone", smithBuy = "Get Rough Stone" })[S] or (fish and "Fish lakes and coasts until 150") or "Copper (1-50)"
local skillGoal = { t = "skill", index = 1, verb = "Raise", subject = line, subjectKind = "skill", text = "Raise " .. line .. " to " .. (S == "herb" and 15 or fish and 150 or 50),
	progress = { cur = S == "safe" and 1 or S == "herb" and 8 or fish and 112 or 23, max = S == "herb" and 15 or fish and 150 or 50, kind = "count" }, status = "active" }
local G = { id = "preview/gathering", pack = "guides", title = line .. " 1-300", category = "Professions", minLevel = 1, maxLevel = 60, zone = 1412, zoneName = "Mulgore",
	author = "Polestar", version = 1, steps = {
	{ title = "Learn " .. line, goals = { { t = "train", verb = "Train", subject = "Apprentice " .. line, subjectKind = "skill", status = "done" } } },
	{ title = title, goals = { skillGoal, fish and { t = "use", index = 2, verb = "Use", subject = "Nightcrawlers", subjectKind = "item", text = "Put Nightcrawlers on the pole", item = 6530,
		optional = true, lure = true, tickable = true, status = S == "fishAt" and "active" or "na" } or nil } },
} }
uistub.guides[G.id] = G; table.insert(uistub.order, G.id)
uistub.openTabs({ { uistub.elwynn, 3 }, { G.id, 2 }, { uistub.stormwindRep, 2 } }, 2)
local function A(i, name, count, safeFrom, minutes, extra)
	local a = { i = i, name = name, zone = "Mulgore", map = 1412, count = count, safeFrom = safeFrom, minutes = minutes }
	for k, v in pairs(extra or {}) do a[k] = v end
	return a
end
local areas
if S == "herb" then
	areas = { verb = "herb", list = { A(1, "Valley of Trials", 14, 1, 0, { here = true, best = true, current = true }), A(2, "Near Razor Hill, Durotar", 11, 3, 3) } }
elseif S == "skin" then
	areas = { verb = "skin", list = { A(1, "Near Bloodhoof Village, Mulgore", 22, 1, 0, { here = true, best = true, current = true, levels = { min = 1, max = 3 } }),
		A(2, "Red Cloud Mesa", 18, 3, 2, { levels = { min = 2, max = 6 } }), A(3, "The Golden Plains", 15, 6, 5, { levels = { min = 4, max = 8 } }) } }
elseif S == "safe" then
	areas = { verb = "mine", list = {}, safeFrom = 6, what = "Copper Ore" }
elseif city then
	local at = S == "fishShore"
	areas = { verb = "fish", list = { at and A(3, "Near Ratchet, The Barrens", 4, 10, 0, { here = true, best = true, current = true, zone = "The Barrens", map = 1413 })
		or A(1, "Falfarren River", 1, 25, 4, { best = true, current = true, zone = "Ashenvale", map = 1440 }),
		at and A(4, "The Merchant Coast", 3, 10, 2, { zone = "The Barrens", map = 1413 }) or A(2, "Night Run", 1, 26, 5, { zone = "Ashenvale", map = 1440 }),
		at and A(5, "The Stagnant Oasis", 10, 15, 4, { zone = "The Barrens", map = 1413 }) or A(3, "Near Ratchet, The Barrens", 4, 10, 5, { zone = "The Barrens", map = 1413 }) } }
elseif fish then
	local at = S ~= "fishTravel"
	areas = { verb = "fish", list = { A(1, "Falfarren River", 1, 25, at and 0 or 6, { here = at, best = true, current = true, zone = "Ashenvale", map = 1440 }),
		A(2, "Night Run", 1, 26, at and 1 or 7, { zone = "Ashenvale", map = 1440 }), A(3, "Mystral Lake", 1, 18, at and 3 or 4, { zone = "Ashenvale", map = 1440 }) } }
else
	areas = { verb = "mine", list = { A(3, "Red Cloud Mesa", 12, 1, 0, { here = S ~= "out", best = true, current = true }),
		A(1, "Near Bael'dun Digsite, Mulgore", 9, 8, 4), A(2, "The Venture Co. Mine", 14, 9, 7) } }
	if S == "out" then areas.out = { name = "Red Cloud Mesa", next = "Near Bael'dun Digsite, Mulgore", nextC = { map = 1412, area = "Bael'dun Digsite", near = true }, i = 1 } end
end
areas.step, areas.goalIndex = 2, 1
local models = {
	meter = fish and { kind = "skill", name = line, nameKind = "skill", value = 112, max = 150, frac = 112 / 150, learned = true }
		or { kind = "skill", name = line, nameKind = "skill", value = S == "safe" and 1 or 23, max = 75, frac = (S == "safe" and 1 or 23) / 75, learned = true },
}
if S == "get" then
	G.steps[2].goals = { { t = "collect", index = 1, status = "active" } }
	models.get = { items = { { item = 2770, name = "Copper Ore", need = 40, have = 12, goalIndex = 1, done = false, ways = {
		{ way = "gather", verb = "mine", map = 1412, areas = areas, current = true, goalIndex = 1 } } } }, covers = { 1 } }
elseif smith then
	local buy = S == "smithBuy"
	G.steps[2].goals = { { t = "collect", index = 1, status = buy and "na" or "active" }, { t = "auction", index = 2, status = buy and "active" or "na" } }
	models.meter.value, models.meter.frac = 23, 23 / 75
	models.get = { items = { { item = 2835, name = "Rough Stone", need = 40, have = 12, goalIndex = buy and 2 or 1, done = false, ways = {
		{ way = "gather", verb = "mine", map = 1412, areas = areas, current = not buy, goalIndex = 1 },
		{ way = "buy", toGet = 28, copper = 28 * 15, current = buy, goalIndex = 2 } } } }, covers = { 1, 2 } }
else
	models.areas = { goal = skillGoal, step = 2, goalIndex = 1, verb = areas.verb, areas = areas, covers = { 1 } }
end
local E = Polestar.Engine
E.GuideKind = function() return "profession" end
E.KindModel = function(region) return models[region] end
uistub.update()`;
}
// A reputation guide (Stormwind's cloth): the standing, the turn-in of 60 Wool Cloth at Clavicus Knavingham
// (the Dwarven District), the guide's next cloth quests. No reputation value in the data for the donation: no
// "about N turn-ins". state "short" (30 more wool), "ready" (one turn-in in the bags).
function kindRep(state = 'short') {
	return `${KIND_MAPS}
${TABS}
local sg = uistub.guides[uistub.stormwindRep]
-- The sample step's area goal is the guide's own business, not the cloth drive's: the step's goals are the
-- standing, the wool and the drive's achievement, which More reputation takes in.
table.remove(sg.steps[2].goals, 3)
uistub.setGuide(uistub.stormwindRep, 2)
local S = ${JSON.stringify(state)}
local models = {
	meter = { kind = "rep", name = "Stormwind", nameKind = "faction", value = 2150, max = 6000, rank = "Friendly", standing = 5, known = true,
		frac = 2150 / 6000, seg = { 2150 / 6000, 2150 / 6000 }, ticks = {}, line = { toNext = 3850, next = "Honored" } },
	turnin = { quest = 7791, title = "A Donation of Wool", items = { { item = 2592, count = 60, name = "Wool Cloth" } }, npc = "Clavicus Knavingham", map = 1453,
		ready = S == "ready" and 1 or 0, short = S ~= "ready" and { item = 2592, name = "Wool Cloth", count = 30 } or nil, step = 2, goalIndex = 2 },
	more = { covers = { 3 }, { quest = 9001, title = "Friend of the Crown", rep = 500, once = true, progress = { cur = 3, max = 5 }, current = true, step = 2, goalIndex = 3 },
		{ quest = 7793, title = "A Donation of Silk", once = true }, { quest = 7794, title = "A Donation of Mageweave", once = true },
		{ quest = 7795, title = "A Donation of Runecloth", once = true } },
}
local E = Polestar.Engine
E.GuideKind = function() return "reputation" end
E.KindModel = function(region, view)
	local m = models[region]
	if type(m) == "table" and (region == "meter" or region == "turnin") then m.covers = { 1, 2 } end
	return m
end
uistub.update()`;
}
// A paired profession guide (Skinning + Leatherworking): its two skill lines and a get step whose gathering way is
// Skinning's. Models as Core/KindCraft.lua hands them; the numbers are the guide's own first Light Leather stretch, the
// character at Skinning 58 and Leatherworking 31. Every layout and mode stacks the two lines in the window, as a
// single guide's one.
function kindPair() {
	return `${KIND_MAPS}
${TABS}
uistub.setGuide(uistub.tailoring, 2)
local function covers(view) local c = {} for i in ipairs(view and view.goals or {}) do c[#c + 1] = i end return c end
local models = {
	meter = { kind = "skill", pair = {
		{ kind = "skill", name = "Skinning", nameKind = "skill", value = 58, max = 75, frac = 58 / 75, learned = true },
		{ kind = "skill", name = "Leatherworking", nameKind = "skill", value = 31, max = 75, frac = 31 / 75, learned = true },
	} },
	get = { items = { { item = 2318, name = "Light Leather", need = 34, have = 12, goalIndex = 1, done = false, ways = {
		{ way = "gather", verb = "skin", npc = "Mottled Raptor", map = 1433, minutes = 17, rate = 78, current = true, goalIndex = 1 },
		{ way = "buy", toGet = 22, copper = 22 * 26, current = false, goalIndex = 2 } } } } },
	shopping = { met = 0, rows = { { item = 2318, name = "Light Leather", have = 12, need = 34, toGet = 22, way = "gather" } }, buy = {} },
}
local E = Polestar.Engine
E.GuideKind = function() return "profession" end
E.SkillBar = function() return { line = 393, rank = 58, max = 75, next = 75 }, { line = 165, rank = 31, max = 75, next = 51 } end
local names = { [393] = "Skinning", [165] = "Leatherworking" }
Polestar.Compat.GetSkillLineName = function(line) return names[line] end
E.KindModel = function(region, view)
	local m = models[region]
	if type(m) == "table" and region ~= "shopping" then m.covers = covers(view) end
	return m
end
uistub.update()
-- The XP row says nothing for a profession guide whose meter shows (GF.SkillInRow): drawn as the live window has it.
Polestar.UI.GuideFrame.UpdateXP()`;
}
const ATLAS = [{ name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }];
const GUIDE_CARDS = ['PolestarGuideFrame', 'PolestarGuideFrameCards'];
// A long step under a small height cap (#3007): nine goals, the last current, a long tip kept open, five steps of
// Up next; Maximum height at 20 % of the screen.
const CAP_SCENE = `local function G(t, f) f.t = t; return f end
local goals = {}
for i = 1, 9 do goals[i] = G("kill", { verb = "Kill", subject = "Mottled Boar " .. i, subjectKind = "npc", npc = 3098 + i, progress = { cur = 0, max = 8 }, status = i == 9 and "active" or "pending" }) end
local steps = { { title = "Valley of Trials", goals = goals, note = "Kobolds wander the mine entrance. Pull them one at a time; the vermin hit softly but come in pairs. Keep the boars' tusks for the next camp, and sell the rest in Razor Hill." } }
for i = 2, 8 do steps[i] = { title = "Later step " .. i, goals = { G("kill", { verb = "Kill", subject = "Boar " .. i, subjectKind = "npc", npc = 3000 + i, status = "pending" }) } } end
uistub.guides["test/cap"] = { id = "test/cap", pack = "guides", title = "Durotar", faction = "Horde", category = "Leveling", minLevel = 1, maxLevel = 12, zone = 1411, zoneName = "Durotar", author = "Polestar", version = 1, steps = steps }
table.insert(uistub.order, "test/cap")
Polestar.Set("ui.upcoming", 5)
Polestar.Set("ui.notesOpen", true)
Polestar.Set("ui.maxHeight", 0.2)
uistub.setGuide("test/cap", 1)
stub.advance(1)`;
// The farm spots' and towns' names (the preview's maps have none of their own).
const KIND_MAPS = `local KIND_MAPS = { [1433] = "Redridge Mountains", [1431] = "Duskwood", [1453] = "Stormwind City" }
local mapName = Polestar.Compat.GetMapName
Polestar.Compat.GetMapName = function(id) return KIND_MAPS[id] or (mapName and mapName(id)) end`;
// Hillsbrad Foothills (Horde 29-33) for a character who did the 22-25 guide: steps 10-20 are the
// Battle of Hillsbrad and The Rescue catch-up (`when !turnedin 529` / `!turnedin 498`), which no longer
// apply; the step browser opened at step 21.
const SKIPPED_RUN = `local HB = 1424
local function S(title, status, goals, why) return { title = title, why = why, goals = goals } end
local function g(t, verb, subject, kind, status, extra)
	local x = { t = t, verb = verb, subject = subject, subjectKind = kind, map = HB, x = 61.0, y = 20.0, status = status }
	for k, v in pairs(extra or {}) do x[k] = v end
	return x
end
local function done(title, verb, subject, kind) return { title = title, goals = { g(verb == "Fly to" and "fly" or "goto", verb, subject, kind, "done") } } end
local WHY_B = "Only before “The Battle of Hillsbrad” is handed in"
local WHY_R = "Only before “The Rescue” is handed in"
local function na(title, why) return { title = title, why = why, goals = { g("talk", "Talk to", title, "npc", "na") } } end
local steps = {
	done("Freewind Post flight master", "Go to", "Freewind Post", "place"),
	done("Fly to the Crossroads", "Fly to", "the Crossroads", "place"),
	done("Korran", "Go to", "Korran", "place"),
	done("Fly to Orgrimmar", "Fly to", "Orgrimmar", "place"),
	done("Train", "Go to", "your trainer", "place"),
	done("Belgrom Rockmaul", "Go to", "Belgrom Rockmaul", "place"),
	done("Zeppelin to Undercity", "Go to", "the zeppelin tower", "place"),
	done("The Undercity", "Go to", "the Undercity", "place"),
	done("Fly to Tarren Mill", "Fly to", "Tarren Mill", "place"),
	na("High Executor Darthalia", WHY_B), na("Krusk", WHY_R), na("Hillsbrad Fields", WHY_B), na("Tarren Mill", WHY_B),
	na("Hillsbrad Peasants", WHY_B), na("Tarren Mill", WHY_B), na("Durnholde Keep", WHY_R), na("The smithy", WHY_B),
	na("Krusk", WHY_R), na("High Executor Darthalia", WHY_B), na("Tarren Mill", WHY_B),
	{ title = "Helcular's Rod", goals = { g("collect", "Collect", "Helcular's Rod", "item", "active", { item = 3708, quest = 552, detail = "for Helcular's Rod", progress = { cur = 0, max = 1 } }) } },
	{ title = "Level 30", goals = { g("level", "Reach", "level 30", "text", "pending") } },
	{ title = "Town hall", goals = { g("kill", "Kill", "Magistrate Burnside", "npc", "pending", { detail = "for Battle of Hillsbrad" }), g("interact", "Use", "Hillsbrad Proclamation", "object", "pending") } },
	{ title = "Tarren Mill", goals = { g("turnin", "Turn in", "Battle of Hillsbrad", "quest", "pending", { npcName = "High Executor Darthalia" }) } },
}
local G = uistub.guides[uistub.elwynn]
G.title, G.faction, G.zoneName, G.minLevel, G.maxLevel, G.steps = "Hillsbrad Foothills & Arathi Highlands", "Horde", "Hillsbrad Foothills", 29, 33, steps
uistub.player.faction, uistub.player.race, uistub.player.class, uistub.player.level = "Horde", "Orc", "WARRIOR", 30
uistub.openTabs({ { uistub.elwynn, 21 } }, 1)
uistub.setStep(21)
Polestar.UI.StepList.Toggle(true)`;
// Thousand Needles & Desolace (Horde 30-33) at 30 without Test of Faith, Skip grey quests on (#2634): at Jandia
// the window says what the route left out here (`step`: 2), or, on the Level 32 grind (3), why it grinds, what is
// worth doing near and the cleanup nudge for quests off the route. `open`: the left-out line opened.
const leftOut = (step, open) => `local TN = 1441
local function g(t, verb, subject, kind, status, extra)
	local x = { t = t, verb = verb, subject = subject, subjectKind = kind, map = TN, x = 46.2, y = 51.5, status = status }
	for k, v in pairs(extra or {}) do x[k] = v end
	return x
end
local steps = {
	{ title = "Prate Cloudseer", goals = { g("turnin", "Turn in", "Message to Freewind Post", "quest", "done", { npcName = "Cliffwatcher Longhorn" }) } },
	{ title = "Jandia", goals = {
		g("accept", "Accept", "Stop the Screeching", "quest", "active", { npc = 4877, npcName = "Jandia" }),
		g("accept", "Accept", "Stolen Freewind Supplies", "quest", "pending", { npc = 4877, npcName = "Jandia" }) } },
	{ title = "Level 32", goals = {
		g("goto", "Go to", "Scorpid Reavers", "place", "done", { x = 75.0, y = 60.0 }),
		g("level", "Reach", "level 32", "text", "active", { level = 32 }) } },
}
local G = uistub.guides[uistub.elwynn]
G.title, G.faction, G.zoneName, G.minLevel, G.maxLevel, G.steps = "Thousand Needles & Desolace", "Horde", "Thousand Needles", 30, 33, steps
uistub.player.faction, uistub.player.race, uistub.player.class, uistub.player.level = "Horde", "Tauren", "WARRIOR", 31
local E = Polestar.Engine
E.LeftOutHere = function(i)
	if i ~= 2 then return {} end
	return {
		{ quest = 1150, title = "Test of Endurance", kind = "pre", text = "Requires “Test of Faith” first", fix = { kind = "chain", quest = 1150 }, step = 2 },
		{ quest = 6462, title = "Troll Charm", kind = "catchup", text = "Pays 60% XP at your level and is out of the way (Skip grey quests)", fix = { kind = "skipGrey" }, step = 2 },
	}
end
E.GrindHint = function(i) if i == 3 then return { lo = 32, hi = 35, nearby = { { quest = 5147, title = "WANTED: Arnak Grimtotem", share = 1, step = 2 } } } end end
Polestar.RoutePlan = Polestar.RoutePlan or {}
Polestar.RoutePlan.OffRoute = function() return { { quest = 220, title = "Call of Water" }, { quest = 4821, title = "Alien Egg" }, { quest = 4865, title = "Serpent Wild" } } end
uistub.openTabs({ { uistub.elwynn, ${step} } }, 1)
uistub.setStep(${step})
${open ? `for _, l in ipairs(Polestar.UI.GuideFrame.lines) do
	if l:IsShown() and (l.Text:GetText() or ""):find("left out here", 1, true) then stub.RunScript(l, "OnClick", "LeftButton") break end
end` : ''}`;
const LOOKS = ['polestar', 'hearth', 'halo', 'forever', 'blizzard', 'classic'];
// The dungeon kind (docs/DESIGN.md, "The Guide Window" and "The Dungeon Tracker"): every built-in look,
// Polestar's own and Polestar_Skins' (loaded whole for the scene).
const ALL_LOOKS = [...LOOKS, 'atlas', 'aurora', 'beacon', 'hairline', 'lanterns', 'lumen', 'sheen', 'umbra', 'vellum', 'waymark'];
const SKINS_ADDON = ['Polestar_Skins'];
// Polestar_Skins registers its skins and the Atlas layout when Polestar loads installed skins (as the
// settings' list does). A skin's preset names settings of the route lines, the arrow and the pins, whose
// modules the scenes leave out: their defaults stand in (Maps/RouteLines.lua, Nav/Arrow.lua, Nav/Pins.lua,
// Nav/Upcoming.lua), so no skin is refused.
const INSTALLED_SKINS = `Polestar.RegisterDefaults("nav", { lineStyle = "line", lineWidth = 3, walkColor = false, routeChevrons = false,
	lineOutline = 1, arrowBacking = false, arrowBackingAlpha = 0.6, arrowGlow = true, arrowGlowStrength = 1, arrowOutline = "OUTLINE",
	minimapIconSize = 1, worldIconSize = 1, stepPinSize = 1, stepNumberSize = 1 })
Polestar.Theme.LoadInstalledSkins()`;
const look = (skin) => `${INSTALLED_SKINS}; Polestar.Set("ui.skin", "${skin}")`;
const ATLAS_LAYOUT = `${INSTALLED_SKINS}; Polestar.Set("ui.layout", "atlas")`;
// Outside: the Wailing Caverns pick-up guide of the dungeons fixture (a dungeon guide: kind "dungeon") on its first
// step (`step`: a Lua expression for another, the last: `#def.steps`), the level 20 Tauren of the Dungeons scenes in
// the Barrens; the window's Engine stand-in answers the guide's kind and the regions' models from the real one.
const kindDungeon = (extra = '', { key = 'wailing-caverns', step = '1', after = '' } = {}) => `${clientArtLua()}${DUNGEONS_SETUP}
local E, RE = Polestar.Engine, uistub.realEngine
E.KindModel = function(r, v, k) return RE.KindModel(r, v, k) end
E.GuideKind = function() return Polestar.GuideKinds.Of(E.GetGuide()) end
-- Travel as the Lookup scenes take it (a walk on one map, a long trip across), and the maps' names.
Polestar.TravelCost = function(a, b)
	if a.map ~= b.map then return 900 end
	return 20 + math.sqrt((a.x - b.x) ^ 2 + (a.y - b.y) ^ 2) * 9
end
Polestar.Compat.MapName = Polestar.Compat.GetMapName
${extra}
local def = Polestar.Dungeons.PickupGuide("${key}")
def.id, def.pack = "lookup/pickup/${key}", "lookup"
-- The window's Engine stand-in shows a step's goals as given: each gets the words and state the real Engine
-- gives its view (the verb and subject, a count's 0/N, the first goal the one to do now).
local VERB = { accept = "Accept", turnin = "Turn in", kill = "Kill", collect = "Collect", use = "Use", talk = "Talk to", interact = "Click", ["goto"] = "Enter" }
for _, s in ipairs(def.steps) do
	for gi, g in ipairs(s.goals) do
		if VERB[g.t] and not g.verb then
			g.verb = VERB[g.t]
			g.subject = (g.t == "kill" and g.target) or ((g.t == "collect" or g.t == "use") and g.itemName) or (g.t == "talk" and g.npcName)
				or (g.t == "interact" and g.objName) or (g.t == "goto" and g.text) or g.title
			g.subjectKind = (g.t == "accept" or g.t == "turnin") and "quest" or ((g.t == "kill" or g.t == "talk") and "npc") or (g.t == "goto" and "place") or "item"
			if (g.count or 1) > 1 then g.progress = { cur = 0, max = g.count } end
			g.status = g.status or (gi == 1 and "active" or "pending")
		end
	end
end
uistub.guides[def.id] = def
uistub.setGuide(def.id, ${step})
${after}`;
// Maps loads too: the travel time, the instances this hour, and the tracker floating as the instance
// tracker does (Maps.CompactFrame).
const KIND_FILES = [...FILES.slice(0, 2), 'Maps/Maps.xml', ...FILES.slice(2)];
const kindPanel = (extra, opts = {}) => ({ dungeons: true, roots: GUIDE, files: KIND_FILES, addons: SKINS_ADDON, ...opts, script: kindDungeon(extra, opts) });
// The work out in the world before the way in (#4379): the Ruins of Lordaeron for a level 15 Forsaken warrior by
// Deathguard Linnea in Tirisfal (game names; places from the Codex, the chains' mobs and items sample ones):
// The Wrath of Rath'mael waits on Rear Guard Patrol (8 + 8 kills) and its follow-up, The New Plague on the
// three parts of A Recipe For Death. ROL_DONE: the chains done, the four pick-ups alone. MARAUDON: The Pariah's
// Instructions' Amulet of Union from five gems, Kolk's out in the outer caves, Maraudos's inside.
const OUTSIDE_WORLD = `uistub.player.level, uistub.player.race, uistub.player.class, uistub.player.faction = 15, "Scourge", "WARRIOR", "Horde"
UnitRace = function() return "Undead", "Scourge", 5 end
UnitLevel = function() return 15 end
local C, D = Polestar.Codex, Polestar.Dungeons
local function npc(id, name, map, x, y) return { id = id, name = name, faction = "H", spawns = { { map = map, x = x, y = y } } } end
local function mob(id, name, map, x, y) return { id = id, name = name, spawns = { { map = map, x = x, y = y } } } end
local function inside(id, name, key) return { id = id, name = name, instance = key, spawns = {} } end
local function drop(id, name, from) return { id = id, name = name, sources = { { type = "drop", npc = from, chance = 60 } } } end
local function quest(id, title, giver, objectives, pre, level)
	return { id = id, title = title, level = level or 22, minLevel = 6, faction = "H", start = { npc = { giver }, object = {}, item = {} },
		["end"] = { npc = { giver }, object = {} }, objectives = objectives, pre = pre or {}, preAny = {} }
end
local function pq(id, title) return { id = id, title = title, faction = "Horde", level = 22, minLevel = 15, chain = {} } end
NPCS, ITEMS, QUESTS, DONE = {}, {}, {}, {}
C.Quest = function(id) return QUESTS[id] end
C.Npc = function(id) return NPCS[id] end
C.Item = function(id) return ITEMS[id] end
C.Object = function() return nil end
Polestar.Compat.IsQuestCompleted = function(id) return DONE[id] or false end
Polestar.Compat.IsOnQuest = function() return false end
Polestar.Compat.IsQuestReadyForTurnIn = function() return false end
function usePage(page)
	local by = {}
	for _, q in ipairs(page.quests) do by[q.id] = q end
	D.Get = function(k) return k == page.key and page or nil end
	D.List = function() return { page } end
	D.Find = function(t) return (t == page.name or t == page.key) and page.key or nil end
	D.Quests = function(k) return k == page.key and page.quests or {} end
	D.Quest = function(k, id) return k == page.key and by[id] or nil end
	D.Bosses = function() return {} end
	D.Art = function() return nil end
	D.Entrance = function() local e = page.entrance; return e.map, e.x, e.y end
	D.Attunements = function() return {} end
end`;
const ROL = `${OUTSIDE_WORLD}
Polestar.Compat.GetPlayerMapPosition = function() return 1420, 65, 61 end
local K = "ruins-of-lordaeron"
for id, n in pairs({ [1495] = npc(1495, "Deathguard Linnea", 1420, 65.4, 60.2), [251001] = npc(251001, "Deathguard Kristof", 1420, 65.1, 60.2),
	[1518] = npc(1518, "Apothecary Johaan", 1420, 59.4, 52.4), [11835] = npc(11835, "Theodore Griffs", 1458, 46.5, 71.6),
	[250686] = npc(250686, "Tabitha Heartweaver", 1421, 44.5, 42.9), [266484] = npc(266484, "Morbin Lightbane", 1458, 57.9, 89.5),
	[1529] = mob(1529, "Bleeding Horror", 1420, 72, 62), [1532] = mob(1532, "Wandering Spirit", 1420, 74, 60), [90002] = mob(90002, "Riptear", 1420, 70, 66),
	[1553] = mob(1553, "Greater Duskbat", 1420, 52, 58), [1508] = mob(1508, "Young Scavenger", 1420, 55, 45), [1778] = mob(1778, "Ferocious Grizzled Bear", 1421, 40, 30),
	[250657] = inside(250657, "Rath'mael", K), [250483] = inside(250483, "Witherfang", K), [90001] = inside(90001, "Stitched Horror", K) }) do NPCS[id] = n end
ITEMS[286326], ITEMS[3264], ITEMS[3265], ITEMS[3253] = drop(286326, "Riptear's Heart", 90002), drop(3264, "Duskbat Wing", 1553), drop(3265, "Scavenger Paw", 1508), drop(3253, "Grizzled Bear Heart", 1778)
ITEMS[275443] = { id = 275443, name = "Highly Toxic Strain", sources = { { type = "drop", npc = 250483, chance = 100, instance = K } } }
ITEMS[268580] = { id = 268580, name = "Intact Limbs", sources = { { type = "drop", npc = 90001, chance = 50, instance = K } } }
QUESTS[356] = quest(356, "Rear Guard Patrol", 1495, { { type = "kill", id = 1529, count = 8, text = "Bleeding Horror" }, { type = "kill", id = 1532, count = 8, text = "Wandering Spirit" } }, {}, 11)
QUESTS[99156] = quest(99156, "Rear Guard Patrol", 1495, { { type = "item", id = 286326, count = 1, text = "Riptear's Heart" } }, { 356 }, 13)
QUESTS[92422] = quest(92422, "The Wrath of Rath'mael", 251001, { { type = "kill", id = 250657, count = 1, text = "Rath'mael" } }, { 99156 })
QUESTS[447] = quest(447, "A Recipe For Death", 1518, { { type = "item", id = 3264, count = 6, text = "Duskbat Wing" } }, {}, 12)
QUESTS[450] = quest(450, "A Recipe For Death", 1518, { { type = "item", id = 3265, count = 6, text = "Scavenger Paw" } }, { 447 }, 13)
QUESTS[451] = quest(451, "A Recipe For Death", 1518, { { type = "item", id = 3253, count = 1, text = "Grizzled Bear Heart" } }, { 450 }, 14)
QUESTS[95216] = quest(95216, "The New Plague", 11835, { { type = "item", id = 275443, count = 1, text = "Highly Toxic Strain" } }, { 451 })
QUESTS[92401] = quest(92401, "A Frightened Request", 250686, {})
QUESTS[92421] = quest(92421, "Light's Justice", 266484, { { type = "item", id = 268580, count = 25, text = "Intact Limbs" } })
usePage({ key = K, name = "Ruins of Lordaeron", map = 2999, minLevel = 15, maxLevel = 22, floor = 18, players = 5, zone = 1458, zoneName = "Undercity",
	entrance = { map = 1458, x = 72.8, y = 11.5 },
	quests = { pq(92401, "A Frightened Request"), pq(92421, "Light's Justice"), pq(92422, "The Wrath of Rath'mael"), pq(95216, "The New Plague") } })`;
const ROL_DONE = `${ROL}
for _, id in ipairs({ 356, 99156, 447, 450, 451 }) do DONE[id] = true end`;
const MARAUDON = `${OUTSIDE_WORLD}
uistub.player.level = 46; UnitLevel = function() return 46 end
Polestar.Compat.GetPlayerMapPosition = function() return 1443, 44, 84 end
local K = "maraudon"
NPCS[13717] = npc(13717, "Centaur Pariah", 1443, 46.1, 86.4)
NPCS[13742], NPCS[13741], NPCS[13740] = mob(13742, "Kolk", 1443, 29.8, 60.3), mob(13741, "Gelk", 1443, 29.1, 57.2), mob(13740, "Magra", 1443, 35.2, 60.2)
NPCS[13739], NPCS[13738] = inside(13739, "Maraudos", K), inside(13738, "Veng", K)
NPCS[13718] = mob(13718, "The Nameless Prophet", 1443, 28.1, 63)
ITEMS[17761], ITEMS[17762], ITEMS[17763] = drop(17761, "Gem of the First Khan", 13742), drop(17762, "Gem of the Second Khan", 13741), drop(17763, "Gem of the Third Khan", 13740)
ITEMS[17764] = { id = 17764, name = "Gem of the Fourth Khan", sources = { { type = "drop", npc = 13739, chance = 100, instance = K } } }
ITEMS[17765] = { id = 17765, name = "Gem of the Fifth Khan", sources = { { type = "drop", npc = 13738, chance = 100, instance = K } } }
ITEMS[17757] = drop(17757, "Amulet of Spirits", 13718)
ITEMS[17758] = { id = 17758, name = "Amulet of Union", sources = {} }
QUESTS[7067] = quest(7067, "The Pariah's Instructions", 13717, { { type = "item", id = 17758, count = 1, text = "Amulet of Union", madeFrom = { 17761, 17762, 17763, 17764, 17765, 17757 } } }, {}, 48)
usePage({ key = K, name = "Maraudon", map = 349, minLevel = 46, maxLevel = 55, floor = 48, players = 5, zone = 1443, zoneName = "Desolace",
	entrance = { map = 1443, x = 31, y = 60.8 }, quests = { pq(7067, "The Pariah's Instructions") } })`;
// Blackfathom Deeps for a level 27 Tauren (Fitz's check; game names, the places roughly, the chains' mobs and items
// sample ones): over the floor of 24, so no ready line; the picture and name, the stop's quests, the way in.
const BFD = `${OUTSIDE_WORLD}
uistub.player.level = 27; UnitLevel = function() return 27 end
Polestar.Compat.GetPlayerMapPosition = function() return 1413, 49.5, 57.9 end
local K = "blackfathom-deeps"
NPCS[3230], NPCS[3231] = npc(3230, "Doan Karhan", 1413, 49.8, 57.9), npc(3231, "Je'neu Sancrea", 1440, 11.8, 34.3)
NPCS[3232], NPCS[3233] = inside(3232, "Twilight Lord Kelris", K), inside(3233, "Ghamoo-ra", K)
ITEMS[5359], ITEMS[5360] = { id = 5359, name = "Soran'ruk Fragment", sources = { { type = "drop", npc = 3232, chance = 100, instance = K } } }, { id = 5360, name = "Ghamoo-ra's Shell", sources = { { type = "drop", npc = 3233, chance = 100, instance = K } } }
QUESTS[971] = quest(971, "The Orb of Soran'ruk", 3230, { { type = "item", id = 5359, count = 3, text = "Soran'ruk Fragment" } }, {}, 25)
QUESTS[6921] = quest(6921, "Twilight Falls", 3231, { { type = "item", id = 5360, count = 1, text = "Ghamoo-ra's Shell" } }, {}, 25)
QUESTS[6922] = quest(6922, "Knowledge in the Deeps", 3231, { { type = "kill", id = 3232, count = 1, text = "Twilight Lord Kelris" } }, {}, 26)
usePage({ key = K, name = "Blackfathom Deeps", map = 48, minLevel = 24, maxLevel = 32, floor = 24, players = 5, zone = 1440, zoneName = "Ashenvale",
	entrance = { map = 1440, x = 14.8, y = 13.9 }, quests = { pq(971, "The Orb of Soran'ruk"), pq(6921, "Twilight Falls"), pq(6922, "Knowledge in the Deeps") } })`;
// Each case in the house look and Blizzard's, Standard and Compact, and in Atlas, Standard and Compact.
const outsidePanels = (world, key) => [
	...['polestar', 'blizzard'].flatMap((skin) => [false, true].map((compact) =>
		kindPanel(`${world}\n${look(skin)}${compact ? '; Polestar.Set("ui.compact", true)' : ''}`, { key }))),
	...[false, true].map((compact) =>
		kindPanel(`${world}\n${ATLAS_LAYOUT}${compact ? '; Polestar.Set("ui.compact", true)' : ''}`, { key, roots: [...GUIDE, 'PolestarGuideFrameCards'] })),
];
// The player skipped Rear Guard Patrol: the plan leaves The Wrath of Rath'mael out and the window says so; the line
// folded, then Review opened (each quest with its Unskip it).
const SKIPPED = `${ROL}
Polestar.CharState().skippedQuests = { [356] = true }`;
const REVIEW = `local GF = Polestar.UI.GuideFrame
GF.Render()
local head = GF.RegionFrame("skipped").Head
head:GetScript("OnClick")(head, "LeftButton")
GF.Render() GF.Layout()`;
const SKIPPED_PANELS = [
	kindPanel(`${SKIPPED}\n${look('polestar')}`, { key: 'ruins-of-lordaeron' }),
	kindPanel(`${SKIPPED}\n${look('polestar')}`, { key: 'ruins-of-lordaeron', after: REVIEW }),
	kindPanel(`${SKIPPED}\n${look('blizzard')}`, { key: 'ruins-of-lordaeron', after: REVIEW }),
	kindPanel(`${SKIPPED}\n${look('polestar')}; Polestar.Set("ui.compact", true)`, { key: 'ruins-of-lordaeron', after: REVIEW }),
	kindPanel(`${SKIPPED}\n${ATLAS_LAYOUT}`, { key: 'ruins-of-lordaeron', after: REVIEW, roots: [...GUIDE, 'PolestarGuideFrameCards'] }),
];
// Inside: the tracker's made-up run (UI.DungeonTracker.SAMPLE), floating with the guide window hidden,
// or docked in the window on the Barrens guide.
const trackerFloat = (extra = '') => `Polestar.Set("ui.shown", false)
${extra}
Polestar.UI.DungeonTracker.ShowSample()`;
const trackerDocked = (extra = '') => `${extra}
uistub.setGuide(uistub.elwynn, 1)
Polestar.UI.DungeonTracker.ShowSample(true)`;
const TRACKER = ['PolestarDungeonTracker'];
const trackerPanel = (script, roots = TRACKER) => ({ roots, files: KIND_FILES, addons: SKINS_ADDON, script });
// Tetris (Polestar_Arcade/games/tetris) needs only Polestar's locale table and
// stand-ins for the Arcade and events it registers with; keep its window
// preview independent of the guide engine and its sample guide data.
const TETRIS_BEFORE = 'Polestar = { L = setmetatable({}, { __index = function(_, key) return key end }), Set = function() end, RegisterEvent = function() end, Print = function() end, Arcade = { Register = function() end } }';
function tetrisPanel(state) {
	const setup = `local T = PolestarTetris
local g = T.New()
g.piece = { kind = "T", x = 4, y = 0, rot = 0 }
g.queue[1], g.hold = "O", "L"
g.score, g.lines, g.level, T.db.high = 39756, 64, 7, 39756
for y = 15, 20 do
	for x = 1, 10 do
		if (x + y) % 4 ~= 0 then g.board[y][x] = ({ "I", "J", "L", "O", "S", "T", "Z" })[(x + y) % 7 + 1] end
	end
end
PolestarTetrisAPI.Open()
if g.paused then T.Pause(); PolestarTetrisAPI.Open() end`;
	const transition = state === 'paused' ? 'T.Pause(); PolestarTetrisAPI.Open()'
		: state === 'over' ? 'g.over, g.paused = true, true; PolestarTetrisAPI.Open()' : '';
	return { files: [], stubs: [], before: TETRIS_BEFORE, addons: [{ name: 'Polestar_Arcade', files: ['games/tetris/Engine.lua', 'games/tetris/Window.lua'] }], roots: ['PolestarTetrisFrame'], script: `${setup}\n${transition}` };
}
const SCENES = [
	{
		file: 'tetris.svg',
		title: 'Tetris flight game: active play, paused, and game over, with Next and Hold previews and both sets of controls',
		panels: [tetrisPanel('active'), tetrisPanel('paused'), tetrisPanel('over')],
	},
	{
		file: 'guide-kind-dungeon.svg',
		title: 'Dungeon guide, outside: the picture and name and the step; Compact; Atlas; under the floor (one line: come back at the floor level); the step for a key still missing; the way in as the last step with the instance count at 4 of 5 and 5 of 5',
		panels: [
			kindPanel(''),
			kindPanel('Polestar.Set("ui.compact", true)'),
			kindPanel(ATLAS_LAYOUT, { roots: [...GUIDE, 'PolestarGuideFrameCards'] }),
			kindPanel('uistub.player.level = 15; UnitLevel = function() return 15 end'),
			kindPanel(`Polestar.Dungeons.Attunements = function() return { { kind = "key", name = "Prison Cell Key", item = { name = "Prison Cell Key" } } } end
Polestar.Dungeons.AttunementState = function() return { done = false } end
Polestar.Dungeons.AttuneGuide = function() return nil, "nothing" end`, { step: '#def.steps - 1' }),
			kindPanel(`Polestar.Maps.GetInstanceStatus = function() return { inHour = 4, perHour = 5 } end`, { step: '#def.steps' }),
			kindPanel(`Polestar.Maps.GetInstanceStatus = function() return { inHour = 5, perHour = 5 } end`, { step: '#def.steps' }),
		],
	},
	{
		file: 'guide-kind-dungeon-looks.svg',
		title: 'Dungeon guide, outside, in every built-in look',
		panels: ALL_LOOKS.map((skin) => kindPanel(look(skin))),
	},
	{
		file: 'guide-kind-dungeon-scales.svg',
		title: 'Dungeon guide, outside, at UI scale 0.64 and 1.5, Standard and Compact',
		panels: [0.64, 1.5].flatMap((s) => [kindPanel(`Polestar.Set("ui.scale", ${s})`), kindPanel(`Polestar.Set("ui.scale", ${s}); Polestar.Set("ui.compact", true)`)]),
	},
	{
		file: 'guide-kind-dungeon-chains.svg',
		title: "Dungeon guide, outside, the Ruins of Lordaeron for a level 15 Forsaken (under the floor of 18: the one line): Rear Guard Patrol's step as the leveling view shows it, no way in yet; then with the chains done, each stop's step (house look and Blizzard's, Standard and Compact, and Atlas)",
		panels: [...outsidePanels(ROL, 'ruins-of-lordaeron'), ...outsidePanels(ROL_DONE, 'ruins-of-lordaeron')],
	},
	{
		file: 'guide-kind-dungeon-outside.svg',
		title: "Dungeon guide, outside, Maraudon: The Pariah's Instructions' gems out in the outer caves before the way in (house look and Blizzard's, Standard and Compact, and Atlas)",
		panels: outsidePanels(MARAUDON, 'maraudon'),
	},
	{
		file: 'guide-kind-dungeon-blackfathom.svg',
		title: 'Dungeon guide, outside, Blackfathom Deeps for a level 27 character: the picture and name, the stop, the way in with its zone (house look and Blizzard\'s, Standard and Compact, and Atlas)',
		panels: [...outsidePanels(BFD, 'blackfathom-deeps'), kindPanel(`${BFD}\n${look('polestar')}\nPolestar.Maps.GetInstanceStatus = function() return { inHour = 4, perHour = 5 } end`, { key: 'blackfathom-deeps', step: '#def.steps' })],
	},
	{
		file: 'guide-kind-dungeon-skipped.svg',
		title: "Dungeon guide, outside, the Ruins of Lordaeron after skipping Rear Guard Patrol (the start of The Wrath of Rath'mael's chain): the line folded and with Review open (house look and Blizzard's, Standard and Compact, and Atlas)",
		panels: SKIPPED_PANELS,
	},
	{
		file: 'dungeon-tracker.svg',
		title: 'Dungeon tracker, inside: Standard, Compact, docked in the guide window (Standard and Compact), and Atlas\'s cards',
		panels: [
			trackerPanel(trackerFloat()),
			trackerPanel(trackerFloat('Polestar.Set("trackers.dungeon.compact", true)')),
			trackerPanel(trackerDocked(), GUIDE),
			trackerPanel(trackerDocked('Polestar.Set("ui.compact", true)'), GUIDE),
			trackerPanel(trackerFloat(ATLAS_LAYOUT), [...TRACKER, 'PolestarAtlasDungeonCards']),
		],
	},
	{
		file: 'dungeon-tracker-looks.svg',
		title: 'Dungeon tracker in every built-in look',
		panels: ALL_LOOKS.map((skin) => trackerPanel(trackerFloat(look(skin)))),
	},
	{
		file: 'dungeon-tracker-scales.svg',
		title: 'Dungeon tracker at scale 0.64 and 1.5, and docked in the guide window at UI scale 0.64 and 1.5',
		panels: [0.64, 1.5].flatMap((s) => [
			trackerPanel(trackerFloat(`Polestar.Set("trackers.dungeon.scale", ${s})`)),
			trackerPanel(trackerDocked(`Polestar.Set("ui.scale", ${s})`), GUIDE),
		]),
	},
	{
		file: 'guide-height-cap.svg',
		title: 'Guide window at a small Maximum height (20 % of the screen) on a long step, its tip open and Up next: the whole window keeps to the cap, the body scrolled to the current goal, its bar at the right; Standard, then the Atlas layout (#3007)',
		panels: [
			{ roots: GUIDE_CARDS, addons: ATLAS, script: CAP_SCENE },
			{ roots: GUIDE_CARDS, addons: ATLAS, script: `Polestar.Set("ui.layout", "atlas"); ${CAP_SCENE}` },
		],
	},
	{
		file: 'guide-left-out.svg',
		title: 'Guide window: "2 left out here" under the step, opened (why each quest is left out, Guide me, Turn off Skip grey quests); a grind step: why, what is near, the cleanup nudge; the step browser marks the step',
		panels: [
			{ roots: GUIDE, script: leftOut(2, false) },
			{ roots: GUIDE, script: leftOut(2, true) },
			{ roots: GUIDE, script: leftOut(3, false) },
			{ roots: GUIDE, script: `${leftOut(2, false)}; Polestar.UI.StepList.Toggle(true)` },
		],
	},
	{
		file: 'guide-left-out-looks.svg',
		title: 'Guide window: what it leaves out, opened, in Hearth, Halo, WoW Forever, Blizzard and Classic; the grind step in each',
		panels: LOOKS.slice(1).flatMap((skin) => [
			{ roots: GUIDE, script: `Polestar.Set("ui.skin", "${skin}"); ${leftOut(2, true)}` },
			{ roots: GUIDE, script: `Polestar.Set("ui.skin", "${skin}"); ${leftOut(3, false)}` },
		]),
	},
	{
		file: 'guide-left-out-scales.svg',
		title: 'Guide window: what it leaves out, opened, at UI scale 0.64 and 1.5',
		panels: [0.64, 1.5].map((s) => ({ roots: GUIDE, script: `Polestar.Set("ui.scale", ${s}); ${leftOut(2, true)}` })),
	},
	{
		file: 'guide-skipped-steps.svg',
		title: 'Step browser: steps that keep their number but do not apply now (a catch-up for quests already handed in) share one card that says why',
		panels: [
			{ roots: GUIDE, script: SKIPPED_RUN },
		],
	},
	{
		file: 'guide-kind-profession.svg',
		title: 'A profession guide: the slim skill line, a get step with its ways (Mix farms the wool), the folded shopping list; compact; the Atlas layout',
		panels: [
			{ roots: GUIDE, script: kindProfession('get') },
			{ roots: GUIDE, script: `Polestar.Set("ui.compact", true); ${kindProfession('get')}` },
			{ roots: GUIDE_CARDS, addons: ATLAS, script: `Polestar.Set("ui.layout", "atlas"); ${kindProfession('get')}` },
		],
	},
	{
		file: 'guide-kind-profession-states.svg',
		title: 'A profession guide\'s steps: the Auction House picked (priced), Self-Found (no Auction House), the craft step, the craft step before the skill is learned',
		panels: ['buy', 'selfFound', 'craft', 'learn'].map((s) => ({ roots: GUIDE, script: kindProfession(s) })),
	},
	{
		file: 'guide-kind-rep.svg',
		title: 'A reputation guide: the standing, the turn-in card (30 more wool; one ready) and More reputation; compact; the Atlas layout',
		panels: [
			{ roots: GUIDE, script: kindRep('short') },
			{ roots: GUIDE, script: kindRep('ready') },
			{ roots: GUIDE, script: `Polestar.Set("ui.compact", true); ${kindRep('short')}` },
			{ roots: GUIDE_CARDS, addons: ATLAS, script: `Polestar.Set("ui.layout", "atlas"); ${kindRep('short')}` },
		],
	},
	{
		file: 'guide-kind-pair.svg',
		title: 'A paired profession guide (Skinning + Leatherworking): two skill lines over a get step whose gathering way is Skinning\'s; compact; the Atlas layout, standard and compact: the two lines in the window, as a single guide\'s one',
		panels: [
			{ roots: GUIDE, script: kindPair() },
			{ roots: GUIDE, script: `Polestar.Set("ui.compact", true); ${kindPair()}` },
			{ roots: GUIDE_CARDS, addons: ATLAS, script: `Polestar.Set("ui.layout", "atlas"); ${kindPair()}` },
			{ roots: GUIDE_CARDS, addons: ATLAS, script: `Polestar.Set("ui.layout", "atlas"); Polestar.Set("ui.compact", true); ${kindPair()}` },
		],
	},
	{
		file: 'guide-kind-areas.svg',
		title: 'Gathering areas in a profession guide: Mining 1-50 in Mulgore (Mine it and three areas, best first and marked, the arrow\'s with the filled pin: how many veins, the level each is safe from, how far); compact (the arrow\'s area); Mining\'s Get Copper Ore (mining its one way); Blacksmithing\'s Get Rough Stone, mined (the areas under it) or bought; none safe yet at level 2; the pick mined out (try the next); Herbalism in Durotar; Skinning in Mulgore (beasts and their levels)',
		panels: [
			{ roots: GUIDE, script: kindAreas('mine') },
			{ roots: GUIDE, script: `Polestar.Set("ui.compact", true); ${kindAreas('mine')}` },
			...['get', 'smith', 'smithBuy', 'safe', 'out', 'herb', 'skin'].map((s) => ({ roots: GUIDE, script: kindAreas(s) })),
		],
	},
	{
		file: 'guide-kind-areas-lure.svg',
		title: 'Fishing 75-150 and its lure: on the way to the water (no lure row), at the water with no lure on the pole (Put Nightcrawlers on the pole), the lure on (no row)',
		panels: ['fishTravel', 'fishAt', 'fishLured'].map((s) => ({ roots: GUIDE, script: kindAreas(s) })),
	},
	{
		file: 'guide-kind-areas-city.svg',
		title: 'Fishing 75-150 from Orgrimmar\'s zeppelin tower (Fishing 135): outdoor waters first, the city\'s canals last (out of the three), no "you\'re here" off the water; at the Ratchet shore "you\'re here"',
		panels: ['fishZeppelin', 'fishShore'].map((s) => ({ roots: GUIDE, script: kindAreas(s) })),
	},
	{
		file: 'guide-kind-areas-atlas.svg',
		title: 'Gathering areas in the Atlas layout: Mining 1-50 in Mulgore, standard and compact; the pick mined out at UI scale 0.64 and 1.5',
		panels: [
			{ roots: GUIDE_CARDS, addons: ATLAS, script: `Polestar.Set("ui.layout", "atlas"); ${kindAreas('mine')}` },
			{ roots: GUIDE_CARDS, addons: ATLAS, script: `Polestar.Set("ui.layout", "atlas"); Polestar.Set("ui.compact", true); ${kindAreas('mine')}` },
			...[0.64, 1.5].map((s) => ({ roots: GUIDE_CARDS, addons: ATLAS, script: `Polestar.Set("ui.scale", ${s}); Polestar.Set("ui.layout", "atlas"); ${kindAreas('out')}` })),
		],
	},
	{
		file: 'guide-kind-areas-looks.svg',
		title: 'Gathering areas in every look: Mining 1-50 in Mulgore with the pick mined out, in Hearth, Halo, WoW Forever, Blizzard and Classic, then the bundled concept skins (Atlas, Aurora, Beacon, Hairline, Lanterns, Lumen, Sheen, Umbra, Vellum, Waymark)',
		panels: [
			...LOOKS.slice(1).map((skin) => ({ roots: GUIDE, script: `Polestar.Set("ui.skin", "${skin}"); ${kindAreas('out')}` })),
			...['Atlas', 'Aurora', 'Beacon', 'Hairline', 'Lanterns', 'Lumen', 'Sheen', 'Umbra', 'Vellum', 'Waymark'].map((skin) => ({
				roots: GUIDE, addons: [{ name: 'Polestar_Skins', files: [`Skins/${skin}/${skin}.lua`] }],
				script: `Polestar.Set("ui.skin", "${skin.toLowerCase()}"); ${kindAreas('out')}`,
			})),
		],
	},
	{
		file: 'guide-kind-areas-scales.svg',
		title: 'Gathering areas at UI scale 0.64 and 1.5: Polestar, Blizzard, then compact; the narrowest window',
		panels: [
			...[0.64, 1.5].flatMap((s) => [
				{ roots: GUIDE, script: `Polestar.Set("ui.scale", ${s}); ${kindAreas('out')}` },
				{ roots: GUIDE, script: `Polestar.Set("ui.scale", ${s}); Polestar.Set("ui.skin", "blizzard"); ${kindAreas('out')}` },
				{ roots: GUIDE, script: `Polestar.Set("ui.scale", ${s}); Polestar.Set("ui.compact", true); ${kindAreas('out')}` },
			]),
			{ roots: GUIDE, script: `${kindAreas('out')}; Polestar.UI.GuideFrame.frame:SetWidth(Polestar.UI.MIN_WIDTH); uistub.update()` },
		],
	},
	{
		file: 'guide.svg',
		title: 'Guide window: a field step; a hub, one person at a time (first, then the second); the tip opened',
		panels: [
			{ roots: GUIDE, script: TABS },
			{ roots: GUIDE, script: `${TABS}; uistub.setStep(4)` },
			{ roots: GUIDE, script: `${TABS}; uistub.goal(4, 1).status = "done"; uistub.goal(4, 2).status = "done"; uistub.setStep(4)` },
			{ roots: GUIDE, script: `${TABS}; Polestar.UI.GuideFrame.parts.tip:Click()` },
		],
	},
	{
		file: 'guide-picture.svg',
		title: "Step pictures: a community addon's screenshot under the step's tip, scaled to the window; a picture with no tip, at most 160 high (Polestar's own textures stand in for the screenshots)",
		panels: [
			{ roots: GUIDE, script: `${PICTURES}; ${TABS}` },
			{ roots: GUIDE, script: `${PICTURES}; ${TABS}; uistub.setStep(5)` },
		],
	},
	{
		file: 'skins-guide.svg',
		title: 'Skins: the guide window in Polestar, Halo and Hearth',
		backdrop: 'terrain',
		panels: [
			{ roots: GUIDE, script: TABS },
			{ roots: GUIDE, script: `Polestar.Set("ui.skin", "halo"); ${TABS}` },
			{ roots: GUIDE, script: `Polestar.Set("ui.skin", "hearth"); ${TABS}` },
		],
	},
	{
		file: 'skins-states.svg',
		title: 'Skins: a hub step, transparent and the header menu, in Halo and Hearth',
		backdrop: 'terrain',
		panels: [
			{ roots: GUIDE, script: `Polestar.Set("ui.skin", "halo"); ${TABS}; uistub.setStep(4)` },
			{ roots: GUIDE, script: `Polestar.Set("ui.skin", "halo"); Polestar.Set("ui.style", "transparent"); ${TABS}; ${HOVER}` },
			{ roots: [...GUIDE, 'PolestarMenu'], script: `Polestar.Set("ui.skin", "halo"); ${TABS}; stub.RunScript(Polestar.UI.GuideFrame.menuButton, "OnClick", "LeftButton")` },
			{ roots: GUIDE, script: `Polestar.Set("ui.skin", "hearth"); ${TABS}; uistub.setStep(4)` },
			{ roots: [...GUIDE, 'PolestarMenu'], script: `Polestar.Set("ui.skin", "hearth"); ${TABS}; stub.RunScript(Polestar.UI.GuideFrame.menuButton, "OnClick", "LeftButton")` },
		],
	},
	{
		file: 'guide-transparent.svg',
		title: 'Transparent mode over a bright world: at rest, a light shade behind each line (Soft); with the cursor over it; the bar kept shown, While you\'re here and the tip open; the Dark backing; the backing off',
		backdrop: 'terrain',
		panels: [
			{ roots: GUIDE, script: `Polestar.Set("ui.style", "transparent"); ${TABS}` },
			{ roots: GUIDE, script: `Polestar.Set("ui.style", "transparent"); ${TABS}; ${HOVER}` },
			{ roots: GUIDE, script: `Polestar.Set("ui.style", "transparent"); Polestar.Set("ui.barShown", true); ${TABS}; ${WHILE_HERE}; Polestar.UI.GuideFrame.parts.tip:Click()` },
			{ roots: GUIDE, script: `Polestar.Set("ui.style", "transparent"); Polestar.Set("ui.backing", "dark"); ${TABS}` },
			{ roots: GUIDE, script: `Polestar.Set("ui.style", "transparent"); Polestar.Set("ui.backing", "none"); ${TABS}` },
		],
	},
	{
		file: 'guide-row-items.svg',
		title: "Items on guide rows (#4991): a Use row wears the item's own icon (in the bags) and the collect row its item's, greyed while none is in the bags; the item gone, the Use row greyed too; compact; Atlas",
		panels: [
			{ roots: GUIDE, script: `${ROW_ITEMS(3)}; ${TABS}` },
			{ roots: GUIDE, script: `${ROW_ITEMS(0)}; ${TABS}` },
			{ roots: GUIDE, script: `Polestar.Set("ui.compact", true); ${ROW_ITEMS(3)}; ${TABS}` },
			{ roots: GUIDE_CARDS, addons: ATLAS, script: `Polestar.Set("ui.layout", "atlas"); ${ROW_ITEMS(3)}; ${TABS}` },
		],
	},
	{
		file: 'guide-compact.svg',
		title: 'Compact mode: standard and transparent',
		panels: [
			{ roots: GUIDE, script: `Polestar.Set("ui.compact", true); ${TABS}` },
			{ roots: GUIDE, script: `Polestar.Set("ui.compact", true); Polestar.Set("ui.style", "transparent"); ${TABS}` },
		],
		backdrop: 'terrain',
	},
	{
		file: 'guide-states.svg',
		title: 'No guide open, guide complete, out-levelled banner, header menu',
		panels: [
			{ roots: GUIDE, script: 'Polestar.Engine.SetGuide(nil)' },
			{ roots: GUIDE, script: `${TABS}; uistub.complete()` },
			{ roots: GUIDE, script: `${TABS}; Polestar.Fire("GUIDE_OUTLEVELED", uistub.elwynn, "forever/alliance/02-westfall")` },
			{ roots: [...GUIDE, 'PolestarMenu'], script: `${TABS}; stub.RunScript(Polestar.UI.GuideFrame.menuButton, "OnClick", "LeftButton")` },
		],
	},
	{
		file: 'route-choice.svg',
		title: "Choose your path: a zone choice after Feralas (Tanaris, or the detour into Shen'dralas, an experimental guide in a zone Forever added, which the header says comes back to Tanaris); an Undead after Tirisfal Glades, both routes meeting again in Hillsbrad Foothills; the guide window while the choice waits",
		panels: [
			{ roots: ROUTE, files: CHOICE_FILES, script: ZONE_CHOICE },
			{ roots: ROUTE, files: CHOICE_FILES, script: UNDEAD_CHOICE },
			{ roots: GUIDE, script: `${TABS}; uistub.complete(); Polestar.Engine.PendingRouteChoice = function() return "forever/horde/undead/01-tirisfal-glades" end; Polestar.UI.GuideFrame.Render()` },
		],
	},
	{
		file: 'welcome.svg',
		title: 'Install, once per new character after login: Setup (Full Polestar vs Polestar Lite), How you level, Helpers & targeting, Pathing and Look & layout, then You\'re all set with the first guide',
		panels: [
			{ roots: ['PolestarWelcome'], get script() { return `${clientArtLua()}Polestar.UI.Welcome.Show("welcome")`; } },
			{ roots: ['PolestarWelcome'], script: 'Polestar.UI.Welcome.Show("playstyle")' },
			{ roots: ['PolestarWelcome'], files: MODULE_FILES, script: 'Polestar.UI.Welcome.Show("helpers")' },
			{ roots: ['PolestarWelcome'], files: WELCOME_ROUTE_FILES, get script() { return `${clientArtLua()}Polestar.UI.Welcome.Show("route")`; } },
			{ roots: ['PolestarWelcome'], addons: SKINS_ADDON, script: `${ATLAS_LAYOUT}; Polestar.UI.Welcome.Show("look")` },
			{ roots: ['PolestarWelcome'], get script() { return `${clientArtLua()}Polestar.UI.Welcome.Show("finish")`; } },
		],
	},
	{
		file: 'whats-new.svg',
		title: 'What\'s new, once per account on the first login after an update (/polestar whatsnew, About); its notes scrolled to the end; with Atlas installed, the layout section under the notes (Standard, your current; Atlas), and a player already on Atlas',
		panels: [
			{ roots: ['PolestarWhatsNew'], script: 'Polestar.UI.WhatsNew.Show()' },
			{ roots: ['PolestarWhatsNew'], script: 'Polestar.UI.WhatsNew.Show(); Polestar.Widgets.ScrollTo(PolestarWhatsNew.Scroll, 10000)' },
			{ roots: ['PolestarWhatsNew'], addons: [{ name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }], script: 'Polestar.UI.WhatsNew.Show()' },
			{ roots: ['PolestarWhatsNew'], addons: [{ name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }], script: 'Polestar.Theme.SetLayout("atlas"); Polestar.UI.WhatsNew.Show()' },
		],
	},
	{
		file: 'ground-trail.svg',
		title: 'The ground trail: its introduction (the Ground trail page\'s Introduction row, /polestar trail intro), as it opens and with the trail on in the Breadcrumbs look; Settings, Ground trail, and the same page with the trail\'s waypoint switched off',
		panels: [
			// With the navigation module, which the trail's settings belong to.
			{ roots: ['PolestarTrailIntro'], files: WELCOME_ROUTE_FILES, script: 'Polestar.WorldTrail.ShowIntro()' },
			{ roots: ['PolestarTrailIntro'], files: WELCOME_ROUTE_FILES, script: 'Polestar.Set("nav.worldTrail", true); Polestar.WorldTrail.ApplyPreset("breadcrumbs"); Polestar.WorldTrail.ShowIntro()' },
			{ roots: OPTIONS, files: WELCOME_ROUTE_FILES, script: 'Polestar.Set("nav.worldTrail", true); Polestar.UI.ShowOptions("groundtrail")' },
			// The trail on without its waypoint: the page's one warning, a row with a button.
			{ roots: OPTIONS, files: WELCOME_ROUTE_FILES, script: 'Polestar.Set("nav.worldTrail", true); Polestar.Set("nav.worldTrailWaypoint", false); Polestar.UI.ShowOptions("groundtrail")' },
		],
	},
	{
		file: 'guide-professions.svg',
		title: 'Profession and reputation guides: chosen trainer with alternatives, skill bar, reputation bar',
		panels: [
			{ roots: GUIDE, script: 'uistub.openTabs({ { uistub.tailoring, 1 } }, 1); uistub.goal(1, 1).status = "active"; uistub.update()' },
			{ roots: GUIDE, script: 'uistub.openTabs({ { uistub.tailoring, 2 } }, 1)' },
			{ roots: GUIDE, script: 'uistub.openTabs({ { uistub.stormwindRep, 2 } }, 1)' },
		],
	},
	{
		file: 'guide-smart.svg',
		title: 'Smart logic: training reminder, an unavailable quest, a farm spot with alternatives',
		panels: [
			{
				roots: GUIDE,
				script: `${TABS}; Polestar.Fire("TRAIN_DUE", 12, { npc = 914, npcName = "Ander Germaine", map = 1453, x = 79.6, y = 70.2 })`,
			},
			{
				roots: GUIDE,
				script: `${TABS}; local g = uistub.goal(4, 2); g.status, g.unavailable, g.unavailableText = "skipped", "level", "Needs level 7"
uistub.setStep(4)`,
			},
			{
				roots: GUIDE,
				script: `${TABS}; local f = uistub.goal(3, 4); f.npcName, f.lvl, f.alternatives, f.detail = "Young Wolf", { min = 2, max = 4 }, 2, nil
f.candidates = { { npcName = "Young Wolf", map = 1429, x = 46, y = 38.5 } }
uistub.update()`,
			},
		],
	},
	{
		file: 'guide-riding.svg',
		title: 'Riding reminder banner: level 40 with enough gold (Take me there); level 40 short on gold (no button); Warlock class mount route',
		panels: [
		{
			// (a) Human level 40, 112 g → banner with Take me there (cost 1000000)
			roots: GUIDE,
			script: `${TABS}; uistub.player.level = 40; function GetMoney() return 1120000 end
Polestar.Fire("RIDING_DUE", { tier = 1, cost = 1000000, trainer = { map = 1429, x = 84.3, y = 64.9, npcName = "Randal Hunter" }, factionID = 72 })`,
		},
		{
			// (b) Human level 40, 43 g → banner without button (cost 1000000 > 430000)
			roots: GUIDE,
			script: `${TABS}; uistub.player.level = 40; function GetMoney() return 430000 end
Polestar.Fire("RIDING_DUE", { tier = 1, cost = 1000000, trainer = { map = 1429, x = 84.3, y = 64.9, npcName = "Randal Hunter" }, factionID = 72 })`,
		},
		{
			// (c) Warlock level 40 → Felsteed class mount route (cost 0 = free)
			roots: GUIDE,
			script: `${TABS}; uistub.player.level = 40; uistub.player.class = "WARLOCK"; function GetMoney() return 0 end
Polestar.Fire("RIDING_DUE", { tier = 1, cost = 0, trainer = { map = 1413, x = 62.6, y = 35.5, npcName = "Strahad Farsan" }, classKind = "WARLOCK" })`,
		},
		],
	},
	{
		file: 'guide-along.svg',
		title: 'Along the way: the kobolds and wolf meat of an `along` step under the steps after it; with Up next open',
		panels: [
			{ roots: GUIDE, script: `${TABS}; uistub.along = { { 3, { 3, 4 } } }; uistub.setStep(5)` },
			{ roots: GUIDE, script: `Polestar.Set("ui.upcoming", 3); Polestar.Set("ui.upcomingOpen", true); ${TABS}; uistub.along = { { 3, { 3, 4 } } }; uistub.setStep(4)` },
		],
	},
	{
		file: 'journey.svg',
		title: 'The journey under the focus: walking to the Great Lift (36:48, 8.0k yd, the lift untimed); on the lift, timed; collapsed to its totals',
		panels: [
			{ roots: GUIDE, script: JOURNEY },
			{ roots: GUIDE, script: `${JOURNEY}; JR.timed = true; JR.ci = 2; JR.ps = 25; JR.py = 60; Polestar.Fire("ROUTE_ADVANCED", JR.legs, 2)` },
			{ roots: GUIDE, script: `${JOURNEY}; Polestar.Set("nav.journeyOpen", false)` },
		],
	},
	{
		file: 'guide-group.svg',
		title: 'Group content: elites and an author\'s group size; a dungeon run said once; the guide menu\'s Group chip',
		panels: [
			{ roots: GUIDE, script: `${GROUP_GUIDES}; uistub.openTabs({ { DREADSTEED, 1 } }, 1)` },
			{ roots: GUIDE, script: `${GROUP_GUIDES}; uistub.openTabs({ { DREADSTEED, 2 } }, 1)` },
			{
				roots: PICKER,
				script: pickerScene(`${GROUP_GUIDES}; uistub.openTabs({ { DREADSTEED, 2 } }, 1); Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Class")
Polestar.UI.Picker.Select(DREADSTEED)`),
			},
		],
	},
	{
		file: 'guide-group-mark.svg',
		title: 'The group mark (#3580): a group choice in the step header and the step browser, warning colour; elites under your level, muted; in Hearth, Halo, WoW Forever, Blizzard, Classic and the Atlas layout',
		panels: [
			{ roots: GUIDE, script: `${GROUP_MARK}; uistub.setGuide(MARKS, 1)` },
			{ roots: GUIDE, script: `${GROUP_MARK}; uistub.setGuide(MARKS, 3)` },
			{ roots: GUIDE, script: `${GROUP_MARK}; uistub.setGuide(MARKS, 1); Polestar.UI.StepList.Toggle(true)` },
			...LOOKS.slice(1).map((skin) => ({ roots: GUIDE, script: `Polestar.Set("ui.skin", "${skin}"); ${GROUP_MARK}; uistub.setGuide(MARKS, 1)` })),
			{ roots: GUIDE, addons: [{ name: 'Polestar_Skins', files: ['Layouts/Atlas/Atlas.lua'] }], script: `Polestar.Set("ui.layout", "atlas"); ${GROUP_MARK}; uistub.setGuide(MARKS, 1)` },
		],
	},
	{
		file: 'class-not-yet.svg',
		title: 'A Class guide opened too early: the guide window says from which level and who starts it; the guide menu\'s row says "From level 20"',
		panels: [
			{ roots: GUIDE, script: `${NOT_YET_GUIDES}; uistub.openTabs({ { WATER, 1 } }, 1)` },
			{
				roots: PICKER,
				script: pickerScene(`${NOT_YET_GUIDES}; uistub.player.race, uistub.player.faction = "Orc", "Horde"; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Class")
Polestar.UI.Picker.Select("forever/class/shaman/call-of-earth-horde")`),
			},
		],
	},
	{
		file: 'guide-class-card.svg',
		title: 'A class quest\'s step: the class card in the class colour with the chain\'s reward (Cat Form for a Druid; the Whirlwind weapon, a choice, for a Warrior), in Night, transparent and compact',
		panels: [
			{ roots: GUIDE, script: DRUID_CARD },
			{ roots: GUIDE, script: `Polestar.Set("ui.scheme", "night"); ${WARRIOR_CARD}` },
			{ roots: GUIDE, script: `Polestar.Set("ui.style", "transparent"); ${DRUID_CARD}; ${HOVER}` },
			{ roots: GUIDE, script: `Polestar.Set("ui.compact", true); ${WARRIOR_CARD}` },
		],
		backdrop: 'terrain',
	},
	{
		file: 'guide-dungeon-toast.svg',
		title: 'The dungeon heads-up on the guide window: a level 20 Tauren told Wailing Caverns is open (Pick up the quests opens its pick-up guide in a new tab, Open in Dungeons its page); the same at the window\'s narrowest',
		panels: [
			{ dungeons: true, roots: [...GUIDE, 'PolestarClassToast'], script: DUNGEON_TOAST },
			{ dungeons: true, roots: [...GUIDE, 'PolestarClassToast'], script: `${DUNGEON_TOAST}; ${NARROW}` },
		],
		backdrop: 'terrain',
	},
	{
		file: 'picker-class.svg',
		title: 'Class guides in the guide menu: the details lead with what the chain gives and why (a mount spell; a choice of rare items; a demon and its soul bag)',
		panels: [
			{
				roots: PICKER,
				script: pickerScene(`${CLASS_GUIDES}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Class")
Polestar.UI.Picker.Select(DREADSTEED)`),
			},
			{
				roots: PICKER,
				script: pickerScene(`${CLASS_GUIDES}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Class")
Polestar.UI.Picker.Select("forever/class/warlock/impsys-request")`),
			},
			{
				roots: PICKER,
				script: pickerScene(`${CLASS_GUIDES}; uistub.player.race, uistub.player.faction = "Orc", "Horde"; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Class")
Polestar.UI.Picker.Select("forever/class/warlock/incubus-horde")`),
			},
		],
	},
	{
		file: 'report.svg',
		title: 'Report a problem (the guide window\'s bug button): what went wrong, the right spot to mark, the report for the Polestar Discord, or a filled-in issue on GitHub; the invite on its own (the sidebar\'s Discord mark)',
		panels: [
			{
				roots: ['PolestarReport'],
				script: `${TABS}; Polestar.UI.ShowReport()
local d = PolestarReport.Desc
d:SetText("The vermin were all on the far side of the camp, by the tents.")
stub.RunScript(d, "OnTextChanged", true)`,
			},
			{ roots: ['PolestarCopy'], script: 'Polestar.UI.ShowDiscord()' },
		],
	},
	{
		file: 'guide-ellesmere.svg',
		title: 'With EllesmereUI: Polestar follows its accent and font by default; every colour stays editable',
		panels: [
			{ eui: true, roots: GUIDE, script: `stub.setAccent(0.6, 0.48, 1); ${TABS}` },
			{ eui: true, roots: OPTIONS, script: 'stub.setAccent(0.6, 0.48, 1); Polestar.UI.ShowOptions("theme")' },
		],
	},
	{
		file: 'schemes.svg',
		title: 'Colour schemes on the guide window: Dusk (default), Night, Graphite, EllesmereUI; and your own ground, accent and brightness',
		panels: [
			{ roots: GUIDE, script: `${TABS}; uistub.setStep(4)` },
			{ roots: GUIDE, script: `Polestar.Set("ui.scheme", "night"); ${TABS}; uistub.setStep(4)` },
			{ roots: GUIDE, script: `Polestar.Set("ui.scheme", "graphite"); ${TABS}; uistub.setStep(4)` },
			{ eui: true, roots: GUIDE, script: `stub.setAccent(0.6, 0.48, 1); Polestar.Set("ui.scheme", "ellesmere"); ${TABS}; uistub.setStep(4)` },
			{ roots: GUIDE, script: `Polestar.Set("ui.bgColor", { 0.08, 0.2, 0.2 }); Polestar.Set("ui.accent", { 0.45, 0.85, 0.8 }); Polestar.Set("ui.brightness", 0.3); ${TABS}; uistub.setStep(4)` },
		],
	},
	{
		file: 'schemes-options.svg',
		title: 'Settings > Theme in each scheme: Dusk, Night, Graphite, and EllesmereUI installed (its scheme, follow toggles, its font offered)',
		panels: [
			{ roots: OPTIONS, script: 'Polestar.UI.ShowOptions("theme")' },
			{ roots: OPTIONS, script: 'Polestar.Set("ui.scheme", "night"); Polestar.UI.ShowOptions("theme")' },
			{ roots: OPTIONS, script: 'Polestar.Set("ui.scheme", "graphite"); Polestar.UI.ShowOptions("theme")' },
			{ eui: true, roots: OPTIONS, script: 'stub.setAccent(0.6, 0.48, 1); Polestar.Set("ui.scheme", "ellesmere"); Polestar.UI.ShowOptions("theme")' },
		],
	},
	{
		file: 'schemes-picker.svg',
		title: 'The guide menu in Dusk (default), Night, Graphite, and EllesmereUI with its purple accent',
		panels: [
			{ roots: PICKER, script: pickerScene(`${TABS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Leveling"); Polestar.UI.Picker.Select("forever/alliance/02-westfall")`) },
			{ roots: PICKER, script: pickerScene(`Polestar.Set("ui.scheme", "night"); ${TABS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Leveling"); Polestar.UI.Picker.Select("forever/alliance/02-westfall")`) },
			{ roots: PICKER, script: pickerScene(`Polestar.Set("ui.scheme", "graphite"); ${TABS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Leveling"); Polestar.UI.Picker.Select("forever/alliance/02-westfall")`) },
			{ eui: true, roots: PICKER, script: pickerScene(`stub.setAccent(0.6, 0.48, 1); Polestar.Set("ui.scheme", "ellesmere"); ${TABS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Leveling"); Polestar.UI.Picker.Select("forever/alliance/02-westfall")`) },
		],
	},
	{
		file: 'options.svg',
		title: 'Options: Guide (While you play, Arrow & routes, Automation)',
		panels: [
			{ roots: OPTIONS, script: 'Polestar.UI.ShowOptions("guide")' },
			{ roots: OPTIONS, script: 'Polestar.UI.ShowOptions("guide"); Polestar.UI.Options.Select("guide", "Arrow & routes")' },
			{ roots: OPTIONS, script: 'Polestar.UI.ShowOptions("guide"); Polestar.UI.Options.Select("guide", "Automation")' },
		],
	},
	{
		file: 'skins-options.svg',
		title: 'Skins: the settings window in Halo and Hearth (Guide, While you play; Theme, Frames)',
		panels: [
			{ roots: OPTIONS, script: 'Polestar.Set("ui.skin", "halo"); Polestar.UI.ShowOptions("guide")' },
			{ roots: OPTIONS, script: `Polestar.Set("ui.skin", "halo"); ${lookTab('theme', 3)}` },
			{ roots: OPTIONS, script: 'Polestar.Set("ui.skin", "hearth"); Polestar.UI.ShowOptions("guide")' },
			{ roots: OPTIONS, script: `Polestar.Set("ui.skin", "hearth"); ${lookTab('theme', 3)}` },
		],
	},
	{
		file: 'gamepad-guide.svg',
		title: 'Focus mode on the guide window (Browse the guide with the gamepad): the first open goal; down a line on a hub step; up into the navigator with PlayStation buttons',
		panels: [
			{ roots: PAD_GUIDE, before: PAD(), script: `${TABS}; Polestar.Gamepad.StartFocus()` },
			{ roots: PAD_GUIDE, before: PAD(), script: `${TABS}; uistub.setStep(4); Polestar.Gamepad.StartFocus(); Polestar.Gamepad.Dispatch("PADDDOWN")` },
			{ roots: PAD_GUIDE, before: PAD('Shapes'), script: `${TABS}; Polestar.Gamepad.StartFocus(); Polestar.Gamepad.Dispatch("PADDUP")` },
		],
	},
	{
		file: 'gamepad-options.svg',
		title: 'Options with a gamepad: the Gamepad page (a dropdown focused, D-pad left / right steps it), a binding row on its Key bindings tab (chips for buttons, chords and keys), and a slider with PlayStation buttons; B sits on the close button',
		panels: [
			{ roots: PAD_OPTIONS, before: PAD(), script: 'Polestar.UI.ShowOptions("gamepad"); stub.advance(0.3)' },
			{ roots: PAD_OPTIONS, before: PAD(), script: 'Polestar.UI.ShowOptions("gamepad"); stub.advance(0.3); Polestar.Gamepad.Dispatch("PADRSHOULDER"); stub.advance(0.3); Polestar.Gamepad.Dispatch("PADDDOWN")' },
			{
				roots: PAD_OPTIONS, before: PAD('Shapes'),
				script: `Polestar.UI.ShowOptions("guide"); stub.advance(0.3)
local G = Polestar.Gamepad
for _ = 1, 30 do
	local f = G.Focused(PolestarOptions)
	if f and f.psStep then break end
	G.Dispatch("PADDDOWN")
end`,
			},
		],
	},
	{
		file: 'gamepad-hub.svg',
		title: 'The guide menu with a gamepad: the focus starts on the selected guide (X loads it, LB / RB step the sections); a dropdown\'s choices in the shared menu, the current one focused',
		panels: [
			{ roots: [...PICKER, ...PAD_UI], before: PAD(), script: pickerScene(`${TABS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.Select(uistub.elwynn); stub.advance(0.3)`) },
			{ roots: [...PAD_OPTIONS, 'PolestarMenu'], before: PAD(), script: 'Polestar.UI.ShowOptions("gamepad"); stub.advance(0.3); Polestar.Gamepad.Dispatch("PAD1")' },
		],
	},
	...LOOK_PAGES.map(([key, title, tabs, setup = '']) => ({
		file: `settings-${key}.svg`,
		title,
		panels: Array.from({ length: tabs }, (_, i) => ({ files: LOOK_FILES, before: REAL_NAV_PARTS, roots: OPTIONS, script: setup + lookTab(key, i + 1) })),
	})),
	{
		file: 'settings-custom.svg',
		title: 'Settings: a look of your own (an accent border 2px thick, no band, no shadow, your own arrow colours; numbered pins at 150% in your colour), on the Theme and Map pins pages and on the guide window',
		panels: [
			{ files: LOOK_FILES, roots: OPTIONS, script: `${CUSTOM_LOOK}; ${lookTab('theme', 3)}` },
			{ files: LOOK_FILES, roots: OPTIONS, script: `${CUSTOM_LOOK}; Polestar.Set("nav.stepPinSize", 1.5); Polestar.Set("nav.stepColorMode", "own"); Polestar.Set("nav.stepColor", { 0.45, 0.7, 1 }); ${lookTab('mappins', 1)}` },
			{ roots: GUIDE, script: `${CUSTOM_LOOK}; ${TABS}; uistub.setStep(4)` },
		],
	},
	{
		file: 'settings-search.svg',
		title: 'Settings: search takes hint words ("bigger pins" finds the numbered pin size); Profiles; moving frames (unlock mode) over the guide window and the arrow',
		panels: [
			{ files: LOOK_FILES, roots: OPTIONS, script: 'Polestar.UI.ShowOptions(); Polestar.UI.Options.SetQuery("bigger pins")' },
			{ files: LOOK_FILES, roots: OPTIONS, script: 'Polestar.UI.ShowOptions("profiles")' },
			{ files: LOOK_FILES, roots: [...GUIDE, 'PolestarMovers'], script: `${TABS}; uistub.setStep(4); Polestar.Movers.Unlock("guide")` },
		],
	},
	{
		file: 'options-modules.svg',
		title: 'Options: pages the modules fill: Map, Questing, Discovery, Quality of Life',
		panels: [
			{ files: MODULE_FILES, roots: OPTIONS, script: 'Polestar.UI.ShowOptions("map")' },
			{ files: MODULE_FILES, roots: OPTIONS, script: 'Polestar.UI.ShowOptions("questing")' },
			{ files: MODULE_FILES, roots: OPTIONS, script: 'Polestar.UI.ShowOptions("discovery"); Polestar.UI.Options.Select("discovery", "Rares")' },
			{ files: MODULE_FILES, roots: OPTIONS, script: 'Polestar.UI.ShowOptions("qualityoflife")' },
		],
	},
	{
		file: 'options-more.svg',
		title: 'Options: Recorder and About, at the foot of the list',
		panels: [
			{ roots: OPTIONS, before: RECORDER, script: 'Polestar.UI.ShowOptions("recorder")' },
			{ roots: OPTIONS, script: 'Polestar.UI.ShowOptions("about")' },
		],
	},
	{
		file: 'options-sounds.svg',
		title: 'Options: Setup > Sounds, its own page after General: Polestar sounds over every sound\'s own switch; with Polestar sounds off, every switch under it stopped',
		panels: [
			{ files: LOOK_FILES, roots: OPTIONS, script: 'Polestar.UI.ShowOptions("sounds")' },
			{ files: LOOK_FILES, roots: OPTIONS, script: 'Polestar.Set("ui.sounds", false); Polestar.UI.ShowOptions("sounds")' },
		],
	},
	{
		file: 'recorder-window.svg',
		title: 'The Recorder window (/psrec ui) in Polestar\'s look: a trail running on the next spot of the tour, one spot done, this session\'s trails',
		panels: [
			{ roots: ['PolestarRecorderPanel'], addons: ['Polestar_Recorder'], before: RECORDER_PLAYER, script: `PolestarRecorder_Command("on")
				PolestarRecorder_Command("ui")
				PolestarRecorder_Command("trail on #11 Teldrassil Darnassus gate")
				stub.advance(95)
				PolestarRecorder_Command("trail off")
				PolestarRecorder_Command("trail toggle")
				stub.advance(42)` },
		],
	},
	{
		file: 'options-thanks.svg',
		title: 'Options: Guiding Stars, with sample supporters; "Special thanks to" in the header leads here',
		panels: [
			{ roots: OPTIONS, script: `Polestar.Credits.supporters = { "Sample Supporter", "Another Supporter", "Third Supporter", "Fourth", "Fifth", "Sixth" }
				Polestar.UI.ShowOptions("thanks")` },
		],
	},
	{
		file: 'options-integrations.svg',
		title: 'Options: Integrations: Questie\'s section while Questie is loaded; with no supported addon, one line says so',
		panels: [
			{ roots: OPTIONS, script: 'stub.addonsLoaded.Questie = true; Polestar.UI.ShowOptions("integrations")' },
			{ roots: OPTIONS, script: 'Polestar.UI.ShowOptions("integrations")' },
		],
	},
	{
		file: 'options-packs.svg',
		title: 'Options: Community guides: ours and a community addon on, one with problems and its report, one turned off, one too new; where suggestions come from',
		panels: [
			{ roots: OPTIONS, before: PACKS_ADDONS, script: `${PACKS_SCENE}; Polestar.UI.ShowOptions("guidepacks")` },
			{ roots: OPTIONS, before: PACKS_ADDONS, script: `${PACKS_SCENE}; Polestar.UI.ShowOptions("guidepacks")
				for _, r in ipairs(Polestar.UI.Packs.view.rows) do if r:IsShown() and r.psRecord.id == "ann" then r.ShowList:Click(); r.CopyReport:Click() end end` },
		],
	},
	{
		file: 'options-search.svg',
		title: 'Options: a module\'s registered controls, search across pages, and a crowded sidebar in the game font that scrolls clear of the version',
		panels: [
			{ roots: OPTIONS, script: `${REGISTERED}; Polestar.UI.ShowOptions("questing")` },
			{ roots: OPTIONS, script: `${REGISTERED}; Polestar.UI.ShowOptions(); local box = Polestar.UI.Options.frame.Search; box:SetText("arrow"); stub.RunScript(box, "OnTextChanged", true)` },
			{ files: MODULE_FILES, roots: OPTIONS, script: `${MANY_PAGES}; Polestar.UI.ShowOptions("about")` },
		],
	},
	{
		file: 'skins-more.svg',
		title: 'Skins: Install\'s first page, the journey and the route choice in Halo, then in Hearth',
		backdrop: 'terrain',
		panels: [
			{ roots: ['PolestarWelcome'], script: 'Polestar.Set("ui.skin", "halo"); Polestar.UI.Welcome.Show("welcome")' },
			{ roots: GUIDE, script: `Polestar.Set("ui.skin", "halo"); ${JOURNEY}` },
			{ roots: ROUTE, script: `Polestar.Set("ui.skin", "halo"); ${UNDEAD_CHOICE}` },
			{ roots: ['PolestarWelcome'], script: 'Polestar.Set("ui.skin", "hearth"); Polestar.UI.Welcome.Show("welcome")' },
			{ roots: GUIDE, script: `Polestar.Set("ui.skin", "hearth"); ${JOURNEY}` },
			{ roots: ROUTE, script: `Polestar.Set("ui.skin", "hearth"); ${UNDEAD_CHOICE}` },
		],
	},
	{
		file: 'skins-dungeons.svg',
		title: 'Skins: the dungeon journal in Halo and Hearth',
		panels: [
			{ dungeons: true, roots: PICKER, script: dungeonsScene('Polestar.Set("ui.skin", "halo"); Polestar.Dungeons.Open("wailing-caverns")') },
			{ dungeons: true, roots: PICKER, script: dungeonsScene('Polestar.Set("ui.skin", "hearth"); Polestar.Dungeons.Open("wailing-caverns")') },
		],
	},
	{
		file: 'skins-picker.svg',
		title: 'Skins: the guide menu in Halo and Hearth',
		panels: [
			{ roots: PICKER, script: pickerScene(`Polestar.Set("ui.skin", "halo"); ${TABS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.Select(uistub.elwynn)`) },
			{ roots: PICKER, script: pickerScene(`Polestar.Set("ui.skin", "hearth"); ${TABS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.Select(uistub.elwynn)`) },
		],
	},
	{
		file: 'skins-new.svg',
		title: 'Skins: Install\'s Helpers page, Options\' Community guides, the gamepad\'s focus and hints, and the report window, in Halo and Hearth',
		panels: ['halo', 'hearth'].flatMap((k) => [
			{ roots: ['PolestarWelcome'], files: WELCOME_FILES, script: `Polestar.Set("ui.skin", "${k}"); Polestar.UI.Welcome.Show("helpers")` },
			{ roots: OPTIONS, before: PACKS_ADDONS, script: `Polestar.Set("ui.skin", "${k}"); ${PACKS_SCENE}; Polestar.UI.ShowOptions("guidepacks")` },
			{ roots: PAD_OPTIONS, before: PAD(), script: `Polestar.Set("ui.skin", "${k}"); Polestar.UI.ShowOptions("gamepad"); stub.advance(0.3)` },
			{ roots: ['PolestarReport'], script: `Polestar.Set("ui.skin", "${k}"); ${TABS}; Polestar.UI.ShowReport()` },
		]),
	},
	{
		file: 'skins-hud.svg',
		title: 'Skins: the flight timer on the window skin, in Polestar, Halo and Hearth (#1390)',
		backdrop: 'terrain',
		panels: ['polestar', 'halo', 'hearth'].map((k) => (
			{ files: MODULE_FILES, roots: ['PolestarFlightTimer'], script: `Polestar.Set("ui.skin", "${k}"); local f = PolestarFlightTimer; f.Dest:SetText("Stormwind"); f.Time:SetText("1:42"); Polestar.Widgets.SetProgress(f.Progress, 0.4); f:Show()` }
		)),
	},
	{
		file: 'skins-hearth.svg',
		title: 'Hearth: a class quest\'s card, the dungeon heads-up on the guide window and the rare alert, all in Polestar\'s own art (a walnut board lit from above, parchment text, copper hairlines, an ember accent)',
		backdrop: 'terrain',
		panels: [
			{ roots: GUIDE, script: `Polestar.Set("ui.skin", "hearth"); ${DRUID_CARD}` },
			{ dungeons: true, roots: [...GUIDE, 'PolestarClassToast'], script: `Polestar.Set("ui.skin", "hearth"); ${DUNGEON_TOAST}` },
			{ rares: true, files: RARES_FILES, roots: TOAST, script: raresScene('Polestar.Set("ui.skin", "hearth"); Polestar.Fire("RARE_SPOTTED", Polestar.Rares.AlertOf({ source = "nameplate", kind = "rare", id = 471, name = "Mother Fang", level = 10, classification = "rareelite" }, nil, false)); stub.advance(12)') },
		],
	},
	// The game's looks draw the client's own art: rendered only with
	// POLESTAR_CLIENT_ART (local: true), so it never lands in docs/preview.
	...['forever', 'blizzard', 'classic'].map((k) => ({
		file: `skins-game-${k}.svg`,
		title: `Skins: ${k}: the guide window (a hub step, the menu), the settings window (Guide, Theme, Community guides, Gamepad), Install's Helpers page and the report window`,
		backdrop: 'terrain',
		local: true,
		panels: [
			{ roots: GUIDE, script: `Polestar.Set("ui.skin", "${k}"); ${TABS}; uistub.setStep(4)` },
			{ roots: [...GUIDE, 'PolestarMenu'], script: `Polestar.Set("ui.skin", "${k}"); ${TABS}; stub.RunScript(Polestar.UI.GuideFrame.menuButton, "OnClick", "LeftButton")` },
			{ roots: OPTIONS, script: `Polestar.Set("ui.skin", "${k}"); Polestar.UI.ShowOptions("guide")` },
			{ roots: OPTIONS, script: `Polestar.Set("ui.skin", "${k}"); ${lookTab('theme', 3)}` },
			{ roots: OPTIONS, before: PACKS_ADDONS, script: `Polestar.Set("ui.skin", "${k}"); ${PACKS_SCENE}; Polestar.UI.ShowOptions("guidepacks")` },
			{ roots: PAD_OPTIONS, before: PAD(), script: `Polestar.Set("ui.skin", "${k}"); Polestar.UI.ShowOptions("gamepad"); stub.advance(0.3)` },
			{ roots: ['PolestarWelcome'], files: WELCOME_FILES, script: `Polestar.Set("ui.skin", "${k}"); Polestar.UI.Welcome.Show("helpers")` },
			{ roots: ['PolestarReport'], script: `Polestar.Set("ui.skin", "${k}"); ${TABS}; Polestar.UI.ShowReport()` },
		],
	})),
	{
		file: 'picker-levels.svg',
		title: 'Guide menu: Elwynn Forest selected for a level 4 Human at 1,800 of 2,100 XP, its levels chip hovered: the XP its turn-ins and kills give, a bar from level 4 into 5, what was counted; the same in the Halo skin, the Graphite scheme and an accent of your own; the guide set to start at 6: level 6 recommended, the sums from there',
		panels: [
			{ levels: true, roots: PICKER, script: pickerScene(`${TABS}; ${LEVELS}`) },
			{ levels: true, roots: PICKER, script: pickerScene(`Polestar.Set("ui.skin", "halo"); Polestar.Set("ui.scheme", "graphite"); Polestar.Set("ui.accent", { 0.36, 0.78, 0.62 }); ${TABS}; ${LEVELS}`) },
			{ levels: true, roots: PICKER, script: pickerScene(`uistub.guides["forever/alliance/human/01-elwynn-forest"].minLevel = 6; ${TABS}; ${LEVELS}`) },
		],
	},
	{
		file: 'picker-route-levels.svg',
		title: "Guide menu: Tanaris (Alliance) selected for a level 46 Human: under its Levels chip, where players' recordings start and finish it; Shen'dralas, which too few have recorded for the Alliance: where our route model expects you to start and finish (Core/RouteLevels.lua, data/route-levels.json)",
		panels: [
			{ roots: PICKER, script: pickerScene(`${ROUTE_LEVELS}; Polestar.UI.Picker.Select("forever/alliance/40-50/04-tanaris")`) },
			{ roots: PICKER, script: pickerScene(`${ROUTE_LEVELS}; Polestar.UI.Picker.Select("forever/40-50/shendralas")`) },
		],
	},
	{
		file: 'picker.svg',
		title: 'Guide menu: Home (Continue, Suggested) with the details; Leveling folders by faction and band',
		panels: [
			{
				roots: PICKER,
				script: pickerScene(`${TABS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.Select(uistub.elwynn)`),
			},
			{
				roots: PICKER,
				script: pickerScene(`${TABS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Leveling")
Polestar.UI.Picker.Select("forever/alliance/02-westfall")`),
			},
		],
	},
	{
		file: 'picker-folders.svg',
		title: "Guide menu: Browse folders fold away (Alliance 1\u201330, its count kept); same-titled starts say whose they are: Dun Morogh (Dwarf), (Gnome)",
		panels: [
			{
				roots: PICKER,
				script: pickerScene(`${TABS}; ${SPLIT_STARTS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Leveling")
Polestar.UI.Picker.SetCollapsed("Leveling/Alliance/1", true); Polestar.UI.Picker.Select("forever/alliance/gnome/01-dun-morogh")`),
			},
			{
				roots: PICKER,
				script: pickerScene(`${TABS}; ${SPLIT_STARTS}; uistub.player.race, uistub.player.faction = "Skyborne", "Horde"; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Leveling")
Polestar.UI.Picker.Select("forever/horde/skyborne/01-zephras-isle")`),
			},
		],
	},
	{
		file: 'picker-packs.svg',
		title: 'Guide menu: a community addon under Community guides, its guide credited to its author',
		panels: [
			{
				roots: PICKER,
				before: PACKS_ADDONS,
				script: `${PACKS_PICKER}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("pack:joe"); Polestar.UI.Picker.Select("joe/westfall")`,
			},
		],
	},
	{
		file: 'picker-views.svg',
		title: 'Guide menu: Current (the open tabs) and Recent (the last guides loaded)',
		panels: [
			{
				roots: PICKER,
				script: pickerScene(`${TABS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetView("current"); Polestar.UI.Picker.Select(uistub.tailoring)`),
			},
			{
				roots: PICKER,
				script: pickerScene(`${TABS}; Polestar.CharState().ui = { recentGuides = { "forever/alliance/02-westfall", uistub.elwynn, "forever/alliance/dwarf-gnome/01-dun-morogh", "forever/alliance/nightelf/01-teldrassil" } }
Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetView("recent"); Polestar.UI.Picker.Select("forever/alliance/02-westfall")`),
			},
		],
	},
	{
		file: 'picker-search.svg',
		title: 'Guide menu: Favourites (star on), and a search with its first result selected',
		panels: [
			{
				roots: PICKER,
				script: pickerScene(`${TABS}; Polestar.CharState().ui = { favoriteGuides = { ["forever/alliance/02-westfall"] = true, ["forever/collectibles/mounts/alliance/horse"] = true } }
Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Favorites"); Polestar.UI.Picker.Select("forever/alliance/02-westfall")`),
			},
			{
				roots: PICKER,
				script: pickerScene(`${TABS}; Polestar.UI.ShowPicker(); local box = Polestar.UI.Picker.search; box:SetText("elwynn"); stub.RunScript(box, "OnTextChanged", true)`),
			},
		],
	},
	{
		file: 'picker-art.svg',
		title: 'Guide menu zone art: the Durotar starter at its first stop; The Barrens (19\u201324) open at step 13, on that step',
		panels: [
			{
				roots: PICKER,
				script: pickerScene(`uistub.player.race, uistub.player.faction = "Orc", "Horde"; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Leveling")
Polestar.UI.Picker.Select("forever/horde/orc-troll/01-durotar")`),
			},
			{
				roots: PICKER,
				script: pickerScene(`uistub.openTabs({ { "forever/horde/04-the-barrens", 13 } }, 1); uistub.player.race, uistub.player.faction = "Orc", "Horde"; Polestar.UI.ShowPicker()
Polestar.UI.Picker.SetCategory("Leveling"); Polestar.UI.Picker.Select("forever/horde/04-the-barrens")`),
			},
		],
	},
	{
		file: 'hub.svg',
		title: 'The hub: sections on the rail (Guides, Lookup, Dungeons, Rares) with Options at its foot; the sidebar holds the wordmark, the search and the section\'s own index on one edge',
		panels: [
			{ roots: PICKER, script: pickerScene(`${TABS}; Polestar.UI.ShowPicker(); Polestar.UI.Picker.SetCategory("Leveling"); Polestar.UI.Picker.Select("forever/alliance/02-westfall")`) },
			{ codex: true, roots: PICKER, script: lookupScene('Polestar.Lookup.Show("saber")') },
			{ dungeons: true, roots: PICKER, script: dungeonsScene('Polestar.Dungeons.Open()') },
		],
	},
	{
		file: 'lookup.svg',
		title: 'Lookup in the hub, over the sample Codex: "saber" with a vendor mount selected; the Winterspring Frostsaber, reputation or a limited vendor, its best source chosen; an empty search: the recent lookups',
		panels: [
			{ codex: true, roots: PICKER, script: lookupScene('Polestar.Lookup.Show("saber")') },
			{ codex: true, roots: PICKER, script: lookupScene('Polestar.Lookup.Show(nil, "mount", 13086); Polestar.UI.Lookup.SelectSource(1)') },
			{ codex: true, roots: PICKER, script: lookupScene('Polestar.Lookup.Show(nil, "mount", 8631); Polestar.Lookup.Show(nil, "npc", 448); Polestar.Lookup.Show(nil, "mount", 13335); Polestar.UI.Picker.SetQuery("")') },
		],
	},
	{
		file: 'lookup-retired.svg',
		title: 'Lookup: "frostsaber" with the retired Reins of the Frostsaber last, dimmed with its chip; its details for reference, no guide',
		panels: [
			{ codex: true, roots: PICKER, script: lookupScene('Polestar.Lookup.Show("frostsaber"); Polestar.UI.Lookup.Select("mount", 12302)') },
		],
	},
	{
		file: 'lookup-drop.svg',
		title: "Lookup: Deathcharger's Reins for a level 4 character, a rare drop out of reach, saying why",
		panels: [{ codex: true, roots: PICKER, script: lookupScene('Polestar.Lookup.Show(nil, "mount", 13335); Polestar.UI.Lookup.SelectSource(1)', '') }],
	},
	{
		file: 'lookup-missing.svg',
		title: 'Lookup without the Codex pack: opened; a search only the Codex could answer; a guide still found',
		panels: [
			{ roots: PICKER, script: lookupScene('Polestar.UI.ShowLookup()') },
			{ roots: PICKER, script: lookupScene('Polestar.Lookup.Show("saber")') },
			{ roots: PICKER, script: lookupScene('Polestar.Lookup.Show("westfall")') },
		],
	},
	{
		file: 'picker-codex.svg',
		title: 'Guide search in the hub: the guides that match, then what the Codex holds (a few per kind) and a way into Lookup',
		panels: [
			{ codex: true, roots: PICKER, script: pickerScene(lookupScene(`${TABS}; Polestar.UI.ShowPicker(); local box = Polestar.UI.Picker.search; box:SetText("elwynn"); stub.RunScript(box, "OnTextChanged", true)`)) },
			{ codex: true, roots: PICKER, script: pickerScene(lookupScene(`${TABS}; Polestar.UI.ShowPicker(); local box = Polestar.UI.Picker.search; box:SetText("wol"); stub.RunScript(box, "OnTextChanged", true)`)) },
		],
	},
	{
		file: 'gear-pick.svg',
		title: 'The reward pick under turn-in goals: an upgrade (chevron, gain) and, with nothing better, the best of the choices',
		panels: [
			{ roots: GUIDE, script: `${GEAR_SETUP}\n${TABS}; uistub.setStep(4)` },
			{ roots: GUIDE, script: `${GEAR_SETUP}\nworn[5] = "item:9101"; worn[7] = "item:9103"; worn[10] = "item:9106"; worn[8] = "item:9107"; Polestar.Gear.Invalidate("equipment")\n${TABS}; uistub.setStep(4)` },
		],
	},
	{
		file: 'quest-rewards.svg',
		title: "The game's reward panel: a green arrow on each upgrade, the one to take framed in the accent; with no upgrade, the coin on the one that sells for most",
		panels: [
			{ roots: ['QuestInfoRewardsFrame'], files: REWARD_FILES, script: `${GEAR_SETUP}\n${REWARD_PANEL}` },
			{ roots: ['QuestInfoRewardsFrame'], files: REWARD_FILES, script: `${GEAR_SETUP}\nworn[5] = "item:9101"; worn[7] = "item:9103"; worn[16] = "item:9104"; Polestar.Gear.Invalidate("equipment")\n${REWARD_PANEL}` },
		],
	},
	{
		file: 'xp-bar.svg',
		title: "The game's XP bar with the level the guide wants you to reach: the next level; four levels away; the setting under Quality of Life, Trackers",
		panels: [
			{ roots: ['StatusTrackingBarManager'], files: REWARD_FILES, script: xpBarScene(7, 0.62) },
			{ roots: ['StatusTrackingBarManager'], files: REWARD_FILES, script: xpBarScene(10, 0.3) },
			{ files: MODULE_FILES, roots: OPTIONS, script: 'Polestar.UI.ShowOptions("qualityoflife"); Polestar.UI.Options.Select("qualityoflife", "Trackers")' },
		],
	},
	{
		file: 'xp-bar-quests.svg',
		title: "The game's XP bar with the XP of completed quests: right-clicked, the menu of the ready quests with two Blackrock Depths ones left out; hovered, the tooltip's totals without them",
		panels: [
			{ roots: ['StatusTrackingBarManager', 'PolestarMenu'], files: REWARD_FILES, script: questXPScene('menu') },
			{ roots: ['StatusTrackingBarManager', 'GameTooltip'], files: REWARD_FILES, script: questXPScene('tooltip') },
		],
	},
	{
		file: 'quests-map.svg',
		title: 'Quest markers on the world map: givers, kill, item (drops, crate, vendor), object and exploration objectives, a turn-in; then a guide step highlighting its quests and dimming the rest',
		panels: [
			questScene(['WorldMapFrame'], QUEST_LOG),
			questScene(['WorldMapFrame'], `${QUEST_LOG}\n${QUEST_GUIDE}`),
		],
	},
	{
		file: 'quests-minimap.svg',
		title: 'Quest markers on the minimap around the player: nearby objectives, givers and the turn-in; then with the guide step highlighted',
		panels: [
			questScene(['Minimap'], QUEST_LOG),
			questScene(['Minimap'], `${QUEST_LOG}\n${QUEST_GUIDE}`),
		],
	},
	{
		file: 'travel.svg',
		title: 'Travel: the arrow (Arrow scale 160%) on a route into the next zone, its leg captioned ("Go to Westfall"), and the trail dots on the world map from the player to the zone crossing; then the arrow where the game gives no position (the Deeprun Tram)',
		panels: [
			questScene(['PolestarNavArrow'], `Polestar.Set("nav.arrowScale", 1.6)\n${TRAVEL}`),
			questScene(['WorldMapFrame'], TRAVEL),
			questScene(['PolestarNavArrow'], `Polestar.Set("nav.arrowScale", 1.6)\n${TRAVEL}\nstub.world.map = nil\nstub.advance(0.2)`),
		],
	},
	{
		file: 'nav-areas.svg',
		title: "Spawn regions: Teldrassil's The Balance of Nature, the arrow on the Fel Moss. On the world map every place the step's mobs and objects spawn is a region: the Grells' woods west and north of Aldrassil and a lone Grell's place in the arrow's colour, the Nightsabers', Thistle Boars' and Gnarlpine Totems' regions fainter; on the minimap the Fel Moss region around the player, cut at the rim",
		panels: [
			questScene(['WorldMapFrame'], AREAS, TELDRASSIL),
			questScene(['Minimap'], AREAS, TELDRASSIL),
		],
	},
	{
		file: 'nav-points.svg',
		title: "Exact points (#1944): the Barrens' Vrang's Game, the arrow on a Sprung Trap after two were checked. Every trap the data knows is a mark of its own on the world map and on the minimap, the checked ones faintest, the lone trap far south fainter as another place they spawn; no region is shaded. The minimap again in the Halo and Hearth skins",
		panels: [
			questScene(['WorldMapFrame'], POINTS, DRY_HILLS),
			questScene(['Minimap'], POINTS, DRY_HILLS),
			questScene(['Minimap'], `Polestar.Set("ui.skin", "halo")\n${POINTS}`, DRY_HILLS),
			questScene(['Minimap'], `Polestar.Set("ui.skin", "hearth")\n${POINTS}`, DRY_HILLS),
		],
	},
	{
		file: 'minimap-route.svg',
		title: "The route line on the minimap over a herbalist's tracking (yellow dots, drawn into the minimap's own picture as the game draws them, so under every line or pin): the route colours by default; Dot colour Cyan at 80% opacity and 80% size; \"Route line on the minimap\" off, the guide pin kept",
		panels: [
			minimapRouteScene(MINIMAP_ROUTE),
			minimapRouteScene(`${MINIMAP_ROUTE}\nPolestar.Set("nav.dotColor", "cyan"); Polestar.Set("nav.minimapRouteAlpha", 0.8); Polestar.Set("nav.minimapRouteSize", 0.8)\nstub.advance(0.3)`),
			minimapRouteScene(`${MINIMAP_ROUTE}\nPolestar.Set("nav.minimapRoute", false)\nstub.advance(0.3)`),
		],
	},
	{
		file: 'route-styles.svg',
		title: 'The route line\'s looks on one route, a walk along its path then a flight: the line (the default for new players: a soft shadow, the flight dashed in its own colour) and the dots on the world map; then the line, the dots and the sparkles on the minimap, clear of the player\'s arrow',
		panels: [
			routeStyleScene('WorldMapFrame', 'line'),
			routeStyleScene('WorldMapFrame', 'dots'),
			routeStyleScene('Minimap', 'line'),
			routeStyleScene('Minimap', 'dots'),
			routeStyleScene('Minimap', 'sparkle'),
		],
	},
	{
		file: 'minimap-route-look.svg',
		title: 'The route on the minimap at each style\'s default size, light ground (the Barrens) then dark: the line at 50 %, the dots at 80 %, the sparkles at 150 %; then the dots flowing toward the goal, three moments 0.4 s apart',
		panels: [
			minimapLookScene('line', BARRENS, styleSize(0.5)),
			minimapLookScene('line', NIGHT, styleSize(0.5)),
			minimapLookScene('dots', BARRENS, styleSize(0.8)),
			minimapLookScene('dots', NIGHT, styleSize(0.8)),
			minimapLookScene('sparkle', BARRENS, `${styleSize(1.5)}\nPolestar.Set("ui.reduceMotion", nil)`),
			minimapLookScene('sparkle', NIGHT, `${styleSize(1.5)}\nPolestar.Set("ui.reduceMotion", nil)`),
			minimapLookScene('dots', BARRENS, `${styleSize(0.8)}\nPolestar.Set("ui.reduceMotion", nil)`),
			minimapLookScene('dots', BARRENS, `${styleSize(0.8)}\nPolestar.Set("ui.reduceMotion", nil)\nstub.advance(0.4)`),
			minimapLookScene('dots', BARRENS, `${styleSize(0.8)}\nPolestar.Set("ui.reduceMotion", nil)\nstub.advance(0.8)`),
		],
	},
	{
		file: 'area-mining.svg',
		title: 'Gathering areas, Mining: a level 3 Tauren in Mulgore gets Red Cloud Mesa (its starting area\'s own, never the zone\'s level 9 area by the Venture Co. mine), shaded on the zone map with its veins dotted, the veins on the minimap, and inside it the arrow\'s roam line; then a level 7 Orc in Durotar, past the Valley of Trials, by Razor Hill',
		panels: [
			areaScene('WorldMapFrame'),
			areaScene('Minimap'),
			areaScene('PolestarNavArrow'),
			areaScene('WorldMapFrame', AREA_MINING_DUROTAR, DUROTAR),
			areaScene('Minimap', AREA_MINING_DUROTAR, DUROTAR),
			areaScene('PolestarNavArrow', AREA_MINING_DUROTAR, DUROTAR),
		],
	},
	{
		file: 'area-herbs-skins.svg',
		title: 'Gathering areas, Herbalism and Skinning: a level 1 Orc picking Peacebloom and Silverleaf in the Valley of Trials, a level 2 Tauren skinning below Bloodhoof Village; each area shaded on the zone map with its spots dotted, the spots on the minimap, and the arrow\'s roam line inside it',
		panels: [
			areaScene('WorldMapFrame', AREA_HERBS, HERB_DUROTAR),
			areaScene('Minimap', AREA_HERBS, HERB_DUROTAR),
			areaScene('PolestarNavArrow', AREA_HERBS, HERB_DUROTAR),
			areaScene('WorldMapFrame', AREA_SKINS, SKIN_MULGORE),
			areaScene('Minimap', AREA_SKINS, SKIN_MULGORE),
			areaScene('PolestarNavArrow', AREA_SKINS, SKIN_MULGORE),
		],
	},
	{
		file: 'dungeons.svg',
		title: 'Dungeons in the hub: Home for a level 20 Tauren (the dungeons for your level, faction filter Horde); Wailing Caverns, its Quests tab',
		panels: [
			{ dungeons: true, roots: PICKER, script: dungeonsScene('Polestar.Dungeons.Open()') },
			{ dungeons: true, roots: PICKER, script: dungeonsScene('Polestar.Dungeons.Open("wailing-caverns")') },
		],
	},
	{
		file: 'dungeons-xp.svg',
		title: 'Wailing Caverns: the levels its quests are worth, the chip beside the name hovered: at 19,800 of 23,200 XP into level 20 they carry the Tauren into 21; at 27 the lowest gives a tenth of its XP',
		panels: [
			{ dungeons: true, roots: PICKER, script: dungeonsScene('uistub.player.xp, uistub.player.xpMax = 19800, 23200; Polestar.Dungeons.Open("wailing-caverns"); Polestar.UI.LevelTip.Show(select(3, DS.Frames()).XP)') },
			{ dungeons: true, roots: PICKER, script: dungeonsScene('uistub.player.level, uistub.player.xp, uistub.player.xpMax = 27, 9000, 38900; UnitLevel = function() return 27 end; Polestar.Dungeons.Open("wailing-caverns"); Polestar.UI.LevelTip.Show(select(3, DS.Frames()).XP)') },
		],
	},
	{
		file: 'dungeons-chain.svg',
		title: 'Wailing Caverns, Leaders of the Fang with Nara Wildmane before it still to do: the chain chip after its rewards, hovered (the quest and its chain, 3,000 XP); at 27, Nara Wildmane in the chain hovered: its levels, state, start and end, rewards and its XP at your level',
		panels: [
			{ dungeons: true, roots: PICKER, script: dungeonsScene(`done[1490] = nil; Polestar.Dungeons.Open("wailing-caverns"); DS.ShowQuest(914)
local b; for _, x in ipairs(DS.blocks) do if x:IsShown() and x.psQuest == 914 then b = x end end
Polestar.UI.LevelTip.Show(b.ChainXP)`) },
			{ dungeons: true, roots: [...PICKER, 'GameTooltip'], script: dungeonsScene(`preview.enableTooltips(); uistub.player.level = 27; UnitLevel = function() return 27 end; Polestar.Dungeons.Open("wailing-caverns"); DS.ShowQuest(914)
local b; for _, x in ipairs(DS.blocks) do if x:IsShown() and x.psQuest == 914 then b = x end end
local r = b.Chains[1]; r:GetScript("OnEnter")(r)`) },
		],
	},
	{
		file: 'dungeons-bosses.svg',
		title: 'Wailing Caverns: the Bosses tab (kill order and the quests each serves) and the Map tab (the entrance and the quest givers near it); All dungeons with the filter on All',
		panels: [
			{ dungeons: true, roots: PICKER, script: dungeonsScene('Polestar.Dungeons.Open("wailing-caverns"); DS.SetTab("bosses")') },
			{ dungeons: true, roots: PICKER, script: dungeonsScene('Polestar.Dungeons.Open("wailing-caverns"); DS.SetTab("map")') },
			{ dungeons: true, roots: PICKER, script: dungeonsScene('Polestar.Dungeons.Open(); DS.SetFaction("All"); DS.SetBand("all")') },
		],
	},
	{
		file: 'dungeons-attune.svg',
		title: 'The Attunement tab: Wailing Caverns\' attunement with the first quest done and the second in the log, and "Guide me through it"; the Deadmines\' keys with the filter on All',
		panels: [
			{ dungeons: true, roots: PICKER, script: dungeonsScene('done[90001] = true; log[90002] = true; Polestar.Dungeons.Open("wailing-caverns"); DS.SetTab("attune")') },
			{ dungeons: true, roots: PICKER, script: dungeonsScene('DS.SetFaction("All"); Polestar.Dungeons.Open("deadmines"); DS.SetTab("attune")') },
		],
	},
	{
		file: 'attunements.svg',
		title: 'The Attunements section (#3877): cards like the Dungeons page, two to a row, each instance\'s picture with the key and the name over it, its progress, the next step and Guide me; the first quest done; in Hearth',
		panels: [
			{ dungeons: true, roots: PICKER, script: dungeonsScene('done[90001] = true; log[90002] = true; Polestar.UI.Attunements.Show()') },
			{ dungeons: true, roots: PICKER, script: dungeonsScene('Polestar.Set("ui.skin", "hearth"); done[90001] = true; log[90002] = true; Polestar.UI.Attunements.Show()') },
		],
	},
	{
		file: 'dungeons-small.svg',
		title: 'The hub at its smallest (menu scale 0.7): Wailing Caverns, Quests; without the Codex pack',
		panels: [
			{ dungeons: true, roots: PICKER, script: dungeonsScene('Polestar.Set("ui.menuScale", 0.7); Polestar.Dungeons.Open("wailing-caverns")') },
			{ roots: PICKER, script: dungeonsScene('Polestar.Dungeons.Open()') },
		],
	},
	{
		file: 'free-mode.svg',
		title: 'The Free mode section of the hub, its three pages (the sidebar\'s Main page, Your quests, About Free mode): the Main page off (the hero: the log\'s first three quests as stars on a dotted path the emblem leads, one big Activate Free mode under them) and on (the same hero, "Free mode is on · following five quests" over one Turn off Free mode, the guide it goes back to as a plain line); Your quests off (the order Free mode would take, Activate beside it) and on (the order, the hand-in card, the route numbered with the current quest marked, two hand-ins under Marshal Hale, Ogre Menace left out); About Free mode (four drawn beats, when to use it, the way back)',
		panels: [
			{ free: true, roots: PICKER, script: freeScene(freePage('main')) },
			{ free: true, roots: PICKER, script: freeScene(`${FREE_ON}; ${freePage('main')}`) },
			{ free: true, roots: PICKER, script: freeScene(freePage('quests')) },
			{ free: true, roots: PICKER, script: freeScene(`${FREE_ON}; ${freePage('quests')}`) },
			{ free: true, roots: PICKER, script: freeScene(freePage('about')) },
		],
	},
	{
		file: 'free-mode-looks.svg',
		title: 'The Free mode section in every other built-in look (Halo, Hearth, WoW Forever, Blizzard and Classic): the Main page on, Your quests on and About Free mode',
		panels: ['halo', 'hearth', 'forever', 'blizzard', 'classic'].flatMap((look) => [
			{ free: true, roots: PICKER, script: freeScene(`Polestar.Set("ui.skin", "${look}"); ${FREE_ON}; ${freePage('main')}`) },
			{ free: true, roots: PICKER, script: freeScene(`Polestar.Set("ui.skin", "${look}"); ${FREE_ON}; ${freePage('quests')}`) },
			{ free: true, roots: PICKER, script: freeScene(`Polestar.Set("ui.skin", "${look}"); ${freePage('about')}`) },
		]),
	},
	{
		file: 'free-mode-hero.svg',
		title: 'The Free mode page\'s hero, in its three compositions (the dev switch PolestarDB.devFreeHero): sky (the default: the log\'s first three quests as stars on a dotted path the emblem leads, Activate under them), polaris (the emblem in its glow over the tagline and Activate) and seal (Activate at the heart of the emblem\'s engraving)',
		panels: ['sky', 'polaris', 'seal'].map((d) => ({ free: true, roots: PICKER, script: freeScene(`PolestarDB.devFreeHero = "${d}"; ${freePage('main')}`) })),
	},
	{
		file: 'guide-free.svg',
		title: 'The guide window in Free mode: its tab wears the running figure beside a leveling tab\'s chevrons, the line its start shows once, why the first quest is first under the step\'s header; its menu with Free mode settings, the order in use and Turn off Free mode',
		backdrop: 'terrain',
		panels: [
			{ free: true, roots: GUIDE, script: `${FREE_SETUP}\n${FREE_TAB}` },
			{ free: true, roots: [...GUIDE, 'PolestarMenu'], script: `${FREE_SETUP}\n${FREE_TAB}\nstub.RunScript(Polestar.UI.GuideFrame.menuButton, "OnClick", "LeftButton")` },
		],
	},
	{
		file: 'rares.svg',
		title: 'Rares in the hub: Elwynn Forest\'s rares by zone, Thuros Lightfingers with its signature drop, its spawns and when it was last met; the Seen list',
		panels: [
			{ rares: true, files: RARES_FILES, roots: PICKER, script: raresScene('Polestar.Rares.Show("rare", 61)') },
			{ rares: true, files: RARES_FILES, roots: PICKER, script: raresScene('Polestar.Rares.Show(); Polestar.UI.RaresSection.SetTab("seen")') },
		],
	},
	{
		file: 'characters.svg',
		title: 'Characters in the hub: three characters on one realm, the one playing first with its guide, each other as of its last logout with rested XP projected to now, one sidebar entry each; the sort tabs on last played, then most rested',
		panels: [
			{ files: ALTS_FILES, roots: PICKER, script: altsScene('Polestar.Fire("SHOW_ALTS")') },
			{ files: ALTS_FILES, roots: PICKER, script: altsScene('Polestar.Set("alts.sort", "rested"); Polestar.Fire("SHOW_ALTS")') },
		],
	},
	{
		file: 'rares-toast.svg',
		title: "The rare alert over the world: a rare on the minimap at its distance; a rare elite in sight; a treasure; the Polestar founder in sight, with his emblem and the Target button that waves",
		backdrop: 'terrain',
		panels: [
			{ rares: true, files: RARES_FILES, roots: TOAST, script: raresScene('local a = Polestar.Rares.AlertOf({ source = "vignette", kind = "rare", id = 61, name = "Thuros Lightfingers", level = 11 }, { map = 1429, x = 89.2, y = 79.1 }, true); a.yards = 87; Polestar.Fire("RARE_SPOTTED", a); stub.advance(4)') },
			{ rares: true, files: RARES_FILES, roots: TOAST, script: raresScene('Polestar.Fire("RARE_SPOTTED", Polestar.Rares.AlertOf({ source = "nameplate", kind = "rare", id = 471, name = "Mother Fang", level = 10, classification = "rareelite" }, nil, false)); stub.advance(12)') },
			{ rares: true, files: RARES_FILES, roots: TOAST, script: raresScene('local a = Polestar.Rares.AlertOf({ source = "vignette", kind = "treasure", id = 2843, name = "Battered Chest" }, { map = 1429, x = 79.6, y = 55.7 }, true); a.yards = 412; Polestar.Fire("RARE_SPOTTED", a)') },
			{ rares: true, files: FOUNDER_FILES, roots: TOAST, script: raresScene('Polestar.Fire("RARE_SPOTTED", { kind = "founder", name = "Fitz Polestar", source = "nameplate", inSight = true, enemy = false, button = true, zone = "Elwynn Forest" })') },
		],
	},
	{
		file: 'instance-hint.svg',
		title: "The window hidden in a dungeon, the first time: the notice saying how to bring it back (the minimap button and a bound key; with neither, /polestar), in Polestar and Hearth",
		backdrop: 'terrain',
		panels: [
			{ stubs: ['stub_world.lua'], files: HINT_FILES, roots: HINT, script: hintScene(true, 'CTRL-SHIFT-P') },
			{ stubs: ['stub_world.lua'], files: HINT_FILES, roots: HINT, script: `Polestar.Set("ui.skin", "hearth"); ${hintScene(false, null)}` },
		],
	},
	{
		file: 'target-button.svg',
		title: "The target button shows who it targets: an elite tiger's skull in gold and the tigers after it; a mob to kill and the bag for a collect's dropper; a step with no mob, its NPCs (? to turn in, ! to accept, a bubble to talk); the name on the left; the elite's face once seen (Polestar's emblem stands in for the game's portrait); the setting off",
		backdrop: 'terrain',
		panels: [
			{ files: MODULE_FILES, roots: TARGET, script: targetScene(TIGERS) },
			{ files: MODULE_FILES, roots: TARGET, script: targetScene(KOBOLDS) },
			{ files: MODULE_FILES, roots: TARGET, script: targetScene(GIVERS) },
			{ files: MODULE_FILES, roots: TARGET, script: targetScene(TIGERS, { side: 'left' }) },
			{ files: MODULE_FILES, roots: TARGET, script: targetScene(TIGERS, { extra: 'local exists, unitName = UnitExists, UnitName; UnitExists = function(u) if u == "target" then return true end return exists and exists(u) end; UnitIsPlayer = function(u) return u == "player" end; UnitName = function(u) if u == "target" then return "Elder Stranglethorn Tiger" end return unitName(u) end; UnitClassification = function() return "elite" end; SetPortraitTexture = function(tex) tex:SetTexture(Polestar.Theme.Media("emblem")) end' }) },
			{ files: MODULE_FILES, roots: TARGET, script: targetScene(TIGERS, { extra: 'Polestar.Set("qol.targetPlate", false)' }) },
		],
	},
	{
		file: 'target-list.svg',
		title: "The target list (with the target button on, beside it): a row per name with what it drops for the step and the goal's count; a tiger close by turns its row green; a step with no mob lists its NPCs; the arrow on the step's quest giver while the step has mobs: her row first, the mobs after (#5511); folded to one row by a click on the Polestar mark; with the buttons in a row, the list under the target button",
		backdrop: 'terrain',
		panels: [
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(KOBOLD_COUNTS, { list: true }) },
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(TIGERS, { list: true, extra: TIGER_CLOSE }) },
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(GIVERS, { list: true }) },
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene('{ { t = "accept", quest = 953, npc = 3639, npcName = "Sentinel Tysha Moonblade" }, { t = "kill", target = "Rabid Thistle Bear", progress = { cur = 3, max = 20, kind = "count" } }, { t = "kill", target = "Cursed Highborne", progress = { cur = 0, max = 7, kind = "count" } } }', { list: true, extra: 'Polestar.Engine = Polestar.Engine or {}; Polestar.Engine.GetWaypoint = function() return { stepIndex = 1, goalIndex = 1 } end' }) },
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(TIGERS, { list: true, extra: 'PolestarTargetAnchor:Click("LeftButton")' }) },
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(TIGERS, { list: true, extra: `Polestar.Set("buttons.layout", "row"); ${TIGER_CLOSE}` }) },
		],
	},
	{
		file: 'target-list-compact.svg',
		title: "The target list's compact styles: slim rows (a small face, name and count); portraits in a column, each with how many are left and the close tiger named beside it, a finished goal greyed; portraits in a row; the strip under the target button with the buttons in a row; names only; 2D portraits (icons until one is seen, the close tiger's flat face) in full rows and a column",
		backdrop: 'terrain',
		panels: [
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(KOBOLD_COUNTS, { list: true, extra: 'Polestar.Set("qol.targetListStyle", "slim")' }) },
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(TIGER_COUNTS, { list: true, extra: `Polestar.Set("qol.targetListStyle", "column"); ${TIGER_CLOSE}` }) },
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(KOBOLD_COUNTS, { list: true, extra: 'Polestar.Set("qol.targetListStyle", "strip")' }) },
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(TIGER_COUNTS, { list: true, extra: `Polestar.Set("qol.targetListStyle", "strip"); Polestar.Set("buttons.layout", "row"); ${TIGER_CLOSE}` }) },
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(TIGER_COUNTS, { list: true, extra: `Polestar.Set("qol.targetListStyle", "names"); ${TIGER_CLOSE}` }) },
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(TIGER_COUNTS, { list: true, extra: `Polestar.Set("qol.targetPortraits", "flat"); ${TIGER_CLOSE}` }) },
			{ files: MODULE_FILES, roots: TARGET_LIST, script: targetScene(TIGER_COUNTS, { list: true, extra: `Polestar.Set("qol.targetListStyle", "column"); Polestar.Set("qol.targetPortraits", "flat"); ${TIGER_CLOSE}` }) },
		],
	},
];

// The Lua a panel runs before its addons load: the measuring prelude, the
// preview stub, the client art, then the panel's own `before` and the
// stand-in packs it asks for (tools/preview/audit.js builds its runs on it).
function panelBefore(panel, prelude) {
	const before = [prelude, `dofile(${JSON.stringify(path.join(ROOT, 'tools', 'preview', 'stub.lua'))})`];
	before.push(clientUiArtLua());
	if (panel.eui) before.push('stub.withEllesmere()');
	if (panel.before) before.push(panel.before);
	if (panel.codex) before.push(codexStub());
	if (panel.levels) before.push(levelsStub());
	if (panel.dungeons) before.push(dungeonsStub());
	if (panel.rares) before.push(raresStub());
	if (panel.free) before.push(freeStub());
	return before.join('\n');
}

// panel.stubs / panel.files: other client stubs and manifests than the UI's
// (stub_ui.lua's fake Engine and guides, installed after load); panel.addons:
// addons loaded after Polestar (the Recorder).
function dumpPanel(panel, prelude) {
	const { emitted } = runAddon({
		stubs: panel.stubs || ['stub_ui.lua'],
		before: panelBefore(panel, prelude),
		addons: [{ name: 'Polestar', files: panel.files || FILES }, ...(panel.addons || [])],
		script: `${panel.stubs ? '' : 'uistub.install()\n'}stub.login()\n${panel.script}\nstub.advance(1)\npreview.emit()`,
	});
	const dump = emitted[emitted.length - 1];
	if (!dump || !dump.objects) throw new Error('preview: the scene emitted no frames');
	return dump;
}

// The scenes' temporary Codex, Dungeons and Rares packs, removed after a
// scene's panels are dumped.
function cleanupPacks() {
	if (codexPack) codexPack.cleanup();
	codexPack = null;
	if (levelsPack) levelsPack.cleanup();
	levelsPack = null;
	if (dungeonsPack) dungeonsPack.cleanup();
	dungeonsPack = null;
	if (raresPack) raresPack.cleanup();
	raresPack = null;
	if (freePack) freePack.cleanup();
	freePack = null;
}

async function run(argv) {
	const only = new Set(argv.filter((a) => !a.startsWith('-')));
	// docs/preview holds renders of the checkout alone: local inputs render
	// into POLESTAR_CLIENT_ART's folder or not at all.
	const local = ['POLESTAR_DUNGEONS_PACK', 'POLESTAR_ADDON_DIR'].filter((k) => process.env[k]);
	if (local.length && !CLIENT_ART) {
		console.error(`preview: ${local.join(' and ')} would put local data in docs/preview; unset it, or set POLESTAR_CLIENT_ART to render into its folder`);
		return 2;
	}
	const fonts = loadFonts();
	const textures = new TextureCache(path.join(ADDON, 'Media', 'UI'), CLIENT_ART);
	const prelude = metricsLua(fonts);
	const outDir = CLIENT_ART ? path.join(CLIENT_ART, 'preview') : OUT;
	fs.mkdirSync(outDir, { recursive: true });
	const written = [];
	for (const scene of SCENES) {
		if (only.size && !only.has(scene.file) && !only.has(scene.file.replace(/\.svg$/, ''))) continue;
		if (scene.local && !CLIENT_ART) continue;
		const shared = { glyphs: new Set(), defs: [] };
		let panels;
		try {
			panels = scene.panels.map((p, i) => svg(dumpPanel(p, prelude), { fonts, textures, roots: p.roots, prefix: `p${i}`, shared }));
		} finally {
			cleanupPacks();
		}
		const file = path.join(outDir, scene.file);
		fs.writeFileSync(file, `${PREVIEW_HEADER}\n${compose(panels, { title: scene.title, shared, backdrop: scene.backdrop })}`);
		written.push(file);
		console.log(path.relative(ROOT, file));
	}
	if (!written.length) {
		console.error(`no preview scene named ${[...only].join(', ')}`);
		return 2;
	}
	// A full run leaves exactly the scenes' renders in the folder.
	if (!only.size) {
		const scenes = new Set(SCENES.map((s) => s.file));
		for (const f of fs.readdirSync(outDir)) {
			if (f.endsWith('.svg') && !scenes.has(f)) {
				fs.rmSync(path.join(outDir, f));
				console.log(`removed ${path.relative(ROOT, path.join(outDir, f))}`);
			}
		}
	}
	return 0;
}

module.exports = {
	name: 'preview',
	summary: 'Render the guide window, picker and options to docs/preview/*.svg',
	usage: [
		'usage: node tools/polestar.js preview [scene ...]',
		'',
		'Runs the real Theme and UI Lua against a geometry-recording client stub',
		'with sample guides and writes SVGs to docs/preview/. Scenes:',
		...SCENES.map((s) => `  ${s.file.replace(/\.svg$/, '').padEnd(16)} ${s.title}`),
	].join('\n'),
	run,
	SCENES,
	// For tests/text-fit.test.js: the scenes' dumps without drawing them.
	FILES,
	MODULE_FILES,
	loadFonts,
	metricsLua,
	dumpPanel,
	panelBefore,
	cleanupPacks,
};
