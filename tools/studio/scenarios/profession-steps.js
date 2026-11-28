'use strict';
// Profession steps (UI/GuideFrameKindCraft.lua; docs/DESIGN.md, "A profession guide's window"): the shipped
// Blacksmithing 1-75 guide's first three steps for a level 8 Orc in Durotar (learn it, get the Rough Stone with its
// ways, craft Rough Sharpening Stones until 35) and Enchanting's first get step (Strange Dust: disenchant green
// armour or the Auction House; the window's line for the green items' levels shown as the generator is to write
// them, `gather Enchanting 1 levels 1-20`), in the house look and the game's, standard, Atlas and compact.
const skins = require('./skins');

const BLACKSMITHING = 164;
const MINING = 186;
const ENCHANTING = 333;

// The guide opened at its `n`th step, the skill as given (rank nil: not learned).
const OPEN = (guide, n, line, name, rank, extra = '') => `local w, E = stub.world, Polestar.Engine
${rank ? `w.learnSkill(${line}, ${JSON.stringify(name)}, ${rank}, 75)` : ''}
w.learnSkill(${MINING}, "Mining", 1, 75)
stub.fire("SKILL_LINES_CHANGED")
${extra}
E.SetGuide(${JSON.stringify(guide)})
stub.advance(2)
E.Goto(${n})
stub.advance(2)
studio.clearHeadsUps()
Polestar.UI.GuideFrame.Layout()
stub.advance(0.5)`;

// The green items' levels on the dust's gather goal, as the generator is to write them.
const DUST_LEVELS = `for _, s in ipairs(Polestar.Guides.Get("forever/professions/enchanting").steps) do
	for _, g in ipairs(s.goals or {}) do
		if g.t == "collect" and g.item == 10940 and type(g.gather) == "table" then g.gather.min, g.gather.max = 1, 20 end
	end
end`;

const STEPS = {
	'bs1-learn': ['Blacksmithing step 1: learn it (the trainer, the arrow); the skill line reads "Not learned yet"', OPEN('forever/professions/blacksmithing', 1, BLACKSMITHING, 'Blacksmithing', null)],
	'bs2-get': ['Blacksmithing step 2: Get 195 Rough Stone, Mine it (the loop) or Buy it at the Auction House', OPEN('forever/professions/blacksmithing', 2, BLACKSMITHING, 'Blacksmithing', 1)],
	'bs3-craft': ['Blacksmithing step 3: Craft Rough Sharpening Stone until 35, the skill-up arrow, the crafts to go, Open Blacksmithing', OPEN('forever/professions/blacksmithing', 3, BLACKSMITHING, 'Blacksmithing', 1, 'w.addItem(2835, 40)')],
	'ench-get': ['Enchanting: Get 52 Strange Dust, Disenchant green armour (Requires Level 1-20) or Buy it at the Auction House', OPEN('forever/professions/enchanting', 3, ENCHANTING, 'Enchanting', 1, DUST_LEVELS)],
	// Enchants make no item: the rows wear the spell's own icon.
	'ench-craft': ['Enchanting: Craft Enchant Bracer - Inferior Stamina until 25, the spell\'s icon (no item), the skill-up arrow, Open Enchanting', OPEN('forever/professions/enchanting', 4, ENCHANTING, 'Enchanting', 1, 'w.addItem(247786, 12)')],
	'ench-learn': ['Enchanting: Learn Enchant Chest - Inferior Stamina and Enchanted Lute at 25, each with its spell\'s icon', OPEN('forever/professions/enchanting', 5, ENCHANTING, 'Enchanting', 25)],
};

const LAYOUTS = {
	standard: '',
	atlas: `${skins.loadSkin('Polestar_Skins')}\nPolestar.Set("ui.layout", "atlas")\nstub.advance(0.5)`,
	compact: 'Polestar.Set("ui.compact", true)\nstub.advance(0.5)',
};

const shots = {};
for (const look of ['polestar', 'blizzard']) {
	for (const [layout, set] of Object.entries(LAYOUTS)) {
		for (const [step, [title, lua]] of Object.entries(STEPS)) {
			shots[`${step}-${look}-${layout}`] = {
				title: `${title} (${look}, ${layout})`,
				capture: layout === 'atlas' ? ['PolestarGuideFrame', 'PolestarGuideFrameCards'] : ['PolestarGuideFrame'],
				lua: `${skins.pick(look, null)}\n${set}\n${lua}`,
			};
		}
	}
}

