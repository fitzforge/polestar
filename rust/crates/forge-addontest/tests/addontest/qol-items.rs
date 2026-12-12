//! Bags and supplies (addon/Polestar/QoL): bag space and the two-press junk delete (Space.lua and the bag
//! button in Buttons.lua), junk and keep marks (Marks.lua, with the merchant's selling in Vendor.lua), gear
//! from loot or a merchant offered to wear (Wear.lua), restocking at a merchant on a press (Restock.lua), and
//! their guide-window banners (UI/GuideFrame.lua) and per-character option sliders (Theme/Widgets.lua).
//! Section 1 runs the real QoL against tests/lua/stub_qol.lua, as tests/qol.rs does; section 2 the banners and the
//! marks' window (UI/Marks.lua) on stub_ui.lua with the QoL modules faked, as tests/class-quests.rs does.

use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

// The Quality of Life rows are the settings' addon's (Polestar_Options/QoL/Options.lua).
const FILES: [&str; 6] = ["Core/Init.lua", "Core/Compat.lua", "Core/Hooks.lua", "Theme/Theme.xml", "QoL/QoL.xml", "../Polestar_Options/QoL/Options.lua"];

const PRELUDE: &str = r#"
local q = stub.qol
local QoL = Polestar.QoL
local function set(k, v) Polestar.Set("qol." .. k, v); stub.runTimers() end
local function calls(name)
	local out = {}
	for _, c in ipairs(q.calls) do if c[1] == name then out[#out + 1] = c[2] or true end end
	return out
end
local function printed(pattern)
	for _, m in ipairs(stub.messages) do if m:find(pattern) then return true end end
	return false
end
local function bagsChanged() stub.fire("BAG_UPDATE_DELAYED"); stub.advance(0.1) end
"#;

fn run_with(script: &str, before: &str) -> Vec<Value> {
	emitted(&RunAddon { stubs: vec!["stub_qol.lua"], addons: vec![Addon::files("Polestar", &FILES)], before: before.into(), saved: vec![], login: true, script: format!("{PRELUDE}{script}") })
}

fn run(script: &str) -> Vec<Value> {
	run_with(script, "")
}

// ---------------------------------------------------------------------------
// Section 1: QoL
// ---------------------------------------------------------------------------

// Bag 0 (16 slots) holds two fangs (14c), a shell (3c), an uncommon ring and cloth in slots 4..16 less `free`;
// bag 1 is a quiver, whose free slots never count.
const BAGS: &str = r#"
	q.items[1] = { name = "Broken Fang", quality = 0, price = 7 }
	q.items[2] = { name = "Cracked Shell", quality = 0, price = 3 }
	q.items[3] = { name = "Linen Cloth", quality = 1, price = 13 }
	q.items[5] = { name = "Jade Ring", quality = 2, price = 900 }
	q.bags[1] = { size = 6, slots = {}, family = 1 }
	local function fill(free)
		q.bags[0].slots = {}
		q.addItem(0, 1, 1, 2)
		q.addItem(0, 2, 2, 1)
		q.addItem(0, 3, 5, 1)
		for slot = 4, 16 - free do q.addItem(0, slot, 3, 1) end
	end
"#;

#[test]
fn bag_space_counts_free_slots_of_ordinary_bags_only_and_the_bag_button_comes_up_at_the_threshold_with_the_cheapest_junk() {
	let out = run(&[
		BAGS,
		r#"
		local S, b = QoL.Space, QoL.Buttons.bag
		fill(3)
		bagsChanged()
		local f, t = S.Free()
		emit({ free = f, total = t, shown = b:IsShown() and true or false })
		fill(2)
		bagsChanged()
		emit({ free = (S.Free()), shown = b:IsShown() and true or false, junk = S.Junk().id, count = b.Count:GetText() })
		set("bagSpace", false)
		bagsChanged()
		emit(b:IsShown() and true or false)
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "free": 3, "total": 16, "shown": false }), "the quiver's six free slots never count");
	assert_eq!(out[1], json!({ "free": 2, "shown": true, "junk": 2, "count": "2" }), "the shell (3c) is cheaper than two fangs (14c)");
	assert_eq!(out[2], false, "off with qol.bagSpace");
}

