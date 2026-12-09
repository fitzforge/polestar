'use strict';
// `node tools/polestar.js nav`: terrain navigation from the Forever client's
// own geometry (docs/ARCHITECTURE.md, "Navigation grid").
// `nav build` builds the grid under data/local/nav (tools/lib/nav/grid);
// `nav path` routes between two map points on it (tools/lib/nav/path.js);
// `nav aids` generates the arrow's crossings, open borders and approach
// chains from it and measures them (tools/lib/nav/aids.js, arrow.js).
// Polestar's walking maps (addon/Polestar_Nav), their check and the ground
// layers are Forge's: forge nav pack, forge nav check, forge nav layers
// (docs/forge/nav.md); the walking router (Routing/) is Polestar's, started
// from Shortest Path Forever's.
// `nav eval` runs that router standalone on a folder's
// maps over a route corpus and a per-zone goal sweep, and judges two folders
// against the walking maps' acceptance checks (tools/lib/nav/eval).

const fs = require('node:fs');
const path = require('node:path');
const { parseArgs } = require('../lib/cli');
const { ROOT, DATA, SOURCES } = require('../lib/paths');

const DEFAULT_DIR = path.join(ROOT, 'data', 'local', 'nav');
const NAV_ADDON = path.join(ROOT, 'addon', 'Polestar_Nav');

const usage = `usage: node tools/polestar.js nav build [--continents 0,1] [--force] [--offline] [--workers N] [--out <dir>] [--product <p>]
       node tools/polestar.js nav path <map> <x>,<y> <map> <x>,<y> [--class C] [--level N] [--frame era|forever] [--json] [--dir <dir>]
       node tools/polestar.js nav aids [--out <file>] [--lua <file>] [--report] [--continents 0,1] [--workers N] [--reference <file>] [--dir <dir>]
       node tools/polestar.js nav eval [--nav <Polestar_Nav dir>] [--baseline <dir or eval .json>] [--routes <file>] [--sweep] [--walls] [--walked <dir>] [--style fastest|balanced|roads] [--out <file.json>]
       node tools/polestar.js nav eval --reach [--nav <Polestar_Nav dir>] [--walked <dir>] [--zones <uiMapID,...>] [--baseline <reach .json>] [--out <file.json>]
       node tools/polestar.js nav walked joins --walked <dir> --out <file.json> [--nav <Polestar_Nav dir>] [--maps 0,1] [--people 5] [--grid <dir>]
       node tools/polestar.js nav walked cuts --walked <dir> --report <eval.json>[,...] --out <file.json> [--grid <dir>]
       node tools/polestar.js nav prepare [--dir <grid dir>] [--continents 0,1,2991] [--workers N]
       node tools/polestar.js nav city extract --recordings <archive> --private <dir> [--maps 1453,...] [--areas floorwalk]
       node tools/polestar.js nav city match --private <dir> [--maps ...] [--areas floorwalk] [--grid <dir>]
       node tools/polestar.js nav city freeze --private <dir> [--maps ...] [--max 200] [--force]
       node tools/polestar.js nav city trails --private <dir> [--maps ...] [--areas floorwalk] [--merge <Trails.lua>] [--train] [--out <trails.json>] [--lua addon/Polestar_Nav/Trails/Trails.lua]
       node tools/polestar.js nav city gate --private <dir> [--nav <Polestar_Nav dir>] [--ground <Polestar_Nav dir>] [--spf <dir>] [--maps ...] [--arms GAME,WALK,E0,E2,G1,SPF,P3,P4,P5] [--policy legacy|a2] [--spawnz <file>] [--remeasure <report.json>] [--baseline <report.json>] [--out <report.json>] [--md <file>] [--grid <dir>]
       node tools/polestar.js nav city world-sample|world-match|world-gate --private <dir> [--set world|boundary|reported] [--maps world|...] [--per N] [--seed N] [--strata ...] [--npc-floors <file>] (world-gate: as gate)
       node tools/polestar.js nav city npc-floors --private <dir> [--maps ...] [--people train|all] [--out data/npc-floors.json] [--grid <dir>]

build   the navigation grid of every continent map-frames.json names (or
        --continents): client geometry per ADT tile through the CASC cache
        (data/sources/casc), walkable surfaces, links, regions and the
        abstract graph, in worker threads, written to data/local/nav (--out).
        A tile already built is kept unless --force; --offline only reads
        cached client files.
path    a route between two map points: <map> a uiMapID, <x>,<y> percent on
        it (the Era frame unless --frame forever). Prints yards, seconds by
        class, falls and the simplified points (map percent of the first
        map); --json prints the whole result. --class (e.g. Druid) and --level
        (default 10) choose the movement profile.
aids    the arrow's aids from the grid (--dir, default data/local/nav;
        tools/lib/nav/aids.js): zone crossings, open borders and approach
        chains in the crossings schema, validated, written to aids.json in
        the grid's folder (--out: another file). --lua writes
        them as a Crossings.lua for a local test (never into
        addon/Polestar_Travel); to build a test copy of the data addon:
        node tools/polestar.js travel build --offline --crossings data/local/nav/aids.json --travel-addon <test folder> --json <test folder>/travel.json --lua <test folder>/TravelData.lua
        Pockets are tested in --workers threads (default: up to 6).
        --report also plans every consecutive pair of located goals in our
        guides with the addon's planner without and with the aids and writes
        aids-report.json and aids-report.md next to --out, comparing with the
        reference crossings file (--reference, default
        data/local/crossings.json; read only).
eval    the walking router run standalone (LuaJIT, else Lua 5.1; a folder
        without its own Routing takes the repository's) on a folder's maps
        (--nav, default addon/Polestar_Nav): the route corpus (--routes,
        default tools/lib/nav/eval/routes.json) with each route's metrics
        (yards, seconds, the share of the drawn line our grid at
        data/local/nav3 cannot walk, off-road share, yards in hostile hubs,
        steepest climb, indoor yards on data/local/nav4's indoor surfaces
        outside the capitals, yards per zone, swumYards: yards over water;
        a layer not built yet reads n/a) and expectations; a route with a
        level (the character's) is priced with zone danger as the addon
        prices it (x3 at 4+ levels above; more than 10 above x20; the
        start's and goal's zones exempt; tools/lib/maps/zonelevels.js), and
        a route's own danger ({ "<uiMapID>": multiplier }) is laid over it;
        --sweep also
        searches, per zone with located guide goals and per side, from the
        zone's flight master (else its first goal) to every goal.
        --walls checks every drawn segment on data/local/nav4 at its own
        2.08 yd: segments through a wall or onto another floor with no
        stair, door, lift or fall (drawnWalls; modelWalls at a building,
        cave or city), and where the line goes in or out of a building,
        whether it passes an opening (doorMisses; exitMisses of those on the
        way out; tools/lib/nav/eval/walls.js).
        Slow: a few minutes for the whole corpus.
        --walked <dir> (or $POLESTAR_WALKED) reads the walked ground
        (\`forge record walked\`, a PRIVATE folder outside the checkout):
        the share of each drawn line within 10 yd of ground 3+ established
        players walked (walkedShare) and the yards of its 60+ yd stretches
        nobody walked (unwalkedYards).
        --baseline runs the same on another folder (or
        reads an earlier --out report) and judges the acceptance checks
        A1-A8, A10 and A11; exit 1 when one fails. --style prices every
        search in a route style (fastest, balanced or roads; default
        balanced), the baseline's too. --out writes the whole report.
        The corpora: routes.json (the default), acceptance.json and
        pathing.json (0.4.5's buildings, wall and entrance reports, slopes).
        --reach walks to every place players are sent instead
        (tools/lib/nav/eval/reach.js): each located goal of the compiled
        guides, the Codex's flight masters, innkeepers, trainers, vendors,
        bankers, auctioneers, stable masters and mailboxes, and the ways
        into dungeons and raids, both sides; with --walked also each
        building or cave 3+ established players walked into. Each place
        is walked to from up to 3 starts 60-300 yd out on ground players
        walk (without --walked: the maps' own outdoor ground 100 yd out)
        and from the nearest flight master of each side. The goal rescue
        never counts: a place whose floor reaches no entrance of its
        cluster is unreachable however the router answers. Prints the
        counts (reachable, a detour: 1.5x the players' way + 40 yd, else
        3x the straight line + 100 yd, plus 2 yd a yard climbed; a few
        yards short on its floor; near: an area goal, a kill, collect,
        explore or gathering spot, walked into on connected ground inside
        its spread but not to its point; unreachable and why), per zone,
        and the unreachable places; --baseline (an earlier --reach --out
        report) lists the places reachable there and not now, exit 1 when
        there is one. --zones keeps the places of those zone maps. With
        --walked the report is PRIVATE (its starts and buildings come from
        players' walks): keep it outside the checkout. About an hour for
        the world on one heavy slot.
prepare what the node router (tools/lib/nav/router.js) routes on beside a grid
        (--dir, default data/local/nav4 or $POLESTAR_GRID): per continent the
        road mask and, for the cost model (edgecost.js), one walk graph per
        faction and the zone mix, into <dir>/walk/; what is there is kept.
        The sim's walks are routed by \`forge walks walks\` once this is done.
        A heavy job (~28 min and 3.7 GB with --workers 6).
city    the capitals' walks against players' recordings (tools/lib/nav/city).
        PRIVATE inputs and outputs: --private is a folder outside the
        repository (raw positions; never committed). extract reads the
        recordings archive (forge record pull) into it per capital; match
        puts every recorded step on the grid's floors (--grid, default
        data/local/nav4: trails, trips, grid holes); freeze chooses the
        held-out trips once; gate runs --nav's router on them (nav eval's
        harness) and prints the failures per city and arm (GAME: the
        player's floor known; WALK: unknown, the addon's fallbacks); with
        --baseline exit 1 when a counted arm gets worse in any capital.
        world-sample/-match/-gate: the same over every other zone (--set
        world: stratified held-out walks), across the capitals' entrances
        (boundary) and through the places of open walking-map issues
        (reported: tools/lib/nav/city/reported.json). --areas floorwalk:
        extract, match and trails over the floor walk's buildings (a box
        per pathing.json walk route: tools/lib/nav/city/areas.js) instead of
        the capitals; trails --merge lays them over a shipped Trails.lua
        whose cells keep their levels.

walked  where players walk against the walking maps (the walked ground of
        \`forge record walked\`, a PRIVATE folder: --walked or
        $POLESTAR_WALKED). joins: every map cell 3+ established players walk
        that --nav's maps (default addon/Polestar_Nav) have no floor in, and
        every step between neighbouring such cells they take that the maps
        make no move for (nav eval's harness: walkcheck), grouped by place
        (24 yd); where 5+ (--people) took the step both ways on short
        breadcrumbs, between cells with one floor each, rising no steeper
        than the walk slope, a "step" join
        for pack/joins.json, for review. --out: the places and the joins
        (map positions and counts of people only).

Retired for Forge (docs/forge/nav.md): pack (forge nav pack), check (forge
nav check), layers (forge nav layers roads|hubs).`;

