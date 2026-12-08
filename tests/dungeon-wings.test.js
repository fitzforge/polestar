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
