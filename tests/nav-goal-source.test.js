'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { runAddon, ROOT } = require('./helpers/lua');
const { navFiles } = require('../tools/lib/nav/eval/run');

test('a moving origin keeps its native grid parents on a second portal and on graph budget exhaustion', () => {
	const files = navFiles(path.join(ROOT, 'addon/Polestar_Nav'));
	const { emitted } = runAddon({ stubs: ['stub_encoding.lua'], addons: [{ name: 'Polestar_Nav', files }], script: `
local P = Polestar_NavEngine
local frames = {}
P.after = function(f) frames[#frames+1] = f end
P.budget = math.huge
local goal = {x=-9978,y=214,z=30.456078186035}
for _, mode in ipairs({"ordinary", "resume", "fallback"}) do
	P.ClearCaches()
	P.goalReverseLimit, P.goalForwardLimit = 64, mode == "fallback" and 0 or 1400
	local opts = {profile="Alliance",style="balanced",goalSearch=mode ~= "ordinary" and {} or nil}
	for i, from in ipairs({{x=-9434,y=22,z=58}, {x=-9409,y=17.83333333,z=60}}) do
		P.Find(0,from,goal,function(line,cost,job)
			assert(line, tostring(cost))
			if i==2 then
				local vertices = {}
				for j,p in ipairs(line) do vertices[j] = {p.x,p.y,p.z,p.rideFrom~=nil} end
				emit({line=vertices, cost=cost, yards=job.yards, probes=job.goalLazyProbes or 0, hit=job.goalLazyHit or false})
			end
		end,opts)
		while #frames>0 do table.remove(frames,1)() end
	end
end` });
	assert.equal(emitted.length, 3);
	const [ordinary, resumed, fallback] = emitted;
	assert.ok(resumed.hit && resumed.probes >= 2);
	assert.ok(!fallback.hit && fallback.probes > 0);
	for (const result of [resumed, fallback]) {
		assert.deepEqual(result.line, ordinary.line);
		assert.equal(result.cost, ordinary.cost);
		assert.equal(result.yards, ordinary.yards);
	}
});
