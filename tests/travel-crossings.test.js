'use strict';
// Zone crossings in the toolchain (tools/lib/travel/crossings.js, `travel
// build`): validation of the crossings file with errors naming the entry,
// crossings learned from recordings (TravelData.lua), the local data addon
// Polestar_Travel built from the optional local crossings file, and that the
// addon planner routes through them.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const { spawnSync } = require('node:child_process');
const fs = require('node:fs');
const path = require('node:path');
const { buildTravel, writeTravel } = require('../tools/lib/travel/build');
const { validateCrossings, readCrossingsFile, crossingsLua } = require('../tools/lib/travel/crossings');
const { Frames } = require('../tools/lib/travel/geo');
const { planRoute, plannerLua } = require('../tools/lib/travel/route');
const { ROOT, runAddon } = require('./helpers/lua');
const { tmpdir } = require('./helpers/tmp');
const { quiet, fakeAddons } = require('./helpers/cli');
const { command } = require('./helpers/commands');
const [install, skipInstall] = command('install');
const [, skipTravel] = command('travel');

const FIX = path.join(__dirname, 'fixtures', 'travel');
const CROSSINGS = path.join(FIX, 'crossings.json');
const readFix = (f) => JSON.parse(fs.readFileSync(path.join(FIX, 'data', f), 'utf8'));
const frames = new Frames(readFix('map-frames.json').era, readFix('zones.json'));
const opts = (extra = {}) => ({
	dataDir: path.join(FIX, 'data'),
	recordingsDir: path.join(FIX, 'recordings'),
	sourcesDir: path.join(FIX, 'sources'),
	offline: true,
	shippedFile: null, // the fixture maps: no shipped crossings
	...extra,
});

test('validation names every malformed entry', () => {
	const end = (map, x, y, radius = 15, more = {}) => ({ map, x, y, radius, ...more });
	const doc = {
		schema: 1,
		color: 'red',
		crossings: [
			{ id: 'ok', a: end(1429, 32, 50), b: end(1453, 69, 85) },
			{ id: 'ok', a: end(1429, 32, 50), b: end(1453, 69, 85) }, // duplicate id
			{ id: 'no-radius', a: { map: 1429, x: 32, y: 50 }, b: end(1453, 69, 85) },
			{ id: 'huge-radius', a: end(1429, 32, 50, 500), b: end(1453, 69, 85) },
			{ id: 'off-map', a: end(1429, 32, 112), b: end(1453, 69, 85) },
			{ id: 'flagged-off-map', a: end(1429, 32, 50), b: end(1453, 69, 101, 15, { offMap: true }) },
			{ id: 'two-continents', a: end(1429, 32, 50), b: end(1413, 50, 50) },
			{ id: 'one-zone', a: end(1429, 32, 50), b: end(1429, 33, 50) },
			{ id: 'far-apart', a: end(1429, 10, 10), b: end(1453, 90, 90) },
			{ id: 'Bad Id', a: end(1429, 32, 50), b: end(1453, 69, 85) },
			{ id: 'colour-codes', a: end(1429, 32, 50), b: end(1453, 69, 85), ab: '|cffff0000Red|r' },
			{ id: 'unknown-map', a: end(4242, 32, 50), b: end(1453, 69, 85), oneway: true },
		],
		open: [{ a: 1436, b: 1429 }, { a: 1429, b: 1436 }, { a: 1436, b: 1413 }, { a: 1436, b: 1436 }],
		chains: [
			{ id: 'ok', nodes: [end(1436, 40, 75), end(1436, 39, 76)] },
			{ id: 'lonely', nodes: [end(1436, 40, 75)] },
			{ id: 'long-hop', nodes: [end(1436, 40, 75), end(1436, 80, 20)] },
			{ id: 'bad-open', open: 'sideways', nodes: [end(1436, 40, 75), end(1436, 39, 76)] },
		],
	};
	const { errors, crossings, open, chains } = validateCrossings(doc, frames);
	const expect = [
		'crossings file: unknown key "color"',
		'crossings[1] (ok): duplicate id "ok" (also crossings[0] (ok))',
		'crossings[2] (no-radius).a: radius (yards) is required',
		'crossings[3] (huge-radius).a: radius 500 outside 3-100 yd',
		'crossings[4] (off-map).a: y 112 outside 0-100 (set "offMap": true for a point past the map edge)',
		'crossings[6] (two-continents): the ends are on different continents (0, 1)',
		'crossings[7] (one-zone): both ends are in zone 1429; a crossing joins two zones',
		'crossings[9] (Bad Id): id "Bad Id" must be lower-case letters, digits and dashes',
		'crossings[10] (colour-codes).ab: caption has control characters or | escape codes',
		'crossings[11] (unknown-map): unknown key "oneway"',
		'crossings[11] (unknown-map).a: map 4242 is not a known uiMap id with a map frame',
		'open[1]: duplicate open pair 1429 / 1436',
		'open[2]: 1436 and 1413 are on different continents',
		'open[3]: a zone is not a pair with itself',
		'chains[0] (ok): duplicate id "ok" (also crossings[0] (ok))',
		'chains[1] (lonely): a chain needs at least 2 nodes',
		'chains[3] (bad-open): open must be "mouth" or "both"',
	];
	for (const e of expect) assert.ok(errors.includes(e), `missing error: ${e}\n${errors.join('\n')}`);
	assert.ok(errors.some((e) => /^crossings\[8\] \(far-apart\): the ends are \d+ yd apart \(more than 1000\)$/.test(e)), errors.join('\n'));
	assert.ok(errors.some((e) => /^chains\[2\] \(long-hop\): nodes 0 -> 1 are \d+ yd apart \(more than 600\)$/.test(e)), errors.join('\n'));
	assert.ok(!errors.some((e) => e.includes('flagged-off-map')), 'offMap: true allows a point past the edge');
	assert.deepEqual(crossings.map((c) => c.id), ['ok', 'ok', 'flagged-off-map', 'Bad Id', 'colour-codes']);
	assert.deepEqual(open.map((o) => [o.a, o.b]), [[1436, 1429]]);
	assert.deepEqual(chains.map((c) => c.id), ['ok', 'bad-open']);

	assert.deepEqual(validateCrossings({ crossings: {} }, frames).errors, ['crossings file: schema undefined (expected 1)', 'crossings file: crossings must be an array']);
});

