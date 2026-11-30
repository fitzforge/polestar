---
section: contributors
---
- A release ships the profession data this forge builds: `forge release pack`
  stops on data whose professions.json came from another forge or other
  sources, naming the professions that differ, and `forge data professions
  --check` runs the same check on its own (docs/RELEASING.md, step 2). An
  older file leaves the crafting Lookup without the trainers who teach each
  recipe.
