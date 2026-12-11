'use strict';
// Navigation textures (tools/media/nav.js): valid power-of-two TGAs that the
// addon's Nav code actually references.

const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { command, tool } = require('./helpers/commands');
const [media, skipMedia] = tool('media/nav.js');
const [tgaLib] = tool('lib/tga.js');
const { ROOT, runAddon } = require('./helpers/lua');
const { tmpdir } = require('./helpers/tmp');

const isPow2 = (n) => n > 0 && (n & (n - 1)) === 0;

function readTGA(file) {
	const b = fs.readFileSync(file);
	const t = tgaLib.decodeTGA(b);
	const at = (x, y) => (y * t.width + x) * 4;
	return {
		idLength: t.idLength, colorMapType: t.colorMapType, imageType: t.imageType, bpp: t.bpp, descriptor: t.descriptor,
		width: t.width, height: t.height, size: b.length,
		alpha: (x, y) => t.rgba[at(x, y) + 3],
		rgb: (x, y) => [t.rgba[at(x, y)], t.rgba[at(x, y) + 1], t.rgba[at(x, y) + 2]],
	};
}

function tmpRoot() {
	return tmpdir('polestar-nav-media-');
}

test('generate() writes 32-bit power-of-two TGAs (uncompressed or lossless RLE) into Media/Nav', { skip: skipMedia }, () => {
	const root = tmpRoot();
	try {
		const files = media.generate(root);
		assert.equal(media.name, 'nav');
		assert.deepEqual(files.map((f) => path.basename(f, '.tga')).sort(), [...media.textures].sort());
		for (const file of files) {
			assert.equal(path.dirname(file), path.join(root, 'Media', 'Nav'));
			const t = readTGA(file);
			const name = path.basename(file);
			assert.equal(t.idLength, 0, name);
			assert.equal(t.colorMapType, 0, name);
			assert.ok(t.imageType === 2 || t.imageType === 10, `${name}: true-colour (uncompressed or RLE), got ${t.imageType}`);
			assert.equal(t.bpp, 32, name);
			assert.equal(t.descriptor, 0x28, `${name}: 8 alpha bits, top-left origin`);
			assert.ok(isPow2(t.width) && isPow2(t.height), `${name}: ${t.width}x${t.height}`);
			assert.ok(t.size <= 18 + t.width * t.height * 4, `${name}: RLE never grows past raw size`);
		}
	} finally {
		fs.rmSync(root, { recursive: true, force: true });
	}
});

test('the 3D sheets: one lit frame per heading, neutral grey, clean margins, matching spec sheet', { skip: skipMedia }, () => {
	const root = tmpRoot();
	try {
		media.generate(root);
		const L = media.arrow3dLayout;
		const body = readTGA(path.join(root, 'Media', 'Nav', 'arrow3d.tga'));
		const spec = readTGA(path.join(root, 'Media', 'Nav', 'arrow3d-spec.tga'));
		assert.deepEqual([body.width, body.height, spec.width, spec.height], [L.size, L.size, L.specSize, L.specSize]);
		assert.ok(L.cols * L.cell <= L.size && Math.ceil(L.frames / L.cols) * L.cell <= L.size, 'grid fits the sheet');
		assert.ok(L.frames >= 72 && L.frames <= 108);
		assert.equal((L.cell / L.size) * L.specSize, L.cell / 2, 'spec cells share the body texcoords');

		// Solid body pixels (opaque, not the black shadow) of a frame, as cell-relative x/y.
		const solid = (f) => {
			const ox = (f % L.cols) * L.cell;
			const oy = Math.floor(f / L.cols) * L.cell;
			const pts = [];
			const greys = new Set();
			let edge = 0;
			for (let y = 0; y < L.cell; y++) {
				for (let x = 0; x < L.cell; x++) {
					const a = body.alpha(ox + x, oy + y);
					if ((x < 2 || y < 2 || x >= L.cell - 2 || y >= L.cell - 2) && a > 0) edge++;
					if (a < 250) continue;
					const [r, g, b] = body.rgb(ox + x, oy + y);
					assert.ok(r === g && g === b, `frame ${f}: neutral grey (${r},${g},${b})`);
					if (r < 20) continue;
					greys.add(r);
					pts.push([x - L.cell / 2, y - L.cell / 2]);
				}
			}
			return { pts, greys, edge };
		};
		const extent = (pts) => ({
			left: -Math.min(...pts.map((p) => p[0])),
			right: Math.max(...pts.map((p) => p[0])),
		});
		for (let f = 0; f < L.frames; f += 5) {
			const s = solid(f);
			assert.ok(s.pts.length > 300, `frame ${f} has a body (${s.pts.length} px)`);
			assert.ok(s.greys.size > 20, `frame ${f} is shaded, not flat (${s.greys.size} grey levels)`);
			assert.equal(s.edge, 0, `frame ${f}: margin stays clear`);
		}
		// Frame 25 points left (tip far left, wings to the right), frame 75 right, 0 and 50 symmetric.
		const left = extent(solid(L.frames / 4).pts);
		const right = extent(solid((3 * L.frames) / 4).pts);
		assert.ok(left.left > left.right * 1.3, `frame 25 points left: ${JSON.stringify(left)}`);
		assert.ok(right.right > right.left * 1.3, `frame 75 points right: ${JSON.stringify(right)}`);
		for (const f of [0, L.frames / 2]) {
			const e = extent(solid(f).pts);
			assert.ok(Math.abs(e.left - e.right) <= 2, `frame ${f} is symmetric: ${JSON.stringify(e)}`);
		}
		// The highlight sits on the body and is white.
		let lit = 0;
		for (let y = 0; y < L.cell / 2; y++) {
			for (let x = 0; x < L.cell / 2; x++) {
				if (spec.alpha(x, y) > 40) {
					lit++;
					assert.deepEqual(spec.rgb(x, y), [255, 255, 255]);
				}
			}
		}
		assert.ok(lit > 0, 'frame 0 has a specular highlight');
	} finally {
		fs.rmSync(root, { recursive: true, force: true });
	}
});

