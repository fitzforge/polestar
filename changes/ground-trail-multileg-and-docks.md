---
section: players
---
- Fixed the ground trail collapsing to a short stub after moving the camera on
  multi-leg routes (such as crossings, bridges, portals, boats, and flights) by
  keeping Polestar's map pin placed on and tracking the current leg's stop
  (#5889, thanks cmcawesome).
- Fixed the ground trail dropping out or floating over docks and piers built
  above water (such as Booty Bay) by filtering water surfaces out while dry
  and bridging narrow gaps over water (#5887, thanks bron).
