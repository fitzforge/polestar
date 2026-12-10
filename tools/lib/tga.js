'use strict';
// Addon textures drawn in code, so they stay editable and licence-free.
//
//   const { Canvas, sdf } = require('./tga');
//   const c = new Canvas(64, 64);
//   c.fill(sdf.circle(32, 32, 20), [1, 1, 1, 1]);
//   c.write('addon/Polestar/Media/UI/dot.tga');
//
// Shapes are signed distance functions in pixel units (negative inside). Each
// pixel is sampled at its centre and covered by clamp(0.5 - d / feather), which
// gives one pixel of analytic anti-aliasing at feather 1 and soft glows at
// larger feathers. Colours are straight (non-premultiplied) RGBA in 0..1.
// Output is lossless 32-bit TGA with a top-left origin: RLE-compressed (type
// 10, packets never crossing scanlines) when smaller, else uncompressed
// (type 2). Dimensions must be powers of two, which every WoW client accepts.
const fs = require('node:fs');
const path = require('node:path');

const isPow2 = (n) => Number.isInteger(n) && n > 0 && (n & (n - 1)) === 0;

class Canvas {
	constructor(width, height) {
		if (!isPow2(width) || !isPow2(height)) throw new Error(`texture size must be a power of two, got ${width}x${height}`);
		this.width = width;
		this.height = height;
		this.px = new Float32Array(width * height * 4);
	}

	// Composite a shape over the canvas (source-over). `color` is [r, g, b, a]
	// or a function (x, y) -> [r, g, b, a] of the pixel centre (a gradient).
	fill(shape, color, { feather = 1 } = {}) {
		const at = typeof color === 'function' ? color : null;
		let [r, g, b, a = 1] = at ? [0, 0, 0, 0] : color;
		const { width, height, px } = this;
		for (let y = 0; y < height; y++) {
			for (let x = 0; x < width; x++) {
				const d = shape(x + 0.5, y + 0.5);
				let cov = 0.5 - d / feather;
				if (cov <= 0) continue;
				if (cov > 1) cov = 1;
				if (at) [r, g, b, a = 1] = at(x + 0.5, y + 0.5);
				const sa = a * cov;
				const i = (y * width + x) * 4;
				const da = px[i + 3];
				const oa = sa + da * (1 - sa);
				if (oa <= 0) continue;
				px[i] = (r * sa + px[i] * da * (1 - sa)) / oa;
				px[i + 1] = (g * sa + px[i + 1] * da * (1 - sa)) / oa;
				px[i + 2] = (b * sa + px[i + 2] * da * (1 - sa)) / oa;
				px[i + 3] = oa;
			}
		}
		return this;
	}

	toTGA(opts) {
		const { width, height, px } = this;
		const bgra = Buffer.allocUnsafe(width * height * 4);
		const q = (v) => Math.max(0, Math.min(255, Math.round(v * 255)));
		for (let i = 0; i < px.length; i += 4) {
			bgra[i] = q(px[i + 2]);
			bgra[i + 1] = q(px[i + 1]);
			bgra[i + 2] = q(px[i]);
			bgra[i + 3] = q(px[i + 3]);
		}
		return encodeTGA(width, height, bgra, opts);
	}

	write(file) {
		fs.mkdirSync(path.dirname(file), { recursive: true });
		fs.writeFileSync(file, this.toTGA());
		return file;
	}
}

// Encode 32-bit BGRA pixels into a TGA buffer: RLE-compressed (type 10, never
// crossing scanline boundaries, max packet length 128) when strictly smaller
// than uncompressed, else uncompressed (type 2).
function encodeTGA(width, height, bgra, { descriptor = 0x28, rle = true } = {}) {
	const src = Buffer.isBuffer(bgra) ? bgra : Buffer.from(bgra.buffer, bgra.byteOffset, bgra.byteLength);
	const rawSize = width * height * 4;
	if (src.length !== rawSize) throw new Error(`expected ${rawSize} BGRA bytes for ${width}x${height}, got ${src.length}`);
	const header = (type, len) => {
		const b = Buffer.allocUnsafe(len);
		b.fill(0, 0, 18);
		b[2] = type;
		b.writeUInt16LE(width, 12);
		b.writeUInt16LE(height, 14);
		b[16] = 32;
		b[17] = descriptor;
		return b;
	};
	if (rle) {
		const px32 = src.byteOffset % 4 === 0
			? new Uint32Array(src.buffer, src.byteOffset, width * height)
			: new Uint32Array(Uint8Array.from(src).buffer);
		const out = header(10, 18 + rawSize);
		let o = 18;
		let fits = true;
		for (let y = 0; y < height && fits; y++) {
			const row = y * width;
			let x = 0;
			while (x < width) {
				const p = px32[row + x];
				if (x + 1 < width && px32[row + x + 1] === p) {
					let run = 2;
					while (run < 128 && x + run < width && px32[row + x + run] === p) run++;
					if (o + 5 >= out.length) { fits = false; break; }
					out[o++] = 0x80 | (run - 1);
					const s = (row + x) * 4;
					out[o++] = src[s];
					out[o++] = src[s + 1];
					out[o++] = src[s + 2];
					out[o++] = src[s + 3];
					x += run;
				} else {
					const start = x;
					let raw = 1;
					while (raw < 128 && x + raw < width) {
						if (x + raw + 1 < width && px32[row + x + raw] === px32[row + x + raw + 1]) break;
						raw++;
					}
					const need = 1 + raw * 4;
					if (o + need >= out.length) { fits = false; break; }
					out[o++] = raw - 1;
					src.copy(out, o, (row + start) * 4, (row + start + raw) * 4);
					o += raw * 4;
					x += raw;
				}
			}
		}
		if (fits && o < out.length) return Buffer.from(out.subarray(0, o));
	}
	const out = header(2, 18 + rawSize);
	src.copy(out, 18);
	return out;
}