// #5223: the sharp sheets (arrow3d-hd) are the same frames on the same grid at twice the size, framed alike, so a
// frame's texcoords and the arrow's size on screen are the same on both.
test('the 3D sheets at twice the size: same grid, same framing, same frames', { skip: skipMedia }, () => {
	const root = tmpRoot();
	try {
		media.generate(root);
		const L = media.arrow3dLayout;
		const H = media.arrow3dLayoutHD;
		assert.deepEqual([H.frames, H.cols, H.cell, H.size, H.specSize, H.margin], [L.frames, L.cols, 2 * L.cell, 2 * L.size, 2 * L.specSize, 2 * L.margin]);
		const dir = path.join(root, 'Media', 'Nav');
		const small = readTGA(path.join(dir, 'arrow3d.tga'));
		const big = readTGA(path.join(dir, 'arrow3d-hd.tga'));
		const spec = readTGA(path.join(dir, 'arrow3d-hd-spec.tga'));
		assert.deepEqual([big.width, big.height, spec.width, spec.height], [H.size, H.size, H.specSize, H.specSize]);
		// A frame's solid box (alpha over half), in its cell's share.
		const box = (t, K, f) => {
			const ox = (f % K.cols) * K.cell;
			const oy = Math.floor(f / K.cols) * K.cell;
			let l = K.cell, r = 0, top = K.cell, b = 0;
			for (let y = 0; y < K.cell; y++) {
				for (let x = 0; x < K.cell; x++) {
					if (t.alpha(ox + x, oy + y) < 128) continue;
					l = Math.min(l, x); r = Math.max(r, x); top = Math.min(top, y); b = Math.max(b, y);
				}
			}
			return [l, r, top, b].map((v) => v / K.cell);
		};
		for (const f of [0, 13, 25, 50, 75, 99]) {
			const a = box(small, L, f);
			const h = box(big, H, f);
			for (let i = 0; i < 4; i++) assert.ok(Math.abs(a[i] - h[i]) <= 2 / L.cell, `frame ${f}: ${a} vs ${h}`);
		}
	} finally {
		fs.rmSync(root, { recursive: true, force: true });
	}
});

test('the arrow points up, centred, and stays inside the rotation circle', { skip: skipMedia }, () => {
	const root = tmpRoot();
	try {
		media.generate(root);
		const t = readTGA(path.join(root, 'Media', 'Nav', 'arrow.tga'));
		const c = t.width / 2;
		assert.equal(t.alpha(c, Math.round(t.height * 0.2)), 255, 'opaque near the tip, on the centre line');
		assert.equal(t.alpha(c, Math.round(t.height * 0.78)), 0, 'tail notch is open');
		// Nothing outside the inscribed circle, so SetRotation never clips.
		for (let y = 0; y < t.height; y++) {
			for (let x = 0; x < t.width; x++) {
				if (Math.hypot(x + 0.5 - c, y + 0.5 - c) > c) assert.equal(t.alpha(x, y), 0, `pixel ${x},${y}`);
			}
		}
	} finally {
		fs.rmSync(root, { recursive: true, force: true });
	}
});

