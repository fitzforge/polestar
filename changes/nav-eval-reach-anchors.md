---
section: contributors
---
- Pathing checks: `nav eval --reach` counts a kill, collect, explore or
  gathering goal as "near" in its own column when a walk gets into its area on
  connected ground but not to its point, and allows for the climb up to a
  raised place when judging a detour. With `--baseline`, a place a walk got to
  before (even a few yards short, or only near) that is unreachable now counts
  as lost. The eval harness's `anchors` query finds where a step join could
  connect a place on ground no walk reaches.
