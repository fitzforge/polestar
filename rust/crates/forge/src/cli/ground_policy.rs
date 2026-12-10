//! Import a reviewed local semantic export, not executable Lua or raw client assets.
//! Output hashes (excluding only the provenance banner) pin the independent reference pack.
//! Areas are from identical root terrain on 70532 and 70959 with matching area hierarchies;
//! divergent or unresolved cells remain zero. Hubs are the 70532 guard/service disks.
//! Neither horizontal index certifies floor or line of sight.
use serde::{de::DeserializeOwned, Deserialize};
use sha2::{Digest, Sha256};
use std::collections::{BTreeMap, HashMap};
use std::fmt::Write;
use std::path::Path;

const MAPS: [u16; 3] = [0, 1, 2991];
const BANNER: &str = "-- Imported by forge nav layers ground; paired ground policy for builds 70532 and 70959.\n";

fn load<T: DeserializeOwned>(file: &Path, expected: &str) -> Result<T, String> {
	let bytes = std::fs::read(file).map_err(|e| format!("{}: {e}", file.display()))?;
	let actual = format!("{:x}", Sha256::digest(&bytes));
	if actual != expected {
		return Err(format!("{}: semantic export {actual}, expected {expected}", file.display()));
	}
	serde_json::from_slice(&bytes).map_err(|e| format!("{}: {e}", file.display()))
}

fn map_index(map: u16) -> Result<usize, String> {
	MAPS.iter().position(|&m| m == map).ok_or_else(|| format!("unreviewed ground map {map}"))
}

type Tile = (u16, u8, u8, Vec<u8>);

fn lua_bytes(out: &mut String, bytes: &[u8]) {
	out.push('"');
	for byte in bytes {
		write!(out, "\\{byte:03}").unwrap();
	}
	out.push('"');
}

fn areas(tiles: &mut [Tile]) -> Result<String, String> {
	let mut pages = HashMap::new();
	let mut page_bytes = Vec::new();
	let mut maps: [String; 3] = Default::default();
	for (map, col, row, cells) in tiles {
		if cells.len() != 256 || *col >= 64 || *row >= 64 {
			return Err(format!("malformed ground tile {map}/{col}_{row}"));
		}
		let mapping = &mut maps[map_index(*map)?];
		// This is the settlement veto, not the zone pricing table. Only the two ownership bits
		// can veto an on-foot segment; absent tiles in a supported map are not enemy towns.
		for b in cells.iter_mut() {
			*b &= 0xc0;
		}
		if cells.iter().all(|&b| b == 0) {
			continue;
		}
		if !mapping.is_empty() {
			mapping.push(',');
		}
		write!(mapping, "[{}]=", u16::from(*row) * 64 + u16::from(*col)).unwrap();
		if cells.iter().all(|&b| b == cells[0]) {
			write!(mapping, "{}", cells[0]).unwrap();
		} else {
			let next = pages.len() + 1;
			let id = *pages.entry(cells.as_slice()).or_insert_with(|| {
				for chunk in cells.chunks_exact(4) {
					page_bytes.push((chunk[0] >> 6) | ((chunk[1] >> 6) << 2) | ((chunk[2] >> 6) << 4) | ((chunk[3] >> 6) << 6));
				}
				next
			});
			write!(mapping, "-{id}").unwrap();
		}
	}
	let mut out = String::from("local _,ns=...\nns.Nav.danger.areaPages=");
	lua_bytes(&mut out, &page_bytes);
	out.push_str("\nns.Nav.danger.areaCells={\n");
	for (map, mapping) in MAPS.into_iter().zip(maps) {
		writeln!(out, "[{map}]={{\n{mapping}\n}},").unwrap();
	}
	out.push_str("}\n");
	Ok(out)
}

#[derive(Deserialize)]
struct Hub {
	side: String,
	disks: Vec<[f64; 3]>,
}