test('a crossing end may give the height of the floor the walk to it ends on (z); TravelData.lua carries it', () => {
	const end = (map, x, y, more = {}) => ({ map, x, y, radius: 15, ...more });
	const doc = {
		schema: 1,
		crossings: [
			{ id: 'lift', a: end(1429, 32, 50, { z: 63.04 }), b: end(1453, 69, 85, { z: -44 }) },
			{ id: 'flat', a: end(1429, 32, 50), b: end(1453, 69, 85) },
			{ id: 'bad-z', a: end(1429, 32, 50, { z: 'high' }), b: end(1453, 69, 85) },
		],
	};
	const set = validateCrossings(doc, frames);
	assert.deepEqual(set.errors, ['crossings[2] (bad-z).a: z (the floor\'s height, yards) must be a number']);
	assert.deepEqual(set.crossings.map((c) => [c.id, c.a.z, c.b.z]), [['lift', 63, -44], ['flat', undefined, undefined]]);
	const lua = crossingsLua({ crossings: set.crossings, open: [], chains: [] }, frames, { complete: true, live: {} }).join('\n');
	assert.match(lua, /id = "lift", a = \{ map = 1429, c = 0, wx = [-\d.]+, wy = [-\d.]+, z = 63, r = 15 \}, b = \{ [^}]*, z = -44, r = 15 \}/);
	assert.match(lua, /id = "flat", a = \{ map = 1429, c = 0, wx = [-\d.]+, wy = [-\d.]+, r = 15 \}/);
});

test('a chain node may say nothing walkable lies above or below it (alone, #2224); TravelData.lua carries it', () => {
	const node = (x, y, z, more = {}) => ({ map: 1436, x, y, z, radius: 15, ...more });
	const doc = {
		schema: 1,
		chains: [
			{ id: 'hall', open: 'both', nodes: [node(40, 75, 60), node(39, 76, 61, { alone: true }), node(38, 77, 62)] },
			{ id: 'bad-alone', nodes: [node(40, 75, 60), node(39, 76, 61, { alone: 'yes' })] },
		],
	};
	const set = validateCrossings(doc, frames);
	assert.deepEqual(set.errors, ['chains[1] (bad-alone).nodes[1]: alone must be true or false']);
	assert.deepEqual(set.chains[0].nodes.map((n) => n.alone === true), [false, true, false]);
	const lua = crossingsLua({ crossings: [], open: [], chains: set.chains }, frames, { complete: true, live: {} }).join('\n');
	assert.match(lua, /z = 61, r = 15, alone = true \}/);
	assert.equal(lua.match(/alone = true/g).length, 1);
});

