---
section: authors
---
- `polestar new`'s CI workflow and dev container build the reference data with
  QuestieDB's Forever store (its 1.1.12 release zip, pinned by version and
  SHA-256), so a pack's lint and playtest know Forever's own quests, NPCs and
  items instead of stopping at each one as not in the data. A pack made
  earlier can copy the QuestieDB step and `--questie` from
  `tools/templates/pack` (thanks creazy231).