#[derive(Deserialize)]
struct Hubs {
	build: String,
	#[serde(flatten)]
	maps: HashMap<String, serde_json::Value>,
}

fn bin(v: f64) -> i32 {
	(v / 128.0).floor() as i32
}

// Preserve the source coordinate exactly, including for points on the disk boundary.
fn coordinate(v: f64) -> Result<[u8; 3], String> {
	let tenths = (v * 10.0).round() as i32;
	if v.abs() > 32767.0 || f64::from(tenths) / 10.0 != v {
		return Err(format!("hub coordinate {v} is not representable in tenths of a yard"));
	}
	let [_, a, b, c] = (tenths + 0x800000).to_be_bytes();
	Ok([a, b, c])
}

fn hubs(mut data: Hubs) -> Result<String, String> {
	if data.build != "1.60.1.70532" {
		return Err(format!("unreviewed hub build {}", data.build));
	}
	let mut out = String::from("local _,ns=...\nns.Nav.danger.hubBins={\n");
	let mut radii = Vec::new();
	for m in MAPS {
		let list: Vec<Hub> = serde_json::from_value(data.maps.remove(&m.to_string()).ok_or_else(|| format!("missing hub map {m}"))?).map_err(|e| e.to_string())?;
		writeln!(out, "[{m}]={{").unwrap();
		for (profile, enemy) in [("Horde", "Alliance"), ("Alliance", "Horde")] {
			let mut bins: BTreeMap<i32, Vec<u8>> = BTreeMap::new();
			for hub in list.iter().filter(|h| h.side == enemy) {
				for &[x, y, r] in &hub.disks {
					if !(0.0..256.0).contains(&r) {
						return Err(format!("invalid hub disk on map {m}"));
					}
					let padded = r + 0.55;
					let r2 = (padded * padded * 1e6).round() / 1e6;
					let id = radii.iter().position(|&v| v == r2).unwrap_or_else(|| {
						radii.push(r2);
						radii.len() - 1
					});
					let id = u8::try_from(id + 1).map_err(|_| "too many distinct hub radii")?;
					let [a, b, c] = coordinate(x)?;
					let [d, e, f] = coordinate(y)?;
					let disk = [a, b, c, d, e, f, id];
					for i in bin(x - padded)..=bin(x + padded) {
						for j in bin(y - padded)..=bin(y + padded) {
							bins.entry(i * 512 + j).or_default().extend_from_slice(&disk);
						}
					}
				}
			}
			if bins.is_empty() {
				writeln!(out, "{profile}={{}},").unwrap();
			} else {
				let mut disk_ids: HashMap<[u8; 7], u16> = HashMap::new();
				let mut unique_disks = Vec::new();
				let mut refs = Vec::new();
				let mut idx = Vec::new();
				for (k, bin_disks) in bins {
					let start = u16::try_from(refs.len() / 2).map_err(|_| "too many hub disk refs")?;
					let [_, a, b, c] = (k + 0x800000).to_be_bytes();
					idx.extend_from_slice(&[a, b, c]);
					idx.extend_from_slice(&start.to_be_bytes());
					for raw in bin_disks.chunks_exact(7) {
						let disk: [u8; 7] = raw.try_into().unwrap();
						let id = match disk_ids.get(&disk) {
							Some(&id) => id,
							None => {
								let id = u16::try_from(disk_ids.len()).map_err(|_| "too many unique hub disks")?;
								disk_ids.insert(disk, id);
								unique_disks.extend_from_slice(&disk);
								id
							}
						};
						refs.extend_from_slice(&id.to_be_bytes());
					}
				}
				let total = u16::try_from(refs.len() / 2).map_err(|_| "too many hub disk refs")?;
				idx.extend_from_slice(&[0, 0, 0]);
				idx.extend_from_slice(&total.to_be_bytes());
				write!(out, "{profile}={{idx=").unwrap();
				lua_bytes(&mut out, &idx);
				out.push_str(",refs=");
				lua_bytes(&mut out, &refs);
				out.push_str(",disks=");
				lua_bytes(&mut out, &unique_disks);
				out.push_str("},\n");
			}
		}
		out.push_str("},\n");
	}
	out.push_str("}\nns.Nav.danger.hubRadii={");
	for (i, r2) in radii.iter().enumerate() {
		if i != 0 {
			out.push(',');
		}
		write!(out, "{r2}").unwrap();
	}
	out.push_str("}\n");
	Ok(out)
}

