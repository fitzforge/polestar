---
section: contributors
---
- A pull request whose only Rust change is an addon test
  (`rust/crates/forge-addontest/tests/`) now takes `ci.yml`'s part lane:
  the Node tests that read those files rather than the whole suite, with
  forge from the cache, since forge's cache key leaves those tests out. Any
  other Rust change beside it still takes the full lane.
