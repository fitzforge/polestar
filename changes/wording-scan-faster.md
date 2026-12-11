---
section: contributors
---
- The wording check (`tests/wording.test.js`) runs in about 13 seconds
  instead of 33: the public-text scan reads each file's words in one pass,
  once for all the name groups, with the same files and the same findings.
