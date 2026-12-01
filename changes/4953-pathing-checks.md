---
section: contributors
---
- Pathing checks: `nav eval --walls` counts drawn line segments that go
  through a wall or onto another floor with no stair, door, lift or fall on
  the 2.08 yd grid, and building entries through a wall (A10, A11 against a
  baseline). `tools/lib/nav/eval/pathing.json` adds 42 walks: slopes, walks
  between floors of inns, keeps and cities, and players' wall and entrance
  reports. nav-e2e's floorwalk test walks the building routes with no height
  from the game and fails when the floor Polestar tracks gets worse
  (`floorwalk-known.json`); `judge-pr.sh` runs both (#4953).
