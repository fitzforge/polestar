'use strict';
// A tools/commands/* module a test drives: not present in every checkout (a sparse one has no
// tools/commands), where requiring it at load crashes the whole file and reads as a test failure.
// command(name) -> [moduleOrNull, skipReason|false] for the test's `skip` option. In a full checkout
// the file exists, the require runs as before, and a broken module still fails at load.
const fs = require('node:fs');
const path = require('node:path');

function command(name) {
	const file = path.join(__dirname, '..', '..', 'tools', 'commands', `${name}.js`);
	if (!fs.existsSync(file)) return [null, `tools/commands/${name}.js is not in this checkout (sparse?) - this test drives that command`];
	return [require(file), false];
}

module.exports = { command };
