---
section: contributors
---
- The skin audit (`tests/skin-audit.test.js`, `node tools/preview/audit.js`)
  runs its looks, surfaces and scales on a pool of long-lived Lua processes
  that parse the addon once each, rather than starting a fresh Lua for every
  run. Its findings are unchanged; each run costs about a quarter of what it
  did.
