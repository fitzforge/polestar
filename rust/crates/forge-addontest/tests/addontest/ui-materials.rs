//! A profession guide's materials on screen beyond its get steps (Core/Materials.lua and Engine.MaterialRows for the
//! counts and ways): the shopping list beside the Auction House with the guide's materials to buy and a search for
//! each, its heading in the client's language, and an item's "Used in guides:" tooltip counts, end to end on the
//! real addon in the stub world: a level 8 Human Warrior with Tailoring 1 and no Skinning, on a Tailoring guide of
//! two ranges. Nothing asks for a guide-wide way: no card, no Materials window (0.4.4).

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const WORLD: &str = r#"
local w = stub.world
w.addMap(1453, { name = "Stormwind City", c = 0, left = 1000, right = 0, top = 0, bottom = -1000 })
w.level = 8
w.zone, w.subzone = "Stormwind City", ""
w.moveTo(1453, 60, 70)
w.learnSkill(197, "Tailoring", 1, 75)
"#;

// Tailoring 1-75 buys Linen Cloth and Light Leather or gathers them (the cloth from mobs of level 5-15, the leather
// with Skinning 1); 75-150 buys or gathers Wool Cloth (mobs of level 15-30).
const GUIDE: &str = r#"
local auctioneer = { { npc = 8719, npcName = "Auctioneer Fitch", map = 1453, x = 61.2, y = 70.6, faction = "A" } }
Polestar.RegisterGuide({
	id = "test/tailoring", pack = "test", title = "Tailoring 1-150", category = "Professions", minLevel = 1, maxLevel = 60,
	sections = { { skill = "Tailoring", skillLine = 197, from = 1, to = 75 }, { skill = "Tailoring", skillLine = 197, from = 75, to = 150 } },
	steps = {
		{ title = "Auction House", section = 1, goals = {
			{ t = "auction", item = 2589, itemName = "Linen Cloth", count = 40, candidates = auctioneer },
			{ t = "auction", item = 2318, itemName = "Light Leather", count = 10, candidates = auctioneer },
		} },
		{ title = "Linen Cloth", section = 1, goals = { { t = "collect", item = 2589, itemName = "Linen Cloth", count = 40, gather = { min = 5, max = 15 } } } },
		{ title = "Light Leather", section = 1, goals = { { t = "collect", item = 2318, itemName = "Light Leather", count = 10, map = 1429, x = 40, y = 60,
			gather = { skill = "Skinning", skillLine = 393, rank = 1 } } } },
		{ title = "Linen Cloak", section = 1, goals = { { t = "craft", spell = 2387, spellName = "Linen Cloak", item = 2570, itemName = "Linen Cloak",
			skillLine = 197, untilSkill = 75, yellow = 50, grey = 75, reagents = { { item = 2589, itemName = "Linen Cloth", count = 2 } } } } },
		{ title = "Auction House", section = 2, goals = { { t = "auction", item = 2592, itemName = "Wool Cloth", count = 50, candidates = auctioneer } } },
		{ title = "Wool Cloth", section = 2, goals = { { t = "collect", item = 2592, itemName = "Wool Cloth", count = 50, gather = { min = 15, max = 30 } } } },
	},
})
"#;

const HELPERS: &str = r#"
local w, E, M = stub.world, Polestar.Engine, Polestar.Materials
local ID = "test/tailoring"
local function plain(s) return ((s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
r = {}
"#;

fn run(script: &str) -> Value {
	run_in(WORLD, GUIDE, script)
}

fn run_in(world: &str, guide: &str, script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: world.into(),
		addons: vec![Addon::name("Polestar")],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1, guide = "test/tailoring" }"#.into())],
		script: [TEST_PACK, TEST_SOURCE, guide, "stub.login()", "stub.advance(1)", HELPERS, script, "emit(r)"].join("\n"),
		..Default::default()
	})
	.remove(0)
}

