---
section: contributors
---
- Forge's release builds (Linux, Windows, macOS) no longer run on every
  merge into `next`, only on pushes to `main` and on `forge-v*` tags: on
  `next` a macOS build waited hours for a hosted runner after each merge
  and held up the next merges.
