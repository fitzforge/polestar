---
section: authors
---
- Add-on API: `Polestar.Hooks.PinLines(owner, fn(tooltip, layer, pin))` adds
  lines to a map pin's tooltip, on the world map and the minimap, after the
  pin's own: `layer` is the name the pin's layer was set under, `pin` the pin
  as Polestar gave it (an available quest's has `kind` and `refs`, its quest
  ids). Registering again replaces the owner's callback and `nil` removes it,
  as the other hooks do. Cowboy Mode uses it to say what a quest marker's
  quest is (Dungeon, Raid, breadcrumb, what it leads to), in place of
  wrapping the pins' tooltip functions.
