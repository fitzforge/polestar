'use strict';
// Runs addon Lua under a real Lua 5.1 against tests/lua/wow_stub.lua.
//
//   const { runAddon } = require('./helpers/lua');
//   const [result] = runAddon({
//     stubs: ['stub_world.lua'],             // extra files from tests/lua/, after wow_stub.lua
//     before: 'stub.world.setLevel(3)',      // Lua run after the stubs, before any addon file
//     addons: ['Polestar', 'Polestar_Guides'],
//     saved: { Polestar: 'PolestarDB = { schema = 1, settings = {} }' },  // restored before ADDON_LOADED
//     login: true,                           // fire PLAYER_LOGIN / PLAYER_ENTERING_WORLD after loading
//     script: 'emit(Polestar.Engine.GetStepIndex())',
//     env: { POLESTAR_STUB_STRICT: 'warn' },  // this run's environment over the process's (a value '' clears one)
//   }).emitted;
//
// Addons load the way the client loads them: every file listed by the TOC, XML
// manifests expanded in order, each chunk called with (addonName, namespace).
// An addon entry may be { name, files: [...] } (paths relative to the addon
// folder, or absolute paths taken as is; .xml expanded) to load a subset, or
// { name, dir } to load the addon folder `dir` (outside addon/, e.g. a pack
// built into a temp folder) by its TOC. emit(value) prints one JSON line;
// runAddon returns those values parsed, in order. A Lua error fails loudly.
// Each addon file's chunk is listed in stub.addonSources: wow_stub.lua's map
// guard tells addon code by it.

const { spawnSync } = require('node:child_process');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { findLua } = require('../../tools/lib/lua');

const ROOT = path.join(__dirname, '..', '..');
// POLESTAR_ADDON_DIR loads the addons from another copy (A/B profiling against
// an earlier build, tests/helpers/profile.js).
const ADDONS = process.env.POLESTAR_ADDON_DIR ? path.resolve(process.env.POLESTAR_ADDON_DIR) : path.join(ROOT, 'addon');
const STUBS = path.join(ROOT, 'tests', 'lua');
// Polestar's load-on-demand addons runAddon loads when the addon asks (C_AddOns.LoadAddOn): the quest-log
// modes (Polestar_FreeMode: Free mode, the hand-in planner), settings window (Polestar_Options), our skins and layouts (Polestar_Skins), Freedoom Arcade (Polestar_Arcade: the
// first Play), the ground trail (Polestar_GroundTrail: when it is turned on or its introduction opens) and the group finder (Polestar_GroupFinder: on at login, or turned on).
const LOAD_ON_DEMAND = ['Polestar_FreeMode', 'Polestar_Options', 'Polestar_Skins', 'Polestar_Arcade', 'Polestar_GroundTrail', 'Polestar_GroupFinder'];

function norm(p) {
	return p.replace(/\\/g, '/');
}

// Files an XML manifest loads, in order. Only <Script file> and <Include file>
// are used by Polestar's manifests.
function xmlFiles(xmlPath) {
	const dir = path.dirname(xmlPath);
	const text = fs.readFileSync(xmlPath, 'utf8').replace(/<!--[\s\S]*?-->/g, '');
	const out = [];
	const re = /<(Script|Include)\s+file\s*=\s*"([^"]+)"\s*\/?>/g;
	let m;
	while ((m = re.exec(text))) {
		const target = path.join(dir, norm(m[2]));
		if (!fs.existsSync(target)) throw new Error(`${path.relative(ROOT, xmlPath)} references missing ${m[2]}`);
		if (m[1] === 'Include' || target.toLowerCase().endsWith('.xml')) out.push(...xmlFiles(target));
		else out.push(target);
	}
	return out;
}

function expand(addonDir, entries) {
	const out = [];
	for (const rel of entries) {
		const target = path.isAbsolute(rel) ? rel : path.join(addonDir, norm(rel));
		if (!fs.existsSync(target)) throw new Error(`${path.relative(ROOT, addonDir)}: missing ${rel}`);
		if (target.toLowerCase().endsWith('.xml')) out.push(...xmlFiles(target));
		else out.push(target);
	}
	return out;
}

// The TOC's file list (lines that are not blank, comments or ## metadata).
function tocEntries(addonDir) {
	const name = path.basename(addonDir);
	const toc = path.join(addonDir, `${name}.toc`);
	if (!fs.existsSync(toc)) throw new Error(`no TOC at ${path.relative(ROOT, toc)}`);
	return fs
		.readFileSync(toc, 'utf8')
		.split(/\r?\n/)
		.map((l) => l.trim())
		.filter((l) => l && !l.startsWith('#'));
}

