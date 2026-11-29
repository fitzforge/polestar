'use strict';
// node tools/polestar.js profession draft|gathering ... (profession build was retired: forge data professions)

const fs = require('node:fs');
const path = require('node:path');
const { parseArgs } = require('node:util');

const { ROOT, DATA } = require('../lib/paths');

const usage = `usage: node tools/polestar.js profession draft <Profession> [options]
       node tools/polestar.js profession gathering build|check|abundance|nodes|spots|waters [options]

(profession build was retired: forge data professions [--data DIR] [--sources DIR] [--build V] [--out FILE])

draft: prints (or writes) a 1-300 guide for a crafting profession (Alchemy,
Blacksmithing, Enchanting, Engineering, Leatherworking, Tailoring): the
cheapest sensible recipe chain by expected crafts and material cost, with
trainer visits, recipes to learn, materials to buy or gather, and skill
checkpoints at 75/150/225/300.

  --data <dir>         reference data (default data/forever)
  --out [file]         write the guide (default guides/forever/professions/<name>.guide)
  --quiet              no plan summary on stderr

gathering build: rewrites the thirteen generated guides in guides/forever/professions
(mining, herbalism, skinning, fishing and lockpicking from their gathering route files
in tools/lib/professions/routes, cooking, first-aid, and the paired
fishing-cooking, herbalism-alchemy, mining-blacksmithing, mining-engineering,
skinning-leatherworking and tailoring-enchanting, tools/lib/professions/pairs.js) from their specs in
tools/lib/professions/gathering/specs.js and data/forever (node spawns,
professions, items, npcs, objects). Run \`compile\` afterwards. The rules every
profession guide keeps: docs/forge/professions.md.
gathering check: builds them in memory and exits 1 when a committed guide
differs (writes nothing).
gathering abundance: rewrites tools/lib/professions/gathering/node-abundance.json,
the nodes of each kind a zone holds at once, from the spawn pools of the
Forever TrinityCore world database (data/local/forever-tdb/world.sqlite).
gathering nodes: rewrites tools/lib/professions/gathering/gathering-nodes.json,
every herb and ore spawn of the world database with the chance the spawn pools
keep it up, and what a node or a skinned beast gives from players' gathers in
the recordings archive's session files (--recordings): the farming loops of the
Herbalism, Mining and Skinning guides.
gathering spots: rewrites addon/Polestar/Core/GatherData.lua, where each herb,
ore and fishing pool can spawn and the skill it asks, for While you're here's
gathering spots (--check: exit 1 when it differs, writes nothing).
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
  --stdout             print the guides instead of writing them (build only)
  --check              compare instead of writing (spots only)`;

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
		({ values, positionals } = parseArgs({ args: rest, options: { data: { type: 'string' }, stdout: { type: 'boolean' }, tdb: { type: 'string' }, recordings: { type: 'string' }, check: { type: 'boolean' } }, allowPositionals: true, strict: true }));
	} catch (err) {
		return fail(err.message);
	}
	const [mode, ...extra] = positionals;
	if (!['build', 'check', 'abundance', 'nodes', 'spots', 'waters', 'skinnable'].includes(mode)) return fail(mode ? `unknown gathering subcommand "${mode}"` : 'gathering needs build, check, abundance, nodes, spots, waters or skinnable');
	if (extra.length) return fail(`unexpected argument "${extra[0]}"`);
	if (values.stdout && mode !== 'build') return fail('--stdout goes with gathering build');
	if (values.tdb && !['abundance', 'waters', 'nodes', 'skinnable'].includes(mode)) return fail('--tdb goes with gathering abundance, nodes, waters or skinnable');
	if (values.recordings && mode !== 'waters' && mode !== 'nodes') return fail('--recordings goes with gathering nodes or waters');
	if ((mode === 'waters' || mode === 'nodes') && !values.recordings) return fail(`gathering ${mode} needs --recordings <dir>`);
	if (values.check && mode !== 'spots') return fail('--check goes with gathering spots');
	const { context } = require('../lib/professions/gathering/common');
	const ctx = context(values.data ? path.resolve(values.data) : undefined);
	const tdb = values.tdb ? path.resolve(values.tdb) : path.join(ROOT, 'data', 'local', 'forever-tdb', 'world.sqlite');
	if (mode === 'abundance') return writeAbundance(ctx, tdb);
	if (mode === 'waters') return writeWaters(ctx, tdb, path.resolve(values.recordings));
	if (mode === 'nodes') return writeNodes(ctx, tdb, path.resolve(values.recordings));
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
	const { buildAll, OUT_DIR } = require('../lib/professions/gathering/build');
	const notes = [];
	const files = buildAll(ctx, notes);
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

// gathering-nodes.json: one line per zone map and node kind, per yield and per skin level.
function writeNodes(ctx, tdb, recordingsDir) {
	if (!fs.existsSync(tdb)) return fail(`${path.relative(process.cwd(), tdb)} missing`);
	if (!fs.existsSync(recordingsDir)) return fail(`${recordingsDir} missing`);
	const N = require('../lib/professions/gathering/nodes');
	const table = N.derive({ tdbFile: tdb, recordingsDir, objects: ctx.data.objects, npcs: ctx.data.npcs, project: ctx.project, frames: ctx.data.mapFrames || ctx.data['map-frames'] || {} });
	fs.writeFileSync(N.FILE, N.render(table));
	const spawns = Object.values(table.maps).reduce((s, z) => s + Object.values(z.kinds).reduce((t, k) => t + (k.pts ? k.pts.split(' ').length : 0), 0), 0);
	console.error(`wrote ${path.relative(process.cwd(), N.FILE)}: ${Object.keys(table.maps).length} zones, ${spawns} spawns, ${Object.keys(table.yields).length} node kinds and ${Object.keys(table.skins).length} beast levels with yields`);
	return 0;
}

// fishing-waters.json: one line per zone's numbers and one per stand.
function writeWaters(ctx, tdb, recordingsDir) {
	if (!fs.existsSync(tdb)) return fail(`${path.relative(process.cwd(), tdb)} missing`);
	if (!fs.existsSync(recordingsDir)) return fail(`${recordingsDir} missing`);
	const Wt = require('../lib/professions/gathering/waters');
	const table = Wt.derive({ tdbFile: tdb, recordingsDir, zones: ctx.data.zones, project: ctx.project, areas: ctx.data.areas });
	fs.writeFileSync(Wt.FILE, Wt.render(table));
	const maps = Object.values(table.maps);
	console.error(`wrote ${path.relative(process.cwd(), Wt.FILE)}: ${maps.length} zones, ${maps.reduce((s, z) => s + (z.stands || []).length, 0)} stands`);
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
