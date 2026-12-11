#!/usr/bin/env node
'use strict';
// The evidence behind the test client's strict mode (tests/lua/wow_stub.lua, POLESTAR_STUB_STRICT): every game
// function and widget method the addons name, with where Forever's own UI says it exists. Writes
// tests/lua/wow_api_evidence.lua; a name with no evidence is left out, so strict mode reports it when addon code
// calls the stub's version.
//
//   node tools/wow-api.js [--ui DIR] [--out FILE]
//     --ui DIR   Forever's UI source, its Interface/AddOns folder (default .ref/wow-ui-source-forever/Interface/AddOns,
//                docs/ARCHITECTURE.md "Reference material")
//     --out FILE default tests/lua/wow_api_evidence.lua
//
// Evidence, strongest first:
//   doc <File>             Forever's API documentation (Blizzard_APIDocumentationGenerated) declares it
//   ui <file>:<line>       Forever's UI code defines it (a function, a C_ namespace's function, a mixin's method;
//                          a flavour folder of another game type may hold it)
//   ui-call <file>:<line>  Forever's UI code calls it (the first call found; a flavour folder of another game type
//                          may hold it, so this is the weakest)
// Names the addons use that none of these cover are the unknown APIs: the stub may provide them while the client
// does not. They are checked in game, then listed by hand in tests/lua/wow_api_hand.json: `probe ...` (seen in the
// client) or `absent ...`.

const fs = require('node:fs');
const path = require('node:path');
const { spawnSync } = require('node:child_process');
const { findLua } = require('./lib/lua');

const ROOT = path.join(__dirname, '..');
const DOCS = 'Blizzard_APIDocumentationGenerated';

// Checked in game: `probe` (the client has it) and `absent` (it does not), each with what was seen. Kept across runs.
const HAND = path.join(ROOT, 'tests', 'lua', 'wow_api_hand.json');

function args(argv) {
	const o = { ui: path.join(ROOT, '.ref', 'wow-ui-source-forever', 'Interface', 'AddOns'), out: path.join(ROOT, 'tests', 'lua', 'wow_api_evidence.lua') };
	for (let i = 0; i < argv.length; i++) {
		if (argv[i] === '--ui') o.ui = path.resolve(argv[++i]);
		else if (argv[i] === '--out') o.out = path.resolve(argv[++i]);
		else throw new Error(`unknown option ${argv[i]}`);
	}
	return o;
}

function luaFiles(dir, out = []) {
	for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
		const p = path.join(dir, e.name);
		if (e.isDirectory()) luaFiles(p, out);
		else if (e.name.endsWith('.lua')) out.push(p);
	}
	return out;
}

// The documentation's functions ("Name" or "C_X.Name") and script object methods -> Map name -> file.
function documented(ui) {
	const dir = path.join(ui, DOCS);
	const script = `
local auto; auto = setmetatable({}, { __index = function() return auto end, __call = function() return auto end })
Enum, Constants = auto, auto
local file
APIDocumentation = { AddDocumentationTable = function(_, t)
	for _, f in ipairs(t.Functions or {}) do
		if t.Type == "ScriptObject" then print("M\\t" .. f.Name .. "\\t" .. file)
		else print("F\\t" .. (t.Namespace and (t.Namespace .. ".") or "") .. f.Name .. "\\t" .. file) end
	end
end }
for line in io.lines() do
	file = line:match("([^/]+)%.lua$")
	local chunk = loadfile(line)
	if chunk then pcall(chunk) end
end`;
	const files = fs.readdirSync(dir).filter((f) => f.endsWith('.lua')).map((f) => path.join(dir, f));
	const r = spawnSync(findLua(), ['-e', script], { input: files.join('\n'), encoding: 'utf8', maxBuffer: 1 << 26 });
	if (r.status !== 0) throw new Error(`reading ${dir}: ${r.stderr}`);
	const fns = new Map();
	const methods = new Map();
	for (const line of r.stdout.split('\n')) {
		const [kind, name, file] = line.split('\t');
		if (!file) continue;
		const into = kind === 'M' ? methods : fns;
		if (!into.has(name)) into.set(name, `doc ${file}`);
	}
	return { fns, methods };
}