const usageError = (msg) => Object.assign(new Error(msg), { exit: 2 });

async function build(argv) {
	const { opts: o, positional, error } = parseArgs(argv, { flags: ['--force', '--offline'], options: ['--continents', '--workers', '--out', '--product'] });
	if (error || positional.length) throw usageError(error || `unexpected argument "${positional[0]}"`);
	let continents = null;
	if (o.continents !== undefined) {
		continents = String(o.continents).split(',').map((s) => Number(s.trim()));
		if (continents.some((c) => !Number.isInteger(c) || c < 0)) throw usageError('--continents needs map ids, e.g. 0,1');
	}
	const { buildNav, defaultWorkers } = require('../lib/nav/grid/build');
	const workers = o.workers === undefined ? defaultWorkers() : Number(o.workers);
	if (!Number.isInteger(workers) || workers < 0) throw usageError('--workers needs a number (0: no threads)');
	const outDir = o.out ? path.resolve(o.out) : DEFAULT_DIR;
	const t0 = Date.now();
	const r = await buildNav({
		outDir, sourcesDir: SOURCES, dataDir: DATA, product: o.product || 'wow_classic_beta', continents,
		force: !!o.force, offline: !!o.offline, workers, log: (m) => console.error(m),
	});
	for (const w of r.warnings) console.error(`warning: ${w}`);
	let tiles = 0;
	let surfaces = 0;
	for (const c of Object.values(r.index.continents)) {
		tiles += c.tiles.length;
		surfaces += c.surfaces;
	}
	console.log(`nav ${r.build}: ${Object.keys(r.index.continents).length} continents, ${tiles} tiles, ${surfaces} walkable surfaces in ${path.relative(process.cwd(), outDir) || '.'} (${((Date.now() - t0) / 1000).toFixed(1)} s)`);
	return 0;
}

function readJson(file) {
	if (!fs.existsSync(file)) throw Object.assign(new Error(`${file} not found (forge data build)`), { exit: 1 });
	return JSON.parse(fs.readFileSync(file, 'utf8'));
}

function point(mapArg, xyArg) {
	const map = Number(mapArg);
	const m = /^\s*(-?[\d.]+)\s*,\s*(-?[\d.]+)\s*$/.exec(String(xyArg || ''));
	if (!Number.isInteger(map) || !m) throw usageError(`expected <map> <x>,<y>, got "${mapArg} ${xyArg || ''}"`);
	return { map, x: Number(m[1]), y: Number(m[2]) };
}

const fmt = (s) => (s >= 60 ? `${Math.floor(s / 60)} min ${Math.round(s % 60)} s` : `${s.toFixed(1)} s`);

