'use strict';
// Wave 2A navigation performance and eviction guarantees:
//   - PathGrid unpackRegion yields within a coroutine slice while remaining safe for concurrent readers,
//     and retains D.regions[id] so Rest/Idle can evict distant regions and re-unpack them later.
//   - PathGrid FinalBodyBlocked caches up to 12 decompressed solidColumns chunks (LRU) across chunk boundaries.
//   - Path.lua Safe.gridGate, mults, and st.ends use bounded eviction instead of cliff wipes.
//   - PathJobs.lua headroom adapts its display period cleanly for high-refresh displays (clamped 4-20 ms)
//     while keeping deterministic headless harnesses at 60 fps.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const zlib = require('node:zlib');
const { runAddon, tocFiles, ADDONS } = require('./helpers/lua');
const { navParts } = require('../tools/lib/nav/parts');

function navCoreFiles() {
	return tocFiles('Polestar_Nav').filter((f) => /Routing\/(?:Costs|PathGrid|Path|PathJobs)\.lua$/.test(f) || /API\.lua$/.test(f));
}

function packSetup() {
	const parts = navParts(path.join(ADDONS, 'Polestar_Nav'));
	return parts.map((n) => `stub.packs[${JSON.stringify(n)}] = {${tocFiles(n).map((p) => JSON.stringify(p)).join(',')}}`).join('\n');
}

