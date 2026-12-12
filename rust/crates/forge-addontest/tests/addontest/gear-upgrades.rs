//! Gear tooltips, reward picks, vendor sell price fallback, and route upgrades (addon/Polestar/Gear/Gear.lua,
//! Tooltip.lua, Rewards.lua, Picks.lua, Upgrades.lua): with ForeverLevelingBiS v2 active, upgrade tooltips,
//! Best pick / Reward pick tooltip lines, and upcoming route upgrades; without ForeverLevelingBiS, highest
//! vendor sell price on quest rewards and clean no-op tooltips/route upgrades.

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const ITEMS: &str = r#"{
	[9001] = "1 20 15 2 4 3 str5 sta3 armor150",
	[9002] = "1 25 20 2 4 3 str10 sta4 armor170",
	[9004] = "1 20 15 2 4 1 int10 spi5 armor30",
	[9005] = "1 35 30 2 4 4 str8 sta8 armor300",
	[9008] = "1 20 15 2 4 3 cls2 str10 sta4 armor170",
	[9101] = "1 25 20 2 4 3 str10 sta6 armor180",
	[9102] = "1 25 20 2 4 1 int10 spi6 armor40",
	[9103] = "1 25 20 2 4 3 str10 sta6 armor180",
	[9201] = "5 20 15 2 4 1 int4 spi2 armor40",
	[9202] = "7 20 15 2 4 2 agi5 sta3 armor90",
}"#;

const LEVELING: &str = r#"{
	names = { [9101] = "Militia Helm", [9102] = "Scholar Cap", [9103] = "Twin Helm", [9201] = "Simple Robe", [9202] = "Leather Pants" },
	src = { [9101] = "q5001", [9102] = "q5001", [9103] = "q5001", [9201] = "q5002", [9202] = "q5002" },
	quests = {
		[5001] = "20 15 1 12 0 0 0|9101,9102,9103||Alliance Choice",
		[5002] = "20 15 1 12 0 0 0|9201,9202||Vendor Choice",
	},
	npcs = {},
	zones = { [12] = "Elwynn Forest" },
}"#;

const FLB_HELPER: &str = r#"
local function idOf(item)
	if type(item) == "number" then return item end
	return tonumber(tostring(item):match("item:(%d+)"))
end
function installFLB(scores, gains, spec)
	ForeverLevelingBiS_API = {
		version = 2,
		OnChanged = function() end,
		GetSpec = function() if spec then return spec[1], spec[2], spec[3] end end,
		ScoreItem = function(item) return scores[idOf(item)] end,
		GetGain = function(item)
			local id = idOf(item)
			if gains and gains[id] ~= nil then return gains[id] end
			local s = scores[id]
			if not s then return nil end
			local w = GetInventoryItemLink("player", 1)
			return s - (w and scores[idOf(w)] or 0)
		end,
	}
	G.Invalidate("flbis")
end
"#;

struct Opts {
	class: &'static str,
	class_id: i32,
	level: i32,
}

impl Default for Opts {
	fn default() -> Self {
		Self { class: "WARRIOR", class_id: 1, level: 30 }
	}
}

fn run_with(script: &str, o: Opts) -> Vec<Value> {
	let before = format!(
		r#"w = stub.world; g = stub.gear
w.class, w.className, w.classID, w.level = "{class}", "{class}", {cid}, {level}
w.race, w.raceName, w.raceID, w.faction = "Troll", "Troll", 8, "Horde""#,
		class = o.class,
		cid = o.class_id,
		level = o.level
	);
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_gear.lua"],
		before,
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Gear/Gear.xml"])],
		login: true,
		script: [
			"G = Polestar.Gear\nPolestar.ItemDB.Register({ schema = 1, build = \"test\" }, ",
			ITEMS,
			")\nPolestar.ItemDB.RegisterLeveling({ source = \"test\" }, ",
			LEVELING,
			")\n",
			FLB_HELPER,
			"\n",
			script,
		]
		.concat(),
		..Default::default()
	})
}

