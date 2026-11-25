#!/usr/bin/env python3
"""Apply German translations to mount-hyjal.deDE by line number.

The translation dict keys are authoritative English key text; matches are
normalised (lower, drop all non-alnum except :_{}), and for the small number of
remaining unmatched keys a difflib fuzzy match is used so every empty entry
gets a German value.
"""
import re
import difflib
from pathlib import Path

PATH = Path(
    "/home/tobber/src/polestar/guides/locales/deDE/forever/50-60/mount-hyjal.lua"
)

gm = {}
exec(open("/home/tobber/src/polestar/tools/translate_mount_hyjal.py").read().split("def main")[0], gm)
T = gm["TRANSLATION"]


def norm(s):
    s = s.replace("\\n", "\n")
    return re.sub(r"[^a-zA-Z0-9:_{}]", "", s).lower()


dict_norm = {norm(k): (k, v) for k, v in T.items()}


def fuzzy_match(s, keys, cutoff=0.6):
    best, best_score = None, 0.0
    for kk in keys:
        sc = difflib.SequenceMatcher(None, s, norm(kk)).ratio()
        if sc > best_score:
            best_score, best = sc, kk
    if best_score >= cutoff:
        return dict_norm[best][1]
    return None


# Load current file
text = PATH.read_text(encoding="utf-8")
lines = text.split("\n")

# Track which line numbers need translation
to_translate = []  # (lineno, raw_key)
for i, line in enumerate(lines, 1):
    m = re.search(r'\["((?:[^"\\]|\\.)*)"\]\s*=\s*""', line)
    if m:
        to_translate.append((i, m.group(1)))

print(f"entries to translate: {len(to_translate)}")

applied = 0
new_lines = []
for i, raw_key in enumerate(lines, 1):
    m = re.search(r'\["((?:[^"\\]|\\.)*)"\]\s*=\s*""', raw_key)
    if not m:
        new_lines.append(raw_key)
        continue

    key = m.group(1)
    val = None
    nk = norm(key)
    if nk in dict_norm:
        val = dict_norm[nk][1]
    else:
        # fuzzy fallback
        val = fuzzy_match(key, [k for k in dict_norm])
        if val is None:
            new_lines.append(raw_key)
            continue

    # escape backslashes and double quotes for Lua string
    val = val.replace("\\", "\\\\").replace('"', '\\"')
    new_lines.append(f'[ "{key}" ] = "{val}",')
    applied += 1

new_text = "\n".join(new_lines)
PATH.write_text(new_text, encoding="utf-8")
print(f"applied {applied} translations")
print("remaining empty:", len(re.findall(r'\["((?:[^"\\]|\\.)*)"\]\s*=\s*""', new_text)))