function luaQuote(buf) {
	return '"' + buf.toString('latin1').replace(/[\x00-\x1f"\\\x7f-\xff]/g, (c) => '\\' + String(c.charCodeAt(0)).padStart(3, '0')) + '"';
}

function makeRegionBlob(fields) {
	const names = Object.keys(fields);
	const out = [Buffer.from(`${names.join(',')}:`, 'latin1')];
	names.forEach((name, idx) => {
		for (const [key, value] of fields[name]) {
			const list = Array.isArray(value) ? value : [value];
			const head = Buffer.alloc(5);
			head[0] = idx + 1;
			head.writeUIntBE(key, 1, 3);
			head[4] = Array.isArray(value) ? list.length : 0;
			out.push(head);
			for (const b of list) {
				const len = Buffer.alloc(3);
				len.writeUIntBE(b.length, 0, 3);
				out.push(len, b);
			}
		}
	});
	return Buffer.concat(out);
}

function makeSolidColumnChunk(zref = 10) {
	const buf = Buffer.alloc(18);
	buf.writeInt32LE(Math.round(zref * 64), 0);
	buf.writeInt16LE(Math.round(5 * 64), 4);
	buf.writeInt16LE(Math.round(5 * 64), 6);
	buf.writeInt16LE(Math.round(6 * 64), 8);
	buf.writeInt16LE(Math.round(5 * 64), 10);
	buf.writeInt16LE(Math.round(0 * 64), 12);
	buf.writeInt16LE(Math.round(4 * 64), 14);
	buf.writeInt16LE(Math.round(2 * 64), 16);
	return zlib.deflateSync(buf);
}

test('unpackRegion yields mid-region safely across concurrent readers and Rest/Idle evict and re-unpack regions', () => {
	const dirRows = [];
	const regionLines = [];
	const floorInit = [];
	for (let id = 1; id <= 8; id++) {
		const solidEntries = [];
		const floorEntries = [];
		for (let j = 0; j < 40; j++) {
			const r = 500 + id;
			const c = 500 + j;
			const key = r * 1024 + c;
			solidEntries.push([key, makeSolidColumnChunk(10 + id)]);
			dirRows.push([key, id]);
		}
		floorEntries.push([id, [zlib.deflateSync(Buffer.from('AA'))]]);
		floorInit.push(`[${id}] = ${id}`);
		const blob = makeRegionBlob({ 'packed.floor': floorEntries, solidColumns: solidEntries });
		regionLines.push(`D.regions[${id}] = ${luaQuote(blob)}`);
	}
	dirRows.sort((a, b) => a[0] - b[0]);
	const dirBuf = Buffer.alloc(dirRows.length * 4);
	dirRows.forEach(([k, id], i) => {
		dirBuf.writeUIntBE(k, i * 4, 3);
		dirBuf[i * 4 + 3] = id;
	});

	const r = runAddon({
		stubs: ['stub_encoding.lua'],
		addons: ['Polestar_Nav'],
		script: `
			local Path = Polestar_NavEngine
			local D2991 = PolestarPathData[2991]
			-- 1. Trigger a coroutine slice on real map 2991 with a fast-advancing clock so unpackRegion yields mid-region.
			local now = 0
			Path.clock = function() now = now + 10; return now end
			local frames = {}
			Path.after = function(fn) frames[#frames + 1] = fn end
			local floorK, floorReg
			for k, v in pairs(D2991.packed.floor) do
				if type(v) == "number" and D2991.regions[v] then floorK, floorReg = k, v; break end
			end
			local TILE = 1600 / 3
			local function tileCenter(k)
				local cx = D2991.cx0 + math.floor((k - 1) / D2991.ny)
				local cy = D2991.cy0 + ((k - 1) % D2991.ny)
				return (cx + 0.5) * TILE, (cy + 0.5) * TILE
			end
			local px, py = tileCenter(floorK)
			Path.Prefetch(2991, px, py)
			local sawUnpacking, concurrentOk = false, true
			for _ = 1, 200 do
				if #frames == 0 then break end
				table.remove(frames, 1)()
				if D2991.unpacking and D2991.unpacking[floorReg] then
					sawUnpacking = true
					-- Find another page of the same region still awaiting unpack and read it synchronously via FindSync.
					local otherK
					for k, v in pairs(D2991.packed.floor) do
						if v == floorReg then otherK = k; break end
					end
					if otherK then
						local ox, oy = tileCenter(otherK)
						Path.FindSync(2991, { x = ox, y = oy }, { x = ox + 5, y = oy })
						if D2991.unpacking and D2991.unpacking[floorReg] then concurrentOk = false end
						if type(D2991.packed.floor[otherK]) ~= "table" then concurrentOk = false end
					end
				end
			end
			local regionRetained = type(D2991.regions[floorReg]) == "string"

			-- 2. Synthetic 8-region map to verify exact Rest/Idle eviction and re-unpacking.
			local D = {
				detailMap = 999,
				format = 5,
				cells = 128, nx = 1, ny = 1, cx0 = 0, cy0 = 0,
				swim = 3, zstep = 2,
				blocks = "zlib",
				packed = { floor = { ${floorInit.join(', ')} } },
				solidColumns = { detailMap = 999, directory = ${luaQuote(dirBuf)} },
				regions = {},
			}
			${regionLines.join('\n\t\t\t')}
			PolestarPathData[999] = D
			local side = 100 / 3
			local function coord(r, c) return (512 - r - 0.5) * side, (512 - c - 0.5) * side end
			local keys = {}
			for id = 1, 8 do
				local x, y = coord(500 + id, 539)
				Path.FinalBodyBlocked(999, x, y, 10 + id, x + 2, y, 3)
				keys[id] = (500 + id) * 1024 + 539
			end
			local allPresent, blobsRetained = true, true
			for id = 1, 8 do
				if not D.solidColumns[keys[id]] or type(D.packed.floor[id]) ~= "table" then allPresent = false end
				if type(D.regions[id]) ~= "string" then blobsRetained = false end
			end
			Path.restRegions = 4
			Path.FindCost(998, { x = 0, y = 0 }, { x = 1, y = 1 }, function() end)
			while #frames > 0 do table.remove(frames, 1)() end
			local keptAfterRest = 0
			for id = 1, 8 do
				if D.solidColumns[keys[id]] ~= nil then keptAfterRest = keptAfterRest + 1 end
			end
			local evictedFloorRestored = (D.packed.floor[1] == 1 and D.packed.floor[2] == 2)
			Path.ClearCaches()
			local keptAfterClear, allFloorsRestored = 0, true
			for id = 1, 8 do
				if D.solidColumns[keys[id]] ~= nil then keptAfterClear = keptAfterClear + 1 end
				if D.packed.floor[id] ~= id then allFloorsRestored = false end
			end
			local x1, y1 = coord(501, 539)
			Path.FinalBodyBlocked(999, x1, y1, 11, x1 + 2, y1, 3)
			local reUnpacked = D.solidColumns[keys[1]] ~= nil and type(D.packed.floor[1]) == "table"

			emit({
				sawUnpacking = sawUnpacking,
				regionRetained = regionRetained,
				concurrentOk = concurrentOk,
				allPresent = allPresent,
				blobsRetained = blobsRetained,
				keptAfterRest = keptAfterRest,
				evictedFloorRestored = evictedFloorRestored,
				keptAfterClear = keptAfterClear,
				allFloorsRestored = allFloorsRestored,
				reUnpacked = reUnpacked,
			})
		`,
	}).emitted[0];

	assert.equal(r.sawUnpacking, true, 'unpackRegion yielded mid-region during coroutine slice');
	assert.equal(r.regionRetained, true, 'real map region blob is retained after unpack');
	assert.equal(r.concurrentOk, true, 'concurrent synchronous reader finished suspended unpack cleanly');
	assert.equal(r.allPresent, true);
	assert.equal(r.blobsRetained, true);
	assert.equal(r.keptAfterRest, 4);
	assert.equal(r.evictedFloorRestored, true);
	assert.equal(r.keptAfterClear, 0);
	assert.equal(r.allFloorsRestored, true);
	assert.equal(r.reUnpacked, true);
});

test('FinalBodyBlocked uses a 12-slot LRU decode cache across chunk boundaries', () => {
	const entries = [];
	const dirRows = [];
	for (let i = 0; i < 6; i++) {
		const r = 510 + Math.floor(i / 3);
		const c = 510 + (i % 3);
		const key = r * 1024 + c;
		entries.push([key, makeSolidColumnChunk(10 + i)]);
		dirRows.push([key, 1]);
	}
	dirRows.sort((a, b) => a[0] - b[0]);
	const dirBuf = Buffer.alloc(dirRows.length * 4);
	dirRows.forEach(([k, id], i) => {
		dirBuf.writeUIntBE(k, i * 4, 3);
		dirBuf[i * 4 + 3] = id;
	});
	const blob = makeRegionBlob({ solidColumns: entries });

	const r = runAddon({
		stubs: ['stub_encoding.lua'],
		addons: [{ name: 'Polestar_Nav', files: navCoreFiles() }],
		script: `
			local Path = Polestar_NavEngine
			PolestarPathData = PolestarPathData or {}
			PolestarPathData[997] = {
				detailMap = 997,
				solidColumns = { detailMap = 997, directory = ${luaQuote(dirBuf)} },
				regions = { [1] = ${luaQuote(blob)} },
			}
			local decompresses = 0
			local orig = C_EncodingUtil.DecompressString
			C_EncodingUtil.DecompressString = function(...)
				decompresses = decompresses + 1
				return orig(...)
			end
			local side = 100 / 3
			for pass = 1, 10 do
				for i = 0, 5 do
					local r = 510 + math.floor(i / 3)
					local c = 510 + (i % 3)
					local x, y = (512 - r - 0.5) * side, (512 - c - 0.5) * side
					Path.FinalBodyBlocked(997, x, y, 10 + i, x + 2, y, 3)
				end
			end
			emit({ decompresses = decompresses })
		`,
	}).emitted[0];

	assert.equal(r.decompresses, 6, 'each of the 6 chunks is decompressed once across 60 boundary-crossing queries');
});

test('PathJobs headroom adapts frame period for 144 Hz monitors while staying 60 fps in headless harnesses', () => {
	const r = runAddon({
		stubs: ['stub_encoding.lua', 'stub_packs.lua'],
		before: packSetup(),
		addons: ['Polestar_Nav'],
		script: `
			local Path = Polestar_NavEngine
			local headlessBefore = Path.EffectiveFrameMs()
			local frames = {}
			Path.after = function(fn) frames[#frames + 1] = fn end
			local now = 0
			Path.clock = function() now = now + 0.05; return now end
			local function pumpOnce()
				local fn = table.remove(frames, 1)
				if fn then fn() end
			end
			GetFramerate = function() return 144 end
			local function ask()
				return Path.Find(0, { x = -651.7, y = 1270.2 }, { x = 2246.1, y = 239.8, z = 34.3 }, function() end, { profile = "Horde" })
			end
			local job = ask()
			local slices144 = {}
			for i = 1, 35 do
				if job.done then job = ask() end
				local start = now
				pumpOnce()
				local spent = now - start
				slices144[i] = Path.lastSlice
				local length = math.max(1000 / 144, spent + 5.5)
				now = start + length
				stub.now = stub.now + length / 1000
			end
			Path.Cancel(job)
			while #frames > 0 do pumpOnce() end
			local adapted144 = Path.EffectiveFrameMs()
			Path.ClearCaches()
			local resetMs = Path.EffectiveFrameMs()
			emit({
				headlessBefore = headlessBefore,
				adapted144 = adapted144,
				lastSlice144 = slices144[#slices144],
				resetMs = resetMs,
			})
		`,
	}).emitted[0];

	assert.ok(Math.abs(r.headlessBefore - 1000 / 60) < 0.01, `default period is 60 fps (${r.headlessBefore})`);
	assert.ok(r.adapted144 >= 6.5 && r.adapted144 <= 7.5, `144 Hz adapts near 6.94 ms (${r.adapted144})`);
	assert.ok(r.lastSlice144 <= 1.5, `144 Hz with 5.5 ms game work trims slice budget (${r.lastSlice144} ms)`);
	assert.ok(Math.abs(r.resetMs - 1000 / 60) < 0.01, `ClearCaches resets period to 60 fps (${r.resetMs})`);
});

test('Path.lua st.ends and mults use bounded eviction instead of cliff-wiping hot entries', () => {
	const r = runAddon({
		stubs: ['stub_encoding.lua', 'stub_packs.lua'],
		before: packSetup(),
		addons: ['Polestar_Nav'],
		script: `
			local Path = Polestar_NavEngine
			Path.endsMax = 4
			local start = { x = -9444.0, y = 77.7, z = 57.4 }
			local goals = {
				{ x = -9460.0, y = 40.0 },
				{ x = -9490.0, y = 10.0 },
				{ x = -9520.0, y = -20.0 },
				{ x = -9560.0, y = -40.0 },
				{ x = -9600.0, y = -60.0 },
				{ x = -9640.0, y = -80.0 },
			}
			local ok = 0
			for i = 1, #goals do
				local p = Path.FindSync(0, start, goals[i], { profile = "Alliance" })
				if p then ok = ok + 1 end
			end
			-- Exercise mults past 32 distinct danger signatures to verify LRU eviction works cleanly.
			local multOk = 0
			for d = 1, 36 do
				local p = Path.FindSync(0, start, goals[1], { profile = "Alliance", danger = { [1000 + d] = 2 } })
				if p then multOk = multOk + 1 end
			end
			emit({ ok = ok, multOk = multOk })
		`,
	}).emitted[0];

	assert.equal(r.ok, 6, 'all walks succeed across st.ends half-eviction');
	assert.equal(r.multOk, 36, 'all walks succeed across mults LRU eviction');
});

test('PathJobs caps background FindMany and background Find slices at 57 fps even under Rush while foreground keeps its budget', () => {
	const r = runAddon({
		stubs: ['stub_encoding.lua', 'stub_packs.lua'],
		before: packSetup(),
		addons: [
			{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] },
			'Polestar_Nav',
		],
		script: `
			local Path = Polestar_NavEngine
			Polestar.Nav.Path = Path
			local frames = {}
			Path.after = function(fn) frames[#frames + 1] = fn end
			local now = 0
			Path.clock = function() now = now + 0.05; return now end
			GetFramerate = function() return 57 end
			local goal = { x = 4966.3, y = -1853.5 }
			local OPTS = { profile = "Horde", style = "balanced", walkLevel = 60, waterWalking = false }
			Path.FindSync(1, { x = 4393.5, y = -2836.4 }, goal, OPTS)
			local function run20(startFn, rush)
				if rush then Path.Rush(true) else Path.Rush(false) end
				local j = startFn()
				local maxB = 0
				for _ = 1, 20 do
					local fn = table.remove(frames, 1)
					if not fn then break end
					fn()
					if (Path.lastSlice or 0) > maxB then maxB = Path.lastSlice end
					now = now + 17.0
					stub.now = stub.now + 0.02
				end
				Path.Cancel(j)
				while #frames > 0 do table.remove(frames, 1)() end
				return maxB
			end
			local bgMany = run20(function()
				return Path.FindMany(1, goal, { { x = 4393.5, y = -2836.4 }, { x = 5283.2, y = -3306.7 } }, function() end, OPTS, true)
			end, true)
			local bgLeg = run20(function()
				local j = Path.Find(1, { x = 4393.5, y = -2836.4 }, goal, function() end, OPTS)
				j.background = true
				return j
			end, true)
			local fgWalk = run20(function()
				return Path.Find(1, { x = 4393.5, y = -2836.4 }, goal, function() end, OPTS)
			end, true)
			emit({ bgMany = bgMany, bgLeg = bgLeg, fgWalk = fgWalk, bgBudget = Path.bgBudget, bgSlow = Path.bgSlowBudget })
		`,
	}).emitted[0];

	assert.ok(r.bgMany <= r.bgBudget + 0.01, `background FindMany stays <= bgBudget (${r.bgMany} <= ${r.bgBudget})`);
	assert.ok(r.bgLeg <= r.bgBudget + 0.01, `background later-leg Find stays <= bgBudget (${r.bgLeg} <= ${r.bgBudget})`);
	assert.ok(r.fgWalk >= 5.5, `foreground Find still gets rush budget (${r.fgWalk})`);
});

test('Safe.many caches proven dead ends per goal for the session and ClearCaches resets them (#5124)', () => {
	const r = runAddon({
		stubs: ['stub_encoding.lua', 'stub_packs.lua'],
		before: packSetup(),
		addons: [
			{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] },
			'Polestar_Nav',
		],
		script: `
			local Path = Polestar_NavEngine
			Polestar.Nav.Path = Path
			local goal = { x = 4966.3, y = -1853.5 }
			local OPTS = { profile = "Horde", style = "balanced", walkLevel = 60, waterWalking = false }
			local T = {
				{ x = 4393.5, y = -2836.4 }, -- reachable
				{ x = 3579.4, y = -1515.7 }, -- dead end
			}
			local c1, _, exp1 = Path.FindManySync(1, goal, T, OPTS, true)
			local c2, _, exp2 = Path.FindManySync(1, goal, T, OPTS, true)
			Path.ClearCaches()
			local c3, _, exp3 = Path.FindManySync(1, goal, T, OPTS, true)
			emit({
				ok1 = type(c1[1]) == "number" and c1[2] == false,
				ok2 = type(c2[1]) == "number" and c2[2] == false,
				ok3 = type(c3[1]) == "number" and c3[2] == false,
				exp1 = exp1, exp2 = exp2, exp3 = exp3,
			})
		`,
	}).emitted[0];

	assert.equal(r.ok1, true);
	assert.equal(r.ok2, true);
	assert.equal(r.ok3, true);
	assert.ok(r.exp2 < r.exp1 * 0.1, `cached dead end cuts repeat batch expansions (${r.exp2} vs ${r.exp1})`);
	assert.ok(r.exp3 > r.exp2 * 5, `ClearCaches clears dead-end cache (${r.exp3} vs ${r.exp2})`);
});

