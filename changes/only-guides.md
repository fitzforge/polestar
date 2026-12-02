---
section: contributors
---
- `profession gathering build --only fishing,skinning` (and `check --only`)
  builds just the named generated profession guides, each exactly as the
  whole build writes it: seconds instead of the whole build's many minutes.
  `forge i18n guides sync --only <guide path,...>` (and `check --only`)
  writes just those guides' texts files, each as the whole sync writes it,
  leaving `_pack.lua` and the other files alone.