// The Materials layer's price (Materials.Price: a search, Auctionator's, Forever Profiteer's, TSM's) counts as the
// stack's worth when it is more than the merchant pays: the 3c shell that fetches 5s at the auction house is no
// longer the cheapest junk, and the pick follows the price when a scan changes it.
#[test]
fn bag_space_worth_is_the_higher_of_the_vendor_and_the_auction_price_and_follows_new_prices() {
	let out = run(&[
		BAGS,
		r#"
		local S = QoL.Space
		local auction = {}
		local asked = {}
		Polestar.Materials = { Price = function(id, count)
			asked[#asked + 1] = id .. "x" .. count
			return auction[id] and auction[id] * count or nil
		end }
		fill(0)
		bagsChanged()
		emit({ id = S.Junk().id, value = S.Junk().value })

		auction[2] = 500
		bagsChanged()
		emit({ id = S.Junk().id, value = S.Junk().value })

		auction[2] = nil
		Polestar.Fire("MATERIALS_PRICES")
		stub.advance(0.1)
		emit({ id = S.Junk().id, value = S.Junk().value })

		auction[1] = 100
		Polestar.Fire("MATERIALS_PRICES")
		stub.advance(0.1)
		local j = S.Junk()
		emit({ id = j.id, value = j.value, asked = asked[#asked] ~= nil })
		set("bagSpace", false)
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "id": 2, "value": 3 }), "no auction price: the shell sells for 3c");
	assert_eq!(out[1], json!({ "id": 1, "value": 14 }), "the shell fetches 5s at the auction house, so the two fangs (14c) are cheaper");
	assert_eq!(out[2], json!({ "id": 2, "value": 3 }), "a price update that drops it brings the shell back");
	assert_eq!(out[3], json!({ "id": 2, "value": 3, "asked": true }), "the fangs' stack is priced for both (200c): the shell is cheaper again");
}

// The pick reads what a later step needs (QoL.Kept), which changes with the step, not with the bags: once the step
// that needed the shell is done, the button offers the shell (3c) again instead of holding to the fangs (14c).
#[test]
fn bag_space_pick_follows_the_step_not_only_the_bags() {
	let out = run(&[
		BAGS,
		r#"
		local S = QoL.Space
		QoL.Kept = function(id) if id == 2 then return 1 end end
		fill(0)
		bagsChanged()
		emit(S.Junk().id)

		QoL.Kept = nil
		Polestar.Fire("STEP_CHANGED", 2)
		stub.advance(0.1)
		emit(S.Junk().id)

		QoL.Kept = function(id) if id == 2 then return 1 end end
		Polestar.Fire("GUIDE_CHANGED", "x")
		stub.advance(0.1)
		emit(S.Junk().id)
	"#,
	]
	.concat());
	assert_eq!(out[0], 1, "the step needs the shell: the fangs are offered");
	assert_eq!(out[1], 2, "the step is done: the shell (3c) is the cheapest again");
	assert_eq!(out[2], 1, "a new guide that needs it protects it again");
}

#[test]
fn bag_button_deletes_only_on_a_second_press_within_five_seconds_and_only_the_item_it_armed() {
	let out = run(&[
		BAGS,
		r#"
		local S, b = QoL.Space, QoL.Buttons.bag
		fill(0)
		bagsChanged()
		q.click(b)
		emit({ deleted = #calls("DeleteCursorItem"), label = b.Label:GetText() })
		q.click(b)
		stub.advance(0.1)
		emit({ deleted = q.deleted, said = printed("Deleted |Hitem:2|h%[Cracked Shell%]|h%.") })

		q.click(b)                      -- arms the fangs
		stub.advance(6)                 -- too late: the next press arms again
		q.click(b)
		emit(#q.deleted)

		q.bags[0].slots[1] = { itemID = 5, stackCount = 1 }   -- the ring takes the fangs' slot
		q.click(b)
		emit({ deleted = #q.deleted, shown = b:IsShown() and true or false })

		q.addItem(0, 2, 1, 1)
		bagsChanged()
		q.cursor = { 0, 3 }             -- something already on the cursor
		q.click(b); q.click(b)
		emit(#q.deleted)
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "deleted": 0, "label": "Press again to delete" }), "the first press only arms");
	assert_eq!(out[1], json!({ "deleted": [2], "said": true }));
	assert_eq!(out[2], 1, "an armed item goes back to safe after five seconds");
	assert_eq!(out[3], json!({ "deleted": 1, "shown": false }), "no junk left: the ring is never deleted");
	assert_eq!(out[4], 1, "never with something on the cursor");
}

#[test]
fn bag_button_requires_a_fresh_confirmation_when_the_same_stack_changes() {
	let out = run(&[
		BAGS,
		r#"
		local S = QoL.Space
		q.items[1].price = 0
		fill(0)
		QoL.Marks.Set(2, "keep")
		bagsChanged()

		emit(S.Press())
		q.addItem(0, 1, 1, 3)
		emit(S.Press())
		q.items[1].price = 9
		emit(S.Press())
		emit(#calls("DeleteCursorItem"))
		emit(S.Press())
		emit(q.deleted)
	"#,
	]
	.concat());
	assert_eq!(out[0], "armed");
	assert_eq!(out[1], "armed", "a quantity change needs a new confirmation");
	assert_eq!(out[2], "armed", "a price change needs a new confirmation");
	assert_eq!(out[3], 0, "none of the changed stacks was deleted");
	assert_eq!(out[4], "deleted", "the next press can delete the confirmed stack");
	assert_eq!(out[5], json!([1]));
}

#[test]
fn bag_button_tooltip_refreshes_when_the_stack_price_loads() {
	let out = run(&[
		BAGS,
		r#"
		local S, b = QoL.Space, QoL.Buttons.bag
		q.items[1].price, q.items[1].uncached = 5117, true
		fill(0)
		QoL.Marks.Set(2, "keep")
		bagsChanged()
		stub.RunScript(b, "OnEnter")
		emit(table.concat(GameTooltip.lines, " "):find("?", 1, true) ~= nil)
		emit(S.Press())

		q.items[1].uncached = false
		stub.fire("GET_ITEM_INFO_RECEIVED", 1, true)
		stub.advance(0.1)
		emit(S.Junk().value)
		emit(table.concat(GameTooltip.lines, " "):find("34", 1, true) ~= nil)
		emit(S.Armed())
		emit(S.Press())
	"#,
	]
	.concat());
	assert_eq!(out[0], true, "the open tooltip shows that the price is unknown");
	assert_eq!(out[1], "armed");
	assert_eq!(out[2], 10234, "the suggestion now has the full stack value");
	assert_eq!(out[3], true, "the open tooltip shows the new price");
	assert_eq!(out[4], false, "the newly priced stack is no longer armed");
	assert_eq!(out[5], "armed", "the next press confirms the price now shown");
}

// #2369: with a bag in the bags and a bag slot empty, the bag button offered to delete junk instead of equipping the
// bag. A bag that takes any item now comes first, on one press; a soul bag or a quiver is never offered, and with
// every bag slot taken the button goes back to the junk.
#[test]
fn bag_button_equips_a_spare_bag_on_one_press_before_offering_any_delete() {
	let out = run(&[
		BAGS,
		r#"
		local S, b = QoL.Space, QoL.Buttons.bag
		set("spareBag", true)
		q.items[20] = { name = "Small Bag", quality = 1, price = 25, classID = 1, subclassID = 0, bagSize = 10 }
		q.items[21] = { name = "Felcloth Bag", quality = 2, price = 900, classID = 1, subclassID = 1, bagSize = 20 }
		q.items[22] = { name = "Light Quiver", quality = 1, price = 1, classID = 11, subclassID = 2, bagSize = 8 }
		fill(1)
		q.addItem(0, 16, 21, 1)
		bagsChanged()
		emit({ spare = S.Spare() ~= nil, junk = S.Junk().id, label = b.Label:GetText() })

		q.addItem(0, 16, 22, 1)
		bagsChanged()
		emit({ spare = S.Spare() ~= nil, junk = S.Junk().id })

		q.addItem(0, 16, 20, 1)
		bagsChanged()
		local s = S.Spare()
		emit({ bag = s.bag, slot = s.slot, id = s.id, into = s.into, label = b.Label:GetText(), shown = b:IsShown() and true or false })

		q.cursor = { 0, 3 }             -- something already on the cursor
		emit(S.Press())
		q.cursor = nil

		q.click(b)
		stub.advance(0.1)
		emit({ worn = q.worn[21], deleted = #(q.deleted or {}), said = printed("Equipped |Hitem:20|h%[Small Bag%]|h%."),
			free = (S.Free()), shown = b:IsShown() and true or false })

		for bag = 2, 4 do q.bags[bag].size = 4 end
		q.addItem(0, 16, 20, 1)
		fill(1)
		q.addItem(0, 16, 20, 1)
		for bag = 2, 4 do for slot = 1, 4 do q.addItem(bag, slot, 3, 1) end end
		bagsChanged()
		emit({ spare = S.Spare() ~= nil, junk = S.Junk().id, shown = b:IsShown() and true or false })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "spare": false, "junk": 2, "label": "" }), "a soul bag is not a spare bag");
	assert_eq!(out[1], json!({ "spare": false, "junk": 2 }), "nor is a quiver");
	assert_eq!(out[2], json!({ "bag": 0, "slot": 16, "id": 20, "into": 2, "label": "Press to equip", "shown": true }), "the first empty bag slot past the quiver");
	assert_eq!(out[3], "busy", "never with something on the cursor");
	assert_eq!(out[4], json!({ "worn": 20, "deleted": 0, "said": true, "free": 11, "shown": false }), "one press, nothing deleted");
	assert_eq!(out[5], json!({ "spare": false, "junk": 2, "shown": true }), "every bag slot taken: back to the junk");
}

// #2369: with qol.spareBag off (the default) a spare bag changes nothing: the button offers the junk, a press arms
// it, and nothing goes into a bag slot.
#[test]
fn bag_button_leaves_a_spare_bag_alone_while_equip_a_spare_bag_is_off() {
	let out = run(&[
		BAGS,
		r#"
		local S, b = QoL.Space, QoL.Buttons.bag
		q.items[20] = { name = "Small Bag", quality = 1, price = 25, classID = 1, subclassID = 0, bagSize = 10 }
		fill(1)
		q.addItem(0, 16, 20, 1)
		bagsChanged()
		emit({ spare = S.Spare() ~= nil, junk = S.Junk().id, label = b.Label:GetText() })
		q.click(b)
		stub.advance(0.1)
		emit({ put = #calls("PutItemInBag"), armed = S.Armed() and true or false, label = b.Label:GetText(), bag = q.bags[0].slots[16].itemID })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "spare": false, "junk": 2, "label": "" }), "off: the junk, as before");
	assert_eq!(out[1], json!({ "put": 0, "armed": true, "label": "Press again to delete", "bag": 20 }), "a press arms the junk; the bag stays");
}

// #1557: the bag button deleted Noboru's Cudgel, a grey item that begins a quest, and the quest went with it. A
// quest's item or a quest starter is never the junk to delete (Space) nor sold at a merchant (Vendor), even when it
// is the cheapest grey; the other greys are offered and sold instead.
const QUEST_GREYS: &str = r#"
	q.items[6] = { name = "Noboru's Cudgel", quality = 0, price = 1, questID = 1393 }
	q.items[7] = { name = "Grey Quest Bone", quality = 0, price = 2, questItem = true }
	fill(0)
	q.addItem(0, 4, 6, 1)
	q.addItem(0, 5, 7, 1)
	bagsChanged()
"#;

#[test]
fn a_grey_quest_starter_or_quest_item_is_never_the_junk_to_delete() {
	let out = run(&[BAGS, QUEST_GREYS, "emit(QoL.Space.Junk().id)"].concat());
	assert_eq!(out[0], 2, "the cheapest grey that is no quest's item: the shell (3c), not the cudgel (1c) or the bone (2c)");
}

#[test]
fn a_grey_quest_starter_or_quest_item_is_never_sold() {
	let out = run(&[
		BAGS,
		QUEST_GREYS,
		r#"
		q.openMerchant()
		stub.advance(3)
		local sold = {}
		for _, id in ipairs(q.sold or {}) do sold[id] = (sold[id] or 0) + 1 end
		emit({ cudgel = sold[6] or 0, bone = sold[7] or 0, fangs = sold[1] or 0, shell = sold[2] or 0 })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "cudgel": 0, "bone": 0, "fangs": 1, "shell": 1 }), "the quest items stay, the other greys sell");
}

// #3997 (Liquidor): a worn Frayed Robe sells for 2c, not its 4c vendor price, as its tooltip says. Bag space priced
// it at 4c, so the shell (3c) was the cheapest junk, and the merchant's line counted 4c for it.
#[test]
fn a_damaged_item_is_priced_at_what_the_merchant_pays_for_it_3997() {
	let out = run(&[
		BAGS,
		r#"
		local S = QoL.Space
		q.items[6] = { name = "Frayed Robe", quality = 0, price = 4 }
		fill(3)
		q.addItem(0, 14, 6, 1)
		q.bags[0].slots[14].worn = 2
		bagsChanged()
		local j = S.Junk()
		emit({ junk = j and j.id or false, value = j and j.value or false })
		q.money = 0
		q.openMerchant()
		stub.advance(3)
		emit({ money = q.money, said = printed("Sold 4 grey items for 19c") })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "junk": 6, "value": 2 }), "the worn robe (2c) is cheaper than the shell (3c)");
	assert_eq!(out[1], json!({ "money": 19, "said": true }), "two fangs (14c), the shell (3c) and the worn robe (2c)");
}

// /polestar marks (and the Show button under Junk and keep marks) opens the marks' window (SHOW_MARKS, UI/Marks.lua)
// and prints nothing. Marks.List, which the window shows: junk then keep, each by item ID with its link, and the junk
// mark a later step overrules flagged; `clear junk|keep|all` takes marks off.
#[test]
fn marks_command_opens_the_window_lists_junk_then_keep_with_what_a_step_overrules_and_clears_by_kind() {
	let out = run(&[
		BAGS,
		r#"
		local M = QoL.Marks
		local function run(cmd)
			local from = #stub.messages
			Polestar.RunCommand(cmd)
			local out = {}
			for i = from + 1, #stub.messages do out[#out + 1] = (stub.messages[i]:gsub("^|c%x+Polestar|r: ", ""):gsub("|c%x+(.-)|r", "%1")) end
			return out
		end
		local opened = 0
		Polestar.On("SHOW_MARKS", function() opened = opened + 1 end)
		emit({ #run("marks"), opened })

		M.Set(3, "junk"); M.Set(1, "junk"); M.Set(2, "keep"); M.Set(5, "keep")
		QoL.Kept = function(id) if id == 3 then return 1 end end
		local list = M.List()
		local function rows(items)
			local out = {}
			for _, e in ipairs(items) do out[#out + 1] = { e.id, e.link, e.needed or false } end
			return out
		end
		emit({ junk = rows(list.junk), keep = rows(list.keep) })

		QoL.Kept = nil
		emit({ run("marks clear junk")[1], M.Get(1) or false, M.Get(3) or false, M.Get(2) })
		emit({ run("marks clear")[1], M.Get(2) })
		emit({ run("marks clear all")[1], M.Get(2) or false, M.Get(5) or false })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!([0, 1]), "the window opens, nothing in chat");
	assert_eq!(
		out[1],
		json!({
			"junk": [[1, "|Hitem:1|h[Broken Fang]|h", false], [3, "|Hitem:3|h[Linen Cloth]|h", true]],
			"keep": [[2, "|Hitem:2|h[Cracked Shell]|h", false], [5, "|Hitem:5|h[Jade Ring]|h", false]]
		})
	);
	assert_eq!(out[2], json!(["Cleared 2 marks.", false, false, "keep"]), "only the junk marks went");
	assert_eq!(out[3], json!(["Say which marks to clear: /polestar marks clear junk, keep or all.", "keep"]), "no kind clears nothing");
	assert_eq!(out[4], json!(["Cleared 2 marks.", false, false]));
}

#[test]
fn marks_ctrl_alt_click_cycles_junk_keep_and_clear_junk_is_sold_kept_greys_are_not_and_never_deleted() {
	let out = run(&[
		BAGS,
		r#"
		local M, S = QoL.Marks, QoL.Space
		local cloth = "|Hitem:3|h[Linen Cloth]|h"
		stub.keys.ctrl, stub.keys.alt = true, true
		Polestar.Hooks.OnItemClick(cloth)
		local first = M.Get(3)
		Polestar.Hooks.OnItemClick(cloth)
		local second = M.Get(3)
		Polestar.Hooks.OnItemClick(cloth)
		local third = M.Get(3)
		stub.keys.ctrl = false
		Polestar.Hooks.OnItemClick(cloth)   -- Alt alone is the Lookup's
		emit({ first = first, second = second, third = third or false, altOnly = M.Get(3) or false,
			said = printed("Linen Cloth%]|h is junk now") })
		stub.keys.alt = false

		fill(0)
		M.Set(3, "junk")
		M.Set(2, "keep")
		bagsChanged()
		emit(S.Junk().id)                    -- the shell is kept: a cloth (13c) beats the two fangs (14c)
		q.openMerchant()
		stub.advance(3)
		local sold = {}
		for _, id in ipairs(q.sold or {}) do sold[id] = (sold[id] or 0) + 1 end
		emit({ fangs = sold[1] or 0, shell = sold[2] or 0, cloth = sold[3] or 0, ring = sold[5] or 0 })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "first": "junk", "second": "keep", "third": false, "altOnly": false, "said": true }));
	assert_eq!(out[1], 3, "a kept grey is never the one to delete; a junk-marked common one may be");
	assert_eq!(out[2], json!({ "fangs": 1, "shell": 0, "cloth": 13, "ring": 0 }), "junk-marked cloth sells; the kept shell and the ring stay");
}

// Typed tooltips the way Blizzard_SharedXMLGame/Tooltip/TooltipDataHandler.lua runs them, for the mark keys:
// hover(kind, link) shows GameTooltip as an Item (0), Spell (1) or Unit (2) tooltip and runs the post-calls;
// GetItem answers with the link even for a spell or a unit (a stale item, as the client can); RefreshData
// rebuilds the lines and runs the post-calls again. Loaded before the addon so Hooks takes the post-call path.
const TYPED_TOOLTIP: &str = r#"
	Enum.TooltipDataType = { Item = 0, Spell = 1, Unit = 2 }
	local posts = {}
	TooltipDataProcessor = { AllTypes = "ALL" }
	function TooltipDataProcessor.AddTooltipPostCall(kind, fn) posts[#posts + 1] = { kind = kind, fn = fn } end
	TooltipUtil = {}
	function TooltipUtil.GetDisplayedItem(tooltip)
		if tooltip:IsTooltipType(Enum.TooltipDataType.Item) and tooltip.link then return "Item", tooltip.link, tooltip.id end
	end
	function GameTooltip:IsTooltipType(kind) return self.kind == kind end
	function GameTooltip:GetItem() return "Item", self.link end
	local function build(self)
		self.lines = {}
		for _, p in ipairs(posts) do
			if p.kind == self.kind or p.kind == "ALL" then p.fn(self, { type = self.kind, id = self.kind == 0 and self.id or nil }) end
		end
	end
	function GameTooltip:RefreshData() self.refreshes = (self.refreshes or 0) + 1; build(self) end
	function hover(kind, link)
		GameTooltip:SetOwner(UIParent, "ANCHOR_NONE")
		GameTooltip.kind, GameTooltip.link = kind, link
		GameTooltip.id = link and tonumber(link:match("item:(%d+)"))
		build(GameTooltip)
		GameTooltip:Show()
	end
"#;

const FILES_KEYS: [&str; 6] = ["Core/Init.lua", "Core/Compat.lua", "Core/Hooks.lua", "Theme/Theme.xml", "QoL/QoL.xml", "Core/Commands.lua"];

fn run_keys(script: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_qol.lua"],
		addons: vec![Addon::files("Polestar", &FILES_KEYS)],
		before: TYPED_TOOLTIP.into(),
		saved: vec![],
		login: true,
		script: format!("{PRELUDE}{script}"),
	})
}

// Ramirez's two keys (Key Bindings > Polestar: Mark as junk, Mark to keep), pressed through their bindings
// (Polestar.Bindings.MarkJunk / MarkKeep) over an item: each gives it that mark, or takes it off when the item has
// it already, and the tooltip under the cursor shows the new mark at once. Over no item, a spell or a unit (whose
// GetItem still names the cloth) they say to point at an item; nothing while marks are off or Polestar is hidden.
// The Ctrl+Alt-click cycle is unchanged (the test above).
#[test]
fn mark_keys_set_or_clear_their_own_mark_on_the_hovered_item_and_its_tooltip_shows_it_at_once() {
	let out = run_keys(
		r#"
		local B, M = Polestar.Bindings, QoL.Marks
		local cloth = "|Hitem:3|h[Linen Cloth]|h"
		local function mark() return M.Get(3) or "none" end
		local function line()
			for _, l in ipairs(GameTooltip.lines) do if l:find("^Polestar | Marked") then return l end end
			return "none"
		end

		GameTooltip:Hide()
		stub.messages = {}
		B.MarkJunk()
		local asked = { hidden = printed("Point at an item to mark it") }
		for name, kind in pairs({ spell = 1, unit = 2 }) do
			hover(kind, cloth)
			stub.messages = {}
			B.MarkJunk()
			asked[name] = printed("Point at an item to mark it")
		end
		emit({ mark = mark(), asked = asked })

		hover(0, cloth)
		local seq = {}
		for _, press in ipairs({ "MarkJunk", "MarkJunk", "MarkKeep", "MarkJunk", "MarkKeep", "MarkKeep" }) do
			B[press]()
			seq[#seq + 1] = mark() .. " / " .. line()
		end
		emit({ seq = seq, said = printed("Linen Cloth%]|h is junk now"), kept = printed("Linen Cloth%]|h is kept now"),
			cleared = printed("Linen Cloth%]|h: mark cleared") })

		q.bindings.POLESTAR_MARK_JUNK = { "CTRL-J" }
		q.bindings.POLESTAR_MARK_KEEP = { "CTRL-K" }
		B.MarkJunk()
		local junk = line()
		B.MarkKeep()
		emit({ junk = junk, keep = line() })
		B.MarkKeep()

		set("itemMarks", false)
		stub.messages = {}
		B.MarkJunk()
		emit({ off = mark(), quiet = #stub.messages })
		set("itemMarks", true)

		Polestar.SetHidden(true)
		stub.messages = {}
		local refreshes = GameTooltip.refreshes or 0
		B.MarkJunk()
		emit({ hidden = mark(), quiet = #stub.messages, refreshed = (GameTooltip.refreshes or 0) - refreshes })
		Polestar.SetHidden(false)
		"#,
	);
	assert_eq!(out[0], json!({ "mark": "none", "asked": { "hidden": true, "spell": true, "unit": true } }), "over no item, a spell or a unit: nothing marked, and it says to point at an item");
	assert_eq!(
		out[1],
		json!({
			"seq": [
				"junk / Polestar | Marked as junk",
				"none / none",
				"keep / Polestar | Marked to keep",
				"junk / Polestar | Marked as junk",
				"keep / Polestar | Marked to keep",
				"none / none",
			],
			"said": true, "kept": true, "cleared": true,
		}),
		"each key sets or clears its own mark, and the tooltip under the cursor follows without a re-hover"
	);
	assert_eq!(
		out[2],
		json!({ "junk": "Polestar | Marked as junk (CTRL-J clears it)", "keep": "Polestar | Marked to keep (CTRL-K clears it)" }),
		"the tooltip names the bound key that clears the mark"
	);
	assert_eq!(out[3], json!({ "off": "none", "quiet": 0 }), "nothing, and nothing said, while marks are off");
	assert_eq!(out[4], json!({ "hidden": "none", "quiet": 0, "refreshed": 0 }), "nothing while Polestar is hidden");
}

// The Ctrl+Alt click refreshes the hovered item's tooltip too, and a mark set on another item (a chat link) leaves
// the shown tooltip alone.
#[test]
fn mark_click_refreshes_the_tooltip_only_when_it_shows_that_item() {
	let out = run_keys(
		r#"
		local M = QoL.Marks
		local cloth, ring = "|Hitem:3|h[Linen Cloth]|h", "|Hitem:5|h[Jade Ring]|h"
		IsControlKeyDown = function() return true end
		IsAltKeyDown = function() return true end
		IsShiftKeyDown = function() return false end
		hover(0, cloth)
		local before = GameTooltip.refreshes or 0
		M.OnItemClick(ring, 5)
		local other = (GameTooltip.refreshes or 0) - before
		M.OnItemClick(cloth, 3)
		emit({ other = other, same = (GameTooltip.refreshes or 0) - before - other, ring = M.Get(5) or "none", line = GameTooltip.lines[#GameTooltip.lines] })
		"#,
	);
	assert_eq!(out[0], json!({ "other": 0, "same": 1, "ring": "junk", "line": "Polestar | Marked as junk" }));
}

// The Ctrl+Alt-click cycles switch under the marks (qol.itemMarksClick, on by default): off, the click marks and
// says nothing while the two keys still mark the item under the cursor; on again, the click cycles as before.
#[test]
fn mark_click_switch_off_leaves_marking_to_the_keys_and_on_again_the_click_cycles() {
	let out = run_keys(
		r#"
		local B, M = Polestar.Bindings, QoL.Marks
		local cloth = "|Hitem:3|h[Linen Cloth]|h"
		local default = Polestar.GetDefault("qol.itemMarksClick")
		stub.keys.ctrl, stub.keys.alt = true, true
		set("itemMarksClick", false)
		stub.messages = {}
		Polestar.Hooks.OnItemClick(cloth)
		local clicked, quiet = M.Get(3) or "none", #stub.messages
		hover(0, cloth)
		B.MarkKeep()
		local key = M.Get(3) or "none"
		M.Set(3, nil)
		set("itemMarksClick", true)
		Polestar.Hooks.OnItemClick(cloth)
		stub.keys.ctrl, stub.keys.alt = false, false
		emit({ default = default, clicked = clicked, quiet = quiet, key = key, on = M.Get(3) or "none" })
		"#,
	);
	assert_eq!(out[0], json!({ "default": true, "clicked": "none", "quiet": 0, "key": "keep", "on": "junk" }));
}

// #946: junk marked in the reagent bag (bag 5, past NUM_BAG_SLOTS) is the bag button's cheapest junk and sells at a
// merchant, while the reagent bag's free slots stay out of the free count (it takes only reagents).
#[test]
fn junk_in_the_reagent_bag_is_the_cheapest_junk_and_sells_but_its_free_slots_never_count() {
	let out = run(&[
		BAGS,
		r#"
		local M, S = QoL.Marks, QoL.Space
		q.items[6] = { name = "Coarse Thread", quality = 1, price = 1 }
		q.bags[5] = { size = 4, slots = {} }
		fill(2)
		q.addItem(5, 1, 6, 1)
		M.Set(6, "junk")
		bagsChanged()
		local f, t = S.Free()
		local j = S.Junk()
		emit({ free = f, total = t, junk = j and j.id or false, bag = j and j.bag or false })
		q.openMerchant()
		stub.advance(3)
		local sold = {}
		for _, id in ipairs(q.sold or {}) do sold[id] = (sold[id] or 0) + 1 end
		emit({ thread = sold[6] or 0, left = q.bags[5].slots[1] ~= nil })
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "free": 2, "total": 16, "junk": 6, "bag": 5 }), "the thread (1c) is the cheapest; the reagent bag's three free slots never count");
	assert_eq!(out[1], json!({ "thread": 1, "left": false }), "sold from the reagent bag");
}

#[test]
fn bag_banner_only_while_the_live_step_collects_and_dismissed_until_the_bags_have_room_again() {
	let out = run(&[
		BAGS,
		r#"
		local S = QoL.Space
		fill(1)
		bagsChanged()
		q.step({ { t = "kill", target = "Kobold Vermin" } })
		emit(S.Banner() ~= nil)
		q.step({ { t = "collect", item = 900, itemName = "Candle", count = 8, quest = 7, oi = 1 } })
		local b = S.Banner()
		emit({ free = b.free, junk = b.junk.id, armed = b.armed })
		S.Press()
		emit(S.Banner().armed)
		S.Dismiss()
		emit(S.Banner() ~= nil)
		fill(4); bagsChanged()
		fill(1); bagsChanged()
		emit(S.Banner() ~= nil)
	"#,
	]
	.concat());
	assert_eq!(out[0], false, "no collect goal, no banner");
	assert_eq!(out[1], json!({ "free": 1, "junk": 2, "armed": false }));
	assert_eq!(out[2], true, "the banner's link arms like the button");
	assert_eq!(out[3], false, "dismissed");
	assert_eq!(out[4], true, "back once the bags filled up again");
}

const WEAR: &str = r#"
	q.items[11] = { name = "Sturdy Boots", quality = 2, equipLoc = "INVTYPE_FEET" }
	q.items[12] = { name = "Frayed Gloves", quality = 1, equipLoc = "INVTYPE_HAND" }
	q.items[14] = { name = "Ridge Helm", quality = 2, equipLoc = "INVTYPE_HEAD" }
	q.items[15] = { name = "Dusty Cloak", quality = 2, equipLoc = "INVTYPE_CLOAK" }
	q.items[16] = { name = "Rusted Belt", quality = 2, equipLoc = "INVTYPE_WAIST" }
	q.items[17] = { name = "Watcher's Bracers", quality = 2, equipLoc = "INVTYPE_WRIST" }
	local SLOT = { [11] = 8, [12] = 10, [14] = 1, [15] = 15, [16] = 6, [17] = 9 }
	Polestar.Gear = {
		IsEnabled = function() return true end,
		IsUpgrade = function(link)
			if link:find("item:12|", 1, true) then return false, -1 end
			return true, 4, 10
		end,
		CompareToEquipped = function(link) return { slot = SLOT[tonumber(link:match("item:(%d+)"))] } end,
		Client = { InventoryLink = function() return nil end },
		GetItemInfo = function() end,
		GainText = function(pct) return "+" .. math.floor(pct + 0.5) .. "%" end,
	}
	local function worn()
		local out = {}
		for _, c in ipairs(q.calls) do
			if c[1] == "EquipItemByName" then out[#out + 1] = c[2]:match("item:(%d+)") .. "@" .. tostring(c[3]) end
		end
		return out
	end
	local function loot(slot, id) q.addItem(0, slot, id, 1); stub.fire("BAG_UPDATE_DELAYED"); stub.advance(0.1) end
"#;

#[test]
fn wear_offers_new_gear_from_loot_puts_it_on_only_when_taken_and_remembers_a_no() {
	let out = run_with(
		&[
			WEAR,
			r#"
		local Wr = QoL.Wear
		emit(Wr.Offer() == nil)                 -- the boots were in the bags at login
		loot(2, 12)
		emit(Wr.Offer() == nil)                 -- no upgrade
		loot(3, 14)
		local o = Wr.Offer()
		emit({ id = o.id, slot = o.slot, worn = #worn() })
		Wr.Take()
		stub.advance(1)
		emit({ worn = worn(), said = printed("Wearing |Hitem:14|h%[Ridge Helm%]|h %(%+10%%%)"), next = Wr.Offer() == nil })

		loot(4, 15)
		Wr.Decline()
		q.bags[0].slots[4] = nil; bagsChanged()
		loot(4, 15)
		emit({ declined = QoL.State().wearDeclined[15], offered = Wr.Offer() ~= nil })

		QoL.Marks.Set(16, "junk")
		loot(5, 16)
		local kept = QoL.Kept
		QoL.Kept = function(id) if id == 17 then return 12 end end
		loot(6, 17)
		emit(Wr.Offer() == nil)
		QoL.Kept = kept

		Polestar.Gear.IsEnabled = function() return false end
		loot(7, 11)
		emit(Wr.Offer() == nil)
	"#,
		]
		.concat(),
		"stub.qol.addItem(0, 1, 11, 1)",
	);
	assert_eq!(out[0], true, "what the bags held at login is never offered");
	assert_eq!(out[1], true);
	assert_eq!(out[2], json!({ "id": 14, "slot": 1, "worn": 0 }), "offered, nothing worn until the press");
	assert_eq!(out[3], json!({ "worn": ["14@1"], "said": true, "next": true }));
	assert_eq!(out[4], json!({ "declined": true, "offered": false }), "Not this one is remembered for the item");
	assert_eq!(out[5], true, "junk-marked or needed by a later step: left alone");
	assert_eq!(out[6], true, "Gear advice off: no offers");
}

// The real quest database with A Lost Master's record as the 0.4.4.2 release ships it (Polestar_QuestDB/Quests.lua):
// field 19, the items it hands over, is the Enchanted Moonstalker Cloak (5387). Quest 9001 is the test's own: it asks
// for the bracers (17) and hands nothing over. The quest log lists quests in log order through C_QuestLog.GetInfo,
// which stub_qol.lua leaves out.
const WEAR_QUESTS: &str = r#"
	local Q = Polestar.QuestDB
	q.items[5387] = { name = "Enchanted Moonstalker Cloak", quality = 2, equipLoc = "INVTYPE_CLOAK" }
	SLOT[5387] = 15
	local order = {}
	C_QuestLog.GetNumQuestLogEntries = function() return #order end
	C_QuestLog.GetInfo = function(i) return order[i] and { questID = order[i] } or nil end
	local function inLog(id) order[#order + 1] = id; q.log[id] = true end
	local function leave(id)
		for i = #order, 1, -1 do if order[i] == id then table.remove(order, i) end end
		q.log[id] = nil
	end
	local function loadQuests()
		Q.SetMeta({})
		Q.AddChunk("quests", 993, 993, "\n993\t'A Lost Master;20;10;77;;1;3693;3692;;986;;;1439;;;;;1;5387\n")
		Q.AddChunk("quests", 9001, 9001, "\n9001\t'Bracers Wanted;20;10;77;;1;3693;3693;;;;{2,17,1;1439\n")
	end
	local function gone(slot) q.bags[0].slots[slot] = nil; bagsChanged() end
	local function offered() local o = QoL.Wear.Offer(); return o and o.id or false end
	loot(1, 12) -- no upgrade; the bags have been looked at once
"#;

fn run_wear_quests(script: &str) -> Vec<Value> {
	emitted(&RunAddon {
		stubs: vec!["stub_qol.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Theme/Theme.xml", "Quests/QuestDB.lua", "QoL/QoL.xml"])],
		before: String::new(),
		saved: vec![],
		login: true,
		script: format!("{PRELUDE}{WEAR}{WEAR_QUESTS}{script}"),
	})
}

#[test]
fn wear_leaves_alone_gear_a_quest_in_the_log_hands_over_issue_5269() {
	let out = run_wear_quests(
		r#"
		loadQuests()
		emit({ Q.HandsOver(993, 5387), Q.HandsOver(9001, 17), Q.Asks(9001, 17) })
		inLog(993); inLog(9001)
		loot(2, 5387)
		emit(offered())
		loot(3, 17)
		emit(offered())
		QoL.Wear.Dismiss()
		leave(993)
		gone(2)
		loot(2, 5387)
		emit(offered())
	"#,
	);
	assert_eq!(out[0], json!([true, false, true]), "the shipped record hands over the cloak; the test quest only asks for the bracers");
	assert_eq!(out[1], false, "the cloak A Lost Master hands over, while it is in the log: not offered");
	assert_eq!(out[2], 17, "gear a quest in the log only asks for is still offered");
	assert_eq!(out[3], 5387, "with A Lost Master gone from the log, a new copy of the cloak is offered");
}

#[test]
fn wear_withdraws_the_offer_when_the_quest_database_loads_or_the_quest_is_accepted_issue_5269() {
	let out = run_wear_quests(
		r#"
		inLog(993)
		loot(2, 5387)
		emit(offered())
		loadQuests()
		Polestar.Fire("QUESTDB_LOADED"); stub.advance(0.1)
		emit(offered())

		leave(993)
		gone(2)
		loot(2, 5387)
		emit(offered())
		inLog(993)
		stub.fire("QUEST_ACCEPTED", 1, 993); stub.advance(0.1)
		emit(offered())
	"#,
	);
	assert_eq!(out[0], 5387, "before the quest database loads, nothing says the quest hands the cloak over");
	assert_eq!(out[1], false, "the database loading withdraws the offer, with no bag event");
	assert_eq!(out[2], 5387, "taken before the quest is in the log: offered");
	assert_eq!(out[3], false, "the accept withdraws the offer, with no bag event");
}

#[test]
fn wear_uses_the_clients_required_level_when_itemdb_is_out_of_date() {
	let out = emitted(&RunAddon {
		stubs: vec!["stub_qol.lua"],
		addons: vec![Addon::files("Polestar", &["Core/Core.xml", "Gear/Gear.xml", "QoL/QoL.xml"])],
		before: r#"
		stub.qol.level = 37
		UnitClass = function() return "Warlock", "WARLOCK", 9 end
		ForeverLevelingBiS_API = {
			version = 2,
			OnChanged = function() end,
			ScoreItem = function(item)
				local id = type(item) == "number" and item or tonumber(tostring(item):match("item:(%d+)"))
				if id == 5608 then return 100 end
				if id == 4491 then return 50 end
			end,
			GetGain = function(item)
				local id = type(item) == "number" and item or tonumber(tostring(item):match("item:(%d+)"))
				if id == 5608 then return 100 end
				if id == 4491 then return 50 end
			end,
		}
		"#
		.into(),
		login: true,
		script: format!(
			"{PRELUDE}{}",
			r#"
		Polestar.ItemDB.Register({ schema = 1, build = "test" }, {
			[5608] = "1 40 35 2 4 1 sta11 spi10 armor43",
			[4491] = "1 1 20 1 12 0 uniq1", -- Simulate a stale positive requirement for the goggles.
		})
		q.items[5608] = { name = "Living Cowl", equipLoc = "INVTYPE_HEAD", minLevel = 39 }
		q.items[4491] = { name = "Goggles of Gem Hunting", equipLoc = "INVTYPE_HEAD", minLevel = 0 }
		q.addItem(0, 1, 5608, 1); bagsChanged()
		local link = C_Container.GetContainerItemInfo(0, 1).hyperlink
		emit({ Polestar.Gear.CompareToEquipped(link).minLevel, QoL.Wear.Offer() ~= nil })

		q.bags[0].slots[1] = nil; bagsChanged()
		q.level = 39
		stub.fire("PLAYER_LEVEL_UP", q.level)
		q.addItem(0, 1, 5608, 1); bagsChanged()
		local offer = QoL.Wear.Offer()
		emit(offer and offer.id or false)
		emit(Polestar.Gear.GetItemInfo(4491).req)
	"#
		),
		..Default::default()
	});
	assert_eq!(out[0], json!([39, false]), "the client requires level 39 and the player is level 37");
	assert_eq!(out[1], 5608, "a fresh copy is offered at the required level");
	assert_eq!(out[2], 0, "a client requirement of zero still wins over ItemDB");
}

// A level 20 character with a gun: water at three levels, bread, shot, arrows and a reagent for sale.
const GOODS: &str = r#"
	q.level = 20
	q.items[30] = { name = "Refreshing Spring Water", quality = 1, classID = 0, spell = 430, spellName = "Drink", minLevel = 1 }
	q.items[31] = { name = "Melon Juice", quality = 1, classID = 0, spell = 1133, spellName = "Drink", minLevel = 15 }
	q.items[32] = { name = "Morning Glory Dew", quality = 1, classID = 0, spell = 1137, spellName = "Drink", minLevel = 45 }
	q.items[33] = { name = "Tough Hunk of Bread", quality = 1, classID = 0, spell = 433, spellName = "Food", minLevel = 1 }
	q.items[34] = { name = "Light Shot", quality = 1, classID = 6, subclassID = 3 }
	q.items[35] = { name = "Rough Arrow", quality = 1, classID = 6, subclassID = 2 }
	q.items[36] = { name = "Old Blunderbuss", quality = 1, classID = 2, subclassID = 3 }
	q.items[37] = { name = "Arcane Powder", quality = 1, classID = 5 }
	q.worn[18] = 36
	q.goods = {
		{ id = 30, price = 25, stackCount = 5 },
		{ id = 31, price = 100, stackCount = 5 },
		{ id = 32, price = 400, stackCount = 5 },
		{ id = 33, price = 25, stackCount = 5 },
		{ id = 34, price = 10, stackCount = 200, maxStack = 200 },
		{ id = 35, price = 10, stackCount = 200, maxStack = 200 },
		{ id = 37, price = 1000 },
	}
	local function bought()
		local out = {}
		for _, c in ipairs(q.calls) do if c[1] == "BuyMerchantItem" then out[#out + 1] = c[2] .. "x" .. c[3] end end
		return out
	end
"#;

#[test]
fn restock_buys_the_best_drink_for_the_level_the_gun_s_shot_and_set_items_only_when_its_button_is_pressed() {
	let out = run(&[
		GOODS,
		r#"
		local R = QoL.Restock
		R.Set("drink", 20)
		R.Set("ammo", 400)
		R.SetItem(37, 5)
		q.money = 100000
		q.addItem(0, 1, 30, 5)                 -- five waters already count
		q.openMerchant()
		stub.advance(1)
		local buy = R.Plan()
		emit({ bought = #bought(), items = #buy })
		R.Run()
		stub.advance(2)
		emit(bought())
		emit({ juice = printed("Bought 15 Melon Juice for 3s 0c"), shot = printed("Bought 400 Light Shot") })
		q.calls = {}
		R.Run()
		stub.advance(2)
		emit(#bought())
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "bought": 0, "items": 3 }), "nothing without the press");
	assert_eq!(out[1], json!(["2x15", "5x200", "5x200", "7x5"]), "Melon Juice (level 15, not 45), shot for the gun, five powders");
	assert_eq!(out[2], json!({ "juice": true, "shot": true }));
	assert_eq!(out[3], 0, "topped up: a second press buys nothing");
}

#[test]
fn restock_money_short_is_said_and_the_amounts_are_per_character_set_by_command() {
	let out = run(&[
		GOODS,
		r#"
		local R = QoL.Restock
		R.Command("drink 20")
		R.Command("|Hitem:37|h[Arcane Powder]|h 3")
		emit({ drink = R.Get("drink"), powder = R.GetItem(37), saved = QoL.State().restock.drink })
		q.money = 450
		q.openMerchant()
		stub.advance(1)
		R.Run()
		stub.advance(2)
		emit({ bought = bought(), short = printed("Not enough money to buy 3 Arcane Powder") })
		R.Command("|Hitem:37|h[Arcane Powder]|h 0")
		emit(R.GetItem(37))
	"#,
	]
	.concat());
	assert_eq!(out[0], json!({ "drink": 20, "powder": 3, "saved": 20 }));
	assert_eq!(out[1], json!({ "bought": ["2x20"], "short": true }), "the juice fits the money, the powder does not");
	assert_eq!(out[2], 0, "0 forgets the item");
}

#[test]
fn options_restock_sliders_hold_per_character_amounts_through_get_and_set() {
	let out = run(r#"
		local spec
		for _, s in ipairs(Polestar.Widgets.OptionsRegistry) do
			if s.section == "Restock" then spec = s end
		end
		-- The restock button's switch in the section's header, its amounts below.
		local kinds = { "header:" .. tostring(spec.toggle and spec.toggle.key) }
		for _, c in ipairs(spec.controls) do kinds[#kinds + 1] = c.kind .. ":" .. tostring(c.key or "-") end
		emit(kinds)
		local W = Polestar.Widgets
		local drink = spec.controls[1]
		local row = W.Slider(UIParent, drink.label, nil, drink.min, drink.max, drink.step, drink.format, drink.help, nil, { get = drink.get, set = drink.set })
		stub.RunScript(row.Slider, "OnMouseWheel", 1)
		stub.RunScript(row.Slider, "OnMouseWheel", 1)
		emit({ state = QoL.State().restock.drink, shown = row.Value:GetText() })
		stub.RunScript(row, "OnClick", "RightButton")
		emit({ state = QoL.State().restock.drink or false, shown = row.Value:GetText() })
	"#);
	assert_eq!(out[0], json!(["header:qol.restock", "slider:-", "slider:-", "slider:-"]));
	assert_eq!(out[1], json!({ "state": 10, "shown": "10" }), "the wheel steps the character's amount, not a setting");
	assert_eq!(out[2], json!({ "state": false, "shown": "Off" }), "right-click clears it");
}

// ---------------------------------------------------------------------------
// Section 2: the guide window's banners
// ---------------------------------------------------------------------------

const UI_FILES: [&str; 3] = ["Core/Core.xml", "Theme/Theme.xml", "UI/UI.xml"];

const UI_PRE: &str = r#"uistub.install()
stub.login()
local GF = Polestar.UI.GuideFrame
local B = GF.parts.banner
uistub.openTabs({ { uistub.elwynn, 3 } }, 1)
local log = {}
local bags, offer
Polestar.QoL = {
	Money = function(c) return c .. "c" end,
	Space = {
		Banner = function() return bags end,
		ItemText = function(j) return j.link .. " x" .. j.count end,
		Press = function() log[#log + 1] = "press"; if bags then bags.armed = true end end,
		Dismiss = function() log[#log + 1] = "dismiss"; bags = nil end,
	},
	Wear = {
		Offer = function() return offer end,
		Take = function() log[#log + 1] = "take"; offer = nil end,
		Decline = function() log[#log + 1] = "decline"; offer = nil end,
		Dismiss = function() log[#log + 1] = "let go"; offer = nil end,
	},
}
Polestar.Gear = { GainText = function(p) return "+" .. p .. "%" end, SlotName = function(s) return s == 1 and "Head" or nil end }
"#;

fn run_ui(script: &str) -> Vec<Value> {
	emitted(&RunAddon { stubs: vec!["stub_ui.lua"], addons: vec![Addon::files("Polestar", &UI_FILES)], script: format!("{UI_PRE}{script}"), ..Default::default() })
}

#[test]
fn banner_bags_full_offers_the_two_click_delete_and_close_dismisses_it() {
	let out = run_ui(
		r#"
		bags = { free = 0, junk = { id = 2, count = 2, value = 14, link = "[Broken Fang]" }, armed = false }
		Polestar.Fire("BAG_SPACE")
		emit({ shown = B:IsShown(), text = B.Text:GetText(), jump = B.Jump.Label:GetText(), close = B.Close:IsShown() })
		B.Jump:Click()
		emit(B.Jump.Label:GetText())
		B.Close:Click()
		emit({ shown = B:IsShown(), log = log })
	"#,
	);
	assert_eq!(out[0], json!({ "shown": true, "text": "Your bags are full.  ·  Cheapest junk: [Broken Fang] x2 (14c)", "jump": "Delete it", "close": true }));
	assert_eq!(out[1], "Click again to delete it");
	assert_eq!(out[2], json!({ "shown": false, "log": ["press", "dismiss"] }));
}

// #4314 (Shuurajou, Atlas): with the action on the right (guideWindow.bannerLinks "right", Atlas's), the armed
// "Click again to delete it" was cut at the right's room and read "Click again to…". A label longer than that room
// goes under the text at the right, whole.
#[test]
fn banner_bags_with_the_action_on_the_right_the_armed_delete_link_reads_whole_4314() {
	let out = run_ui(
		r#"
		Polestar.Set("guideWindow.bannerLinks", "right")
		bags = { free = 0, junk = { id = 2, count = 2, value = 14, link = "[Broken Fang]" }, armed = false }
		Polestar.Fire("BAG_SPACE")
		B.Jump:Click()
		local point, rel, relPoint = B.Jump:GetPoint(1)
		emit({ text = B.Jump.Label:GetText(), cut = B.Jump.Label:IsTruncated(), point = point, under = rel == B.Text, relPoint = relPoint })
	"#,
	);
	assert_eq!(out[0], json!({ "text": "Click again to delete it", "cut": false, "point": "TOPRIGHT", "under": true, "relPoint": "BOTTOMRIGHT" }));
}

// Without junk or a spare bag the notice is the news alone: one line, no link row under it.
#[test]
fn banner_bags_full_without_junk_says_only_that_the_bags_are_full() {
	let out = run_ui(
		r#"
		bags = { free = 0, armed = false }
		Polestar.Fire("BAG_SPACE")
		emit({ shown = B:IsShown(), text = B.Text:GetText(), jump = B.Jump:IsShown() })
	"#,
	);
	assert_eq!(out[0], json!({ "shown": true, "text": "Your bags are full.", "jump": false }));
}

#[test]
fn banner_bags_full_offers_a_spare_bag_before_the_junk() {
	let out = run_ui(
		r#"
		bags = { free = 0, spare = { id = 20, link = "[Small Bag]", into = 2 }, junk = { id = 2, count = 2, value = 14, link = "[Broken Fang]" }, armed = false }
		Polestar.Fire("BAG_SPACE")
		emit({ text = B.Text:GetText(), jump = B.Jump.Label:GetText() })
		B.Jump:Click()
		emit(log)
	"#,
	);
	assert_eq!(out[0], json!({ "text": "Your bags are full.  ·  Spare bag: [Small Bag]", "jump": "Equip it" }));
	assert_eq!(out[1], json!(["press"]));
}

#[test]
fn banner_gear_offer_wear_it_or_not_this_one() {
	let out = run_ui(
		r#"
		offer = { id = 14, link = "[Ridge Helm]", slot = 1, pct = 10 }
		Polestar.Fire("WEAR_OFFER")
		emit({ text = B.Text:GetText(), jump = B.Jump.Label:GetText(), later = B.Later.Label:GetText() })
		B.Jump:Click()
		offer = { id = 15, link = "[Dusty Cloak]", slot = 15 }
		Polestar.Fire("WEAR_OFFER")
		B.Later:Click()
		emit({ shown = B:IsShown(), log = log })
	"#,
	);
	assert_eq!(out[0], json!({ "text": "Upgrade: [Ridge Helm]  \u{b7}  +10%  \u{b7}  Head", "jump": "Wear it", "later": "Not this one" }));
	assert_eq!(out[1], json!({ "shown": false, "log": ["take", "decline"] }));
}

// #3726 (imp), #3563: "Not this one" took several clicks. Every redraw hid the second link and showed it again,
// and a click pressed across a redraw was lost. It stays shown while the notice keeps it; a notice without it hides it.
#[test]
fn banner_the_second_link_stays_shown_across_redraws_and_hides_only_when_the_notice_drops_it() {
	let out = run_ui(
		r#"
		offer = { id = 14, link = "[Ridge Helm]", slot = 1, pct = 10 }
		Polestar.Fire("WEAR_OFFER")
		local hides = 0
		B.Later:HookScript("OnHide", function() hides = hides + 1 end)
		for _ = 1, 5 do
			Polestar.Fire("WEAR_OFFER")
			uistub.update()
		end
		local kept = { shown = B.Later:IsShown(), hides = hides, label = B.Later.Label:GetText() }
		offer = nil
		bags = { free = 0, junk = { id = 2, count = 2, value = 14, link = "[Broken Fang]" }, armed = false }
		Polestar.Fire("WEAR_OFFER")
		Polestar.Fire("BAG_SPACE")
		emit({ kept = kept, after = { jump = B.Jump.Label:GetText(), later = B.Later:IsShown() } })
	"#,
	);
	assert_eq!(out[0]["kept"], json!({ "shown": true, "hides": 0, "label": "Not this one" }), "never hidden while the offer shows");
	assert_eq!(out[0]["after"], json!({ "jump": "Delete it", "later": false }), "the bags notice has one link");
}

// #2826: the item a banner names shows the game's tooltip for that copy, and a modified click links it.
#[test]
fn banner_item_shows_its_tooltip_on_hover_and_links_on_a_modified_click() {
	let out = run_ui(
		r#"
		local links, handled, modified = {}, {}, false
		GameTooltip.SetHyperlink = function(self, link) links[#links + 1] = link end
		IsModifiedClick = function() return modified end
		HandleModifiedItemClick = function(link) handled[#handled + 1] = link end
		local function hover()
			GameTooltip.owner, links = nil, {}
			stub.RunScript(B.Item, "OnEnter")
			local r = { shown = B.Item:IsShown(), owner = GameTooltip:GetOwner() == B.Item, link = links[#links] or false }
			stub.RunScript(B.Item, "OnLeave")
			return r
		end
		offer = { id = 14, link = "|Hitem:14::::::1184|h[Ridge Helm of the Bear]|h", slot = 1, pct = 10 }
		Polestar.Fire("WEAR_OFFER")
		local wear = hover()
		B.Item:Click()
		modified = true
		B.Item:Click()
		offer = nil
		bags = { free = 0, junk = { id = 2, count = 2, value = 14, link = "[Broken Fang]" }, armed = false }
		Polestar.Fire("BAG_SPACE")
		local junk = hover()
		emit({ wear = wear, junk = junk, handled = handled })
	"#,
	);
	assert_eq!(out[0]["wear"], json!({ "shown": true, "owner": true, "link": "|Hitem:14::::::1184|h[Ridge Helm of the Bear]|h" }), "the offered copy's own link, suffix and all");
	assert_eq!(out[0]["junk"], json!({ "shown": true, "owner": true, "link": "[Broken Fang]" }));
	assert_eq!(out[0]["handled"], json!(["|Hitem:14::::::1184|h[Ridge Helm of the Bear]|h"]), "only the modified click goes to the client");
}

// The marks' window (UI/Marks.lua), on QoL.Marks faked: junk then keep under their counts, each row its item's name
// in its quality's colour (by number while uncached) and the note on junk a later step overrules; Keep and Junk
// switch a row's mark, ✕ takes it off, Clear all takes every mark off on its second click, and each change lays the
// window out again.
#[test]
fn marks_window_lists_junk_then_keep_and_switches_takes_off_and_clears_marks() {
	let out = run_ui(
		r#"
		local marks = { [3] = "junk", [1] = "junk", [2] = "keep" }
		local links = { [1] = "|cff9d9d9d|Hitem:1|h[Broken Fang]|h|r", [2] = "|cffffffff|Hitem:2|h[Cracked Shell]|h|r" }
		local function byId(a, b) return a.id < b.id end
		Polestar.QoL.On = function() return true end
		Polestar.QoL.Marks = {
			List = function()
				local junk, keep = {}, {}
				for id, m in pairs(marks) do
					local e = { id = id, link = links[id], needed = m == "junk" and id == 3 or nil }
					if m == "junk" then junk[#junk + 1] = e else keep[#keep + 1] = e end
				end
				table.sort(junk, byId)
				table.sort(keep, byId)
				return { junk = junk, keep = keep }
			end,
			Set = function(id, m) marks[id] = m; Polestar.Fire("ITEM_MARKS", id, m) end,
			Clear = function() for id in pairs(marks) do Polestar.QoL.Marks.Set(id, nil) end end,
		}
		local F
		local function shown()
			local rows = {}
			for _, r in ipairs(F.rows) do
				if r:IsShown() then rows[#rows + 1] = { r.Name:GetText(), r.Note:IsShown() and r.Note:GetText() or false, r.Switch.Label:GetText() } end
			end
			return { junk = F.JunkHead:IsShown() and F.JunkHead:GetText() or false, keep = F.KeepHead:IsShown() and F.KeepHead:GetText() or false, rows = rows, clear = F.Clear:IsShown() }
		end
		Polestar.Fire("SHOW_MARKS")
		F = PolestarMarks
		emit({ F:IsShown(), F.Title:GetText(), shown() })
		F.rows[1].Switch:Click()
		stub.advance(0.1)
		emit({ marks[1], shown() })
		F.rows[1].Remove:Click()
		stub.advance(0.1)
		emit({ marks[3] or false, shown() })
		F.Clear:Click()
		stub.advance(0.1)
		emit({ marks[2] or false, F.Clear.Label:GetText() })
		F.Clear:Click()
		stub.advance(0.1)
		emit({ marks[1] or false, marks[2] or false, shown(), F.Hint:GetText() })
	"#,
	);
	assert_eq!(
		out[0],
		json!([true, "Marked items", {
			"junk": "JUNK (2)", "keep": "KEEP (1)", "clear": true,
			"rows": [["|cff9d9d9dBroken Fang|r", false, "Keep"], ["Item 3", "kept for now: a later step needs it", "Keep"], ["|cffffffffCracked Shell|r", false, "Junk"]]
		}])
	);
	assert_eq!(
		out[1],
		json!(["keep", { "junk": "JUNK (1)", "keep": "KEEP (2)", "clear": true, "rows": [["Item 3", "kept for now: a later step needs it", "Keep"], ["|cff9d9d9dBroken Fang|r", false, "Junk"], ["|cffffffffCracked Shell|r", false, "Junk"]] }]),
		"Keep moves the fang to the items to keep"
	);
	assert_eq!(
		out[2],
		json!([false, { "junk": false, "keep": "KEEP (2)", "clear": true, "rows": [["|cff9d9d9dBroken Fang|r", false, "Junk"], ["|cffffffffCracked Shell|r", false, "Junk"]] }]),
		"✕ takes the mark off"
	);
	assert_eq!(out[3], json!(["keep", "Click again to confirm"]), "the first click only asks");
	assert_eq!(
		out[4],
		json!([false, false, { "junk": false, "keep": false, "clear": false, "rows": {} }, "No items are marked. Ctrl+Alt-click an item in your bags to mark it as junk, again to keep it."])
	);
}
