//! Materials gathered or bought (docs/GUIDE_FORMAT.md, "Materials"; addon/Polestar/Core/Materials.lua and the
//! Engine's Own.materialApplies): an item a profession guide both gathers (`collect … gather`) and buys (`auction`)
//! takes one way at a time, and only that way's goals apply. Mix, the way before an answer, gathers what the
//! character can at its level and with its professions and buys the rest; Gather all and Buy all clear the picks; a
//! pick takes the route back to the Auction House step or on to the gather steps; a Self-Found character gathers
//! everything. The bags, the bank (a snapshot away from it), the mail and the purchases on their way count, and the
//! arrow fetches what waits in the mail or the bank; other characters' counts show, and count only when switched on.
//! Prices are for the count still to buy, from the player's own searches, else Auctionator's.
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
fn each_material_takes_one_way_and_the_route_follows_a_pick_the_mode_the_level_and_self_found() {
	let out = run(
		CORE,
		"",
		r#"
		r.asks = M.Asks(ID)
		r.mix = open()
		r.leatherWhy = E.GetStepView(4).why or false
		w.learnSkill(393, "Skinning", 1, 75); flush()
		r.skinner = open()
		r.ahWhy = E.GetStepView(2).why or false
		M.SetWay(ID, 2589, "buy"); flush()
		r.picked = open()
		r.pick = { M.Mode(ID, 2589) }
		r.asked = M.Asks(ID)
		M.SetMode(ID, "gather"); flush()
		r.gatherAll = open()
		r.cleared = { M.Mode(ID, 2589) }
		M.SetMode(ID, "buy"); flush()
		r.buyAll = open()
		M.SetMode(ID, "mix"); flush()
		w.setLevel(2); flush()
		r.low = { open(), E.GetStepView(3).why or false }
		w.setLevel(20); flush()
		r.within = open()
		w.setLevel(21); flush()
		r.past = { open(), E.GetStepView(3).why or false }
		local P = Polestar.Compat.GetPlayerInfo()
		r.noGather = { M.Way({ id = "x/buy", steps = { { goals = { { t = "auction", item = 1 } } } } }, 1, P) }
		r.noBuy = { M.Way({ id = "x/gather", steps = { { goals = { { t = "collect", item = 2, gather = true } } } } }, 2, P) }
		C_PlayerInfo = C_PlayerInfo or {}
		C_PlayerInfo.IsSelfFoundActive = function() return true end
		M.SetMode(ID, "buy"); flush()
		r.selfFound = { open(), E.GetStepView(2).why or false }
		"#,
	);
	assert_eq!(out["asks"], true, "no answer yet, and Options' default asks");
	// Mix: Linen Cloth drops at the character's level (gathered); Light Leather takes Skinning (bought).
	assert_eq!(out["mix"], json!({ "at": 2, "open": ["Buy Light Leather 0/10"] }));
	assert_eq!(out["leatherWhy"], "Bought at the Auction House: needs Skinning skill 1");
	// Skinning learned: the leather is gathered too, and the Auction House step passes.
	assert_eq!(out["skinner"], json!({ "at": 3, "open": ["Collect Linen Cloth 0/40"] }));
	assert_eq!(out["ahWhy"], "Gathering this yourself");
	// Buy instead on the Linen Cloth step: back to the Auction House step.
	assert_eq!(out["picked"], json!({ "at": 2, "open": ["Buy Linen Cloth 0/40"] }));
	assert_eq!(out["pick"], json!(["mix", true, "buy"]));
	assert_eq!(out["asked"], false, "a pick answers the guide");
	assert_eq!(out["gatherAll"], json!({ "at": 3, "open": ["Collect Linen Cloth 0/40"] }));
	assert_eq!(out["cleared"], json!(["gather", true]), "Gather all clears the picks");
	assert_eq!(out["buyAll"], json!({ "at": 2, "open": ["Buy Linen Cloth 0/40", "Buy Light Leather 0/10"] }));
	// Mix by level: Linen Cloth's humanoids are level 5-15.
	assert_eq!(out["low"], json!([{ "at": 2, "open": ["Buy Linen Cloth 0/40"] }, "Bought at the Auction House: it drops from level 5"]));
	assert_eq!(out["past"], json!([{ "at": 2, "open": ["Buy Linen Cloth 0/40"] }, "Bought at the Auction House: you're past its levels"]));
	assert_eq!(out["within"], json!({ "at": 3, "open": ["Collect Linen Cloth 0/40"] }));
	assert_eq!(out["noGather"], json!(["buy", "noGather"]));
	assert_eq!(out["noBuy"], json!(["gather", "noBuy"]));
	// Self-Found: no Auction House, even in Buy all.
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
		M.SetMode(ID, "buy"); flush()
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
	// Taken from the mail: the step is done and the route goes on to the crafts (Buy all: the gather steps pass).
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
	assert_eq!(out["way"], json!(["gather", "mix"]));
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
		M.SetMode(ID, "buy"); flush()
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
fn the_rows_split_what_the_character_holds_over_the_ranges_ahead_and_the_buy_rows_list_what_mix_buys() {
	let out = run(
		CORE,
		"",
		r#"
		-- One row a material a range: its need, what the bags hold toward it, its way and why.
		local function rows(scope)
			local out = {}
			for _, sec in ipairs(E.MaterialRows(scope)) do
				local items = {}
				for _, x in ipairs(sec.items) do
					items[#items + 1] = { x.item, x.need, x.held, x.toGet, x.way, x.reason, x.buy or false, x.canGather or false, x.gatherWhy or false }
				end
				out[#out + 1] = { sec.title, sec.rank, items }
			end
			return out
		end
		w.addItem(2589, 25); flush()
		r.mix = rows("rest")
		r.buy = M.BuyRows()
		r.choosable = { M.Choosable(E.GetGuide()), M.Choosable({ steps = { { goals = { { t = "auction", item = 1 } } } } }) }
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
		r.split = rows("rest")
		r.first = rows("section")
		"#,
	);
	assert_eq!(
		out["mix"],
		json!([["Tailoring 1-75", 1, [[2589, 40, 25, 15, "gather", "mix", true, true, false], [2318, 10, 0, 10, "buy", "skill", true, false, "skill"],]]]),
		"Mix gathers the cloth at level 10 and buys the leather a character without Skinning can't skin"
	);
	assert_eq!(
		out["buy"],
		json!([{ "guide": "test/tailoring", "guideTitle": "Tailoring 1-75", "section": "Tailoring 1-75", "item": 2318, "name": "Light Leather",
			"toBuy": 10, "need": 10, "have": 0 }])
	);
	assert_eq!(out["choosable"], json!([true, false]), "a guide that only buys has nothing to choose");
	assert_eq!(
		out["split"],
		json!([["Tailoring 1-50", 1, [[2589, 30, 30, 0, "gather", "mix", true, true, false]]], ["Tailoring 50-75", 1, [[2589, 20, 10, 10, "gather", "mix", true, true, false]]],])
	);
	assert_eq!(out["first"], json!([["Tailoring 1-50", 1, [[2589, 30, 30, 0, "gather", "mix", true, true, false]]]]), "this range only");
}

#[test]
fn the_guide_asks_until_answered_or_told_later_and_never_a_self_found_character() {
	let out = run(
		CORE,
		"",
		r#"
		r.asks = M.Asks(ID)
		M.Dismiss(ID)
		r.later = { M.Asks(ID), M.Mode(ID) }
		r.other = M.Asks("test/other")
		M.SetMode("test/other", "gather")
		r.answered = M.Asks("test/other")
		Polestar.Set("professions.materials", "mix")
		r.default = M.Asks("test/third")
		Polestar.Set("professions.materials", nil)
		C_PlayerInfo = C_PlayerInfo or {}
		C_PlayerInfo.IsSelfFoundActive = function() return true end
		r.selfFound = M.Asks("test/third")
		"#,
	);
	assert_eq!(out["asks"], json!(true));
	assert_eq!(out["later"], json!([false, "mix", false]), "Later keeps Mix, unanswered, and asks no more");
	assert_eq!(out["other"], json!(true));
	assert_eq!(out["answered"], json!(false));
	assert_eq!(out["default"], json!(false), "an Options default other than Ask answers every new guide");
	assert_eq!(out["selfFound"], json!(false));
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
// will have when the guide gets there: a guide shown ahead of its own train step (Fitz's try6, Skinning +
// Leatherworking: the window said "Buy Ruined Leather Scraps 0/57" at step 1, before Skinning was trained) gathers in
// every mode. A guide that never trains it keeps "skill".
#[test]
fn a_gather_way_the_guide_trains_in_an_earlier_step_is_available_before_that_step_in_every_mode() {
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
		local function ways(id, mode)
			M.SetMode(id, mode)
			local g = Polestar.Guides.Get(id)
			local out = {}
			for _, item in ipairs({ 2934, 2318, 2319 }) do out[#out + 1] = table.concat({ M.Way(g, item, P) }, "/") end
			return out
		end
		r.gather, r.mix, r.buy = ways("test/skinner", "gather"), ways("test/skinner", "mix"), ways("test/skinner", "buy")
		r.untrained = { gather = ways("test/untrained", "gather"), mix = ways("test/untrained", "mix") }
		E.SetGuide("test/skinner"); flush()
		M.SetMode("test/skinner", "gather"); flush()
		r.window = { at = E.GetLiveStep() or false, why = E.GetStepView(2).why or false }
		w.learnSkill(393, "Skinning", 1, 75); flush()
		r.learned = ways("test/skinner", "gather")
		"#,
	);
	// Rank 1 (trained at step 1) and rank 50 (Skinning 50 reached at step 4) are the guide's own; rank 100 is not.
	assert_eq!(out["gather"], json!(["gather/mode", "gather/mode", "buy/skill"]), "Gather all: only what the guide does not bring is bought");
	assert_eq!(out["mix"], json!(["gather/mix", "gather/mix", "buy/skill"]));
	assert_eq!(out["buy"], json!(["buy/mode", "buy/mode", "buy/mode"]));
	assert_eq!(out["untrained"]["gather"], json!(["buy/skill", "buy/skill", "buy/skill"]), "a guide that never trains Skinning: missing as before");
	assert_eq!(out["untrained"]["mix"], json!(["buy/skill", "buy/skill", "buy/skill"]));
	assert_eq!(out["window"]["at"], json!(1), "the guide starts at its train step, not at the Auction House");
	assert_eq!(out["learned"], json!(["gather/mode", "gather/mode", "buy/skill"]));
}
