'use strict';
// Settings > Guide window > Super compact > Order (W.Order, ui.minimalOrder): one line per part under the label,
// moved by its arrows or dragged to its place; off while super compact is.
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

const ALL = ['Core/Core.xml', 'Theme/Theme.xml', 'Nav/Nav.xml', 'Quests/Quests.xml', 'Gear/Gear.xml', 'Maps/Maps.xml',
	'QoL/QoL.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml', 'Rares/Rares.xml', 'Alts/Alts.xml'];

test('the Order row moves a part by its arrows and by a drag, and does nothing while super compact is off', () => {
	const out = runAddon({
		stubs: ['stub_world.lua', 'stub_ui.lua'],
		saved: { Polestar: 'PolestarDB = { settings = {}, optionsLayout = "grouped" }' },
		addons: [{ name: 'Polestar', files: ALL }],
		script: `Polestar.UI.LoadOptions()
			uistub.install()
			stub.login()
			local O = Polestar.UI.Options
			Polestar.Set("ui.optionsSize", { 1500, 900 })
			-- The row's own tab (it may move between tabs), with super compact on: off, its section may draw no rows.
			local spec
			for _, x in ipairs(O.AllControls()) do if x.key == "ui.minimalOrder" then spec = x end end
			assert(spec, "the Order control is registered")
			Polestar.Set("ui.minimal", true)
			Polestar.UI.ShowOptions()
			stub.advance(0.5)
			O.Grouped.Select("guidewindow", spec.tab or "")
			stub.advance(0.1)
			local row, lines
			local function find()
				row = nil
				for c, r in pairs(O.view.cache or {}) do
					if c.key == "ui.minimalOrder" then row = r end
				end
				assert(row, "the Order row on its tab")
				lines = row.psLineBy
			end
			find()
			local function names()
				local t = {}
				for _, k in ipairs(row.psOrder) do t[#t + 1] = row.psLineBy[k].Name:GetText() end
				return t
			end
			local function click(b) b:GetScript("OnClick")(b, "LeftButton") end
			local res = { first = names() }
			res.ends = { lines.otherTab.Up:IsEnabled(), lines.journey.Down:IsEnabled(), lines.notice.Up:IsEnabled() }
			-- Off while super compact is: a press on the row as it stood moves nothing.
			Polestar.Set("ui.minimal", false)
			stub.advance(0.1)
			click(lines.otherTab.Down)
			res.off = Polestar.Get("ui.minimalOrder")
			Polestar.Set("ui.minimal", true)
			stub.advance(0.1)
			find()
			click(lines.otherTab.Down)
			res.down = Polestar.Get("ui.minimalOrder")
			click(lines.journey.Up)
			res.up = Polestar.Get("ui.minimalOrder")
			res.shown = names()
			-- The notice dragged under the last line.
			local scale, last = row:GetEffectiveScale(), lines[row.psOrder[#row.psOrder]]
			lines.notice:GetScript("OnDragStart")(lines.notice)
			stub.cursor = { 100, (last:GetBottom() - 2) * scale }
			row:GetScript("OnUpdate")(row, 0.02)
			res.mark = row.psDrop:IsShown()
			lines.notice:GetScript("OnDragStop")(lines.notice)
			res.drag = Polestar.Get("ui.minimalOrder")
			res.markAfter = row.psDrop:IsShown()
			-- Right-click on the row: the default order.
			row:GetScript("OnClick")(row, "RightButton")
			res.reset = Polestar.Get("ui.minimalOrder")
			emit(res)`,
	}).emitted[0];
	assert.deepEqual(out.first, ['Other tab', 'Notices', 'The goal', "While you're here", 'Journey'], 'the default order, top to bottom');
	assert.deepEqual(out.ends, [false, false, true], 'no Up on the first line, no Down on the last');
	assert.equal(out.off, 'otherTab,notice,goal,here,journey', 'super compact off: nothing moves');
	assert.equal(out.down, 'notice,otherTab,goal,here,journey', 'Down moves the line one place down');
	assert.equal(out.up, 'notice,otherTab,goal,journey,here', 'Up moves the line one place up');
	assert.deepEqual(out.shown, ['Notices', 'Other tab', 'The goal', 'Journey', "While you're here"], 'the lines follow the setting');
	assert.equal(out.mark, true, 'a drag marks where the line lands');
	assert.equal(out.drag, 'otherTab,goal,journey,here,notice', 'dropped under the last line: it goes last');
	assert.equal(out.markAfter, false, 'the mark goes with the drop');
	assert.equal(out.reset, 'otherTab,notice,goal,here,journey', 'right-click: the default');
});
