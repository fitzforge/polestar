'use strict';
const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('a shared dungeon map keeps the instance key while its roster follows the chosen entrance', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'], addons: ['Polestar'], login: true,
		script: `
			local p, c = Polestar, Polestar.Compat
			local d = p.Dungeons
			d.Register("meta", {schema = 3})
			d.Register("dungeon", {
				["scarlet-monastery"] = {map=189}, stratholme = {map=329}, ["blackrock-spire"] = {map=229},
			}, {
				["scarlet-monastery"] = 'return {bosses={{order=1,npc=3975,name="Herod"},{order=2,npc=3974,name="Houndmaster Loksey"}}}',
				stratholme = 'return {bosses={{order=1,npc=10813},{order=2,npc=10440}}}',
				["blackrock-spire"] = 'return {bosses={}}',
			})
			local inside, map, point, room
			c.IsInInstance = function() return inside, inside and "party" end
			c.GetInstanceMapID = function() return map end
			c.GetZoneText = function() return nil, room end
			c.GetPlayerMapPosition = function() if point then return point.map, point.x, point.y end end
			c.GetPlayerUnitPosition = function() return 0, 0, point and point.z end
			c.MapToWorld = function(id,x,y) return id,x*45,y*45 end
			local function enter(id, entrance, subzone)
				inside, map, point, room = nil, nil, entrance, nil
				d.Run.Check("PLAYER_ENTERING_WORLD")
				p.CharState().dungeonRun = nil
				stub.fire("LOADING_SCREEN_ENABLED")
				inside, map, room = true, id, subzone
				d.Run.Check("PLAYER_ENTERING_WORLD")
			end
			for _, wing in ipairs(d.Wings("scarlet-monastery")) do
				enter(189, wing.entrance)
				emit(d.Run.ViewKey())
			end
			emit(d.Run.Key())
			enter(329, d.Get("stratholme/living").entrance)
			emit({d.Run.ViewKey(),d.Bosses(d.Run.ViewKey())[1].npc,d.Bosses(d.Run.ViewKey())[2].object})
			enter(329, d.Get("stratholme/undead").entrance)
			emit({d.Run.ViewKey(), #d.Bosses(d.Run.ViewKey()), d.Bosses(d.Run.ViewKey())[1].npc})
			enter(229, nil, "Hordemar City")
			emit(d.Run.ViewKey())
			room = "Hall of Binding"
			stub.fire("ZONE_CHANGED")
			emit(d.Run.ViewKey())
			p.Fire("GUIDE_PLACED", "lookup/pickup/blackrock-spire/upper")
			emit(p.CharState().dungeonRun.gone == true)
		`,
	});
	assert.deepEqual(emitted, [
		'scarlet-monastery/graveyard', 'scarlet-monastery/library', 'scarlet-monastery/armory', 'scarlet-monastery/cathedral',
		'scarlet-monastery', ['stratholme/living', 10813, 181083], ['stratholme/undead', 1, 10440],
		'blackrock-spire/lower', 'blackrock-spire/upper', false,
	]);
});

