use super::run;
use serde_json::json;

const LOOT: &str = r#"
local entries, rights, grouped = {}, {}, false
local function mob(id, spawn) return ('Creature-0-0-0-0-%d-%08X'):format(id, spawn) end
local function item(id, guid, quantity)
	return { id = id, sources = { guid, quantity or 1 } }
end
IsInGroup = function() return grouped end
Enum.LootSlotType = { None = 0, Item = 1, Money = 2, Currency = 3 }
GetNumLootItems = function() return #entries end
GetLootSlotType = function(i)
	if entries[i].cleared then return Enum.LootSlotType.None end
	return entries[i].id and Enum.LootSlotType.Item or Enum.LootSlotType.Money
end
GetLootSlotLink = function(i)
	local e = entries[i]
	return not e.cleared and not e.linkUnavailable and e.id and ('|Hitem:%d:0|h[item]|h'):format(e.id) or nil
end
GetLootSlotInfo = function(i) return 1, 'Loot', 1, nil, 1, entries[i].locked == true end
GetLootSourceInfo = function(i) return unpack(entries[i].sources) end
CanLootUnit = function(guid)
	if rights[guid] then return true, rights[guid] == 'mine' end
end
LootSlot = function(i)
	entries[i].cleared = true
	stub.fire('LOOT_SLOT_CLEARED', i)
end
IsFishingLoot = function() return false end
C_QuestLog.GetQuestObjectives = function(id)
	if id == 7 and q.log[7] then return { { type = 'item', numRequired = 12, numFulfilled = 5 } } end
end
local function list(on)
	q.log[7] = true
	set('targetDropStats', on)
	q.step({ { t = 'collect', quest = 7, oi = 1, item = 950, itemName = 'Candle',
		progress = { kind = 'count', cur = 5, max = 12 },
		fromNpcs = { { npc = 257, npcName = 'Kobold Worker' }, { npc = 80, npcName = 'Kobold Laborer' } } } })
end
local function sample(slots, auto)
	entries = slots
	stub.fire('LOOT_READY', auto == true)
	stub.fire('LOOT_OPENED', auto == true, false)
	stub.fire('LOOT_CLOSED')
	stub.advance(2)
end
local function rate(row)
	return rawget(row, 'Drop') and row.Drop:IsShown() and row.Drop:GetText() or ''
