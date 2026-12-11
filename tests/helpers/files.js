'use strict';
// Every file under a folder, in directory order, whose name ends with `ext`
// and that `skip` (a RegExp on the file's name, optional) does not match.
//
//   const { filesUnder } = require('./helpers/files');
//   filesUnder(ADDON, '.lua', /^(Interface|Texts|Guides)\.lua$/)
//   filesUnder(path.join(ROOT, 'guides'), '.guide')

const fs = require('node:fs');
const path = require('node:path');

function filesUnder(dir, ext, skip) {
	return fs.readdirSync(dir, { withFileTypes: true }).flatMap((e) => {
		const p = path.join(dir, e.name);
		if (e.isDirectory()) return filesUnder(p, ext, skip);
		return e.name.endsWith(ext) && !(skip && skip.test(e.name)) ? [p] : [];
	});
}

module.exports = { filesUnder };
