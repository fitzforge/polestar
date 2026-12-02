//! Searching at the Auction House (addon/Polestar/Core/Materials.lua, Materials.Search; the Search buttons of
//! UI/AuctionBuys.lua). The server throttles the Auction House's queries: one sent too soon is queued, one queued
//! behind another is dropped, and the game's window then sits on "Searching...". So one Polestar search is out at a
//! time, sent only while the throttle is ready; a click meanwhile waits (the last one wins) while every Search reads
//! "Wait…"; a search dropped before it went out is sent again once, then its row says the Auction House is busy; one
//! unanswered for Materials.SEARCH_TIMEOUT seconds is let go. And nothing ever queries without the player's click.

use forge_addontest::{emitted, Addon, RunAddon, TEST_PACK, TEST_SOURCE};
use serde_json::{json, Value};

// Tailoring 1-150 at level 8, Tailoring 1 and no Skinning: Light Leather (Skinning) and Wool Cloth (mobs of level
// 15-30) are bought, Linen Cloth gathered.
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
		{ title = "Auction House", section = 2, goals = { { t = "auction", item = 2592, itemName = "Wool Cloth", count = 50, candidates = auctioneer } } },
		{ title = "Wool Cloth", section = 2, goals = { { t = "collect", item = 2592, itemName = "Wool Cloth", count = 50, gather = { min = 15, max = 30 } } } },
	},
})
"#;

const WORLD: &str = r#"
local w = stub.world
w.addMap(1453, { name = "Stormwind City", c = 0, left = 1000, right = 0, top = 0, bottom = -1000 })
w.level = 8
w.zone, w.subzone = "Stormwind City", ""
w.moveTo(1453, 60, 70)
w.learnSkill(197, "Tailoring", 1, 75)
"#;

