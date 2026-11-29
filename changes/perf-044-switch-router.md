---
section: players
---
- Smoother play: switching guide tabs no longer rebuilds every open route's quest list (a switch takes about half the time it did), the guide window and the guide menu each draw once per switch instead of twice, the arrow stops searching the same walk again every two seconds while you stand still off its path, and the walking router keeps each frame's share closer to its budget. The game's addon profiler now counts the walking router's work to Polestar_Nav instead of whichever Polestar part (or skin) first asked for a walk. `/polestar perf` names the scripts it used to list as "timer ?" and says when a slow frame grew Lua memory.
