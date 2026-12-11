---
section: players
---
- Cap walking-route search slices when the frame rate drops below 60 fps and
  yield after decompressing map fields or trimming distant map regions, keeping
  slow frames smooth instead of stretching them into hitches.
- Attribute walking-router slices directly in `/polestar perf` reports instead
  of lumping them into time outside the handlers.
