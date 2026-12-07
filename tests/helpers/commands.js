'use strict';
// A tools/commands/* module a test drives: not present in every checkout (a sparse one has no
// tools/commands), where requiring it at load crashes the whole file and reads as a test failure.
// command(name) -> [moduleOrNull, skipReason|false] for the test's `skip` option. In a full checkout
// the file exists, the require runs as before, and a broken module still fails at load.
const fs = require('node:fs');
const path = require('node:path');

function tool(rel) {
	const file = path.join(__dirname, '..', '..', 'tools', rel);
	if (!fs.existsSync(file)) return [null, `tools/${rel} is not in this checkout (sparse?) - this test drives it`];
	return [require(file), false];
}

function command(name) {
	return tool(`commands/${name}.js`);
}

module.exports = { command, tool };