// The files an addon folder's TOC loads, in order (the folder may be anywhere).
function dirFiles(dir) {
	return expand(dir, tocEntries(dir));
}

function tocFiles(addonName) {
	return dirFiles(path.join(ADDONS, addonName));
}

function luaString(s) {
	return '"' + String(s).replace(/\\/g, '\\\\').replace(/"/g, '\\"').replace(/\n/g, '\\n') + '"';
}

function buildProgram(opts) {
	const lines = [];
	lines.push(`package.path = ${luaString(STUBS + '/?.lua;')} .. package.path`);
	lines.push(`dofile(${luaString(path.join(STUBS, 'wow_stub.lua'))})`);
	for (const s of opts.stubs || []) lines.push(`dofile(${luaString(path.join(STUBS, s))})`);
	if (opts.before) lines.push(opts.before);
	lines.push(`local function __load(name, files, saved)
  local ns = {}
  for _, f in ipairs(files) do
    local chunk, err = loadfile(f)
    if not chunk then error(err, 0) end
    stub.addonSources["@" .. f] = name
    chunk(name, ns)
  end
  if saved then saved() end
  stub.addonLoaded(name)
  return ns
end`);
	// The settings window (Polestar_Options, load on demand: UI/OptionsLoader.lua asks for it the first time
	// the settings open), our skins and layouts (Polestar_Skins: Theme/SkinApi.lua, when one of them is wanted)
	// and Freedoom Arcade, loaded from their TOC when asked, as the client loads them (forge-addontest's run.rs
	// does the same; a test's own stub.packs entry, stub_packs.lua, wins).
	const lod = LOAD_ON_DEMAND.filter((n) => !(opts.addons || []).some((e) => (typeof e === 'string' ? e : e.name) === n) && fs.existsSync(path.join(ADDONS, n, `${n}.toc`)));
	if (lod.length) {
		lines.push(`do
  local parts, load = { ${lod.map((n) => `[${luaString(n)}] = { ${tocFiles(n).map(luaString).join(', ')} }`).join(', ')} }, C_AddOns.LoadAddOn
  function C_AddOns.LoadAddOn(name)
    local files = parts[name]
    if files and not (stub.packs and stub.packs[name]) then
      parts[name] = nil
      __load(name, files)
      return true, nil
    end
    return load(name)
  end
end`);
	}
	for (const entry of opts.addons || []) {
		const name = typeof entry === 'string' ? entry : entry.name;
		const files = entry.dir ? expand(entry.dir, tocEntries(entry.dir)) : typeof entry === 'string' || !entry.files ? tocFiles(name) : expand(path.join(ADDONS, name), entry.files);
		const saved = opts.saved && opts.saved[name] ? `function() ${opts.saved[name]} end` : 'nil';
		lines.push(`__load(${luaString(name)}, { ${files.map(luaString).join(', ')} }, ${saved})`);
	}
	if (opts.login) lines.push('stub.login()');
	if (opts.script) lines.push(opts.script);
	return lines.join('\n');
}

// The values a program emitted (its "@@JSON " lines), in order.
function parseEmitted(stdout) {
	const emitted = [];
	for (const line of stdout.split('\n')) {
		if (line.startsWith('@@JSON ')) emitted.push(JSON.parse(line.slice(7)));
	}
	return emitted;
}

function runAddon(opts = {}) {
	const program = buildProgram(opts);
	const file = path.join(os.tmpdir(), `polestar-test-${process.pid}-${Date.now()}-${Math.random().toString(36).slice(2)}.lua`);
	fs.writeFileSync(file, program);
	try {
		const env = opts.env ? { ...process.env, ...opts.env } : undefined;
		const r = spawnSync(findLua(), [file], { encoding: 'utf8', cwd: ROOT, maxBuffer: 64 * 1024 * 1024, env });
		if (r.error) throw r.error;
		if (r.status !== 0) {
			const err = new Error(`Lua failed (exit ${r.status}):\n${r.stderr}\n${r.stdout}`);
			err.stdout = r.stdout;
			err.stderr = r.stderr;
			throw err;
		}
		return { emitted: parseEmitted(r.stdout), stdout: r.stdout, stderr: r.stderr };
	} finally {
		fs.rmSync(file, { force: true });
	}
}

module.exports = { runAddon, buildProgram, parseEmitted, STUBS, tocFiles, dirFiles, tocEntries, xmlFiles, ROOT, ADDONS };