async function route(argv) {
	const { opts: o, positional, error } = parseArgs(argv, { flags: ['--json'], options: ['--class', '--level', '--frame', '--dir'] });
	if (error) throw usageError(error);
	if (positional.length !== 4) throw usageError('nav path needs <map> <x>,<y> <map> <x>,<y>');
	const level = o.level === undefined ? 10 : Number(o.level);
	if (!Number.isInteger(level) || level < 1) throw usageError('--level needs a level');
	const frame = o.frame === undefined || o.frame === 'era' ? 'e' : o.frame === 'forever' ? 'l' : null;
	if (!frame) throw usageError('--frame is era or forever');
	const a = point(positional[0], positional[1]);
	const b = point(positional[2], positional[3]);
	const { Geo } = require('../lib/planner/geo');
	const geo = new Geo(readJson(path.join(DATA, 'map-frames.json')), readJson(path.join(DATA, 'zones.json')));
	const wa = geo.toWorld(a.map, a.x, a.y, frame);
	const wb = geo.toWorld(b.map, b.x, b.y, frame);
	if (!wa) throw usageError(`map ${a.map} has no frame in map-frames.json`);
	if (!wb) throw usageError(`map ${b.map} has no frame in map-frames.json`);
	const { openNav } = require('../lib/nav/path');
	const { profileFor } = require('../lib/nav/move');
	const nav = openNav({ dir: o.dir ? path.resolve(o.dir) : DEFAULT_DIR });
	if (!nav.available) throw Object.assign(new Error('no navigation grid: run `node tools/polestar.js nav build`'), { exit: 1 });
	const profile = profileFor({ cls: o.class || null, level });
	const t0 = process.hrtime.bigint();
	const r = nav.route(wa, wb, profile);
	const ms = Number(process.hrtime.bigint() - t0) / 1e6;
	const pts = [];
	for (let i = 0; i < r.pts.length; i += 3) {
		const m = geo.toMap(a.map, wa.c, r.pts[i], r.pts[i + 1], frame);
		pts.push({ wx: r.pts[i], wy: r.pts[i + 1], z: r.pts[i + 2], x: m ? m.x : null, y: m ? m.y : null });
	}
	if (o.json) {
		console.log(JSON.stringify({ ...r, pts, cls: [...r.cls], profile, ms }, null, '\t'));
		return r.ok ? 0 : 1;
	}
	if (!r.ok) {
		console.log(`no route: ${r.reason}`);
		return 1;
	}
	const by = Object.entries(r.byClass).filter(([, s]) => s > 0).map(([k, s]) => `${k} ${fmt(s)}`).join(', ');
	console.log(`${Math.round(r.yards)} yd, ${fmt(r.seconds)} (${profile.name}, ${profile.mode} ${profile.outdoor.toFixed(1)} yd/s): ${by}`);
	if (r.falls.length) console.log(`falls: ${r.falls.map((f) => `${f.h.toFixed(1)} yd${f.damage ? ` (${Math.round(f.damage * 100)}% health)` : ''}`).join(', ')}`);
	console.log(`${pts.length} points (map ${a.map}), ${r.cells} cells, ${r.tiles} tiles, ${ms.toFixed(0)} ms:`);
	const { CLS_NAMES } = require('../lib/nav/grid/format');
	pts.forEach((q, i) => {
		const where = q.x === null ? `${q.wx.toFixed(1)} ${q.wy.toFixed(1)}` : `${q.x.toFixed(2)},${q.y.toFixed(2)}`;
		console.log(`  ${where} z ${q.z.toFixed(1)}${i < r.cls.length ? `  -> ${CLS_NAMES[r.cls[i]]}` : ''}`);
	});
	return 0;
}

// The aids as a Crossings.lua (Polestar_Travel's format) for a local test.
function aidsLua(set, frames, build) {
	const { crossingsLua } = require('../lib/travel/crossings');
	const { header } = require('../lib/generated');
	return [
		header('lua', 'nav aids --lua <file>', `the navigation grid (data/local/nav, client build ${build})`),
		`-- ${set.crossings.length} crossing(s), ${set.open.length} open-ground pair(s), ${set.chains.length} approach chain(s). Local test only: never committed or packaged.`,
		'',
		'local N = Polestar and Polestar.Nav',
		'if not (N and N.RegisterCrossings) then return end',
		'',
		...crossingsLua(set, frames, { complete: true }),
		'',
	].join('\n');
}

// `nav aids`'s output file: --out, else aids.json in the grid's folder (--dir, else data/local/nav: `forge nav pack` reads
// that grid's aids.json for the chokepoints, so another grid's aids never overwrite it).
function aidsOut(o) {
	return path.resolve(o.out || path.join(o.dir ? path.resolve(o.dir) : DEFAULT_DIR, 'aids.json'));
}

async function aids(argv) {
	const { opts: o, positional, error } = parseArgs(argv, { flags: ['--report'], options: ['--out', '--lua', '--continents', '--workers', '--reference', '--dir'] });
	if (error || positional.length) throw usageError(error || `unexpected argument "${positional[0]}"`);
	const workers = o.workers === undefined ? Math.max(0, Math.min(6, require('node:os').availableParallelism() - 2)) : Number(o.workers);
	if (!Number.isInteger(workers) || workers < 0) throw usageError('--workers needs a number (0: no threads)');
	let continents = null;
	if (o.continents !== undefined) {
		continents = String(o.continents).split(',').map((s) => Number(s.trim()));
		if (continents.some((c) => !Number.isInteger(c) || c < 0)) throw usageError('--continents needs map ids, e.g. 0,1');
	}
	const { TRAVEL_ADDON, readCrossingsFile } = require('../lib/travel/crossings');
	const travelAddon = path.join(ROOT, 'addon', TRAVEL_ADDON);
	const luaOut = o.lua ? path.resolve(o.lua) : null;
	if (luaOut && (luaOut === travelAddon || luaOut.startsWith(travelAddon + path.sep))) throw usageError(`--lua must not write into ${path.relative(ROOT, travelAddon)} (the owner's local data addon)`);
	const out = aidsOut(o);
	const t0 = Date.now();
	const log = (m) => console.error(`[${((Date.now() - t0) / 1000).toFixed(0)} s] ${m}`);
	const { openNav } = require('../lib/nav/path');
	const nav = openNav({ dir: o.dir ? path.resolve(o.dir) : DEFAULT_DIR, cacheTiles: 160 });
	if (!nav.available) throw Object.assign(new Error('no navigation grid: run `node tools/polestar.js nav build`'), { exit: 1 });
	const { Frames } = require('../lib/travel/geo');
	const { Geo } = require('../lib/planner/geo');
	const mapFrames = readJson(path.join(DATA, 'map-frames.json'));
	const zonesJson = readJson(path.join(DATA, 'zones.json'));
	const frames = new Frames(mapFrames.era, zonesJson);
	const geo = new Geo(mapFrames, zonesJson);
	const { generateAids, loadZoneResolver, collectTargets } = require('../lib/nav/aids');
	const zoneOfArea = loadZoneResolver({ dataDir: DATA, sourcesDir: SOURCES, build: nav.index.build, frames });
	const { compileProject } = require('../lib/dsl/project');
	const compiled = compileProject({ packDir: path.join(ROOT, 'guides'), dataDir: DATA });
	log(`${compiled.guides.length} guides compiled; areas from ${zoneOfArea.areaTable}`);
	const data = {
		quests: readJson(path.join(DATA, 'quests.json')),
		npcs: readJson(path.join(DATA, 'npcs.json')),
		objects: readJson(path.join(DATA, 'objects.json')),
		trainers: readJson(path.join(DATA, 'trainers.json')),
	};
	const travel = readJson(path.join(DATA, 'travel.json'));
	const entrances = readJson(path.join(ROOT, 'data', 'codex', 'entrances.json'));
	const list = continents || Object.keys(nav.index.continents).map(Number);
	const targets = collectTargets({ guides: compiled.guides, data, geo, travel, entrances, continents: list });
	log(`${targets.length} targets`);
	const { doc, stats, set } = await generateAids({ nav, frames, zoneOfArea, targets, continents: list, log, workers });
	if (stats.errors.length) throw Object.assign(new Error(`the generated aids fail validation: ${stats.errors.length} error(s)\n  ${stats.errors.join('\n  ')}`), { exit: 1 });
	fs.mkdirSync(path.dirname(out), { recursive: true });
	fs.writeFileSync(out, `${JSON.stringify(doc, null, '\t')}\n`);
	const genSeconds = (Date.now() - t0) / 1000;
	console.log(`nav aids ${nav.index.build}: ${doc.open.length} open pairs, ${doc.crossings.length} crossings, ${doc.chains.length} chains -> ${path.relative(process.cwd(), out)} (${genSeconds.toFixed(0)} s)`);
	const lua = aidsLua(set, frames, nav.index.build);
	if (luaOut) {
		fs.mkdirSync(path.dirname(luaOut), { recursive: true });
		fs.writeFileSync(luaOut, lua);
		console.log(`wrote ${path.relative(process.cwd(), luaOut)} (local test only)`);
	}
	if (!o.report) return 0;
	const os = require('node:os');
	const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'polestar-aids-'));
	try {
		const crossingsLuaFile = luaOut || path.join(tmp, 'Crossings.lua');
		if (!luaOut) fs.writeFileSync(crossingsLuaFile, lua);
		const { planRoutes, guidePairs, jobOf, arrowReport } = require('../lib/nav/arrow');
		const pairs = guidePairs({ guides: compiled.guides, geo, frames, continents: list });
		const jobs = pairs.map(jobOf);
		log(`${pairs.length} guide pairs: planning without the aids`);
		const before = planRoutes(jobs, { log });
		log('planning with the aids');
		const after = planRoutes(jobs, { crossingsLua: crossingsLuaFile, log });
		let reference = null;
		const refFile = path.resolve(o.reference || path.join(ROOT, 'data', 'local', 'crossings.json'));
		try {
			reference = readCrossingsFile(refFile, frames);
		} catch (err) {
			console.error(`warning: reference ${refFile}: ${err.message.split('\n')[0]}`);
		}
		const report = arrowReport({ nav, frames, pairs, before, after, set, reference, stats, build: `${nav.index.build} (grid built ${nav.index.builtAt})`, seconds: null, log });
		report.json.seconds = (Date.now() - t0) / 1000;
		report.json.generateSeconds = genSeconds;
		const { renderReport } = require('../lib/nav/arrow');
		const base = path.join(path.dirname(out), `${path.basename(out, '.json')}-report`);
		fs.writeFileSync(`${base}.json`, `${JSON.stringify(report.json, null, '\t')}\n`);
		fs.writeFileSync(`${base}.md`, renderReport(report.json));
		const b = report.json.legs.before;
		const a = report.json.legs.after;
		console.log(`guide legs crossing impassable ground: ${b.blocked} of ${b.withWalk} (${b.blockedShare}%) without the aids, ${a.blocked} of ${a.withWalk} (${a.blockedShare}%) with them; ${a.failed} not planned with them`);
		console.log(`wrote ${path.relative(process.cwd(), base)}.json and .md (${((Date.now() - t0) / 1000).toFixed(0)} s in all)`);
	} finally {
		fs.rmSync(tmp, { recursive: true, force: true });
	}
	return 0;
}