test('every texture the Nav UI puts on screen is shipped in the addon', { skip: skipMedia }, () => {
	const [used] = runAddon({
		stubs: ['stub_nav.lua'],
		addons: [{ name: 'Polestar', files: ['Core/Init.lua', 'Nav/Nav.xml'] }],
		login: true,
		script: `
			local m, x, y = stub.nav.mapPoint(100, 0)
			Polestar.Nav.SetTarget(m, x, y, "T")
			stub.nav.showWorldMap(9000)
			stub.advance(0.2)
			local seen, out = {}, {}
			local function scan(f)
				for _, r in ipairs(f.regions or {}) do
					local t = r.texture
					if type(t) == "string" and t:find("Polestar\\\\Media\\\\Nav\\\\") and not seen[t] then
						seen[t] = true
						out[#out + 1] = t
					end
				end
			end
			for _, f in ipairs(stub.frames) do scan(f) end
			table.sort(out)
			emit(out)`,
	}).emitted;
	assert.ok(used.length >= 6, `textures in use: ${used.join(', ')}`);
	for (const tex of used) {
		const rel = tex.replace(/^Interface\\AddOns\\/, '').replace(/\\/g, '/');
		assert.ok(fs.existsSync(path.join(ROOT, 'addon', `${rel}.tga`)), `${rel}.tga is shipped`);
	}
});

test('tga.js lossless RLE encoder round-trips runs, scanline boundaries, and noisy fallback', { skip: skipMedia }, () => {
	const { encodeTGA, decodeTGA } = tgaLib;
	const w = 256, h = 8;
	const make = (fill) => {
		const bgra = Buffer.alloc(w * h * 4);
		for (let y = 0; y < h; y++) {
			for (let x = 0; x < w; x++) {
				const [b, g, r, a] = fill(x, y);
				const i = (y * w + x) * 4;
				bgra[i] = b; bgra[i + 1] = g; bgra[i + 2] = r; bgra[i + 3] = a;
			}
		}
		return bgra;
	};
	const expectedRgba = (bgra) => {
		const out = Buffer.alloc(bgra.length);
		for (let i = 0; i < bgra.length; i += 4) {
			out[i] = bgra[i + 2]; out[i + 1] = bgra[i + 1]; out[i + 2] = bgra[i]; out[i + 3] = bgra[i + 3];
		}
		return out;
	};
	// Long runs (> 128 pixels), short runs (2 pixels), mixed raw + RLE, and scanline boundaries.
	const mixed = make((x, y) => {
		if (y === 0) return [10, 20, 30, 255]; // 256-pixel run -> two 128-pixel packets
		if (y === 1) return [x % 2 === 0 ? 1 : 2, x, y, 255]; // alternating pixels
		if (y === 2) return [x < 2 || x >= 254 ? 77 : x, 0, 0, 255]; // 2-pixel runs at row edges
		return [x & 0xfc, y * 17, 200, 128]; // 4-pixel runs across row
	});
	const rleBuf = encodeTGA(w, h, mixed);
	assert.equal(rleBuf[2], 10, 'compressible texture uses RLE type 10');
	assert.ok(rleBuf.length < 18 + mixed.length, 'RLE shrinks compressible texture');
	// Verify no packet crosses a scanline boundary and stream ends cleanly.
	let src = 18, pix = 0;
	while (pix < w * h) {
		const hdr = rleBuf[src++];
		const count = (hdr & 0x7f) + 1;
		assert.ok((pix % w) + count <= w, `packet at pixel ${pix} (len ${count}) stays within scanline`);
		src += (hdr & 0x80) ? 4 : count * 4;
		pix += count;
	}
	assert.equal(src, rleBuf.length, 'exact RLE byte length');
	const decoded = decodeTGA(rleBuf);
	assert.deepEqual([decoded.width, decoded.height, decoded.bpp, decoded.descriptor], [w, h, 32, 0x28]);
	assert.deepEqual(decoded.rgba, expectedRgba(mixed), 'pixel-for-pixel lossless RLE decode');

	// Pure high-entropy noise: RLE would grow due to packet headers, so encoder falls back to type 2.
	let s = 1234567;
	const noise = make(() => {
		s = (Math.imul(s, 1664525) + 1013904223) >>> 0;
		return [s & 255, (s >>> 8) & 255, (s >>> 16) & 255, (s >>> 24) & 255];
	});
	const fallback = encodeTGA(w, h, noise);
	assert.equal(fallback[2], 2, 'incompressible noise falls back to uncompressed type 2');
	assert.equal(fallback.length, 18 + noise.length);
	assert.deepEqual(decodeTGA(fallback).rgba, expectedRgba(noise), 'pixel-for-pixel lossless fallback decode');
});