// Definitions and calls in the UI's own code -> { defs, calls, methodDefs, methodCalls }: Maps of name -> evidence.
function uiCode(ui) {
	const defs = new Map();
	const calls = new Map();
	const methodDefs = new Map();
	const methodCalls = new Map();
	const note = (map, name, where) => {
		if (!map.has(name)) map.set(name, where);
	};
	for (const f of luaFiles(ui)) {
		if (f.includes(`${path.sep}${DOCS}${path.sep}`)) continue;
		const rel = path.relative(ui, f).split(path.sep).join('/');
		const lines = fs.readFileSync(f, 'utf8').split('\n');
		for (let i = 0; i < lines.length; i++) {
			const line = lines[i];
			if (/^\s*--/.test(line)) continue;
			const where = `${rel}:${i + 1}`;
			let m = /^\s*function\s+([A-Za-z_]\w*)\s*\(/.exec(line) || /^\s*([A-Za-z_]\w*)\s*=\s*function\b/.exec(line);
			if (m) note(defs, m[1], `ui ${where}`);
			m = /^\s*function\s+(C_\w+)\.(\w+)\s*\(/.exec(line) || /^\s*(C_\w+)\.(\w+)\s*=\s*function\b/.exec(line);
			if (m) note(defs, `${m[1]}.${m[2]}`, `ui ${where}`);
			m = /^\s*function\s+[A-Za-z_]\w*[:.]([A-Za-z_]\w*)\s*\(/.exec(line);
			if (m) note(methodDefs, m[1], `ui ${where}`);
			for (const c of line.matchAll(/(?<![.:\w])([A-Za-z_]\w*)\s*\(/g)) note(calls, c[1], `ui-call ${where}`);
			for (const c of line.matchAll(/(?<![.:\w])(C_\w+)\.(\w+)\s*\(/g)) note(calls, `${c[1]}.${c[2]}`, `ui-call ${where}`);
			for (const c of line.matchAll(/:\s*([A-Za-z_]\w*)\s*\(/g)) note(methodCalls, c[1], `ui-call ${where}`);
		}
	}
	return { defs, calls, methodDefs, methodCalls };
}

// Every word the addons' code names (comments left out): a game function or method counts as used when its name is
// one of them, however it is reached (`C_AddOns.GetNumAddOns`, `local A = C_AddOns; A.GetNumAddOns`, `f[name]`).
function addonWords() {
	const words = new Set();
	for (const f of luaFiles(path.join(ROOT, 'addon'))) {
		const text = fs.readFileSync(f, 'utf8').replace(/--\[(=*)\[[\s\S]*?\]\1\]/g, '').replace(/--[^\n]*/g, '');
		for (const m of text.matchAll(/[A-Za-z_]\w*/g)) words.add(m[0]);
	}
	return words;
}

const quote = (s) => JSON.stringify(s);

function main(argv) {
	const o = args(argv);
	if (!fs.existsSync(path.join(o.ui, DOCS))) throw new Error(`no ${DOCS} under ${o.ui}: pass --ui <Forever's Interface/AddOns folder>`);
	const doc = documented(o.ui);
	const code = uiCode(o.ui);
	const words = addonWords();
	const hand = fs.existsSync(HAND) ? JSON.parse(fs.readFileSync(HAND, 'utf8')) : { functions: {}, methods: {} };
	const used = (name) => words.has(name.slice(name.lastIndexOf('.') + 1));
	const pick = (sources) => {
		const out = {};
		const names = new Set(sources.flatMap((m) => [...m.keys()]));
		for (const name of [...names].filter(used).sort()) out[name] = sources.map((m) => m.get(name)).find(Boolean);
		return out;
	};
	// Strict mode checks capitalised globals and C_ namespaces only (a lowercase name is Lua's or a helper's).
	const game = (m) => new Map([...m].filter(([name]) => /^[A-Z]/.test(name)));
	const fns = pick([new Map(Object.entries(hand.functions || {})), doc.fns, game(code.defs), game(code.calls)]);
	// Every documented method, used by name or not: addon code builds some names ("Set" .. state .. "Texture").
	const methods = { ...Object.fromEntries(doc.methods), ...pick([new Map(Object.entries(hand.methods || {})), doc.methods, code.methodDefs, code.methodCalls]) };
	const block = (obj) =>
		Object.entries(obj)
			.sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0))
			.map(([k, v]) => `\t[${quote(k)}] = ${quote(v)},`)
			.join('\n');
	const out = `-- Generated by tools/wow-api.js from Forever's UI source; the in-game checks in
-- tests/lua/wow_api_hand.json. The game functions and widget methods the addons name, with the evidence that Forever
-- has them (tools/wow-api.js says what each kind means). tests/lua/wow_stub.lua's strict mode reads it.
return {
functions = {
${block(fns)}
},
methods = {
${block(methods)}
},
}
`;
	fs.writeFileSync(o.out, out);
	console.log(`${path.relative(ROOT, o.out)}: ${Object.keys(fns).length} functions, ${Object.keys(methods).length} methods`);
}

try {
	main(process.argv.slice(2));
} catch (e) {
	console.error(`wow-api: ${e.message}`);
	process.exit(2);
}