test('Pins minimap skips sub-pixel rotating jitter and redundant metadata reads while walking', () => {
	const r = runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		login: true,
		script: `
			local Pins, nav = Polestar.Pins, stub.nav
			local ux, uy, uc = 0, 0, 0
			local origPlace = nav.place
			nav.place = function(x, y, c) ux, uy, uc = x, y, c or 0; return origPlace(x, y, c) end
			UnitPosition = function(u) if u == "player" then return ux, uy, 0, uc end end
			local m, x, y = nav.mapPoint(100, 0)
			Pins.SetLayer("quests", { { map = m, x = x, y = y } }, { world = false, minimap = true })
			SetCVar("rotateMinimap", "1")
			nav.facing = 0
			nav.place(0, 0); stub.advance(0.2)
			local cvarCalls = 0
			local origCVar = GetCVar
			GetCVar = function(k) if k == "rotateMinimap" then cvarCalls = cvarCalls + 1 end; return origCVar(k) end
			stub.fire("PLAYER_STARTED_TURNING")
			local d0 = Pins.stats.draws
			for i = 1, 60 do
				nav.facing = (i % 2 == 0) and 0.001 or -0.001
				stub.now = stub.now + 1 / 60
				stub.RunScript(Pins.driver, "OnUpdate", 1 / 60)
			end
			local jitterDraws = Pins.stats.draws - d0
			local jitterCVars = cvarCalls
			nav.facing = 0.2 -- ~14 px at rim: must redraw immediately
			stub.now = stub.now + 1 / 60
			stub.RunScript(Pins.driver, "OnUpdate", 1 / 60)
			local turnDraws = Pins.stats.draws - d0 - jitterDraws
			emit({ jitterDraws = jitterDraws, jitterCVars = jitterCVars, turnDraws = turnDraws })
		`,
	}).emitted[0];

	assert.equal(r.jitterDraws, 0, 'sub-pixel facing jitter triggers zero minimap redraws');
	assert.ok(r.jitterCVars <= 12, `metadata CVar read at <=10 Hz on skipped frames (${r.jitterCVars} in 60 frames)`);
	assert.equal(r.turnDraws, 1, 'real rotation past DRAW_PX redraws immediately');
});
