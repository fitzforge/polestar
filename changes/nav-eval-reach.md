---
section: contributors
---
- Pathing checks: `nav eval --reach` walks to every place the guides and the
  Codex send players (each guide goal, flight masters, inns, trainers,
  vendors, mailboxes, dungeon and raid ways in; with `--walked`, the buildings
  and caves players walk into) from nearby ground players walk and from the
  nearest flight master, and lists the places the walking maps can't reach or
  reach only by a long way round. A walk the router "finds" by moving the goal
  off a floor no way leads to counts as unreachable. `--baseline` fails on a
  place reachable before and not now. `nav eval --sweep` no longer reads the
  places a batch left unpriced at its search budget as unreachable.
