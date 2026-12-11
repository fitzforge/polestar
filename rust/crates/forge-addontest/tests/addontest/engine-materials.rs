//! Materials gathered or bought (docs/GUIDE_FORMAT.md, "Materials"; addon/Polestar/Core/Materials.lua and the
//! Engine's Own.materialApplies): an item a profession guide both gathers (`collect … gather`) and buys (`auction`)
//! takes one way at a time, and only that way's goals apply. With no pick, nothing is asked: the character gathers
//! what it can at its level and with its professions and buys the rest; a pick (the get step's ways) takes the
//! route back to the Auction House step or on to the gather steps, and clearing it brings the automatic way back; a
//! Self-Found character gathers everything. The bags, the bank (a snapshot away from it), the mail and the
//! purchases on their way count, and the arrow fetches what waits in the mail or the bank; other characters' counts
//! show, and count only when switched on. Prices are for the count still to buy, from the player's own searches,
//! else Auctionator's.
//! Real Core manifest, stub world (a level 10 Human Warrior).

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

const CORE: &[&str] = &["Core/Core.xml"];
const WITH_ALTS: &[&str] = &["Core/Core.xml", "Theme/Theme.xml", "Alts/Alts.xml"];
const WITH_UI: &[&str] = &["Core/Core.xml", "Theme/Theme.xml", "UI/UI.xml"];

// Tailoring 1-75: the Auction House step buys what the gather steps after it gather.
const GUIDE: &str = r#"
local auctioneer = { { npc = 8719, npcName = "Auctioneer Fitch", map = 1453, x = 61.2, y = 70.6, faction = "A" } }
Polestar.RegisterGuide({
	id = "test/tailoring", pack = "test", title = "Tailoring 1-75", category = "Professions", minLevel = 1, maxLevel = 60,
	sections = { { skill = "Tailoring", skillLine = 197, from = 1, to = 75 } },
	steps = {
		{ title = "Learn Tailoring", section = 1, goals = { { t = "train", skill = "Tailoring", skillLine = 197, rank = 1, rankMax = 75 } } },
		{ title = "Auction House", section = 1, goals = {
			{ t = "auction", item = 2589, itemName = "Linen Cloth", count = 40, candidates = auctioneer },
			{ t = "auction", item = 2318, itemName = "Light Leather", count = 10, candidates = auctioneer },
		} },
		{ title = "Linen Cloth", section = 1, goals = { { t = "collect", item = 2589, itemName = "Linen Cloth", count = 40, gather = { min = 5, max = 15 } } } },
		{ title = "Light Leather", section = 1, goals = { { t = "collect", item = 2318, itemName = "Light Leather", count = 10, map = 1429, x = 40, y = 60,
			gather = { skill = "Skinning", skillLine = 393, rank = 1 } } } },
		{ title = "Linen Cloak", section = 1, goals = { { t = "craft", spell = 2387, spellName = "Linen Cloak", item = 2570, itemName = "Linen Cloak",
			skillLine = 197, untilSkill = 75, yellow = 50, grey = 75, reagents = { { item = 2589, itemName = "Linen Cloth", count = 2 } } } } },
	},
})
"#;

