---
section: contributors
---
- Release checks in the addon tests: a build fails when addon code names an
  event Forever closes to addons (the combat log and the other callback
  events), calls SetRaidTarget or another function the game refuses addon
  code, or calls one it refuses in a fight (SetPassThroughButtons, the
  propagate and key binding functions) with no combat check before it. A
  setting taken out of the settings window now needs its release, why, and
  the setting that took its place in settings-controls.json: searching the
  settings for its old name must find that setting first, and the release
  notes must name it. Each release records its settings window there, so a
  setting that release added is checked from then on (#5080).