// The client's AreaTable rows (the newest build under data/sources/wago).
function areaTableRows() {
	const { parseCsv } = require('../lib/data/csv');
	const wago = path.join(SOURCES, 'wago');
	const builds = fs.existsSync(wago) ? fs.readdirSync(wago).filter((b) => fs.existsSync(path.join(wago, b, 'AreaTable.csv'))) : [];
	if (!builds.length) throw Object.assign(new Error(`no AreaTable.csv under ${wago} (forge data build)`), { exit: 1 });
	builds.sort((a, b) => a.localeCompare(b, 'en', { numeric: true }));
	return parseCsv(fs.readFileSync(path.join(wago, builds[builds.length - 1], 'AreaTable.csv'), 'utf8'));
}

// The zone map around a point (data/forever map-frames and zones): zoneAt(c, x, y) -> its area id (0 none), for the
// capitals under WMOs (Ironforge's and the Undercity's chunks carry Dun Morogh's and Tirisfal's areas).
function zoneLookup() {
	const { Frames } = require('../lib/travel/geo');
	const zonesJson = readJson(path.join(DATA, 'zones.json'));
	const frames = new Frames(readJson(path.join(DATA, 'map-frames.json')).era, zonesJson);
	return (c, x, y) => {
		const z = frames.containing(c, x, y).map((m) => zonesJson[String(m.map)]).find((m) => m && m.areaId);
		return z ? Number(z.areaId) : 0;
	};
}

// `nav eval --reach`: every place players are sent, walked to on a folder's maps (tools/lib/nav/eval/reach.js).
async function reachCmd(o) {
	if (o.sweep || o.walls || o.routes || o.style) throw usageError('--reach takes --nav, --walked, --zones, --baseline and --out');
	const reach = require('../lib/nav/eval/reach');
	const { Geo } = require('../lib/planner/geo');
	const navDir = o.nav ? path.resolve(o.nav) : NAV_ADDON;
	const geo = new Geo(readJson(path.join(DATA, 'map-frames.json')), readJson(path.join(DATA, 'zones.json')));
	const travel = readJson(path.join(DATA, 'travel.json'));
	const spawnz = readJson(path.join(DATA, 'spawnz.json'));
	const codex = (f) => readJson(path.join(DATA, 'codex', f));
	const guides = reach.loadGuides(path.join(ROOT, 'addon'));
	let places = reach.collectPlaces({ guides, geo, spawnz, codexNpcs: codex('npcs.json'), codexObjects: codex('objects.json'), codexInstances: codex('instances.json'), travel });
	const zones = o.zones ? new Set(String(o.zones).split(',').map(Number)) : null;
	if (zones) places = places.filter((p) => zones.has(p.zone));
	const walkedDir = o.walked || process.env.POLESTAR_WALKED || null;
	const walked = walkedDir ? require('../lib/nav/walked').openWalked(path.resolve(walkedDir)) : null;
	if (walkedDir && !walked) throw Object.assign(new Error(`nav eval --walked: no walked ground at ${walkedDir} (forge record walked --out <dir>)`), { exit: 1 });
	console.error(`nav eval --reach: ${places.length} places from ${guides.length} guides, the Codex and travel.json${walked ? ', with the walked ground' : ''} on ${navDir}`);
	const keep = zones ? (p) => zones.has(p.zone) : () => true;
	const run = await reach.sweep({ navDir, places, geo, walked, travel, spawnz, keep, log: (m) => console.error(m) });
	const out = zones ? run.places.filter((p) => zones.has(p.zone)) : run.places;
	const summary = reach.summarize(out);
	const report = { navDir, walked: !!walked, seconds: run.seconds, phases: run.phases, cpu: run.cpu, summary, places: out };
	console.log(`nav eval --reach: ${summary.places} places: ${summary.reachable} reachable, ${summary.detour} a long detour, ${summary.beside} ending a few yards short on their floor, ${summary.near} area goals walked into but not to their point, ${summary.unreachable} unreachable (${summary.rescueHid} of them hidden by the goal rescue), ${summary.noStart} with no start; ${summary.wrongFloor} on a floor far from their height; in ${Math.round(run.seconds)} s (harness CPU ${run.cpu.harness === null ? 'n/a' : `${Math.round(run.cpu.harness)} s`})`);
	for (const [cause, n] of Object.entries(summary.causes).sort((a, b) => b[1] - a[1])) console.log(`  ${cause}: ${n}`);
	const bad = out.filter((p) => p.verdict === 'unreachable' || p.verdict === 'detour').sort((a, b) => reach.impact(b) - reach.impact(a));
	for (const p of bad) {
		const what = p.verdict === 'unreachable' ? `unreachable (${p.cause})` : `detour ${p.detour.yards} yd for ${p.detour.players ? `the players' ${p.detour.players}` : `${p.detour.straight} straight`}`;
		console.log(`${p.zoneName || '?'} ${p.at ? p.at.join(', ') : ''} ${p.kind} ${p.name || ''}: ${what}; ${p.steps.Alliance + p.steps.Horde} guide steps`);
	}
	let code = 0;
	if (o.baseline) {
		const base = readJson(path.resolve(o.baseline));
		report.compare = reach.compareReach(base, report);
		const byId = new Map(out.map((p) => [p.id, p]));
		for (const id of report.compare.lost) console.log(`newly unreachable: ${byId.get(id).zoneName} ${byId.get(id).at} ${byId.get(id).kind} ${byId.get(id).name || ''} (${byId.get(id).verdict})`);
		console.log(`nav eval --reach: against the baseline ${report.compare.lost.length} lost, ${report.compare.gained.length} gained, ${report.compare.longer.length} now a long detour`);
		if (!report.compare.pass) code = 1;
	}
	if (o.out) {
		fs.writeFileSync(path.resolve(o.out), JSON.stringify(report) + '\n');
		console.log(`nav eval --reach: report in ${o.out}`);
	}
	return code;
}