test('an area may give a height range (z): a place only the portals that land in it reach (#1970); TravelData.lua carries it', () => {
	const box = { x1: 35.78, y1: 77.67, x2: 40.24, y2: 83.8 };
	const doc = {
		schema: 1,
		areas: [
			{ id: 'chamber', name: 'Chamber', map: 1453, box, z: { min: 10, max: 50 } },
			{ id: 'flat', name: 'Flat', map: 1453, box: { x1: 10, y1: 10, x2: 20, y2: 20 } },
			{ id: 'bad-z', name: 'Bad', map: 1453, box, z: { min: 50, max: 10 } },
		],
	};
	const set = validateCrossings(doc, frames);
	assert.deepEqual(set.errors, ['areas[2] (bad-z): z must give min < max (yards)']);
	assert.deepEqual(set.areas.map((a) => [a.id, a.top, a.bottom, a.left, a.right, a.zmin, a.zmax]), [['chamber', -8975, -9030, 900, 840, 10, 50], ['flat', -8368.5, -8458.1, 1246.5, 1112.1, undefined, undefined]]);
	const lua = crossingsLua({ crossings: [], open: [], chains: [], areas: set.areas }, frames, { complete: true, live: {} }).join('\n');
	assert.match(lua, /\{ id = "chamber", name = "Chamber", map = 1453, c = 0, top = -8975, bottom = -9030, left = 900, right = 840, zmin = 10, zmax = 50 \},/);
	assert.match(lua, /\{ id = "flat", name = "Flat", map = 1453, c = 0, top = -8368.5, bottom = -8458.1, left = 1246.5, right = 1112.1 \},/);
});

test('Zephras Isle routes between Valanaar and the Rohashi Spires via portals (#1766)', () => {
	const live = { 2521: { c: 2991, top: 4956.25, bottom: 1247.917, left: 4231.25, right: -1331.25 } };
	const spires = JSON.parse(fs.readFileSync(path.join(ROOT, 'data', 'crossings.json'), 'utf8')).areas.find((a) => a.id === 'rohashi-spires');
	const base = { schema: 1, areas: [spires] };
	const crossingFrames = frames.withForever(live);
	const set = validateCrossings(base, crossingFrames);
	assert.deepEqual(set.errors, []);
	assert.deepEqual(
		validateCrossings({ ...base, areas: [{ ...spires, z: undefined }] }, crossingFrames).errors,
		['areas[0] (rohashi-spires): subzone must be a positive AreaTable id and requires z'],
	);
	const generated = crossingsLua(set, crossingFrames, { complete: true, live }).find((line) => line.includes('id = "rohashi-spires"'));
	assert.ok(fs.readFileSync(path.join(ROOT, 'addon', 'Polestar', 'Nav', 'TravelData.lua'), 'utf8').includes(generated));

	const { emitted: [routes] } = runAddon({ script: plannerLua() + `
		local N = ns.Nav
		local liveSubzone
		ns.Compat = {
			GetAreaName = function(id) return id == 16630 and "Localized Rohashi Spires" end,
			GetZoneText = function() return "Zephras Isle", liveSubzone end,
		}
		local function point(wx, wy, z)
			return { c = 2991, map = 2521, wx = wx, wy = wy, z = z, label = "Target" }
		end
		local function route(from, to, subzone)
			local p = point(from.wx, from.wy, from.z)
			liveSubzone = subzone
			p.target, p.faction, p.place = to, 1, N.travel.Inside(p.c, p.wx, p.wy)
			local steps = {}
			for _, leg in ipairs(N.PlanRoute(p) or {}) do
				steps[#steps + 1] = leg.transport and leg.transport.id or leg.kind
			end
			return steps
		end
		local inn = point(2263.6, 771.9)
		local shrine = point(3089.5, 584.5, 844.3)
		local landing = point(3079.8, 426.5)
		local terrace = point(2981.6, 54.9)
		local underSpires = point(3083.5, 393.1, 695)
		local down = route(terrace, inn, "Localized Rohashi Spires")
		local onSpires = N.travel.place
		local ground = route(underSpires, shrine, "Shrine of Akir")
		local leftSpires = N.travel.place == nil
		N.travel.Placed(shrine.c, shrine.wx, shrine.wy)
		liveSubzone = "Localized Rohashi Spires"
		local arrived = N.travel.Placed(landing.c, landing.wx + 4, landing.wy)
		liveSubzone = "Valanaar"
		local returned = N.travel.Placed(2991, 2000.7, 543.3)
		emit({
			up = route(inn, terrace),
			landing = route(inn, landing),
			down = down, onSpires = onSpires, leftSpires = leftSpires,
			ground = ground,
			groundGoal = route(shrine, underSpires),
			arrived = arrived, returned = returned,
		})
	` });
	assert.deepEqual(routes.up, ['walk', 'portal-rohashi-spires', 'walk']);
	assert.deepEqual(routes.landing, ['walk', 'portal-rohashi-spires', 'walk']);
	assert.deepEqual(routes.down, ['portal-valanaar', 'walk']);
	assert.equal(routes.onSpires, 'rohashi-spires');
	assert.equal(routes.leftSpires, true);
	assert.deepEqual(routes.ground, ['walk']);
	assert.deepEqual(routes.groundGoal, ['walk']);
	assert.equal(routes.arrived, true);
	assert.equal(routes.returned, true);
});

