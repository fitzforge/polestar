'use strict';
// Derive incoming border exceptions from the final public graph, including its directed trims and prices.
// The compressed lengths and zlib trailers identify every contributing page without inflating nearby tiles in WoW.
const assert = require('node:assert/strict');
const crypto = require('node:crypto');
const fs = require('node:fs');
const path = require('node:path');
const zlib = require('node:zlib');

const alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';
const mark = '\n-- Incoming border exceptions from the shipped entrance graph.\n';
const digest = data => crypto.createHash('sha256').update(data).digest('hex');
const nameOf = key => key.startsWith('Nav/') ? 'Polestar_Nav/' + key : key;
function three(n) {
	assert(Number.isInteger(n) && n >= 0 && n < 64**3);
	return alphabet[n >> 12] + alphabet[n >> 6 & 63] + alphabet[n & 63];
}

function certificate(pages, nx, ny) {
	const border = new Map();
	const nodes = new Map();
	let directory = '';
	let stamps = '';
	let blocks = 0;
	for (let k = 0; k < nx * ny; k++) {
		directory += three(blocks);
		const tile = pages.get(k);
		if (!tile) continue;
		for (const block of tile) {
			stamps += three(block.length) + three(block.readUInt16BE(block.length - 4)) + three(block.readUInt16BE(block.length - 2));
			blocks++;
		}
		const graph = Buffer.concat(tile.map(block => zlib.inflateSync(block))).toString('ascii');
		const read = at => {
			const n = alphabet.indexOf(graph[at]);
			assert(n >= 0, 'bad entrance graph symbol');
			return n;
		};
		const n = 64 * read(0) + read(1);
		nodes.set(k, n);
		let pos = 2 + 7 * n;
		for (let i = 0; i < n; i++) {
			const u = k * 4096 + i;
			const degree = read(8 + 7 * i);
			for (let j = 0; j < degree; j++, pos += 14) {
				const direction = read(pos);
				assert(direction < 9);
				if (direction === 4) continue;
				const dx = Math.floor(direction / 3) - 1;
				const dy = direction % 3 - 1;
				const x = Math.floor(k / ny) + dx;
				const y = k % ny + dy;
				assert(x >= 0 && x < nx && y >= 0 && y < ny);
				const v = (k + dx * ny + dy) * 4096 + 64 * read(pos + 1) + read(pos + 2);
				if (!border.has(u)) border.set(u, new Set());
				assert(!border.get(u).has(v), 'duplicate directed border arc');
				border.get(u).add(v);
			}
		}
		assert.equal(pos, graph.length);
	}
	const extra = new Map();
	for (const [u, exits] of border) {
		for (const v of exits) {
			assert(v % 4096 < (nodes.get(Math.floor(v / 4096)) || 0), 'border arc ends outside its tile');
			if (border.get(v)?.has(u)) continue;
			if (!extra.has(v)) extra.set(v, []);
			extra.get(v).push(u);
		}
	}
	return { directory: directory + three(blocks), stamps, extra };
}

function addIncoming(root, manifest, checkOnly = false) {
	const pending = [];
	for (const map of [0, 1, 2991]) {
		const descriptor = 'Nav/Nav' + map + '.lua';
		const filename = path.join(root,nameOf(descriptor));
		const original = fs.readFileSync(filename);
		assert.equal(digest(original), manifest.files[descriptor], descriptor);
		const before = original.toString('latin1').split(mark)[0];
		const dim = key => Number(new RegExp('\\b'+key+' = (\\d+),').exec(before)[1]);
		assert.equal(dim('format'),5);
		const nx = dim('nx');
		const ny = dim('ny');
		const pages = new Map();
		const part = new RegExp('/Nav'+map+'_[0-9]+\\.lua$');
		for (const [key, hash] of Object.entries(manifest.files)) {
			if (!part.test(key)) continue;
			const file = fs.readFileSync(path.join(root, nameOf(key)));
			assert.equal(digest(file), hash, key);
			for (const line of file.toString('latin1').split('\n')) {
				if (!line.startsWith('data.packed.graph[')) continue;
				const match = /^data\.packed\.graph\[(\d+)\] = \{(.*)\}$/.exec(line);
				assert(match, 'unrecognized public graph page');
				const tokens = [...match[2].matchAll(/"((?:[^"\\]|\\\d{3})*)"/g)];
				assert.equal(tokens.map(t => t[0]).join(', '), match[2], 'unrecognized compressed block list');
				const strings = [];
				for (const token of tokens) {
					strings.push(Buffer.from(token[1].replace(/\\(\d{3})/g,(_,n)=>String.fromCharCode(Number(n))),'latin1'));
				}
				const k = Number(match[1]) - 1;
				assert(strings.length && k >= 0 && k < nx * ny && !pages.has(k));
				pages.set(k, strings);
			}
		}
		assert.equal(pages.size, Number(/\bgraph = (\d+),?/.exec(before)[1]), 'incomplete graph');
		const { directory, stamps, extra } = certificate(pages, nx, ny);
		const lines = [mark.trim(), 'PolestarPathData[' + map + '].incomingGraph = {',
			'\tnx = ' + nx + ', ny = ' + ny + ',','\tdirectory = "' + directory + '",','\tstamps = "' + stamps + '",'];
		for (const [v, sources] of [...extra].sort(([a], [b]) => a - b)) {
			lines.push('\t[' + v + '] = { ' + sources.sort((a, b) => a - b).join(', ') + ' },');
		}
		const bytes = Buffer.from(before + '\n' + lines.concat('}', '').join('\n'), 'latin1');
		pending.push({ descriptor, filename, bytes, changed: !bytes.equals(original) });
	}
	for (const { descriptor, filename, bytes, changed } of pending) {
		if (checkOnly) {
			assert(!changed, descriptor + ": incoming certificate differs from its public graph");
			continue;
		}
		if (changed) {
			const tmp = filename + '.' + process.pid + '.tmp';
			fs.writeFileSync(tmp, bytes, { flag: 'wx' });
			fs.renameSync(tmp, filename);
		}
		manifest.files[descriptor] = digest(bytes);
	}
}
if (require.main === module) {
	const root = process.argv[2];
	assert(root, 'usage: node tools/lib/nav/incoming.js <AddOns>');
	const file = path.join(root, 'Polestar_Nav/PACK.json');
	const manifest = JSON.parse(fs.readFileSync(file, 'utf8'));
	addIncoming(root, manifest);
	fs.writeFileSync(file, JSON.stringify(manifest, null, '\t') + '\n');
}
module.exports = { addIncoming, certificate };