test('the browser lists real wings, while routes and alternate doors keep one card per instance', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'], addons: ['Polestar'], login: true,
		script: `
			local d = Polestar.Dungeons
			d.Register("meta", {schema=3})
			local summaries, pages = {}, {}
			for k in pairs(d.WingData) do
				summaries[k], pages[k] = {name=k, minLevel=30, maxLevel=60}, "return {}"
			end
			summaries["blackrock-spire"].name = "Blackrock Spire"
			summaries["scarlet-monastery"].name = "Scarlet Monastery"
			summaries["dire-maul"].name = "Dire Maul"
			pages["blackrock-depths"] = "return {bosses={{order=4,npc=9018},{order=44,encounter=230},{order=55,encounter=2791}}}"
			pages["blackrock-spire"] = "return {quests={{id=5047}},bosses={{npc=10363,order=13},{npc=16042,order=14},{npc=9816,order=10}}}"
			d.Register("dungeon", summaries, pages)
			local seen = {}
			for _, row in ipairs(d.List(true)) do
				seen[row.key] = true
				local level = d.BestAt(row.key)
				assert(level >= row.minLevel and level <= row.maxLevel, row.key)
			end
			emit({#d.List(), #d.List(true), seen.maraudon, seen.uldaman, seen["blackrock-depths"], seen.gnomeregan,
				seen["dire-maul/north"], not seen["dire-maul/tribute"], not seen["blackrock-spire"]})
			emit({d.Find("UBRS"), d.Find("SM Lib"), d.Find("Dire Maul: East"), d.Find("scarlet-monastery/armory")})
			local upper = d.Get("blackrock-spire/upper")
			assert(upper.entrance.z == 286 and upper.entrance == d.EntranceFor("blackrock-spire/lower"))
			local bosses = d.Bosses(upper.key)
			emit({upper.name, upper.players, upper.quests.A, bosses[1].order, bosses[3].order, bosses[2].role})
			emit({d.Bosses("blackrock-depths/arena")[1].order,d.Bosses("blackrock-depths/emperor")[1].order})
		`,
	});
	assert.deepEqual(emitted, [
		[8, 15, true, true, true, true, true, true, true],
		['blackrock-spire/upper', 'scarlet-monastery/library', 'dire-maul/east', 'scarlet-monastery/armory'],
		['Upper Blackrock Spire', 10, 1, 10, 13, 'event'], [44, 55],
	]);
});

test('room and encounter evidence correct portal guesses, while shared objectives keep their original indices', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'], addons: ['Polestar'], login: true,
		script: `
			local d, c = Polestar.Dungeons, Polestar.Compat
			d.Register("meta", {schema=3})
			d.Register("dungeon", {["scarlet-monastery"]={map=189},["dire-maul"]={map=429},stratholme={map=329}}, {
				["scarlet-monastery"] = 'return {quests={{id=1048,objectives={{k="kill",id=3977},{k="kill",id=3976},{k="kill",id=3975},{k="kill",id=3974}}}},bosses={{order=3,npc=3974,name="Loksey",encounter=446},{order=16,object=424373}}}',
				["dire-maul"] = 'return {}',
				stratholme = 'return {quests={{id=5213}},bosses={{order=1,npc=10813},{order=13,npc=10440,encounter=484},{order=19,npc=10809,encounter=2800}}}',
			})
			local map, room, uiMap = 189, "Chapel Gardens"
			c.IsInInstance = function() return map ~= nil, "party" end
			c.GetInstanceMapID = function() return map end
			c.GetZoneText = function() return nil, room end
			C_Map.GetBestMapForUnit = function() return uiMap end
			c.IsOnQuest = function(id) return id == 1048 or id == 5213 end
			c.GetLogQuests = function() return {1048} end
			c.GetQuestObjectives = function() return {{text="One"},{text="Two"},{text="Three"},{text="Four",numFulfilled=1}} end
			d.Run.Check("PLAYER_ENTERING_WORLD")
			emit(d.Run.ViewKey())
			uiMap = 303
			stub.fire("ZONE_CHANGED")
			emit(d.Run.ViewKey())
			assert(d.Bosses(d.Run.ViewKey())[2].object == 424373)
			local lines = d.Run.Model().quests[1].objectives
			emit({#lines,lines[1].text,lines[1].boss,lines[1].cur})
			d.Run.OverrideView("scarlet-monastery")
			emit(#d.Run.Model().quests[1].objectives)
			map, room, uiMap = 429, "Warpwood Quarter", nil
			d.Run.Check("PLAYER_ENTERING_WORLD")
			emit(d.Run.ViewKey())
			map, room = 329, "Market Row"
			d.Run.Check("PLAYER_ENTERING_WORLD")
			emit(d.Run.ViewKey())
			stub.fire("ENCOUNTER_END",2800,nil,nil,nil,1)
			emit(d.Run.ViewKey())
			map = nil
			d.Run.Check("PLAYER_ENTERING_WORLD")
			emit(not not d.Run.BackIn("stratholme"))
			map, room = 329, "The Gauntlet"
			d.Run.Check("PLAYER_ENTERING_WORLD")
			stub.fire("ENCOUNTER_END",484,nil,nil,nil,1)
			map = nil
			d.Run.Check("PLAYER_ENTERING_WORLD")
			emit(not not d.Run.BackIn("stratholme"))
		`,
	});
	assert.deepEqual(emitted, [
		'scarlet-monastery/cathedral', 'scarlet-monastery/library', [1, 'Four', 'Loksey', 1], 4,
		'dire-maul/east', 'stratholme/living', 'stratholme/undead', true, false,
	]);
});

