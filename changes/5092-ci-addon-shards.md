---
section: contributors
---
- `forge.yml` asks GitHub for one runner less per pull request: the addon's
  Lua tests run in three jobs instead of four (`Addon tests 1/3` to `3/3`,
  each test in exactly one), the crate's unit tests and scenes joining the
  first instead of holding a job of their own. The wasm32 build installs
  the prebuilt wasm-pack instead of building it from source. The required
  checks keep their names (#5092).