// The walking router on a folder's maps: the route corpus, the goal sweep, and the acceptance checks against a
// baseline (tools/lib/nav/eval).
async function evalCmd(argv) {
	const { opts: o, positional, error } = parseArgs(argv, { flags: ['--sweep', '--walls', '--reach'], options: ['--nav', '--baseline', '--routes', '--out', '--style', '--walked', '--zones'] });
	if (error || positional.length) throw usageError(error || `unexpected argument "${positional[0]}"`);
	if (o.reach) return reachCmd(o);
	if (o.zones) throw usageError('--zones goes with --reach');
	const style = o.style === undefined ? 'balanced' : o.style;
	if (!['fastest', 'balanced', 'roads'].includes(style)) throw usageError('--style: fastest, balanced or roads');
	// A saved report judged against this run must be in the same style (one from before styles is balanced).
	const savedBase = o.baseline && path.resolve(o.baseline).endsWith('.json') ? readJson(path.resolve(o.baseline)) : null;
	const baseStyle = savedBase && ((savedBase.summary && savedBase.summary.style) || savedBase.style || 'balanced');
	if (savedBase && baseStyle !== style) throw usageError(`--baseline: the report is ${baseStyle}, this run is ${style}`);
	const { evaluate, loadCorpus, findInterpreter } = require('../lib/nav/eval/run');
	const { loadLayers, measureIndoor } = require('../lib/nav/eval/metrics');
	const { compare, summarize } = require('../lib/nav/eval/compare');
	const { Geo } = require('../lib/planner/geo');
	const { openNav } = require('../lib/nav/path');
	const navDir = o.nav ? path.resolve(o.nav) : NAV_ADDON;
	const corpus = loadCorpus(o.routes ? path.resolve(o.routes) : undefined);
	const geo = new Geo(readJson(path.join(DATA, 'map-frames.json')), readJson(path.join(DATA, 'zones.json')));
	const gridDir = path.join(ROOT, 'data', 'local', 'nav3');
	const grid = fs.existsSync(path.join(gridDir, 'index.json')) ? openNav({ dir: gridDir }) : null;
	if (!grid) console.error(`nav eval: no grid at ${path.relative(ROOT, gridDir)}: blocked shares are n/a`);
	// Indoor ground (A5) from the current grid's FLAG.INDOOR surfaces, capitals apart (the packer's indoor class).
	const indoorDir = path.join(ROOT, 'data', 'local', 'nav4');
	const indoorGrid = fs.existsSync(path.join(indoorDir, 'index.json')) ? openNav({ dir: indoorDir, cacheTiles: 64 }) : null;
	if (!indoorGrid) console.error(`nav eval: no grid at ${path.relative(ROOT, indoorDir)}: indoor yards are n/a`);
	const city = indoorGrid ? require('../lib/nav/pack').cityTest({ areaTable: areaTableRows(), zoneAt: zoneLookup() }) : undefined;
	if (o.walls && !indoorGrid) throw Object.assign(new Error(`nav eval --walls: no grid at ${path.relative(ROOT, indoorDir)}`), { exit: 1 });
	const taxi = o.sweep ? readJson(path.join(DATA, 'travel.json')).taxi.nodes : null;
	// Our guides and their faction parts (format 8), read as one text.
	const guides = o.sweep
		? ['Polestar_Guides', 'Polestar_Guides_Alliance', 'Polestar_Guides_Horde'].map((n) => path.join(ROOT, 'addon', n, 'Guides.lua')).filter((f) => fs.existsSync(f)).map((f) => fs.readFileSync(f, 'utf8')).join('\n')
		: null;
	// Routes with a level are priced with zone danger from each zone's lowest level (the addon's ZoneLevels.lua source).
	const zoneLevels = corpus.routes.some((r) => r.level !== undefined && r.level !== null) ? require('../lib/maps/zonelevels').buildZoneLevels().levels : null;
	const walkedDir = o.walked || process.env.POLESTAR_WALKED || null;
	const walked = walkedDir ? require('../lib/nav/walked').openWalked(path.resolve(walkedDir)) : null;
	if (walkedDir && !walked) throw Object.assign(new Error(`nav eval --walked: no walked ground at ${walkedDir} (forge record walked --out <dir>)`), { exit: 1 });
	const common = { corpus, sweep: !!o.sweep, style, geo, taxi, guides, grid, layers: loadLayers(undefined, { indoorGrid, city }), walls: o.walls ? indoorDir : null, walked, lua: findInterpreter(), zoneLevels, log: (m) => console.error(m) };
	const fmtSummary = (label, s) => {
		const sides = Object.entries(s.sweep).map(([p, v]) => `${p} ${v.reachable}/${v.targets} goals in ${v.zones} zones`).join(', ');
		const walls = s.drawnWalls === null || s.drawnWalls === undefined ? '' : `, drawn segments through a wall ${s.drawnWalls}/${s.wallSegments} (${s.modelWalls} at a building, cave or city), doors missed ${s.doorMisses}/${s.doorCrossings}${s.exitMisses === null || s.exitMisses === undefined ? '' : ` (on the way out ${s.exitMisses}/${s.doorExits})`}`;
		const walkedText = s.walkedShare === null || s.walkedShare === undefined ? '' : `, on walked ground ${(100 * s.walkedShare).toFixed(1)}%, ${s.unwalkedYards} yd nobody walks${s.doorsRecorded === null || s.doorsRecorded === undefined ? '' : `, ${s.doorsRecorded} entries and ${s.wallsAtDoors} walls at doors players use`}`;
		return `${s.style || 'balanced'} ${label}: routes ${s.ok}/${s.routes} found, expectations ${s.pass} pass ${s.fail} fail ${s.na} n/a, blocked share ${s.blockedShare === null ? 'n/a' : `${(100 * s.blockedShare).toFixed(1)}%`}${walls}${walkedText}, median cold search ${s.medianMs} ms${sides ? `; sweep: ${sides}` : ''}`;
	};
	const report = evaluate({ navDir, ...common });
	for (const r of report.routes) {
		const m = r.metrics;
		const verdicts = r.verdicts.map((v) => `${v.pass === null ? 'n/a' : v.pass ? 'ok' : 'FAIL'} ${v.detail}`).join('; ');
		const indoor = r.result.ok && m.indoorYards !== null ? `, indoor ${m.indoorYards} yd${m.endIndoor ? ' (an end indoors)' : ''}` : '';
		const walls = r.result.ok && m.drawnWalls !== null ? `, walls ${m.drawnWalls}/${m.wallSegments}${m.wallAt ? ` (first at ${m.wallAt.join(',')})` : ''}${m.doorMisses === null ? '' : `, doors missed ${m.doorMisses}/${m.doorCrossings}`}` : '';
		const walkedText = r.result.ok && m.walkedShare !== null ? `, walked ${(100 * m.walkedShare).toFixed(0)}%${m.unwalkedYards ? ` (${m.unwalkedYards} yd nobody walks, from ${m.unwalkedAt.join(',')})` : ''}` : '';
		console.log(`${r.kind.padEnd(9)} ${r.id}: ${r.result.ok ? `${m.yards} yd, ${m.seconds} s, blocked ${m.blocked === null ? 'n/a' : `${(100 * m.blocked).toFixed(1)}%`}, climb ${m.maxClimbDeg} deg${indoor}${walls}${walkedText}, ${r.result.ms} ms` : `not found (${r.result.reason})`}${verdicts ? ` [${verdicts}]` : ''}`);
	}
	console.log(fmtSummary(path.relative(process.cwd(), navDir) || '.', report.summary));
	let code = 0;
	if (o.baseline) {
		const where = path.resolve(o.baseline);
		// A report read back is measured again for indoor yards (it may predate the indoor layer).
		const base = savedBase ? measureIndoor(savedBase, common.layers) : evaluate({ navDir: where, ...common });
		if (!base.summary) base.summary = summarize(base);
		console.log(fmtSummary(`baseline ${path.relative(process.cwd(), where) || '.'}`, base.summary));
		report.baseline = { navDir: base.navDir, summary: base.summary };
		report.compare = compare(base, report);
		for (const c of report.compare.checks) console.log(`${c.id} ${c.pass === null ? 'n/a ' : c.pass ? 'pass' : 'FAIL'} ${c.detail}`);
		console.log(report.compare.pass ? 'nav eval: no acceptance check fails' : 'nav eval: an acceptance check fails');
		if (!report.compare.pass) code = 1;
	}
	if (o.out) {
		fs.writeFileSync(path.resolve(o.out), JSON.stringify(report) + '\n');
		console.log(`nav eval: report in ${o.out}`);
	}
	return code;
}

