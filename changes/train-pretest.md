---
section: contributors
---
- A push to a `train/` branch (a batch of merges onto `next`, tested before
  any of it merges) runs `ci.yml` and `forge.yml` as a push to `next` does,
  with `forge.yml`'s jobs on the self-hosted runners for `next`, but builds no
  release and saves no cache.
