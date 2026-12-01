---
section: contributors
---
- rust/scripts/timing-budgets.sh runs only the addon tests that hold a timing
  budget, as it lists them, where it ran every addon test, and runs its Node
  part even when the cargo part fails, failing at the end. Two Codex lookup
  tests now expect the full Unending Torment chain and the Deadmines escort's
  step with Gryan's and Riell's accepts.
