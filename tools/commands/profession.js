'use strict';
// node tools/polestar.js profession draft|gathering ... (profession build was retired: forge data professions)

const fs = require('node:fs');
const path = require('node:path');
const { parseArgs } = require('node:util');

const { ROOT, DATA } = require('../lib/paths');

const usage = `usage: node tools/polestar.js profession draft <Profession> [options]
       node tools/polestar.js profession gathering build|check|abundance|import|nodes|spots|spawns|waters [options]

(profession build was retired: forge data professions [--data DIR] [--sources DIR] [--build V] [--out FILE])

draft: prints (or writes) a 1-300 guide for a crafting profession (Alchemy,
Blacksmithing, Enchanting, Engineering, Leatherworking, Tailoring): the
cheapest sensible recipe chain by expected crafts and material cost, with
trainer visits, recipes to learn, materials to buy or gather, and skill
checkpoints at 75/150/225/300.

  --data <dir>         reference data (default data/forever)
  --out [file]         write the guide (default guides/forever/professions/<name>.guide)
  --quiet              no plan summary on stderr

gathering build: rewrites the fourteen generated guides in guides/forever/professions
(mining, herbalism, skinning, fishing and lockpicking from their gathering route files
in tools/lib/professions/routes, cooking, first-aid, and the paired
fishing-cooking, herbalism-alchemy, mining-blacksmithing, mining-engineering,
skinning-leatherworking and tailoring-enchanting, tools/lib/professions/pairs.js, and
herbalism-mining, tools/lib/professions/gathering/pair-gathering.js) from their specs in
tools/lib/professions/gathering/specs.js and data/forever (node spawns,
professions, items, npcs, objects). Run \`compile\` afterwards. The rules every
profession guide keeps: docs/forge/professions.md.
gathering check: builds them in memory and exits 1 when a committed guide
differs (writes nothing).
--only <name,...> (build and check): those guides alone (mining, fishing-cooking,
...: the file names without .guide), each as the whole build writes it; the
others are not built, written or compared.
gathering abundance: rewrites tools/lib/professions/gathering/node-abundance.json,
the nodes of each kind a zone holds at once, from the spawn pools of the
Forever TrinityCore world database (data/local/forever-tdb/world.sqlite).
gathering import: rewrites tools/lib/professions/gathering/node-import.json from a
third-party node table (--from <Data.lua>; MIT, THIRD_PARTY.md "node spawn points"):
each herb, ore and fishing pool kind's spawn points per zone map.
gathering nodes: rewrites tools/lib/professions/gathering/gathering-nodes.json,
every herb, ore and fishing pool spawn point (the world database's, with the
chance the spawn pools keep it up, merged with node-import.json's and where
players gathered, points within 10 yards of one already taken left out), and
what a node or a skinned beast gives from players' gathers in the recordings
archive's session files (--recordings): the gathering areas of the Herbalism,
Mining and Skinning guides and the node spawn markers. --report <file> writes
the points per kind and zone by source (Markdown).
gathering spots: rewrites addon/Polestar/Core/GatherData.lua, where each herb,
ore and fishing pool can spawn and the skill it asks, for While you're here's
gathering spots (--check: exit 1 when it differs, writes nothing).
gathering spawns: rewrites addon/Polestar/Core/NodeData.lua, every herb, ore and
fishing pool spawn point of gathering-nodes.json and every spawn of the beasts
Skinning hunts, for the node spawn markers of the gathering guides (--check: exit
1 when it differs, writes nothing).
gathering waters: rewrites tools/lib/professions/gathering/fishing-waters.json,
each zone's fishing loot and the Fishing skill from which it loses no fish
(the world database), and where players stood when they caught fish and the
deaths recorded near each stand (the recordings archive's session files,
--recordings).
gathering skinnable: rewrites tools/lib/professions/gathering/skinnable.json, the
creatures a player can skin (the world database: type Beast, or skinning loot);
the Skinning loops take only those.

  --data <dir>         reference data (default data/forever)
  --tdb <file>         world database (abundance, nodes and waters)
  --recordings <dir>   the recordings archive's session files (nodes and waters)
  --from <file>        the node table to convert (import only)
  --report <file>      the merge's counts per kind and zone (nodes only)
  --stdout             print the guides instead of writing them (build only)
  --only <name,...>    build or check only these guides (build and check)
  --check              compare instead of writing (spots and spawns only)`;