async function prepareCmd(argv) {
	const { opts: o, positional, error } = parseArgs(argv, { options: ['--dir', '--continents', '--workers'] });
	if (error || positional.length) throw usageError(error || `unexpected argument "${positional[0]}"`);
	const router = require('../lib/nav/router');
	const dir = o.dir ? path.resolve(o.dir) : router.GRID_DIR;
	if (!fs.existsSync(path.join(dir, 'index.json'))) throw Object.assign(new Error(`no grid in ${dir} (nav build)`), { exit: 1 });
	const continents = o.continents ? String(o.continents).split(',').map(Number) : Object.keys(JSON.parse(fs.readFileSync(path.join(dir, 'index.json'), 'utf8')).continents).map(Number);
	const workers = o.workers === undefined ? 4 : Number(o.workers);
	const out = await router.prepare(dir, continents, { workers, log: (m) => console.error(m) });
	const built = out.filter((r) => r.built);
	console.log(`nav prepare: ${built.length} built (${built.reduce((s, r) => s + r.seconds, 0).toFixed(0)} s), ${out.length - built.length} kept, in ${path.relative(process.cwd(), dir) || '.'}`);
	return 0;
}

// The capitals against players' recordings (tools/lib/nav/city): extract, match, freeze, gate. --private is a folder
// outside the repository (raw positions).
async function cityCmd(argv) {
	const [step, ...rest] = argv;
	const { opts: o, positional, error } = parseArgs(rest, { flags: ['--force', '--train'], options: ['--private', '--recordings', '--maps', '--grid', '--max', '--nav', '--ground', '--spf', '--arms', '--policy', '--baseline', '--out', '--md', '--lua', '--remeasure', '--per', '--seed', '--strata', '--set', '--spawnz', '--npc-floors', '--people', '--areas', '--merge'] });
	if (error || positional.length) throw usageError(error || `unexpected argument "${positional[0]}"`);
	if (!o.private) throw usageError('nav city: --private <dir> is required (outside the repository)');
	const priv = path.resolve(o.private);
	if (!path.relative(ROOT, priv).startsWith('..')) throw usageError(`nav city: --private ${priv} lies inside the repository; private data stays outside it`);
	const { CITIES } = require('../lib/nav/city/graph');
	const zonesData = JSON.parse(fs.readFileSync(path.join(ROOT, 'data', 'forever', 'zones.json'), 'utf8'));
	const framesData = JSON.parse(fs.readFileSync(path.join(ROOT, 'data', 'forever', 'map-frames.json'), 'utf8')).forever;
	const { worldZones } = require('../lib/nav/city/world');
	// --maps world: every zone but the capitals (the world gate's zones); all: those and the capitals
	// --areas floorwalk: the floor walk's buildings (tools/lib/nav/city/areas.js), each matched on its own box; with
	// --areas and no --maps, only the areas (extract: their maps)
	let areas = [];
	if (o.areas) {
		if (o.areas !== 'floorwalk') throw usageError(`nav city: --areas floorwalk, not "${o.areas}"`);
		const { Geo } = require('../lib/planner/geo');
		const geo = new Geo(JSON.parse(fs.readFileSync(path.join(ROOT, 'data', 'forever', 'map-frames.json'), 'utf8')), zonesData);
		areas = require('../lib/nav/city/areas').floorwalkAreas({ geo, routes: JSON.parse(fs.readFileSync(path.join(ROOT, 'tools', 'lib', 'nav', 'eval', 'pathing.json'), 'utf8')).routes });
	}
	const maps = o.maps === 'world' ? worldZones(zonesData, framesData) : o.maps === 'all' ? [...worldZones(zonesData, framesData), ...Object.keys(CITIES).map(Number)] : o.maps ? String(o.maps).split(',').map(Number) : areas.length ? [] : Object.keys(CITIES).map(Number);
	const grid = path.resolve(o.grid || process.env.POLESTAR_GRID || path.join(ROOT, 'data', 'local', 'nav4'));
	const readData = (f) => JSON.parse(fs.readFileSync(path.join(ROOT, 'data', 'forever', f), 'utf8'));
	const log = (m) => console.error(m);
	// --spawnz <file>: another data build's spawnz.json (spawn heights) for the gate's NPC heights; --npc-floors <file>:
	// with the floors players stand on at NPCs it gives no height (`nav city npc-floors`; the data build's own merge)
	const spawnzOf = () => {
		const npc = JSON.parse(fs.readFileSync(o.spawnz ? path.resolve(o.spawnz) : path.join(ROOT, 'data', 'forever', 'spawnz.json'), 'utf8')).npc;
		if (!o.npcFloors) return npc;
		return require('../lib/nav/city/npcfloors').withFloors(npc, JSON.parse(fs.readFileSync(path.resolve(o.npcFloors), 'utf8')));
	};
	// doors: data/codex/entrances.json's dungeon doors with a floor (the arrow to an entrance carries it)
	const navArgs = () => ({ nav: path.resolve(o.nav || NAV_ADDON), ground: o.ground ? path.resolve(o.ground) : null, spf: o.spf ? path.resolve(o.spf) : null, arms: o.arms ? String(o.arms).split(',') : undefined, policy: o.policy || 'legacy', spawnz: spawnzOf(), taxi: readData('travel.json').taxi.nodes, doors: require('../lib/nav/city/gate').doorsOf(JSON.parse(fs.readFileSync(path.join(ROOT, 'data', 'codex', 'entrances.json'), 'utf8')), framesData) });
	if (step === 'extract') {
		if (!o.recordings) throw usageError('nav city extract: --recordings <archive> is required');
		const s = require('../lib/nav/city/extract').extract({ recordings: path.resolve(o.recordings), out: priv, maps: [...new Set([...maps, ...areas.flatMap((a) => a.maps)])], log });
		console.log(`nav city extract: ${s.sessions} sessions, ${s.people} people, ${s.hours} h; per map ${JSON.stringify(s.maps)}`);
		return 0;
	}
	const frames = readData('map-frames.json').forever;
	if (step === 'match') {
		const { matchArea } = require('../lib/nav/city/match');
		const spawnz = readData('spawnz.json').npc;
		for (const one of [...maps.map((map) => ({ map, area: null })), ...areas.map((area) => ({ map: area.maps[0], area }))]) {
			const s = matchArea({ ...one, grid, frames, spawnz, priv, log });
			console.log(`nav city match ${one.area ? one.area.id : one.map}: ${s.people} people, ${s.samples} samples, ${s.hoursMoving} h moving, ${s.trips} trips (${s.testTrips} held out), ${s.gaps} grid holes, ${s.trodden3} surfaces walked by 3+ (${(s.ms / 1000).toFixed(0)} s)`);
		}
		return 0;
	}
	if (step === 'freeze') {
		const { freezeTrips } = require('../lib/nav/city/freeze');
		for (const map of maps) {
			const s = freezeTrips({ priv, map, max: o.max ? Number(o.max) : 200, force: !!o.force });
			console.log(`nav city freeze ${map}: ${s.trips} trips from ${s.people} people`);
		}
		return 0;
	}
	if (step === 'trails') {
		const { buildTrails, trailsLua } = require('../lib/nav/city/trails');
		const { header } = require('../lib/generated');
		// --merge <Trails.lua>: laid over that layer, whose cells keep their levels (the capitals' layer as it shipped)
		const { parseTrailsLua, mergeTrails } = require('../lib/nav/city/trails');
		const built = buildTrails({ priv, maps, areas, grid, frames, train: !!o.train });
		const doc = o.merge ? mergeTrails(parseTrailsLua(fs.readFileSync(path.resolve(o.merge), 'utf8')), built) : built;
		const n = Object.values(doc.maps).reduce((s, tiles) => s + Object.values(tiles).reduce((t, l) => t + l.length, 0), 0);
		if (o.out) fs.writeFileSync(o.out, JSON.stringify(doc));
		if (o.lua) fs.writeFileSync(o.lua, trailsLua(doc, header('lua', `nav city trails${o.train ? ' --train' : ''}`, "players' recordings, aggregated (3+ distinct people per walked level)")));
		console.log(`nav city trails: ${n} walked cell levels (${o.train ? "the gate's training people" : 'all people'})${o.out ? ` -> ${o.out}` : ''}${o.lua ? ` -> ${o.lua}` : ''}`);
		return 0;
	}
	// The floor players stand on at NPCs the spawn data gives no height (tools/lib/nav/city/npcfloors.js): --people all
	// (default) for data/npc-floors.json, train for the world gate (--npc-floors; a held-out walk never judges a height
	// its own walker gave). The world's zones unless --maps (the capitals' streets float over the ground they were
	// built on, which a short walk to an NPC can't tell apart: a Stormwind patroller came out 37 yd under the street
	// a held-out walk talked to him on).
	if (step === 'npc-floors') {
		const people = o.people || 'all';
		if (!['all', 'train'].includes(people)) throw usageError(`nav city npc-floors: --people all or train, not "${people}"`);
		const zones = o.maps ? maps : worldZones(zonesData, framesData);
		const doc = require('../lib/nav/city/npcfloors').npcFloors({ priv, grid, frames: framesData, spawnz: spawnzOf(), maps: zones, people, log });
		if (o.out) fs.writeFileSync(o.out, JSON.stringify(doc, null, '\t').replace(/\{\n\t\t\t([^{}]*?)\n\t\t\}/g, (_, body) => `{ ${body.replace(/\n\t\t\t/g, ' ')} }`) + '\n');
		console.log(`nav city npc-floors: ${doc.npcs.length} NPC floors (${people} people)${o.out ? ` -> ${o.out}` : ''}`);
		return 0;
	}
	// --set world (default): the zones' strata; boundary: walks across a capital's entrance; reported: walks through the
	// places players reported (tools/lib/nav/city/reported.json)
	const set = o.set || 'world';
	if (!['world', 'boundary', 'reported'].includes(set)) throw usageError(`nav city: --set world, boundary or reported, not "${set}"`);
	if (step === 'world-sample') {
		const W = require('../lib/nav/city/world');
		const args = { priv, frames, spawnz: readData('spawnz.json').npc, seed: o.seed ? Number(o.seed) : 1, log };
		const per = o.per ? Number(o.per) : undefined;
		const s = set === 'boundary' ? W.sampleBoundary({ ...args, per }) : set === 'reported' ? W.sampleReported({ ...args, per }) : W.sampleWorld({ ...args, zones: maps, per });
		console.log(`nav city world-sample (${set}): ${s.trips.length} trips`);
		return 0;
	}
	if (step === 'world-match') {
		const s = require('../lib/nav/city/world').matchWorld({ priv, grid, frames, spawnz: readData('spawnz.json').npc, set, log });
		console.log(`nav city world-match (${set}): ${s.matched} of ${s.trips} trips matched; ${JSON.stringify(s.strata)}`);
		return 0;
	}
	if (step === 'gate' || step === 'world-gate') {
		const { gate, gateWorld, remeasure, compareReports, markdown } = require('../lib/nav/city/gate');
		const common = { priv, grid, frames, log, npcs: readData('npcs.json') };
		let report;
		if (o.remeasure) report = remeasure(JSON.parse(fs.readFileSync(o.remeasure, 'utf8')), { ...common, protos: o.arms ? String(o.arms).split(',') : [] });
		else if (step === 'world-gate') report = await gateWorld({ ...common, ...navArgs(), set, strata: o.strata ? String(o.strata).split(',') : null });
		else report = await gate({ ...common, ...navArgs(), maps });
		// City maps and world strata can deliberately select part of a larger baseline.
		const groups = step === 'gate' && o.maps ? maps : step === 'world-gate' && set === 'world' && o.strata ? String(o.strata).split(',') : undefined;
		const cmp = o.baseline ? compareReports(JSON.parse(fs.readFileSync(o.baseline, 'utf8')), report, groups) : null;
		const md = markdown(report, cmp);
		console.log(md);
		if (o.out) fs.writeFileSync(o.out, JSON.stringify(report));
		if (o.md) fs.writeFileSync(o.md, md + '\n');
		return cmp && !cmp.pass ? 1 : 0;
	}
	throw usageError(`unknown nav city step "${step}" (extract, match, freeze, trails, gate, world-sample, world-match, world-gate)`);
}

