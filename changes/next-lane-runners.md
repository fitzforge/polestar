---
section: contributors
---
- A push to `next` runs `forge.yml`'s jobs (all but the addon tests' build)
  on the maintainers' self-hosted runners for it (`polestar-next`), so
  `next`'s run no longer queues behind pull requests' runs on GitHub's
  runners. Pull requests, merge groups, `main` and tags run where they did.