test('the crossings file is optional; a broken one stops the build with its errors', async () => {
	assert.equal(readCrossingsFile(path.join(FIX, 'missing.json'), frames), null);
	const dir = tmpdir('polestar-crossings-');
	try {
		const bad = path.join(dir, 'crossings.json');
		fs.writeFileSync(bad, JSON.stringify({ schema: 1, crossings: [{ id: 'x', a: { map: 1429, x: 1, y: 1 }, b: { map: 1453, x: 1, y: 1, radius: 10 } }] }));
		await assert.rejects(buildTravel(opts({ crossingsFile: bad })), /crossings\.json: 1 error\(s\)\n {2}crossings\[0\] \(x\)\.a: radius \(yards\) is required/);
		fs.writeFileSync(bad, '{ not json');
		await assert.rejects(buildTravel(opts({ crossingsFile: bad })), /crossings\.json: .*JSON/);
		const { travelAddon } = await buildTravel(opts());
		assert.equal(travelAddon, null, 'no local file next to the data: no Polestar_Travel');
	} finally {
		fs.rmSync(dir, { recursive: true, force: true });
	}
});

test('zone changes in recordings become crossings in TravelData.lua, which only refine full crossing data', async () => {
	const { travel, lua } = await buildTravel(opts());
	const rec = travel.crossings.recorded;
	assert.equal(rec.length, 1);
	assert.deepEqual([rec[0].id, rec[0].a.map, rec[0].b.map, rec[0].a.r, rec[0].sessions], ['recorded-1429-1436-1', 1429, 1436, 20, ['fixture-session']]);
	assert.ok(rec[0].a.x >= 0 && rec[0].a.x <= 100 && rec[0].b.y >= 0 && rec[0].b.y <= 100);
	assert.equal(travel.counts.recordedCrossings, 1);
	assert.match(lua, /N\.RegisterCrossings\(\{\n\tcomplete = false,/);
	assert.match(lua, /id = "recorded-1429-1436-1"/);
	assert.match(lua, /learned path nodes: continent, wx, wy, gateway \(1 = zone-border crossing\), uiMap/);
});

test('the local crossings file builds Polestar_Travel (never TravelData.lua), and the planner walks through it', { skip: skipTravel }, async () => {
	const dir = tmpdir('polestar-crossings-');
	try {
		const result = await buildTravel(opts({ crossingsFile: CROSSINGS }));
		assert.ok(!result.lua.includes('elwynn-stormwind') && !result.lua.includes('Test Cave'), 'local crossings stay out of TravelData.lua');
		const files = result.travelAddon;
		assert.deepEqual(Object.keys(files).sort(), ['Crossings.lua', 'Polestar_Travel.toc']);
		assert.match(files['Polestar_Travel.toc'], /^## Dependencies: Polestar$/m);
		assert.doesNotMatch(files['Polestar_Travel.toc'], /LoadOnDemand/);
		assert.match(files['Crossings.lua'], /local N = Polestar and Polestar\.Nav\nif not \(N and N\.RegisterCrossings\) then return end/);
		assert.match(files['Crossings.lua'], /complete = true,/);
		assert.deepEqual(result.localCounts, { 0: { crossings: 1, open: 1, chains: 1, chainNodes: 3 } });

		writeTravel(result, { jsonOut: path.join(dir, 'travel.json'), luaOut: path.join(dir, 'TravelData.lua'), travelAddonDir: path.join(dir, 'Polestar_Travel') });
		for (const f of ['map-frames.json', 'zones.json']) fs.copyFileSync(path.join(FIX, 'data', f), path.join(dir, f));
		const common = { dataDir: dir, travelLua: path.join(dir, 'TravelData.lua'), from: { map: 1436, x: 56, y: 47 }, to: { map: 1453, x: 60, y: 60 } };
		const plain = planRoute(common);
		const crossed = planRoute({ ...common, crossingsLua: path.join(dir, 'Polestar_Travel', 'Crossings.lua') });
		assert.deepEqual(plain.map((l) => l.label), ['Stormwind City 60, 60']);
		assert.deepEqual(crossed.map((l) => l.label), ['Enter Stormwind City', 'Enter Stormwind City', 'Stormwind City 60, 60'], 'Westfall -> Elwynn is open ground, then the gate');
		assert.deepEqual([crossed[0].radius, crossed[0].waypoint, crossed[0].to.map], [20, true, 1429]);
		const back = planRoute({ ...common, from: common.to, to: common.from, crossingsLua: path.join(dir, 'Polestar_Travel', 'Crossings.lua') });
		assert.deepEqual(back.map((l) => l.label), ['Leave Stormwind City', 'Leave Stormwind City', 'Westfall 56, 47']);
		const cave = planRoute({ ...common, to: { map: 1436, x: 38.3, y: 77.4 }, crossingsLua: path.join(dir, 'Polestar_Travel', 'Crossings.lua') });
		assert.deepEqual(cave.map((l) => l.label), ['Enter the cave', 'Follow the path', 'Westfall 38.3, 77.4']);

		// The CLI writes the addon where it is told and reports the counts.
		const cli = spawnSync(process.execPath, [
			path.join(ROOT, 'tools', 'polestar.js'), 'travel', 'build', '--offline', '--shipped', 'none', '--grid', 'none', '--data', path.join(FIX, 'data'), '--recordings', path.join(FIX, 'recordings'),
			'--sources', path.join(FIX, 'sources'), '--crossings', CROSSINGS, '--json', path.join(dir, 'cli.json'), '--lua', path.join(dir, 'Cli.lua'),
			'--travel-addon', path.join(dir, 'CliTravel'),
		], { encoding: 'utf8' });
		assert.equal(cli.status, 0, cli.stderr + cli.stdout);
		assert.match(cli.stdout, /local crossings, Eastern Kingdoms: 1 crossings, 1 open-ground pairs, 1 approach chains \(3 nodes\)/);
		assert.match(cli.stdout, /wrote .*CliTravel \(2 files, \d+ bytes; local use only, never packaged\)/);
		assert.equal(fs.readFileSync(path.join(dir, 'CliTravel', 'Crossings.lua'), 'utf8'), files['Crossings.lua']);
	} finally {
		fs.rmSync(dir, { recursive: true, force: true });
	}
});

test('Polestar_Travel installs when built and is never a release addon', { skip: skipInstall }, async () => {
	const { RELEASE_ADDONS, RELEASE_DATA_ADDONS } = require('../tools/lib/dsl/project');
	assert.ok(![...RELEASE_ADDONS, ...RELEASE_DATA_ADDONS].includes('Polestar_Travel'));
	const src = fakeAddons(tmpdir('polestar-crossings-'));
	const dest = tmpdir('polestar-crossings-');
	try {
		const before = await quiet(() => install.run(['--dest', dest, '--addons', src, '--dry-run'], {}));
		assert.match(before.out, /note: Polestar_Travel not built \(no Polestar_Travel\/Polestar_Travel\.toc\); skipping it/);
		fakeAddons(src, ['Polestar_Travel']);
		const after = await quiet(() => install.run(['--dest', dest, '--addons', src, '--dry-run'], {}));
		assert.match(after.out, /would add Polestar_Travel/);
	} finally {
		fs.rmSync(src, { recursive: true, force: true });
		fs.rmSync(dest, { recursive: true, force: true });
	}
});

// The optional local crossings file, when this checkout has one.
const LOCAL = path.join(ROOT, 'data', 'local', 'crossings.json');
const DATA = path.join(ROOT, 'data', 'forever');
test('the local crossings file passes validation', { skip: !(fs.existsSync(LOCAL) && fs.existsSync(path.join(DATA, 'map-frames.json'))) && 'no local crossings file' }, () => {
	const real = new Frames(JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8')).era, JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8')));
	const v = validateCrossings(JSON.parse(fs.readFileSync(LOCAL, 'utf8')), real);
	assert.deepEqual(v.errors, []);
	assert.ok(v.crossings.length > 0);
	console.log(`local crossings: ${v.crossings.length} crossings, ${v.open.length} open-ground pairs, ${v.chains.length} approach chains`);
});

test('travel import: Carbonite\'s walks between zones become crossings, both ways unless marked one way; its transports are left out', () => {
	const { carboniteCrossings } = require('../tools/lib/travel/carbonite');
	const lua = [
		'local L = LibStub("AceLocale-3.0"):GetLocale("Carbonite")',
		'Nx.ZoneConnections = {',
		'    "7|1||1429|32.33|49.86||1453|73.34|90.73", -- [1]',
		'    "6|1||1436|56|47||1429|20|80", -- [2] one way',
		'    "7|1||1429|33|50||1453|72|89", -- [3] a second point on the same border',
		'    "7|1||1429|0|0||1436|0|0", -- [4] anywhere along the border: not a crossing point',
		'    "3|2|"..L["Tram to Stormwind City"].."|1429|50|50|"..L["Tram to Ironforge"].."|1453|60|60", -- [5]',
		'}',
	].join('\n');
	const doc = carboniteCrossings(lua, frames, { source: 'test' });
	assert.deepEqual(doc.crossings.map((c) => [c.id, c.oneWay === true, c.a.map, c.b.map, c.a.radius]), [
		['carbonite-elwynn-forest--stormwind-city', false, 1429, 1453, 30],
		['carbonite-westfall--elwynn-forest', true, 1436, 1429, 30],
		['carbonite-elwynn-forest--stormwind-city-2', false, 1429, 1453, 30],
	]);
	assert.deepEqual(validateCrossings(doc, frames).errors, []);
	assert.throws(() => carboniteCrossings('Nx.ZoneConnections = {}', frames, { source: 'test' }), /no walking zone connections/);
});

test('travel import keeps the open borders of the file it replaces, and says where they come from', () => {
	const { carboniteCrossings, OPEN_NOTE } = require('../tools/lib/travel/carbonite');
	const lua = 'Nx.ZoneConnections = {\n    "7|1||1429|32.33|49.86||1453|73.34|90.73",\n}';
	const keep = { schema: 1, frame: 'e', source: 'old; open borders', crossings: [], open: [{ a: 1436, b: 1429 }] };
	const doc = carboniteCrossings(lua, frames, { source: 'test', keep });
	assert.deepEqual(doc.open, [{ a: 1436, b: 1429 }]);
	assert.equal(doc.source, `test; ${OPEN_NOTE}`);
	assert.deepEqual(validateCrossings(doc, frames).errors, []);
	const fresh = carboniteCrossings(lua, frames, { source: 'test' });
	assert.deepEqual([fresh.source, fresh.open], ['test', undefined]);
});

// The shipped crossings (data/crossings.json, in TravelData.lua),
// on the real maps when this checkout has them built.
const SHIPPED = require('../tools/lib/travel/build').SHIPPED_CROSSINGS;
// (the planner reads travel.json too, which the public data does not have)
const realData = require('./helpers/data').needs('map-frames.json', 'zones.json', 'travel.json') || true;

// Fitz, 2026-10-16: from the Barrens (61.66,35.46) to his map marker by
// Astranaar (Ashenvale 41.21,47.97), a Horde character who knows Ratchet,
// the Crossroads, Sun Rock Retreat, Camp Taurajo, Orgrimmar and Thunder Bluff
// flew to Sun Rock Retreat and walked straight over the ridge between
// Stonetalon and Ashenvale. The way through is the Talondeep Path.
test('shipped crossings: from the Barrens to Astranaar the walk from Sun Rock Retreat goes through the Talondeep Path, not over the ridge', { skip: realData === true ? false : realData }, () => {
	const mapFrames = JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8'));
	// (the Riverglades' crossings are in the Forever client's frame, as travel build reads them)
	const real = new Frames(mapFrames.era, JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8'))).withForever(mapFrames.forever);
	const v = validateCrossings(JSON.parse(fs.readFileSync(SHIPPED, 'utf8')), real);
	assert.deepEqual(v.errors, []);
	const talondeep = v.crossings.find((c) => c.a.map === 1440 && c.b.map === 1442);
	assert.ok(talondeep, 'Ashenvale - Stonetalon Mountains');
	const legs = planRoute({ from: { map: 1413, x: 61.66, y: 35.46 }, to: { map: 1440, x: 41.21, y: 47.97 }, faction: 'Horde', known: ['80', '25', '29', '77', '23', '22'] });
	const at = (p, end) => Math.hypot(p.wx - end.wx, p.wy - end.wy) < 1;
	const through = legs.findIndex((l) => l.kind === 'walk' && at(l.to, talondeep.b));
	assert.ok(through >= 0, `a walk reaches the Stonetalon end of the Talondeep Path: ${legs.map((l) => `${l.kind} ${l.label}`).join(' | ')}`);
	assert.ok(at(legs[through + 1].to, talondeep.a), 'and goes on to its Ashenvale end');
});

// Walks across a border the walking engine crosses anywhere (a river it
// swims, a forest edge) need an open pair: with only the Carbonite crossing
// points, the planner walked to a far road crossing and the Hearthstone won.
const legText = (legs) => legs.map((l) => `${l.kind} ${l.label} -> ${l.to.map}`).join(' | ');

// Ioney (#371): leaving Sven's camp on the Duskwood bank of the Westfall river
// for a Stormwind trainer, Polestar said to hearth to Darkshire and fly, when
// a swim across the river and a short walk to Sentinel Hill saves the stone.
test('shipped crossings: from Sven\'s camp the walk crosses the river to Sentinel Hill; the Hearthstone stays (#371)', { skip: realData === true ? false : realData }, () => {
	const legs = planRoute({ from: { map: 1431, x: 7.8, y: 34.1 }, to: { map: 1453, x: 78.6, y: 45.8 }, known: ['Sentinel Hill', 'Darkshire', 'Stormwind'], hearth: 'Darkshire' });
	assert.deepEqual(legs.map((l) => l.kind), ['walk', 'fly', 'walk'], legText(legs));
	assert.equal(legs[0].to.short, 'Sentinel Hill', legText(legs));
	assert.ok(legs[0].seconds < 120, `${legs[0].seconds} s to Sentinel Hill`);
	// And from the Westfall bank back to the camp: straight over, not by the Raven Hill road.
	const back = planRoute({ from: { map: 1436, x: 66.5, y: 34.5 }, to: { map: 1431, x: 7.8, y: 34.1 } });
	assert.deepEqual(back.map((l) => [l.kind, l.to.map]), [['walk', 1431]], legText(back));
});

// #421: Elwynn Forest and Duskwood had no crossing, so walks from Eastvale
// to Darkshire went round through Redridge Mountains.
test('shipped crossings: Elwynn Forest to Duskwood walks over their border, not through Redridge (#421)', { skip: realData === true ? false : realData }, () => {
	for (const [from, to] of [[{ map: 1429, x: 81, y: 66 }, { map: 1431, x: 75, y: 45 }], [{ map: 1429, x: 70, y: 79 }, { map: 1431, x: 50, y: 20 }]]) {
		const legs = planRoute({ from, to });
		assert.deepEqual(legs.map((l) => [l.kind, l.to.map]), [['walk', 1431]], legText(legs));
	}
});

// Fitz (#4756): from north Mulgore (44.4,18.7 on the live map: 44.79,6.64 on
// the Era frame) to Grimtotem Post (Stonetalon Mountains 75.6,86.8), a level
// 55 Horde character with Kalimdor's Horde flight paths walked to the pass,
// turned back to Thunder Bluff and flew to Sun Rock Retreat: Mulgore had no
// crossing to the Stonetalon Mountains. The pass is a few hundred yards short
// of the camp.
test('shipped crossings: from north Mulgore to Grimtotem Post the walk goes through the north pass, not by flight (#4756)', { skip: realData === true ? false : realData }, () => {
	const mapFrames = JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8'));
	const real = new Frames(mapFrames.era, JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8'))).withForever(mapFrames.forever);
	const v = validateCrossings(JSON.parse(fs.readFileSync(SHIPPED, 'utf8')), real);
	assert.deepEqual(v.errors, []);
	const known = ['Thunder Bluff', 'Orgrimmar', 'Crossroads', 'Sun Rock Retreat', 'Freewind Post', 'Shadowprey Village', 'Gadgetzan', 'Camp Mojache', 'Valormok', 'Bloodvenom Post', 'Everlook', 'Brackenwall Village', "Zoram'gar Outpost", 'Splintertree Post', 'Moonglade', 'Cenarion Hold', 'Camp Taurajo', "Marshal's Refuge", 'Ratchet'];
	// (11.2 yd/s: a level 55's riding speed, 60% over the 7 yd/s run)
	const legs = planRoute({ from: { map: 1412, x: 44.79, y: 6.64 }, to: { map: 1442, x: 75.6, y: 86.8 }, faction: 'Horde', known, speed: 11.2 });
	assert.ok(!legs.some((l) => l.kind === 'fly'), legText(legs));
	const pass = v.crossings.find((c) => c.a.map === 1412 && c.b.map === 1442);
	assert.ok(pass, 'a Mulgore - Stonetalon Mountains crossing');
	const at = (p, end) => Math.hypot(p.wx - end.wx, p.wy - end.wy) < 1;
	const through = legs.findIndex((l) => l.kind === 'walk' && at(l.to, pass.a));
	assert.ok(through >= 0, `a walk reaches the Mulgore side of the pass: ${legText(legs)}`);
	assert.ok(at(legs[through + 1].to, pass.b), 'and goes on to its Stonetalon side');
	assert.ok(legs.every((l) => l.kind === 'walk' && (l.to.map === 1412 || l.to.map === 1442)), legText(legs));
});

// #5993: Blackmaw Hold's entrance in northern Azshara (1447 @35.0,23.5) lies under a ridge whose 2D walking-map
// chunk ZoneAt tags as Winterspring (1452). No crossing or open border connects Azshara and Winterspring, so
// mapZoneOf must keep the target in Azshara instead of letting an unpriced walk from the Winterspring-Hyjal
// crossing cut straight over the mountain from Tainted Foothills.
test('a target whose walking-map chunk lies in an unconnected neighbouring zone stays on its own map (#5993)', () => {
	const { emitted: [out] } = runAddon({ script: plannerLua() + `
		local N = Polestar.Nav
		N.danger = {
			ZoneAt = function(c, wx, wy)
				if c == 1 and math.abs(wx - 4547.07) < 50 and math.abs(wy + 5051.87) < 50 then return 1452 end
				if c == 0 and math.abs(wx + 6632.5) < 50 and math.abs(wy + 2179.3) < 50 then return 1418 end
			end,
		}
		local known = { [26] = true, [49] = true, [52] = true, [64] = true, [65] = true, [559] = true, [3242] = true }
		local target = { c = 1, map = 1447, wx = 4547.07, wy = -5051.87, z = 166, label = "Claws That Rend, Tusks that Gore" }
		local legs = N.PlanRoute({
			c = 1, map = 1450, wx = 7458.5, wy = -2487.2,
			target = target, faction = 1, level = 58, speed = 11.2, known = known,
			skip = { taxi = {}, transports = {}, spells = {}, behind = { [52] = true } },
			walkCost = function(c, wx, wy)
				if c == 1 and math.abs(wx - 6799.2) < 5 and math.abs(wy + 4742.4) < 5 then return 13641, 14277, true end
				if c == 1 and math.abs(wx - 6897.5) < 5 and math.abs(wy + 2301.8) < 5 then return 11135, 11304, true end
				if c == 1 and math.abs(wx - 2722) < 5 and math.abs(wy + 3880.6) < 5 then return 2972, 2668, true end
			end,
		})
		local bmh = {}
		for _, leg in ipairs(legs or {}) do
			bmh[#bmh + 1] = leg.kind .. ":" .. (leg.to and (leg.to.id or leg.to.map) or "")
		end
		-- Connected border (#1694): Searing Gorge (1427) -> Badlands (1418) still moves to Badlands.
		local kargath = N.PlanRoute({
			c = 0, map = 1418, wx = -6718.75, wy = -3322.9,
			target = { c = 0, map = 1427, wx = -6632.5, wy = -2179.3, label = "Gorrik" },
			faction = 2, level = 50, speed = 7,
			walkCost = function(_, _, _, start) if start then return 2188, 2188 end end,
		})
		emit({ bmh = bmh, kargathN = #(kargath or {}), kargathKind = kargath and kargath[1] and kargath[1].kind })
	` });
	assert.deepEqual(out.bmh, ['fly:64', 'walk:1447', 'portal:1447', 'walk:1447']);
	assert.deepEqual([out.kargathN, out.kargathKind], [1, 'walk']);
});

// #6210: from inside Azshara, both alive (with Sanath/Azshara Tower cached and start unmeasured) and ghost
// (returning to Blackmaw Hold) must walk directly to the entrance in Azshara instead of routing through Sanath
// Lim-yo or out through Ashenvale, Felwood, and Winterspring.
test('Blackmaw Hold entrance route stays a direct walk from Azshara alive and as a ghost (#6210)', () => {
	const { emitted: [out] } = runAddon({ script: plannerLua() + `
		local N = Polestar.Nav
		local bwx, bwy = 4547.07, -5051.87
		N.danger = {
			ZoneAt = function(c, wx, wy)
				if c == 1 and math.abs(wx - bwx) < 100 and math.abs(wy - bwy) < 100 then return 1452 end
				return 1447
			end,
		}
		local target = { c = 1, map = 1447, wx = bwx, wy = bwy, z = 166, x = 35, y = 23.5, label = "Blackmaw Hold", kind = "goto" }
		local alive = N.PlanRoute({
			c = 1, map = 1447, wx = 4046.65, wy = -5533.60, z = 108,
			target = target, faction = 1, level = 59, speed = 11.2, known = { [64] = true },
			walkCost = function(_, wx, wy)
				if math.abs(wx - 3778) < 5 and math.abs(wy + 4612) < 5 then return 2254.8, 1507.7, true end
			end,
		})
		local ghost = N.PlanRoute({
			c = 1, map = 1447, wx = 4530.17, wy = -6035.62, z = 102,
			target = target, faction = 1, level = 59, speed = 7, walkOnly = true, known = { [64] = true },
		})
		local function kinds(legs)
			local t = {}
			for _, l in ipairs(legs or {}) do t[#t + 1] = l.kind .. ":" .. (l.to and l.to.map or "") end
			return t
		end
		emit({ alive = kinds(alive), ghost = kinds(ghost) })
	` });
	assert.deepEqual(out.alive, ['walk:1447']);
	assert.deepEqual(out.ghost, ['walk:1447']);
});