test('the hub picks individual wings, keeps old whole-instance picks and leaves shared portals unfiltered', () => {
	const { emitted } = runAddon({
		stubs: ['stub_ui.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Core.xml', 'Theme/Theme.xml', 'Gear/Gear.xml', 'Lookup/Lookup.xml', 'Dungeons/Dungeons.xml', 'UI/UI.xml'] }],
		script: `
			uistub.install()
			stub.login()
			local d, ds = Polestar.Dungeons, Polestar.UI.DungeonsSection
			d.Register("meta", {schema=3})
			d.Register("dungeon", {
				["scarlet-monastery"]={name="Scarlet Monastery",map=189,minLevel=30,maxLevel=46},
				["blackrock-depths"]={name="Blackrock Depths",map=230,minLevel=52,maxLevel=60},
			}, {
				["scarlet-monastery"]='return {bosses={{order=5,npc=3975,name="Herod",loot={19}}}}',
				["blackrock-depths"]='return {}',
			})
			d.Open()
			ds.SetBand("all")
			emit(ds.Shown().cards)
			ds.Pick("scarlet-monastery",true)
			emit(ds.Picked())
			ds.Pick("scarlet-monastery/library",false)
			emit(ds.Picked())
			ds.Open("scarlet-monastery/armory")
			ds.SetTab("bosses")
			emit({ds.bossRows[1].Num:GetText(),ds.bossRows[1].Name:GetText(),d.SelectedWing("scarlet-monastery")})
			d.Open(d.Find("SM Lib"))
			emit({ds.Page(),d.SelectedWing("scarlet-monastery")})
			ds.Open("blackrock-depths")
			local _,_,pg = ds.Frames()
			d.GuideTo = function(key) emit({key,d.EntranceFor(key).z}) end
			ds.GuideThere(pg.Go)
			d.ShowOnMap = function(key) emit(key) end
			ds.ShowOnMap(pg.MapBtn)
			emit({ds.Page(),not d.SelectedWing("blackrock-depths")})
		`,
	});
	assert.deepEqual(emitted, [
		5, ['scarlet-monastery'], ['scarlet-monastery/graveyard', 'scarlet-monastery/armory', 'scarlet-monastery/cathedral'],
		['1', 'Herod', 'scarlet-monastery/armory'], ['scarlet-monastery/library', 'scarlet-monastery/library'],
		['blackrock-depths', 167], 'blackrock-depths', ['blackrock-depths', true],
	]);
});

test('a quest item drops inside the parent instance and only in the matching wing', () => {
	const { emitted } = runAddon({
		stubs: ['stub_world.lua'], addons: ['Polestar'], login: true,
		script: `
			local d, c = Polestar.Dungeons, Polestar.Codex
			c.Item = function() return {sources={{type="drop",npc=1},{type="drop",npc=2}}} end
			c.Npc = function(id) return {instance="stratholme",wing=id==1 and "live" or "undead"} end
			local quest = {start={kind="item",id=3}}
			for _,key in ipairs({"stratholme","stratholme/living","stratholme/undead"}) do
				local drops = d.StartDrops(key,quest,{}).inside
				emit({#drops,drops[1] and drops[1].id})
			end
		`,
	});
	assert.deepEqual(emitted, [[2, 1], [1, 1], [1, 2]]);
});
