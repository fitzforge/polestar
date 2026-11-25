#!/usr/bin/env python3
"""Translate the largest incomplete DeDE guides using dict+prefix matching.

Usage:
    python3 tools/backfill_deDE.py [guide_pattern ...]

Loads the TRANSLATION dict from translate_mount_hyjal.py and applies German
values to every empty entry in the compiled deDE .lua files. Matches by
normalised text (prefix match used when the dict key is a truncated version of
the file key). Writes back in place and prints a summary.
"""
import re
import sys
from pathlib import Path

sys.path.insert(0, "/home/tobber/src/polestar")
gm = {}
exec(
    open("/home/tobber/src/polestar/tools/translate_mount_hyjal.py").read().split("def main")[0],
    gm,
)
T = gm["TRANSLATION"]

BASE = Path("/home/tobber/src/polestar/guides/locales/deDE")


def norm(s):
    return re.sub(r"[^a-zA-Z0-9:_{}]", "", s.replace("\\n", "\n")).lower()


def lookup(key):
    nk = norm(key)
    if nk in dict_norm:
        return dict_norm[nk][1]
    # prefix match (dict keys are often truncated with '…')
    # dict key should be a prefix of the empty entry key
    for dk, (kk, vv) in dict_norm.items():
        if norm(dk).startswith(nk):
            return vv
    return None


dict_norm = {norm(k): (k, v) for k, v in T.items()}

# discover guides
paths = sorted(BASE.rglob("*.lua"))
if len(sys.argv) > 1:
    pat = sys.argv[1]
    paths = [p for p in paths if pat in p.name]

pat_r = re.compile(r'\[\s*"((?:[^"\\]|\\.)*)"\s*\]\s*=\s*""')
val_r = re.compile(r'\[\s*"((?:[^"\\]|\\.)*)"\s*\]\s*=\s*"([^"]*)"')

changed = 0
left_empty = 0
skipped = 0
for f in paths:
    text = f.read_text(encoding="utf-8", errors="replace")
    lines = text.split("\n")
    out = []
    n_total = 0
    n_done = 0
    for line in lines:
        m = pat_r.search(line)
        if m is None:
            out.append(line)
            continue
        raw = m.group(1)
        nk = norm(raw)
        # value already present?
        vm = val_r.match(line)
        if vm and vm.group(2).strip():
            out.append(line)
            continue
        print(f"DEBUG: raw={raw[:80]}... norm={nk[:80]}...")
        n_total += 1
        val = lookup(raw)
        print(f"DEBUG: val={val}")
        if val is None:
            out.append(line)
            skipped += 1
            continue
        q = chr(34)
        val = val.replace("\\", "\\\\").replace(q, chr(92) + q)
        out.append(f'[ "{raw}" ] = "{val}",')
        n_done += 1
        changed += 1
    new_text = "\n".join(out)
    f.write_text(new_text, encoding="utf-8")
    left_empty += n_total - n_done
    if n_done:
        print(f"{f.relative_to(BASE)}: {n_done} translated")

print(f"\nTOTAL translated: {changed}")
print(f"REMAINING empty: {left_empty}")
print(f"NO MATCH (skipped): {skipped}")