// Where players walk against the walking maps (tools/lib/nav/walked-joins.js).
async function walkedCmd(argv) {
	const [step, ...rest] = argv;
	const { opts: o, positional, error } = parseArgs(rest, { options: ['--walked', '--out', '--nav', '--maps', '--people', '--grid', '--report'] });
	if (error || positional.length) throw usageError(error || `unexpected argument "${positional[0]}"`);
	if (step !== 'joins' && step !== 'cuts') throw usageError(`unknown nav walked step "${step}" (joins, cuts)`);
	const dir = o.walked || process.env.POLESTAR_WALKED;
	if (step === 'cuts') {
		if (!dir || !o.report || !o.out) throw usageError('nav walked cuts: --walked <dir>, --report <eval.json>[,<eval.json>...] and --out <file.json> are required');
		const walked = require('../lib/nav/walked').openWalked(path.resolve(dir));
		if (!walked) throw Object.assign(new Error(`nav walked: no walked ground at ${dir}`), { exit: 1 });
		const gridDir = path.resolve(o.grid || process.env.POLESTAR_GRID || path.join(ROOT, 'data', 'local', 'nav4'));
		const reports = String(o.report).split(',').map((f) => JSON.parse(fs.readFileSync(path.resolve(f), 'utf8')));
		const res = require('../lib/nav/walked-cuts').faceCuts({ walked, gridDir, reports });
		fs.writeFileSync(o.out, JSON.stringify(res, null, '\t') + '\n');
		for (const f of res.faces) console.log(`${f.cut ? 'CUT ' : 'keep'} ${f.id}: ${f.cells} steep columns, up ${f.up}, down ${f.down}, ${f.near} near; a ${f.a.join(',')} b ${f.b.join(',')} z ${f.z.join('-')} (seed ${f.seed.deg} deg at ${f.seed.at.map(Math.round).join(',')})`);
		console.log(`nav walked cuts: ${res.seeds} climbs of ${require('../lib/nav/walked-cuts').SEED_DEG}+ deg, ${res.faces.length} faces, ${res.faces.filter((f) => f.cut).length} to cut -> ${o.out}`);
		return 0;
	}
	if (!dir) throw usageError('nav walked joins: --walked <dir> (forge record walked) is required');
	if (!o.out) throw usageError('nav walked joins: --out <file.json> is required');
	const walked = require('../lib/nav/walked').openWalked(path.resolve(dir));
	if (!walked) throw Object.assign(new Error(`nav walked: no walked ground at ${dir}`), { exit: 1 });
	const { checkWalked, joinCandidates } = require('../lib/nav/walked-joins');
	const maps = o.maps ? String(o.maps).split(',').map(Number) : [0, 1];
	const navDir = path.resolve(o.nav || NAV_ADDON);
	const check = checkWalked({ walked, navDir, maps, log: (m) => console.error(m) });
	// a place's zone: the grid chunk's area through the client's AreaTable (nav aids' rule), at the zone's map percent
	const F = require('../lib/nav/grid/format');
	const { Frames } = require('../lib/travel/geo');
	const { Geo } = require('../lib/planner/geo');
	const { loadZoneResolver } = require('../lib/nav/aids');
	const grid = path.resolve(o.grid || process.env.POLESTAR_GRID || path.join(ROOT, 'data', 'local', 'nav4'));
	const mapFrames = JSON.parse(fs.readFileSync(path.join(DATA, 'map-frames.json'), 'utf8'));
	const zonesJson = JSON.parse(fs.readFileSync(path.join(DATA, 'zones.json'), 'utf8'));
	const geo = new Geo(mapFrames, zonesJson);
	const build = JSON.parse(fs.readFileSync(path.join(grid, 'index.json'), 'utf8')).build;
	const zoneOfArea = loadZoneResolver({ dataDir: DATA, sourcesDir: SOURCES, build, frames: new Frames(mapFrames.era, zonesJson) });
	const areas = new Map();
	const zoneName = (c, x, y) => {
		const k = F.cellOf(x, y);
		const key = `${c}/${k.col}_${k.row}`;
		if (!areas.has(key)) {
			const f = path.join(grid, 'tiles', String(c), `${k.col}_${k.row}.nav.gz`);
			areas.set(key, fs.existsSync(f) ? F.decodeTile(fs.readFileSync(f)).areas : null);
		}
		const a = areas.get(key);
		const m = (a && zoneOfArea(c, a[(k.j >> 4) * 16 + (k.i >> 4)])) || (geo.containing(c, x, y, 'l')[0] || {}).map;
		if (!m || !zonesJson[String(m)]) return null;
		const p = geo.toMap(m, c, x, y, 'l');
		return { name: zonesJson[String(m)].name, at: p ? `${p.x.toFixed(1)}, ${p.y.toFixed(1)}` : '' };
	};
	const { joins, places } = joinCandidates(check, { zoneName, people: o.people ? Number(o.people) : undefined });
	const count = (list, k) => list.filter((e) => e.r === k).length;
	const summary = {
		cells: check.cells.length,
		noFloor: count(check.cells, -1),
		steps: check.steps.length,
		straight: count(check.steps, 1),
		detour: count(check.steps, 2),
		noMove: count(check.steps, 0),
		places: places.length,
		joins: joins.length,
	};
	fs.writeFileSync(path.resolve(o.out), JSON.stringify({ walked: { countedVoters: walked.index.countedVoters, countedSessions: walked.index.countedSessions }, summary, joins, places }, null, 1) + '\n');
	console.log(`nav walked joins: ${summary.cells} cells walked (${summary.noFloor} with no floor on the maps), ${summary.steps} steps (${summary.noMove} no move, ${summary.detour} only round), ${summary.places} places, ${summary.joins} step joins -> ${o.out}`);
	return 0;
}

