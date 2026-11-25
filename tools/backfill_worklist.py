#!/usr/bin/env python3
"""Generate a prioritized backfill worklist from tools/guide_sync_check.py's
.scratch/untranslated_worklist.json.

Each untranslated .lua entry becomes one line:
  locale|guide|empty_count|step_no|english_key
Sorted by (locale, most-empty guide first).

Usage: python3 tools/backfill_worklist.py > tools/backfill_worklist.txt
"""
import json
from pathlib import Path

ROOT = Path("/home/tobber/src/polestar")
wokelist = json.load(open(ROOT / ".scratch" / "untranslated_worklist.json"))

lines = [
    "# Polestar guides backfill worklist (empty German values).",
    "# locale|guide|empty_count|step_no|english_key",
    "# Sorted by locale -> most-empty guide first.",
    "# TOTAL empty entries: 0",
]

rows = []
for locale in sorted(wokelist):
    for entry in wokelist[locale]:
        n = entry["empty_count"]
        for i, key in enumerate(entry["keys"], 1):
            rows.append((locale, entry["guide"], n, i, key))

rows.sort(key=lambda r: (-r[2], r[0], r[1], r[3]))
for locale, guide, n, i, key in rows:
    lines.append(f"{locale}|{guide}|{n}|{i}|{key}")

total = len(rows)
lines.append(f"# TOTAL empty entries: {total}")
lines.append("#")
print("\n".join(lines))
