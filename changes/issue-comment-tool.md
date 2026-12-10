---
section: contributors
---
- The maintainers' issue and pull request comments go through one script,
  `node tools/issue-comment.js`: it holds a comment to the public-text rules
  and to rules of its own for replies (no local paths, private sources or
  anything personal), stops when someone has commented since the last
  comment read, never posts the same comment twice, and applies labels,
  milestone and close in the same run (#4144).
