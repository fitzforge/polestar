'use strict';
// tools/ci-lane.js and the pull request workflows it serves (docs/CI.md, "Lanes"): which changes take ci.yml's
// docs, part or full lane and forge.yml's run, addon or skip lane, that the Tests and Format, lints, tests jobs
// report on every pull request and run every step in a lane, that the addon test shards run every test once, that
// the Rust suites run on every document their tests read, and that a newer push cancels a pull request's older run.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { spawnSync } = require('node:child_process');
const { lane, forgeLane, forgePushCommit, pretestedRun, draftLane, guideTextLocales, areaOf, isDocPath, globRe, DOCS_TESTS, FORGE_PATHS, RUST_PATHS } = require('../tools/ci-lane');
const { tmpdir } = require('./helpers/tmp');

const ROOT = path.join(__dirname, '..');
const WORKFLOWS = path.join(ROOT, '.github', 'workflows');
const workflow = (name) => fs.readFileSync(path.join(WORKFLOWS, name), 'utf8');
// A workflow's job by its id: the lines under it, four spaces in.
const jobOf = (text, name) => {
	const m = new RegExp(`^ {2}${name}:\\n((?: {4}.*\\n|\\s*\\n)*)`, 'm').exec(text);
	assert.ok(m, `a ${name} job`);
	return m[1];
};

test('documentation alone takes the docs lane; guides, Lua, data and fragments the part lane; anything else the full lane', () => {
	const docs = lane(['README.md', 'docs/CI.md', 'docs/preview/settings-theme.svg', '.github/ISSUE_TEMPLATE/bug.yml', '.github/pull_request_template.md']);
	assert.equal(docs.lane, 'docs', docs.reasons.join('; '));
	assert.deepEqual(docs.tests, DOCS_TESTS);
	for (const [files, areas] of [
		[['addon/Polestar/Core/Core.lua'], ['lua']],
		[['tests/lua/stub.lua'], ['lua']],
		[['guides/forever/horde/02-the-barrens.guide', 'addon/Polestar_Guides_Horde/Guides.lua', 'addon/Polestar_deDE/Texts.lua', 'guides/locales/deDE/forever/horde/40-50/04-tanaris.lua'], ['guides']],
		[['experimental/guides/x.guide', 'addon/Polestar/Experimental/Guides.lua', 'forge/seed/SEED.json'], ['guides']],
		[['data/guide-fixes.json', 'forever-db/corrections/quests.json'], ['data']],
		[['changes/some-fix.md'], ['changes']],
		[['addon/Polestar_deDE/Interface.lua', 'changes/x.md', 'docs/CI.md'], ['changes', 'lua']],
		[['guides/forever/horde/02-the-barrens.guide', 'data/guide-fixes.json', 'tests/guides-reported.test.js'], ['data', 'guides', 'tests']],
		[['addon/Polestar/Core/Core.lua', 'tests/helpers/cli.js'], null],
	]) {
		const r = lane(files);
		if (!areas) {
			assert.equal(r.lane, 'full', `${files.join(', ')}: ${r.reasons.join('; ')}`);
			continue;
		}
		assert.equal(r.lane, 'part', `${files.join(', ')}: ${r.reasons.join('; ')}`);
		assert.deepEqual(r.areas, areas, files.join(', '));
		for (const t of DOCS_TESTS) assert.ok(r.tests.includes(t), `${files.join(', ')}: runs ${t}`);
	}
	for (const files of [
		['rust/crates/forge/src/main.rs'],
		['tests/fixtures/dsl/x.guide'],
		['tools/discord-bot/README.md', 'tools/lib/public-text.json'],
		['skills/polestar-triage/SKILL.md'],
		['tests/fixtures/discord/elwynn-trainer.md'],
		['.github/workflows/ci.yml'],
		['docs/CI.md', 'tools/ci-lane.js'],
		['addon/Polestar/Core/Core.lua', 'rust/Cargo.toml'],
		[],
	]) {
		const r = lane(files);
		assert.equal(r.lane, 'full', `${files.join(', ') || '(none)'}: ${r.reasons.join('; ')}`);
		assert.deepEqual(r.tests, []);
	}
});

test('the Discord bot alone takes the bot lane: its own tests and the every-file checks, the forge lane skips', () => {
	const files = ['tools/discord-bot/index.js', 'tests/discord-chat.test.js', 'tests/helpers/discord-fakes.js', 'changes/discord-bot-x.md', '.github/workflows/discord-issue-sync.yml'];
	const r = lane(files);
	assert.equal(r.lane, 'bot', r.reasons.join('; '));
	for (const t of [...DOCS_TESTS, 'tests/discord-bot.test.js', 'tests/discord-suggest.test.js']) assert.ok(r.tests.includes(t), t);
	assert.ok(r.tests.every((t) => DOCS_TESTS.includes(t) || /^tests\/discord-[\w-]+\.test\.js$/.test(t)), r.tests.join(' '));
	assert.equal(forgeLane(files).forge, 'skip');
	// One path outside the bot's files, or a bot path beside a shared one, leaves the lane.
	assert.notEqual(lane([...files, 'addon/Polestar/Core/Core.lua']).lane, 'bot');
	assert.equal(lane(['tools/discord-bot/index.js', 'tests/helpers/cli.js']).lane, 'full');
	assert.equal(lane(['changes/some-fix.md']).lane, 'part');
});

test("the part lane runs the Node tests its changes can break: a guide's the guide suites, the addon's those loading it", () => {
	const guide = lane(['guides/forever/horde/40-50/04-tanaris.guide']);
	for (const t of ['tests/guides-reported.test.js', 'tests/guides-patterns.test.js']) assert.ok(guide.tests.includes(t), `a guide runs ${t}: ${guide.tests.join(' ')}`);
	const lua = lane(['addon/Polestar/Core/Core.lua']);
	assert.ok(lua.tests.length > DOCS_TESTS.length, lua.tests.join(' '));
	// A test the pull request deletes is not run.
	const reads = (test) => () => ({ selected: new Map([[path.join(ROOT, test), ['reads data/x.json']]]) });
	assert.ok(lane(['data/x.json'], { select: reads('tests/other.test.js'), exists: () => true }).tests.includes('tests/other.test.js'));
	assert.ok(!lane(['data/x.json'], { select: reads('tests/other.test.js'), exists: () => false }).tests.includes('tests/other.test.js'));
});

