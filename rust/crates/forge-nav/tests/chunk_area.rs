//! The area of the ground chunk under a world point (Grid::chunk_area, which the data build reads for the zone a
//! border spawn stands in, #2875), on the committed synthetic grid (rust/tests/golden/nav-grid): its regen.js gives
//! each chunk the area of its centre, west Westvale (the mill a sub-area in its north-west), a ridge band (its
//! hollow in the south), east Eastmarsh and the south-east Highmoor, east (E) and south (S) yards from tile 32_32's
//! corner.
mod common;

use forge_nav::grid::Grid;

#[test]
fn a_point_reads_the_area_of_the_chunk_it_stands_in() {
	let grid = Grid::open(&common::golden_dir().join("nav-grid/nav4"), 16).unwrap();
	// East is -y and south is -x in world yards; tile 32_32's north-west corner is the world's (0, 0).
	let at = |e: f64, s: f64| grid.chunk_area(0, -s, -e);
	assert_eq!(at(100.0, 100.0), Some(9011), "Westvale Mill");
	assert_eq!(at(250.0, 100.0), Some(9001), "Westvale");
	assert_eq!(at(450.0, 300.0), Some(9002), "Mid Ridge");
	assert_eq!(at(450.0, 900.0), Some(9021), "Ridge Hollow");
	assert_eq!(at(800.0, 300.0), Some(9003), "Eastmarsh");
	assert_eq!(at(900.0, 900.0), Some(9004), "Highmoor");
	assert_eq!(grid.chunk_area(0, 5000.0, 5000.0), None, "off the grid's tiles");
}
