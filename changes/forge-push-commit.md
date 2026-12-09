---
section: contributors
---
- `node tools/ci-lane.js --forge-commit next` names the commit whose push
  last started `forge.yml` on `next`. Even when a pull request merged `next`
  in before it was merged, it names the merge commit, never the pull
  request's own commit, which no push ran on.
