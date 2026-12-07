---
section: contributors
---
- Codex quest records carry what kind of quest each is (solo, class,
  profession, dungeon, raid, group-elite, pvp, event, repeatable), the zone
  the quest log files it under (`logArea`, `logZone`: Thunder Bluff's quests
  under Thunder Bluff though their givers stand on Mulgore's map), whether
  established players were offered it on Forever (`seen`, from
  `data/recorded/seen.json`, `forge record learn --only seen`) and the money
  and reputation it pays (`money`, `rep`), read through
  `Polestar.Codex.Quest(id)`. Corrections can set a quest's `kind` and `area`.