// forge-addontest's own tests (crates/forge-addontest/tests/): forge does not build them (the forge cache key leaves
// them out), so a change to them alone takes the part lane and runs the Node tests that read them. Any other Rust beside
// them (the crate's source or manifest, another crate, the lock file, the compiler's fixtures) is the full lane.
test("the addon's Rust tests alone take the part lane with the Node tests that read them; any other Rust beside them the full lane", () => {
	for (const [files, areas] of [
		[['rust/crates/forge-addontest/tests/addontest/qol.rs'], ['addontest']],
		[['rust/crates/forge-addontest/tests/addontest/main.rs', 'rust/crates/forge-addontest/tests/scenes/fights.rs'], ['addontest']],
		[['rust/crates/forge-addontest/tests/addontest/qol.rs', 'addon/Polestar/QoL/Buttons.lua', 'changes/x.md'], ['addontest', 'changes', 'lua']],
	]) {
		const r = lane(files);
		assert.equal(r.lane, 'part', `${files.join(', ')}: ${r.reasons.join('; ')}`);
		assert.deepEqual(r.areas, areas, files.join(', '));
	}
	const own = lane(['rust/crates/forge-addontest/tests/addontest/qol.rs']);
	for (const t of [...DOCS_TESTS, 'tests/profile-budget.test.js']) assert.ok(own.tests.includes(t), `runs ${t}: ${own.tests.join(' ')}`);
	for (const files of [
		['rust/crates/forge-addontest/tests/addontest/qol.rs', 'rust/crates/forge-addontest/src/run.rs'],
		['rust/crates/forge-addontest/tests/addontest/qol.rs', 'rust/crates/forge-addontest/Cargo.toml'],
		['rust/crates/forge-addontest/tests/addontest/qol.rs', 'rust/Cargo.lock'],
		['rust/crates/forge-addontest/tests/addontest/qol.rs', 'rust/crates/forge/src/main.rs'],
		['rust/crates/forge-addontest/tests/addontest/qol.rs', 'tests/fixtures/dsl/x.guide'],
		['rust/crates/forge-addontest/tests/addontest/qol.rs', 'tests/helpers/cli.js'],
		['rust/crates/forge-addontest/testsuite.rs'],
		['rust/crates/forge/tests/i18n_cli.rs'],
	]) {
		const r = lane(files);
		assert.equal(r.lane, 'full', `${files.join(', ')}: ${r.reasons.join('; ')}`);
	}
});

test('a document the full lane reads leaves the docs lane: a Node test reads it, or ci.yml checks it', () => {
	const cheatsheet = lane(['docs/GUIDE_CHEATSHEET.md']);
	assert.equal(cheatsheet.lane, 'part');
	assert.ok(cheatsheet.tests.includes('tests/docs-cheatsheet.test.js'), cheatsheet.tests.join(' '));
	assert.equal(lane(['CHANGELOG.md']).lane, 'part', 'the changelog check reads it');
	// Tests outside the docs lane's own reading a document send it to the part lane; the docs lane's own do not.
	const reads = (test) => () => ({ selected: new Map([[path.join(ROOT, test), ['reads docs/X.md']]]) });
	assert.equal(lane(['docs/X.md'], { select: reads('tests/other.test.js'), exists: () => true }).lane, 'part');
	assert.equal(lane(['docs/X.md'], { select: reads(DOCS_TESTS[0]) }).lane, 'docs');
	assert.equal(areaOf('docs/CI.md'), null);
});

test('the docs lane runs test files that exist', () => {
	for (const t of DOCS_TESTS) assert.ok(fs.existsSync(path.join(ROOT, t)), t);
});

// The steps of a workflow's job: [{ name, if, id }], read by indentation (two spaces a level).
function jobSteps(text, job) {
	const lines = text.split('\n');
	const start = lines.findIndex((l) => l === `  ${job}:`);
	assert.ok(start >= 0, `a ${job} job`);
	const steps = [];
	let inSteps = false;
	for (const l of lines.slice(start + 1)) {
		if (/^ {0,2}\S/.test(l)) break;
		if (/^ {4}steps:\s*$/.test(l)) inSteps = true;
		else if (/^ {4}\S/.test(l)) inSteps = false;
		else if (inSteps && /^ {6}- /.test(l)) steps.push({ name: (/(?:name|uses): (.*)$/.exec(l) || [])[1], if: null, id: null });
		if (inSteps && steps.length) {
			const at = /^ {6}(?:- | {2})(if|id): (.*)$/.exec(l);
			if (at) steps[steps.length - 1][at[1]] = at[2].trim();
		}
	}
	return steps;
}

test("ci.yml's Tests job: the lane step decides, and every step after it runs in a lane", () => {
	const text = workflow('ci.yml');
	assert.match(text, /^ {4}name: Tests$/m, 'the required check keeps its name');
	assert.doesNotMatch(text, /^ {2}pull_request:\n {4}paths/m, 'Tests starts on every pull request');
	const steps = jobSteps(text, 'test');
	const at = steps.findIndex((s) => s.id === 'lane');
	assert.ok(at > 0, `a step with id lane: ${JSON.stringify(steps)}`);
	assert.equal(steps.slice(0, at).filter((s) => s.if).length, 0, 'the steps before the lane run in every lane');
	const after = steps.slice(at + 1);
	for (const want of ["steps.lane.outputs.lane == 'docs'", "steps.lane.outputs.lane == 'bot'", "steps.lane.outputs.lane == 'part'", "steps.lane.outputs.lane == 'full'"]) {
		assert.ok(after.some((s) => s.if === want), `a step for ${want}`);
	}
	for (const s of after) assert.match(s.if || '', /^steps\.lane\.outputs\.lane [!=]= '(docs|bot|part|full)'/, `${s.name}: runs by the lane (if: ${s.if})`);
	assert.match(text, /node "\$base\/tools\/ci-lane\.js" --github/, "the lane comes from the base's copy of the script");
});

