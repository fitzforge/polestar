---
section: players
---
- Walking routes now unpack map regions across frames, evict distant regions
  when idle, keep a 12-slot collision chunk cache, and adapt slice headroom to
  high-refresh displays so long sessions stay smooth and keep memory bounded.
- Flight planning now checks fallback landings that were cut off by a capped
  measure and exposes checked partial prices before offering a flight, and
  curved indoor corners like Ironforge's Great Forge ease into turns smoothly.