end
local function tooltipText()
	local tip = Polestar.Widgets.TipShown()
	if not tip then return GameTooltip.lines end
	local lines = { tip.title }
	for _, line in ipairs(tip.lines) do lines[#lines + 1] = line end
	return lines
end
local function tooltipChart()
	return PolestarTip and PolestarTip:IsShown() and PolestarTip.psContent or nil
end
local function stripMarks()
	local marks, label = {}, nil
	local chart = tooltipChart()
	if chart then
		for _, region in ipairs({ chart:GetRegions() }) do
			if region:IsShown() then
				if region:GetObjectType() == 'FontString' then
					assert(not label, 'expected a single chart label')
					label = region:GetText()
				else
					local _, _, _, x = region:GetPoint()
					marks[#marks + 1] = { x, region:GetHeight() > 2 and '+' or '-' }
				end
			end
		end
	end
	table.sort(marks, function(a, b) return a[1] < b[1] end)
	for i, mark in ipairs(marks) do marks[i] = mark[2] end
	return table.concat(marks), label
end
"#;

#[test]
fn solo_loot_records_each_corpse_once_and_keeps_item_quantities_separate() {
	let out = run(&format!(
		r#"{LOOT}
		list(true)
		set('fastLoot', true)
		local a, b, c = mob(257, 1), mob(257, 2), mob(80, 3)
		for _, guid in ipairs({{ a, b, c }}) do stub.fire('UNIT_DIED', guid) end
		sample({{ item(950, a, 3), item(951, a), item(951, b), item(950, c) }}, true)
		sample({{ item(950, a, 3), item(951, a) }}, false)
		local row = B.rows[1]
		emit({{ rate(row), rate(B.rows[2]), row.Count:GetText() }})
		row:GetScript('OnEnter')(row)
		emit({{ table.concat(tooltipText(), '\n'), tooltipChart() ~= nil }})
	"#
	));
	assert_eq!(out[0], json!(["50% (1/2)", "100% (1/1)", "5/12"]));
	let tip = out[1][0].as_str().unwrap();
	assert!(tip.contains("Confirmed (all mobs): 67% (2/3)"));
	assert!(tip.contains("Cumulative drops · 4 items"));
	assert_eq!(out[1][1], true);
}

#[test]
fn a_party_corpse_without_confirmed_personal_loot_and_partial_windows_are_unknown() {
	let out = run(&format!(
		r#"{LOOT}
		list(true)
		grouped = true
		local a, b, c, d, e = mob(257, 1), mob(257, 2), mob(257, 3), mob(257, 4), mob(257, 5)
		for _, guid in ipairs({{ a, b, c, d }}) do stub.fire('PARTY_KILL', 'Player-0-2', guid) end
		rights[a], rights[b], rights[d], rights[e] = 'other', 'mine', 'mine', 'mine'
		sample({{ item(951, a), item(951, b), item(951, c) }}, false)
		entries = {{ item(951, d) }}
		stub.fire('LOOT_SLOT_CLEARED', 2)
		stub.fire('LOOT_READY', true)
		stub.fire('LOOT_OPENED', true, false)
		stub.fire('LOOT_CLOSED')
		stub.fire('PARTY_KILL', 'Player-0-2', e)
		sample({{ item(950, e) }}, false)
		emit(rate(B.rows[1]))
		B.rows[2]:GetScript('OnEnter')(B.rows[2])
		emit(table.concat(tooltipText(), '\n'))
	"#
	));
	assert_eq!(out[0], "50% (1/2)");
	let tip = out[1].as_str().unwrap();
	assert!(tip.contains("Confirmed (all mobs): 50% (1/2)"));
	assert!(!tip.contains("Confirmed (this mob)"));
}

#[test]
fn solo_and_party_kills_share_a_chart_and_only_personal_receipts_count() {
	let out = run(&format!(
		r#"{LOOT}
		LOOT_ITEM_SELF = "You receive loot: %s."
		LOOT_ITEM_SELF_MULTIPLE = "You receive %2$dx %1$s."
		list(true)
		local player, ally = 'Player-0-1', 'Player-0-2'
		local a, b = mob(257, 1), mob(80, 2)
		local row = B.rows[1]
		local function hover()
			row:GetScript('OnEnter')(row)
			local marks, label = stripMarks()
			emit({{ table.concat(tooltipText(), '\n'), rate(row), marks, label }})
			row:GetScript('OnLeave')(row)
		end
		stub.fire('PARTY_KILL', player, mob(257, 5))
		hover()
		grouped = true
		stub.fire('UNIT_DIED', a)
		stub.fire('PARTY_KILL', ally, a)
		stub.fire('PARTY_KILL', ally, a)
		stub.fire('PARTY_KILL', player, b)
		stub.fire('UNIT_DIED', b)
		stub.fire('UNIT_DIED', mob(257, 3))
		stub.fire('PARTY_KILL', ally, mob(6, 4))
		local link = "|Hitem:950:0|h[Candle]|h"
		stub.fire('CHAT_MSG_LOOT', "Ally receives loot: " .. link .. ".")
		stub.fire('CHAT_MSG_LOOT', "You receive loot: |Hitem:951:0|h[Other]|h.")
		hover()
		stub.fire('CHAT_MSG_LOOT', "You receive 2x " .. link .. ".")
		stub.fire('CHAT_MSG_LOOT', "You receive loot: " .. link .. ".")
		hover()
		grouped = false
		stub.fire('PARTY_KILL', player, mob(80, 6))
		grouped = true
		rights[a] = 'mine'
		sample({{ item(951, a) }}, false)
		hover()
	"#
	));
	let solo = out[0][0].as_str().unwrap();
	assert!(solo.contains("Your run (all mobs): 0% (0/1)"), "{solo}");
	assert_eq!(out[0][2], "-");
	let before = out[1][0].as_str().unwrap();
	assert!(!before.contains("Kills observed:"), "{before}");
	assert!(before.contains("Your run (all mobs): 0% (0/3)"), "{before}");
	assert!(!before.contains("Next drop:"), "{before}");
	assert!(!before.contains("Confirmed (all mobs)"), "{before}");
	assert_eq!(out[1][1], "");
	assert_eq!(out[1][2], "---", "observed kills without drops show dashes");
	assert_eq!(out[1][3], "Recent kills (3)");
	let receipts = out[2][0].as_str().unwrap();
	assert!(receipts.contains("Items collected: 3"), "{receipts}");
	assert!(receipts.contains("Your run (all mobs): 33% (1/3)"), "{receipts}");
	assert!(receipts.contains("Next drop: ~3 more kills on average"), "{receipts}");
	let after = out[3][0].as_str().unwrap();
	assert!(after.contains("Confirmed (all mobs): 0% (0/1)"), "{after}");
	assert!(after.contains("Your run (all mobs): 25% (1/4)"), "{after}");
	assert!(after.contains("Next drop: ~4 more kills on average"), "{after}");
	assert_eq!(out[3][1], "0% (0/1)");
	assert_eq!(out[2][2], "--+", "multiple items occupy one kill mark");
	assert_eq!(out[3][2], "--+-", "kill history takes precedence over confirmed loot");
}

#[test]
fn finished_collection_prints_the_full_run_once_after_the_final_receipt() {
	let out = run(&format!(
		r#"{LOOT}
		LOOT_ITEM_SELF = "You receive loot: %s."
		local finished = false
		Polestar.QuestDB.GetDropChance = function(id, npc)
			assert(id == 950)
			return npc == 257 and 20 or npc == 80 and 60 or nil
		end
		C_QuestLog.GetQuestObjectives = function(id)
			if id == 7 and q.log[id] then return {{
				{{ type = 'item', text = 'Candle: 5/12', finished = finished, numFulfilled = finished and 12 or 5, numRequired = 12 }},
				{{ type = 'monster', text = 'Wolves slain: 0/1', numFulfilled = 0, numRequired = 1 }},
			}} end
		end
		local receipt = 'You receive loot: |Hitem:950:0|h[Candle]|h.'
		local function kill(i) stub.fire('PARTY_KILL', 'Player-0-1', mob(i <= 40 and 257 or 80, i)) end
		local function summaries()
			local lines = {{}}
			for _, msg in ipairs(stub.messages) do
				if msg:find('Candle complete', 1, true) then lines[#lines + 1] = msg:gsub('|c%x%x%x%x%x%x%x%x', ''):gsub('|r', '') end
			end
			return lines
		end
		list(true)
		kill(1)
		stub.fire('CHAT_MSG_LOOT', receipt)
		stub.advance(75, 75)
		for i = 2, 50 do kill(i) end
		finished = true
		q.step({{}})
		stub.fire('QUEST_LOG_UPDATE')
		stub.advance(0.25)
		emit(#summaries())
		stub.fire('CHAT_MSG_LOOT', receipt)
		stub.fire('QUEST_LOG_UPDATE')
		stub.advance(2)
		emit(summaries())
		stub.fire('QUEST_LOG_UPDATE')
		stub.fire('QUEST_TURNED_IN', 7)
		q.log[7] = nil
		stub.fire('QUEST_REMOVED', 7)
		stub.advance(2)
		finished = false
		list(true)
		kill(51)
		q.log[7] = nil
		stub.fire('QUEST_REMOVED', 7)
		stub.fire('QUEST_LOG_UPDATE')
		stub.advance(2)
		emit(#summaries())
	"#
	));
	assert_eq!(out[0], 0, "wait for the final loot receipt");
	assert_eq!(out[1], json!(["Polestar: Candle complete · 4% observed (2/50) · 28% expected · 1:15 elapsed"]));
	assert_eq!(out[2], 1, "hand-in and abandonment do not add another summary");
}

#[test]
fn completion_expected_rate_requires_a_reference_for_every_observation() {
	let out = run(&format!(
		r#"{LOOT}
		local chances = {{ [257] = 20 }}
		Polestar.QuestDB.GetDropChance = function(id, npc)
			assert(id == 950)
			return chances[npc]
		end
		local function finish()
			stub.fire('QUEST_TURNED_IN', 7)
			stub.advance(2, 2)
			local last = stub.messages[#stub.messages] or ''
			emit(last:gsub('|c%x%x%x%x%x%x%x%x', ''):gsub('|r', ''))
			q.log[7] = nil
			stub.fire('QUEST_REMOVED', 7)
		end
		list(true)
		stub.fire('PARTY_KILL', 'Player-0-1', mob(257, 1))
		stub.fire('PARTY_KILL', 'Player-0-1', mob(80, 2))
		finish()
		chances[80] = 60
		list(true)
		Polestar.CharState().questDrops = {{ [7] = {{ [950] = {{
			mobs = {{}}, samples = 0, history = {{}}, total = 0,
			killYield = {{ kills = 1, items = 1, history = {{ {{ 1, 1 }} }} }},
		}} }} }}
		stub.fire('PARTY_KILL', 'Player-0-1', mob(257, 3))
		finish()
		list(true)
		local a, b = mob(257, 4), mob(80, 5)
		stub.fire('UNIT_DIED', a)
		stub.fire('UNIT_DIED', b)
		sample({{ item(950, a), item(951, b) }}, false)
		finish()
	"#
	));
	assert_eq!(out[0], "Polestar: Candle complete · 0% observed (0/2) · 0:00 elapsed");
	assert_eq!(out[1], "Polestar: Candle complete · 50% observed (1/2) · 0:00 elapsed");
	let confirmed = out[2].as_str().unwrap();
	assert!(confirmed.starts_with("Polestar: Candle complete · 50% confirmed (1/2) · 40% expected · "), "{confirmed}");
}

#[test]
fn run_rate_uses_retained_kills_and_the_prior_cumulative_total() {
	let out = run(&format!(
		r#"{LOOT}
		list(true)
		local history = {{}}
		for kill = 6, 53 do history[#history + 1] = {{ kill, kill == 53 and 5 or 2 }} end
		Polestar.CharState().questDrops = {{ [7] = {{ [950] = {{
			mobs = {{}}, samples = 0, history = {{}}, total = 0,
			killYield = {{ kills = 53, items = 5, history = history, before = 2 }},
		}} }} }}
		local row = B.rows[2]
		row:GetScript('OnEnter')(row)
		emit(table.concat(tooltipText(), '\n'))
	"#
	));
	let tip = out[0].as_str().unwrap();
	assert!(tip.contains("Recent run (all mobs): 2% (1/48)"), "{tip}");
	assert!(tip.contains("Next drop: ~48 more kills on average"), "{tip}");
}

#[test]
fn the_chart_and_wrapped_text_fit_the_tooltip_without_using_the_game_tooltip() {
	let out = run(&format!(
		r#"{LOOT}
		LOOT_ITEM_SELF = "You receive loot: %s."
		list(true)
		grouped = true
		GameTooltip_InsertFrame = function() error('chart must not use the game tooltip') end
		stub.fire('PARTY_KILL', 'Player-0-2', mob(257, 1))
		stub.fire('CHAT_MSG_LOOT', "You receive loot: |Hitem:950:0|h[Candle]|h.")
		local row = B.rows[1]
		GameTooltip:SetOwner(row, "ANCHOR_RIGHT")
		GameTooltip:SetText("Previous target tooltip")
		GameTooltip:Show()
		q.combat(true)
		row:GetScript('OnEnter')(row)
		local chart, tip = tooltipChart(), PolestarTip
		local estimate = table.concat(tooltipText(), '\n'):find('Next drop: ~1 more kill on average', 1, true) ~= nil
		local _, parent, _, x, y = chart:GetPoint()
		local fits = parent == tip and x >= 0 and x + chart:GetWidth() < tip:GetWidth()
			and y < 0 and -y + chart:GetHeight() < tip:GetHeight()
		for _, line in ipairs(tip.Lines) do
			if line:IsShown() then
				local _, _, _, x, y = line:GetPoint()
				fits = fits and x + line:GetWidth() < tip:GetWidth() and -y + line:GetStringHeight() < -select(5, chart:GetPoint())
			end
		end
		local source = tip.psOwner == row and not GameTooltip:IsShown()
		row:GetScript('OnLeave')(row)
		local hidden = not tip:IsShown()
		q.combat(false)
		set('targetDropStats', false)
		row:GetScript('OnEnter')(row)
		emit({{ fits, estimate, source, hidden, GameTooltip:GetOwner() == row and GameTooltip:IsShown(), not tip:IsShown() }})
	"#
	));
	assert_eq!(out[0], json!([true, true, true, true, true, true]));
}

#[test]
fn solo_nearby_quest_loot_receipts_show_the_item_count_before_the_first_kill() {
	let out = run(&format!(
		r#"{LOOT}
		LOOT_ITEM_SELF = "You receive loot: %s."
		q.log[606] = true
		set('targetDropStats', true)
		local target = {{ t = 'collect', quest = 606, item = 3919, itemName = 'Mistvale Giblets',
			status = 'active', step = 9, index = 1, progress = {{ kind = 'count', cur = 0, max = 5 }},
			fromNpcs = {{ {{ npc = 1557, npcName = 'Elder Mistvale Gorilla' }} }} }}
		local active = true
		q.Engine.GetWhileHereList = function() return active and {{ target }} or {{}} end
		q.Engine.AlongGoal = function() return target end
		q.Engine.GetWaypoint = function() return {{ stepIndex = 9, goalIndex = 1 }} end
		q.step({{ {{ t = 'turnin', quest = 7, npc = 197, npcName = 'Marshal McBride' }} }})
		local row = B.rows[1]
		local guid = mob(1557, 1)
		stub.fire('UNIT_DIED', guid)
		sample({{ {{ id = 3919, sources = {{}} }} }}, true)
		local receipt = "You receive loot: |Hitem:3919:0|h[Mistvale Giblets]|h."
		local function receive(line)
			stub.fire('CHAT_MSG_LOOT', receipt, '', '', '', '', '', 0, 0, '', 0, line)
		end
		receive(17)
		receive(17)
		row:GetScript('OnEnter')(row)
		local first = table.concat(tooltipText(), '\n')
		local firstChart = tooltipChart() ~= nil
		row:GetScript('OnLeave')(row)
		active = false
		Polestar.Fire('WHILE_HERE_CHANGED')
		stub.runTimers()
		receive(18)
		active = true
		Polestar.Fire('WHILE_HERE_CHANGED')
		stub.runTimers()
		stub.fire('PARTY_KILL', 'Player-0-1', mob(1557, 2))
		row:GetScript('OnEnter')(row)
		emit({{ first, firstChart, rate(row), table.concat(tooltipText(), '\n'), tooltipChart() ~= nil }})
	"#
	));
	let first = out[0][0].as_str().unwrap();
	assert!(first.contains("Items collected: 1"), "{first}");
	assert_eq!(out[0][1], false, "receipt alone cannot establish a kill or corpse sample");
	assert_eq!(out[0][2], "", "no source means no per-mob sample");
	let after = out[0][3].as_str().unwrap();
	assert!(after.contains("Items collected: 2"), "{after}");
	assert!(after.contains("Your run (all mobs): 0% (0/1)"), "receipts preceded the first observed kill: {after}");
	assert_eq!(out[0][4], true);
}

#[test]
fn reopening_a_partial_window_cannot_turn_missing_loot_into_a_miss() {
	let out = run(&format!(
		r#"{LOOT}
		list(true)
		grouped = true
		local a, b = mob(257, 1), mob(257, 2)
		rights[a], rights[b] = 'mine', 'mine'
		stub.fire('UNIT_DIED', a)
		entries = {{ item(950, a), item(951, a) }}
		LootSlot(1)
		stub.fire('LOOT_READY', true)
		stub.fire('LOOT_CLOSED')
		sample({{ item(951, a) }}, false)
		emit(rate(B.rows[1]))
		stub.fire('UNIT_DIED', b)
		sample({{ item(951, b) }}, false)
		emit(rate(B.rows[1]))
	"#
	));
	assert_eq!(out, json!(["", "0% (0/1)"]).as_array().unwrap().to_vec());
}

#[test]
fn a_manual_open_can_retry_a_snapshot_with_a_temporarily_unreadable_link() {
	let out = run(&format!(
		r#"{LOOT}
		list(true)
		local a, b, c = mob(257, 1), mob(257, 2), mob(257, 3)
		for _, guid in ipairs({{ a, b, c }}) do stub.fire('UNIT_DIED', guid) end
		entries = {{ item(950, a, 2) }}
		entries[1].linkUnavailable = true
		stub.fire('LOOT_READY', false)
		emit(rate(B.rows[1]))
		entries[1].linkUnavailable = false
		stub.fire('LOOT_OPENED', false, false)
		stub.fire('LOOT_READY', false)
		stub.fire('LOOT_CLOSED')
		emit(rate(B.rows[1]))
		entries = {{ item(950, b), item(951, b) }}
		entries[2].linkUnavailable = true
		stub.fire('LOOT_READY', false)
		LootSlot(1)
		entries = {{ item(951, b) }}
		stub.fire('LOOT_OPENED', false, false)
		stub.fire('LOOT_CLOSED')
		emit(rate(B.rows[1]))
		sample({{ item(951, b) }}, false)
		emit(rate(B.rows[1]))
		sample({{ item(951, c) }}, false)
		emit(rate(B.rows[1]))
	"#
	));
	assert_eq!(out, json!(["", "100% (1/1)", "100% (1/1)", "100% (1/1)", "50% (1/2)"]).as_array().unwrap().to_vec());
}

#[test]
fn zero_slot_kills_unidentified_sources_and_non_corpse_loot_do_not_count() {
	let out = run(&format!(
		r#"{LOOT}
		list(true)
		local a, b, c = mob(257, 1), mob(257, 2), mob(257, 3)
		for _, guid in ipairs({{ a, b, c }}) do stub.fire('UNIT_DIED', guid) end
		sample({{}}, false)
		sample({{ item(951, a), {{ id = 950, sources = {{}} }} }}, false)
		sample({{ item(951, mob(257, 4)) }}, false)
		stub.fire('UNIT_SPELLCAST_SUCCEEDED', 'player', 'cast', 8613)
		sample({{ item(951, b) }}, false)
		emit(rate(B.rows[1]))
		stub.advance(2)
		entries = {{ item(951, c) }}
		stub.fire('LOOT_OPENED', false, false)
		stub.fire('LOOT_CLOSED')
		emit(rate(B.rows[1]))
	"#
	));
	assert_eq!(out, json!(["", "0% (0/1)"]).as_array().unwrap().to_vec());
}

#[test]
fn compact_and_folded_rows_keep_progress_and_their_secure_actions() {
	let out = run(&format!(
		r#"{LOOT}
		list(true)
		grouped = true
		stub.fire('GROUP_ROSTER_UPDATE')
		stub.runTimers()
		local a, b = mob(257, 1), mob(80, 2)
		for _, guid in ipairs({{ a, b }}) do
			rights[guid] = 'mine'
			stub.fire('UNIT_DIED', guid)
		end
		local row = B.rows[1]
		local left, right = row:GetAttribute('macrotext'), row:GetAttribute('macrotext2')
		sample({{ item(951, a) }}, false)
		stub.advance(4)
		sample({{ item(950, b, 2) }}, false)
		stub.advance(6)
		local c = mob(80, 3)
		rights[c] = 'mine'
		stub.fire('UNIT_DIED', c)
		sample({{ item(951, c) }}, false)
		for _, style in ipairs({{ 'slim', 'names', 'column', 'strip', 'full' }}) do
			set('targetListStyle', style)
			emit({{ style, rate(row), row.Count:GetText(), left == row:GetAttribute('macrotext'), right == row:GetAttribute('macrotext2') }})
		end
		B.anchor:GetScript('OnClick')(B.anchor, 'LeftButton')
		row:GetScript('OnEnter')(row)
		local tip = table.concat(tooltipText(), '\n')
		local marks, label = stripMarks()
		emit({{ rate(row), row.Count:GetText(), tip, marks, label }})
		set('targetDropStats', false)
		row:GetScript('OnLeave')(row)
		row:GetScript('OnEnter')(row)
		emit({{ rate(row), tooltipChart() == nil }})
	"#
	));
	assert_eq!(out[0], json!(["slim", "0% (0/1)", "5/12", true, true]));
	assert_eq!(out[1], json!(["names", "0% (0/1)", "5/12", true, true]));
	for i in 2..4 {
		assert_eq!(out[i][1], "");
		assert_eq!(out[i][2], "7");
		assert_eq!(out[i][3], true);
		assert_eq!(out[i][4], true);
	}
	assert_eq!(out[4], json!(["full", "0% (0/1)", "5/12", true, true]));
	assert_eq!(out[5][0], "");
	assert_eq!(out[5][1], "5/12");
	let tip = out[5][2].as_str().unwrap();
	assert!(tip.contains("Kobold Worker  0% (0/1)") && tip.contains("Kobold Laborer  50% (1/2)"));
	assert!(tip.contains("Confirmed (all mobs): 33% (1/3)"));
	assert_eq!(out[5][3], "-+-");
	assert_eq!(out[5][4], "Recent confirmed loot (3)");
	assert_eq!(out[6], json!(["", true]));
}

#[test]
fn observed_rates_follow_reference_chances_as_they_arrive_and_preserve_neutral_ties() {
	let out = run(&format!(
		r#"{LOOT}
		list(true)
		local a, b, c = mob(257, 1), mob(257, 2), mob(80, 3)
		for _, guid in ipairs({{ a, b, c }}) do stub.fire('UNIT_DIED', guid) end
		sample({{ item(950, a), item(951, b), item(951, c) }}, false)
		local worker, laborer = B.rows[1], B.rows[2]
		local function hasTone(row, tone)
			local r, g, b = row.Drop:GetTextColor()
			local er, eg, eb = Polestar.Theme.Color(tone)
			return r == er and g == eg and b == eb
		end
		emit({{ hasTone(worker, 'textDim'), hasTone(laborer, 'textDim') }})
		local workerChance = 40
		Polestar.QuestDB.GetObjectiveMobs = function()
			return {{ 'Kobold Worker', 'Kobold Laborer' }},
				{{ {{ id = 257, chance = workerChance }}, {{ id = 80, chance = 32.4 }} }}
		end
		Polestar.Fire('QUESTDB_LOADED')
		stub.runTimers()
		emit({{ hasTone(worker, 'success'), hasTone(laborer, 'danger'), rate(worker), rate(laborer) }})
		worker:GetScript('OnEnter')(worker)
		local ok = '|c' .. Polestar.Theme.Hex('success') .. '50% (1/2)|r'
		local bad = '|c' .. Polestar.Theme.Hex('danger') .. '0% (0/1)|r'
		emit({{ tooltipText()[2], table.concat(tooltipText(), '\n'):find(ok, 1, true) ~= nil }})
		worker:GetScript('OnLeave')(worker)
		B.anchor:GetScript('OnClick')(B.anchor, 'LeftButton')
		worker:GetScript('OnEnter')(worker)
		local tip = table.concat(tooltipText(), '\n')
		emit({{ tip:find(ok, 1, true) ~= nil, tip:find(bad, 1, true) ~= nil,
			tip:find('Confirmed (all mobs): 33% (1/3)', 1, true) ~= nil }})
		worker:GetScript('OnLeave')(worker)
		B.anchor:GetScript('OnClick')(B.anchor, 'LeftButton')
		workerChance = 50
		Polestar.Fire('QUESTDB_LOADED')
		stub.runTimers()
		emit(hasTone(worker, 'textDim'))
	"#
	));
	assert_eq!(out[0], json!([true, true]));
	assert_eq!(out[1], json!([true, true, "50% (1/2)", "0% (0/1)"]));
	assert_eq!(out[2], json!(["Candle · 40% · 5/12", true]));
	assert_eq!(out[3], json!([true, true, true]));
	assert_eq!(out[4], true);
}

#[test]
fn loot_strip_shows_only_the_last_twenty_kills_and_hides_unused_marks() {
	let out = run(&format!(
		r#"{LOOT}
		list(true)
		local history = {{}}
		for i = 1, 25 do history[i] = {{ i, i < 10 and 1 or i < 25 and 2 or 3 }} end
		local saved = {{ mobs = {{}}, samples = 0, history = {{}}, total = 0,
			killYield = {{ kills = 25, items = 3, history = history }} }}
		Polestar.CharState().questDrops = {{ [7] = {{ [950] = saved }} }}
		local row = B.rows[1]
		local function hover()
			row:GetScript('OnEnter')(row)
			local marks, label = stripMarks()
			row:GetScript('OnLeave')(row)
			emit({{ marks, label }})
		end
		hover()
		saved.killYield = {{ kills = 1, items = 1, history = {{ {{ 1, 1 }} }} }}
		hover()
	"#
	));
	assert_eq!(out[0], json!(["----+--------------+", "Recent kills (20)"]));
	assert_eq!(out[1], json!(["+", "Recent kills (1)"]));
}
