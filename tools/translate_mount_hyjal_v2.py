#!/usr/bin/env python3
"""Apply German (deDE) translations to the mount-hyjal guide.

Reads the original English key text per line, looks it up in the TRANSLATION
dict (by de-duplicated normalized form), and writes the file back with German
values. Entries not found in the dict are reported so they can be handled
separately.
"""
import re
import difflib
import sys
from pathlib import Path

PATH = Path(
    "/home/tobber/src/polestar/guides/locales/deDE/forever/50-60/mount-hyjal.lua"
)

# Build TRANSLATION dict from the source module (values only).
gm = {}
exec(open("/home/tobber/src/polestar/tools/translate_mount_hyjal.py").read().split("def main")[0], gm)
T = gm["TRANSLATION"]


def norm(s):
    s = s.replace("\\n", "\n")
    return re.sub(r"[^a-zA-Z0-9:_{}]", "", s).lower()


dict_norm = {norm(k): (k, v) for k, v in T.items()}


def fuzzy_val(s, cutoff=0.45):
    best_key, best_score = None, 0.0
    for kk in dict_norm:
        sc = difflib.SequenceMatcher(None, s, norm(kk)).ratio()
        if sc > best_score:
            best_score, best_key = sc, kk
    if best_score >= cutoff:
        return dict_norm[best_key][1], best_score, best_key
    return None, best_score, best_key


def extract_key(line):
    """Return the raw unquoted key text from a line that ends with = \"\"."""
    m = re.search(r'\["((?:[^"\\]|\\.)*)"\]\s*=\s*""', line)
    return m.group(1) if m else None


def apply_line(line, key, val):
    # Replace the whole line: preserve leading whitespace.
    ws = line[: len(line) - len(line.lstrip())]
    val = val.replace("\\", "\\\\").replace('"', '\\"')
    return f'{ws}["{key}"] = "{val}",'


# Read
text = PATH.read_text(encoding="utf-8")
lines = text.split("\n")

pending = []  # (lineno, key) for entries not yet translated
translated = 0
new_lines = []
for i, line in enumerate(lines, 1):
    key = extract_key(line)
    if key is None:
        new_lines.append(line)
        continue
    nk = norm(key)
    if nk in dict_norm:
        val = dict_norm[nk][1]
    else:
        val, score, kk = fuzzy_val(key)
        if val is None:
            pending.append((i, key))
            new_lines.append(line)
            continue
    translated += 1
    new_lines.append(apply_line(line, key, val))

new_text = "\n".join(new_lines)
PATH.write_text(new_text, encoding="utf-8")
print(f"translated: {translated}, pending: {len(pending)}")
for ln, k in pending:
    print(f"  LINE {ln}: {k[:60]!r}")