// Decode an uncompressed (type 2) or RLE-compressed (type 10) 24- or 32-bit
// true-colour TGA into straight RGBA in top-left row order.
function decodeTGA(buf) {
	const b = Buffer.isBuffer(buf) ? buf : Buffer.from(buf);
	if (b.length < 18) throw new Error(`TGA too short (${b.length} bytes)`);
	const idLength = b[0];
	const colorMapType = b[1];
	const imageType = b[2];
	if (imageType !== 2 && imageType !== 10) throw new Error(`unsupported TGA image type ${imageType}`);
	const width = b.readUInt16LE(12);
	const height = b.readUInt16LE(14);
	const bpp = b[16];
	const descriptor = b[17];
	if (!width || !height) throw new Error(`invalid TGA dimensions ${width}x${height}`);
	if (bpp !== 24 && bpp !== 32) throw new Error(`unsupported TGA bit depth ${bpp}`);
	const bytesPerPixel = bpp / 8;
	const topLeft = (descriptor & 0x20) !== 0;
	const start = 18 + idLength + (colorMapType ? b.readUInt16LE(5) * Math.ceil(b[7] / 8) : 0);
	const totalPixels = width * height;
	const raw = Buffer.allocUnsafe(totalPixels * bytesPerPixel);
	if (imageType === 2) {
		const need = totalPixels * bytesPerPixel;
		if (b.length < start + need) throw new Error(`truncated uncompressed TGA (${b.length} < ${start + need})`);
		b.copy(raw, 0, start, start + need);
	} else {
		let src = start;
		let pix = 0;
		while (pix < totalPixels) {
			if (src >= b.length) throw new Error(`truncated RLE TGA at pixel ${pix}/${totalPixels}`);
			const hdr = b[src++];
			const count = (hdr & 0x7f) + 1;
			if (pix + count > totalPixels) throw new Error(`RLE TGA overflows pixel count (${pix + count} > ${totalPixels})`);
			if (hdr & 0x80) {
				if (src + bytesPerPixel > b.length) throw new Error('truncated RLE packet');
				for (let k = 0; k < count; k++) {
					const dst = (pix + k) * bytesPerPixel;
					raw[dst] = b[src];
					raw[dst + 1] = b[src + 1];
					raw[dst + 2] = b[src + 2];
					if (bytesPerPixel === 4) raw[dst + 3] = b[src + 3];
				}
				src += bytesPerPixel;
			} else {
				const n = count * bytesPerPixel;
				if (src + n > b.length) throw new Error('truncated raw RLE packet');
				b.copy(raw, pix * bytesPerPixel, src, src + n);
				src += n;
			}
			pix += count;
		}
	}
	const rgba = Buffer.allocUnsafe(totalPixels * 4);
	for (let y = 0; y < height; y++) {
		const sy = topLeft ? y : height - 1 - y;
		for (let x = 0; x < width; x++) {
			const s = (sy * width + x) * bytesPerPixel;
			const d = (y * width + x) * 4;
			rgba[d] = raw[s + 2];
			rgba[d + 1] = raw[s + 1];
			rgba[d + 2] = raw[s];
			rgba[d + 3] = bytesPerPixel === 4 ? raw[s + 3] : 255;
		}
	}
	return { idLength, colorMapType, imageType, width, height, bpp, descriptor, rgba };
}

// Signed distance helpers (pixel units).
const sdf = {
	circle: (cx, cy, r) => (x, y) => Math.hypot(x - cx, y - cy) - r,
	ring: (cx, cy, r, w) => (x, y) => Math.abs(Math.hypot(x - cx, y - cy) - r) - w / 2,
	box: (cx, cy, hw, hh, radius = 0) => (x, y) => {
		const qx = Math.abs(x - cx) - hw + radius;
		const qy = Math.abs(y - cy) - hh + radius;
		return Math.hypot(Math.max(qx, 0), Math.max(qy, 0)) + Math.min(Math.max(qx, qy), 0) - radius;
	},
	segment: (ax, ay, bx, by, r) => (x, y) => {
		const pax = x - ax, pay = y - ay, bax = bx - ax, bay = by - ay;
		const h = Math.max(0, Math.min(1, (pax * bax + pay * bay) / (bax * bax + bay * bay)));
		return Math.hypot(pax - bax * h, pay - bay * h) - r;
	},
	// Polygon from [[x, y], ...]; even-odd inside test, exact edge distance.
	polygon: (pts) => (x, y) => {
		let d = Infinity;
		let inside = false;
		for (let i = 0, j = pts.length - 1; i < pts.length; j = i++) {
			const [xi, yi] = pts[i];
			const [xj, yj] = pts[j];
			const ex = xj - xi, ey = yj - yi;
			const wx = x - xi, wy = y - yi;
			const h = Math.max(0, Math.min(1, (wx * ex + wy * ey) / (ex * ex + ey * ey)));
			d = Math.min(d, Math.hypot(wx - ex * h, wy - ey * h));
			if (yi > y !== yj > y && x < ((xj - xi) * (y - yi)) / (yj - yi) + xi) inside = !inside;
		}
		return inside ? -d : d;
	},
	union: (...shapes) => (x, y) => Math.min(...shapes.map((s) => s(x, y))),
	intersect: (...shapes) => (x, y) => Math.max(...shapes.map((s) => s(x, y))),
	subtract: (a, b) => (x, y) => Math.max(a(x, y), -b(x, y)),
	offset: (shape, by) => (x, y) => shape(x, y) - by,
};

module.exports = { Canvas, sdf, isPow2, encodeTGA, decodeTGA };
