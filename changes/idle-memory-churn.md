---
section: players
---
- Reduced idle memory churn while standing still and on quest-log updates by
  caching linear map bounds, reading outdoor world position directly from
  `UnitPosition`, pausing idle arrow world sampling until position, facing,
  speed or target changes, and computing carried-quest signatures without
  building display rows or unpacking quest records.
