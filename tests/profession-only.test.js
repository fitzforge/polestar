'use strict';
// `profession gathering build|check --only <name,...>` (tools/commands/profession.js): the named generated
// profession guides alone, each exactly as the whole build writes it, the others neither built nor written.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { polestar } = require('./helpers/cli');
const { GRID_DIR } = require('../tools/lib/nav/router');

const ROOT = path.join(__dirname, '..');
const DATA = path.join(ROOT, 'data', 'forever');
const hasData = fs.existsSync(path.join(DATA, 'professions.json')) && fs.existsSync(path.join(DATA, 'objects.json'));
const hasGrid = fs.existsSync(path.join(GRID_DIR, 'index.json'));

test('gathering --only: a name that is no generated guide, or with another subcommand, is refused before any data is read', () => {
	const { guideNames } = require('../tools/lib/professions/gathering/build');
	const names = guideNames();
	for (const n of ['mining', 'fishing', 'fishing-cooking', 'herbalism-mining', 'lockpicking', 'cooking', 'first-aid']) assert.ok(names.includes(n), `${n}: ${names}`);
	assert.equal(new Set(names).size, names.length);
	let r = polestar(['profession', 'gathering', 'build', '--only', 'fishing,tailoring']);
	assert.equal(r.status, 2, r.stderr);
	assert.match(r.stderr, /--only: no generated guide named tailoring \(the names: .*fishing-cooking/);
	r = polestar(['profession', 'gathering', 'build', '--only', ' , ']);
	assert.equal(r.status, 2, r.stderr);
	r = polestar(['profession', 'gathering', 'spots', '--only', 'fishing']);
	assert.equal(r.status, 2, r.stderr);
	assert.match(r.stderr, /--only goes with gathering build or check/);
});

// The committed guides are the whole build's (profession-gathering.test.js holds them to it): each named guide comes
// out as its committed file, alone or with another, without the hour the whole build takes. A gathering route
// (Fishing) and two secondary skills (Cooking, First Aid); `check --only` compares just those files.
test('gathering --only builds just the named guides, each byte for byte as the whole build writes it', { skip: hasData && hasGrid ? false : 'no data/forever or walking grid' }, () => {
	const { buildAll, OUT_DIR } = require('../tools/lib/professions/gathering/build');
	const { context } = require('../tools/lib/professions/gathering/common');
	const committed = (name) => fs.readFileSync(path.join(OUT_DIR, name), 'utf8');
	for (const pick of [['fishing'], ['cooking', 'first-aid']]) {
		const part = buildAll(context(DATA), [], new Set(pick));
		assert.deepEqual(Object.keys(part).sort(), pick.map((n) => `${n}.guide`).sort());
		for (const [name, text] of Object.entries(part)) assert.ok(text === committed(name), `${name}: differs from the whole build's`);
	}
	const r = polestar(['profession', 'gathering', 'build', '--only', 'cooking.guide', '--stdout']);
	assert.equal(r.status, 0, r.stderr);
	assert.equal(r.stdout, `==> cooking.guide\n${committed('cooking.guide')}\n`);
	const check = polestar(['profession', 'gathering', 'check', '--only', 'cooking,first-aid']);
	assert.equal(check.status, 0, check.stderr);
	assert.match(check.stdout, /^2 files up to date$/m);
});