pub(super) fn import(from: &Path, out: &Path) -> Result<(), String> {
	let mut tiles = load::<Vec<Tile>>(&from.join("areas.json"), "631b76ab30cd0b156cca7e0f0d0ca8dbe7f958c7c29caad0640fe4023ea83c9e")?;
	let disks = load(&from.join("hubs.json"), "1c5df0bd0714ad6b74d662ac82efaa6fd8fc366b6357aa72433f018efdd4540f")?;
	let outputs = [
		("DangerAreas.lua", "c8f5583b719a30e9303332c1f066c069e09d4dcde98801f73198cda9d9b5a393", areas(&mut tiles)?),
		("DangerHubs.lua", "79b3ea896c7ef0f70ff60671a87a2f01a5729e5b328df8df85c104b3c79dcad0", hubs(disks)?),
	];
	// Check every independent reference before touching even the first destination.
	for (name, reference, payload) in &outputs {
		let actual = format!("{:x}", Sha256::digest(payload.as_bytes()));
		if actual != *reference {
			return Err(format!("{name}: imported payload {actual}, expected {reference}; no files written"));
		}
	}
	std::fs::create_dir_all(out).map_err(|e| e.to_string())?;
	for (name, _, payload) in outputs {
		let dst = out.join(name);
		let tmp = dst.with_extension("lua.tmp");
		let mut file = std::fs::File::create(&tmp).map_err(|e| format!("{}: {e}", tmp.display()))?;
		use std::io::Write;
		file.write_all(BANNER.as_bytes()).and_then(|()| file.write_all(payload.as_bytes())).map_err(|e| format!("{}: {e}", tmp.display()))?;
		drop(file);
		std::fs::rename(&tmp, &dst).map_err(|e| format!("{}: {e}", dst.display()))?;
	}
	Ok(())
}

#[cfg(test)]
mod tests {
	use super::*;

	#[test]
	fn packed_areas_and_hubs_emit_deduped_binary_tables() {
		let mut mixed = vec![0u8; 256];
		mixed[0] = 64;
		mixed[1] = 128;
		mixed[255] = 64;
		let uniform = vec![64u8; 256];
		let mut tiles = vec![(0, 1, 2, mixed.clone()), (0, 2, 2, mixed), (1, 3, 4, uniform)];
		let out = areas(&mut tiles).unwrap();
		assert!(out.contains("ns.Nav.danger.areaPages=\""), "{out}");
		assert!(out.contains("[129]=-1,[130]=-1"), "{out}");
		assert!(out.contains("[259]=64"), "{out}");

		let data: Hubs = serde_json::from_str(
			r#"{
				"build": "1.60.1.70532",
				"0": [{"side": "Alliance", "disks": [[128.0, 128.0, 50.0]]}],
				"1": [],
				"2991": []
			}"#,
		)
		.unwrap();
		let out = hubs(data).unwrap();
		assert!(out.contains("Horde={idx=\""), "{out}");
		assert!(out.contains("Alliance={},\n"), "{out}");
		// One unique disk spans 4 adjacent 128-yard bins (4 refs of 2 bytes each, 1 unique disk of 7 bytes).
		let disks_part = out.split("disks=\"").nth(1).unwrap().split('"').next().unwrap();
		assert_eq!(disks_part.len(), 7 * 4, "one unique 7-byte disk escaped as \\ddd");
	}
}