function fail(msg) {
	console.error(`${msg}\n\n${usage}`);
	return 2;
}

async function runDraft(rest) {
	let values;
	let positionals;
	// `--out` may come with or without a file name.
	const args = rest.slice();
	const outAt = args.indexOf('--out');
	let outDefault = false;
	if (outAt >= 0 && (outAt === args.length - 1 || args[outAt + 1].startsWith('--'))) {
		args.splice(outAt, 1);
		outDefault = true;
	}
	try {
		({ values, positionals } = parseArgs({
			args,
			options: { data: { type: 'string' }, out: { type: 'string' }, quiet: { type: 'boolean' } },
			allowPositionals: true,
			strict: true,
		}));
	} catch (err) {
		return fail(err.message);
	}
	if (positionals.length !== 1) return fail('draft needs one profession name');
	const { draftGuide, draftData } = require('../lib/professions/guide');
	const data = draftData(path.resolve(values.data || DATA));
	const { text, plan } = draftGuide(positionals[0], data);
	if (!values.quiet) {
		console.error(`${plan.profession.name}: ${plan.segments.length} segments, about ${(plan.total / 10000).toFixed(1)}g of materials (heuristic)`);
		for (const s of plan.segments) console.error(`  ${String(s.from).padStart(3)}-${String(s.to).padEnd(3)} ${s.recipe.name} x${s.count}`);
	}
	const out = outDefault ? path.join(ROOT, 'guides', 'forever', 'professions', `${plan.profession.name.toLowerCase()}.guide`) : values.out ? path.resolve(values.out) : null;
	if (out) {
		fs.mkdirSync(path.dirname(out), { recursive: true });
		fs.writeFileSync(out, text);
		if (!values.quiet) console.error(`wrote ${path.relative(process.cwd(), out)}`);
	} else {
		process.stdout.write(text);
	}
	return 0;
}