fn run(files: &[&str], saved: &str, script: &str) -> Value {
	let mut stubs = vec!["stub_world.lua"];
	if files.contains(&"UI/UI.xml") {
		stubs.push("stub_ui.lua");
	}
	emitted(&RunAddon {
		stubs,
		before: "stub.world.level = 10\n".into(),
		addons: vec![Addon::files("Polestar", files)],
		saved: if saved.is_empty() { Vec::new() } else { vec![("Polestar".into(), saved.into())] },
		script: format!(
			r#"{TEST_PACK}
{TEST_SOURCE}
{GUIDE}
E, M, w, ID = Polestar.Engine, Polestar.Materials, stub.world, "test/tailoring"
function flush() stub.advance(1.1) end
-- The live step and its goals for this character: "text cur/max".
function open()
	local at = E.GetLiveStep()
	local v = at and E.GetStepView(at)
	local out = {{}}
	for _, g in ipairs(v and v.goals or {{}}) do
		if g.status ~= "na" then out[#out + 1] = g.text .. (g.progress and (" " .. g.progress.cur .. "/" .. g.progress.max) or "") end
	end
	return {{ at = at or false, open = out }}
end
-- Goal g of step s as the window reads it.
function goal(s, g)
	local gv = E.GetStepView(s).goals[g]
	local m = gv.materials
	return {{ status = gv.status, text = gv.text, detail = gv.detail or false, npc = gv.npcName or false, at = gv.map and {{ gv.map, gv.x, gv.y }} or false,
		bank = m and m.bank or false, mail = m and m.mail or false, toGet = m and m.toGet or false, alts = m and m.alts or false, price = m and m.price or false }}
end
stub.login(); flush()
E.SetGuide(ID); flush()
w.learnSkill(197, "Tailoring", 1, 75); flush()
r = {{}}
{script}
emit(r)"#
		),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn each_material_takes_one_way_and_the_route_follows_a_pick_the_level_and_self_found() {
	let out = run(
		CORE,
		"",
		r#"
		r.auto = open()
		r.leatherWhy = E.GetStepView(4).why or false
		w.learnSkill(393, "Skinning", 1, 75); flush()
		r.skinner = open()
		r.ahWhy = E.GetStepView(2).why or false
		M.SetWay(ID, 2589, "buy"); flush()
		r.picked = open()
		r.pick = M.Pick(ID, 2589) or false
		M.SetWay(ID, 2318, "buy"); flush()
		r.bothBought = open()
		M.SetWay(ID, 2589, nil); M.SetWay(ID, 2318, nil); flush()
		r.cleared = { open(), M.Pick(ID, 2589) or false, Polestar.CharState().materials.guides[ID] or false }
		w.setLevel(2); flush()
		r.low = { open(), E.GetStepView(3).why or false }
		w.setLevel(20); flush()
		r.within = open()
		w.setLevel(21); flush()
		r.past = { open(), E.GetStepView(3).why or false }
		local P = Polestar.Compat.GetPlayerInfo()
		r.noGather = { M.Way({ id = "x/buy", steps = { { goals = { { t = "auction", item = 1 } } } } }, 1, P) }
		r.noBuy = { M.Way({ id = "x/gather", steps = { { goals = { { t = "collect", item = 2, gather = true } } } } }, 2, P) }
		r.bad = { M.SetWay(ID, 2589, "mix"), M.SetWay(ID, "2589", "buy"), M.SetWay(nil, 2589, "buy") }
		C_PlayerInfo = C_PlayerInfo or {}
		C_PlayerInfo.IsSelfFoundActive = function() return true end
		M.SetWay(ID, 2589, "buy"); flush()
		r.selfFound = { open(), E.GetStepView(2).why or false }
		"#,
	);
	// Nothing asked: Linen Cloth drops at the character's level (gathered); Light Leather takes Skinning (bought).
	assert_eq!(out["auto"], json!({ "at": 2, "open": ["Buy Light Leather 0/10"] }));
	assert_eq!(out["leatherWhy"], "Bought at the Auction House: needs Skinning skill 1");
	// Skinning learned: the leather is gathered too, and the Auction House step passes.
	assert_eq!(out["skinner"], json!({ "at": 3, "open": ["Collect Linen Cloth 0/40"] }));
	assert_eq!(out["ahWhy"], "Gathering this yourself");
	// Buy picked on the Linen Cloth step: back to the Auction House step.
	assert_eq!(out["picked"], json!({ "at": 2, "open": ["Buy Linen Cloth 0/40"] }));
	assert_eq!(out["pick"], "buy");
	assert_eq!(out["bothBought"], json!({ "at": 2, "open": ["Buy Linen Cloth 0/40", "Buy Light Leather 0/10"] }));
	// Both picks cleared: the automatic ways, and nothing kept for the guide.
	assert_eq!(out["cleared"], json!([{ "at": 3, "open": ["Collect Linen Cloth 0/40"] }, false, false]));
	// By level: Linen Cloth's humanoids are level 5-15.
	assert_eq!(out["low"], json!([{ "at": 2, "open": ["Buy Linen Cloth 0/40"] }, "Bought at the Auction House: it drops from level 5"]));
	assert_eq!(out["past"], json!([{ "at": 2, "open": ["Buy Linen Cloth 0/40"] }, "Bought at the Auction House: you're past its levels"]));
	assert_eq!(out["within"], json!({ "at": 3, "open": ["Collect Linen Cloth 0/40"] }));
	assert_eq!(out["noGather"], json!(["buy", "noGather"]));
	assert_eq!(out["noBuy"], json!(["gather", "noBuy"]));
	assert_eq!(out["bad"], json!([false, false, false]), "a pick is gather or buy, for an item of a guide");
	// Self-Found: no Auction House, even with Buy picked.
	assert_eq!(out["selfFound"], json!([{ "at": 3, "open": ["Collect Linen Cloth 0/40"] }, "No Auction House for self-found characters"]));
}

#[test]
fn the_bank_the_mail_and_purchases_count_the_arrow_fetches_what_waits_and_other_characters_count_when_asked() {
	let out = run(
		WITH_ALTS,
		r#"PolestarDB = { schema = 1, alts = { chars = {
			["Kaelia-Test Realm"] = { key = "Kaelia-Test Realm", name = "Kaelia", realm = "Test Realm", faction = "Alliance", level = 30, seen = 1, mats = { [2589] = 120 } },
			["Grom-Test Realm"] = { key = "Grom-Test Realm", name = "Grom", realm = "Test Realm", faction = "Horde", level = 30, seen = 1, mats = { [2589] = 50 } },
		} } }"#,
		r#"
		local bank, inbox = {}, {}
		local bags = C_Item.GetItemCount
		C_Item.GetItemCount = function(id, withBank) return bags(id) + (withBank and bank[id] or 0) end
		function GetInboxNumItems() return #inbox, #inbox end
		function GetInboxHeaderInfo(i) return nil, nil, "Auction House", "Auction won", 0, 0, 30, #inbox[i] end
		function GetInboxItem(i, a) local it = inbox[i][a]; if it then return "item", it[1], nil, it[2] end end
		M.Nearest = function(kind)
			if kind == "bank" then return { id = 2455, name = "Olivia Burnside", map = 1453, x = 57.4, y = 72.6 } end
			return { id = 143981, name = "Mailbox", map = 1453, x = 60.1, y = 70.2 }
		end
		M.SetWay(ID, 2589, "buy"); M.SetWay(ID, 2318, "buy"); flush()
		r.alts = goal(2, 1)
		Polestar.Set("professions.altMaterials", true); flush()
		r.counted = goal(2, 1)
		Polestar.Set("professions.altMaterials", false); flush()
		-- 4 Light Leather in the bags and 6 in the bank make the 10.
		w.addItem(2318, 4); bank[2318] = 6
		stub.fire("BANKFRAME_OPENED"); stub.fire("BANKFRAME_CLOSED"); bank[2318] = nil; flush()
		r.bank = goal(2, 2)
		bank[2318] = 6
		stub.fire("BANKFRAME_OPENED"); bank[2318] = nil; w.addItem(2318, 6); stub.fire("PLAYERBANKSLOTS_CHANGED"); stub.fire("BANKFRAME_CLOSED"); flush()
		r.withdrawn = goal(2, 2)
		-- 15 Linen Cloth in the mail, then 25 bought.
		inbox = { { { 2589, 15 } } }; stub.fire("MAIL_INBOX_UPDATE"); flush()
		r.mail = goal(2, 1)
		stub.fire("COMMODITY_PURCHASED", 2589, 25); flush()
		r.bought = goal(2, 1)
		inbox = { { { 2589, 40 } } }; stub.fire("MAIL_INBOX_UPDATE"); flush()
		r.arrived = goal(2, 1)
		inbox = {}; w.addItem(2589, 40); stub.fire("MAIL_INBOX_UPDATE"); flush()
		r.taken = { E.GetLiveStep(), goal(2, 1).status }
		w.removeItem(2589); flush()
		r.latched = { E.GetLiveStep(), goal(2, 1).status }
		r.own = { leather = (M.OwnCounts() or {})[2318] or false, linen = (M.OwnCounts() or {})[2589] or false }
		"#,
	);
	let auctioneer = json!([1453, 61.2, 70.6]);
	let kaelia = json!([{ "name": "Kaelia", "count": 120 }]);
	assert_eq!(
		out["alts"],
		json!({ "status": "active", "text": "Buy Linen Cloth", "detail": "at the Auction House", "npc": "Auctioneer Fitch", "at": auctioneer,
			"bank": 0, "mail": 0, "toGet": 40, "alts": kaelia, "price": false }),
		"another character of this realm and faction holds 120: shown, not counted; the Horde one is left out"
	);
	assert_eq!(out["counted"]["toGet"], 0, "counted once switched on");
	assert_eq!(out["counted"]["text"], "Buy Linen Cloth", "the arrow never sends the player to another character");
	assert_eq!(
		out["bank"],
		json!({ "status": "active", "text": "Take Light Leather", "detail": "from your bank", "npc": "Olivia Burnside", "at": [1453, 57.4, 72.6],
			"bank": 6, "mail": 0, "toGet": 0, "alts": {}, "price": false }),
		"the bank as at the last visit, away from it"
	);
	// Taken from the bank: the bags hold the 10, the goal is done and reads as it is written.
	assert_eq!(out["withdrawn"]["status"], "done");
	assert_eq!(out["withdrawn"]["text"], "Buy 10 Light Leather");
	assert_eq!(out["withdrawn"]["detail"], "at the Auction House");
	assert_eq!(
		out["mail"],
		json!({ "status": "active", "text": "Buy Linen Cloth", "detail": "at the Auction House", "npc": "Auctioneer Fitch", "at": auctioneer,
			"bank": 0, "mail": 15, "toGet": 25, "alts": kaelia, "price": false })
	);
	let mailbox = json!({ "status": "active", "text": "Take Linen Cloth", "detail": "from your mail", "npc": false, "at": [1453, 60.1, 70.2],
		"bank": 0, "mail": 40, "toGet": 0, "alts": kaelia, "price": false });
	assert_eq!(out["bought"], mailbox, "the purchase is on its way by mail: nothing left to buy");
	assert_eq!(out["arrived"], mailbox, "the inbox now lists it");
	// Taken from the mail: the step is done and the route goes on to the crafts (both bought: the gather steps pass).
	assert_eq!(out["taken"], json!([5, "done"]));
	assert_eq!(out["latched"], json!([5, "done"]), "crafting the cloth away never reopens the step");
	assert_eq!(out["own"], json!({ "leather": 10, "linen": false }));
}

#[test]
fn an_item_no_profession_guide_has_counts_its_mail_its_purchases_and_the_bank_the_client_reports() {
	// Materials.Have is the one count of what the character holds: the auction house buys (Quests/AuctionBuys.lua)
	// read it for quest items, which no profession guide tracks.
	let out = run(
		CORE,
		"",
		r#"
		local bank, inbox = {}, {}
		local bags = C_Item.GetItemCount
		C_Item.GetItemCount = function(id, withBank) return bags(id) + (withBank and bank[id] or 0) end
		function GetInboxNumItems() return #inbox, #inbox end
		function GetInboxHeaderInfo(i) return nil, nil, "Auction House", "Auction won", 0, 0, 30, #inbox[i] end
		function GetInboxItem(i, a) local it = inbox[i][a]; if it then return "item", it[1], nil, it[2] end end
		w.addItem(5000, 3)
		stub.fire("BANKFRAME_OPENED"); stub.fire("BANKFRAME_CLOSED"); flush()
		-- The snapshot holds no item 5000: the client's count. A tracked material keeps the snapshot's.
		bank[5000], bank[2318] = 2, 7
		r.bank = { M.Have(5000) }
		r.tracked = { M.Have(2318) }
		inbox = { { { 5000, 4 } } }; stub.fire("MAIL_INBOX_UPDATE")
		stub.fire("COMMODITY_PURCHASED", 5000, 5); flush()
		r.all = { M.Have(5000) }
		"#,
	);
	assert_eq!(out["bank"], json!([5, { "bags": 3, "bank": 2, "mail": 0, "coming": 0, "alts": {}, "altsCounted": false }]));
	assert_eq!(out["tracked"], json!([0, { "bags": 0, "bank": 0, "mail": 0, "coming": 0, "alts": {}, "altsCounted": false }]), "the bank held none at the visit");
	assert_eq!(out["all"], json!([14, { "bags": 3, "bank": 2, "mail": 4, "coming": 5, "alts": {}, "altsCounted": false }]), "4 in the mail, 5 bought on their way");
}

#[test]
fn live_material_totals_use_one_bag_read_per_item_and_pick_up_the_next_inventory_change() {
	let out = run(
		CORE,
		"",
		r#"
		local bag, bank = 3, 7
		local reads, inclusive = 0, 0
		local count = C_Item.GetItemCount
		C_Item.GetItemCount = function(id, withBank)
			if id ~= 2589 then return count(id, withBank) end
			if withBank then inclusive = inclusive + 1; return bank + bag end
			reads = reads + 1; return bag
		end
		local total, parts = M.Have(2589)
		r.guide = { total, parts.bags, parts.bank, reads, inclusive }
		bag, reads, inclusive = 0, 0, 0
		r.character = { M.OwnCounts()[2589], reads, inclusive }
		"#,
	);
	assert_eq!(out["guide"], json!([10, 3, 7, 1, 1]));
	assert_eq!(out["character"], json!([7, 1, 1]), "the next read keeps bank-only materials, not the previous bag count");
}

#[test]
fn the_materials_counted_are_every_profession_guide_s_and_the_tabs_items_without_indexing_the_guides_nobody_runs() {
	// Materials.Tracked reads the items alone of a guide whose ways nobody asks (any character holds every
	// profession guide); the per-goal index comes with Materials.Way. Tabs, a replacement and a release follow.
	let out = run(
		CORE,
		"",
		r#"
		local G, P = Polestar.Guides, Polestar.Compat.GetPlayerInfo()
		local AUC = { { npc = 8719, npcName = "Auctioneer Fitch", map = 1453, x = 61.2, y = 70.6, faction = "A" } }
		local function full() collectgarbage("collect"); collectgarbage("collect"); return collectgarbage("count") end
		local function has(item) return M.Tracked()[item] == true end
		local function tabEvent() Polestar.Fire("TABS_CHANGED", E.GetTabs()) end -- as after the next step change
		-- A profession guide no tab shows: 300 steps buying and gathering four items.
		local steps = {}
		for i = 1, 300 do
			local item = 3001 + i % 4
			steps[i] = { title = "Mats " .. i, goals = {
				{ t = "auction", item = item, itemName = "Ore", count = 5, candidates = AUC },
				{ t = "collect", item = item, itemName = "Ore", count = 5, gather = true },
			} }
		end
		Polestar.RegisterGuide({ id = "test/mining", pack = "test", title = "Mining", category = "Professions", minLevel = 1, maxLevel = 60, steps = steps })
		Polestar.RegisterGuide({ id = "test/level", pack = "test", title = "Level", faction = "Alliance", minLevel = 1, maxLevel = 20, stepCount = 1,
			stepsSrc = 'return { { title = "Hide", goals = { { t = "collect", item = 4001, itemName = "Light Hide", count = 2, gather = true } } } }' })
		flush(); tabEvent()
		local before = full()
		r.items = { has(3001), has(3002), has(3003), has(3004), has(2589), has(4001) }
		r.setKiB = full() - before
		-- Counted as any tracked material: the bags, and the bank as at the last visit.
		local bank = {}
		local bags = C_Item.GetItemCount
		C_Item.GetItemCount = function(id, withBank) return bags(id) + (withBank and bank[id] or 0) end
		w.addItem(3001, 7); bank[3002] = 5
		stub.fire("BANKFRAME_OPENED"); stub.fire("BANKFRAME_CLOSED"); bank[3002] = nil; flush()
		local own = M.OwnCounts() or {}
		r.counts = { own[3001] or false, own[3002] or false, (M.Have(3002)) }
		-- A leveling guide counts while a tab shows it; closed, its steps go and so do its items.
		local tab = E.OpenTab("test/level", true); flush()
		r.opened = { has(4001), rawget(G.Get("test/level"), "steps") ~= nil }
		E.CloseTab(tab); flush()
		r.closed = { has(4001), rawget(G.Get("test/level"), "steps") ~= nil }
		-- Asking a way indexes the guide's goals; the items stay the same.
		r.way = { M.Way(G.Get("test/mining"), 3001, P) }
		tabEvent()
		r.indexed = { has(3001), has(3004) }
		-- Steps put in place of the guide's: their items, not the old ones.
		r.replaced = { E.ReplaceSteps("test/mining", { { title = "Iron", goals = { { t = "auction", item = 5001, itemName = "Iron Ore", count = 3, candidates = AUC } } } }) }
		tabEvent()
		r.after = { has(5001), has(3001), (M.Way(G.Get("test/mining"), 5001, P)) }
		"#,
	);
	assert_eq!(out["items"], json!([true, true, true, true, true, false]), "every profession guide's, the tab's; a leveling guide no tab shows: none");
	let set = out["setKiB"].as_f64().unwrap();
	assert!(set < 4.0, "the items alone of 600 material goals: {set} KiB");
	assert_eq!(out["counts"], json!([7, 5, 5]), "the bank snapshot holds the guide's item");
	assert_eq!(out["opened"], json!([true, true]));
	assert_eq!(out["closed"], json!([false, false]), "a released guide's items are no longer counted");
	assert_eq!(out["way"], json!(["gather", "can"]));
	assert_eq!(out["indexed"], json!([true, true]));
	assert_eq!(out["replaced"], json!([true]));
	assert_eq!(out["after"], json!([true, false, "buy"]));
}

#[test]
fn prices_are_for_the_count_cheapest_first_auctionator_fills_in_and_counts_shrink_with_the_skill() {
	let out = run(
		WITH_UI,
		"",
		r#"
		M.SetWay(ID, 2589, "buy"); M.SetWay(ID, 2318, "buy"); flush()
		M.NoteSearch(2318, { { price = 150, quantity = 100 }, { price = 100, quantity = 3 } })
		r.leather = { M.Price(2318, 10) }
		r.few = { M.Price(2318, 200) }
		Auctionator = { API = { v1 = {
			GetAuctionPriceByItemID = function(caller, id) if caller == "Polestar" and id == 2589 then return 25 end end,
			GetAuctionAgeByItemID = function() return 2 end,
		} } }
		r.linen = { M.Price(2589, 40) }
		E.RequestUpdate(); flush()
		r.view = { goal(2, 1).price, goal(2, 2).price }
		r.line = Polestar.UI.MaterialsLine({ t = "auction", materials = { bank = 40, mail = 0, alts = {}, toGet = 47, price = 8700, age = 4 * 86400, listed = 30 } })
		r.gather = Polestar.UI.MaterialsLine({ t = "collect", materials = { bank = 0, mail = 5, alts = { { name = "Kaelia", count = 120 } }, toGet = 0 } }) or false
		w.skillUp(197, 10); flush()
		r.shrunk = open()
		"#,
	);
	assert_eq!(out["leather"], json!([1350, { "each": 100, "age": 0, "source": "search" }]), "3 at 1s, then 7 at 1s 50c");
	assert_eq!(out["few"], json!([15300, { "each": 100, "age": 0, "source": "search", "short": 97 }]), "only 103 listed");
	assert_eq!(out["linen"], json!([1000, { "each": 25, "age": 172800, "source": "auctionator" }]));
	assert_eq!(out["view"], json!([1000, 1350]), "each goal priced for what it still has to buy");
	assert_eq!(out["line"], "40 in your bank  \u{b7}  47 to buy  \u{b7}  \u{2248} 87s (only 30 listed) (old price)");
	assert_eq!(out["gather"], "5 in your mail  \u{b7}  Kaelia has 120");
	// Skill 10: the 9 Linen Cloaks made from 1 took 18 cloth.
	assert_eq!(out["shrunk"], json!({ "at": 2, "open": ["Buy Linen Cloth 0/22", "Buy Light Leather 0/10"] }));
}

#[test]
fn the_rows_split_what_the_character_holds_over_the_ranges_ahead_and_the_buy_rows_list_what_is_bought() {
	let out = run(
		CORE,
		"",
		r#"
		-- One row a material a range: its need, what the bags hold toward it, its way and why.
		local function rows()
			local out = {}
			for _, sec in ipairs(E.MaterialRows()) do
				local items = {}
				for _, x in ipairs(sec.items) do
					items[#items + 1] = { x.item, x.need, x.held, x.toGet, x.way, x.reason, x.buy or false }
				end
				out[#out + 1] = { sec.title, sec.rank, items }
			end
			return out
		end
		w.addItem(2589, 25); flush()
		r.auto = rows()
		r.buy = M.BuyRows()
		-- Two ranges buying Linen Cloth: the 40 in the bags go to the first range's 30 first.
		Polestar.RegisterGuide({ id = "test/two", pack = "test", title = "Two ranges", category = "Professions", minLevel = 1, maxLevel = 60,
			sections = { { skill = "Tailoring", skillLine = 197, from = 1, to = 50 }, { skill = "Tailoring", skillLine = 197, from = 50, to = 75 } },
			steps = {
				{ title = "Auction House", section = 1, goals = { { t = "auction", item = 2589, itemName = "Linen Cloth", count = 30 } } },
				{ title = "Linen Cloth", section = 1, goals = { { t = "collect", item = 2589, itemName = "Linen Cloth", count = 30, gather = { min = 5, max = 15 } } } },
				{ title = "Auction House", section = 2, goals = { { t = "auction", item = 2589, itemName = "Linen Cloth", count = 20 } } },
				{ title = "Linen Cloth", section = 2, goals = { { t = "collect", item = 2589, itemName = "Linen Cloth", count = 20, gather = { min = 5, max = 15 } } } },
			} })
		E.SetGuide("test/two"); flush()
		w.addItem(2589, 15); flush()
		r.split = rows()
		"#,
	);
	assert_eq!(
		out["auto"],
		json!([["Tailoring 1-75", 1, [[2589, 40, 25, 15, "gather", "can", true], [2318, 10, 0, 10, "buy", "skill", true],]]]),
		"the cloth is gathered at level 10 and the leather bought: a character without Skinning can't skin"
	);
	assert_eq!(
		out["buy"],
		json!([{ "guide": "test/tailoring", "guideTitle": "Tailoring 1-75", "section": "Tailoring 1-75", "item": 2318, "name": "Light Leather",
			"toBuy": 10, "need": 10, "have": 0 }])
	);
	assert_eq!(out["split"], json!([["Tailoring 1-50", 1, [[2589, 30, 30, 0, "gather", "can", true]]], ["Tailoring 50-75", 1, [[2589, 20, 10, 10, "gather", "can", true]]],]));
}

#[test]
fn search_opens_the_game_s_buy_view_fills_in_the_count_once_the_listings_come_and_keeps_their_prices() {
	let out = run(
		CORE,
		"",
		r#"
		local selected, quantities, known, open = {}, {}, {}, true
		AuctionHouseFrameMixin = { Event = { CommoditiesQuantitySelectionChanged = 7 } }
		AuctionHouseFrame = {
			IsShown = function() return open end,
			SelectBrowseResult = function(self, result) selected[#selected + 1] = result.itemKey.itemID end,
			TriggerEvent = function(self, event, n) quantities[#quantities + 1] = { event, n } end,
		}
		C_AuctionHouse = {
			MakeItemKey = function(id) return { itemID = id } end,
			GetItemKeyInfo = function(key) return known[key.itemID] end,
			GetNumCommoditySearchResults = function() return 2 end,
			GetCommoditySearchResultInfo = function(_, i) return ({ { unitPrice = 100, quantity = 3 }, { unitPrice = 150, quantity = 100 } })[i] end,
		}
		-- The item's auction key not loaded yet: asked, opened when it comes.
		r.searched = M.Search(2318, 10)
		r.before = #selected
		known[2318] = { isCommodity = true }
		stub.fire("ITEM_KEY_ITEM_INFO_RECEIVED", 2318)
		r.selected = selected
		stub.fire("COMMODITY_SEARCH_RESULTS_UPDATED", 2318)
		r.price = { M.Price(2318, 10) }
		flush()
		r.quantities = quantities
		-- The player's own search for another tracked material is priced too, and fills in nothing.
		stub.fire("COMMODITY_SEARCH_RESULTS_UPDATED", 2589); flush()
		r.own = { #quantities, (M.Price(2589, 1)) }
		open = false
		r.closed = M.Search(2318, 10)
		"#,
	);
	assert_eq!(out["searched"], json!(true));
	assert_eq!(out["before"], json!(0), "nothing opened while the client loads the item");
	assert_eq!(out["selected"], json!([2318]), "the game's own buy view of the item");
	assert_eq!(out["quantities"], json!([[7, 10]]), "the count to buy filled in once its listings came");
	assert_eq!(out["price"], json!([1350, { "each": 100, "age": 0, "source": "search" }]));
	assert_eq!(out["own"], json!([1, 100]));
	assert_eq!(out["closed"], json!(false), "only at an open Auction House");
}

// Bruatel (#3700): in gamepad mode, the Search's buy view and quantity event tainted the game's gamepad managers,
// and the controller's own actions were then blocked. There a search is the game's browse query for the item's name
// alone: the Auction House window itself is never driven, and no count is filled in when the listings come.
#[test]
fn in_gamepad_mode_a_search_is_only_the_game_s_browse_query_by_name_3700() {
	let out = run(
		CORE,
		"",
		r#"
		Polestar.GamepadUI = function() return true end
		local selected, quantities, queries, known = {}, {}, {}, { [2318] = { isCommodity = true, itemName = "Silk Cloth" } }
		AuctionHouseFrameMixin = { Event = { CommoditiesQuantitySelectionChanged = 7 } }
		AuctionHouseFrame = {
			IsShown = function() return true end,
			SelectBrowseResult = function(self, result) selected[#selected + 1] = result.itemKey.itemID end,
			TriggerEvent = function(self, event, n) quantities[#quantities + 1] = { event, n } end,
		}
		C_AuctionHouse = {
			MakeItemKey = function(id) return { itemID = id } end,
			GetItemKeyInfo = function(key) return known[key.itemID] end,
			SendBrowseQuery = function(q) queries[#queries + 1] = q.searchString end,
			GetNumCommoditySearchResults = function() return 1 end,
			GetCommoditySearchResultInfo = function() return { unitPrice = 100, quantity = 3 } end,
		}
		r.searched = M.Search(2318, 10)
		stub.fire("COMMODITY_SEARCH_RESULTS_UPDATED", 2318); flush()
		r.queries, r.selected, r.quantities = queries, #selected, #quantities
		"#,
	);
	assert_eq!(out["searched"], json!(true));
	assert_eq!(out["queries"], json!(["Silk Cloth"]), "the browse query for the item's name");
	assert_eq!(out["selected"], json!(0), "the window's buy view is not driven");
	assert_eq!(out["quantities"], json!(0), "no count filled in");
}

// A gather way whose profession (and rank) the guide itself trains or raises in an earlier step is one the character
// will have when the guide gets there: a guide shown ahead of its own train step (Skinning +
// Leatherworking: the window said "Buy Ruined Leather Scraps 0/57" at step 1, before Skinning was trained) gathers
// it. A guide that never trains it keeps "skill", and a gather pick does not hold there: without the profession the
// gather way is not offered (Core/KindCraft.lua M.get, KC.NoSkill), so the Auction House stays the way.
#[test]
fn a_gather_way_the_guide_trains_in_an_earlier_step_is_available_before_that_step() {
	let out = run(
		CORE,
		"",
		r#"
		local ah = { { npc = 8719, npcName = "Auctioneer Fitch", map = 1453, x = 61.2, y = 70.6, faction = "A" } }
		local function auction(item, name, count) return { t = "auction", item = item, itemName = name, count = count, candidates = ah } end
		local function gather(item, name, count, rank)
			return { t = "collect", item = item, itemName = name, count = count, gather = { skill = "Skinning", skillLine = 393, rank = rank } }
		end
		local trains = { title = "Learn Skinning", goals = { { t = "train", skill = "Skinning", skillLine = 393, rank = 1, rankMax = 75 } } }
		local steps = function(first) return {
			first,
			{ title = "Auction House", goals = { auction(2934, "Ruined Leather Scraps", 57), auction(2318, "Light Leather", 34), auction(2319, "Medium Leather", 20) } },
			{ title = "Scraps", goals = { gather(2934, "Ruined Leather Scraps", 57, 1) } },
			{ title = "Skinning 50", goals = { { t = "skill", skill = "Skinning", skillLine = 393, level = 50 } } },
			{ title = "Light Leather", goals = { gather(2318, "Light Leather", 34, 50) } },
			{ title = "Medium Leather", goals = { gather(2319, "Medium Leather", 20, 100) } },
		} end
		Polestar.RegisterGuide({ id = "test/skinner", pack = "test", title = "Skinning", category = "Professions", minLevel = 1, maxLevel = 60,
			steps = steps(trains) })
		Polestar.RegisterGuide({ id = "test/untrained", pack = "test", title = "Tailoring", category = "Professions", minLevel = 1, maxLevel = 60,
			steps = steps({ title = "Learn Tailoring", goals = { { t = "train", skill = "Tailoring", skillLine = 197, rank = 1, rankMax = 75 } } }) })
		local P = Polestar.Compat.GetPlayerInfo()
		local function ways(id)
			local g = Polestar.Guides.Get(id)
			local out = {}
			for _, item in ipairs({ 2934, 2318, 2319 }) do out[#out + 1] = table.concat({ M.Way(g, item, P) }, "/") end
			return out
		end
		r.auto, r.untrained = ways("test/skinner"), ways("test/untrained")
		M.SetWay("test/untrained", 2319, "gather")
		r.picked = ways("test/untrained")
		E.SetGuide("test/skinner"); flush()
		r.window = { at = E.GetLiveStep() or false, why = E.GetStepView(2).why or false }
		w.learnSkill(393, "Skinning", 1, 75); flush()
		r.learned = ways("test/skinner")
		"#,
	);
	// Rank 1 (trained at step 1) and rank 50 (Skinning 50 reached at step 4) are the guide's own; rank 100 is not.
	assert_eq!(out["auto"], json!(["gather/can", "gather/can", "buy/skill"]), "only what the guide does not bring is bought");
	assert_eq!(out["untrained"], json!(["buy/skill", "buy/skill", "buy/skill"]), "a guide that never trains Skinning: missing as before");
	assert_eq!(out["picked"], json!(["buy/skill", "buy/skill", "buy/skill"]), "a gather pick does not hold without the profession");
	assert_eq!(out["window"]["at"], json!(1), "the guide starts at its train step, not at the Auction House");
	assert_eq!(out["learned"], json!(["gather/can", "gather/can", "buy/skill"]));
}

// #6049: when a fishing or gathering `collect` goal with area candidates already has enough items waiting in the bank
// or mail (`Own.takenFrom`), `posOf` routes to the nearest banker or mailbox; `AreaChoices`, the waypoint (`areaCand`,
// `place`, `label`), `farmView`, `AreaRoam`, `AreaBeasts`, `nodeWant`, and `KindCraft`'s `get` model must match it
// instead of offering gathering areas or labeling the banker with a fishing spot.
#[test]
fn a_gathering_area_collect_waiting_in_bank_or_mail_drops_area_choices_and_labels_the_fetch_6049() {
	let out = run(
		CORE,
		"",
		r#"
		w.addMap(1421, { name = "Silverpine Forest", c = 0, left = 2500, right = -1700, top = 2500, bottom = -300 })
		w.addMap(1434, { name = "Stranglethorn Vale", c = 0, left = 1000, right = -3000, top = -5000, bottom = -9000 })
		w.setLevel(43)
		w.learnSkill(356, "Fishing", 100, 150)
		w.learnSkill(393, "Skinning", 100, 150)
		w.moveTo(1434, 32.22, 29.04)

		local poly = "50,30;58,30;58,38;50,38"
		local fishAreas = {
			{ map = 1421, x = 54, y = 34, area = "Lordamere Lake", lvl = { min = 10, max = 14 }, lap = 300, yield = 4.8, count = 6, poly = poly },
			{ map = 1421, x = 66, y = 40, area = "Fenris Isle", lvl = { min = 12, max = 16 }, lap = 300, yield = 4.2, count = 5, poly = "62,36;70,36;70,44;62,44" },
			{ map = 1421, x = 44, y = 60, area = "Shining Strand", lvl = { min = 10, max = 14 }, lap = 300, yield = 3.8, count = 4, poly = "40,56;48,56;48,64;40,64" },
		}
		local skinAreas = {
			{ map = 1421, x = 54, y = 34, area = "The Sepulcher", lvl = { min = 10, max = 14 }, lap = 300, yield = 8.0, count = 12, beasts = "1765:15,1766:10", poly = poly },
		}
		Polestar.RegisterGuide({
			id = "test/fish-bank", pack = "test", title = "Fishing + Cooking 1-300", category = "Professions", minLevel = 1, maxLevel = 60,
			sections = { { skill = "Fishing", skillLine = 356, from = 75, to = 150 } },
			steps = {
				{ title = "Fish 28 Raw Longjaw Mud Snapper", section = 1, goals = {
					{ t = "collect", item = 6289, itemName = "Raw Longjaw Mud Snapper", count = 28,
						gather = { skill = "Fishing", skillLine = 356, rank = 75 }, candidates = fishAreas },
				} },
				{ title = "Skin 10 Medium Leather", section = 1, goals = {
					{ t = "collect", item = 2319, itemName = "Medium Leather", count = 10,
						gather = { skill = "Skinning", skillLine = 393, rank = 75 }, candidates = skinAreas },
				} },
			},
		})

		local bank, inbox = {}, {}
		local bags = C_Item.GetItemCount
		C_Item.GetItemCount = function(id, withBank) return bags(id) + (withBank and bank[id] or 0) end
		function GetInboxNumItems() return #inbox, #inbox end
		function GetInboxHeaderInfo(i) return nil, nil, "Auction House", "Auction won", 0, 0, 30, #inbox[i] end
		function GetInboxItem(i, a) local it = inbox[i][a]; if it then return "item", it[1], nil, it[2] end end
		M.Nearest = function(kind)
			if kind == "bank" then return { id = 8123, name = "Krinkle Goodsteel", map = 1434, x = 26.51, y = 76.47 } end
			return { id = 143981, name = "Mailbox", map = 1434, x = 27.10, y = 77.30 }
		end

		local function snap(step)
			local v = E.GetStepView(step)
			local gv = v.goals[1]
			local wp = E.GetWaypoint()
			local ch = E.AreaChoices(step, 1)
			local names = {}
			for i, e in ipairs(ch and ch.list or {}) do names[i] = e.name end
			local gm = E.KindModel("get", v, "profession")
			local w0 = gm and gm.items[1] and gm.items[1].ways[1] or nil
			return {
				choices = ch ~= nil and #ch.list or false,
				names = names,
				wpLabel = wp and wp.label or false,
				wpMap = wp and wp.map or false,
				wpAt = wp and { wp.x, wp.y } or false,
				wpArea = wp and wp.areaCand ~= nil or false,
				wpPlace = wp and wp.place or false,
				text = gv.text,
				detail = gv.detail or false,
				npc = gv.npcName or false,
				farm = gv.farm ~= nil,
				alts = gv.alternatives ~= nil and gv.alternatives or false,
				nodes = #E.StepNodeWants(step),
				roam = E.AreaRoam() ~= nil,
				getAreas = w0 and w0.areas ~= nil or false,
				getNpc = w0 and w0.npc or false,
				getMap = w0 and w0.map or false,
				getMinutes = w0 and w0.minutes or false,
			}
		end

		E.SetGuide("test/fish-bank"); flush()

		-- 1. Not enough in bank (10 of 28): normal fishing areas and "Fish for ... in <area>" caption.
		bank[6289] = 10
		stub.fire("BANKFRAME_OPENED"); stub.fire("BANKFRAME_CLOSED"); bank[6289] = nil; flush()
		r.short = snap(1)

		-- 2. Enough in bank (28 of 28), even while standing inside Lordamere Lake.
		w.moveTo(1421, 54, 34); w.subzone = "Lordamere Lake"; flush()
		bank[6289] = 28
		stub.fire("BANKFRAME_OPENED"); stub.fire("BANKFRAME_CLOSED"); bank[6289] = nil; flush()
		r.bank = snap(1)
		r.bankPick = E.PickArea(1, 1, 2)
		r.bankCycle = E.CycleCandidate(1, 1) or false

		-- 3. Enough in mail (0 in bank, 28 in inbox).
		stub.fire("BANKFRAME_OPENED"); stub.fire("BANKFRAME_CLOSED")
		inbox = { { { 6289, 28 } } }; stub.fire("MAIL_INBOX_UPDATE"); flush()
		r.mail = snap(1)

		-- 4. Mail emptied (0 held anywhere): all 3 fishing areas and "Fish for ..." caption return.
		inbox = {}; stub.fire("MAIL_INBOX_UPDATE"); flush()
		r.normalAgain = snap(1)

		-- 5. Skinning area collect: AreaBeasts drops when leather is in the bank, returns when short.
		E.Goto(2); flush()
		r.beastsShort = E.AreaBeasts(2, 1) or false
		bank[2319] = 10
		stub.fire("BANKFRAME_OPENED"); stub.fire("BANKFRAME_CLOSED"); bank[2319] = nil; flush()
		r.beastsBank = E.AreaBeasts(2, 1) or false
		"#,
	);
	assert_eq!(out["short"]["choices"], json!(3), "short of bank items: all 3 fishing areas offered: {}", out["short"]);
	assert!(out["short"]["wpLabel"].as_str().is_some_and(|s| s.starts_with("Fish for Raw Longjaw Mud Snapper in ")), "expected Fish for ... in <area>, got: {}", out["short"]);
	assert_eq!(out["short"]["wpMap"], json!(1421));
	assert_eq!(out["short"]["wpArea"], json!(true));
	assert_eq!(out["short"]["getAreas"], json!(true));
	assert_eq!(out["short"]["nodes"], json!(1));

	assert_eq!(out["bank"]["choices"], json!(false), "enough in bank: AreaChoices returns nil");
	assert_eq!(out["bank"]["wpLabel"], "Take Raw Longjaw Mud Snapper", "waypoint caption says to take it, not Fish for ... in <area>");
	assert_eq!(out["bank"]["wpMap"], json!(1434));
	assert_eq!(out["bank"]["wpAt"], json!([26.51, 76.47]));
	assert_eq!(out["bank"]["wpArea"], json!(false));
	assert_eq!(out["bank"]["wpPlace"], json!(false), "no fishing area place leaked into Travel leg");
	assert_eq!(out["bank"]["text"], "Take Raw Longjaw Mud Snapper");
	assert_eq!(out["bank"]["detail"], "from your bank");
	assert_eq!(out["bank"]["npc"], "Krinkle Goodsteel");
	assert_eq!(out["bank"]["farm"], json!(false));
	assert_eq!(out["bank"]["alts"], json!(false));
	assert_eq!(out["bank"]["nodes"], json!(0));
	assert_eq!(out["bank"]["roam"], json!(false));
	assert_eq!(out["bank"]["getAreas"], json!(false));
	assert_eq!(out["bank"]["getNpc"], "Krinkle Goodsteel");
	assert_eq!(out["bank"]["getMap"], json!(1434));
	assert_eq!(out["bank"]["getMinutes"], json!(false));
	assert_eq!(out["bankPick"], json!(false));
	assert_eq!(out["bankCycle"], json!(false));

	assert_eq!(out["mail"]["choices"], json!(false), "enough in mail: AreaChoices returns nil");
	assert_eq!(out["mail"]["wpLabel"], "Take Raw Longjaw Mud Snapper");
	assert_eq!(out["mail"]["wpMap"], json!(1434));
	assert_eq!(out["mail"]["wpAt"], json!([27.1, 77.3]));
	assert_eq!(out["mail"]["wpArea"], json!(false));
	assert_eq!(out["mail"]["wpPlace"], json!(false));
	assert_eq!(out["mail"]["text"], "Take Raw Longjaw Mud Snapper");
	assert_eq!(out["mail"]["detail"], "from your mail");
	assert_eq!(out["mail"]["npc"], json!(false));
	assert_eq!(out["mail"]["farm"], json!(false));
	assert_eq!(out["mail"]["alts"], json!(false));
	assert_eq!(out["mail"]["nodes"], json!(0));
	assert_eq!(out["mail"]["getAreas"], json!(false));
	assert_eq!(out["mail"]["getNpc"], json!(false));
	assert_eq!(out["mail"]["getMap"], json!(1434));

	assert_eq!(out["normalAgain"]["choices"], json!(3), "once mail is empty, all 3 fishing areas return");
	assert!(out["normalAgain"]["wpLabel"].as_str().is_some_and(|s| s.starts_with("Fish for Raw Longjaw Mud Snapper in ")), "expected Fish for ... in <area>, got: {}", out["normalAgain"]);
	assert_eq!(out["normalAgain"]["wpArea"], json!(true));
	assert_eq!(out["normalAgain"]["getAreas"], json!(true));

	assert_eq!(out["beastsShort"], json!([1765, 1766]));
	assert_eq!(out["beastsBank"], json!(false), "skinning collect waiting in bank drops AreaBeasts");
}
