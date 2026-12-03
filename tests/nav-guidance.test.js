'use strict';
// A display addon reads the arrow's sample, without taking over routing.

const assert = require('node:assert/strict');
const { test } = require('node:test');
const { runAddon } = require('./helpers/lua');

test('arrow guidance is opt-in and reports the native sample without changing its target', () => {
	const { emitted: [out] } = runAddon({
		stubs: ['stub_world.lua', 'stub_maps.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Core/Compat.lua', 'Nav/Nav.xml'] }],
		script: `
			local ns, nav = Polestar, Polestar.Nav
			local target = { label = "Test waypoint" }
			local sampled, state = 0, "travel"
			nav.GetTarget = function() return target end
			nav.HandedOff = function() return false end
			nav.TomTomArrowGuides = function() return false end
			nav.Sample = function()
				sampled = sampled + 1
				return state, 55, 1.25
			end
			ns.Set("nav.arrow", true)
			ns.Set("nav.arrowToFollower", false)
			local before, reason = nav.API.Guidance()
			ns.Set("nav.arrowToFollower", true)
			local beforeBearing = sampled
			local bearing = nav.API.Guidance()
			local repeated = nav.API.Guidance()
			local sampleCalls = sampled - beforeBearing
			stub.advance(0.1)
			state = "arrived"
			local arrived = nav.API.Guidance()
			ns.Set("nav.arrow", false)
			local disabled = nav.API.Guidance()
			emit({ noOptIn = before == nil and reason == "opt-in", bearing = bearing,
				repeated = repeated and repeated.angle, arrived = arrived, disabled = disabled == nil,
				sampled = sampleCalls, unchanged = nav.GetTarget() == target })
		`,
	});
	assert.deepEqual(out, {
		noOptIn: true,
		bearing: { state: 'bearing', angle: 1.25, distance: 55, label: 'Test waypoint' },
		repeated: 1.25,
		arrived: { state: 'arrived', distance: 55, label: 'Test waypoint' },
		disabled: true,
		sampled: 1,
		unchanged: true,
	});
});
