---
section: contributors
---
- CI keys its forge and addon test binary caches by git's ids of `rust/`
  and the client stub instead of hashing every file under `rust/`: the key
  is instant, where the post-merge gates' busy runner timed out computing
  it and failed the whole gate run.