// The documents a Rust test or script reads: a path joined onto the repository's root or read by name in a
// test file, and the docs/ paths a script names. Globs as written.
function rustReadDocs() {
	const files = spawnSync('git', ['ls-files', '-z', '--', 'rust/*/tests/*.rs', 'rust/scripts/*.sh'], { cwd: ROOT, encoding: 'utf8' }).stdout.split('\0').filter(Boolean);
	const found = new Map();
	const add = (p, where) => isDocPath(p) && found.set(p, [...(found.get(p) || []), where]);
	for (const f of files) {
		fs.readFileSync(path.join(ROOT, f), 'utf8').split('\n').forEach((l, i) => {
			// A comment, or a test writing its own copy into a temporary root.
			if (/^\s*(\/\/|#)/.test(l) || /\bwrite\(/.test(l)) return;
			const where = `${f}:${i + 1}`;
			if (f.endsWith('.sh')) for (const m of l.matchAll(/(?:^|\s)(docs\/[\w.*/-]+|[A-Z][A-Z_-]*\.md)\b/g)) add(m[1], where);
			else for (const m of l.matchAll(/\b(?:root|repo)\w*(?:\(\))?\.join\(\s*"([^"]+)"\s*\)|\bread(?:_to_string)?\(\s*"([^"]+)"\s*\)/g)) add(m[1] || m[2], where);
		});
	}
	return found;
}

test("forge.yml's suites run on every document a Rust test reads, and its pushes start on the same paths", () => {
	const text = workflow('forge.yml');
	const lists = [...text.matchAll(/^ {4}paths: \[(.*)\]$/gm)].map((m) => JSON.parse(`[${m[1]}]`));
	assert.equal(lists.length, 1, 'push paths only: every pull request runs forge.yml');
	assert.deepEqual(lists[0], FORGE_PATHS, "push starts on tools/ci-lane.js's FORGE_PATHS");
	for (const g of RUST_PATHS) assert.ok(FORGE_PATHS.includes(g), `${g}: in FORGE_PATHS too`);
	const read = rustReadDocs();
	assert.ok(read.has('docs/API.md') && read.has('docs/forge/*.md'), `the reader finds the known reads: ${[...read.keys()]}`);
	const missing = [...read].filter(([p]) => !RUST_PATHS.some((g) => globRe(g).test(p) || globRe(g).test(p.replace(/\*/g, 'x')))).map(([p, w]) => `${p} (${w.join(', ')})`);
	assert.deepEqual(missing, [], "add these to RUST_DOCS in tools/ci-lane.js");
});

test('the guide texts check: a guide change checks every language, a language\'s texts that language, anything else none', () => {
	assert.equal(guideTextLocales(['guides/forever/horde/40-50/04-tanaris.guide', 'guides/locales/deDE/forever/horde/40-50/04-tanaris.lua']), 'all');
	assert.equal(guideTextLocales(['experimental/guides/x.guide']), 'all');
	assert.deepEqual(guideTextLocales(['guides/locales/frFR/forever/a.lua', 'addon/Polestar_deDE/Texts.lua', 'guides/locales/frFR/forever/b.lua']), ['deDE', 'frFR']);
	assert.deepEqual(guideTextLocales(['addon/Polestar_deDE/Interface.lua', 'docs/CI.md', 'data/guide-fixes.json']), []);
});

test("forge.yml's lane: Rust runs everything, the rest of its paths the Lua tests, anything else skips, no list runs", () => {
	for (const files of [['rust/crates/forge/src/main.rs'], ['tests/fixtures/dsl/x.guide'], ['docs/forge/routes.md'], ['README.md'], ['.github/workflows/forge.yml'], ['docs/CI.md', 'rust/Cargo.toml'], ['addon/Polestar/Core/Core.lua', 'rust/Cargo.toml'], []]) {
		assert.equal(forgeLane(files).forge, 'run', files.join(', ') || '(none)');
	}
	for (const files of [['addon/Polestar/Core/Core.lua'], ['guides/forever/horde/02-the-barrens.guide'], ['forever-db/corrections/quests.json'], ['data/route-fixes.json'], ['tests/lua/stub.lua'], ['addon/Polestar_Guides/Guides.lua', 'changes/x.md']]) {
		assert.equal(forgeLane(files).forge, 'addon', files.join(', '));
	}
	for (const files of [['docs/CI.md'], ['CONTRIBUTING.md'], ['tools/ci-lane.js', 'tests/ci-lane.test.js'], ['changes/x.md'], ['.github/workflows/ci.yml'], ['skills/polestar-guide-fix/SKILL.md'], ['docs/forgery.md'], ['addons/x.lua']]) {
		const r = forgeLane(files);
		assert.equal(r.forge, 'skip', `${files.join(', ')}: ${r.reasons.join('; ')}`);
	}
});

// The tests lane: a change whose Rust is only addontest's own tests (crates/forge-addontest/tests/) needs those tests'
// format and Clippy and the addon's Lua tests, not the Rust suites, MSRV and wasm32. Any other Rust path beside them
// (the crate's source or manifest, another crate, the lock file, a document the Rust tests read) is the full lane.
test("forge.yml's tests lane: only addontest's own tests among the Rust, anything else Rust beside them runs everything", () => {
	for (const files of [
		['rust/crates/forge-addontest/tests/addontest/qol.rs'],
		['rust/crates/forge-addontest/tests/addontest/main.rs', 'rust/crates/forge-addontest/tests/addontest/new-test.rs', 'addon/Polestar/QoL/Buttons.lua', 'changes/x.md'],
		['rust/crates/forge-addontest/tests/scenes/fights.rs', 'guides/forever/horde/02-the-barrens.guide', 'tests/lua/stub.lua'],
	]) {
		const r = forgeLane(files);
		assert.equal(r.forge, 'tests', `${files.join(', ')}: ${r.reasons.join('; ')}`);
	}
	for (const files of [
		['rust/crates/forge-addontest/tests/addontest/qol.rs', 'rust/crates/forge-addontest/src/run.rs'],
		['rust/crates/forge-addontest/tests/addontest/qol.rs', 'rust/crates/forge-addontest/Cargo.toml'],
		['rust/crates/forge-addontest/tests/addontest/qol.rs', 'rust/Cargo.lock'],
		['rust/crates/forge-addontest/tests/addontest/qol.rs', 'rust/crates/forge-guide/src/emit.rs'],
		['rust/crates/forge-addontest/tests/addontest/qol.rs', 'docs/forge/routes.md'],
		['rust/crates/forge-addontest/tests/addontest/qol.rs', '.github/workflows/forge.yml'],
		['rust/crates/forge-addontest/testsuite.rs'],
		['rust/crates/forge/tests/i18n_cli.rs'],
	]) {
		const r = forgeLane(files);
		assert.equal(r.forge, 'run', `${files.join(', ')}: ${r.reasons.join('; ')}`);
	}
	const text = workflow('forge.yml');
	const bin = /^ {2}addontest-bin:\n((?: {4}.*\n|\s*\n)*)/m.exec(text)[1];
	assert.match(bin, /^ {6}- name: Format and Clippy \(the addon tests\)\n {8}if: needs\.lane\.outputs\.forge == 'tests'\n {8}run: \|\n {10}cargo fmt -p forge-addontest --check\n {10}cargo clippy -p forge-addontest --all-targets --profile quick --locked -- -D warnings\n/m, 'the tests lane lints the addon tests');
	const check = /^ {2}check:\n((?: {4}.*\n|\s*\n)*)/m.exec(text)[1];
	assert.match(check, /^ {12}tests\)\n {14}need "Addon tests build[^"]*" "\$BIN"\n {14}need "Addon tests" "\$ADDON"\n/m, 'the check waits for the addon tests build (with the lint) and the addon tests');
	for (const name of ['rust', 'msrv', 'wasm']) assert.match(new RegExp(`^ {2}${name}:\\n((?: {4}.*\\n|\\s*\\n)*)`, 'm').exec(text)[1], /^ {4}if: needs\.lane\.outputs\.forge == 'run'$/m, `${name}: the run lane only`);
});

test("forge.yml's Format, lints, tests: reports on every pull request, the base's lane decides, each job runs in its lane", () => {
	const text = workflow('forge.yml');
	assert.match(text, /^ {2}pull_request:\s*$/m, 'every pull request starts forge.yml');
	assert.match(text, /^ {4}name: Format, lints, tests$/m, 'the required check keeps its name');
	assert.match(text, /node "\$base\/tools\/ci-lane\.js" --forge --github/, "the lane comes from the base's copy of the script");
	const job = (name) => jobOf(text, name);
	const check = job('check');
	assert.match(check, /^ {4}needs: \[lane, rust, addontest-bin, addontest\]$/m, 'the check waits for every job a lane runs');
	assert.match(check, /^ {4}if: \$\{\{ !cancelled\(\) \}\}$/m, 'the check runs whatever the other jobs did, so it always reports');
	assert.match(check, /needs\.lane\.result/, 'the check fails when the lane job did not finish');
	for (const name of ['rust', 'addontest']) assert.match(check, new RegExp(`needs\\.${name}\\.result`), `the check reads ${name}'s result`);
	assert.equal(jobSteps(text, 'check').length, 3, "the check: a draft's checkout and format, then the lane's verdict");
	for (const name of ['rust', 'msrv', 'wasm']) assert.match(job(name), /^ {4}if: needs\.lane\.outputs\.forge == 'run'$/m, `${name} runs in the run lane only`);
	assert.match(job('addontest-bin'), /^ {4}if: needs\.lane\.outputs\.forge == 'run' \|\| needs\.lane\.outputs\.forge == 'addon' \|\| needs\.lane\.outputs\.forge == 'tests' \|\| needs\.lane\.outputs\.forge == 'pretested'$/m);
	assert.match(job('addontest'), /^ {4}needs: \[lane, addontest-bin\]$/m);
	assert.match(job('addontest'), /^ {4}if: needs\.lane\.outputs\.forge != 'pretested'$/m, 'the pretested lane runs no addon test shard');
	assert.match(job('rust'), /--exclude forge-addontest/, 'the Rust suites leave the Lua tests to the addontest jobs');
});

// The addon's Lua tests: as few jobs as cover them (each job waits in the queue and checks out on its own), so the
// crate's unit tests and the scenes share the first shard with its part of addontest's tests. The Test step's
// script, run on stand-in binaries: every addontest test in exactly one shard, the unit tests and scenes once, and
// a failing unit test still lets the shard's addontest tests run (and fails the shard).
test("forge.yml's addon test shards: three jobs, every test in exactly one, the unit tests and scenes in the first", () => {
	const job = jobOf(workflow('forge.yml'), 'addontest');
	const shards = JSON.parse(/^ {8}shard: (\[.*\])$/m.exec(job)[1]);
	assert.deepEqual(shards, [1, 2, 3], 'three addon test jobs');
	assert.match(job, new RegExp(`^ {4}name: Addon tests \\$\\{\\{ matrix\\.shard \\}\\}/${shards.length}$`, 'm'));
	const script = /^ {8}run: \|\n((?: {10}.*\n)+)/m.exec(job)[1].replace(/^ {10}/gm, '');
	const tmp = tmpdir('addontest-shards-');
	const bin = path.join(tmp, 'target', 'addontest-bin');
	const crate = path.join(tmp, 'crates', 'forge-addontest');
	fs.mkdirSync(bin, { recursive: true });
	fs.mkdirSync(crate, { recursive: true });
	const log = path.join(tmp, 'ran.txt');
	const names = Array.from({ length: 50 }, (_, i) => `mod${i % 7}::test_${i}`);
	fs.writeFileSync(path.join(bin, 'addontest'), `#!/usr/bin/env bash\nif [ "$1" = --list ]; then printf '%s: test\\n' ${names.join(' ')}; echo; echo '50 tests, 0 benchmarks'; exit 0; fi\nshift; for n in "$@"; do echo "addontest $n" >> "${log}"; done\n`);
	for (const unit of ['forge_addontest', 'scenes']) fs.writeFileSync(path.join(bin, unit), `#!/usr/bin/env bash\necho ${unit} >> "${log}"\nexit "\${FAIL_UNIT:-0}"\n`);
	const run = (shard, env = {}) => spawnSync('bash', ['-e', '-o', 'pipefail', '-c', script], { cwd: crate, env: { ...process.env, SHARD: String(shard), ...env }, encoding: 'utf8' });
	for (const k of shards) {
		const r = run(k);
		assert.equal(r.status, 0, r.stdout + r.stderr);
	}
	const ran = fs.readFileSync(log, 'utf8').trim().split('\n');
	assert.deepEqual(ran.filter((l) => l.startsWith('addontest ')).map((l) => l.slice(10)).sort(), [...names].sort(), 'every addontest test once');
	assert.deepEqual(ran.filter((l) => !l.startsWith('addontest ')).sort(), ['forge_addontest', 'scenes'], 'the unit tests and the scenes once');
	fs.rmSync(log);
	const r = run(1, { FAIL_UNIT: '1' });
	assert.equal(r.status, 1, 'a failing unit test fails the shard');
	assert.ok(fs.readFileSync(log, 'utf8').includes('addontest mod'), "and the shard's addontest tests still run");
});

test("forge.yml builds no tool from source: wasm-pack is the release's prebuilt binary at a pinned version", () => {
	const text = workflow('forge.yml');
	assert.doesNotMatch(text, /cargo install/);
	const wasm = jobOf(text, 'wasm');
	assert.match(wasm, /^ {6}- uses: taiki-e\/install-action@[0-9a-f]{40} # v[\d.]+\n {8}with:\n {10}tool: wasm-pack@\d+\.\d+\.\d+$/m);
	assert.match(wasm, /run: wasm-pack build /);
});

test('every pull request workflow cancels its run for the same pull request when a newer push comes', () => {
	// pr-links edits issue comments: its runs queue one at a time, none cancelled (a cancelled run would skip an
	// update).
	const QUEUED = ['pr-links.yml'];
	const seen = [];
	for (const f of fs.readdirSync(WORKFLOWS).filter((n) => /\.ya?ml$/.test(n))) {
		const text = workflow(f);
		if (!/^ {2}pull_request(_target)?:/m.test(text) || QUEUED.includes(f)) continue;
		seen.push(f);
		const group = /^concurrency:\n {2}group: (.*)\n {2}cancel-in-progress: (.*)$/m.exec(text);
		assert.ok(group, `${f}: a workflow-level concurrency group with cancel-in-progress`);
		assert.match(group[1], /github\.ref|pull_request\.number/, `${f}: one group per pull request`);
		assert.ok(["true", "${{ github.event_name == 'pull_request' }}", "${{ github.event_name == 'pull_request' || github.ref == 'refs/heads/next' }}"].includes(group[2]), `${f}: cancel-in-progress for pull requests (${group[2]})`);
	}
	assert.ok(seen.includes('ci.yml') && seen.includes('forge.yml') && seen.includes('pr-base.yml'), seen.join(', '));
});

// The runs the merge train waits on (CI's Tests, Forge's jobs) for next's newest commit: a newer push to next cancels
// the older run, so the last commit of a batch starts at once instead of after its first merge's whole run. Pushes to
// main still run to the end.
test("a newer push to next cancels CI's and Forge's older run; main's run to the end", () => {
	for (const f of ['ci.yml', 'forge.yml']) {
		const [, group, cancel] = /^concurrency:\n {2}group: (.*)\n {2}cancel-in-progress: (.*)$/m.exec(workflow(f));
		assert.match(group, /\$\{\{ github\.ref \}\}/, `${f}: one group per branch`);
		const expr = /^\$\{\{ (.*) \}\}$/.exec(cancel)[1];
		const cancels = (event_name, ref) => expr.split(' || ').some((term) => (term === "github.event_name == 'pull_request'" && event_name === 'pull_request') || (term === "github.ref == 'refs/heads/next'" && ref === 'refs/heads/next'));
		assert.ok(expr.split(' || ').every((term) => ["github.event_name == 'pull_request'", "github.ref == 'refs/heads/next'"].includes(term)), `${f}: ${expr}`);
		assert.equal(cancels('push', 'refs/heads/next'), true, `${f}: next`);
		assert.equal(cancels('pull_request', 'refs/pull/1/merge'), true, `${f}: a pull request`);
		assert.equal(cancels('push', 'refs/heads/main'), false, `${f}: main`);
		assert.equal(cancels('push', 'refs/tags/forge-v1.0.0'), false, `${f}: a tag`);
	}
});

// The checks next requires (docs/RELEASING.md, "Branch rules"), by the workflow that reports each for a merge group.
const REQUIRED = { Tests: 'ci.yml', 'Format, lints, tests': 'forge.yml', 'Base branch': 'merge-queue.yml' };

test('every check next requires reports for a merge group, from a workflow that starts on one', () => {
	for (const [check, f] of Object.entries(REQUIRED)) {
		const text = workflow(f);
		assert.match(text, /^ {2}merge_group:\s*$/m, `${f} starts on merge_group`);
		assert.ok(text.includes(`    name: ${check}\n`), `${f} has a job named ${check}`);
	}
	for (const f of ['ci.yml', 'forge.yml']) {
		const text = workflow(f);
		assert.match(text, /merge_group\) git fetch --no-tags --quiet --depth=1 origin "\$GROUP_BASE" && from=\$GROUP_BASE ;;/, `${f}: a merge group's lane is what the group changes on top of its base`);
		assert.match(text, /GROUP_BASE: \$\{\{ github\.event\.merge_group\.base_sha \}\}/, f);
	}
	// pr-base.yml runs on pull_request_target, held to it by the repository's Actions event policy; the merge
	// queue's Base branch comes from merge-queue.yml, which runs nothing else and checks out nothing.
	assert.doesNotMatch(workflow('pr-base.yml'), /^ {2}merge_group:/m);
	const mq = workflow('merge-queue.yml');
	assert.match(mq, /^on:\n {2}merge_group:\n\n/m, 'merge-queue.yml starts on merge groups only');
	assert.doesNotMatch(mq, /actions\/checkout|uses:/, 'merge-queue.yml runs no code from the repository');
	assert.match(workflow('forge.yml'), /^ {4}if: github\.event_name == 'push' && \(github\.ref == 'refs\/heads\/main' \|\| startsWith\(github\.ref, 'refs\/tags\/'\)\)$/m, 'the release builds run on pushes to main and tags only: not for merge groups, nor on next, where each merge waited hours for a macOS runner, nor on a batch pre-test');
});

// A guide edited without `forge i18n guides sync` leaves stale translations; on the public data a text can read
// differently on both sides, so Tests cannot tell, and only the post-merge gates' release data did (#5065). Release
// data (the self-hosted runner) now starts on a guide or texts change too and, when no data changed, runs the guide
// texts check alone, failing on any error: its plan step, run here on a change list.
test('Release data starts on guide and texts changes and runs only the guide texts check when no data changed', () => {
	const text = workflow('ci-release-data.yml');
	const paths = /^ {2}pull_request:\n(?: {4}.*\n)*? {4}paths:\n((?: {6}- .*\n)+)/m.exec(text)[1].split('\n').filter(Boolean).map((l) => JSON.parse(l.replace(/^ {6}- /, '')));
	for (const p of ['data/**', 'forever-db/**', 'guides/**', 'experimental/**', 'addon/Polestar_*/Texts.lua']) assert.ok(paths.includes(p), `${p}: ${paths}`);
	const plan = /^ {6}- name: What to run\n(?: {8}.*\n)*? {8}run: \|\n((?: {10}.*\n)+)/m.exec(text)[1].replace(/^ {10}/gm, '');
	const tmp = tmpdir('release-data-plan-');
	const run = (changed, env) => {
		const out = path.join(tmp, 'out.txt');
		fs.writeFileSync(out, '');
		fs.writeFileSync(path.join(tmp, 'changed.txt'), changed.join('\n') + '\n');
		const r = spawnSync('bash', ['-e', '-c', plan], { cwd: ROOT, env: { ...process.env, RUNNER_TEMP: tmp, GITHUB_OUTPUT: out, GITHUB_STEP_SUMMARY: path.join(tmp, 'summary.md'), ...env }, encoding: 'utf8' });
		assert.equal(r.status, 0, r.stdout + r.stderr);
		return Object.fromEntries(fs.readFileSync(out, 'utf8').trim().split('\n').map((l) => l.split(/=(.*)/s).slice(0, 2)));
	};
	const guide = run(['guides/forever/class/rogue/poisons-alliance.guide', 'changes/x.md'], { EVENT: 'pull_request', LANE: 'part', TESTS: 'tests/guides-reported.test.js', LOCALES: 'all' });
	assert.deepEqual(guide, { data: 'no', files: '', run: 'yes' }, 'a guide alone: the texts check, no tests');
	assert.deepEqual(run(['guides/locales/deDE/forever/horde/02-the-barrens.lua'], { EVENT: 'pull_request', LANE: 'part', TESTS: '', LOCALES: 'deDE' }), { data: 'no', files: '', run: 'yes' });
	const data = run(['forever-db/corrections/quests.json', 'guides/forever/horde/02-the-barrens.guide'], { EVENT: 'pull_request', LANE: 'part', TESTS: 'tests/guides-reported.test.js', LOCALES: 'all' });
	assert.equal(data.data, 'yes');
	assert.equal(data.run, 'yes');
	assert.equal(run(['guides/x.guide'], { EVENT: 'push', LANE: 'full', TESTS: '', LOCALES: 'all' }).data, 'yes', 'a push runs everything');
	assert.match(text, /- name: Guide texts\n(?: {8}.*\n)*? {8}run: tools\/ci-guide-texts\.sh "" "\$LOCALES"\n/, 'the texts check fails on any error, as the post-merge gates');
	assert.match(text, /- name: Route integrity\n {8}id: route\n {8}if: .*steps\.plan\.outputs\.data == 'yes'/, 'the route gate runs for data changes, as before');
});

// The forge and addon test binary caches are keyed by git's ids of the rust/ tree and the client stub's
// simulate.lua, read from the checked-out commit: instant, where hashFiles('rust/**') read every file and timed
// out at 120 s on a busy self-hosted runner. Every workflow computes them alike, so one run's cache serves the others.
// forge's key leaves out forge-addontest's own tests, which forge does not build: a pull request that changes only
// them takes next's forge (the part lane, above); the addon test binaries embed them, so theirs is the whole tree.
const FORGE_RUST = "rust=$(git ls-tree -r --full-tree HEAD rust | grep -vF rust/crates/forge-addontest/tests/ | git hash-object --stdin)";
test('the forge and addon test binary cache keys are git object ids of rust/ and the stub, alike in every workflow', () => {
	const want = (prefix, rust) => `run: |\n${' '.repeat(10)}${rust}\n${' '.repeat(10)}stub=$(git rev-parse HEAD:tests/lua/simulate.lua)\n${' '.repeat(10)}echo "key=${prefix}-$rust-$stub" >> "$GITHUB_OUTPUT"\n`;
	const seen = [];
	for (const f of fs.readdirSync(WORKFLOWS).filter((n) => /\.ya?ml$/.test(n))) {
		const text = workflow(f);
		assert.doesNotMatch(text, /hashFiles\('rust\/\*\*'/, `${f}: no hashFiles walk over rust/`);
		for (const m of text.matchAll(/key=(forge-quick|addontest-bin)-(\$\{\{ runner\.os \}\}|Linux)-/g)) {
			const rust = m[1] === 'forge-quick' ? FORGE_RUST : 'rust=$(git rev-parse HEAD:rust)';
			assert.ok(text.includes(want(`${m[1]}-${m[2]}`, rust)), `${f}: the ${m[1]} key from git's ids`);
			seen.push(`${f} ${m[1]}`);
		}
	}
	for (const f of ['ci.yml forge-quick', 'ci-data.yml forge-quick', 'ci-release-data.yml forge-quick', 'next-gates.yml forge-quick', 'route-health.yml forge-quick', 'forge.yml addontest-bin', 'next-gates.yml addontest-bin']) assert.ok(seen.includes(f), `${f}: ${seen}`);
	assert.equal(areaOf('rust/crates/forge-addontest/tests/addontest/x.rs'), 'addontest', 'the folder the key leaves out is the part lane\'s');
});

// The forge key changes with any file of rust/ but forge-addontest's own tests, and with nothing under those.
test("forge's cache key: every rust/ file but forge-addontest's own tests, from any folder", () => {
	const dir = tmpdir('ci-lane-key-');
	const git = (...args) => {
		const r = spawnSync('git', ['-c', 'user.name=t', '-c', 'user.email=t@t', '-c', 'commit.gpgsign=false', ...args], { cwd: dir, encoding: 'utf8' });
		assert.equal(r.status, 0, r.stderr);
		return r.stdout;
	};
	const put = (rel, text) => {
		fs.mkdirSync(path.dirname(path.join(dir, rel)), { recursive: true });
		fs.writeFileSync(path.join(dir, rel), text);
		git('add', '-A');
		git('commit', '-qm', rel);
	};
	const key = (cwd = dir) => {
		const r = spawnSync('bash', ['-eo', 'pipefail', '-c', `${FORGE_RUST}; echo "$rust"`], { cwd, encoding: 'utf8' });
		assert.equal(r.status, 0, r.stderr);
		return r.stdout.trim();
	};
	git('init', '-q');
	put('rust/crates/forge/src/main.rs', 'a');
	put('rust/crates/forge-addontest/src/lib.rs', 'a');
	put('rust/crates/forge-addontest/tests/addontest/qol.rs', 'a');
	const base = key();
	assert.match(base, /^[0-9a-f]{40}$/);
	assert.equal(key(path.join(dir, 'rust')), base, 'the same from rust/, the working directory of the build steps');
	put('rust/crates/forge-addontest/tests/addontest/qol.rs', 'b');
	put('rust/crates/forge-addontest/tests/scenes/new.rs', 'a');
	assert.equal(key(), base, 'the addon tests do not change it');
	for (const rel of ['rust/crates/forge-addontest/src/lib.rs', 'rust/crates/forge-addontest/Cargo.toml', 'rust/Cargo.lock', 'rust/crates/forge/src/main.rs', 'rust/crates/forge-addontest/testsuite.rs']) {
		const before = key();
		put(rel, `changed ${rel}`);
		assert.notEqual(key(), before, `${rel} changes it`);
	}
});

// The commit whose push to next last started forge.yml, as a check of next's runs looks it up. A pull request that
// merged next in before it was merged makes a merge commit whose tree equals the pull request's head: that merge is
// next's commit (its push ran forge.yml), not the pull request's own commit, which no push ran on.
test("the commit whose push last started forge.yml: next's merge, even one whose tree equals its pull request's head", () => {
	const dir = tmpdir('ci-lane-push-');
	const git = (...args) => {
		const r = spawnSync('git', ['-c', 'user.name=t', '-c', 'user.email=t@t', '-c', 'commit.gpgsign=false', '-c', 'init.defaultBranch=next', ...args], { cwd: dir, encoding: 'utf8' });
		assert.equal(r.status, 0, r.stderr);
		return r.stdout.trim();
	};
	const commit = (rel, text) => {
		fs.mkdirSync(path.dirname(path.join(dir, rel)), { recursive: true });
		fs.writeFileSync(path.join(dir, rel), text);
		git('add', '-A');
		git('commit', '-qm', rel);
		return git('rev-parse', 'HEAD');
	};
	git('init', '-q');
	commit('rust/a.rs', 'a');
	git('checkout', '-qb', 'pr');
	const own = commit('rust/b.rs', 'b');
	git('checkout', '-q', 'next');
	commit('docs/CI.md', 'not a forge path');
	// The pull request merges next in, then next merges the pull request: the merge's tree is the pull request's head.
	git('checkout', '-q', 'pr');
	git('merge', '-q', '--no-edit', 'next');
	git('checkout', '-q', 'next');
	git('merge', '-q', '--no-ff', '--no-edit', 'pr');
	const merge = git('rev-parse', 'HEAD');
	assert.equal(git('rev-parse', 'HEAD^{tree}'), git('rev-parse', 'pr^{tree}'), 'the merge is the pull request\'s tree');
	assert.equal(git('log', '-1', '--format=%H', 'next', '--', ...FORGE_PATHS), own, 'without --first-parent git names the pull request\'s own commit');
	assert.equal(forgePushCommit('next', path.join(dir, '.git')), merge);
	// A later commit outside forge.yml's paths leaves it on the merge; one in them moves it.
	commit('docs/CI.md', 'still not a forge path');
	assert.equal(forgePushCommit('next', path.join(dir, '.git')), merge);
	const later = commit('addon/Polestar/x.lua', 'x');
	assert.equal(forgePushCommit('next', path.join(dir, '.git')), later);
	const r = spawnSync(process.execPath, [path.join(ROOT, 'tools', 'ci-lane.js'), '--forge-commit', 'next', '--git-dir', path.join(dir, '.git')], { encoding: 'utf8' });
	assert.equal(r.stdout.trim(), later, r.stderr);
});

// A push to next whose tree a train/ pre-test's forge.yml run passed skips the jobs on the maintainers' runner. Only
// that exact tree, a train/ push run of forge.yml, completed with success, counts: anything looser would let a tree no
// run passed go green unrun.
test('the pretested lane: a train/ push run of forge.yml that passed on exactly this tree, nothing else', () => {
	const tree = 'a'.repeat(40), other = 'b'.repeat(40);
	const run = (over) => ({ id: 1, event: 'push', status: 'completed', conclusion: 'success', path: '.github/workflows/forge.yml', head_branch: 'train/5e65736de7-023829', head_commit: { tree_id: tree }, created_at: '2026-12-08T02:03:58Z', html_url: 'https://x/1', ...over });
	assert.equal(pretestedRun([run()], tree).id, 1);
	for (const [why, r] of [
		['another tree', run({ head_commit: { tree_id: other } })],
		['a red run', run({ conclusion: 'failure' })],
		['a cancelled run', run({ conclusion: 'cancelled' })],
		['a run still going', run({ status: 'in_progress', conclusion: null })],
		["next's own run", run({ head_branch: 'next' })],
		["a pull request's run", run({ event: 'pull_request', head_branch: 'train-ish' })],
		['another workflow', run({ path: '.github/workflows/ci.yml' })],
	]) assert.equal(pretestedRun([r], tree), null, why);
	assert.equal(pretestedRun([run()], ''), null, 'no tree read: no match');
	assert.equal(pretestedRun([run({ id: 1 }), run({ id: 2, created_at: '2026-12-08T05:17:24Z' })], tree).id, 2, 'the newest');
	// The command line: forge=pretested and the run named on a match; exit 1 (every job runs) on none or an unreadable list.
	const dir = tmpdir('ci-lane-pretested-');
	const runs = path.join(dir, 'runs.json'), out = path.join(dir, 'out'), summary = path.join(dir, 'summary');
	fs.writeFileSync(runs, JSON.stringify({ workflow_runs: [run({ id: 47967755807 })] }));
	const cli = (...args) => spawnSync(process.execPath, [path.join(ROOT, 'tools', 'ci-lane.js'), ...args], { encoding: 'utf8', env: { ...process.env, GITHUB_OUTPUT: out, GITHUB_STEP_SUMMARY: summary } });
	assert.equal(cli('--pretested', tree, '--runs', runs, '--github').status, 0);
	assert.equal(fs.readFileSync(out, 'utf8'), 'forge=pretested\ntrain=train/5e65736de7-023829 (run 47967755807)\n');
	assert.match(fs.readFileSync(summary, 'utf8'), /Forge: same tree as train\/5e65736de7-023829 \(run 47967755807\), passed/);
	assert.equal(cli('--pretested', other, '--runs', runs, '--github').status, 1);
	assert.equal(cli('--pretested', tree, '--runs', path.join(dir, 'missing.json'), '--github').status, 1);
	assert.equal(fs.readFileSync(out, 'utf8'), 'forge=pretested\ntrain=train/5e65736de7-023829 (run 47967755807)\n', 'no output on no match');
	// Only a push to next looks: a train/ push always runs everything.
	assert.match(jobOf(workflow('forge.yml'), 'lane'), /\[ "\$EVENT" = push \] && \[ "\$GITHUB_REF" = refs\/heads\/next \]/);
});

// A push to next runs forge.yml's heavy jobs on the self-hosted runners for next (polestar-next), never behind pull
// requests' runs on GitHub's runners; pull requests, merge groups, batch pre-tests (train/**), main and tags stay on
// GitHub's. The addon tests' build stays there for every event (its binaries are cached for the pull requests), and so
// does the lane job (git and node only: on polestar-next it would queue behind next's suites). A self-hosted job
// installs no toolchain and saves no Rust cache.
test("forge.yml: a push to next's heavy jobs on the polestar-next runners, everything else on GitHub's", () => {
	const text = workflow('forge.yml');
	const NEXT = "${{ github.event_name == 'push' && github.ref == 'refs/heads/next' && fromJSON('[\"self-hosted\", \"polestar-next\"]') || 'ubuntu-latest' }}";
	for (const name of ['rust', 'addontest', 'check', 'msrv', 'wasm']) assert.match(jobOf(text, name), new RegExp(`^ {4}runs-on: ${NEXT.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}$`, 'm'), `${name} on polestar-next for next's pushes only`);
	for (const name of ['lane', 'addontest-bin']) assert.match(jobOf(text, name), /^ {4}runs-on: ubuntu-latest$/m, `${name}: on GitHub's runners for every event`);
	for (const name of ['rust', 'msrv', 'wasm']) {
		const job = jobOf(text, name);
		for (const m of job.matchAll(/- uses: dtolnay\/rust-toolchain@[^\n]*\n {8}if: ([^\n]*)/g)) assert.match(m[1], /^runner\.environment == 'github-hosted'/, `${name}: no toolchain install on the self-hosted runner`);
		assert.ok(!/- uses: dtolnay\/rust-toolchain@[^\n]*\n {8}with:/.test(job), `${name}: every toolchain install is GitHub's runners' only`);
		assert.match(job, /- uses: Swatinem\/rust-cache@[^\n]*\n {8}with:\n(?: {10}.*\n)*? {10}save-if: \$\{\{ runner\.environment == 'github-hosted' && !startsWith\(github\.ref, 'refs\/heads\/train\/'\) \}\}\n/, `${name}: no Rust cache saved from the self-hosted runner or a batch pre-test`);
	}
	assert.match(jobOf(text, 'msrv'), /if \[ "\$RUNNER_ENVIRONMENT" = self-hosted \]; then rustup run "\$rv" rustc --version; else rustup toolchain install/, 'MSRV: the self-hosted runner only checks the toolchain is there');
});

// The merge train's batch pre-test: a batch merged onto next and pushed as train/<head>-<time> runs ci.yml and forge.yml
// as a push to next does, on GitHub's runners (several batches in flight at once run side by side there), but builds no
// release and saves no cache: its caches would only crowd out next's.
test('a batch pre-test (train/**) runs CI and Forge as a push to next, with no release build and no cache saved', () => {
	for (const f of ['ci.yml', 'forge.yml']) {
		const text = workflow(f);
		assert.match(text, /^ {2}push:\n {4}branches: \[main, next, "train\/\*\*"\]$/m, `${f}: pushes to train/** start it`);
		for (const m of text.matchAll(/- uses: Swatinem\/rust-cache@[^\n]*\n {8}with:\n((?: {10}.*\n)*)/g)) assert.match(m[1], /save-if: \$\{\{ (?:runner\.environment == 'github-hosted' && )?!startsWith\(github\.ref, 'refs\/heads\/train\/'\) \}\}/, `${f}: a Rust cache saved from a train/ push`);
		for (const m of text.matchAll(/^ {8}if: (.*)\n {8}uses: actions\/cache\/save@/gm)) assert.match(m[1], /!startsWith\(github\.ref, 'refs\/heads\/train\/'\)/, `${f}: a cache saved from a train/ push: ${m[1]}`);
	}
});

// A draft pull request runs the cheap checks alone: ci.yml's Tests the checks every tracked file gets (the docs lane),
// forge.yml's Format, lints, tests the Rust format. Both still report, so a draft's required checks are never missing;
// marking it ready for review (ready_for_review) starts both again on its changes' lanes.
test('a draft runs the cheap checks alone and both required checks report; ready for review runs everything', () => {
	assert.deepEqual(draftLane(false).tests, DOCS_TESTS);
	assert.equal(draftLane(false).lane, 'docs');
	assert.equal(draftLane(true).forge, 'draft');
	const r = spawnSync(process.execPath, [path.join(ROOT, 'tools', 'ci-lane.js'), '--forge', '--draft', 'rust/crates/forge/src/main.rs'], { encoding: 'utf8' });
	assert.match(r.stdout, /^forge: draft$/m, 'a draft that changes Rust still takes the draft lane');
	for (const f of ['ci.yml', 'forge.yml']) {
		const text = workflow(f);
		assert.match(text, /^ {2}pull_request:\n {4}types: \[opened, synchronize, reopened, ready_for_review\]$/m, `${f}: marking a draft ready starts it`);
		assert.match(text, /DRAFT: \$\{\{ github\.event\.pull_request\.draft \}\}\n/, `${f}: the lane step knows a draft`);
		assert.match(text, /node "\$base\/tools\/ci-lane\.js" (?:--forge )?--github --files "\$changed" \$\(\[ "\$DRAFT" = true \] && echo --draft\)\n/, `${f}: a draft's lane`);
	}
	const check = jobOf(workflow('forge.yml'), 'check');
	assert.match(check, /- name: Format \(a draft\)\n {8}if: needs\.lane\.outputs\.forge == 'draft'\n {8}working-directory: rust\n {8}run: cargo fmt --all --check\n/, 'a draft: the Rust format');
	assert.match(check, /^ {12}draft\)\n/m, 'the check passes a draft on its format');
	for (const name of ['rust', 'msrv', 'wasm', 'addontest-bin']) assert.doesNotMatch(jobOf(workflow('forge.yml'), name).split('\n').find((l) => /^ {4}if: /.test(l)) || '', /draft/, `${name} does not run for a draft`);
});