// The game's Auction House window (Blizzard_AuctionHouseUI) and its buy view, opened.
const AUCTION_HOUSE: &str = r#"
		AuctionHouseFrame = CreateFrame("Frame", "AuctionHouseFrame", UIParent)
		AuctionHouseFrame:SetSize(800, 600)
		function AuctionHouseFrame:SelectBrowseResult(result) selected[#selected + 1] = result.itemKey.itemID end
		function AuctionHouseFrame:TriggerEvent() end
		C_AuctionHouse = { MakeItemKey = function(id) return { itemID = id } end, GetItemKeyInfo = function() return { isCommodity = true } end }
		AuctionHouseFrame:Show()
		stub.fire("AUCTION_HOUSE_SHOW"); stub.advance(0.5)
"#;

#[test]
fn at_the_auction_house_the_list_opens_beside_it_with_the_guides_materials_to_buy_and_a_search_for_each() {
	let out = run(&[
		"local selected = {}",
		AUCTION_HOUSE,
		r#"
		local F = PolestarAuctionBuys
		local _, to = F:GetPoint(1)
		r.docked = { F:IsShown(), to == AuctionHouseFrame }
		r.head = F.MatHead:GetText()
		r.rows = {}
		for _, row in ipairs(F.mrows) do
			if row:IsShown() then r.rows[#r.rows + 1] = { plain(row.Title:GetText()), plain(row.Why:GetText()), row.Search:IsShown() } end
		end
		F.mrows[2].Search:Click(); stub.advance(0.5)
		r.selected = selected
		AuctionHouseFrame:Hide()
		stub.fire("AUCTION_HOUSE_CLOSED"); stub.advance(0.5)
		r.closed = F:IsShown()
		"#,
	]
	.concat());
	assert_eq!(out["docked"], json!([true, true]), "beside the game's window");
	assert_eq!(out["head"], "MATERIALS FOR TAILORING 1-150");
	assert_eq!(out["rows"], json!([["10 Light Leather", "Tailoring 1-75", true], ["50 Wool Cloth", "Tailoring 75-150", true]]));
	assert_eq!(out["selected"], json!([2592]), "Search opens the game's own buy view of the item");
	assert_eq!(out["closed"], json!(false), "it goes with the Auction House");
}

// A guide's title may be in the client's language: the list's heading stays in capitals (Polestar.Upper), where
// Lua's upper() leaves accented letters small ("PREMIÈRE", not "PREMIèRE").
#[test]
fn the_shopping_list_heading_keeps_its_capitals_in_the_clients_language() {
	let world = WORLD.replace(r#"w.learnSkill(197, "Tailoring", 1, 75)"#, r#"w.learnSkill(197, "Портняжное дело", 1, 75)"#);
	let guide = GUIDE.replace(r#"title = "Tailoring 1-150""#, r#"title = "Couture, première étape 1-150""#);
	let out = run_in(&world, &guide, &["local selected = {}", AUCTION_HOUSE, "r.auction = PolestarAuctionBuys.MatHead:GetText()"].concat());
	assert_eq!(out["auction"], "MATERIALS FOR COUTURE, PREMIÈRE ÉTAPE 1-150");
}

// An item's tooltip under "Used in guides:" (QoL/Keep.lua) gives what the character holds of what each range ahead
// needs, the numbers Engine.MaterialRows has for the same item: Linen Cloth is needed in both ranges, the 50 in the
// bags go to the first range's 40 first, so nothing is left to get there and 10 are held of 20 in the second. Wool
// Cloth, none held, reads 0 / 50; an item the profession guides don't track gets no counts.
#[test]
fn a_materials_tooltip_counts_what_the_material_rows_count() {
	let guide = GUIDE.replace(
		r#"{ title = "Auction House", section = 2, goals = { { t = "auction", item = 2592"#,
		r#"{ title = "Linen Cloth", section = 2, goals = { { t = "auction", item = 2589, itemName = "Linen Cloth", count = 20, candidates = auctioneer },
			{ t = "collect", item = 2589, itemName = "Linen Cloth", count = 20, gather = { min = 5, max = 15 } } } },
		{ title = "Auction House", section = 2, goals = { { t = "auction", item = 2592"#,
	);
	let out = run_in(
		WORLD,
		&guide,
		r#"
		local QoL = Polestar.QoL
		w.addItem(2589, 50); stub.advance(1)
		-- The Linen Cloth rows, in range order: held, need, still to get.
		r.rows = {}
		for _, sec in ipairs(E.MaterialRows()) do
			for _, row in ipairs(sec.items) do
				if row.item == 2589 then r.rows[#r.rows + 1] = { row.held, row.need, row.toGet } end
			end
		end
		r.counts = QoL.MaterialCounts(2589)
		local block = QoL.KeptLines(2589)
		r.lines = {}
		for i, l in ipairs(block.lines) do r.lines[i] = l[1] end
		r.wool = QoL.MaterialCounts(2592)
		r.untracked = QoL.MaterialCounts(4306) or false
		"#,
	);
	assert_eq!(out["counts"], json!([[40, 40, "Tailoring 1-75"], [10, 20, "Tailoring 75-150"]]));
	assert_eq!(out["lines"][1], "  40 / 40 for Tailoring 1-75");
	assert_eq!(out["lines"][2], "  10 / 20 for Tailoring 75-150");
	assert!(out["lines"][0].as_str().unwrap().starts_with("1-60 Tailoring 1-150"), "{}", out["lines"]);
	// The rows: nothing left to get in the first range (40 of 40 held), 10 still to get and 10 held of 20 in the second.
	assert_eq!(out["rows"], json!([[40, 40, 0], [10, 20, 10]]));
	assert_eq!(out["wool"], json!([[0, 50, "Tailoring 75-150"]]));
	assert_eq!(out["untracked"], json!(false));
}

// #4274: the shopping list opens away from the Auction House too: the guide window's menu has "Shopping list (N)"
// while a profession guide with materials runs (N its materials still to buy), and the craft step's shopping list
// line a button; both open the same window with the guide's materials. A guide with no materials has no entry.
#[test]
fn the_shopping_list_opens_from_the_guide_menu_and_the_craft_steps_shopping_line_4274() {
	let out = run_in(
		WORLD,
		GUIDE,
		r#"
		local AU, GF, F = Polestar.UI.AuctionBuys, Polestar.UI.GuideFrame
		local function shown()
			F = PolestarAuctionBuys
			local rows = {}
			for _, row in ipairs(F and F.mrows or {}) do if row:IsShown() then rows[#rows + 1] = plain(row.Title:GetText()) end end
			return { F ~= nil and F:IsShown(), rows }
		end
		local item = AU.ShoppingMenuItem()
		r.menu = item and item.text or false
		item.onClick(); stub.advance(0.5)
		r.fromMenu = shown()
		F:Hide()
		E.Goto(4); stub.advance(0.5)
		GF.Render(); GF.Layout()
		local shopping = GF.RegionFrame("shopping")
		r.button = shopping and shopping:IsShown() and shopping.Head.Open:IsShown() or false
		if shopping then shopping.Head.Open:Click(); stub.advance(0.5) end
		r.fromStep = shown()
		Polestar.RegisterGuide({ id = "test/plain", pack = "test", title = "Plain", minLevel = 1, maxLevel = 10,
			steps = { { goals = { { t = "accept", quest = 783, title = "A Threat Within" } } } } })
		E.SetGuide("test/plain"); stub.advance(1)
		r.plain = AU.ShoppingMenuItem() or false
		"#,
	);
	assert_eq!(out["menu"], "Shopping list (2)", "Light Leather in 1-75 and Wool Cloth in 75-150: the Linen Cloth is gathered");
	let want = json!([true, ["10 Light Leather", "50 Wool Cloth"]]);
	assert_eq!(out["fromMenu"], want);
	assert_eq!(out["button"], true, "the craft step's shopping list line has the button");
	assert_eq!(out["fromStep"], want);
	assert_eq!(out["plain"], json!(false), "no entry for a guide without materials");
}

// #4274 (Main's review): under the materials, what they come to from the prices Polestar has seen (the searches made
// through the list): all priced, "about" their sum; some not yet, the sum for how many of them; none, no line.
#[test]
fn the_shopping_list_totals_the_materials_it_has_prices_for_4274() {
	let out = run(r#"
		local AU = Polestar.UI.AuctionBuys
		AU.Show(); stub.advance(0.5)
		local F = PolestarAuctionBuys
		local function line() return F.MatTotal:IsShown() and plain(F.MatTotal:GetText()) or false end
		r.none = line()
		M.NoteSearch(2318, { { price = 100, quantity = 20 } }); AU.Layout()
		r.some = line()
		M.NoteSearch(2592, { { price = 50, quantity = 60 } }); AU.Layout()
		r.all = line()
		"#);
	assert_eq!(out["none"], json!(false), "no price seen: no line");
	let some = out["some"].as_str().unwrap();
	assert!(some.starts_with("Materials: about ") && some.ends_with(" for 1 of 2 (others not priced yet)"), "{some}");
	let all = out["all"].as_str().unwrap();
	assert!(all.starts_with("Materials: about ") && !all.contains(" of "), "{all}");
}

// #3650: a get step warns when the free standard bag slots cannot hold the stacks it still gathers or buys.
#[test]
fn get_step_warns_when_bags_cannot_hold_materials_3650() {
	let out = run(r#"
		local GF = Polestar.UI.GuideFrame
		local free = 1
		C_Container = C_Container or {}
		C_Container.GetContainerNumFreeSlots = function(bag) return bag == 0 and free or 0, 0 end
		-- Step 2 gathers 40 Linen Cloth (2 stacks of 20 = 2 slots needed).
		E.Goto(2); stub.advance(0.5)
		local function warn()
			GF.Render(); GF.Layout()
			local f = GF.RegionFrame("get")
			local bw = f and rawget(f, "BagWarn")
			return bw and bw:IsShown() and plain(bw.Text:GetText()) or false
		end
		r.short = warn()
		free = 0
		r.full = warn()
		free = 2
		r.enough = warn()
		"#);
	assert_eq!(out["short"], json!("Needs 2 bag slots (1 free)"));
	assert_eq!(out["full"], json!("Needs 2 bag slots (bags are full)"));
	assert_eq!(out["enough"], json!(false));
}

#[test]
fn freeing_unrelated_bag_slot_clears_get_step_warning_automatically_3650() {
	let out = run(r#"
		local GF = Polestar.UI.GuideFrame
		local free = 1
		C_Container = C_Container or {}
		C_Container.GetContainerNumFreeSlots = function(bag) return bag == 0 and free or 0, 0 end
		-- Step 2 gathers 40 Linen Cloth (2 stacks of 20 = 2 slots needed).
		E.Goto(2); stub.advance(0.5)
		local function shownWarn()
			local f = GF.RegionFrame("get")
			local bw = f and rawget(f, "BagWarn")
			return bw and bw:IsShown() and plain(bw.Text:GetText()) or false
		end
		r.initial = shownWarn()
		-- Free an unrelated bag slot without touching Linen Cloth: BAG_UPDATE_DELAYED must clear the warning.
		free = 2
		stub.fire("BAG_UPDATE_DELAYED"); stub.advance(0.5)
		r.afterFree = shownWarn()
		-- Fill bags back up with unrelated items: BAG_UPDATE_DELAYED must show the full warning again.
		free = 0
		stub.fire("BAG_UPDATE_DELAYED"); stub.advance(0.5)
		r.afterFull = shownWarn()
		"#);
	assert_eq!(out["initial"], json!("Needs 2 bag slots (1 free)"));
	assert_eq!(out["afterFree"], json!(false), "freeing an unrelated bag slot clears the warning without manual GF.Render()");
	assert_eq!(out["afterFull"], json!("Needs 2 bag slots (bags are full)"), "filling unrelated bag slots refreshes the warning automatically");
}

// #3649: the guide menu's details card shows a Materials row for a profession guide (what you still need), before the
// guide is loaded, updating as prices, bags or skill rank change, and listing the items on hover.
#[test]
fn picker_details_shows_materials_row_for_unloaded_profession_guide_3649() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![Addon::name("Polestar")],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1 }"#.into())],
		script: [
			TEST_PACK,
			TEST_SOURCE,
			GUIDE,
			"stub.login()",
			"stub.advance(1)",
			HELPERS,
			r#"
			local P = Polestar.UI.Picker
			local function matFact()
				local d = P.detail
				if not (d and d.facts) then return false, false end
				for i, f in ipairs(d.facts) do
					if f[1] == "Materials" then
						local row = P.details.Facts[i]
						return plain(f[2]), row and row.Hit and row.Hit.psTipLines or false
					end
				end
				return false, false
			end
			Polestar.UI.ShowPicker()
			P.SetCategory("Professions")
			P.Select(ID)
			P.Render()
			r.loaded = E.GetGuide() and E.GetGuide().id or false
			r.initial, r.tip = matFact()
			M.NoteSearch(2318, { { price = 100, quantity = 20 } })
			r.onePriced = matFact()
			M.NoteSearch(2592, { { price = 50, quantity = 60 } })
			r.allPriced = matFact()
			-- Pass section 1 (Tailoring 75) and put all remaining Wool Cloth in the bags: all in hand.
			w.learnSkill(197, "Tailoring", 75, 150)
			P.Render()
			r.passedSec1 = matFact()
			w.addItem(2592, 50)
			P.Render()
			r.allInHand = matFact()
			"#,
			"emit(r)",
		]
		.join("\n"),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["loaded"], json!(false), "guide is not loaded yet");
	assert_eq!(out["initial"], "2 to buy, 1 to gather");
	assert_eq!(out["tip"], json!(["40 Linen Cloth", "10 Light Leather", "50 Wool Cloth"]));
	let one = out["onePriced"].as_str().unwrap();
	assert!(one.starts_with("2 to buy, 1 to gather") && one.contains("about ") && one.ends_with("(1 of 2 priced)"), "{one}");
	let all = out["allPriced"].as_str().unwrap();
	assert!(all.starts_with("2 to buy, 1 to gather") && all.contains("about ") && !all.contains(" of "), "{all}");
	let sec1 = out["passedSec1"].as_str().unwrap();
	assert!(sec1.starts_with("1 to buy") && sec1.contains("about "), "only Wool Cloth left after passing 1-75: {sec1}");
	assert_eq!(out["allInHand"], "All in hand");
}
