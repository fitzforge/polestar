---
section: players
---
- Smooth out the ground trail's sparkles while walking along baked routes by
  updating the trail's local progress every display frame instead of snapping
  at the arrow's 20 Hz tick rate.
- Keep background route planning and later-leg path searches within a gentle
  per-frame budget (especially below 60 fps) and remember proven unreachable
  transfer points per goal during a session so long routes do not hitch the
  frame rate.
- Cut per-frame minimap pin overhead while walking or turning by skipping
  sub-pixel rotation redraws and redundant minimap state reads between updates.