// The recipe row hovered: the game's tooltip of the recipe (the enchant: link; a stand-in shows the spell's lines).
for (const look of ['polestar', 'blizzard']) {
	shots[`ench-craft-hover-${look}`] = {
		title: `Enchanting: the craft row hovered, the recipe's tooltip (${look})`,
		capture: ['PolestarGuideFrame', 'GameTooltip'],
		lua: `${skins.pick(look, null)}\n${STEPS['ench-craft'][1]}\nstudio.hover(Polestar.UI.GuideFrame.RegionFrame("stretch").Row)`,
	};
	shots[`ench-learn-hover-${look}`] = {
		title: `Enchanting: the learn row hovered, the recipe's tooltip (${look})`,
		capture: ['PolestarGuideFrame', 'GameTooltip'],
		lua: `${skins.pick(look, null)}\n${STEPS['ench-learn'][1]}\nlocal row\nfor _, r in ipairs(Polestar.UI.GuideFrame.rows) do if r:IsShown() and r.psGoal and r.psGoal.t == "learn" then row = r; break end end\nassert(row, "no learn row")\nstudio.hover(row)`,
	};
}

// The disenchanting step (QoL/DisenchantBag.lua) as the professions route writes it, in the place of the guide's
// Strange Dust step until the guide carries it: three greens in the bags (Disenchant greens you have taken, the list,
// the quest item button's Disenchant for the first), and none (no way picked, where greens come from). The gear
// advice is off so the warrior's empty slots don't keep the greens as upgrades; the item names take the client's
// quality colours (ITEM_QUALITY_COLORS, which the stub client lacks).
const DE_STEP = `do
	local G = Polestar.Guides.Get("forever/professions/enchanting")
	G.steps[3] = { title = "Disenchant green items until 20 · Disenchant: Professions tab (K by default)", section = G.steps[3].section, note = "Nearly every item gives a point below 20.", goals = {
		{ t = "skill", skill = "Enchanting", skillLine = 333, level = 20, either = true, text = "Disenchant greens you have", note = "from quests and mobs" },
		{ t = "task", text = "Buy cheap greens at the Auction House (level 5-15)", either = true, note = "Cheap low-level greens are usually worth it for the dust too." },
		{ t = "task", text = "Skip: the bracer enchants next get you to 20", either = true } } }
end
Polestar.Set("gear.enabled", false)
ITEM_QUALITY_COLORS = ITEM_QUALITY_COLORS or { [0] = { r = 0.62, g = 0.62, b = 0.62 }, [1] = { r = 1, g = 1, b = 1 },
	[2] = { r = 0.12, g = 1, b = 0 }, [3] = { r = 0, g = 0.44, b = 0.87 }, [4] = { r = 0.64, g = 0.21, b = 0.93 } }
studio.learn({ 13262 })`;
const GREENS = [1913, 3008, 763];
const DE_SHOTS = {
	'ench-de-3': ['Enchanting: Disenchant green items until 20 with three greens in the bags: the count, the list, the item button', `${DE_STEP}\n${GREENS.map((id) => `studio.bag(${id})`).join('\n')}\nstudio.bag(2387)`],
	'ench-de-0': ['Enchanting: Disenchant green items until 20 with no green in the bags: no way picked, where greens come from', `${DE_STEP}\nstudio.bag(2387)`],
};
for (const look of ['polestar', 'blizzard']) {
	for (const [layout, set] of Object.entries(LAYOUTS)) {
		for (const [step, [title, extra]] of Object.entries(DE_SHOTS)) {
			shots[`${step}-${look}-${layout}`] = {
				title: `${title} (${look}, ${layout})`,
				capture: [...(layout === 'atlas' ? ['PolestarGuideFrame', 'PolestarGuideFrameCards'] : ['PolestarGuideFrame']), 'PolestarQuestItemButton'],
				lua: `${skins.pick(look, null)}\n${set}\n${OPEN('forever/professions/enchanting', 3, ENCHANTING, 'Enchanting', 4, extra)}`,
			};
		}
	}
}

module.exports = {
	title: 'Profession steps: a learn, get and craft step and a disenchant get step, drawn as leveling rows (profession-steps)',
	character: { race: 'Orc', cls: 'WARRIOR', faction: 'Horde', level: 8, money: 50000 },
	place: { map: 1411, x: 52.0, y: 41.0, zone: 'Durotar', subzone: 'Razor Hill' },
	settings: { 'behavior.offerClassQuests': false, 'dungeons.headsUp': false },
	window: [1440, 690],
	stubs: skins.stubs,
	art: skins.art,
	// The client's own spell and item data, so the rows wear the game's icons: the enchants and the Enchanting guide's
	// materials (Copper Rod, Mote of Magic, Strange Dust, the Runed Copper Rod), the Rough Stone, and the professions' own
	// spells (Enchanting, Blacksmithing: the icon of the window's Open button without its words).
	// Disenchant (its name and icon) and the greens the disenchanting step lists, with a white one it leaves out.
	data: { spells: [7411, 2018, 7418, 7420, 7421, 7771, 1230643, 13262], items: [2835, 6217, 6218, 10940, 247786, 1913, 3008, 763, 2387] },
	capture: ['PolestarGuideFrame'],
	shots,
};