function runGathering(rest) {
	let values;
	let positionals;
	try {
		({ values, positionals } = parseArgs({ args: rest, options: { data: { type: 'string' }, stdout: { type: 'boolean' }, tdb: { type: 'string' }, recordings: { type: 'string' }, check: { type: 'boolean' }, from: { type: 'string' }, report: { type: 'string' }, only: { type: 'string' } }, allowPositionals: true, strict: true }));
	} catch (err) {
		return fail(err.message);
	}
	const [mode, ...extra] = positionals;
	if (!['build', 'check', 'abundance', 'import', 'nodes', 'spots', 'spawns', 'waters', 'skinnable'].includes(mode)) return fail(mode ? `unknown gathering subcommand "${mode}"` : 'gathering needs build, check, abundance, import, nodes, spots, spawns, waters or skinnable');
	if (extra.length) return fail(`unexpected argument "${extra[0]}"`);
	if (values.stdout && mode !== 'build') return fail('--stdout goes with gathering build');
	if (values.tdb && !['abundance', 'waters', 'nodes', 'skinnable'].includes(mode)) return fail('--tdb goes with gathering abundance, nodes, waters or skinnable');
	if (values.recordings && mode !== 'waters' && mode !== 'nodes') return fail('--recordings goes with gathering nodes or waters');
	if ((mode === 'waters' || mode === 'nodes') && !values.recordings) return fail(`gathering ${mode} needs --recordings <dir>`);
	if (values.check && mode !== 'spots' && mode !== 'spawns') return fail('--check goes with gathering spots or spawns');
	if (values.from && mode !== 'import') return fail('--from goes with gathering import');
	if (mode === 'import' && !values.from) return fail('gathering import needs --from <file>');
	if (values.report && mode !== 'nodes') return fail('--report goes with gathering nodes');
	if (values.only !== undefined && mode !== 'build' && mode !== 'check') return fail('--only goes with gathering build or check');
	let only = null;
	if (values.only !== undefined) {
		const { guideNames } = require('../lib/professions/gathering/build');
		const names = guideNames();
		only = new Set(values.only.split(',').map((s) => s.trim().replace(/\.guide$/, '')).filter(Boolean));
		const unknown = [...only].filter((n) => !names.includes(n));
		if (!only.size || unknown.length) return fail(`--only: ${unknown.length ? `no generated guide named ${unknown.join(', ')}` : 'no guide named'} (the names: ${names.join(', ')})`);
	}
	if (mode === 'import') return writeImport(path.resolve(values.from));
	const { context } = require('../lib/professions/gathering/common');
	const ctx = context(values.data ? path.resolve(values.data) : undefined);
	const tdb = values.tdb ? path.resolve(values.tdb) : path.join(ROOT, 'data', 'local', 'forever-tdb', 'world.sqlite');
	if (mode === 'abundance') return writeAbundance(ctx, tdb);
	if (mode === 'waters') return writeWaters(ctx, tdb, path.resolve(values.recordings));
	if (mode === 'nodes') return writeNodes(ctx, tdb, path.resolve(values.recordings), values.report ? path.resolve(values.report) : null);
	if (mode === 'skinnable') {
		if (!fs.existsSync(tdb)) return fail(`${path.relative(process.cwd(), tdb)} missing`);
		const S = require('../lib/professions/gathering/skinning');
		const ids = S.deriveSkinnable(tdb, ctx.data.npcs);
		fs.writeFileSync(S.SKINNABLE_FILE, S.renderSkinnable(ids));
		console.error(`wrote ${path.relative(process.cwd(), S.SKINNABLE_FILE)}: ${ids.length} creatures`);
		return 0;
	}
	const { reportSync } = require('../lib/generated');
	if (mode === 'spots') {
		const S = require('../lib/professions/gathering/spots');
		return reportSync({ [S.OUT_FILE]: S.render(ctx) }, S.OUT_DIR, { check: values.check === true, command: 'profession gathering spots' });
	}
	if (mode === 'spawns') {
		const S = require('../lib/professions/gathering/spawns');
		return reportSync({ [S.OUT_FILE]: S.render(ctx) }, S.OUT_DIR, { check: values.check === true, command: 'profession gathering spawns' });
	}
	const { buildAll, OUT_DIR } = require('../lib/professions/gathering/build');
	const notes = [];
	const files = buildAll(ctx, notes, only);
	for (const n of notes) console.error(`note: ${n}`);
	if (values.stdout) {
		for (const [name, text] of Object.entries(files)) process.stdout.write(`==> ${name}\n${text}\n`);
		return 0;
	}
	return reportSync(files, OUT_DIR, { check: mode === 'check', command: 'profession gathering build' });
}

// node-abundance.json: one line per zone and node kind.
function writeAbundance(ctx, tdb) {
	if (!fs.existsSync(tdb)) return fail(`${path.relative(process.cwd(), tdb)} missing`);
	const A = require('../lib/professions/gathering/abundance');
	const { maps } = A.derive(tdb, ctx.data.objects, ctx.project);
	const ids = Object.keys(maps);
	const lines = ['{', `\t"about": ${JSON.stringify(A.ABOUT)},`, '\t"maps": {'];
	ids.forEach((map, i) => {
		const names = Object.keys(maps[map]);
		lines.push(`\t\t${JSON.stringify(map)}: {`);
		names.forEach((name, j) => lines.push(`\t\t\t${JSON.stringify(name)}: ${JSON.stringify(maps[map][name])}${j < names.length - 1 ? ',' : ''}`));
		lines.push(`\t\t}${i < ids.length - 1 ? ',' : ''}`);
	});
	lines.push('\t}', '}', '');
	fs.writeFileSync(A.FILE, lines.join('\n'));
	console.error(`wrote ${path.relative(process.cwd(), A.FILE)}: ${ids.length} zones`);
	return 0;
}