fn run(script: &str) -> Vec<Value> {
	run_with(script, Opts::default())
}

#[test]
fn upgrade_line_unusable_items_say_why_class_restricted_downgrade_equipped_get_no_line() {
	let out = run(r#"
		installFLB({ [9001] = 80, [9002] = 100, [9004] = 40 }, nil, { "arms", "twohand", "WARRIOR" })
		g.equip(1, "item:9001")
		local up = { G.TooltipLine("item:9002") }
		local down = { G.TooltipLine("item:9004") }
		local cls = { G.TooltipLine("item:9008") }
		local eq = G.TooltipLine("item:9001")
		emit({ up = up[2], down = down[2], cls = cls[2], eq = eq or false })
	"#);
	assert_eq!(out[0]["up"], "+20.0 (+25%) upgrade · Head");
	assert_eq!(out[0]["down"], "-40.0 (-50%) downgrade · Head");
	assert_eq!(out[0]["cls"], "not for your class");
	assert_eq!(out[0]["eq"], false);
}

#[test]
fn an_item_polestar_has_no_entry_for_reads_its_classes_line_paladin_only_is_not_a_warriors_upgrade_3785() {
	let out = run(r#"
		installFLB({ [9001] = 80, [9999] = 150 }, nil, { "arms", "twohand", "WARRIOR" })
		g.equip(1, "item:9001")
		g.defineItem("item:9999", { equipLoc = "INVTYPE_HEAD", classID = 4, subclassID = 3, minLevel = 20 })
		C_TooltipInfo = { GetHyperlink = function() return { lines = { { leftText = "Vindicator's Helm" }, { leftText = "Classes: Paladin" } } } end }
		local _, right = G.TooltipLine("item:9999")
		emit({ right = right, up = G.IsUpgrade("item:9999") })
	"#);
	assert_eq!(out[0], json!({ "right": "not for your class", "up": false }));
}

#[test]
fn issue_2865_with_no_upgrade_or_no_flbis_the_reward_pick_is_the_best_sell_price_usable_or_not() {
	let out = run_with(
		r#"
		g.defineItem("item:9201", { equipLoc = "INVTYPE_CHEST", classID = 4, subclassID = 1, minLevel = 15, sellPrice = 700 })
		g.defineItem("item:9202", { equipLoc = "INVTYPE_LEGS", classID = 4, subclassID = 2, minLevel = 15, sellPrice = 2000 })
		-- Without ForeverLevelingBiS: picks the leather pants that sell for 13s more, even for a Mage.
		local noFlb = G.QuestPick(5002)
		-- With ForeverLevelingBiS installed, when neither choice is an upgrade: still picks the higher sell price.
		installFLB({ [9201] = 30, [9202] = 40 }, { [9201] = -20, [9202] = -10 }, { "frost", "held", "MAGE" })
		local withFlb = G.QuestPick(5002)
		emit({
			noFlb = { pick = noFlb and noFlb.pick, id = noFlb and noFlb.entry.id, upgrade = noFlb and noFlb.upgrade, value = noFlb and noFlb.value },
			withFlb = { pick = withFlb and withFlb.pick, id = withFlb and withFlb.entry.id, upgrade = withFlb and withFlb.upgrade, value = withFlb and withFlb.value },
		})
	"#,
		Opts { class: "MAGE", class_id: 8, level: 25 },
	);
	assert_eq!(out[0]["noFlb"], json!({ "pick": 2, "id": 9202, "upgrade": false, "value": true }));
	assert_eq!(out[0]["withFlb"], json!({ "pick": 2, "id": 9202, "upgrade": false, "value": true }));
}

#[test]
fn reward_item_tooltips_best_pick_with_flbis_upgrade_and_nothing_without_flbis_or_when_off() {
	let out = run(r#"
		g.equip(1, "item:9001")
		-- Without ForeverLevelingBiS: no tooltip lines.
		local noFlb = #G.TooltipLines("item:9101")
		-- With ForeverLevelingBiS v2: 9101 is the best upgrade pick.
		installFLB({ [9001] = 80, [9101] = 110, [9102] = 50, [9103] = 105 }, nil, { "arms", "twohand", "WARRIOR" })
		local best = G.TooltipLines("item:9101")
		local other = G.TooltipLines("item:9103")
		Polestar.Set("gear.pickTooltip", false)
		local pickOff = G.TooltipLines("item:9101")
		emit({ noFlb = noFlb, best = { best[1][1], best[2][1], best[2][2], best[3][1] }, other = { other[2][1], other[2][2] }, pickOffLen = #pickOff })
	"#);
	assert_eq!(out[0]["noFlb"], 0);
	assert_eq!(out[0]["best"], json!(["Polestar", "Best pick", "Alliance Choice", "Scored by Forever Leveling BiS (Arms)"]));
	assert_eq!(out[0]["other"], json!(["Reward pick", "Militia Helm"]));
	assert_eq!(out[0]["pickOffLen"], 2, "upgrade line and Scored by line stay; Best pick line is off");
}

#[test]
fn lazy_login_loads_no_item_data_until_first_use() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_gear.lua"],
		before: r#"w = stub.world; g = stub.gear
w.class, w.className, w.classID, w.level = "WARRIOR", "Warrior", 1, 30
w.race, w.raceName, w.raceID, w.faction = "Troll", "Troll", 8, "Horde""#
			.into(),
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Gear/Gear.xml"])],
		login: true,
		script: r#"emit({ loaded = Polestar.ItemDB.IsLoaded() })"#.into(),
		..Default::default()
	});
	assert_eq!(out[0]["loaded"], false, "login loads no ItemDB");
}

#[test]
fn route_upgrades_empty_without_flbis_and_lists_upcoming_flbis_upgrades_when_installed_5076() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua", "stub_gear.lua"],
		before: r#"w = stub.world; g = stub.gear
w.class, w.className, w.classID, w.level = "WARRIOR", "Warrior", 1, 22
w.race, w.raceName, w.raceID, w.faction = "Troll", "Troll", 8, "Horde""#
			.into(),
		addons: vec![Addon::name("Polestar")],
		login: true,
		script: format!(
			r#"
			G = Polestar.Gear
			Polestar.ItemDB.Register({{ schema = 1, build = "test" }}, {ITEMS})
			Polestar.ItemDB.RegisterLeveling({{ source = "test" }}, {LEVELING})
			{FLB_HELPER}
			w.addMap(1429, {{ name = "Elwynn Forest", c = 0, left = 1500, right = -1500, top = 500, bottom = -1500 }})
			w.moveTo(1429, 48, 42)
			Polestar.RegisterPack({{ addon = "Polestar_Test", id = "test", format = 1, title = "Test", author = "Test", version = "1", license = "MIT" }})
			Polestar.RegisterGuide({{ id = "test/up", pack = "test", title = "Upgrades", minLevel = 1, maxLevel = 30, steps = {{
				{{ goals = {{ {{ t = "turnin", quest = 5001, title = "Alliance Choice", npc = 197, npcName = "Marshal McBride", map = 1429, x = 48.9, y = 41.6 }} }} }},
			}} }})
			Polestar.Engine.SetGuide("test/up")
			g.equip(1, "item:9001")
			G.Invalidate("equipment")
			local without = G.RouteUpgrades()
			installFLB({{ [9001] = 80, [9101] = 110, [9102] = 50, [9103] = 105 }}, nil, {{ "arms", "twohand", "WARRIOR" }})
			local with = G.RouteUpgrades()
			g.equip(1, "item:9101")
			G.Invalidate("equipment")
			local after = G.RouteUpgrades()
			emit({{ without = #without, withCount = #with, withItem = with[1] and with[1].item or false, after = #after }})
		"#
		),
		..Default::default()
	});
	assert_eq!(out[0], json!({ "without": 0, "withCount": 1, "withItem": 9101, "after": 0 }));
}
