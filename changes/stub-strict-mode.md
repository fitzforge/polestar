---
section: contributors
---
- The test client has a strict mode: `POLESTAR_STUB_STRICT=warn` or `throw`
  reports addon code calling a game function or widget method that
  Forever's own UI source gives no evidence of, with its file and line.
  `node tools/wow-api.js` writes the evidence list. It is off by default.