const SUBCOMMANDS = { build, path: route, aids, eval: evalCmd, prepare: prepareCmd, city: cityCmd, walked: walkedCmd };

// Subcommands retired for Forge (docs/forge/nav.md); each prints its replacement.
const RETIRED = {
	pack: 'forge nav pack [--dir <grid>] [--layers <dir>] [--out <addon dir>] [--cells N] [--date YYYY-MM-DD]',
	check: 'forge nav check [--out <addon dir>]',
	layers: 'forge nav layers roads [--c 0|1] [--allowlist] [--offline] [--wow <dir>], forge nav layers hubs [--dir <grid>]',
};

async function run(argv) {
	const [sub, ...rest] = argv;
	try {
		if (!sub || sub === '--help' || sub === '-h') {
			console.log(usage);
			return sub ? 0 : 2;
		}
		if (Object.hasOwn(RETIRED, sub)) {
			console.error(`polestar nav ${sub} was retired: ${RETIRED[sub]}`);
			return 2;
		}
		const fn = SUBCOMMANDS[sub];
		if (!fn) throw usageError(`unknown nav command "${sub}"`);
		return await fn(rest);
	} catch (err) {
		if (err.exit === 2) {
			console.error(`${err.message}\n\n${usage}`);
			return 2;
		}
		if (err.exit === 1) {
			console.error(`nav: ${err.message}`);
			return 1;
		}
		throw err;
	}
}

module.exports = { name: 'nav', summary: "Terrain navigation from the client geometry (build the grid, route between map points) and Polestar's walking router with its maps (Polestar_Nav)", usage, run, aidsOut };