// node-import.json: the node table, read into JSON.
function writeImport(file) {
	if (!fs.existsSync(file)) return fail(`${file} missing`);
	const IM = require('../lib/professions/gathering/import');
	const table = IM.parse(fs.readFileSync(file, 'utf8'));
	fs.writeFileSync(IM.FILE, IM.render(table));
	const n = Object.values(table.maps).reduce((s, z) => s + Object.values(z).reduce((t, p) => t + p.length, 0), 0);
	console.error(`wrote ${path.relative(process.cwd(), IM.FILE)}: ${Object.keys(table.kinds).length} kinds, ${Object.keys(table.maps).length} maps, ${n} points`);
	return 0;
}

// gathering-nodes.json: one line per zone map and node kind, per yield and per skin level. `report`: the merge's
// counts as Markdown, per kind (all zones) and per zone and kind (database and objects.json before, then each
// source's new points, then the merged total).
function writeNodes(ctx, tdb, recordingsDir, report) {
	if (!fs.existsSync(tdb)) return fail(`${path.relative(process.cwd(), tdb)} missing`);
	if (!fs.existsSync(recordingsDir)) return fail(`${recordingsDir} missing`);
	const N = require('../lib/professions/gathering/nodes');
	const table = N.derive({ tdbFile: tdb, recordingsDir, objects: ctx.data.objects, npcs: ctx.data.npcs, project: ctx.project, frames: ctx.data.mapFrames || ctx.data['map-frames'] || {} });
	fs.writeFileSync(N.FILE, N.render(table));
	const spawns = Object.values(table.maps).reduce((s, z) => s + Object.values(z.kinds).reduce((t, k) => t + (k.pts ? k.pts.split(' ').length : 0), 0), 0);
	console.error(`wrote ${path.relative(process.cwd(), N.FILE)}: ${Object.keys(table.maps).length} zones, ${spawns} spawns, ${Object.keys(table.yields).length} node kinds and ${Object.keys(table.skins).length} beast levels with yields`);
	if (report) {
		const zone = (m) => (ctx.data.zones && ctx.data.zones[m] && ctx.data.zones[m].name) || (ctx.zoneName ? ctx.zoneName(m) : m);
		const drop = (f) => f.dropped || {};
		const row = (f) => [f.import || 0, f.db || 0, f.objects || 0, f.recorded || 0, (f.matched || 0) + (f.onImport || 0), drop(f).db || 0, drop(f).objects || 0, drop(f).recorded || 0, (f.import || 0) + (f.db || 0) + (f.objects || 0) + (f.recorded || 0)];
		const byKind = new Map();
		const zoneRows = [];
		for (const [map, kinds] of Object.entries(table.stats)) {
			for (const [name, f] of Object.entries(kinds)) {
				const r = row(f);
				const k = byKind.get(name) || [0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
				for (let i = 0; i < 9; i++) k[i] += r[i];
				k[9]++;
				byKind.set(name, k);
				zoneRows.push([zone(map), map, name, ...r]);
			}
		}
		const line = (k) => (table.kinds.get(k) || {}).line || 0;
		const cols = '| import | +db | +objects | +recorded | on import points | dropped db | dropped objects | dropped recorded | merged |';
		const L = ['# Node spawn points: the merge', '', `${spawns} points on ${Object.keys(table.maps).length} maps. "import" = node-import.json's points (the authority for each map and kind it lists, each in the frame the other sources confirm); "+db", "+objects", "+recorded" = the world database's, objects.json's and players' recorded points kept beside them (more than 10 yd from the import's points of their kind's family; on a map and kind the import lists only when confirmed); "on import points" = database and objects.json spawns an import point of their family stands on; "dropped" = points left out as unconfirmed.`, '', '## Per kind', '', `| kind | line | zones ${cols}`, '|---|---|---|---|---|---|---|---|---|---|---|---|'];
		for (const [name, k] of [...byKind].sort((a, b) => line(a[0]) - line(b[0]) || a[0].localeCompare(b[0]))) L.push(`| ${name} | ${line(name)} | ${k[9]} | ${k.slice(0, 9).join(' | ')} |`);
		L.push('', '## Per zone and kind', '', `| zone | map | kind ${cols}`, '|---|---|---|---|---|---|---|---|---|---|---|---|');
		for (const r of zoneRows.sort((a, b) => String(a[0]).localeCompare(String(b[0])) || a[2].localeCompare(b[2]))) L.push(`| ${r.join(' | ')} |`);
		fs.writeFileSync(report, `${L.join('\n')}\n`);
		console.error(`wrote ${report}`);
	}
	return 0;
}

// fishing-waters.json: one line per zone's numbers and one per stand.
function writeWaters(ctx, tdb, recordingsDir) {
	if (!fs.existsSync(tdb)) return fail(`${path.relative(process.cwd(), tdb)} missing`);
	if (!fs.existsSync(recordingsDir)) return fail(`${recordingsDir} missing`);
	const Wt = require('../lib/professions/gathering/waters');
	// The walking grid (POLESTAR_GRID or data/local/nav4): the fishing stands at each water's shore (shores.js).
	const R = require('../lib/nav/router');
	if (!fs.existsSync(path.join(R.GRID_DIR, 'index.json'))) return fail(`the fishing stands need the walking grid: none at ${R.GRID_DIR} (set POLESTAR_GRID)`);
	const nav = R.open(R.GRID_DIR, { fingerprint: false }).nav;
	const table = Wt.derive({ tdbFile: tdb, recordingsDir, zones: ctx.data.zones, project: ctx.project, areas: ctx.data.areas, objects: ctx.data.objects, nav });
	fs.writeFileSync(Wt.FILE, Wt.render(table));
	const maps = Object.values(table.maps);
	console.error(`wrote ${path.relative(process.cwd(), Wt.FILE)}: ${maps.length} zones, ${maps.reduce((s, z) => s + (z.stands || []).length, 0)} stands, ${maps.reduce((s, z) => s + (z.shores || []).length, 0)} shore points`);
	return 0;
}

// stations.json: the world database's crafting stations (anvils, forges, cooking fires) per spell focus name.
function runStations(rest) {
	let values;
	try {
		({ values } = parseArgs({ args: rest, options: { data: { type: 'string' }, tdb: { type: 'string' }, focus: { type: 'string' } }, strict: true }));
	} catch (err) {
		return fail(err.message);
	}
	const S = require('../lib/professions/stations');
	const tdb = values.tdb ? path.resolve(values.tdb) : path.join(ROOT, 'data', 'local', 'forever-tdb', 'world.sqlite');
	if (!fs.existsSync(tdb)) return fail(`${path.relative(process.cwd(), tdb)} missing`);
	const csv = values.focus ? path.resolve(values.focus) : null;
	if (!csv || !fs.existsSync(csv)) return fail('profession stations needs --focus <SpellFocusObject.csv> (the client table, data/sources/wago/<build>/)');
	const profs = JSON.parse(fs.readFileSync(path.join(path.resolve(values.data || DATA), 'professions.json'), 'utf8'));
	const wanted = new Set(Object.values(profs).flatMap((p) => (p.recipes || []).map((r) => r.focus).filter(Boolean)));
	const stations = S.derive(tdb, S.focusNames(csv), wanted);
	fs.writeFileSync(S.FILE, S.render(stations));
	console.error(`wrote ${path.relative(process.cwd(), S.FILE)}: ${Object.entries(stations).map(([k, v]) => `${k} ${v.length}`).join(', ')}`);
	return 0;
}

async function run(argv) {
	const [sub, ...rest] = argv;
	if (sub === 'build') {
		console.error('polestar profession build was retired: forge data professions [--data DIR] [--sources DIR] [--build V] [--out FILE]');
		return 2;
	}
	if (sub === 'draft') return runDraft(rest);
	if (sub === 'stations') return runStations(rest);
	if (sub === 'gathering') return runGathering(rest);
	return fail(sub ? `unknown subcommand "${sub}"` : 'missing subcommand');
}

module.exports = { name: 'profession', summary: 'Draft a crafting guide; build or check the generated gathering guides', usage, run };
