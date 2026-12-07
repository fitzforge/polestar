---
section: contributors
---
- The skin audit (`tests/skin-audit.test.js`, `node tools/preview/audit.js`)
  takes about a third of the time it did, with the same findings. Its runs
  go to a pool of long-lived Lua processes that parse the addon once each,
  instead of a fresh Lua for every look, surface and scale. The playground
  driver works out each frame's rect once per question, where a chain of
  `SetAllPoints` was walked once per path: the settings window's look
  previews no longer take seconds a repaint in the playground, the previews
  and the audit.
