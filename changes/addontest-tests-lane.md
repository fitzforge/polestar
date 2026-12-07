---
section: contributors
---
- A pull request whose only Rust change is a new or changed addon test
  (`rust/crates/forge-addontest/tests/`) takes `forge.yml`'s new `tests`
  lane: the addon tests' format and Clippy and the addon's Lua tests, not
  the Rust suites, the minimum Rust version and the wasm32 build. Any other
  Rust change beside it still runs everything.
