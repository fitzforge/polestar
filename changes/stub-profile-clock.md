---
section: contributors
---
- The test client's profile clock (debugprofilestop) can now run within a
  frame: `stub.clock("real")` adds the test's own CPU time and
  `stub.spend(ms)` charges a set cost, so a test can see a frame go over its
  budget. Every other test keeps the still clock it had.