// The game's Auction House as the core sees it: `selected` the items whose buy view a search opened, `ready` the
// throttle (IsThrottledMessageSystemReady), `up` whether the commodities' buy view is already up.
const AUCTION_HOUSE: &str = r#"
selected, refreshed, ready, up = {}, {}, true, false
AuctionHouseFrameMixin = { Event = { CommoditiesQuantitySelectionChanged = 7 } }
AuctionHouseSearchContext = { BuyCommodities = 3, BuyItems = 4 }
AuctionHouseFrame = {
	IsShown = function() return true end,
	SelectBrowseResult = function(self, result) selected[#selected + 1] = result.itemKey.itemID end,
	RefreshSearchResults = function(self, context, key) refreshed[#refreshed + 1] = { context, key.itemID } end,
	TriggerEvent = function() end,
	CommoditiesBuyFrame = { IsShown = function() return up end },
}
C_AuctionHouse = {
	MakeItemKey = function(id) return { itemID = id } end,
	GetItemKeyInfo = function(key) return { isCommodity = true, itemName = "Item " .. key.itemID } end,
	IsThrottledMessageSystemReady = function() return ready end,
	GetNumCommoditySearchResults = function() return 0 end,
	GetCommoditySearchResultInfo = function() end,
	SendBrowseQuery = function(q) selected[#selected + 1] = q.searchString end,
}
function copy(t) local o = {} for i, v in ipairs(t) do o[i] = v end return o end
"#;

fn core(script: &str) -> Value {
	emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Core.xml"])],
		script: [TEST_PACK, TEST_SOURCE, GUIDE, "stub.login(); stub.advance(1.1)", "M, r = Polestar.Materials, {}", AUCTION_HOUSE, script, "emit(r)"].join("\n"),
		..Default::default()
	})
	.remove(0)
}

#[test]
fn a_click_while_a_search_is_out_or_the_throttle_is_busy_waits_and_the_last_click_wins() {
	let out = core(
		r#"
		M.Search(2589, 40)
		stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_SENT"); ready = false
		r.first = { copy(selected), M.SearchWait() }
		M.Search(2318, 10); M.Search(2592, 50)
		r.busy = copy(selected)
		-- Answered, but the throttle is not ready yet.
		stub.fire("COMMODITY_SEARCH_RESULTS_UPDATED", 2589)
		r.answered = { copy(selected), M.SearchWait() }
		ready = true; stub.fire("AUCTION_HOUSE_THROTTLED_SYSTEM_READY")
		r.ready = copy(selected)
		stub.fire("COMMODITY_SEARCH_RESULTS_UPDATED", 2592)
		r.free = M.SearchWait()
		-- The throttle busy with the game's own query: the click waits for it to be ready.
		ready = false
		M.Search(2318, 10)
		r.throttled = { #selected, M.SearchWait() }
		ready = true; stub.fire("AUCTION_HOUSE_THROTTLED_SYSTEM_READY")
		r.sent = selected[#selected]
		-- Closing the Auction House forgets what waited.
		ready = false; M.Search(2589, 40)
		stub.fire("AUCTION_HOUSE_CLOSED")
		ready = true; stub.fire("AUCTION_HOUSE_THROTTLED_SYSTEM_READY")
		r.closed = { #selected, M.SearchWait() }
		"#,
	);
	assert_eq!(out["first"], json!([[2589], true]), "one search out, the buttons wait");
	assert_eq!(out["busy"], json!([2589]), "nothing more is sent while it is out");
	assert_eq!(out["answered"], json!([[2589], true]), "an answer alone sends nothing while the throttle is busy");
	assert_eq!(out["ready"], json!([2589, 2592]), "once ready, the last click goes; the one before it is dropped");
	assert_eq!(out["free"], json!(false));
	assert_eq!(out["throttled"], json!([2, true]));
	assert_eq!(out["sent"], json!(2318));
	assert_eq!(out["closed"], json!([3, false]), "AUCTION_HOUSE_CLOSED clears the waiting click");
}

#[test]
fn a_search_dropped_before_it_went_out_is_sent_again_once_then_the_row_says_the_auction_house_is_busy() {
	let out = core(
		r#"
		M.Search(2589, 40)
		ready = false; stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED")
		r.dropped = { #selected, M.SearchWait(), M.SearchFailed(2589) }
		ready = true; stub.fire("AUCTION_HOUSE_THROTTLED_SYSTEM_READY")
		r.resent = copy(selected)
		stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED")
		stub.fire("AUCTION_HOUSE_THROTTLED_SYSTEM_READY")
		r.twice = { #selected, M.SearchFailed(2589), M.SearchWait() }
		-- A drop after our message went out is another query's: ours is still answered.
		M.Search(2318, 10)
		stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_SENT")
		stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED")
		stub.fire("AUCTION_HOUSE_THROTTLED_SYSTEM_READY")
		r.another = { #selected, M.SearchWait(), M.SearchFailed(2318) }
		-- An item with no listings: the throttle's answer, and no results event.
		stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_RESPONSE_RECEIVED")
		r.noListings = M.SearchWait()
		M.Search(2589, 40)
		r.again = M.SearchFailed(2589)
		stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED")
		stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED")
		stub.fire("AUCTION_HOUSE_CLOSED")
		r.closed = M.SearchFailed(2589)
		"#,
	);
	assert_eq!(out["dropped"], json!([1, true, false]), "the resend waits for the throttle");
	assert_eq!(out["resent"], json!([2589, 2589]), "sent again once");
	assert_eq!(out["twice"], json!([2, true, false]), "dropped again: the row says so, and the buttons are free");
	assert_eq!(out["another"], json!([3, true, false]));
	assert_eq!(out["noListings"], json!(false), "the throttle's answer ends ours");
	assert_eq!(out["again"], json!(false), "a new search of the item clears it");
	assert_eq!(out["closed"], json!(false), "AUCTION_HOUSE_CLOSED clears it");
}

#[test]
fn a_search_unanswered_for_five_seconds_is_let_go_so_the_buttons_never_stay_locked() {
	let out = core(
		r#"
		M.Search(2589, 40); M.Search(2318, 10)
		stub.advance(4.5)
		r.before = { #selected, M.SearchWait() }
		stub.advance(1)
		r.after = { copy(selected), M.SearchWait() }
		stub.advance(5.5)
		r.unlocked = M.SearchWait()
		"#,
	);
	assert_eq!(out["before"], json!([1, true]));
	assert_eq!(out["after"], json!([[2589, 2318], true]), "let go: the click that waited goes");
	assert_eq!(out["unlocked"], json!(false), "and is let go in turn");
}

// The game's window asks for an item's listings when its buy view comes up (the list's OnShow); a view already up
// only takes the new item, and sat on "Searching..." for listings nobody asked for.
#[test]
fn with_the_buy_view_already_up_the_search_asks_for_the_listings_as_its_refresh_button_does() {
	let out = core(
		r#"
		M.Search(2589, 40)
		r.coming = #refreshed
		stub.fire("COMMODITY_SEARCH_RESULTS_UPDATED", 2589)
		up = true
		M.Search(2318, 10)
		r.up = { copy(selected), refreshed }
		"#,
	);
	assert_eq!(out["coming"], json!(0), "the view coming up asks by itself");
	assert_eq!(out["up"], json!([[2589, 2318], [[3, 2318]]]));
}

#[test]
fn in_gamepad_mode_the_browse_query_waits_its_turn_too() {
	let out = core(
		r#"
		Polestar.GamepadUI = function() return true end
		M.Search(2589, 40); M.Search(2318, 10)
		r.out = { copy(selected), M.SearchWait() }
		stub.fire("COMMODITY_SEARCH_RESULTS_UPDATED", 2589)
		r.commodity = #selected
		stub.fire("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED")
		r.next = copy(selected)
		stub.fire("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED")
		r.free = M.SearchWait()
		"#,
	);
	assert_eq!(out["out"], json!([["Item 2589"], true]));
	assert_eq!(out["commodity"], json!(1), "the browse query is answered by the browse results");
	assert_eq!(out["next"], json!(["Item 2589", "Item 2318"]));
	assert_eq!(out["free"], json!(false));
}

// The whole addon at an open Auction House: C_AuctionHouse answers its reads, and any other call of it (a query of
// any kind) is noted, as are the window's SelectBrowseResult and RefreshSearchResults.
#[test]
fn nothing_queries_the_auction_house_without_a_click_and_the_search_buttons_wait_their_turn() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_world.lua"],
		before: WORLD.into(),
		addons: vec![Addon::name("Polestar")],
		saved: vec![("Polestar".into(), r#"PolestarCharDB = { schema = 1, guide = "test/tailoring" }"#.into())],
		script: [
			TEST_PACK,
			TEST_SOURCE,
			GUIDE,
			"stub.login()",
			"stub.advance(1)",
			r#"
			local w, E, r, calls, ready = stub.world, Polestar.Engine, {}, {}, true
			local function plain(s) return ((s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
			C_AuctionHouse = setmetatable({
				MakeItemKey = function(id) return { itemID = id } end,
				GetItemKeyInfo = function() return { isCommodity = true } end,
				IsThrottledMessageSystemReady = function() return ready end,
				GetNumCommoditySearchResults = function() return 1 end,
				GetCommoditySearchResultInfo = function() return { unitPrice = 120, quantity = 200 } end,
			}, { __index = function(_, name) return function() calls[#calls + 1] = name end end })
			AuctionHouseFrame = CreateFrame("Frame", "AuctionHouseFrame", UIParent)
			AuctionHouseFrame:SetSize(800, 600)
			function AuctionHouseFrame:SelectBrowseResult(result) calls[#calls + 1] = "SelectBrowseResult " .. result.itemKey.itemID end
			function AuctionHouseFrame:RefreshSearchResults() calls[#calls + 1] = "RefreshSearchResults" end
			function AuctionHouseFrame:TriggerEvent() end
			AuctionHouseFrame:Show()
			stub.fire("AUCTION_HOUSE_SHOW"); stub.advance(0.5)
			local F = PolestarAuctionBuys
			r.shown = F:IsShown()
			-- The list on screen, a step change, the player's own search of a material (a price), the bags, the
			-- throttle's events for the game's own queries, time, the Auction House closed and opened again.
			E.Skip(); stub.advance(1.1)
			stub.fire("COMMODITY_SEARCH_RESULTS_UPDATED", 2592); stub.advance(0.5)
			w.addItem(2592, 5); stub.advance(1.1)
			stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_SENT")
			stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_RESPONSE_RECEIVED")
			stub.fire("AUCTION_HOUSE_THROTTLED_SYSTEM_READY")
			stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED")
			stub.advance(10)
			AuctionHouseFrame:Hide(); stub.fire("AUCTION_HOUSE_CLOSED"); stub.advance(0.5)
			AuctionHouseFrame:Show(); stub.fire("AUCTION_HOUSE_SHOW"); stub.advance(10)
			r.untouched = #calls
			local rows = F.mrows
			local function button(i) local b = rows[i].Search return { plain(b.Label:GetText()), b:IsEnabled(), rows[i].Wait:IsShown() } end
			r.names = { plain(rows[1].Title:GetText()), plain(rows[2].Title:GetText()) }
			rows[1].Search:Click(); stub.advance(0.1)
			r.clicked = { #calls, calls[1] or false }
			r.waiting = { button(1), button(2) }
			-- A click over a waiting button is kept for its turn.
			rows[2].Wait:Click(); stub.advance(0.1)
			r.kept = #calls
			stub.fire("COMMODITY_SEARCH_RESULTS_UPDATED", 2318); stub.advance(0.1)
			r.turn = calls[#calls]
			stub.fire("COMMODITY_SEARCH_RESULTS_UPDATED", 2592); stub.advance(0.1)
			r.free = button(1)
			-- Dropped, sent again, dropped again: the row says so.
			rows[1].Search:Click()
			stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED")
			stub.fire("AUCTION_HOUSE_THROTTLED_SYSTEM_READY")
			stub.fire("AUCTION_HOUSE_THROTTLED_MESSAGE_DROPPED")
			stub.advance(0.5)
			r.busy = plain(rows[1].Price:GetText())
			emit(r)
			"#,
		]
		.join("\n"),
		..Default::default()
	})
	.remove(0);
	assert_eq!(out["shown"], json!(true));
	assert_eq!(out["untouched"], json!(0), "no query without a click");
	assert_eq!(out["names"], json!(["10 Light Leather", "45 Wool Cloth"]));
	assert_eq!(out["clicked"], json!([1, "SelectBrowseResult 2318"]), "a click: one search");
	assert_eq!(out["waiting"], json!([["Wait…", false, true], ["Wait…", false, true]]), "every Search waits, disabled");
	assert_eq!(out["kept"], json!(1));
	assert_eq!(out["turn"], json!("SelectBrowseResult 2592"), "the kept click goes once the first is answered");
	assert_eq!(out["free"], json!(["Search", true, false]));
	assert_eq!(out["busy"], json!("Auction House busy, try again"));
}
