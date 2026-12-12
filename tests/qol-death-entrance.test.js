'use strict';
// Death helper dungeon entrance floor (addon/Polestar/QoL/Death.lua):
// #6210: releasing outside a dungeon whose entrance sits inside a cave or below
// ground level must preserve entrance.z on Death.EntranceOf, advice.corpseZ,
// and the Nav.Hold target.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { runAddon } = require('./helpers/lua');

test('#6210: Death.Update passes dungeon entrance.z through to Nav.Hold', () => {
	const [out] = runAddon({
		stubs: ['stub_world.lua'],
		addons: ['Polestar'],
		login: true,
		script: `
local inInstance, instanceID, ghost = true, 2974, false
Polestar.Compat.IsInInstance = function()
	if inInstance then return true, "party" end
	return false, "none"
end
Polestar.Compat.GetInstanceMapID = function() return inInstance and instanceID or nil end
GetInstanceInfo = function() return inInstance and "Blackmaw Hold" or nil end
UnitIsGhost = function() return ghost end
UnitIsDeadOrGhost = function() return ghost end
C_DeathInfo = { GetCorpseMapPosition = function() return nil end }
Polestar.Compat.MapToWorld = function(m, px, py)
	if m == 1447 then return 1, (px or 0) * 10, (py or 0) * 10 end
end
Polestar.Compat.GetPlayerWorldPosition = function() return 1, 544, 240 end
Polestar.Compat.GetPlayerInfo = function() return { level = 59 } end

local C = Polestar.Codex
C.IsLoaded = function() return true end
C.Each = function(kind, fn) if kind == "instance" then fn("blackmaw-hold") end end
C.Instance = function(key)
	if key == "blackmaw-hold" then
		return { name = "Blackmaw Hold", map = 2974, entrance = { map = 1447, x = 35, y = 23.5, z = 166 } }
	end
end

local held
Polestar.Nav.Hold = function(map, x, y, label, f, z)
	held = { map = map, x = x, y = y, label = label, f = f, z = z }
	return true
end

stub.fire("PLAYER_DEAD")
inInstance, ghost = false, true
local advice = Polestar.QoL.Death.Update()
local em, ex, ey, ename, ez = Polestar.QoL.Death.EntranceOf(2974)
emit({
	entrance = { map = em, x = ex, y = ey, name = ename, z = ez },
	corpseZ = advice and advice.corpseZ,
	held = held,
})
`,
	}).emitted;
	assert.deepEqual(out.entrance, { map: 1447, x: 35, y: 23.5, name: 'Blackmaw Hold', z: 166 });
	assert.equal(out.corpseZ, 166);
	assert.deepEqual(out.held, { map: 1447, x: 35, y: 23.5, label: 'Blackmaw Hold (your corpse is inside)', z: 166 });
});
