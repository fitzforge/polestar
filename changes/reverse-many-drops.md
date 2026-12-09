---
section: contributors
---
- A reversed walking batch (`Path.FindMany` with `reverse`, without
  `walkLevel`: the eval harness's `many`, the reach sweep's walks in, sim
  walks and other addons through the API) no longer walks back up a drop.
  It reads the edges into each entrance, at their own price. A walk from
  Mulgore into Shen'dralas was priced 1,812 yd up the cliff instead of 5,479.
  In game, the walks the travel planner measures already went through each
  place's own forward search and are unchanged.
