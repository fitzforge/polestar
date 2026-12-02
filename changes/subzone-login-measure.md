---
section: contributors
---
- names-memory's subzone check at login measures what the subzone chunks
  alone hold (the heap given back once Polestar.Names lets go of them), so
  unrelated code that moves a shared table over a growth step no longer
  moves the figure; its budget is back to 66 KiB.
